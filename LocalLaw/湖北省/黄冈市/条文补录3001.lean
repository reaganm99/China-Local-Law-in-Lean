import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第十七条（节选）　新区开发、旧城改造、工业区、商业区、机场、车站、码头、旅游景点等建设规划，应当包含设置环境卫生设施的内容。
明确事项核对
-/
def check_4a8c5ce4c918_17 : Rule := ⟨"新区开发、旧城改造、工业区、商业区、机场、车站、码头、旅游景点等建设规划，", .specify, none, "包含", "设置环境卫生设施的内容", []⟩
theorem rule_4a8c5ce4c918_17 (e : Evidence) :
    review check_4a8c5ce4c918_17 e = .unmet ↔ deficient check_4a8c5ce4c918_17 e :=
  gap_iff check_4a8c5ce4c918_17 e
example : tests check_4a8c5ce4c918_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
