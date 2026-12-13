import Std

/- 《绥化市城市公园条例》
绥化市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市城市公园条例»

/- 原文
第二十一条　在城市公园举办大型群众性活动应当征得城市公园行政主管部门同意，并按照有关规定报公安机关等相关部门审批。其他宣传、演出、展览等公众活动，应当征得城市公园管理单位同意。活动内容应当健康、文明，活动开展应当遵守法律、法规的相关规定。
-/

/- 第二十一条前两句。区分大型群众性活动与其他公众活动的同意和审批要求 -/
def parkEventApprovalsMet (large authorityConsent approvalsAsRequired managementConsent : Bool) : Bool :=
  if large then authorityConsent && approvalsAsRequired else managementConsent

theorem largeParkEventNeedsAuthorityConsent (approvalsAsRequired managementConsent : Bool) :
    parkEventApprovalsMet true false approvalsAsRequired managementConsent = false := by
  simp [parkEventApprovalsMet]

example : parkEventApprovalsMet true true true false = true := by decide
example : parkEventApprovalsMet true true false true = false := by decide
example : parkEventApprovalsMet false false false true = true := by decide

/- 原文
第二十四条　在城市公园开展广场舞、乐器演奏、播放歌曲、唱歌等体育健身、文化娱乐活动，应当于每日六时至二十一时在城市公园规定的区域进行，所产生的社会生活噪声不得超过《声环境质量标准》相关规定。
城市公园管理单位应当在健身娱乐主要活动区域设置告示牌，告知城市公园环境噪声限值和禁止事项。
-/

/- 第二十四条第一款。公园健身娱乐活动须在指定区域于每日六时至二十一时进行，噪声不得超过适用限值 -/
def parkActivityRequirementsMet (startMinute endMinute noise applicableLimit : Nat)
    (designatedArea : Bool) : Prop :=
  360 ≤ startMinute ∧ startMinute ≤ endMinute ∧ endMinute ≤ 1260 ∧
    designatedArea = true ∧ noise ≤ applicableLimit

theorem parkActivityMeetsTimeAreaAndNoiseRules (startMinute endMinute noise limit : Nat)
    (startsOnTime : 360 ≤ startMinute) (ordered : startMinute ≤ endMinute)
    (endsOnTime : endMinute ≤ 1260) (withinLimit : noise ≤ limit) :
    parkActivityRequirementsMet startMinute endMinute noise limit true :=
  ⟨startsOnTime, ordered, endsOnTime, rfl, withinLimit⟩

example : parkActivityRequirementsMet 360 1260 55 55 true := by
  unfold parkActivityRequirementsMet
  decide
example : ¬ parkActivityRequirementsMet 360 1261 55 55 true := by
  unfold parkActivityRequirementsMet
  decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市城市公园条例»
