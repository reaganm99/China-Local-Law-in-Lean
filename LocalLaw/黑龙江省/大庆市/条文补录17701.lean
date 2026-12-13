import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第十七条（节选）　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_11d725c005da_17 : Rule :=
  ⟨⟨"在市人民代表大会闭会期间，常务委员会", .option, "对市人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但", .ban, "同该地方性法规的基本原则相抵触"⟩⟩
theorem rule_11d725c005da_17 (a b : Evidence) :
    review check_11d725c005da_17 a b =
      (interpret check_11d725c005da_17.first.mode .yes, interpret check_11d725c005da_17.second.mode .yes) ↔
      (a.applies check_11d725c005da_17.first = .yes ∧ a.occurrence check_11d725c005da_17.first = .yes) ∧
      (b.applies check_11d725c005da_17.second = .yes ∧ b.occurrence check_11d725c005da_17.second = .yes) :=
  review_iff check_11d725c005da_17 a b
example : tests check_11d725c005da_17 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第九条（节选）　任何单位、组织和个人有权对违反机动车停车场规划、建设、经营和管理规定的行为进行举报，城市管理、自然资源、住房和城乡建设、公安机关交通管理、市场监督管理、消防救援、人防等部门应当按照各自职责，依法及时核实处理。
相邻行为分别核对权利与义务
-/
def check_ca3aba27e2bb_9 : Rule :=
  ⟨⟨"任何单位、组织和个人", .right, "对违反机动车停车场规划、建设、经营和管理规定的行为进行举报"⟩, ⟨"城市管理、自然资源、住房和城乡建设、公安机关交通管理、市场监督管理、消防救援、人防等部门", .duty, "按照各自职责，依法及时核实处理"⟩⟩
theorem rule_ca3aba27e2bb_9 (a b : Evidence) :
    review check_ca3aba27e2bb_9 a b =
      (interpret check_ca3aba27e2bb_9.first.mode .yes, interpret check_ca3aba27e2bb_9.second.mode .yes) ↔
      (a.applies check_ca3aba27e2bb_9.first = .yes ∧ a.occurrence check_ca3aba27e2bb_9.first = .yes) ∧
      (b.applies check_ca3aba27e2bb_9.second = .yes ∧ b.occurrence check_ca3aba27e2bb_9.second = .yes) :=
  review_iff check_ca3aba27e2bb_9 a b
example : tests check_ca3aba27e2bb_9 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
