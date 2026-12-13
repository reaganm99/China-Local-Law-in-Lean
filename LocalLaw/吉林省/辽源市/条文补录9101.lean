import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第二十八条（节选）　市、县（区）人民政府有关部门、乡（镇）人民政府和村民委员会应推进村庄绿化、美化、亮化工作。
义务履行逐份记录核对
-/
def check_b3804afb5945_28 : Rule :=
  ⟨"市、县（区）人民政府有关部门、乡（镇）人民政府和村民委员会", .duty, "推进村庄绿化、美化、亮化工作"⟩
theorem rule_b3804afb5945_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_b3804afb5945_28 s allSeen xs = positive check_b3804afb5945_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b3804afb5945_28 x) ∧
    (review check_b3804afb5945_28 s allSeen xs = negative check_b3804afb5945_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b3804afb5945_28 xs = .no) :=
  ⟨positive_iff check_b3804afb5945_28 s allSeen xs, negative_iff check_b3804afb5945_28 s allSeen xs⟩
example : tests check_b3804afb5945_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十五条（节选）　机关、团体、企业事业单位等驻社区单位应当利用自身条件，支持所在居（村）民委员会开展工作，教育、引导和支持本单位职工积极参与社区治理。
义务履行逐份记录核对
-/
def check_81363e7a7b78_35 : Rule :=
  ⟨"机关、团体、企业事业单位等驻社区单位", .duty, "利用自身条件，支持所在居（村）民委员会开展工作，教育、引导和支持本单位职工积极参与社区治理"⟩
theorem rule_81363e7a7b78_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_81363e7a7b78_35 s allSeen xs = positive check_81363e7a7b78_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81363e7a7b78_35 x) ∧
    (review check_81363e7a7b78_35 s allSeen xs = negative check_81363e7a7b78_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81363e7a7b78_35 xs = .no) :=
  ⟨positive_iff check_81363e7a7b78_35 s allSeen xs, negative_iff check_81363e7a7b78_35 s allSeen xs⟩
example : tests check_81363e7a7b78_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第四十一条（节选）　热用户交纳热费恢复供热的,供热经营企业应当按照热用户的实际用热天数收取热费。
义务履行逐份记录核对
-/
def check_8899824e13c3_41 : Rule :=
  ⟨"热用户交纳热费恢复供热的,供热经营企业", .duty, "按照热用户的实际用热天数收取热费"⟩
theorem rule_8899824e13c3_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_8899824e13c3_41 s allSeen xs = positive check_8899824e13c3_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8899824e13c3_41 x) ∧
    (review check_8899824e13c3_41 s allSeen xs = negative check_8899824e13c3_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8899824e13c3_41 xs = .no) :=
  ⟨positive_iff check_8899824e13c3_41 s allSeen xs, negative_iff check_8899824e13c3_41 s allSeen xs⟩
example : tests check_8899824e13c3_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第十一条（节选）　市、县（区）体育行政主管部门应当通过本级政府财政预算、上级专项投入、社会力量捐资等多渠道筹措资金来源，统筹谋划配备室外体育健身场地和器材。
义务履行逐份记录核对
-/
def check_bb748823ec89_11 : Rule :=
  ⟨"市、县（区）体育行政主管部门", .duty, "通过本级政府财政预算、上级专项投入、社会力量捐资等多渠道筹措资金来源，统筹谋划配备室外体育健身场地和器材"⟩
theorem rule_bb748823ec89_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb748823ec89_11 s allSeen xs = positive check_bb748823ec89_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb748823ec89_11 x) ∧
    (review check_bb748823ec89_11 s allSeen xs = negative check_bb748823ec89_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb748823ec89_11 xs = .no) :=
  ⟨positive_iff check_bb748823ec89_11 s allSeen xs, negative_iff check_bb748823ec89_11 s allSeen xs⟩
example : tests check_bb748823ec89_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
