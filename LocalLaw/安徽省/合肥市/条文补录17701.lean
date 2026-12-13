import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第九条（节选）　有关部门受理道路测试、示范应用申请后，应当会同市工业和信息化主管部门、交通运输、公安机关交通管理等部门开展安全性自我声明确认工作，并可以组织第三方机构进行评估。
相邻行为分别核对义务与可选行为
-/
def check_58d4255729b2_9 : Rule :=
  ⟨⟨"有关部门受理道路测试、示范应用申请后，", .duty, "会同市工业和信息化主管部门、交通运输、公安机关交通管理等部门开展安全性自我声明确认工作"⟩, ⟨"并", .option, "组织第三方机构进行评估"⟩⟩
theorem rule_58d4255729b2_9 (a b : Evidence) :
    review check_58d4255729b2_9 a b =
      (interpret check_58d4255729b2_9.first.mode .yes, interpret check_58d4255729b2_9.second.mode .yes) ↔
      (a.applies check_58d4255729b2_9.first = .yes ∧ a.occurrence check_58d4255729b2_9.first = .yes) ∧
      (b.applies check_58d4255729b2_9.second = .yes ∧ b.occurrence check_58d4255729b2_9.second = .yes) :=
  review_iff check_58d4255729b2_9 a b
example : tests check_58d4255729b2_9 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第十一条（节选）　统计机构、统计人员应当恪守职业道德，依照统计法律、法规和统计制度如实报送统计资料，并对所报送的统计资料的真实性负责，对强令或者授意篡改统计资料、编造虚假数据的行为，应当予以拒绝、抵制。
相邻行为分别核对义务与义务
-/
def check_5a98621ecafb_11 : Rule :=
  ⟨⟨"统计机构、统计人员", .duty, "恪守职业道德，依照统计法律、法规和统计制度如实报送统计资料，并对所报送的统计资料的真实性负责，对强令或者授意篡改统计资料、编造虚假数据的行为"⟩, ⟨"", .duty, "予以拒绝、抵制"⟩⟩
theorem rule_5a98621ecafb_11 (a b : Evidence) :
    review check_5a98621ecafb_11 a b =
      (interpret check_5a98621ecafb_11.first.mode .yes, interpret check_5a98621ecafb_11.second.mode .yes) ↔
      (a.applies check_5a98621ecafb_11.first = .yes ∧ a.occurrence check_5a98621ecafb_11.first = .yes) ∧
      (b.applies check_5a98621ecafb_11.second = .yes ∧ b.occurrence check_5a98621ecafb_11.second = .yes) :=
  review_iff check_5a98621ecafb_11 a b
example : tests check_5a98621ecafb_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第八条（节选）　公民、法人或者其他组织对违反预算法律、法规的行为，有权向各级人民代表大会及其常委会或者其他有关国家机关进行检举、控告，任何单位或者个人不得压制和打击报复。
相邻行为分别核对权利与禁止
-/
def check_b0a200cd1d0b_8 : Rule :=
  ⟨⟨"公民、法人或者其他组织对违反预算法律、法规的行为，", .right, "向各级人民代表大会及其常委会或者其他有关国家机关进行检举、控告"⟩, ⟨"任何单位或者个人", .ban, "压制和打击报复"⟩⟩
theorem rule_b0a200cd1d0b_8 (a b : Evidence) :
    review check_b0a200cd1d0b_8 a b =
      (interpret check_b0a200cd1d0b_8.first.mode .yes, interpret check_b0a200cd1d0b_8.second.mode .yes) ↔
      (a.applies check_b0a200cd1d0b_8.first = .yes ∧ a.occurrence check_b0a200cd1d0b_8.first = .yes) ∧
      (b.applies check_b0a200cd1d0b_8.second = .yes ∧ b.occurrence check_b0a200cd1d0b_8.second = .yes) :=
  review_iff check_b0a200cd1d0b_8 a b
example : tests check_b0a200cd1d0b_8 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

end LocalLaw.Supplement
