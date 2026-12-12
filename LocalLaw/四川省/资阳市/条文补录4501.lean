import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第十一条（节选）　市城市管理行政执法部门应当拟订实施市容和环境卫生责任区制度的具体方案，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_c5a06f06bd49_11 : Rule := ⟨"市城市管理行政执法部门应当拟订实施市容和环境卫生责任区制度的具体方案，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_c5a06f06bd49_11 (e : Evidence) : review check_c5a06f06bd49_11 e = .met ↔ inOrder check_c5a06f06bd49_11 e :=
  ordered_iff check_c5a06f06bd49_11 e
example : tests check_c5a06f06bd49_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
