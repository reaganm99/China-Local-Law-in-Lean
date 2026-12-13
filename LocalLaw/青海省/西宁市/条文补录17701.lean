import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第五十五条（节选）　市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_7e740532c39c_55 : Rule :=
  ⟨⟨"市人民代表大会闭会期间，常务委员会", .option, "对市人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但", .ban, "同该地方性法规的基本原则相抵触"⟩⟩
theorem rule_7e740532c39c_55 (a b : Evidence) :
    review check_7e740532c39c_55 a b =
      (interpret check_7e740532c39c_55.first.mode .yes, interpret check_7e740532c39c_55.second.mode .yes) ↔
      (a.applies check_7e740532c39c_55.first = .yes ∧ a.occurrence check_7e740532c39c_55.first = .yes) ∧
      (b.applies check_7e740532c39c_55.second = .yes ∧ b.occurrence check_7e740532c39c_55.second = .yes) :=
  review_iff check_7e740532c39c_55 a b
example : tests check_7e740532c39c_55 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第六条（节选）　任何单位和个人有权对违反本条例的行为进行举报，相关部门应当对举报依法受理并及时查处，将查处结果告知举报人。
相邻行为分别核对权利与义务
-/
def check_a9b90ffd6e59_6 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对违反本条例的行为进行举报"⟩, ⟨"相关部门", .duty, "对举报依法受理并及时查处，将查处结果告知举报人"⟩⟩
theorem rule_a9b90ffd6e59_6 (a b : Evidence) :
    review check_a9b90ffd6e59_6 a b =
      (interpret check_a9b90ffd6e59_6.first.mode .yes, interpret check_a9b90ffd6e59_6.second.mode .yes) ↔
      (a.applies check_a9b90ffd6e59_6.first = .yes ∧ a.occurrence check_a9b90ffd6e59_6.first = .yes) ∧
      (b.applies check_a9b90ffd6e59_6.second = .yes ∧ b.occurrence check_a9b90ffd6e59_6.second = .yes) :=
  review_iff check_a9b90ffd6e59_6 a b
example : tests check_a9b90ffd6e59_6 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
