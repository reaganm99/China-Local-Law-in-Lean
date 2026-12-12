import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第二十一条（节选）　生态公益林划定的区域由县级以上林业行政主管部门提出，报同级人民政府批准后公布，
报批后单项程序核对
-/
def check_c6b6ef9adba5_21 : Rule := ⟨"生态公益林划定的区域由县级以上林业行政主管部门提出，", "报", "同级人民政府", .approval, .publish, none⟩
theorem rule_c6b6ef9adba5_21 (e : Evidence) : review check_c6b6ef9adba5_21 e = .met ↔ inOrder check_c6b6ef9adba5_21 e :=
  ordered_iff check_c6b6ef9adba5_21 e
example : tests check_c6b6ef9adba5_21 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第三十五条（节选）　市、县（市）自然资源和规划主管部门应当根据本行政区域近期保护和建设规划和年度国民经济和社会发展计划，按照节约集约利用、有序开发、综合平衡的原则，编制国土空间年度实施计划，落实、分解近期保护和建设规划任务，并报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_b3a1bd18e58b_35 : Rule := ⟨"市、县（市）自然资源和规划主管部门应当根据本行政区域近期保护和建设规划和年度国民经济和社会发展计划，按照节约集约利用、有序开发、综合平衡的原则，编制国土空间年度实施计划，落实、分解近期保护和建设规划任务，并", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_b3a1bd18e58b_35 (e : Evidence) : review check_b3a1bd18e58b_35 e = .met ↔ inOrder check_b3a1bd18e58b_35 e :=
  ordered_iff check_b3a1bd18e58b_35 e
example : tests check_b3a1bd18e58b_35 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第八条（节选）　水资源开发利用和保护规划（含城市供水水源规划、地下水开发利用规划、水资源保护规划等）由县级以上水行政主管部门会同有关部门编制，报本级人民政府批准后执行，
报批后单项程序核对
-/
def check_684860845023_8 : Rule := ⟨"水资源开发利用和保护规划（含城市供水水源规划、地下水开发利用规划、水资源保护规划等）由县级以上水行政主管部门会同有关部门编制，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_684860845023_8 (e : Evidence) : review check_684860845023_8 e = .met ↔ inOrder check_684860845023_8 e :=
  ordered_iff check_684860845023_8 e
example : tests check_684860845023_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第七条（节选）　市、县（市）燃气主管部门应当会同发展和改革、自然资源和规划等部门，根据本行政区域国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气专项规划编制本行政区域的燃气专项规划，报同级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_96e9ff15fea7_7 : Rule := ⟨"市、县（市）燃气主管部门应当会同发展和改革、自然资源和规划等部门，根据本行政区域国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气专项规划编制本行政区域的燃气专项规划，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_96e9ff15fea7_7 (e : Evidence) : review check_96e9ff15fea7_7 e = .met ↔ inOrder check_96e9ff15fea7_7 e :=
  ordered_iff check_96e9ff15fea7_7 e
example : tests check_96e9ff15fea7_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
