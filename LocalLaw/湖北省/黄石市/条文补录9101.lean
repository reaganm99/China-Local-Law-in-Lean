import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第六十二条（节选）　常务委员会工作机构可以对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_f063caa8ad81_62 : Rule :=
  ⟨"常务委员会工作机构", .permission, "对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_f063caa8ad81_62 (s allSeen : Fact) (xs : List Entry) :
    (review check_f063caa8ad81_62 s allSeen xs = positive check_f063caa8ad81_62.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f063caa8ad81_62 x) ∧
    (review check_f063caa8ad81_62 s allSeen xs = negative check_f063caa8ad81_62.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f063caa8ad81_62 xs = .no) :=
  ⟨positive_iff check_f063caa8ad81_62 s allSeen xs, negative_iff check_f063caa8ad81_62 s allSeen xs⟩
example : tests check_f063caa8ad81_62 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第二十九条（节选）　住宅小区业主大会或者业主委员会应当在物业服务合同中对停车服务进行约定。
义务履行逐份记录核对
-/
def check_526414e6e088_29 : Rule :=
  ⟨"住宅小区业主大会或者业主委员会", .duty, "在物业服务合同中对停车服务进行约定"⟩
theorem rule_526414e6e088_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_526414e6e088_29 s allSeen xs = positive check_526414e6e088_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_526414e6e088_29 x) ∧
    (review check_526414e6e088_29 s allSeen xs = negative check_526414e6e088_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_526414e6e088_29 xs = .no) :=
  ⟨positive_iff check_526414e6e088_29 s allSeen xs, negative_iff check_526414e6e088_29 s allSeen xs⟩
example : tests check_526414e6e088_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十八条（节选）　市、县（市、区）城市管理部门应当科学、合理配置环境卫生转运设施、环境卫生处理及处置设施。
义务履行逐份记录核对
-/
def check_87aa5a181f3a_38 : Rule :=
  ⟨"市、县（市、区）城市管理部门", .duty, "科学、合理配置环境卫生转运设施、环境卫生处理及处置设施"⟩
theorem rule_87aa5a181f3a_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_87aa5a181f3a_38 s allSeen xs = positive check_87aa5a181f3a_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_87aa5a181f3a_38 x) ∧
    (review check_87aa5a181f3a_38 s allSeen xs = negative check_87aa5a181f3a_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_87aa5a181f3a_38 xs = .no) :=
  ⟨positive_iff check_87aa5a181f3a_38 s allSeen xs, negative_iff check_87aa5a181f3a_38 s allSeen xs⟩
example : tests check_87aa5a181f3a_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
