import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第二十条（节选）　学校体育设施应当用于体育教学和体育活动，现有学校体育设施的面积不得减少。
同句分段核对义务与禁止
-/
def check_d0ae82183e88_20 : Rule :=
  ⟨⟨"学校体育设施", .duty, "用于体育教学和体育活动"⟩, ⟨"现有学校体育设施的面积", .ban, "减少"⟩⟩
theorem rule_d0ae82183e88_20 (a b : Evidence) :
    review check_d0ae82183e88_20 a b =
      (interpret check_d0ae82183e88_20.first.mode .yes, interpret check_d0ae82183e88_20.second.mode .yes) ↔
      (a.applies check_d0ae82183e88_20.first = .yes ∧ a.occurrence check_d0ae82183e88_20.first = .yes) ∧
      (b.applies check_d0ae82183e88_20.second = .yes ∧ b.occurrence check_d0ae82183e88_20.second = .yes) :=
  review_iff check_d0ae82183e88_20 a b
example : tests check_d0ae82183e88_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第二十一条（节选）　劳动和社会保障行政部门依照规定实施劳动和社会保障年度审查时，应当事先公告，被审查单位应当自觉接受审查。
同句分段核对义务与义务
-/
def check_d625ad9909b8_21 : Rule :=
  ⟨⟨"劳动和社会保障行政部门依照规定实施劳动和社会保障年度审查时，", .duty, "事先公告"⟩, ⟨"被审查单位", .duty, "自觉接受审查"⟩⟩
theorem rule_d625ad9909b8_21 (a b : Evidence) :
    review check_d625ad9909b8_21 a b =
      (interpret check_d625ad9909b8_21.first.mode .yes, interpret check_d625ad9909b8_21.second.mode .yes) ↔
      (a.applies check_d625ad9909b8_21.first = .yes ∧ a.occurrence check_d625ad9909b8_21.first = .yes) ∧
      (b.applies check_d625ad9909b8_21.second = .yes ∧ b.occurrence check_d625ad9909b8_21.second = .yes) :=
  review_iff check_d625ad9909b8_21 a b
example : tests check_d625ad9909b8_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第三十八条（节选）　幼儿园、小学应当建立幼儿和一、二年级学生上下学接送交接制度，不得将学生交给其监护人或者其委托人以外的人。
同句分段核对义务与禁止
-/
def check_e731cc5329d4_38 : Rule :=
  ⟨⟨"幼儿园、小学", .duty, "建立幼儿和一、二年级学生上下学接送交接制度"⟩, ⟨"", .ban, "将学生交给其监护人或者其委托人以外的人"⟩⟩
theorem rule_e731cc5329d4_38 (a b : Evidence) :
    review check_e731cc5329d4_38 a b =
      (interpret check_e731cc5329d4_38.first.mode .yes, interpret check_e731cc5329d4_38.second.mode .yes) ↔
      (a.applies check_e731cc5329d4_38.first = .yes ∧ a.occurrence check_e731cc5329d4_38.first = .yes) ∧
      (b.applies check_e731cc5329d4_38.second = .yes ∧ b.occurrence check_e731cc5329d4_38.second = .yes) :=
  review_iff check_e731cc5329d4_38 a b
example : tests check_e731cc5329d4_38 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十三条（节选）　赡养人应当关心老年人的健康，不得要求老年人承担力不能及或者有损健康的劳动。
同句分段核对义务与禁止
-/
def check_278e2a2c3dd0_13 : Rule :=
  ⟨⟨"赡养人", .duty, "关心老年人的健康"⟩, ⟨"", .ban, "要求老年人承担力不能及或者有损健康的劳动"⟩⟩
theorem rule_278e2a2c3dd0_13 (a b : Evidence) :
    review check_278e2a2c3dd0_13 a b =
      (interpret check_278e2a2c3dd0_13.first.mode .yes, interpret check_278e2a2c3dd0_13.second.mode .yes) ↔
      (a.applies check_278e2a2c3dd0_13.first = .yes ∧ a.occurrence check_278e2a2c3dd0_13.first = .yes) ∧
      (b.applies check_278e2a2c3dd0_13.second = .yes ∧ b.occurrence check_278e2a2c3dd0_13.second = .yes) :=
  review_iff check_278e2a2c3dd0_13 a b
example : tests check_278e2a2c3dd0_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
