import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六条（节选）　人民团体、企事业单位、社会组织应当按照公共卫生服务相关法律、法规承担相应职责。
义务履行逐份记录核对
-/
def check_e6dcb20bf463_6 : Rule :=
  ⟨"人民团体、企事业单位、社会组织", .duty, "按照公共卫生服务相关法律、法规承担相应职责"⟩
theorem rule_e6dcb20bf463_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_e6dcb20bf463_6 s allSeen xs = positive check_e6dcb20bf463_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e6dcb20bf463_6 x) ∧
    (review check_e6dcb20bf463_6 s allSeen xs = negative check_e6dcb20bf463_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e6dcb20bf463_6 xs = .no) :=
  ⟨positive_iff check_e6dcb20bf463_6 s allSeen xs, negative_iff check_e6dcb20bf463_6 s allSeen xs⟩
example : tests check_e6dcb20bf463_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第六条（节选）　市容和环境卫生行政主管部门以及相关职能部门、镇（乡）人民政府、街道办事处应当建立信息化管理制度、巡查制度、投诉举报受理制度等，加强市容和环境卫生管理。
义务履行逐份记录核对
-/
def check_7b42560fa6aa_6 : Rule :=
  ⟨"市容和环境卫生行政主管部门以及相关职能部门、镇（乡）人民政府、街道办事处", .duty, "建立信息化管理制度、巡查制度、投诉举报受理制度等，加强市容和环境卫生管理"⟩
theorem rule_7b42560fa6aa_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_7b42560fa6aa_6 s allSeen xs = positive check_7b42560fa6aa_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7b42560fa6aa_6 x) ∧
    (review check_7b42560fa6aa_6 s allSeen xs = negative check_7b42560fa6aa_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7b42560fa6aa_6 xs = .no) :=
  ⟨positive_iff check_7b42560fa6aa_6 s allSeen xs, negative_iff check_7b42560fa6aa_6 s allSeen xs⟩
example : tests check_7b42560fa6aa_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
