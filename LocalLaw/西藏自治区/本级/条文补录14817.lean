import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十七条（节选）　对于可能导致档案严重损毁和不安全的，县级以上人民政府档案行政部门有权决定综合档案馆代为保管，确保档案的完整和安全，必要时可以征购或者收购。
同句分段核对权利与可选行为
-/
def check_2baa97a9bbce_37 : Rule :=
  ⟨⟨"对于可能导致档案严重损毁和不安全的，县级以上人民政府档案行政部门", .right, "决定综合档案馆代为保管，确保档案的完整和安全"⟩, ⟨"必要时", .option, "征购或者收购"⟩⟩
theorem rule_2baa97a9bbce_37 (a b : Evidence) :
    review check_2baa97a9bbce_37 a b =
      (interpret check_2baa97a9bbce_37.first.mode .yes, interpret check_2baa97a9bbce_37.second.mode .yes) ↔
      (a.applies check_2baa97a9bbce_37.first = .yes ∧ a.occurrence check_2baa97a9bbce_37.first = .yes) ∧
      (b.applies check_2baa97a9bbce_37.second = .yes ∧ b.occurrence check_2baa97a9bbce_37.second = .yes) :=
  review_iff check_2baa97a9bbce_37 a b
example : tests check_2baa97a9bbce_37 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十五条（节选）　未成年人的父母或者其他监护人应当配合矫治教育措施的实施，不得妨碍阻挠或者放任不管。
同句分段核对义务与禁止
-/
def check_b7d1c1323c52_25 : Rule :=
  ⟨⟨"未成年人的父母或者其他监护人", .duty, "配合矫治教育措施的实施"⟩, ⟨"", .ban, "妨碍阻挠或者放任不管"⟩⟩
theorem rule_b7d1c1323c52_25 (a b : Evidence) :
    review check_b7d1c1323c52_25 a b =
      (interpret check_b7d1c1323c52_25.first.mode .yes, interpret check_b7d1c1323c52_25.second.mode .yes) ↔
      (a.applies check_b7d1c1323c52_25.first = .yes ∧ a.occurrence check_b7d1c1323c52_25.first = .yes) ∧
      (b.applies check_b7d1c1323c52_25.second = .yes ∧ b.occurrence check_b7d1c1323c52_25.second = .yes) :=
  review_iff check_b7d1c1323c52_25 a b
example : tests check_b7d1c1323c52_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三十七条（节选）　抗旱经费和抗旱物资应当专项使用，任何单位和个人不得截留、挤占、挪用和私分。
同句分段核对义务与禁止
-/
def check_cc96109000b4_37 : Rule :=
  ⟨⟨"抗旱经费和抗旱物资", .duty, "专项使用"⟩, ⟨"任何单位和个人", .ban, "截留、挤占、挪用和私分"⟩⟩
theorem rule_cc96109000b4_37 (a b : Evidence) :
    review check_cc96109000b4_37 a b =
      (interpret check_cc96109000b4_37.first.mode .yes, interpret check_cc96109000b4_37.second.mode .yes) ↔
      (a.applies check_cc96109000b4_37.first = .yes ∧ a.occurrence check_cc96109000b4_37.first = .yes) ∧
      (b.applies check_cc96109000b4_37.second = .yes ∧ b.occurrence check_cc96109000b4_37.second = .yes) :=
  review_iff check_cc96109000b4_37 a b
example : tests check_cc96109000b4_37 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二十五条（节选）　职工代表大会依法通过的决议、决定、办法和方案，任何单位和个人不得变更；如需变更，应当提请职工代表大会重新审议。
同句分段核对禁止与义务
-/
def check_573444d651a1_25 : Rule :=
  ⟨⟨"职工代表大会依法通过的决议、决定、办法和方案，任何单位和个人", .ban, "变更"⟩, ⟨"如需变更，", .duty, "提请职工代表大会重新审议"⟩⟩
theorem rule_573444d651a1_25 (a b : Evidence) :
    review check_573444d651a1_25 a b =
      (interpret check_573444d651a1_25.first.mode .yes, interpret check_573444d651a1_25.second.mode .yes) ↔
      (a.applies check_573444d651a1_25.first = .yes ∧ a.occurrence check_573444d651a1_25.first = .yes) ∧
      (b.applies check_573444d651a1_25.second = .yes ∧ b.occurrence check_573444d651a1_25.second = .yes) :=
  review_iff check_573444d651a1_25 a b
example : tests check_573444d651a1_25 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
