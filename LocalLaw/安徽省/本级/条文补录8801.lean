import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第十三条（节选）　临近公路规划和新建村镇、开发区以及农贸市场等，应当与公路保持规定的距离，并在公路一侧与公路垂直布局，
明示并列义务同案核对
-/
def check_1546c9175fe3_13 : Rule :=
  ⟨"临近公路规划和新建村镇、开发区以及农贸市场等，应当", "与公路保持规定的距离", "在公路一侧与公路垂直布局"⟩
theorem rule_1546c9175fe3_13 (e : Evidence) :
    review check_1546c9175fe3_13 e = .both ↔ e.scope = .yes ∧ e.record check_1546c9175fe3_13.first = .yes ∧
    e.record check_1546c9175fe3_13.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_1546c9175fe3_13 e
example : tests check_1546c9175fe3_13 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
