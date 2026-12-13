import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第六条（节选）　任何单位和个人都应当依法使用和保护城市排水设施，有权制止和举报违法行为。
同句分段核对义务与权利
-/
def check_67c417e9b154_6 : Rule :=
  ⟨⟨"任何单位和个人都", .duty, "依法使用和保护城市排水设施"⟩, ⟨"", .right, "制止和举报违法行为"⟩⟩
theorem rule_67c417e9b154_6 (a b : Evidence) :
    review check_67c417e9b154_6 a b =
      (interpret check_67c417e9b154_6.first.mode .yes, interpret check_67c417e9b154_6.second.mode .yes) ↔
      (a.applies check_67c417e9b154_6.first = .yes ∧ a.occurrence check_67c417e9b154_6.first = .yes) ∧
      (b.applies check_67c417e9b154_6.second = .yes ∧ b.occurrence check_67c417e9b154_6.second = .yes) :=
  review_iff check_67c417e9b154_6 a b
example : tests check_67c417e9b154_6 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十三条（节选）　厕所、化粪池应当保持畅通，粪便不得满溢。
同句分段核对义务与禁止
-/
def check_978e1ca95937_43 : Rule :=
  ⟨⟨"厕所、化粪池", .duty, "保持畅通"⟩, ⟨"粪便", .ban, "满溢"⟩⟩
theorem rule_978e1ca95937_43 (a b : Evidence) :
    review check_978e1ca95937_43 a b =
      (interpret check_978e1ca95937_43.first.mode .yes, interpret check_978e1ca95937_43.second.mode .yes) ↔
      (a.applies check_978e1ca95937_43.first = .yes ∧ a.occurrence check_978e1ca95937_43.first = .yes) ∧
      (b.applies check_978e1ca95937_43.second = .yes ∧ b.occurrence check_978e1ca95937_43.second = .yes) :=
  review_iff check_978e1ca95937_43 a b
example : tests check_978e1ca95937_43 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十三条（节选）　机动车驾驶人不得离车，上下人员或者装卸物品后应当立即驶离。
同句分段核对禁止与义务
-/
def check_58a46af76686_43 : Rule :=
  ⟨⟨"机动车驾驶人", .ban, "离车"⟩, ⟨"上下人员或者装卸物品后", .duty, "立即驶离"⟩⟩
theorem rule_58a46af76686_43 (a b : Evidence) :
    review check_58a46af76686_43 a b =
      (interpret check_58a46af76686_43.first.mode .yes, interpret check_58a46af76686_43.second.mode .yes) ↔
      (a.applies check_58a46af76686_43.first = .yes ∧ a.occurrence check_58a46af76686_43.first = .yes) ∧
      (b.applies check_58a46af76686_43.second = .yes ∧ b.occurrence check_58a46af76686_43.second = .yes) :=
  review_iff check_58a46af76686_43 a b
example : tests check_58a46af76686_43 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
