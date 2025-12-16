// script.js
let orgData = [];

// Загрузка данных с сервера
async function loadData() {
    try {
        const response = await fetch('get_data.php');
        if (!response.ok) throw new Error('Ошибка загрузки данных');
        
        orgData = await response.json();
        displayCategories();
    } catch (error) {
        console.error('Ошибка:', error);
        document.getElementById('categoriesContainer').innerHTML = 
            '<p class="error">Ошибка загрузки данных. Пожалуйста, обновите страницу.</p>';
    }
}

function displayCategories() {
    const container = document.getElementById('categoriesContainer');
    container.innerHTML = '';
    
    if (orgData.length === 0) {
        container.innerHTML = '<p>Нет данных для отображения</p>';
        return;
    }
    
    for (let i = 0; i < orgData.length; i++) {
        const category = orgData[i];
        
        let html = `<div class="category-card${category.expanded ? ' expanded' : ''}" data-index="${i}">`;
        html += `<div class="category-header" onclick="toggleCategory(${i})">`;
        html += `<h3>${category.category}</h3>`;
        html += `<span class="toggle-icon">+</span>`;
        html += '</div>';
        
        html += '<div class="category-content">';
        html += '<ul class="items-list">';
        
        for (let j = 0; j < category.items.length; j++) {
            const item = category.items[j];
            html += `<li>${item.title}</li>`;
        }
        
        html += '</ul>';
        html += '</div>';
        html += '</div>';
        
        container.innerHTML += html;
    }
}

function toggleCategory(index) {
    orgData[index].expanded = !orgData[index].expanded;
    displayCategories();
}

function expandAll() {
    for (let i = 0; i < orgData.length; i++) {
        orgData[i].expanded = true;
    }
    displayCategories();
}

function collapseAll() {
    for (let i = 0; i < orgData.length; i++) {
        orgData[i].expanded = false;
    }
    displayCategories();
}

// Поиск через AJAX
async function searchInfo() {
    const searchText = document.getElementById('searchInput').value.trim();
    const resultsDiv = document.getElementById('searchResults');
    const categoriesDiv = document.getElementById('categoriesContainer');
    
    if (searchText === '') {
        resultsDiv.style.display = 'none';
        categoriesDiv.style.display = 'block';
        return;
    }
    
    try {
        const response = await fetch(`search.php?q=${encodeURIComponent(searchText)}`);
        if (!response.ok) throw new Error('Ошибка поиска');
        
        const foundItems = await response.json();
        
        if (foundItems.error) {
            resultsDiv.innerHTML = `<p class="no-results">${foundItems.error}</p>`;
        } else if (foundItems.length === 0) {
            resultsDiv.innerHTML = '<p class="no-results">По вашему запросу ничего не найдено</p>';
        } else {
            let html = '<h2>Результаты поиска:</h2>';
            
            for (let i = 0; i < foundItems.length; i++) {
                const item = foundItems[i];
                html += '<div class="result-item">';
                html += `<h4>${item.category_name}</h4>`;
                html += `<p><strong>${item.title}:</strong> ${item.value}`;
                
                if (item.description) {
                    html += ` <em>(${item.description})</em>`;
                }
                
                html += '</p>';
                html += '</div>';
            }
            
            resultsDiv.innerHTML = html;
        }
        
        categoriesDiv.style.display = 'none';
        resultsDiv.style.display = 'block';
        
    } catch (error) {
        console.error('Ошибка поиска:', error);
        resultsDiv.innerHTML = '<p class="no-results">Ошибка при выполнении поиска</p>';
        resultsDiv.style.display = 'block';
        categoriesDiv.style.display = 'none';
    }
}

// Инициализация страницы
window.onload = function() {
    loadData();
    
    // Поиск при нажатии Enter
    document.getElementById('searchInput').addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            searchInfo();
        }
    });
    
    // Очистка поиска
    document.getElementById('searchInput').addEventListener('input', function() {
        if (this.value.trim() === '') {
            document.getElementById('searchResults').style.display = 'none';
            document.getElementById('categoriesContainer').style.display = 'block';
        }
    });
};