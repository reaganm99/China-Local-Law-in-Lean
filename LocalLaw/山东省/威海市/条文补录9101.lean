import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十三条（节选）　镇人民政府、街道办事处应当将社区养老服务设施与教育、文化、体育等公共服务设施的功能相衔接，统筹发挥社区公共服务设施的养老服务功能。
义务履行逐份记录核对
-/
def check_f9d788f9021c_13 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "将社区养老服务设施与教育、文化、体育等公共服务设施的功能相衔接，统筹发挥社区公共服务设施的养老服务功能"⟩
theorem rule_f9d788f9021c_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9d788f9021c_13 s allSeen xs = positive check_f9d788f9021c_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9d788f9021c_13 x) ∧
    (review check_f9d788f9021c_13 s allSeen xs = negative check_f9d788f9021c_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9d788f9021c_13 xs = .no) :=
  ⟨positive_iff check_f9d788f9021c_13 s allSeen xs, negative_iff check_f9d788f9021c_13 s allSeen xs⟩
example : tests check_f9d788f9021c_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十一条（节选）　市、文登区人民政府农业农村、市场监督管理等部门应当协作配合，逐步建立统一的文登西洋参种植、采收、加工、仓储、流通的全过程质量可追溯体系。
义务履行逐份记录核对
-/
def check_f1b72052fde5_31 : Rule :=
  ⟨"市、文登区人民政府农业农村、市场监督管理等部门", .duty, "协作配合，逐步建立统一的文登西洋参种植、采收、加工、仓储、流通的全过程质量可追溯体系"⟩
theorem rule_f1b72052fde5_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1b72052fde5_31 s allSeen xs = positive check_f1b72052fde5_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1b72052fde5_31 x) ∧
    (review check_f1b72052fde5_31 s allSeen xs = negative check_f1b72052fde5_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1b72052fde5_31 xs = .no) :=
  ⟨positive_iff check_f1b72052fde5_31 s allSeen xs, negative_iff check_f1b72052fde5_31 s allSeen xs⟩
example : tests check_f1b72052fde5_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第十七条（节选）　瓶装气体销售、储存、运输单位应当将各自环节的气瓶以及相关信息及时上传至本市气瓶信息追溯平台，实现气瓶信息的动态追溯。
义务履行逐份记录核对
-/
def check_1dd54055c470_17 : Rule :=
  ⟨"瓶装气体销售、储存、运输单位", .duty, "将各自环节的气瓶以及相关信息及时上传至本市气瓶信息追溯平台，实现气瓶信息的动态追溯"⟩
theorem rule_1dd54055c470_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_1dd54055c470_17 s allSeen xs = positive check_1dd54055c470_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1dd54055c470_17 x) ∧
    (review check_1dd54055c470_17 s allSeen xs = negative check_1dd54055c470_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1dd54055c470_17 xs = .no) :=
  ⟨positive_iff check_1dd54055c470_17 s allSeen xs, negative_iff check_1dd54055c470_17 s allSeen xs⟩
example : tests check_1dd54055c470_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
