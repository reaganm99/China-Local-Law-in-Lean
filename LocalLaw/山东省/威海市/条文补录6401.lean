import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第二十七条（节选）　鼓励和支持开展传统技艺、传统民俗、传统音乐舞蹈戏剧等非物质文化遗产的挖掘、整理、研究和展示，加强对传统村落中非物质文化遗产的保护和传承。
两项政策用词核对
-/
def check_820066c043cf_27 : Rule :=
  ⟨"", "开展传统技艺、传统民俗、传统音乐舞蹈戏剧等非物质文化遗产的挖掘、整理、研究和展示，加强对传统村落中非物质文化遗产的保护和传承", .encourage, (some .support)⟩
theorem rule_820066c043cf_27 (e : Evidence) (t : Term) :
    review check_820066c043cf_27 e t = .stated ↔
    e.applies check_820066c043cf_27 = .yes ∧ e.matchesTopic check_820066c043cf_27 = .yes ∧
    (t = check_820066c043cf_27.main ∨ check_820066c043cf_27.paired = some t) :=
  stated_iff check_820066c043cf_27 e t
example : tests check_820066c043cf_27 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第二十八条（节选）　鼓励利用闲置的传统建筑开设村史馆、村民活动中心、图书室、红色文化教育基地、非物质文化遗产展示传习场所等公益性设施。
单项政策用词核对
-/
def check_820066c043cf_28 : Rule :=
  ⟨"", "利用闲置的传统建筑开设村史馆、村民活动中心、图书室、红色文化教育基地、非物质文化遗产展示传习场所等公益性设施", .encourage, none⟩
theorem rule_820066c043cf_28 (e : Evidence) (t : Term) :
    review check_820066c043cf_28 e t = .stated ↔
    e.applies check_820066c043cf_28 = .yes ∧ e.matchesTopic check_820066c043cf_28 = .yes ∧
    (t = check_820066c043cf_28.main ∨ check_820066c043cf_28.paired = some t) :=
  stated_iff check_820066c043cf_28 e t
example : tests check_820066c043cf_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十九条（节选）　鼓励其他各类企业结合企业特点，发挥自身优势，助力精致城市建设。
单项政策用词核对
-/
def check_a351da003a05_69 : Rule :=
  ⟨"", "其他各类企业结合企业特点，发挥自身优势，助力精致城市建设", .encourage, none⟩
theorem rule_a351da003a05_69 (e : Evidence) (t : Term) :
    review check_a351da003a05_69 e t = .stated ↔
    e.applies check_a351da003a05_69 = .yes ∧ e.matchesTopic check_a351da003a05_69 = .yes ∧
    (t = check_a351da003a05_69.main ∨ check_a351da003a05_69.paired = some t) :=
  stated_iff check_a351da003a05_69 e t
example : tests check_a351da003a05_69 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第二十六条（节选）　提倡居民生活用水一水多用。
单项政策用词核对
-/
def check_96c2df1d4fe3_26 : Rule :=
  ⟨"", "居民生活用水一水多用", .promote, none⟩
theorem rule_96c2df1d4fe3_26 (e : Evidence) (t : Term) :
    review check_96c2df1d4fe3_26 e t = .stated ↔
    e.applies check_96c2df1d4fe3_26 = .yes ∧ e.matchesTopic check_96c2df1d4fe3_26 = .yes ∧
    (t = check_96c2df1d4fe3_26.main ∨ check_96c2df1d4fe3_26.paired = some t) :=
  stated_iff check_96c2df1d4fe3_26 e t
example : tests check_96c2df1d4fe3_26 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
