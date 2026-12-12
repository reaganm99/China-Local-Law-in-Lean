import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第二十条（节选）　鼓励采用互联网等信息化手段，加强对食品来源、采购、加工制作全过程的监督。
单项政策用词核对
-/
def check_04e56690c44c_20 : Rule :=
  ⟨"", "采用互联网等信息化手段，加强对食品来源、采购、加工制作全过程的监督", .encourage, none⟩
theorem rule_04e56690c44c_20 (e : Evidence) (t : Term) :
    review check_04e56690c44c_20 e t = .stated ↔
    e.applies check_04e56690c44c_20 = .yes ∧ e.matchesTopic check_04e56690c44c_20 = .yes ∧
    (t = check_04e56690c44c_20.main ∨ check_04e56690c44c_20.paired = some t) :=
  stated_iff check_04e56690c44c_20 e t
example : tests check_04e56690c44c_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第十七条（节选）　鼓励大型商场、超市、影剧院等经营性场所停车场，在经营时段向在场所内进行消费的公众免收停车费用，在闲置时段向公众免费开放。
单项政策用词核对
-/
def check_7656ce213235_17 : Rule :=
  ⟨"", "大型商场、超市、影剧院等经营性场所停车场，在经营时段向在场所内进行消费的公众免收停车费用，在闲置时段向公众免费开放", .encourage, none⟩
theorem rule_7656ce213235_17 (e : Evidence) (t : Term) :
    review check_7656ce213235_17 e t = .stated ↔
    e.applies check_7656ce213235_17 = .yes ∧ e.matchesTopic check_7656ce213235_17 = .yes ∧
    (t = check_7656ce213235_17.main ∨ check_7656ce213235_17.paired = some t) :=
  stated_iff check_7656ce213235_17 e t
example : tests check_7656ce213235_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
