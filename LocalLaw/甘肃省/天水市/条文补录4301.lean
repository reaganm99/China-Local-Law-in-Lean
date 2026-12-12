import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第九条（节选）　城市管理行政执法部门履行下列职责:（一）处理影响市容环境卫生的养犬违法行为；（二）负责犬只留检收容场所的管理工作；（三）负责严格管理区内流浪犬的捕捉及投送留检收容场所的工作；（四）其他依法应当履行的职责。
逐项分工核对
-/
def check_00d8551127d1_9 : Rule := ⟨.responsibility, "城市管理行政执法部门履行下列职责:", ["处理影响市容环境卫生的养犬违法行为", "负责犬只留检收容场所的管理工作", "负责严格管理区内流浪犬的捕捉及投送留检收容场所的工作", "其他依法应当履行的职责"]⟩
theorem rule_00d8551127d1_9 (e : Evidence) (k : Nat) (s : String) (h : check_00d8551127d1_9.items[k]? = some s) :
    (review check_00d8551127d1_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_00d8551127d1_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_00d8551127d1_9 e k s h, applicable check_00d8551127d1_9 e k s h⟩
example : probes check_00d8551127d1_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第十六条（节选）　不得有下列损害古树名木的行为：（一）在树上刻划、张贴或者悬挂物品；（二）借树木作为支撑物或者固定物；（三）攀树、折枝、挖根、摘采果实种子或者剥损树枝、树干、树皮；（四）距树冠垂直投影五米的范围内堆放物料、挖坑取土、兴建临时设施建筑、倾倒有害污水、污物垃圾，动用明火或者排放烟气；（五）擅自移植、砍伐、转让买卖；（六）其他影响古树名木正常生长的行为。
逐项禁令核对
-/
def check_218e73942c8d_16 : Rule := ⟨.prohibition, "不得有下列损害古树名木的行为：", ["在树上刻划、张贴或者悬挂物品", "借树木作为支撑物或者固定物", "攀树、折枝、挖根、摘采果实种子或者剥损树枝、树干、树皮", "距树冠垂直投影五米的范围内堆放物料、挖坑取土、兴建临时设施建筑、倾倒有害污水、污物垃圾，动用明火或者排放烟气", "擅自移植、砍伐、转让买卖", "其他影响古树名木正常生长的行为"]⟩
theorem rule_218e73942c8d_16 (e : Evidence) (k : Nat) (s : String) (h : check_218e73942c8d_16.items[k]? = some s) :
    (review check_218e73942c8d_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_218e73942c8d_16 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_218e73942c8d_16 e k s h, applicable check_218e73942c8d_16 e k s h⟩
example : probes check_218e73942c8d_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
