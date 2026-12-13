import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三十八条（节选）　市住房公积金管理中心违反住房公积金管理规定的，任何单位或者个人可以向财政、审计、监察等有关机关投诉、举报，有关机关应当依法处理。
相邻行为分别核对可选行为与义务
-/
def check_d5befb561a8b_38 : Rule :=
  ⟨⟨"市住房公积金管理中心违反住房公积金管理规定的，任何单位或者个人", .option, "向财政、审计、监察等有关机关投诉、举报"⟩, ⟨"有关机关", .duty, "依法处理"⟩⟩
theorem rule_d5befb561a8b_38 (a b : Evidence) :
    review check_d5befb561a8b_38 a b =
      (interpret check_d5befb561a8b_38.first.mode .yes, interpret check_d5befb561a8b_38.second.mode .yes) ↔
      (a.applies check_d5befb561a8b_38.first = .yes ∧ a.occurrence check_d5befb561a8b_38.first = .yes) ∧
      (b.applies check_d5befb561a8b_38.second = .yes ∧ b.occurrence check_d5befb561a8b_38.second = .yes) :=
  review_iff check_d5befb561a8b_38 a b
example : tests check_d5befb561a8b_38 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十四条（节选）　在具有清真饮食习惯的少数民族职工较多的机关、学校、企业事业单位，应当设清真食堂或者清真伙食，对单位没有清真食堂或者清真伙食的具有清真饮食习惯的少数民族职工，应当按照规定发给伙食补助费。
相邻行为分别核对义务与义务
-/
def check_0f14257b68c7_34 : Rule :=
  ⟨⟨"在具有清真饮食习惯的少数民族职工较多的机关、学校、企业事业单位，", .duty, "设清真食堂或者清真伙食，对单位没有清真食堂或者清真伙食的具有清真饮食习惯的少数民族职工"⟩, ⟨"", .duty, "按照规定发给伙食补助费"⟩⟩
theorem rule_0f14257b68c7_34 (a b : Evidence) :
    review check_0f14257b68c7_34 a b =
      (interpret check_0f14257b68c7_34.first.mode .yes, interpret check_0f14257b68c7_34.second.mode .yes) ↔
      (a.applies check_0f14257b68c7_34.first = .yes ∧ a.occurrence check_0f14257b68c7_34.first = .yes) ∧
      (b.applies check_0f14257b68c7_34.second = .yes ∧ b.occurrence check_0f14257b68c7_34.second = .yes) :=
  review_iff check_0f14257b68c7_34 a b
example : tests check_0f14257b68c7_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第二十五条（节选）　院前医疗急救机构及其人员在运送患者过程中不得牟取不正当利益，不得因指挥调度、费用等因素拒绝、推诿或者延误提供院前医疗急救服务。
相邻行为分别核对禁止与禁止
-/
def check_ce4d30c74586_25 : Rule :=
  ⟨⟨"院前医疗急救机构及其人员在运送患者过程中", .ban, "牟取不正当利益"⟩, ⟨"", .ban, "因指挥调度、费用等因素拒绝、推诿或者延误提供院前医疗急救服务"⟩⟩
theorem rule_ce4d30c74586_25 (a b : Evidence) :
    review check_ce4d30c74586_25 a b =
      (interpret check_ce4d30c74586_25.first.mode .yes, interpret check_ce4d30c74586_25.second.mode .yes) ↔
      (a.applies check_ce4d30c74586_25.first = .yes ∧ a.occurrence check_ce4d30c74586_25.first = .yes) ∧
      (b.applies check_ce4d30c74586_25.second = .yes ∧ b.occurrence check_ce4d30c74586_25.second = .yes) :=
  review_iff check_ce4d30c74586_25 a b
example : tests check_ce4d30c74586_25 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十七条（节选）　不得在科技活动中弄虚作假，不得参加、支持迷信活动。
相邻行为分别核对禁止与禁止
-/
def check_61cff7ee9619_57 : Rule :=
  ⟨⟨"", .ban, "在科技活动中弄虚作假"⟩, ⟨"", .ban, "参加、支持迷信活动"⟩⟩
theorem rule_61cff7ee9619_57 (a b : Evidence) :
    review check_61cff7ee9619_57 a b =
      (interpret check_61cff7ee9619_57.first.mode .yes, interpret check_61cff7ee9619_57.second.mode .yes) ↔
      (a.applies check_61cff7ee9619_57.first = .yes ∧ a.occurrence check_61cff7ee9619_57.first = .yes) ∧
      (b.applies check_61cff7ee9619_57.second = .yes ∧ b.occurrence check_61cff7ee9619_57.second = .yes) :=
  review_iff check_61cff7ee9619_57 a b
example : tests check_61cff7ee9619_57 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
