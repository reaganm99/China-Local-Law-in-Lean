import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第十七条（节选）　市、县人民政府文化广电和旅游主管部门应当将具备参观条件的赫哲族鱼皮技艺制作、经营场所纳入当地旅游示范点。
层级履行核对
-/
def check_deaf38dfb11d_17 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "文化广电和旅游主管部门"), false, .duty, "将具备参观条件的赫哲族鱼皮技艺制作、经营场所纳入当地旅游示范点"⟩
theorem rule_deaf38dfb11d_17 (e : Evidence) :
    review check_deaf38dfb11d_17 e = .differentLevel ↔
    (e check_deaf38dfb11d_17).area = .yes ∧ ∃ k, (e check_deaf38dfb11d_17).category = some k ∧
      k ∉ check_deaf38dfb11d_17.named := other_level_iff check_deaf38dfb11d_17 e
example : tests check_deaf38dfb11d_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
