import Std

/- 《江苏省院前医疗急救条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-03-31，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
-/

namespace LocalLaw.«江苏省».«本级».«江苏省院前医疗急救条例»

/- 原文
第九条　急救中心应当遵守医疗卫生管理法律、法规，按照院前医疗急救工作准则和质量控制规范制定相应的规章制度。
急救中心应当设置与院前医疗急救需求相适应的呼叫线路，实行二十四小时值班制度，及时接听、接收呼叫电话和文字信息。
调度呼叫电话录音、文字信息、派车记录等资料应当至少保存三年。救护车出车、运行的视频资料应当至少保存三个月。
-/

/- 档案最低保留期限。调度呼叫电话录音、文字信息和派车记录至少保留三年，救护车出车、运行视频至少保留三个月。 -/
def retentionCompliant (dispatchYears videoMonths : Nat) : Prop :=
  3 ≤ dispatchYears ∧ 3 ≤ videoMonths

theorem both_retention_minima_required (dispatchYears videoMonths : Nat) :
    retentionCompliant dispatchYears videoMonths ↔
      dispatchYears ≥ 3 ∧ videoMonths ≥ 3 := Iff.rfl

example : retentionCompliant 3 3 := by unfold retentionCompliant; decide
example : ¬ retentionCompliant 4 2 := by unfold retentionCompliant; decide

/- 原文
第十三条　任何单位和个人不得骚扰、恶意拨打“120”呼叫号码和谎报急救信息，不得阻碍救护车、急救人员执行院前医疗急救任务，不得侮辱、殴打急救人员或者以其他方式扰乱院前医疗急救秩序。
-/

/- 公共呼叫秩序。任何单位和个人不得骚扰、恶意拨打公共急救呼叫号码或谎报急救信息。 -/
def prohibitedCallConduct (harassment maliciousCall falseReport : Bool) : Bool :=
  harassment || maliciousCall || falseReport

theorem any_listed_call_misconduct_is_prohibited (harassment maliciousCall falseReport : Bool) :
    prohibitedCallConduct harassment maliciousCall falseReport = true ↔
      harassment = true ∨ maliciousCall = true ∨ falseReport = true := by
  simp [prohibitedCallConduct, Bool.or_eq_true, or_assoc]

example : prohibitedCallConduct false false true = true := rfl
example : prohibitedCallConduct false false false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省院前医疗急救条例»
