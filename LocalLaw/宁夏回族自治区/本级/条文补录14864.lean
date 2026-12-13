import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第二条（节选）　本条例所称厂务公开，是指企业依照本条例规定，通过一定形式和程序向职工公开本单位的重大决策、生产经营管理和建设等重大问题，涉及职工切身利益和廉政建设的事项，接受职工监督的民主管理制度。
按明文援引核对办理
-/
def check_09f06efc14a4_2 : Rule :=
  ⟨"本条例所称厂务公开，是指企业", "依照", "本条例规定", "通过一定形式和程序向职工公开本单位的重大决策、生产经营管理和建设等重大问题，涉及职工切身利益和廉政建设的事项，接受职工监督的民主管理制度", .direct⟩
theorem rule_09f06efc14a4_2 (e : Evidence) :
    review check_09f06efc14a4_2 e = success check_09f06efc14a4_2.mode ↔
    e.scope check_09f06efc14a4_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_09f06efc14a4_2.authority = .yes ∧ e.version check_09f06efc14a4_2.authority = .yes ∧
    route check_09f06efc14a4_2 e = .yes ∧ e.performed check_09f06efc14a4_2.act = .yes ∧
    e.conformity check_09f06efc14a4_2.authority check_09f06efc14a4_2.act = .yes :=
  success_iff check_09f06efc14a4_2 e
example : tests check_09f06efc14a4_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
