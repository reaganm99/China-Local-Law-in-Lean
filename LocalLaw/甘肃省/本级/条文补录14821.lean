import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第九条（节选）　各级人民政府及其文物行政部门、敦煌莫高窟保护管理机构，应当积极采取措施收集流失的敦煌莫高窟文物；
义务履行逐份记录核对
-/
def check_5c4892e7d977_9 : Rule :=
  ⟨"各级人民政府及其文物行政部门、敦煌莫高窟保护管理机构", .duty, "积极采取措施收集流失的敦煌莫高窟文物"⟩
theorem rule_5c4892e7d977_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_5c4892e7d977_9 s allSeen xs = positive check_5c4892e7d977_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5c4892e7d977_9 x) ∧
    (review check_5c4892e7d977_9 s allSeen xs = negative check_5c4892e7d977_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5c4892e7d977_9 xs = .no) :=
  ⟨positive_iff check_5c4892e7d977_9 s allSeen xs, negative_iff check_5c4892e7d977_9 s allSeen xs⟩
example : tests check_5c4892e7d977_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第十一条（节选）　县级以上人民政府发展和改革、财政部门以及税务部门应当按照各自职责，向社会及时公布国家和本省促进中小企业发展的行政事业性收费减免、税收优惠等政策，指导和帮助中小企业充分享受优惠政策；
义务履行逐份记录核对
-/
def check_8feb23118829_11 : Rule :=
  ⟨"县级以上人民政府发展和改革、财政部门以及税务部门", .duty, "按照各自职责，向社会及时公布国家和本省促进中小企业发展的行政事业性收费减免、税收优惠等政策，指导和帮助中小企业充分享受优惠政策"⟩
theorem rule_8feb23118829_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_8feb23118829_11 s allSeen xs = positive check_8feb23118829_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8feb23118829_11 x) ∧
    (review check_8feb23118829_11 s allSeen xs = negative check_8feb23118829_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8feb23118829_11 xs = .no) :=
  ⟨positive_iff check_8feb23118829_11 s allSeen xs, negative_iff check_8feb23118829_11 s allSeen xs⟩
example : tests check_8feb23118829_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
