import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十二条（节选）　兴建侨捐工程，受赠单位应当成立筹建机构，捐赠人可以参加或者委托他人参加筹建机构。
同句分段核对义务与可选行为
-/
def check_0d49b7259674_22 : Rule :=
  ⟨⟨"兴建侨捐工程，受赠单位", .duty, "成立筹建机构"⟩, ⟨"捐赠人", .option, "参加或者委托他人参加筹建机构"⟩⟩
theorem rule_0d49b7259674_22 (a b : Evidence) :
    review check_0d49b7259674_22 a b =
      (interpret check_0d49b7259674_22.first.mode .yes, interpret check_0d49b7259674_22.second.mode .yes) ↔
      (a.applies check_0d49b7259674_22.first = .yes ∧ a.occurrence check_0d49b7259674_22.first = .yes) ∧
      (b.applies check_0d49b7259674_22.second = .yes ∧ b.occurrence check_0d49b7259674_22.second = .yes) :=
  review_iff check_0d49b7259674_22 a b
example : tests check_0d49b7259674_22 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四条（节选）　经依法批准的城乡规划是城乡建设和规划管理的依据，未经法定程序不得修改，任何单位和个人都应当遵守。
同句分段核对禁止与义务
-/
def check_480b70ef33e5_4 : Rule :=
  ⟨⟨"经依法批准的城乡规划是城乡建设和规划管理的依据，未经法定程序", .ban, "修改"⟩, ⟨"任何单位和个人都", .duty, "遵守"⟩⟩
theorem rule_480b70ef33e5_4 (a b : Evidence) :
    review check_480b70ef33e5_4 a b =
      (interpret check_480b70ef33e5_4.first.mode .yes, interpret check_480b70ef33e5_4.second.mode .yes) ↔
      (a.applies check_480b70ef33e5_4.first = .yes ∧ a.occurrence check_480b70ef33e5_4.first = .yes) ∧
      (b.applies check_480b70ef33e5_4.second = .yes ∧ b.occurrence check_480b70ef33e5_4.second = .yes) :=
  review_iff check_480b70ef33e5_4 a b
example : tests check_480b70ef33e5_4 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第三十五条（节选）　专项维修资金的余额不足首期专项维修资金金额百分之三十的，业主大会应当续筹专项维修资金，续筹后的资金应当不低于首期专项维修资金数额。
同句分段核对义务与义务
-/
def check_19c266686d9d_35 : Rule :=
  ⟨⟨"专项维修资金的余额不足首期专项维修资金金额百分之三十的，业主大会", .duty, "续筹专项维修资金"⟩, ⟨"续筹后的资金", .duty, "不低于首期专项维修资金数额"⟩⟩
theorem rule_19c266686d9d_35 (a b : Evidence) :
    review check_19c266686d9d_35 a b =
      (interpret check_19c266686d9d_35.first.mode .yes, interpret check_19c266686d9d_35.second.mode .yes) ↔
      (a.applies check_19c266686d9d_35.first = .yes ∧ a.occurrence check_19c266686d9d_35.first = .yes) ∧
      (b.applies check_19c266686d9d_35.second = .yes ∧ b.occurrence check_19c266686d9d_35.second = .yes) :=
  review_iff check_19c266686d9d_35 a b
example : tests check_19c266686d9d_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
