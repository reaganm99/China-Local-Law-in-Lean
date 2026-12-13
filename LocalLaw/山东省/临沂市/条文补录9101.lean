import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第二十八条（节选）　市人民政府交通运输、口岸管理部门应当稳步拓展航空货运网络，加强配套基础设施建设，推动完善航空口岸功能。
义务履行逐份记录核对
-/
def check_83876447cc30_28 : Rule :=
  ⟨"市人民政府交通运输、口岸管理部门", .duty, "稳步拓展航空货运网络，加强配套基础设施建设，推动完善航空口岸功能"⟩
theorem rule_83876447cc30_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_83876447cc30_28 s allSeen xs = positive check_83876447cc30_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_83876447cc30_28 x) ∧
    (review check_83876447cc30_28 s allSeen xs = negative check_83876447cc30_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_83876447cc30_28 xs = .no) :=
  ⟨positive_iff check_83876447cc30_28 s allSeen xs, negative_iff check_83876447cc30_28 s allSeen xs⟩
example : tests check_83876447cc30_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第四十一条（节选）　有关单位应当快速处置、及时化解。
义务履行逐份记录核对
-/
def check_40881c0ebe39_41 : Rule :=
  ⟨"有关单位", .duty, "快速处置、及时化解"⟩
theorem rule_40881c0ebe39_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_40881c0ebe39_41 s allSeen xs = positive check_40881c0ebe39_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_40881c0ebe39_41 x) ∧
    (review check_40881c0ebe39_41 s allSeen xs = negative check_40881c0ebe39_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_40881c0ebe39_41 xs = .no) :=
  ⟨positive_iff check_40881c0ebe39_41 s allSeen xs, negative_iff check_40881c0ebe39_41 s allSeen xs⟩
example : tests check_40881c0ebe39_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三十九条（节选）　已建成的养老机构应当逐步提高护理型床位比例。
义务履行逐份记录核对
-/
def check_dfa819ccc36d_39 : Rule :=
  ⟨"已建成的养老机构", .duty, "逐步提高护理型床位比例"⟩
theorem rule_dfa819ccc36d_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_dfa819ccc36d_39 s allSeen xs = positive check_dfa819ccc36d_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dfa819ccc36d_39 x) ∧
    (review check_dfa819ccc36d_39 s allSeen xs = negative check_dfa819ccc36d_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dfa819ccc36d_39 xs = .no) :=
  ⟨positive_iff check_dfa819ccc36d_39 s allSeen xs, negative_iff check_dfa819ccc36d_39 s allSeen xs⟩
example : tests check_dfa819ccc36d_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十六条（节选）　市、县城乡规划主管部门应当从城市整体层面和立体空间上开展城市设计，纳入城市总体规划；
义务履行逐份记录核对
-/
def check_d85671a16a8c_16 : Rule :=
  ⟨"市、县城乡规划主管部门", .duty, "从城市整体层面和立体空间上开展城市设计，纳入城市总体规划"⟩
theorem rule_d85671a16a8c_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_d85671a16a8c_16 s allSeen xs = positive check_d85671a16a8c_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d85671a16a8c_16 x) ∧
    (review check_d85671a16a8c_16 s allSeen xs = negative check_d85671a16a8c_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d85671a16a8c_16 xs = .no) :=
  ⟨positive_iff check_d85671a16a8c_16 s allSeen xs, negative_iff check_d85671a16a8c_16 s allSeen xs⟩
example : tests check_d85671a16a8c_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四十五条（节选）　建设单位或者个人应当在建设工程竣工后向城乡规划主管部门申请竣工规划核实。
义务履行逐份记录核对
-/
def check_d85671a16a8c_45 : Rule :=
  ⟨"建设单位或者个人", .duty, "在建设工程竣工后向城乡规划主管部门申请竣工规划核实"⟩
theorem rule_d85671a16a8c_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_d85671a16a8c_45 s allSeen xs = positive check_d85671a16a8c_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d85671a16a8c_45 x) ∧
    (review check_d85671a16a8c_45 s allSeen xs = negative check_d85671a16a8c_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d85671a16a8c_45 xs = .no) :=
  ⟨positive_iff check_d85671a16a8c_45 s allSeen xs, negative_iff check_d85671a16a8c_45 s allSeen xs⟩
example : tests check_d85671a16a8c_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十三条（节选）　市、县（区）部门、单位应当将弘扬沂蒙精神与生态环境保护、乡村振兴、优化营商环境、新旧动能转换等工作相结合，推进全市经济社会高质量发展。
义务履行逐份记录核对
-/
def check_8f262eb76525_43 : Rule :=
  ⟨"市、县（区）部门、单位", .duty, "将弘扬沂蒙精神与生态环境保护、乡村振兴、优化营商环境、新旧动能转换等工作相结合，推进全市经济社会高质量发展"⟩
theorem rule_8f262eb76525_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_8f262eb76525_43 s allSeen xs = positive check_8f262eb76525_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8f262eb76525_43 x) ∧
    (review check_8f262eb76525_43 s allSeen xs = negative check_8f262eb76525_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8f262eb76525_43 xs = .no) :=
  ⟨positive_iff check_8f262eb76525_43 s allSeen xs, negative_iff check_8f262eb76525_43 s allSeen xs⟩
example : tests check_8f262eb76525_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第三十条（节选）　乡镇人民政府、街道办事处和村民委员会应当在村庄主要街巷和学校、广场、村民活动中心等公共场所安装照明设施。
义务履行逐份记录核对
-/
def check_43f16a4da418_30 : Rule :=
  ⟨"乡镇人民政府、街道办事处和村民委员会", .duty, "在村庄主要街巷和学校、广场、村民活动中心等公共场所安装照明设施"⟩
theorem rule_43f16a4da418_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_43f16a4da418_30 s allSeen xs = positive check_43f16a4da418_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_43f16a4da418_30 x) ∧
    (review check_43f16a4da418_30 s allSeen xs = negative check_43f16a4da418_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_43f16a4da418_30 xs = .no) :=
  ⟨positive_iff check_43f16a4da418_30 s allSeen xs, negative_iff check_43f16a4da418_30 s allSeen xs⟩
example : tests check_43f16a4da418_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
