using OpenQA.Selenium;
using Tech_Task_CoxAutomotive.Support;

namespace Tech_Task_CoxAutomotive.Pages
{
    public class LoginPage
    {
        IWebDriver driver;

        public LoginPage(IWebDriver driver)
        {
            this.driver = driver;
        }

        private IWebElement User => driver.FindElement(By.Id("user-name"));
        private IWebElement Pass => driver.FindElement(By.Id("password"));
        private IWebElement LoginBtn => driver.FindElement(By.Id("login-button"));
        private IWebElement EpicSadFace => driver.FindElement(By.CssSelector("[data-test='error']"));

        public string GetUrl()
        {
            return DemoUrl.sauceDemoUrl;
        }

        public bool IsEpicSadFaceDisplayed() => EpicSadFace.Displayed;

        public void EnterCredtialwithData(string user, string pass)
        {
            User.SendKeys(user);
            Pass.SendKeys(pass);
        }

        public void ClickLoginbtn()
        {
            LoginBtn.Click();
        }
    }
}
