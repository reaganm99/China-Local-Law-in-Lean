import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十五条（节选）　文物行政主管部门应当出具考古调查、勘探意见书，
文书及材料核对
-/
def check_0b76e1a64b9a_25 : Rule := ⟨"文物行政主管部门", .submit, none, "出具", "考古调查、勘探意见书", []⟩
theorem rule_0b76e1a64b9a_25 (e : Evidence) :
    review check_0b76e1a64b9a_25 e = .unmet ↔ deficient check_0b76e1a64b9a_25 e :=
  gap_iff check_0b76e1a64b9a_25 e
example : tests check_0b76e1a64b9a_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第十五条（节选）　城市新建、扩建、改建建设工程项目，需要绿化的，其基本建设投资中应当包括配套的绿化建设投资。
明确事项核对
-/
def check_bb090d543ca6_15 : Rule := ⟨"城市新建、扩建、改建建设工程项目，需要绿化的，其基本建设投资中", .specify, none, "包括", "配套的绿化建设投资", []⟩
theorem rule_bb090d543ca6_15 (e : Evidence) :
    review check_bb090d543ca6_15 e = .unmet ↔ deficient check_bb090d543ca6_15 e :=
  gap_iff check_bb090d543ca6_15 e
example : tests check_bb090d543ca6_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第十六条（节选）　建设单位在向市、县（市）自然资源和规划部门申请办理建设工程规划许可证时，建设工程项目包括附属绿化工程的，应当一并提交该附属绿化工程的设计方案。
文书及材料核对
-/
def check_bb090d543ca6_16 : Rule := ⟨"建设单位在向市、县（市）自然资源和规划部门申请办理建设工程规划许可证时，建设工程项目包括附属绿化工程的，", .submit, some "一并", "提交", "该附属绿化工程的设计方案", []⟩
theorem rule_bb090d543ca6_16 (e : Evidence) :
    review check_bb090d543ca6_16 e = .unmet ↔ deficient check_bb090d543ca6_16 e :=
  gap_iff check_bb090d543ca6_16 e
example : tests check_bb090d543ca6_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第十条（节选）　河道名录应当包括河道名称、起止点、长度、流域面积、主要功能、日常管护单位等内容。
明确事项核对
-/
def check_1804721f0bae_10 : Rule := ⟨"河道名录", .specify, none, "包括", "河道名称、起止点、长度、流域面积、主要功能、日常管护单位等内容", []⟩
theorem rule_1804721f0bae_10 (e : Evidence) :
    review check_1804721f0bae_10 e = .unmet ↔ deficient check_1804721f0bae_10 e :=
  gap_iff check_1804721f0bae_10 e
example : tests check_1804721f0bae_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
