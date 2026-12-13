import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第六条（节选）　全方位建设模范自治区，应当坚持以铸牢中华民族共同体意识为主线，经济建设、政治建设、文化建设、社会建设、生态文明建设等各项工作应当紧紧围绕、毫不偏离这条主线。
同句分段核对义务与义务
-/
def check_930d1af38599_6 : Rule :=
  ⟨⟨"全方位建设模范自治区，", .duty, "坚持以铸牢中华民族共同体意识为主线"⟩, ⟨"经济建设、政治建设、文化建设、社会建设、生态文明建设等各项工作", .duty, "紧紧围绕、毫不偏离这条主线"⟩⟩
theorem rule_930d1af38599_6 (a b : Evidence) :
    review check_930d1af38599_6 a b =
      (interpret check_930d1af38599_6.first.mode .yes, interpret check_930d1af38599_6.second.mode .yes) ↔
      (a.applies check_930d1af38599_6.first = .yes ∧ a.occurrence check_930d1af38599_6.first = .yes) ∧
      (b.applies check_930d1af38599_6.second = .yes ∧ b.occurrence check_930d1af38599_6.second = .yes) :=
  review_iff check_930d1af38599_6 a b
example : tests check_930d1af38599_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第十七条（节选）　公共场所的招牌、广告牌等的文字应当保持完整，缺损时应当及时修复。
同句分段核对义务与义务
-/
def check_8b478eeaee30_17 : Rule :=
  ⟨⟨"公共场所的招牌、广告牌等的文字", .duty, "保持完整"⟩, ⟨"缺损时", .duty, "及时修复"⟩⟩
theorem rule_8b478eeaee30_17 (a b : Evidence) :
    review check_8b478eeaee30_17 a b =
      (interpret check_8b478eeaee30_17.first.mode .yes, interpret check_8b478eeaee30_17.second.mode .yes) ↔
      (a.applies check_8b478eeaee30_17.first = .yes ∧ a.occurrence check_8b478eeaee30_17.first = .yes) ∧
      (b.applies check_8b478eeaee30_17.second = .yes ∧ b.occurrence check_8b478eeaee30_17.second = .yes) :=
  review_iff check_8b478eeaee30_17 a b
example : tests check_8b478eeaee30_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第四十三条（节选）　嘎查村民会议在讨论表决罢免要求时，提出罢免要求的人应当派代表到会作出说明并回答有关询问，被提出罢免的人有权出席会议并提出申辩意见。
同句分段核对义务与权利
-/
def check_701d4899eb57_43 : Rule :=
  ⟨⟨"嘎查村民会议在讨论表决罢免要求时，提出罢免要求的人", .duty, "派代表到会作出说明并回答有关询问"⟩, ⟨"被提出罢免的人", .right, "出席会议并提出申辩意见"⟩⟩
theorem rule_701d4899eb57_43 (a b : Evidence) :
    review check_701d4899eb57_43 a b =
      (interpret check_701d4899eb57_43.first.mode .yes, interpret check_701d4899eb57_43.second.mode .yes) ↔
      (a.applies check_701d4899eb57_43.first = .yes ∧ a.occurrence check_701d4899eb57_43.first = .yes) ∧
      (b.applies check_701d4899eb57_43.second = .yes ∧ b.occurrence check_701d4899eb57_43.second = .yes) :=
  review_iff check_701d4899eb57_43 a b
example : tests check_701d4899eb57_43 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

end LocalLaw.Supplement
