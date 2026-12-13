import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十条（节选）　热用户应当按照供热用热合同在供热期结束前交清热费，供热企业应当及时催收热费。
同句分段核对义务与义务
-/
def check_787e04958ef7_30 : Rule :=
  ⟨⟨"热用户", .duty, "按照供热用热合同在供热期结束前交清热费"⟩, ⟨"供热企业", .duty, "及时催收热费"⟩⟩
theorem rule_787e04958ef7_30 (a b : Evidence) :
    review check_787e04958ef7_30 a b =
      (interpret check_787e04958ef7_30.first.mode .yes, interpret check_787e04958ef7_30.second.mode .yes) ↔
      (a.applies check_787e04958ef7_30.first = .yes ∧ a.occurrence check_787e04958ef7_30.first = .yes) ∧
      (b.applies check_787e04958ef7_30.second = .yes ∧ b.occurrence check_787e04958ef7_30.second = .yes) :=
  review_iff check_787e04958ef7_30 a b
example : tests check_787e04958ef7_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第二十三条（节选）　任何单位或者个人均有权对矿山企业违法违规行为进行投诉举报，有关部门应当及时调查核实并处理。
同句分段核对权利与义务
-/
def check_fd538ac1607f_23 : Rule :=
  ⟨⟨"任何单位或者个人均", .right, "对矿山企业违法违规行为进行投诉举报"⟩, ⟨"有关部门", .duty, "及时调查核实并处理"⟩⟩
theorem rule_fd538ac1607f_23 (a b : Evidence) :
    review check_fd538ac1607f_23 a b =
      (interpret check_fd538ac1607f_23.first.mode .yes, interpret check_fd538ac1607f_23.second.mode .yes) ↔
      (a.applies check_fd538ac1607f_23.first = .yes ∧ a.occurrence check_fd538ac1607f_23.first = .yes) ∧
      (b.applies check_fd538ac1607f_23.second = .yes ∧ b.occurrence check_fd538ac1607f_23.second = .yes) :=
  review_iff check_fd538ac1607f_23 a b
example : tests check_fd538ac1607f_23 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第六条（节选）　餐饮服务业经营者应当及时清洗、维护油烟净化设施和油水分离设施，并保证油烟净化设施的正常使用，不得闲置或者擅自拆除油烟净化设施和油水分离设施。
同句分段核对义务与禁止
-/
def check_fe5cde4812da_6 : Rule :=
  ⟨⟨"餐饮服务业经营者", .duty, "及时清洗、维护油烟净化设施和油水分离设施，并保证油烟净化设施的正常使用"⟩, ⟨"", .ban, "闲置或者擅自拆除油烟净化设施和油水分离设施"⟩⟩
theorem rule_fe5cde4812da_6 (a b : Evidence) :
    review check_fe5cde4812da_6 a b =
      (interpret check_fe5cde4812da_6.first.mode .yes, interpret check_fe5cde4812da_6.second.mode .yes) ↔
      (a.applies check_fe5cde4812da_6.first = .yes ∧ a.occurrence check_fe5cde4812da_6.first = .yes) ∧
      (b.applies check_fe5cde4812da_6.second = .yes ∧ b.occurrence check_fe5cde4812da_6.second = .yes) :=
  review_iff check_fe5cde4812da_6 a b
example : tests check_fe5cde4812da_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
