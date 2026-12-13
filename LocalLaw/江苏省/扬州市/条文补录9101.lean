import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第十八条（节选）　旅游主管部门应当会同有关部门培育新型乡村旅游业态，指导开发建设旅游度假酒店、汽车营地、康养中心、现代农业主题公园等特色旅游项目。
义务履行逐份记录核对
-/
def check_b96a6069c042_18 : Rule :=
  ⟨"旅游主管部门", .duty, "会同有关部门培育新型乡村旅游业态，指导开发建设旅游度假酒店、汽车营地、康养中心、现代农业主题公园等特色旅游项目"⟩
theorem rule_b96a6069c042_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_b96a6069c042_18 s allSeen xs = positive check_b96a6069c042_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b96a6069c042_18 x) ∧
    (review check_b96a6069c042_18 s allSeen xs = negative check_b96a6069c042_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b96a6069c042_18 xs = .no) :=
  ⟨positive_iff check_b96a6069c042_18 s allSeen xs, negative_iff check_b96a6069c042_18 s allSeen xs⟩
example : tests check_b96a6069c042_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十九条（节选）　市、县（市、区）水行政主管部门、管理委员会应当对河道堤防、涵闸、泵站等建筑物定期检查，加强工程维修、养护。
义务履行逐份记录核对
-/
def check_dbd6dfd775c8_19 : Rule :=
  ⟨"市、县（市、区）水行政主管部门、管理委员会", .duty, "对河道堤防、涵闸、泵站等建筑物定期检查，加强工程维修、养护"⟩
theorem rule_dbd6dfd775c8_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_dbd6dfd775c8_19 s allSeen xs = positive check_dbd6dfd775c8_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dbd6dfd775c8_19 x) ∧
    (review check_dbd6dfd775c8_19 s allSeen xs = negative check_dbd6dfd775c8_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dbd6dfd775c8_19 xs = .no) :=
  ⟨positive_iff check_dbd6dfd775c8_19 s allSeen xs, negative_iff check_dbd6dfd775c8_19 s allSeen xs⟩
example : tests check_dbd6dfd775c8_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第三十七条（节选）　城市管理部门应当在生活垃圾分类宣传日牵头组织生活垃圾分类集中宣传工作。
义务履行逐份记录核对
-/
def check_de53272b50a8_37 : Rule :=
  ⟨"城市管理部门", .duty, "在生活垃圾分类宣传日牵头组织生活垃圾分类集中宣传工作"⟩
theorem rule_de53272b50a8_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_de53272b50a8_37 s allSeen xs = positive check_de53272b50a8_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_de53272b50a8_37 x) ∧
    (review check_de53272b50a8_37 s allSeen xs = negative check_de53272b50a8_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_de53272b50a8_37 xs = .no) :=
  ⟨positive_iff check_de53272b50a8_37 s allSeen xs, negative_iff check_de53272b50a8_37 s allSeen xs⟩
example : tests check_de53272b50a8_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、科学技术协会等人民团体和行业组织、商会等社会组织应当发挥自身优势，联系和服务高技能人才，促进高技能人才发展工作。
义务履行逐份记录核对
-/
def check_e68fea1272ce_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、科学技术协会等人民团体和行业组织、商会等社会组织", .duty, "发挥自身优势，联系和服务高技能人才，促进高技能人才发展工作"⟩
theorem rule_e68fea1272ce_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_e68fea1272ce_6 s allSeen xs = positive check_e68fea1272ce_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e68fea1272ce_6 x) ∧
    (review check_e68fea1272ce_6 s allSeen xs = negative check_e68fea1272ce_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e68fea1272ce_6 xs = .no) :=
  ⟨positive_iff check_e68fea1272ce_6 s allSeen xs, negative_iff check_e68fea1272ce_6 s allSeen xs⟩
example : tests check_e68fea1272ce_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
