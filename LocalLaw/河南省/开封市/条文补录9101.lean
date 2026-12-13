import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第五条（节选）　国家机关、群团组织、企业事业单位、社会组织应当支持和积极参与文明行为促进工作。
义务履行逐份记录核对
-/
def check_5f2e532f03ce_5 : Rule :=
  ⟨"国家机关、群团组织、企业事业单位、社会组织", .duty, "支持和积极参与文明行为促进工作"⟩
theorem rule_5f2e532f03ce_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f2e532f03ce_5 s allSeen xs = positive check_5f2e532f03ce_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f2e532f03ce_5 x) ∧
    (review check_5f2e532f03ce_5 s allSeen xs = negative check_5f2e532f03ce_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f2e532f03ce_5 xs = .no) :=
  ⟨positive_iff check_5f2e532f03ce_5 s allSeen xs, negative_iff check_5f2e532f03ce_5 s allSeen xs⟩
example : tests check_5f2e532f03ce_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二十五条（节选）　尉氏县、祥符区人民政府及其水行政主管部门应当在保障河湖安全、农业灌溉的基础上，结合河湖工程建设整治，在贾鲁河河道管理范围内因地制宜设置必要的公共文化、体育健身、座椅、照明、公共卫生间等便民服务设施。
义务履行逐份记录核对
-/
def check_f66a9407ccef_25 : Rule :=
  ⟨"尉氏县、祥符区人民政府及其水行政主管部门", .duty, "在保障河湖安全、农业灌溉的基础上，结合河湖工程建设整治，在贾鲁河河道管理范围内因地制宜设置必要的公共文化、体育健身、座椅、照明、公共卫生间等便民服务设施"⟩
theorem rule_f66a9407ccef_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_f66a9407ccef_25 s allSeen xs = positive check_f66a9407ccef_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f66a9407ccef_25 x) ∧
    (review check_f66a9407ccef_25 s allSeen xs = negative check_f66a9407ccef_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f66a9407ccef_25 xs = .no) :=
  ⟨positive_iff check_f66a9407ccef_25 s allSeen xs, negative_iff check_f66a9407ccef_25 s allSeen xs⟩
example : tests check_f66a9407ccef_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
