import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第六条（节选）　市人民政府根据控制吸烟工作实际需要，可以对相关主管部门履行控制吸烟工作的监督执法职责予以调整，并向社会公布。
选项中的两项关联记录
-/
def check_c628b85c2c8b_6 : Rule :=
  ⟨"市人民政府根据控制吸烟工作实际需要，可以对相关主管部门履行控制吸烟工作的监督执法职责予以调整，并向社会公布。", .option, "对相关主管部门履行控制吸烟工作的监督执法职责予以调整", "向社会公布"⟩
theorem rule_c628b85c2c8b_6 (e : Evidence)
    (hs : e.scope check_c628b85c2c8b_6.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_c628b85c2c8b_6 e = .optionTaken ↔
      e.recorded check_c628b85c2c8b_6.first = .yes ∧ e.recorded check_c628b85c2c8b_6.second = .yes :=
  complete_iff check_c628b85c2c8b_6 e hs hm
example : tests check_c628b85c2c8b_6 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
