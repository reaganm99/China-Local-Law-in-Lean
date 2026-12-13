import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第六条（节选）　单位和个人应当按照有关规定履行植树或者其他绿化义务。
按明文援引核对办理
-/
def check_ee089d6b8452_6 : Rule :=
  ⟨"单位和个人应当", "按照", "有关规定", "履行植树或者其他绿化义务", .direct⟩
theorem rule_ee089d6b8452_6 (e : Evidence) :
    review check_ee089d6b8452_6 e = success check_ee089d6b8452_6.mode ↔
    e.scope check_ee089d6b8452_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ee089d6b8452_6.authority = .yes ∧ e.version check_ee089d6b8452_6.authority = .yes ∧
    route check_ee089d6b8452_6 e = .yes ∧ e.performed check_ee089d6b8452_6.act = .yes ∧
    e.conformity check_ee089d6b8452_6.authority check_ee089d6b8452_6.act = .yes :=
  success_iff check_ee089d6b8452_6 e
example : tests check_ee089d6b8452_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十三条（节选）　对被认定为产教融合型企业的，按照有关规定给予金融、财政、土地等支持，落实教育费附加、地方教育附加减免以及其他税费优惠。
按明文援引核对办理
-/
def check_e7f245f3fbe7_23 : Rule :=
  ⟨"对被认定为产教融合型企业的，", "按照", "有关规定", "给予金融、财政、土地等支持，落实教育费附加、地方教育附加减免以及其他税费优惠", .direct⟩
theorem rule_e7f245f3fbe7_23 (e : Evidence) :
    review check_e7f245f3fbe7_23 e = success check_e7f245f3fbe7_23.mode ↔
    e.scope check_e7f245f3fbe7_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e7f245f3fbe7_23.authority = .yes ∧ e.version check_e7f245f3fbe7_23.authority = .yes ∧
    route check_e7f245f3fbe7_23 e = .yes ∧ e.performed check_e7f245f3fbe7_23.act = .yes ∧
    e.conformity check_e7f245f3fbe7_23.authority check_e7f245f3fbe7_23.act = .yes :=
  success_iff check_e7f245f3fbe7_23 e
example : tests check_e7f245f3fbe7_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
