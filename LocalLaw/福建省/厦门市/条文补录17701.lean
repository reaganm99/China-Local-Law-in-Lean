import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第二十一条（节选）　劳动者因病或者非因工负伤停止工作进行医疗，在规定的医疗期内，用人单位应当根据劳动者医疗期和工龄长短，按照国家有关规定支付劳动者病假期间的工资，但不得低于本市当年度最低工资标准的百分之八十。
相邻行为分别核对义务与禁止
-/
def check_6a04c9e59538_21 : Rule :=
  ⟨⟨"劳动者因病或者非因工负伤停止工作进行医疗，在规定的医疗期内，用人单位", .duty, "根据劳动者医疗期和工龄长短，按照国家有关规定支付劳动者病假期间的工资"⟩, ⟨"但", .ban, "低于本市当年度最低工资标准的百分之八十"⟩⟩
theorem rule_6a04c9e59538_21 (a b : Evidence) :
    review check_6a04c9e59538_21 a b =
      (interpret check_6a04c9e59538_21.first.mode .yes, interpret check_6a04c9e59538_21.second.mode .yes) ↔
      (a.applies check_6a04c9e59538_21.first = .yes ∧ a.occurrence check_6a04c9e59538_21.first = .yes) ∧
      (b.applies check_6a04c9e59538_21.second = .yes ∧ b.occurrence check_6a04c9e59538_21.second = .yes) :=
  review_iff check_6a04c9e59538_21 a b
example : tests check_6a04c9e59538_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第四十九条（节选）　任何单位和个人有权对违反本条例规定的行为进行举报，接受举报的单位应当依法进行调查、核实和处理，并及时将处理结果反馈举报人。
相邻行为分别核对权利与义务
-/
def check_8714938a5e45_49 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对违反本条例规定的行为进行举报"⟩, ⟨"接受举报的单位", .duty, "依法进行调查、核实和处理，并及时将处理结果反馈举报人"⟩⟩
theorem rule_8714938a5e45_49 (a b : Evidence) :
    review check_8714938a5e45_49 a b =
      (interpret check_8714938a5e45_49.first.mode .yes, interpret check_8714938a5e45_49.second.mode .yes) ↔
      (a.applies check_8714938a5e45_49.first = .yes ∧ a.occurrence check_8714938a5e45_49.first = .yes) ∧
      (b.applies check_8714938a5e45_49.second = .yes ∧ b.occurrence check_8714938a5e45_49.second = .yes) :=
  review_iff check_8714938a5e45_49 a b
example : tests check_8714938a5e45_49 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
