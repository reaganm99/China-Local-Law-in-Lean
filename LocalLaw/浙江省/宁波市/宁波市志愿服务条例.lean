import Std

/- 《宁波市志愿服务条例》
宁波市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市志愿服务条例»

/- 原文
第十一条　志愿者可以自行或者通过志愿服务组织、志愿服务团队，在统一的志愿服务数字化系统进行注册。志愿者提供的个人基本信息应当真实、准确、完整。
志愿服务组织、志愿服务团队应当为志愿者提供注册服务。未经志愿者本人同意，不得公开或者向第三方提供志愿者个人信息，法律、法规另有规定的除外。
-/

/- 个人信息提供。公开或向第三方提供个人信息时，取得同意或有法定例外才通过此条检查。 -/
def disclosurePasses (isPublic toThirdParty consent legalException : Bool) : Bool :=
  !(isPublic || toThirdParty) || consent || legalException

theorem thirdPartyDisclosureNeedsConsent (isPublic consent : Bool) :
    disclosurePasses isPublic true consent false = consent := by
  cases isPublic <;> cases consent <;> decide

example : disclosurePasses true false false true = true := by decide
example : disclosurePasses false true false false = false := by decide

/- 原文
第二十八条　每年三月为全市志愿服务主题月，集中开展志愿服务文化宣传、志愿服务活动推广和成果展示等工作。
市和区县（市）应当培育和发展具有地域特色的志愿服务文化，弘扬奉献、友爱、互助、进步的志愿服务精神，选树志愿服务先进典型，推进文明宁波、爱心宁波建设。
-/

/- 主题月集中工作。三月主题月的集中工作包括文化宣传、活动推广和成果展示。 -/
def themeMonthWork (month : Nat) (publicity promotion showcase : Bool) : Bool :=
  (month == 3) && publicity && promotion && showcase

theorem themeMonthWorkOccursInMarch (month : Nat) (publicity promotion showcase : Bool)
    (h : themeMonthWork month publicity promotion showcase = true) : month = 3 := by
  simp only [themeMonthWork, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1

example : themeMonthWork 3 true true true = true := by decide
example : themeMonthWork 3 true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市志愿服务条例»
