import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第十二条（节选）　户外广告设施设置的技术规范应当明确户外广告设施设置的设计、制作、安装、维护保养、安全检测等具体要求。
明确事项核对
-/
def check_51bfe6fd98bd_12 : Rule := ⟨"户外广告设施设置的技术规范", .specify, none, "明确", "户外广告设施设置的设计、制作、安装、维护保养、安全检测等具体要求", []⟩
theorem rule_51bfe6fd98bd_12 (e : Evidence) :
    review check_51bfe6fd98bd_12 e = .unmet ↔ deficient check_51bfe6fd98bd_12 e :=
  gap_iff check_51bfe6fd98bd_12 e
example : tests check_51bfe6fd98bd_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第十一条（节选）　不涉及新增建设用地的改造提升类项目，住房城乡建设主管部门应当明确海绵城市建设相关管控要求。
明确事项核对
-/
def check_bc4afa78558e_11 : Rule := ⟨"不涉及新增建设用地的改造提升类项目，住房城乡建设主管部门", .specify, none, "明确", "海绵城市建设相关管控要求", []⟩
theorem rule_bc4afa78558e_11 (e : Evidence) :
    review check_bc4afa78558e_11 e = .unmet ↔ deficient check_bc4afa78558e_11 e :=
  gap_iff check_bc4afa78558e_11 e
example : tests check_bc4afa78558e_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
