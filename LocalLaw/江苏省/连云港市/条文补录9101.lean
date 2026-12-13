import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十条（节选）　市、东海县发展和改革、工业和信息化、科技等部门应当采取措施，支持高等学校、科研机构、行业协会、企业以及其他社会力量开展水晶相关基础研究和性能、功能开发，增强原始创新能力和技术储备。
义务履行逐份记录核对
-/
def check_8bf48785989b_30 : Rule :=
  ⟨"市、东海县发展和改革、工业和信息化、科技等部门", .duty, "采取措施，支持高等学校、科研机构、行业协会、企业以及其他社会力量开展水晶相关基础研究和性能、功能开发，增强原始创新能力和技术储备"⟩
theorem rule_8bf48785989b_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_8bf48785989b_30 s allSeen xs = positive check_8bf48785989b_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8bf48785989b_30 x) ∧
    (review check_8bf48785989b_30 s allSeen xs = negative check_8bf48785989b_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8bf48785989b_30 xs = .no) :=
  ⟨positive_iff check_8bf48785989b_30 s allSeen xs, negative_iff check_8bf48785989b_30 s allSeen xs⟩
example : tests check_8bf48785989b_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第二十五条（节选）　居家和社区养老服务组织应当配备与服务项目相适应的设施设备、场所和工作人员；
义务履行逐份记录核对
-/
def check_fa42ff21b7f9_25 : Rule :=
  ⟨"居家和社区养老服务组织", .duty, "配备与服务项目相适应的设施设备、场所和工作人员"⟩
theorem rule_fa42ff21b7f9_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_fa42ff21b7f9_25 s allSeen xs = positive check_fa42ff21b7f9_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fa42ff21b7f9_25 x) ∧
    (review check_fa42ff21b7f9_25 s allSeen xs = negative check_fa42ff21b7f9_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fa42ff21b7f9_25 xs = .no) :=
  ⟨positive_iff check_fa42ff21b7f9_25 s allSeen xs, negative_iff check_fa42ff21b7f9_25 s allSeen xs⟩
example : tests check_fa42ff21b7f9_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第十二条（节选）　街道办事处、乡镇人民政府应当向责任人制发市容和环境卫生责任告知书，告知责任区范围、标准、要求、责任。
义务履行逐份记录核对
-/
def check_0159163edfa0_12 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, "向责任人制发市容和环境卫生责任告知书，告知责任区范围、标准、要求、责任"⟩
theorem rule_0159163edfa0_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_0159163edfa0_12 s allSeen xs = positive check_0159163edfa0_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0159163edfa0_12 x) ∧
    (review check_0159163edfa0_12 s allSeen xs = negative check_0159163edfa0_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0159163edfa0_12 xs = .no) :=
  ⟨positive_iff check_0159163edfa0_12 s allSeen xs, negative_iff check_0159163edfa0_12 s allSeen xs⟩
example : tests check_0159163edfa0_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第三十二条（节选）　本市大中专院校可以将学生献血或者参加献血社会实践活动纳入有关考核加分。
可选行为逐份记录核对
-/
def check_2a7c3c549887_32 : Rule :=
  ⟨"本市大中专院校", .permission, "将学生献血或者参加献血社会实践活动纳入有关考核加分"⟩
theorem rule_2a7c3c549887_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_2a7c3c549887_32 s allSeen xs = positive check_2a7c3c549887_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2a7c3c549887_32 x) ∧
    (review check_2a7c3c549887_32 s allSeen xs = negative check_2a7c3c549887_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2a7c3c549887_32 xs = .no) :=
  ⟨positive_iff check_2a7c3c549887_32 s allSeen xs, negative_iff check_2a7c3c549887_32 s allSeen xs⟩
example : tests check_2a7c3c549887_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
