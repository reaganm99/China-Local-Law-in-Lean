import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第十一条（节选）　承办单位在办理人大代表建议、批评和意见时，应当主动与人大代表联系沟通，充分听取意见,必要时可以邀请相关人大代表参与研究。
同句分段核对义务与可选行为
-/
def check_ae8044a84025_11 : Rule :=
  ⟨⟨"承办单位在办理人大代表建议、批评和意见时，", .duty, "主动与人大代表联系沟通"⟩, ⟨"充分听取意见,必要时", .option, "邀请相关人大代表参与研究"⟩⟩
theorem rule_ae8044a84025_11 (a b : Evidence) :
    review check_ae8044a84025_11 a b =
      (interpret check_ae8044a84025_11.first.mode .yes, interpret check_ae8044a84025_11.second.mode .yes) ↔
      (a.applies check_ae8044a84025_11.first = .yes ∧ a.occurrence check_ae8044a84025_11.first = .yes) ∧
      (b.applies check_ae8044a84025_11.second = .yes ∧ b.occurrence check_ae8044a84025_11.second = .yes) :=
  review_iff check_ae8044a84025_11 a b
example : tests check_ae8044a84025_11 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十三条（节选）　城市人民政府市容环境卫生行政主管部门应当确定专人或者委托有关单位和个人负责公共厕所的保洁和管理，有关单位和个人也可以承包公共厕所的保洁和管理。
同句分段核对义务与可选行为
-/
def check_1c86b9f9bc44_23 : Rule :=
  ⟨⟨"城市人民政府市容环境卫生行政主管部门", .duty, "确定专人或者委托有关单位和个人负责公共厕所的保洁和管理"⟩, ⟨"有关单位和个人也", .option, "承包公共厕所的保洁和管理"⟩⟩
theorem rule_1c86b9f9bc44_23 (a b : Evidence) :
    review check_1c86b9f9bc44_23 a b =
      (interpret check_1c86b9f9bc44_23.first.mode .yes, interpret check_1c86b9f9bc44_23.second.mode .yes) ↔
      (a.applies check_1c86b9f9bc44_23.first = .yes ∧ a.occurrence check_1c86b9f9bc44_23.first = .yes) ∧
      (b.applies check_1c86b9f9bc44_23.second = .yes ∧ b.occurrence check_1c86b9f9bc44_23.second = .yes) :=
  review_iff check_1c86b9f9bc44_23 a b
example : tests check_1c86b9f9bc44_23 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十一条（节选）　货运车辆驾驶人在运输中，应当随车携带装载证明，实际装载情况应当与装载证明载明的内容相符。
同句分段核对义务与义务
-/
def check_63873c4e4175_11 : Rule :=
  ⟨⟨"货运车辆驾驶人在运输中，", .duty, "随车携带装载证明"⟩, ⟨"实际装载情况", .duty, "与装载证明载明的内容相符"⟩⟩
theorem rule_63873c4e4175_11 (a b : Evidence) :
    review check_63873c4e4175_11 a b =
      (interpret check_63873c4e4175_11.first.mode .yes, interpret check_63873c4e4175_11.second.mode .yes) ↔
      (a.applies check_63873c4e4175_11.first = .yes ∧ a.occurrence check_63873c4e4175_11.first = .yes) ∧
      (b.applies check_63873c4e4175_11.second = .yes ∧ b.occurrence check_63873c4e4175_11.second = .yes) :=
  review_iff check_63873c4e4175_11 a b
example : tests check_63873c4e4175_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第九条（节选）　消费者在购买商品或者接受服务时，有权通过平等协商确定交易价格以及其他交易条件，有权拒绝强制交易。
同句分段核对权利与权利
-/
def check_eb3019d1c5c5_9 : Rule :=
  ⟨⟨"消费者在购买商品或者接受服务时，", .right, "通过平等协商确定交易价格以及其他交易条件"⟩, ⟨"", .right, "拒绝强制交易"⟩⟩
theorem rule_eb3019d1c5c5_9 (a b : Evidence) :
    review check_eb3019d1c5c5_9 a b =
      (interpret check_eb3019d1c5c5_9.first.mode .yes, interpret check_eb3019d1c5c5_9.second.mode .yes) ↔
      (a.applies check_eb3019d1c5c5_9.first = .yes ∧ a.occurrence check_eb3019d1c5c5_9.first = .yes) ∧
      (b.applies check_eb3019d1c5c5_9.second = .yes ∧ b.occurrence check_eb3019d1c5c5_9.second = .yes) :=
  review_iff check_eb3019d1c5c5_9 a b
example : tests check_eb3019d1c5c5_9 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
