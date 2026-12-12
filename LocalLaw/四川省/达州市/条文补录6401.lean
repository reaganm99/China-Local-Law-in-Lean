import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第十一条（节选）　鼓励按照有关规定合理利用广场、绿地等公共场所的地下空间和人防工程建设公共停车场。
单项政策用词核对
-/
def check_845971afebf1_11 : Rule :=
  ⟨"", "按照有关规定合理利用广场、绿地等公共场所的地下空间和人防工程建设公共停车场", .encourage, none⟩
theorem rule_845971afebf1_11 (e : Evidence) (t : Term) :
    review check_845971afebf1_11 e t = .stated ↔
    e.applies check_845971afebf1_11 = .yes ∧ e.matchesTopic check_845971afebf1_11 = .yes ∧
    (t = check_845971afebf1_11.main ∨ check_845971afebf1_11.paired = some t) :=
  stated_iff check_845971afebf1_11 e t
example : tests check_845971afebf1_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第二十八条（节选）　鼓励专用停车场在保障安全和满足自身停车需求的情况下，面向社会提供停车服务。
单项政策用词核对
-/
def check_845971afebf1_28 : Rule :=
  ⟨"", "专用停车场在保障安全和满足自身停车需求的情况下，面向社会提供停车服务", .encourage, none⟩
theorem rule_845971afebf1_28 (e : Evidence) (t : Term) :
    review check_845971afebf1_28 e t = .stated ↔
    e.applies check_845971afebf1_28 = .yes ∧ e.matchesTopic check_845971afebf1_28 = .yes ∧
    (t = check_845971afebf1_28.main ∨ check_845971afebf1_28.paired = some t) :=
  stated_iff check_845971afebf1_28 e t
example : tests check_845971afebf1_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第二十九条（节选）　鼓励物业服务人为业主依法提供养老、托幼、家政、健康等物业服务合同约定以外的服务项目，服务报酬由双方约定。
单项政策用词核对
-/
def check_098003c0081d_29 : Rule :=
  ⟨"", "物业服务人为业主依法提供养老、托幼、家政、健康等物业服务合同约定以外的服务项目，服务报酬由双方约定", .encourage, none⟩
theorem rule_098003c0081d_29 (e : Evidence) (t : Term) :
    review check_098003c0081d_29 e t = .stated ↔
    e.applies check_098003c0081d_29 = .yes ∧ e.matchesTopic check_098003c0081d_29 = .yes ∧
    (t = check_098003c0081d_29.main ∨ check_098003c0081d_29.paired = some t) :=
  stated_iff check_098003c0081d_29 e t
example : tests check_098003c0081d_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
