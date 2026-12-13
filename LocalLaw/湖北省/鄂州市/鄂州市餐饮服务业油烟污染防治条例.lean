import Std

/- 《鄂州市餐饮服务业油烟污染防治条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市餐饮服务业油烟污染防治条例»

/- 原文
第十四条　市场监督管理部门应当在经营主体登记注册环节提示选址禁止性要求，并分别向生态环境主管部门和城市管理主管部门抄告经营主体登记注册信息。
-/

/- 登记环节的提示与抄告。市场监督管理部门应在经营主体登记注册环节提示选址禁止性要求，并向生态环境和城市管理两个主管部门分别抄告登记注册信息。 -/
def article14RegistrationSteps (siteNotice environmentCopy cityManagementCopy : Bool) : Bool :=
  siteNotice && environmentCopy && cityManagementCopy

theorem article14_bothDepartmentsRequired :
    article14RegistrationSteps true true false = false ∧
    article14RegistrationSteps true false true = false := by
  decide

example : article14RegistrationSteps true true true = true := by decide
example : article14RegistrationSteps false true true = false := by decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市餐饮服务业油烟污染防治条例»
