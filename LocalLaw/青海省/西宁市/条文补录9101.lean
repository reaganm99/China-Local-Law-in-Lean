import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第四十七条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以提前介入政府有关部门和其他机构承担的地方性法规起草工作，参与或者组织调研论证，提出意见建议。
可选行为逐份记录核对
-/
def check_7e740532c39c_47 : Rule :=
  ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", .permission, "提前介入政府有关部门和其他机构承担的地方性法规起草工作，参与或者组织调研论证，提出意见建议"⟩
theorem rule_7e740532c39c_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_7e740532c39c_47 s allSeen xs = positive check_7e740532c39c_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7e740532c39c_47 x) ∧
    (review check_7e740532c39c_47 s allSeen xs = negative check_7e740532c39c_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7e740532c39c_47 xs = .no) :=
  ⟨positive_iff check_7e740532c39c_47 s allSeen xs, negative_iff check_7e740532c39c_47 s allSeen xs⟩
example : tests check_7e740532c39c_47 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第四十条（节选）　市、县、乡、镇人民政府应当向同级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督。
义务履行逐份记录核对
-/
def check_162beafa22b5_40 : Rule :=
  ⟨"市、县、乡、镇人民政府", .duty, "向同级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督"⟩
theorem rule_162beafa22b5_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_162beafa22b5_40 s allSeen xs = positive check_162beafa22b5_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_162beafa22b5_40 x) ∧
    (review check_162beafa22b5_40 s allSeen xs = negative check_162beafa22b5_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_162beafa22b5_40 xs = .no) :=
  ⟨positive_iff check_162beafa22b5_40 s allSeen xs, negative_iff check_162beafa22b5_40 s allSeen xs⟩
example : tests check_162beafa22b5_40 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十四条（节选）　建设单位或者个人应当在工程竣工验收后６个月内，向城建档案馆（室）移交一套符合规定的工程建设档案。
义务履行逐份记录核对
-/
def check_a064dd8dea17_14 : Rule :=
  ⟨"建设单位或者个人", .duty, "在工程竣工验收后６个月内，向城建档案馆（室）移交一套符合规定的工程建设档案"⟩
theorem rule_a064dd8dea17_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_a064dd8dea17_14 s allSeen xs = positive check_a064dd8dea17_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a064dd8dea17_14 x) ∧
    (review check_a064dd8dea17_14 s allSeen xs = negative check_a064dd8dea17_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a064dd8dea17_14 xs = .no) :=
  ⟨positive_iff check_a064dd8dea17_14 s allSeen xs, negative_iff check_a064dd8dea17_14 s allSeen xs⟩
example : tests check_a064dd8dea17_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第三十四条（节选）　市人民政府可以根据本条例和本市有诉必应马上办工作实际情况制定实施办法。
可选行为逐份记录核对
-/
def check_2940e00c9d87_34 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例和本市有诉必应马上办工作实际情况制定实施办法"⟩
theorem rule_2940e00c9d87_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_2940e00c9d87_34 s allSeen xs = positive check_2940e00c9d87_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2940e00c9d87_34 x) ∧
    (review check_2940e00c9d87_34 s allSeen xs = negative check_2940e00c9d87_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2940e00c9d87_34 xs = .no) :=
  ⟨positive_iff check_2940e00c9d87_34 s allSeen xs, negative_iff check_2940e00c9d87_34 s allSeen xs⟩
example : tests check_2940e00c9d87_34 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第四十三条（节选）　市、县（区）城市管理主管部门应当对单位和个人实施生活垃圾分类投放、收集、运输以及处置的情况进行监督检查，并及时向社会公布，接受社会监督。
义务履行逐份记录核对
-/
def check_31c67b253720_43 : Rule :=
  ⟨"市、县（区）城市管理主管部门", .duty, "对单位和个人实施生活垃圾分类投放、收集、运输以及处置的情况进行监督检查，并及时向社会公布，接受社会监督"⟩
theorem rule_31c67b253720_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_31c67b253720_43 s allSeen xs = positive check_31c67b253720_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_31c67b253720_43 x) ∧
    (review check_31c67b253720_43 s allSeen xs = negative check_31c67b253720_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_31c67b253720_43 xs = .no) :=
  ⟨positive_iff check_31c67b253720_43 s allSeen xs, negative_iff check_31c67b253720_43 s allSeen xs⟩
example : tests check_31c67b253720_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
