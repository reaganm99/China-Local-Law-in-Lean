import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第十九条（节选）　政府投资的水土流失治理工程由市、县（区）水行政主管部门会同发展改革、财政等有关部门组织验收并建立档案，树立标志，落实管护主体。
会同分工核对
-/
def check_6a6006ead327_19 : Rule := ⟨"政府投资的水土流失治理工程", "市、县（区）水行政主管部门", .assignment, .joint, "发展改革、财政等有关部门", "组织验收并建立档案，树立标志，落实管护主体"⟩
theorem rule_6a6006ead327_19 (e : Evidence) :
    review check_6a6006ead327_19 e = outcome .assignment (e check_6a6006ead327_19).performed ∧
      outcome .assignment (e check_6a6006ead327_19).performed ≠ .pending ↔
    corresponds check_6a6006ead327_19 e ∧ outcome .assignment (e check_6a6006ead327_19).performed ≠ .pending :=
  review_iff check_6a6006ead327_19 e
example : tests check_6a6006ead327_19 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第十三条（节选）　其项目的名录和具体实施办法，由市节能主管部门会同有关部门按照国家的规定予以公布。
会同分工核对
-/
def check_8cf206011961_13 : Rule := ⟨"其项目的名录和具体实施办法，", "市节能主管部门", .assignment, .joint, "有关部门", "按照国家的规定予以公布"⟩
theorem rule_8cf206011961_13 (e : Evidence) :
    review check_8cf206011961_13 e = outcome .assignment (e check_8cf206011961_13).performed ∧
      outcome .assignment (e check_8cf206011961_13).performed ≠ .pending ↔
    corresponds check_8cf206011961_13 e ∧ outcome .assignment (e check_8cf206011961_13).performed ≠ .pending :=
  review_iff check_8cf206011961_13 e
example : tests check_8cf206011961_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
