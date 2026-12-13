import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第二十六条（节选）　在社区生活方面，重点治理下列不文明行为：（一）在城市建成区的临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品；（二）对已竣工交付使用的建筑物进行室内装修活动，未按照规定在限定的作业时间内进行，或者未采取有效措施造成噪声污染；（三）电动自行车（电瓶）进楼入户（不含车库）停放或者充电；（四）占用、堵塞、封闭疏散通道、安全出口或者其他妨碍安全疏散的行为。
列举事项的分项归属
-/
def check_13f2540452ed_26 : Rule :=
  ⟨"在社区生活方面，重点治理下列不文明行为：", .candidate, ["在城市建成区的临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品", "对已竣工交付使用的建筑物进行室内装修活动，未按照规定在限定的作业时间内进行，或者未采取有效措施造成噪声污染", "电动自行车（电瓶）进楼入户（不含车库）停放或者充电", "占用、堵塞、封闭疏散通道、安全出口或者其他妨碍安全疏散的行为"]⟩
theorem rule_13f2540452ed_26 (e : Evidence) :
    confirmed check_13f2540452ed_26 e = true ↔ e.sameCase = true ∧ e.common check_13f2540452ed_26.head = .yes ∧
      (∃ s ∈ check_13f2540452ed_26.items, matched check_13f2540452ed_26 e s = true) ∧
      (requiresAll check_13f2540452ed_26.mode = true → ∀ s ∈ check_13f2540452ed_26.items, accounted check_13f2540452ed_26 e s = true) :=
  confirmed_iff check_13f2540452ed_26 e
set_option maxRecDepth 4096 in
example : tests check_13f2540452ed_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第二十七条（节选）　在生活垃圾分类方面，重点治理下列不文明行为：（一）未在指定地点分类投放；（二）生活垃圾收集、运输单位将已经分类的生活垃圾混装混运。
列举事项的分项归属
-/
def check_13f2540452ed_27 : Rule :=
  ⟨"在生活垃圾分类方面，重点治理下列不文明行为：", .candidate, ["未在指定地点分类投放", "生活垃圾收集、运输单位将已经分类的生活垃圾混装混运"]⟩
theorem rule_13f2540452ed_27 (e : Evidence) :
    confirmed check_13f2540452ed_27 e = true ↔ e.sameCase = true ∧ e.common check_13f2540452ed_27.head = .yes ∧
      (∃ s ∈ check_13f2540452ed_27.items, matched check_13f2540452ed_27 e s = true) ∧
      (requiresAll check_13f2540452ed_27.mode = true → ∀ s ∈ check_13f2540452ed_27.items, accounted check_13f2540452ed_27 e s = true) :=
  confirmed_iff check_13f2540452ed_27 e
set_option maxRecDepth 4096 in
example : tests check_13f2540452ed_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第二十九条（节选）　在网络电信方面，重点治理下列不文明行为：（一）编造、发布和传播虚假、低级庸俗、封建迷信等不良信息；（二）擅自泄露他人信息和隐私；（三）拨打骚扰电话，发送骚扰短信；（四）以发帖、跟帖、转发、评论等方式侮辱、诽谤他人。
列举事项的分项归属
-/
def check_13f2540452ed_29 : Rule :=
  ⟨"在网络电信方面，重点治理下列不文明行为：", .candidate, ["编造、发布和传播虚假、低级庸俗、封建迷信等不良信息", "擅自泄露他人信息和隐私", "拨打骚扰电话，发送骚扰短信", "以发帖、跟帖、转发、评论等方式侮辱、诽谤他人"]⟩
theorem rule_13f2540452ed_29 (e : Evidence) :
    confirmed check_13f2540452ed_29 e = true ↔ e.sameCase = true ∧ e.common check_13f2540452ed_29.head = .yes ∧
      (∃ s ∈ check_13f2540452ed_29.items, matched check_13f2540452ed_29 e s = true) ∧
      (requiresAll check_13f2540452ed_29.mode = true → ∀ s ∈ check_13f2540452ed_29.items, accounted check_13f2540452ed_29 e s = true) :=
  confirmed_iff check_13f2540452ed_29 e
set_option maxRecDepth 4096 in
example : tests check_13f2540452ed_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
