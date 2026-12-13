import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十三条（节选）　市人民代表大会会议审议计划草案和预算草案时，市人民代表大会代表可以就有关问题提出询问，市人民政府及其有关部门的负责人应当到代表中听取意见，回答询问。
并列分句核对可选行为与义务
-/
def check_553514854e2c_13 : Rule :=
  ⟨⟨"市人民代表大会会议审议计划草案和预算草案时，市人民代表大会代表", .option, "就有关问题提出询问"⟩, ⟨"市人民政府及其有关部门的负责人", .duty, "到代表中听取意见，回答询问"⟩⟩
theorem rule_553514854e2c_13 (a b : Evidence) :
    review check_553514854e2c_13 a b =
      (interpret check_553514854e2c_13.first.mode .yes, interpret check_553514854e2c_13.second.mode .yes) ↔
      (a.applies check_553514854e2c_13.first = .yes ∧ a.occurrence check_553514854e2c_13.first = .yes) ∧
      (b.applies check_553514854e2c_13.second = .yes ∧ b.occurrence check_553514854e2c_13.second = .yes) :=
  review_iff check_553514854e2c_13 a b
example : tests check_553514854e2c_13 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第三十五条（节选）　危险房屋治理需要使用住宅专项维修资金的，应当按照住宅专项维修资金管理规定办理，住宅专项维修资金管理部门应当提供便利。
并列分句核对义务与义务
-/
def check_6d2f56e34b06_35 : Rule :=
  ⟨⟨"危险房屋治理需要使用住宅专项维修资金的，", .duty, "按照住宅专项维修资金管理规定办理"⟩, ⟨"住宅专项维修资金管理部门", .duty, "提供便利"⟩⟩
theorem rule_6d2f56e34b06_35 (a b : Evidence) :
    review check_6d2f56e34b06_35 a b =
      (interpret check_6d2f56e34b06_35.first.mode .yes, interpret check_6d2f56e34b06_35.second.mode .yes) ↔
      (a.applies check_6d2f56e34b06_35.first = .yes ∧ a.occurrence check_6d2f56e34b06_35.first = .yes) ∧
      (b.applies check_6d2f56e34b06_35.second = .yes ∧ b.occurrence check_6d2f56e34b06_35.second = .yes) :=
  review_iff check_6d2f56e34b06_35 a b
example : tests check_6d2f56e34b06_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第五十八条（节选）　加油站不得为燃油助力车、未悬挂号牌的车辆等提供加油服务，任何单位和个人可以向公安机关举报。
并列分句核对禁止与可选行为
-/
def check_e3b6f3942ad4_58 : Rule :=
  ⟨⟨"加油站", .ban, "为燃油助力车、未悬挂号牌的车辆等提供加油服务"⟩, ⟨"任何单位和个人", .option, "向公安机关举报"⟩⟩
theorem rule_e3b6f3942ad4_58 (a b : Evidence) :
    review check_e3b6f3942ad4_58 a b =
      (interpret check_e3b6f3942ad4_58.first.mode .yes, interpret check_e3b6f3942ad4_58.second.mode .yes) ↔
      (a.applies check_e3b6f3942ad4_58.first = .yes ∧ a.occurrence check_e3b6f3942ad4_58.first = .yes) ∧
      (b.applies check_e3b6f3942ad4_58.second = .yes ∧ b.occurrence check_e3b6f3942ad4_58.second = .yes) :=
  review_iff check_e3b6f3942ad4_58 a b
example : tests check_e3b6f3942ad4_58 =
    [.breach, .unused, .notSeen, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .breach] := by rfl

end LocalLaw.Supplement
