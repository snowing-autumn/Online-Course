// DOM元素引用
const tabButtons = document.querySelectorAll('.tab-btn');
const authForms = document.querySelectorAll('.auth-form');
const loginForm = document.getElementById('loginFormElement');
const registerForm = document.getElementById('registerFormElement');

// API配置
const API_BASE_URL = 'http://localhost:8080/api'; // 根据您的后端地址调整

// 初始化
document.addEventListener('DOMContentLoaded', function() {
    initializeEventListeners();
    setupPasswordStrengthIndicator();
    setupFormValidation();
});

// 初始化事件监听器
function initializeEventListeners() {
    // 标签页切换
    tabButtons.forEach(button => {
        button.addEventListener('click', () => switchTab(button.dataset.tab));
    });

    // 表单提交
    loginForm.addEventListener('submit', handleLogin);
    registerForm.addEventListener('submit', handleRegister);

    // 实时验证
    setupRealTimeValidation();
}

// 切换标签页
function switchTab(tabName) {
    // 更新标签按钮状态
    tabButtons.forEach(btn => {
        btn.classList.remove('active');
        if (btn.dataset.tab === tabName) {
            btn.classList.add('active');
        }
    });

    // 显示对应表单
    authForms.forEach(form => {
        form.classList.remove('active');
        if (form.id === tabName + 'Form') {
            form.classList.add('active');
        }
    });

    // 清空表单和错误信息
    clearFormErrors();
}

// 切换密码可见性
function togglePassword(inputId) {
    const input = document.getElementById(inputId);
    const toggleBtn = input.nextElementSibling;
    const icon = toggleBtn.querySelector('i');

    if (input.type === 'password') {
        input.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        input.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
}

// 设置密码强度指示器
function setupPasswordStrengthIndicator() {
    const passwordInput = document.getElementById('registerPassword');
    const strengthFill = document.getElementById('strengthFill');
    const strengthText = document.getElementById('strengthText');

    passwordInput.addEventListener('input', function() {
        const password = this.value;
        const strength = calculatePasswordStrength(password);
        
        // 移除所有强度类
        strengthFill.className = 'strength-fill';
        
        if (password.length === 0) {
            strengthText.textContent = '密码强度';
            return;
        }

        // 添加对应的强度类和文本
        switch (strength.level) {
            case 1:
                strengthFill.classList.add('weak');
                strengthText.textContent = '弱';
                break;
            case 2:
                strengthFill.classList.add('fair');
                strengthText.textContent = '一般';
                break;
            case 3:
                strengthFill.classList.add('good');
                strengthText.textContent = '良好';
                break;
            case 4:
                strengthFill.classList.add('strong');
                strengthText.textContent = '强';
                break;
        }
    });
}

// 计算密码强度
function calculatePasswordStrength(password) {
    let score = 0;
    const checks = {
        length: password.length >= 8,
        lowercase: /[a-z]/.test(password),
        uppercase: /[A-Z]/.test(password),
        numbers: /\d/.test(password),
        special: /[!@#$%^&*(),.?":{}|<>]/.test(password)
    };

    // 计算分数
    Object.values(checks).forEach(check => {
        if (check) score++;
    });

    // 长度额外加分
    if (password.length >= 12) score++;

    return {
        score: Math.min(score, 4),
        level: Math.min(Math.max(Math.floor(score), 1), 4),
        checks: checks
    };
}

// 设置实时验证
function setupRealTimeValidation() {
    // 邮箱验证
    document.getElementById('loginEmail').addEventListener('blur', function() {
        validateEmail(this, 'loginEmailError');
    });
    
    document.getElementById('registerEmail').addEventListener('blur', function() {
        validateEmail(this, 'registerEmailError');
    });

    // 昵称验证
    document.getElementById('registerNickname').addEventListener('blur', function() {
        validateNickname(this, 'registerNicknameError');
    });

    // 密码验证
    document.getElementById('loginPassword').addEventListener('blur', function() {
        validatePassword(this, 'loginPasswordError', false);
    });
    
    document.getElementById('registerPassword').addEventListener('blur', function() {
        validatePassword(this, 'registerPasswordError', true);
    });

    // 确认密码验证
    document.getElementById('confirmPassword').addEventListener('blur', function() {
        validateConfirmPassword();
    });
}

// 邮箱验证
function validateEmail(input, errorId) {
    const email = input.value.trim();
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    
    if (!email) {
        showFieldError(input, errorId, '请输入邮箱地址');
        return false;
    }
    
    if (!emailRegex.test(email)) {
        showFieldError(input, errorId, '请输入有效的邮箱地址');
        return false;
    }
    
    clearFieldError(input, errorId);
    return true;
}

// 昵称验证
function validateNickname(input, errorId) {
    const nickname = input.value.trim();
    
    if (!nickname) {
        showFieldError(input, errorId, '请输入昵称');
        return false;
    }
    
    if (nickname.length < 2) {
        showFieldError(input, errorId, '昵称至少需要2个字符');
        return false;
    }
    
    if (nickname.length > 20) {
        showFieldError(input, errorId, '昵称不能超过20个字符');
        return false;
    }
    
    clearFieldError(input, errorId);
    return true;
}

// 密码验证
function validatePassword(input, errorId, isRegister = false) {
    const password = input.value;
    
    if (!password) {
        showFieldError(input, errorId, '请输入密码');
        return false;
    }
    
    if (isRegister) {
        if (password.length < 6) {
            showFieldError(input, errorId, '密码至少需要6个字符');
            return false;
        }
        
        if (password.length > 50) {
            showFieldError(input, errorId, '密码不能超过50个字符');
            return false;
        }
    }
    
    clearFieldError(input, errorId);
    return true;
}

// 确认密码验证
function validateConfirmPassword() {
    const password = document.getElementById('registerPassword').value;
    const confirmPassword = document.getElementById('confirmPassword').value;
    const input = document.getElementById('confirmPassword');
    const errorId = 'confirmPasswordError';
    
    if (!confirmPassword) {
        showFieldError(input, errorId, '请再次输入密码');
        return false;
    }
    
    if (password !== confirmPassword) {
        showFieldError(input, errorId, '两次输入的密码不一致');
        return false;
    }
    
    clearFieldError(input, errorId);
    return true;
}

// 显示字段错误
function showFieldError(input, errorId, message) {
    const wrapper = input.closest('.input-wrapper');
    const errorElement = document.getElementById(errorId);
    
    wrapper.classList.add('error');
    errorElement.textContent = message;
    errorElement.classList.add('show');
}

// 清除字段错误
function clearFieldError(input, errorId) {
    const wrapper = input.closest('.input-wrapper');
    const errorElement = document.getElementById(errorId);
    
    wrapper.classList.remove('error');
    errorElement.classList.remove('show');
}

// 设置表单验证
function setupFormValidation() {
    // 阻止默认提交行为
    loginForm.addEventListener('submit', function(e) {
        e.preventDefault();
    });
    
    registerForm.addEventListener('submit', function(e) {
        e.preventDefault();
    });
}

// 处理登录
async function handleLogin(e) {
    e.preventDefault();
    
    // 验证表单
    const emailValid = validateEmail(
        document.getElementById('loginEmail'), 
        'loginEmailError'
    );
    const passwordValid = validatePassword(
        document.getElementById('loginPassword'), 
        'loginPasswordError'
    );
    
    if (!emailValid || !passwordValid) {
        return;
    }
    
    // 获取表单数据
    const formData = {
        email: document.getElementById('loginEmail').value.trim(),
        password: document.getElementById('loginPassword').value
    };
    
    // 显示加载状态
    setButtonLoading(e.target.querySelector('.auth-btn'), true);
    
    try {
        const response = await fetch(`${API_BASE_URL}/users/login`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(formData)
        });
        
        const result = await response.json();
        
        if (response.ok && result.success) {
            // 保存登录信息
            if (document.getElementById('rememberMe').checked) {
                localStorage.setItem('userToken', result.data.token);
                localStorage.setItem('userInfo', JSON.stringify(result.data.user));
            } else {
                sessionStorage.setItem('userToken', result.data.token);
                sessionStorage.setItem('userInfo', JSON.stringify(result.data.user));
            }
            
            showSuccessModal('登录成功', '欢迎回来！正在跳转到主页...');
            
            // 延迟跳转
            setTimeout(() => {
                window.location.href = '/dashboard.html'; // 根据您的页面路径调整
            }, 2000);
            
        } else {
            showErrorModal('登录失败', result.message || '登录失败，请检查您的邮箱和密码');
        }
        
    } catch (error) {
        console.error('登录错误:', error);
        showErrorModal('网络错误', '连接服务器失败，请检查网络连接');
    } finally {
        setButtonLoading(e.target.querySelector('.auth-btn'), false);
    }
}

// 处理注册
async function handleRegister(e) {
    e.preventDefault();
    
    // 验证表单
    const emailValid = validateEmail(
        document.getElementById('registerEmail'), 
        'registerEmailError'
    );
    const nicknameValid = validateNickname(
        document.getElementById('registerNickname'), 
        'registerNicknameError'
    );
    const passwordValid = validatePassword(
        document.getElementById('registerPassword'), 
        'registerPasswordError',
        true
    );
    const confirmPasswordValid = validateConfirmPassword();
    
    // 检查是否同意条款
    const agreeTerms = document.getElementById('agreeTerms').checked;
    if (!agreeTerms) {
        showErrorModal('注册失败', '请先同意用户协议和隐私政策');
        return;
    }
    
    if (!emailValid || !nicknameValid || !passwordValid || !confirmPasswordValid) {
        return;
    }
    
    // 获取表单数据
    const formData = {
        email: document.getElementById('registerEmail').value.trim(),
        nickname: document.getElementById('registerNickname').value.trim(),
        password: document.getElementById('registerPassword').value
    };
    
    // 显示加载状态
    setButtonLoading(e.target.querySelector('.auth-btn'), true);
    
    try {
        const response = await fetch(`${API_BASE_URL}/users/register`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(formData)
        });
        
        const result = await response.json();
        
        if (response.ok && result.success) {
            showSuccessModal('注册成功', '账户创建成功！请切换到登录页面进行登录。');
            
            // 清空注册表单
            registerForm.reset();
            clearFormErrors();
            
            // 延迟切换到登录页面
            setTimeout(() => {
                switchTab('login');
            }, 2000);
            
        } else {
            showErrorModal('注册失败', result.message || '注册失败，请稍后重试');
        }
        
    } catch (error) {
        console.error('注册错误:', error);
        showErrorModal('网络错误', '连接服务器失败，请检查网络连接');
    } finally {
        setButtonLoading(e.target.querySelector('.auth-btn'), false);
    }
}

// 设置按钮加载状态
function setButtonLoading(button, loading) {
    if (loading) {
        button.classList.add('loading');
        button.disabled = true;
        button.querySelector('.loading-spinner').style.display = 'block';
    } else {
        button.classList.remove('loading');
        button.disabled = false;
        button.querySelector('.loading-spinner').style.display = 'none';
    }
}

// 显示成功模态框
function showSuccessModal(title, message) {
    document.getElementById('successTitle').textContent = title;
    document.getElementById('successMessage').textContent = message;
    document.getElementById('successModal').style.display = 'flex';
}

// 显示错误模态框
function showErrorModal(title, message) {
    document.getElementById('errorTitle').textContent = title;
    document.getElementById('errorMessage').textContent = message;
    document.getElementById('errorModal').style.display = 'flex';
}

// 关闭模态框
function closeModal() {
    document.getElementById('successModal').style.display = 'none';
    document.getElementById('errorModal').style.display = 'none';
}

// 清空所有表单错误
function clearFormErrors() {
    const errorMessages = document.querySelectorAll('.error-message');
    const inputWrappers = document.querySelectorAll('.input-wrapper');
    
    errorMessages.forEach(error => {
        error.classList.remove('show');
    });
    
    inputWrappers.forEach(wrapper => {
        wrapper.classList.remove('error');
    });
}

// 点击模态框外部关闭
document.addEventListener('click', function(e) {
    const successModal = document.getElementById('successModal');
    const errorModal = document.getElementById('errorModal');
    
    if (e.target === successModal || e.target === errorModal) {
        closeModal();
    }
});

// ESC键关闭模态框
document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') {
        closeModal();
    }
});

// 工具函数：获取URL参数
function getUrlParameter(name) {
    name = name.replace(/[\[]/, '\\[').replace(/[\]]/, '\\]');
    const regex = new RegExp('[\\?&]' + name + '=([^&#]*)');
    const results = regex.exec(location.search);
    return results === null ? '' : decodeURIComponent(results[1].replace(/\+/g, ' '));
}

// 检查URL参数自动切换到注册页面
document.addEventListener('DOMContentLoaded', function() {
    const action = getUrlParameter('action');
    if (action === 'register') {
        switchTab('register');
    }
});

// 社交登录处理（示例）
document.addEventListener('DOMContentLoaded', function() {
    // 微信登录
    document.querySelector('.social-btn.wechat').addEventListener('click', function() {
        showErrorModal('功能提示', '微信登录功能正在开发中，敬请期待！');
    });
    
    // QQ登录
    document.querySelector('.social-btn.qq').addEventListener('click', function() {
        showErrorModal('功能提示', 'QQ登录功能正在开发中，敬请期待！');
    });
});

// 导出函数供HTML调用
window.togglePassword = togglePassword;
window.closeModal = closeModal;
