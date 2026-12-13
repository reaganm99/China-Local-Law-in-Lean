import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十三条（节选）　建设单位应当按照经批准的中小学校、幼儿园的规划方案和国家规定的建设标准进行建设。
义务履行逐份记录核对
-/
def check_913ff38b5243_13 : Rule :=
  ⟨"建设单位", .duty, "按照经批准的中小学校、幼儿园的规划方案和国家规定的建设标准进行建设"⟩
theorem rule_913ff38b5243_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_913ff38b5243_13 s allSeen xs = positive check_913ff38b5243_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_913ff38b5243_13 x) ∧
    (review check_913ff38b5243_13 s allSeen xs = negative check_913ff38b5243_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_913ff38b5243_13 xs = .no) :=
  ⟨positive_iff check_913ff38b5243_13 s allSeen xs, negative_iff check_913ff38b5243_13 s allSeen xs⟩
example : tests check_913ff38b5243_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第七条（节选）　古树名木管理部门应当对古树名木分株制定养护、管理方案，落实养护责任单位、责任人；
义务履行逐份记录核对
-/
def check_43ae04c9d50b_7 : Rule :=
  ⟨"古树名木管理部门", .duty, "对古树名木分株制定养护、管理方案，落实养护责任单位、责任人"⟩
theorem rule_43ae04c9d50b_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_43ae04c9d50b_7 s allSeen xs = positive check_43ae04c9d50b_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_43ae04c9d50b_7 x) ∧
    (review check_43ae04c9d50b_7 s allSeen xs = negative check_43ae04c9d50b_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_43ae04c9d50b_7 xs = .no) :=
  ⟨positive_iff check_43ae04c9d50b_7 s allSeen xs, negative_iff check_43ae04c9d50b_7 s allSeen xs⟩
example : tests check_43ae04c9d50b_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第二十一条（节选）　排放工业噪声的企业事业单位和其他生产经营者，应当采取有效措施，减少振动、降低噪声，依法取得排污许可证或者填报排污登记表。
义务履行逐份记录核对
-/
def check_7ce56fcc2d7c_21 : Rule :=
  ⟨"排放工业噪声的企业事业单位和其他生产经营者", .duty, "采取有效措施，减少振动、降低噪声，依法取得排污许可证或者填报排污登记表"⟩
theorem rule_7ce56fcc2d7c_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_7ce56fcc2d7c_21 s allSeen xs = positive check_7ce56fcc2d7c_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7ce56fcc2d7c_21 x) ∧
    (review check_7ce56fcc2d7c_21 s allSeen xs = negative check_7ce56fcc2d7c_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7ce56fcc2d7c_21 xs = .no) :=
  ⟨positive_iff check_7ce56fcc2d7c_21 s allSeen xs, negative_iff check_7ce56fcc2d7c_21 s allSeen xs⟩
example : tests check_7ce56fcc2d7c_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第二十八条（节选）　建设单位或者个人应当按照规划许可的内容进行建设。
义务履行逐份记录核对
-/
def check_1b8f1ea5abd0_28 : Rule :=
  ⟨"建设单位或者个人", .duty, "按照规划许可的内容进行建设"⟩
theorem rule_1b8f1ea5abd0_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_1b8f1ea5abd0_28 s allSeen xs = positive check_1b8f1ea5abd0_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1b8f1ea5abd0_28 x) ∧
    (review check_1b8f1ea5abd0_28 s allSeen xs = negative check_1b8f1ea5abd0_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1b8f1ea5abd0_28 xs = .no) :=
  ⟨positive_iff check_1b8f1ea5abd0_28 s allSeen xs, negative_iff check_1b8f1ea5abd0_28 s allSeen xs⟩
example : tests check_1b8f1ea5abd0_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第十八条（节选）　业主大会应当代表和维护物业管理区域内全体业主在物业管理活动中的合法权益。
义务履行逐份记录核对
-/
def check_c722dd296872_18 : Rule :=
  ⟨"业主大会", .duty, "代表和维护物业管理区域内全体业主在物业管理活动中的合法权益"⟩
theorem rule_c722dd296872_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_c722dd296872_18 s allSeen xs = positive check_c722dd296872_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c722dd296872_18 x) ∧
    (review check_c722dd296872_18 s allSeen xs = negative check_c722dd296872_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c722dd296872_18 xs = .no) :=
  ⟨positive_iff check_c722dd296872_18 s allSeen xs, negative_iff check_c722dd296872_18 s allSeen xs⟩
example : tests check_c722dd296872_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
