import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十五条（节选）　市、县（区）、乡镇人民政府及有关部门应当引导和扶持企业开发儿童产品或者项目，推进生态农业科普基地、中小学研学基地、中小学环境教育社会实践基地等建设，发展以文旅资源为主导、以城乡特色资源为基础、以丰富儿童精神文化生活为内容的儿童产业。
义务履行逐份记录核对
-/
def check_6fca230784dc_15 : Rule :=
  ⟨"市、县（区）、乡镇人民政府及有关部门", .duty, "引导和扶持企业开发儿童产品或者项目，推进生态农业科普基地、中小学研学基地、中小学环境教育社会实践基地等建设，发展以文旅资源为主导、以城乡特色资源为基础、以丰富儿童精神文化生活为内容的儿童产业"⟩
theorem rule_6fca230784dc_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_6fca230784dc_15 s allSeen xs = positive check_6fca230784dc_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6fca230784dc_15 x) ∧
    (review check_6fca230784dc_15 s allSeen xs = negative check_6fca230784dc_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6fca230784dc_15 xs = .no) :=
  ⟨positive_iff check_6fca230784dc_15 s allSeen xs, negative_iff check_6fca230784dc_15 s allSeen xs⟩
example : tests check_6fca230784dc_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第三十六条（节选）　环境卫生公共设施所有人或者管理人应当对环境卫生公共设施及时进行维护维修，保证环境卫生公共设施完好和正常使用。
义务履行逐份记录核对
-/
def check_8a8b041c14cb_36 : Rule :=
  ⟨"环境卫生公共设施所有人或者管理人", .duty, "对环境卫生公共设施及时进行维护维修，保证环境卫生公共设施完好和正常使用"⟩
theorem rule_8a8b041c14cb_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_8a8b041c14cb_36 s allSeen xs = positive check_8a8b041c14cb_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8a8b041c14cb_36 x) ∧
    (review check_8a8b041c14cb_36 s allSeen xs = negative check_8a8b041c14cb_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8a8b041c14cb_36 xs = .no) :=
  ⟨positive_iff check_8a8b041c14cb_36 s allSeen xs, negative_iff check_8a8b041c14cb_36 s allSeen xs⟩
example : tests check_8a8b041c14cb_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
