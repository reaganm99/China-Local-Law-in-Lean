import Std

/- 《葫芦岛市海绵城市建设管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市海绵城市建设管理条例»

/- 原文
第二十一条　海绵城市设施的运行维护责任主体按照下列规定确定：
政府投资的海绵城市建设项目或者建设项目中的海绵城市设施，由相关主管部门或者其委托的单位负责运行维护；
非政府投资的海绵城市建设项目或者建设项目中的海绵城市设施，由项目所有权人或者其委托的单位负责运行维护；
通过政府与社会资本合作、政府购买服务等模式投资的海绵城市建设项目或者建设项目中的海绵城市设施，按照合同约定运行维护。
运行维护责任主体不明确的，按照谁使用、谁维护的原则确定，法律、法规另有规定或者当事人另有约定的，从其规定或者约定；约定不得违反法律、法规的规定。
-/

/- 运行维护责任主体不明时的补充规则。无另行法定规定或有效约定时，以设施使用者确定运行维护责任主体 -/
def usesMaintenanceFallback (responsibilityClear separateLaw validAgreement : Bool) : Bool :=
  !responsibilityClear && !separateLaw && !validAgreement

theorem exception_prevents_user_fallback (responsibilityClear separateLaw validAgreement : Bool)
    (h : responsibilityClear = true ∨ separateLaw = true ∨ validAgreement = true) :
    usesMaintenanceFallback responsibilityClear separateLaw validAgreement = false := by
  rcases h with h | h | h <;> simp [usesMaintenanceFallback, h]

example : usesMaintenanceFallback false false false = true := by decide
example : usesMaintenanceFallback false true false = false := by decide
example : usesMaintenanceFallback false false true = false := by decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市海绵城市建设管理条例»
