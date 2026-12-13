import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第四条（节选）　农村集体经济组织及其成员有保护集体资产的权利和义务。
明文权利的行使记录
-/
def check_7fdd8cbc6f7a_4 : Rule :=
  ⟨"农村集体经济组织及其成员", "本分句依上下文确定的适用主体", "", "保护集体资产", .right⟩
theorem rule_7fdd8cbc6f7a_4 (e : Evidence) :
    review check_7fdd8cbc6f7a_4 e = outcome check_7fdd8cbc6f7a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fdd8cbc6f7a_4.context = .yes ∧ e.party check_7fdd8cbc6f7a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fdd8cbc6f7a_4.action = .yes ∧ qualification check_7fdd8cbc6f7a_4 e = .yes :=
  review_iff check_7fdd8cbc6f7a_4 e
example : tests check_7fdd8cbc6f7a_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十四条（节选）　集体资产的经营者，享有合同规定的经营权和收益权，有管理、保护和按照合同规定的用途合理利用集体资产的权利和义务。
明文权利的行使记录
-/
def check_7fdd8cbc6f7a_14 : Rule :=
  ⟨"集体资产的经营者，享有合同规定的经营权和收益权，", "本分句依上下文确定的适用主体", "", "管理、保护和按照合同规定的用途合理利用集体资产", .right⟩
theorem rule_7fdd8cbc6f7a_14 (e : Evidence) :
    review check_7fdd8cbc6f7a_14 e = outcome check_7fdd8cbc6f7a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fdd8cbc6f7a_14.context = .yes ∧ e.party check_7fdd8cbc6f7a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fdd8cbc6f7a_14.action = .yes ∧ qualification check_7fdd8cbc6f7a_14 e = .yes :=
  review_iff check_7fdd8cbc6f7a_14 e
example : tests check_7fdd8cbc6f7a_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第八条（节选）　公民、法人和其他组织依法享有要求减轻和消除污染危害、享受良好环境、知悉环境信息、参与和监督环境保护的权利，
明文权利的行使记录
-/
def check_bb557d6e4999_8 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "要求减轻和消除污染危害、享受良好环境、知悉环境信息、参与和监督环境保护", .right⟩
theorem rule_bb557d6e4999_8 (e : Evidence) :
    review check_bb557d6e4999_8 e = outcome check_bb557d6e4999_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb557d6e4999_8.context = .yes ∧ e.party check_bb557d6e4999_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb557d6e4999_8.action = .yes ∧ qualification check_bb557d6e4999_8 e = .yes :=
  review_iff check_bb557d6e4999_8 e
example : tests check_bb557d6e4999_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
