import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第三十三条（节选）　对于违反城市更新有关规定的行为，任何单位和个人有权向市、县（市）区有关主管部门投诉、举报，有关主管部门应当按照规定进行核实、处理。
相邻行为分别核对权利与义务
-/
def check_919a965d6b6f_33 : Rule :=
  ⟨⟨"对于违反城市更新有关规定的行为，任何单位和个人", .right, "向市、县（市）区有关主管部门投诉、举报"⟩, ⟨"有关主管部门", .duty, "按照规定进行核实、处理"⟩⟩
theorem rule_919a965d6b6f_33 (a b : Evidence) :
    review check_919a965d6b6f_33 a b =
      (interpret check_919a965d6b6f_33.first.mode .yes, interpret check_919a965d6b6f_33.second.mode .yes) ↔
      (a.applies check_919a965d6b6f_33.first = .yes ∧ a.occurrence check_919a965d6b6f_33.first = .yes) ∧
      (b.applies check_919a965d6b6f_33.second = .yes ∧ b.occurrence check_919a965d6b6f_33.second = .yes) :=
  review_iff check_919a965d6b6f_33 a b
example : tests check_919a965d6b6f_33 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第四十四条（节选）　物业服务企业可以将物业管理区域内的专项服务业务委托给专业性服务企业，但不得将该区域内的全部服务业务一并委托给他人。
相邻行为分别核对可选行为与禁止
-/
def check_c722dd296872_44 : Rule :=
  ⟨⟨"物业服务企业", .option, "将物业管理区域内的专项服务业务委托给专业性服务企业"⟩, ⟨"但", .ban, "将该区域内的全部服务业务一并委托给他人"⟩⟩
theorem rule_c722dd296872_44 (a b : Evidence) :
    review check_c722dd296872_44 a b =
      (interpret check_c722dd296872_44.first.mode .yes, interpret check_c722dd296872_44.second.mode .yes) ↔
      (a.applies check_c722dd296872_44.first = .yes ∧ a.occurrence check_c722dd296872_44.first = .yes) ∧
      (b.applies check_c722dd296872_44.second = .yes ∧ b.occurrence check_c722dd296872_44.second = .yes) :=
  review_iff check_c722dd296872_44 a b
example : tests check_c722dd296872_44 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
