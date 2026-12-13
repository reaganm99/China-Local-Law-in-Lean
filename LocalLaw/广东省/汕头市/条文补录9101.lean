import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第五条（节选）　市人大常委会办公室应当于每年十一月三十日前，向市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会、市人大常委会组成人员、人大代表以及社会公众征集重大事项议题。
义务履行逐份记录核对
-/
def check_a3f05af6d4be_5 : Rule :=
  ⟨"市人大常委会办公室", .duty, "于每年十一月三十日前，向市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会、市人大常委会组成人员、人大代表以及社会公众征集重大事项议题"⟩
theorem rule_a3f05af6d4be_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_a3f05af6d4be_5 s allSeen xs = positive check_a3f05af6d4be_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a3f05af6d4be_5 x) ∧
    (review check_a3f05af6d4be_5 s allSeen xs = negative check_a3f05af6d4be_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a3f05af6d4be_5 xs = .no) :=
  ⟨positive_iff check_a3f05af6d4be_5 s allSeen xs, negative_iff check_a3f05af6d4be_5 s allSeen xs⟩
example : tests check_a3f05af6d4be_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第三十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院应当在规定的期限内将研究处理情况由其办事机构送交专门委员会或者常务委员会工作机构征求意见后，向常务委员会提出书面报告。
义务履行逐份记录核对
-/
def check_bc010170df86_36 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院", .duty, "在规定的期限内将研究处理情况由其办事机构送交专门委员会或者常务委员会工作机构征求意见后，向常务委员会提出书面报告"⟩
theorem rule_bc010170df86_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc010170df86_36 s allSeen xs = positive check_bc010170df86_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc010170df86_36 x) ∧
    (review check_bc010170df86_36 s allSeen xs = negative check_bc010170df86_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc010170df86_36 xs = .no) :=
  ⟨positive_iff check_bc010170df86_36 s allSeen xs, negative_iff check_bc010170df86_36 s allSeen xs⟩
example : tests check_bc010170df86_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第五十二条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_bc010170df86_52 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_bc010170df86_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc010170df86_52 s allSeen xs = positive check_bc010170df86_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc010170df86_52 x) ∧
    (review check_bc010170df86_52 s allSeen xs = negative check_bc010170df86_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc010170df86_52 xs = .no) :=
  ⟨positive_iff check_bc010170df86_52 s allSeen xs, negative_iff check_bc010170df86_52 s allSeen xs⟩
example : tests check_bc010170df86_52 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第三十九条（节选）　市人民政府可以依据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_b08768e9fe3f_39 : Rule :=
  ⟨"市人民政府", .permission, "依据本条例制定实施办法"⟩
theorem rule_b08768e9fe3f_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_b08768e9fe3f_39 s allSeen xs = positive check_b08768e9fe3f_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b08768e9fe3f_39 x) ∧
    (review check_b08768e9fe3f_39 s allSeen xs = negative check_b08768e9fe3f_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b08768e9fe3f_39 xs = .no) :=
  ⟨positive_iff check_b08768e9fe3f_39 s allSeen xs, negative_iff check_b08768e9fe3f_39 s allSeen xs⟩
example : tests check_b08768e9fe3f_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
