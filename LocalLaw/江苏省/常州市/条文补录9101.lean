import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第七十四条（节选）　基层立法联系点所在单位、常务委员会及相关工作机构应当为基层立法联系点开展工作提供保障和支持。
义务履行逐份记录核对
-/
def check_35f278c2ae71_74 : Rule :=
  ⟨"基层立法联系点所在单位、常务委员会及相关工作机构", .duty, "为基层立法联系点开展工作提供保障和支持"⟩
theorem rule_35f278c2ae71_74 (s allSeen : Fact) (xs : List Entry) :
    (review check_35f278c2ae71_74 s allSeen xs = positive check_35f278c2ae71_74.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_35f278c2ae71_74 x) ∧
    (review check_35f278c2ae71_74 s allSeen xs = negative check_35f278c2ae71_74.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_35f278c2ae71_74 xs = .no) :=
  ⟨positive_iff check_35f278c2ae71_74 s allSeen xs, negative_iff check_35f278c2ae71_74 s allSeen xs⟩
example : tests check_35f278c2ae71_74 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第三十九条（节选）　市、辖市（区）人民政府应当在年度土地供应计划中统筹安排旅游业发展用地，优先保障旅游重点项目用地。
义务履行逐份记录核对
-/
def check_e3a47bcb1548_39 : Rule :=
  ⟨"市、辖市（区）人民政府", .duty, "在年度土地供应计划中统筹安排旅游业发展用地，优先保障旅游重点项目用地"⟩
theorem rule_e3a47bcb1548_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_e3a47bcb1548_39 s allSeen xs = positive check_e3a47bcb1548_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e3a47bcb1548_39 x) ∧
    (review check_e3a47bcb1548_39 s allSeen xs = negative check_e3a47bcb1548_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e3a47bcb1548_39 xs = .no) :=
  ⟨positive_iff check_e3a47bcb1548_39 s allSeen xs, negative_iff check_e3a47bcb1548_39 s allSeen xs⟩
example : tests check_e3a47bcb1548_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第三十四条（节选）　农业农村、商务、市场监督管理等部门应当在农产品产地、集贸市场和超市等场所，推进洁净农副产品进城、净菜上市。
义务履行逐份记录核对
-/
def check_677d81819e91_34 : Rule :=
  ⟨"农业农村、商务、市场监督管理等部门", .duty, "在农产品产地、集贸市场和超市等场所，推进洁净农副产品进城、净菜上市"⟩
theorem rule_677d81819e91_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_677d81819e91_34 s allSeen xs = positive check_677d81819e91_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_677d81819e91_34 x) ∧
    (review check_677d81819e91_34 s allSeen xs = negative check_677d81819e91_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_677d81819e91_34 xs = .no) :=
  ⟨positive_iff check_677d81819e91_34 s allSeen xs, negative_iff check_677d81819e91_34 s allSeen xs⟩
example : tests check_677d81819e91_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第六条（节选）　高等学校、科研机构、企业、科技服务机构以及行业协会、学会、商会、学术联盟等社会组织应当发挥在创新链相关环节中的作用，积极实施科技创新活动，形成共同推进科技创新的合力。
义务履行逐份记录核对
-/
def check_b13862ed2e0b_6 : Rule :=
  ⟨"高等学校、科研机构、企业、科技服务机构以及行业协会、学会、商会、学术联盟等社会组织", .duty, "发挥在创新链相关环节中的作用，积极实施科技创新活动，形成共同推进科技创新的合力"⟩
theorem rule_b13862ed2e0b_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_b13862ed2e0b_6 s allSeen xs = positive check_b13862ed2e0b_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b13862ed2e0b_6 x) ∧
    (review check_b13862ed2e0b_6 s allSeen xs = negative check_b13862ed2e0b_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b13862ed2e0b_6 xs = .no) :=
  ⟨positive_iff check_b13862ed2e0b_6 s allSeen xs, negative_iff check_b13862ed2e0b_6 s allSeen xs⟩
example : tests check_b13862ed2e0b_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第九条（节选）　市、县级市（区）人民政府应当重点围绕本地区优先发展的产业和领域，建立和完善基础研究、应用研究和成果转化体系。
义务履行逐份记录核对
-/
def check_b13862ed2e0b_9 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, "重点围绕本地区优先发展的产业和领域，建立和完善基础研究、应用研究和成果转化体系"⟩
theorem rule_b13862ed2e0b_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_b13862ed2e0b_9 s allSeen xs = positive check_b13862ed2e0b_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b13862ed2e0b_9 x) ∧
    (review check_b13862ed2e0b_9 s allSeen xs = negative check_b13862ed2e0b_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b13862ed2e0b_9 xs = .no) :=
  ⟨positive_iff check_b13862ed2e0b_9 s allSeen xs, negative_iff check_b13862ed2e0b_9 s allSeen xs⟩
example : tests check_b13862ed2e0b_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十三条（节选）　市、县级市（区）人民政府应当根据区域定位和优势，建立面向区域发展的科技创新与发展机制，探索具有区域特色的科技创新发展路径。
义务履行逐份记录核对
-/
def check_b13862ed2e0b_43 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, "根据区域定位和优势，建立面向区域发展的科技创新与发展机制，探索具有区域特色的科技创新发展路径"⟩
theorem rule_b13862ed2e0b_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_b13862ed2e0b_43 s allSeen xs = positive check_b13862ed2e0b_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b13862ed2e0b_43 x) ∧
    (review check_b13862ed2e0b_43 s allSeen xs = negative check_b13862ed2e0b_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b13862ed2e0b_43 xs = .no) :=
  ⟨positive_iff check_b13862ed2e0b_43 s allSeen xs, negative_iff check_b13862ed2e0b_43 s allSeen xs⟩
example : tests check_b13862ed2e0b_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
