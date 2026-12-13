import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十一条（节选）　市人民代表大会及其常务委员会，应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
义务履行逐份记录核对
-/
def check_90be3d8a3bbb_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_90be3d8a3bbb_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_90be3d8a3bbb_11 s allSeen xs = positive check_90be3d8a3bbb_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_90be3d8a3bbb_11 x) ∧
    (review check_90be3d8a3bbb_11 s allSeen xs = negative check_90be3d8a3bbb_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_90be3d8a3bbb_11 xs = .no) :=
  ⟨positive_iff check_90be3d8a3bbb_11 s allSeen xs, negative_iff check_90be3d8a3bbb_11 s allSeen xs⟩
example : tests check_90be3d8a3bbb_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用市地方性法规设定的部分规定，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准。
可选行为逐份记录核对
-/
def check_90be3d8a3bbb_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用市地方性法规设定的部分规定，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准"⟩
theorem rule_90be3d8a3bbb_68 (s allSeen : Fact) (xs : List Entry) :
    (review check_90be3d8a3bbb_68 s allSeen xs = positive check_90be3d8a3bbb_68.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_90be3d8a3bbb_68 x) ∧
    (review check_90be3d8a3bbb_68 s allSeen xs = negative check_90be3d8a3bbb_68.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_90be3d8a3bbb_68 xs = .no) :=
  ⟨positive_iff check_90be3d8a3bbb_68 s allSeen xs, negative_iff check_90be3d8a3bbb_68 s allSeen xs⟩
example : tests check_90be3d8a3bbb_68 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文节选
第六条（节选）　佳木斯市人民政府、湿地所在地县人民政府及林业和草原等湿地管理有关部门应当与鹤岗市人民政府、湿地所在地县人民政府及林业和草原等湿地管理有关部门，建立湿地保护协同机制。
义务履行逐份记录核对
-/
def check_238ce48a37bd_6 : Rule :=
  ⟨"佳木斯市人民政府、湿地所在地县人民政府及林业和草原等湿地管理有关部门", .duty, "与鹤岗市人民政府、湿地所在地县人民政府及林业和草原等湿地管理有关部门，建立湿地保护协同机制"⟩
theorem rule_238ce48a37bd_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_238ce48a37bd_6 s allSeen xs = positive check_238ce48a37bd_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_238ce48a37bd_6 x) ∧
    (review check_238ce48a37bd_6 s allSeen xs = negative check_238ce48a37bd_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_238ce48a37bd_6 xs = .no) :=
  ⟨positive_iff check_238ce48a37bd_6 s allSeen xs, negative_iff check_238ce48a37bd_6 s allSeen xs⟩
example : tests check_238ce48a37bd_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第六条（节选）　国家机关、企事业单位、社会团体、其他组织和个人应当支持和参与文明行为促进工作。
义务履行逐份记录核对
-/
def check_13543cb89a2a_6 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、其他组织和个人", .duty, "支持和参与文明行为促进工作"⟩
theorem rule_13543cb89a2a_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_13543cb89a2a_6 s allSeen xs = positive check_13543cb89a2a_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_13543cb89a2a_6 x) ∧
    (review check_13543cb89a2a_6 s allSeen xs = negative check_13543cb89a2a_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_13543cb89a2a_6 xs = .no) :=
  ⟨positive_iff check_13543cb89a2a_6 s allSeen xs, negative_iff check_13543cb89a2a_6 s allSeen xs⟩
example : tests check_13543cb89a2a_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
