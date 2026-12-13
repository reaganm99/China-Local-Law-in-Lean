import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十一条（节选）　父母或者其他监护人应当树立家庭是第一个课堂、家长是第一任老师的责任意识，承担对未成年人实施家庭教育的主体责任，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯。
义务履行逐份记录核对
-/
def check_bae0cf870a55_11 : Rule :=
  ⟨"父母或者其他监护人", .duty, "树立家庭是第一个课堂、家长是第一任老师的责任意识，承担对未成年人实施家庭教育的主体责任，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯"⟩
theorem rule_bae0cf870a55_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_bae0cf870a55_11 s allSeen xs = positive check_bae0cf870a55_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bae0cf870a55_11 x) ∧
    (review check_bae0cf870a55_11 s allSeen xs = negative check_bae0cf870a55_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bae0cf870a55_11 xs = .no) :=
  ⟨positive_iff check_bae0cf870a55_11 s allSeen xs, negative_iff check_bae0cf870a55_11 s allSeen xs⟩
example : tests check_bae0cf870a55_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第二十九条（节选）　市、县级人民政府及教育行政部门、妇女联合会等部门和单位应当采取有效措施，鼓励具有教育、心理、法律、社会工作等专业知识或者实践经验的公益事业教师、专业社工、大学生、老干部、老战士、老专家、老教师、老模范等社会工作者、志愿者参与学校、社区（村）等单位开展的公益性家庭教育指导服务和实践活动。
义务履行逐份记录核对
-/
def check_bae0cf870a55_29 : Rule :=
  ⟨"市、县级人民政府及教育行政部门、妇女联合会等部门和单位", .duty, "采取有效措施，鼓励具有教育、心理、法律、社会工作等专业知识或者实践经验的公益事业教师、专业社工、大学生、老干部、老战士、老专家、老教师、老模范等社会工作者、志愿者参与学校、社区（村）等单位开展的公益性家庭教育指导服务和实践活动"⟩
theorem rule_bae0cf870a55_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_bae0cf870a55_29 s allSeen xs = positive check_bae0cf870a55_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bae0cf870a55_29 x) ∧
    (review check_bae0cf870a55_29 s allSeen xs = negative check_bae0cf870a55_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bae0cf870a55_29 xs = .no) :=
  ⟨positive_iff check_bae0cf870a55_29 s allSeen xs, negative_iff check_bae0cf870a55_29 s allSeen xs⟩
example : tests check_bae0cf870a55_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三十四条（节选）　中学和中等职业学校应当重点指导父母或者其他监护人对未成年人进行社会生活指导、心理健康教育和职业规划指导，增强未成年人的社会责任意识和自我管理能力。
义务履行逐份记录核对
-/
def check_bae0cf870a55_34 : Rule :=
  ⟨"中学和中等职业学校", .duty, "重点指导父母或者其他监护人对未成年人进行社会生活指导、心理健康教育和职业规划指导，增强未成年人的社会责任意识和自我管理能力"⟩
theorem rule_bae0cf870a55_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_bae0cf870a55_34 s allSeen xs = positive check_bae0cf870a55_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bae0cf870a55_34 x) ∧
    (review check_bae0cf870a55_34 s allSeen xs = negative check_bae0cf870a55_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bae0cf870a55_34 xs = .no) :=
  ⟨positive_iff check_bae0cf870a55_34 s allSeen xs, negative_iff check_bae0cf870a55_34 s allSeen xs⟩
example : tests check_bae0cf870a55_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三十五条（节选）　中小学校应当关注未成年人思想动态和心理状况，适时开展有针对性的心理健康教育；
义务履行逐份记录核对
-/
def check_bae0cf870a55_35 : Rule :=
  ⟨"中小学校", .duty, "关注未成年人思想动态和心理状况，适时开展有针对性的心理健康教育"⟩
theorem rule_bae0cf870a55_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_bae0cf870a55_35 s allSeen xs = positive check_bae0cf870a55_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bae0cf870a55_35 x) ∧
    (review check_bae0cf870a55_35 s allSeen xs = negative check_bae0cf870a55_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bae0cf870a55_35 xs = .no) :=
  ⟨positive_iff check_bae0cf870a55_35 s allSeen xs, negative_iff check_bae0cf870a55_35 s allSeen xs⟩
example : tests check_bae0cf870a55_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第八条（节选）　公民应当弘扬中华民族传统美德，践行社会主义核心价值观，遵守以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德；
义务履行逐份记录核对
-/
def check_21bfd8a7fbb4_8 : Rule :=
  ⟨"公民", .duty, "弘扬中华民族传统美德，践行社会主义核心价值观，遵守以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德"⟩
theorem rule_21bfd8a7fbb4_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_21bfd8a7fbb4_8 s allSeen xs = positive check_21bfd8a7fbb4_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_21bfd8a7fbb4_8 x) ∧
    (review check_21bfd8a7fbb4_8 s allSeen xs = negative check_21bfd8a7fbb4_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_21bfd8a7fbb4_8 xs = .no) :=
  ⟨positive_iff check_21bfd8a7fbb4_8 s allSeen xs, negative_iff check_21bfd8a7fbb4_8 s allSeen xs⟩
example : tests check_21bfd8a7fbb4_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十七条（节选）　市、县级人民代表大会及其常务委员会应当通过组织、邀请人大代表进行视察、检查、专题调研、专题询问等形式，依法对本行政区域内的文明行为促进工作进行监督。
义务履行逐份记录核对
-/
def check_21bfd8a7fbb4_27 : Rule :=
  ⟨"市、县级人民代表大会及其常务委员会", .duty, "通过组织、邀请人大代表进行视察、检查、专题调研、专题询问等形式，依法对本行政区域内的文明行为促进工作进行监督"⟩
theorem rule_21bfd8a7fbb4_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_21bfd8a7fbb4_27 s allSeen xs = positive check_21bfd8a7fbb4_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_21bfd8a7fbb4_27 x) ∧
    (review check_21bfd8a7fbb4_27 s allSeen xs = negative check_21bfd8a7fbb4_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_21bfd8a7fbb4_27 xs = .no) :=
  ⟨positive_iff check_21bfd8a7fbb4_27 s allSeen xs, negative_iff check_21bfd8a7fbb4_27 s allSeen xs⟩
example : tests check_21bfd8a7fbb4_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
