import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第八条（节选）　市、县(市、区)人民政府应当根据国家基本公共文化服务指导标准、省基本公共文化服务实施标准,结合本行政区域经济社会发展水平、人口状况、环境和交通条件、文化特色,合理确定公共图书馆、城市书房、农家书屋、村(社区)图书室、公共阅报栏(屏)、数字阅读设备终端等全民阅读设施的数量、规模和布局,形成场馆服务、流动服务和数字服务相结合的全民阅读设施网络。
义务履行逐份记录核对
-/
def check_880459fb8959_8 : Rule :=
  ⟨"市、县(市、区)人民政府", .duty, "根据国家基本公共文化服务指导标准、省基本公共文化服务实施标准,结合本行政区域经济社会发展水平、人口状况、环境和交通条件、文化特色,合理确定公共图书馆、城市书房、农家书屋、村(社区)图书室、公共阅报栏(屏)、数字阅读设备终端等全民阅读设施的数量、规模和布局,形成场馆服务、流动服务和数字服务相结合的全民阅读设施网络"⟩
theorem rule_880459fb8959_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_880459fb8959_8 s allSeen xs = positive check_880459fb8959_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_880459fb8959_8 x) ∧
    (review check_880459fb8959_8 s allSeen xs = negative check_880459fb8959_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_880459fb8959_8 xs = .no) :=
  ⟨positive_iff check_880459fb8959_8 s allSeen xs, negative_iff check_880459fb8959_8 s allSeen xs⟩
example : tests check_880459fb8959_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第二十三条（节选）　市、县(市、区)新闻出版主管部门应当会同文化旅游、教育、科技、农业农村等主管部门和相关人民团体、社会组织,发布包括数字出版物在内的基础书目和分类推荐书目。
义务履行逐份记录核对
-/
def check_880459fb8959_23 : Rule :=
  ⟨"市、县(市、区)新闻出版主管部门", .duty, "会同文化旅游、教育、科技、农业农村等主管部门和相关人民团体、社会组织,发布包括数字出版物在内的基础书目和分类推荐书目"⟩
theorem rule_880459fb8959_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_880459fb8959_23 s allSeen xs = positive check_880459fb8959_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_880459fb8959_23 x) ∧
    (review check_880459fb8959_23 s allSeen xs = negative check_880459fb8959_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_880459fb8959_23 xs = .no) :=
  ⟨positive_iff check_880459fb8959_23 s allSeen xs, negative_iff check_880459fb8959_23 s allSeen xs⟩
example : tests check_880459fb8959_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第二十四条（节选）　市、县(市、区)新闻出版主管部门应当会同文化旅游、地方志等主管部门和文联、社科联等单位,建立本地优秀出版物创作扶持机制,鼓励和支持反映瓯越文化、温州人精神、浙南红色文化以及其他本地地域文化特色的出版物整理、创作、出版和普及推广。
义务履行逐份记录核对
-/
def check_880459fb8959_24 : Rule :=
  ⟨"市、县(市、区)新闻出版主管部门", .duty, "会同文化旅游、地方志等主管部门和文联、社科联等单位,建立本地优秀出版物创作扶持机制,鼓励和支持反映瓯越文化、温州人精神、浙南红色文化以及其他本地地域文化特色的出版物整理、创作、出版和普及推广"⟩
theorem rule_880459fb8959_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_880459fb8959_24 s allSeen xs = positive check_880459fb8959_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_880459fb8959_24 x) ∧
    (review check_880459fb8959_24 s allSeen xs = negative check_880459fb8959_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_880459fb8959_24 xs = .no) :=
  ⟨positive_iff check_880459fb8959_24 s allSeen xs, negative_iff check_880459fb8959_24 s allSeen xs⟩
example : tests check_880459fb8959_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第六十一条（节选）　街道办事处、乡镇人民政府应当指导、推动老旧小区成立业主组织选聘物业服务人或者开展自我管理；
义务履行逐份记录核对
-/
def check_a02c5e47175c_61 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, "指导、推动老旧小区成立业主组织选聘物业服务人或者开展自我管理"⟩
theorem rule_a02c5e47175c_61 (s allSeen : Fact) (xs : List Entry) :
    (review check_a02c5e47175c_61 s allSeen xs = positive check_a02c5e47175c_61.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a02c5e47175c_61 x) ∧
    (review check_a02c5e47175c_61 s allSeen xs = negative check_a02c5e47175c_61.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a02c5e47175c_61 xs = .no) :=
  ⟨positive_iff check_a02c5e47175c_61 s allSeen xs, negative_iff check_a02c5e47175c_61 s allSeen xs⟩
example : tests check_a02c5e47175c_61 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
