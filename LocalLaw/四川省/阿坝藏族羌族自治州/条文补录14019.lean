import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第三条（节选）　建设工程、旅游开发和文物保护利用等活动必须遵守文物保护工作方针，不得对文物造成损害。
同句分段核对义务与禁止
-/
def check_af0ef165764b_3 : Rule :=
  ⟨⟨"建设工程、旅游开发和文物保护利用等活动", .duty, "遵守文物保护工作方针"⟩, ⟨"", .ban, "对文物造成损害"⟩⟩
theorem rule_af0ef165764b_3 (a b : Evidence) :
    review check_af0ef165764b_3 a b =
      (interpret check_af0ef165764b_3.first.mode .yes, interpret check_af0ef165764b_3.second.mode .yes) ↔
      (a.applies check_af0ef165764b_3.first = .yes ∧ a.occurrence check_af0ef165764b_3.first = .yes) ∧
      (b.applies check_af0ef165764b_3.second = .yes ∧ b.occurrence check_af0ef165764b_3.second = .yes) :=
  review_iff check_af0ef165764b_3 a b
example : tests check_af0ef165764b_3 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第六条（节选）　中央和省级财政下达的文物保护专项资金，应当按照规定使用，任何单位和个人不得侵占、截留、挪用。
同句分段核对义务与禁止
-/
def check_af0ef165764b_6 : Rule :=
  ⟨⟨"中央和省级财政下达的文物保护专项资金，", .duty, "按照规定使用"⟩, ⟨"任何单位和个人", .ban, "侵占、截留、挪用"⟩⟩
theorem rule_af0ef165764b_6 (a b : Evidence) :
    review check_af0ef165764b_6 a b =
      (interpret check_af0ef165764b_6.first.mode .yes, interpret check_af0ef165764b_6.second.mode .yes) ↔
      (a.applies check_af0ef165764b_6.first = .yes ∧ a.occurrence check_af0ef165764b_6.first = .yes) ∧
      (b.applies check_af0ef165764b_6.second = .yes ∧ b.occurrence check_af0ef165764b_6.second = .yes) :=
  review_iff check_af0ef165764b_6 a b
example : tests check_af0ef165764b_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
