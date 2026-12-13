import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第五条（节选）　公民、法人和其他组织享有获取、监督、评价公共法律服务和对公共法律服务提出建议的权利。
明文权利的行使记录
-/
def check_bd33d7233293_5 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "获取、监督、评价公共法律服务和对公共法律服务提出建议", .right⟩
theorem rule_bd33d7233293_5 (e : Evidence) :
    review check_bd33d7233293_5 e = outcome check_bd33d7233293_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd33d7233293_5.context = .yes ∧ e.party check_bd33d7233293_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd33d7233293_5.action = .yes ∧ qualification check_bd33d7233293_5 e = .yes :=
  review_iff check_bd33d7233293_5 e
example : tests check_bd33d7233293_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第五条（节选）　农村集体经济组织及其成员有保护集体资产的权利和义务。
明文权利的行使记录
-/
def check_bf2ee9bb75b2_5 : Rule :=
  ⟨"农村集体经济组织及其成员", "本分句依上下文确定的适用主体", "", "保护集体资产", .right⟩
theorem rule_bf2ee9bb75b2_5 (e : Evidence) :
    review check_bf2ee9bb75b2_5 e = outcome check_bf2ee9bb75b2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2ee9bb75b2_5.context = .yes ∧ e.party check_bf2ee9bb75b2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2ee9bb75b2_5.action = .yes ∧ qualification check_bf2ee9bb75b2_5 e = .yes :=
  review_iff check_bf2ee9bb75b2_5 e
example : tests check_bf2ee9bb75b2_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第四条（节选）　凡在企业、事业单位、机关、社会组织（以下统称用人单位）中以工资收入为主要生活来源的劳动者，均有依法参加和组织工会的权利。
明文权利的行使记录
-/
def check_6d2ca807370c_4 : Rule :=
  ⟨"凡在企业、事业单位、机关、社会组织（以下统称用人单位）中以工资收入为主要生活来源的劳动者，", "本分句依上下文确定的适用主体", "", "依法参加和组织工会", .right⟩
theorem rule_6d2ca807370c_4 (e : Evidence) :
    review check_6d2ca807370c_4 e = outcome check_6d2ca807370c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d2ca807370c_4.context = .yes ∧ e.party check_6d2ca807370c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d2ca807370c_4.action = .yes ∧ qualification check_6d2ca807370c_4 e = .yes :=
  review_iff check_6d2ca807370c_4 e
example : tests check_6d2ca807370c_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第二条（节选）　残疾人在政治、经济、文化、社会和家庭生活等方面享有同其他公民平等的权利，
明文权利的行使记录
-/
def check_b335d74bc9ca_2 : Rule :=
  ⟨"残疾人在政治、经济、文化、社会和家庭生活等方面", "本分句依上下文确定的适用主体", "", "同其他公民平等", .right⟩
theorem rule_b335d74bc9ca_2 (e : Evidence) :
    review check_b335d74bc9ca_2 e = outcome check_b335d74bc9ca_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b335d74bc9ca_2.context = .yes ∧ e.party check_b335d74bc9ca_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b335d74bc9ca_2.action = .yes ∧ qualification check_b335d74bc9ca_2 e = .yes :=
  review_iff check_b335d74bc9ca_2 e
example : tests check_b335d74bc9ca_2 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
