import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十四条（节选）　发展和改革、科技、工业和信息化等部门应当发挥半导体与集成电路产业基础优势，支持企业、高等学校、科研机构等协同研发通用计算芯片、专用集成电路芯片、类脑芯片、存算一体芯片、网络互联芯片等创新产品，加速人工智能芯片技术迭代、场景落地和产业化应用。
义务履行逐份记录核对
-/
def check_0bcad175eeac_24 : Rule :=
  ⟨"发展和改革、科技、工业和信息化等部门", .duty, "发挥半导体与集成电路产业基础优势，支持企业、高等学校、科研机构等协同研发通用计算芯片、专用集成电路芯片、类脑芯片、存算一体芯片、网络互联芯片等创新产品，加速人工智能芯片技术迭代、场景落地和产业化应用"⟩
theorem rule_0bcad175eeac_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_0bcad175eeac_24 s allSeen xs = positive check_0bcad175eeac_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0bcad175eeac_24 x) ∧
    (review check_0bcad175eeac_24 s allSeen xs = negative check_0bcad175eeac_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0bcad175eeac_24 xs = .no) :=
  ⟨positive_iff check_0bcad175eeac_24 s allSeen xs, negative_iff check_0bcad175eeac_24 s allSeen xs⟩
example : tests check_0bcad175eeac_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四条（节选）　市、县级市（区）人民政府应当坚持公共交通优先发展战略，将公共汽车客运事业发展纳入国民经济和社会发展规划以及年度计划，在资金投入、规划用地、设施建设与维护、道路通行等方面给予优先保障。
义务履行逐份记录核对
-/
def check_b348a4d7de94_4 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, "坚持公共交通优先发展战略，将公共汽车客运事业发展纳入国民经济和社会发展规划以及年度计划，在资金投入、规划用地、设施建设与维护、道路通行等方面给予优先保障"⟩
theorem rule_b348a4d7de94_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_b348a4d7de94_4 s allSeen xs = positive check_b348a4d7de94_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b348a4d7de94_4 x) ∧
    (review check_b348a4d7de94_4 s allSeen xs = negative check_b348a4d7de94_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b348a4d7de94_4 xs = .no) :=
  ⟨positive_iff check_b348a4d7de94_4 s allSeen xs, negative_iff check_b348a4d7de94_4 s allSeen xs⟩
example : tests check_b348a4d7de94_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当按照环境卫生相关规划合理布局、统筹建设垃圾分类处置设施、垃圾转运站、公共厕所等公共环境卫生设施。
义务履行逐份记录核对
-/
def check_de15729894bf_29 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, "按照环境卫生相关规划合理布局、统筹建设垃圾分类处置设施、垃圾转运站、公共厕所等公共环境卫生设施"⟩
theorem rule_de15729894bf_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_de15729894bf_29 s allSeen xs = positive check_de15729894bf_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_de15729894bf_29 x) ∧
    (review check_de15729894bf_29 s allSeen xs = negative check_de15729894bf_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_de15729894bf_29 xs = .no) :=
  ⟨positive_iff check_de15729894bf_29 s allSeen xs, negative_iff check_de15729894bf_29 s allSeen xs⟩
example : tests check_de15729894bf_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十六条（节选）　市、区人民政府及其文化广电和旅游（文物）部门应当完善与大运河相关的非物质文化遗产代表性项目保护单位、代表性传承人制度，通过补助资助、提供展示平台或者场地等方式，支持大运河相关的非物质文化遗产代表性项目保护单位、代表性传承人开展传承、传播活动。
义务履行逐份记录核对
-/
def check_f080900bd144_36 : Rule :=
  ⟨"市、区人民政府及其文化广电和旅游（文物）部门", .duty, "完善与大运河相关的非物质文化遗产代表性项目保护单位、代表性传承人制度，通过补助资助、提供展示平台或者场地等方式，支持大运河相关的非物质文化遗产代表性项目保护单位、代表性传承人开展传承、传播活动"⟩
theorem rule_f080900bd144_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_f080900bd144_36 s allSeen xs = positive check_f080900bd144_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f080900bd144_36 x) ∧
    (review check_f080900bd144_36 s allSeen xs = negative check_f080900bd144_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f080900bd144_36 xs = .no) :=
  ⟨positive_iff check_f080900bd144_36 s allSeen xs, negative_iff check_f080900bd144_36 s allSeen xs⟩
example : tests check_f080900bd144_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当在示范应用基础上，推进智能车联网产品和服务全域应用，赋能智慧交通发展和智慧城市建设。
义务履行逐份记录核对
-/
def check_e722230d3549_29 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, "在示范应用基础上，推进智能车联网产品和服务全域应用，赋能智慧交通发展和智慧城市建设"⟩
theorem rule_e722230d3549_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_e722230d3549_29 s allSeen xs = positive check_e722230d3549_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e722230d3549_29 x) ∧
    (review check_e722230d3549_29 s allSeen xs = negative check_e722230d3549_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e722230d3549_29 xs = .no) :=
  ⟨positive_iff check_e722230d3549_29 s allSeen xs, negative_iff check_e722230d3549_29 s allSeen xs⟩
example : tests check_e722230d3549_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第六十二条（节选）　市、县级市（区）人民政府应当成立由科技、产业、投资、法律、财税、知识产权等高层次专家组成的科技创新决策咨询委员会，建立科技创新决策企业咨询制度。
义务履行逐份记录核对
-/
def check_89dce6e46fe9_62 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, "成立由科技、产业、投资、法律、财税、知识产权等高层次专家组成的科技创新决策咨询委员会，建立科技创新决策企业咨询制度"⟩
theorem rule_89dce6e46fe9_62 (s allSeen : Fact) (xs : List Entry) :
    (review check_89dce6e46fe9_62 s allSeen xs = positive check_89dce6e46fe9_62.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_89dce6e46fe9_62 x) ∧
    (review check_89dce6e46fe9_62 s allSeen xs = negative check_89dce6e46fe9_62.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_89dce6e46fe9_62 xs = .no) :=
  ⟨positive_iff check_89dce6e46fe9_62 s allSeen xs, negative_iff check_89dce6e46fe9_62 s allSeen xs⟩
example : tests check_89dce6e46fe9_62 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第三十条（节选）　市人民政府、相关政府应当构建稳定的生态保护补偿资金投入机制，落实生态保护补偿资金，确保其用于生态保护补偿。
义务履行逐份记录核对
-/
def check_82c769c05924_30 : Rule :=
  ⟨"市人民政府、相关政府", .duty, "构建稳定的生态保护补偿资金投入机制，落实生态保护补偿资金，确保其用于生态保护补偿"⟩
theorem rule_82c769c05924_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_82c769c05924_30 s allSeen xs = positive check_82c769c05924_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_82c769c05924_30 x) ∧
    (review check_82c769c05924_30 s allSeen xs = negative check_82c769c05924_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_82c769c05924_30 xs = .no) :=
  ⟨positive_iff check_82c769c05924_30 s allSeen xs, negative_iff check_82c769c05924_30 s allSeen xs⟩
example : tests check_82c769c05924_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
