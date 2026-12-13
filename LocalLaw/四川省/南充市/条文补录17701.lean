import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第三十九条（节选）　市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_d463517bf8b4_39 : Rule :=
  ⟨⟨"市人民代表大会闭会期间，市人民代表大会常务委员会", .option, "对市人民代表大会制定的地方性法规进行部分补充和修改"⟩, ⟨"但是", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_d463517bf8b4_39 (a b : Evidence) :
    review check_d463517bf8b4_39 a b =
      (interpret check_d463517bf8b4_39.first.mode .yes, interpret check_d463517bf8b4_39.second.mode .yes) ↔
      (a.applies check_d463517bf8b4_39.first = .yes ∧ a.occurrence check_d463517bf8b4_39.first = .yes) ∧
      (b.applies check_d463517bf8b4_39.second = .yes ∧ b.occurrence check_d463517bf8b4_39.second = .yes) :=
  review_iff check_d463517bf8b4_39 a b
example : tests check_d463517bf8b4_39 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第二十五条（节选）　对物业服务区域内的违法行为，业主、物业使用人有权向相关行政主管部门投诉、举报，对侵害自己合法权益的行为，可以依法向人民法院提起诉讼。
相邻行为分别核对权利与可选行为
-/
def check_9f4dbcbcf9e2_25 : Rule :=
  ⟨⟨"对物业服务区域内的违法行为，业主、物业使用人", .right, "向相关行政主管部门投诉、举报，对侵害自己合法权益的行为"⟩, ⟨"", .option, "依法向人民法院提起诉讼"⟩⟩
theorem rule_9f4dbcbcf9e2_25 (a b : Evidence) :
    review check_9f4dbcbcf9e2_25 a b =
      (interpret check_9f4dbcbcf9e2_25.first.mode .yes, interpret check_9f4dbcbcf9e2_25.second.mode .yes) ↔
      (a.applies check_9f4dbcbcf9e2_25.first = .yes ∧ a.occurrence check_9f4dbcbcf9e2_25.first = .yes) ∧
      (b.applies check_9f4dbcbcf9e2_25.second = .yes ∧ b.occurrence check_9f4dbcbcf9e2_25.second = .yes) :=
  review_iff check_9f4dbcbcf9e2_25 a b
example : tests check_9f4dbcbcf9e2_25 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

end LocalLaw.Supplement
