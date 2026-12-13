import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第十二条（节选）　发展改革、自然资源和规划、住房和城乡建设等主管部门应当从项目立项、产业用地、规划建设等方面加大对东坡文化资源保护支持力度。
义务履行逐份记录核对
-/
def check_8065ca860bdc_12 : Rule :=
  ⟨"发展改革、自然资源和规划、住房和城乡建设等主管部门", .duty, "从项目立项、产业用地、规划建设等方面加大对东坡文化资源保护支持力度"⟩
theorem rule_8065ca860bdc_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_8065ca860bdc_12 s allSeen xs = positive check_8065ca860bdc_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8065ca860bdc_12 x) ∧
    (review check_8065ca860bdc_12 s allSeen xs = negative check_8065ca860bdc_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8065ca860bdc_12 xs = .no) :=
  ⟨positive_iff check_8065ca860bdc_12 s allSeen xs, negative_iff check_8065ca860bdc_12 s allSeen xs⟩
example : tests check_8065ca860bdc_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第二十七条（节选）　信用体系建设各有关部门应当以公共信用信息综合评价结果等为依据，制定本行业、本领域信用分级分类监管标准。
义务履行逐份记录核对
-/
def check_ad6a04e1e67a_27 : Rule :=
  ⟨"信用体系建设各有关部门", .duty, "以公共信用信息综合评价结果等为依据，制定本行业、本领域信用分级分类监管标准"⟩
theorem rule_ad6a04e1e67a_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_ad6a04e1e67a_27 s allSeen xs = positive check_ad6a04e1e67a_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ad6a04e1e67a_27 x) ∧
    (review check_ad6a04e1e67a_27 s allSeen xs = negative check_ad6a04e1e67a_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ad6a04e1e67a_27 xs = .no) :=
  ⟨positive_iff check_ad6a04e1e67a_27 s allSeen xs, negative_iff check_ad6a04e1e67a_27 s allSeen xs⟩
example : tests check_ad6a04e1e67a_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五十五条（节选）　市人大常委会应当根据法律、法规或者经济社会发展需要，及时组织有关专门委员会、常委会有关工作机构、市人民政府有关部门和相关组织清理地方性法规。
义务履行逐份记录核对
-/
def check_739ad2d3b121_55 : Rule :=
  ⟨"市人大常委会", .duty, "根据法律、法规或者经济社会发展需要，及时组织有关专门委员会、常委会有关工作机构、市人民政府有关部门和相关组织清理地方性法规"⟩
theorem rule_739ad2d3b121_55 (s allSeen : Fact) (xs : List Entry) :
    (review check_739ad2d3b121_55 s allSeen xs = positive check_739ad2d3b121_55.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_739ad2d3b121_55 x) ∧
    (review check_739ad2d3b121_55 s allSeen xs = negative check_739ad2d3b121_55.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_739ad2d3b121_55 xs = .no) :=
  ⟨positive_iff check_739ad2d3b121_55 s allSeen xs, negative_iff check_739ad2d3b121_55 s allSeen xs⟩
example : tests check_739ad2d3b121_55 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
