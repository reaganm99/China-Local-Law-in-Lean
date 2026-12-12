import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十三条（节选）　水资源综合科学考察和调查评价，由县级以上人民政府水行政主管部门会同同级有关部门组织进行。
会同分工核对
-/
def check_f60d1610963a_13 : Rule := ⟨"水资源综合科学考察和调查评价，", "县级以上人民政府水行政主管部门", .assignment, .joint, "同级有关部门", "组织进行"⟩
theorem rule_f60d1610963a_13 (e : Evidence) :
    review check_f60d1610963a_13 e = outcome .assignment (e check_f60d1610963a_13).performed ∧
      outcome .assignment (e check_f60d1610963a_13).performed ≠ .pending ↔
    corresponds check_f60d1610963a_13 e ∧ outcome .assignment (e check_f60d1610963a_13).performed ≠ .pending :=
  review_iff check_f60d1610963a_13 e
example : tests check_f60d1610963a_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第四十二条（节选）　省人民政府发展改革、自然资源、农业农村、粮食和储备主管部门应当会同有关部门，按照规定具体实施对地级以上市落实耕地保护和粮食安全责任制情况的考核。
会同办理义务核对
-/
def check_456221371312_42 : Rule := ⟨"", "省人民政府发展改革、自然资源、农业农村、粮食和储备主管部门", .duty, .joint, "有关部门", "按照规定具体实施对地级以上市落实耕地保护和粮食安全责任制情况的考核"⟩
theorem rule_456221371312_42 (e : Evidence) :
    review check_456221371312_42 e = outcome .duty (e check_456221371312_42).performed ∧
      outcome .duty (e check_456221371312_42).performed ≠ .pending ↔
    corresponds check_456221371312_42 e ∧ outcome .duty (e check_456221371312_42).performed ≠ .pending :=
  review_iff check_456221371312_42 e
example : tests check_456221371312_42 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第七十一条（节选）　工本费标准由省财政部门、发展改革部门会同省交通运输主管部门按照法定程序审批。
会同分工核对
-/
def check_853061e5b1f4_71 : Rule := ⟨"工本费标准", "省财政部门、发展改革部门", .assignment, .joint, "省交通运输主管部门", "按照法定程序审批"⟩
theorem rule_853061e5b1f4_71 (e : Evidence) :
    review check_853061e5b1f4_71 e = outcome .assignment (e check_853061e5b1f4_71).performed ∧
      outcome .assignment (e check_853061e5b1f4_71).performed ≠ .pending ↔
    corresponds check_853061e5b1f4_71 e ∧ outcome .assignment (e check_853061e5b1f4_71).performed ≠ .pending :=
  review_iff check_853061e5b1f4_71 e
example : tests check_853061e5b1f4_71 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第五十条（节选）　发生影响重大的食品安全事故涉及到两个以上辖区的，由上一级人民政府食品安全监督管理部门会同有关部门依法组织事故责任调查。
会同分工核对
-/
def check_963e732d8d37_50 : Rule := ⟨"发生影响重大的食品安全事故涉及到两个以上辖区的，", "上一级人民政府食品安全监督管理部门", .assignment, .joint, "有关部门", "依法组织事故责任调查"⟩
theorem rule_963e732d8d37_50 (e : Evidence) :
    review check_963e732d8d37_50 e = outcome .assignment (e check_963e732d8d37_50).performed ∧
      outcome .assignment (e check_963e732d8d37_50).performed ≠ .pending ↔
    corresponds check_963e732d8d37_50 e ∧ outcome .assignment (e check_963e732d8d37_50).performed ≠ .pending :=
  review_iff check_963e732d8d37_50 e
example : tests check_963e732d8d37_50 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
