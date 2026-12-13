import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六条（节选）　省人民代表大会常务委员会在省人民代表大会闭会期间，可以对省人民代表大会制定的法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_f6f074ff7291_6 : Rule :=
  ⟨⟨"省人民代表大会常务委员会在省人民代表大会闭会期间，", .option, "对省人民代表大会制定的法规进行部分补充和修改"⟩, ⟨"但是", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_f6f074ff7291_6 (a b : Evidence) :
    review check_f6f074ff7291_6 a b =
      (interpret check_f6f074ff7291_6.first.mode .yes, interpret check_f6f074ff7291_6.second.mode .yes) ↔
      (a.applies check_f6f074ff7291_6.first = .yes ∧ a.occurrence check_f6f074ff7291_6.first = .yes) ∧
      (b.applies check_f6f074ff7291_6.second = .yes ∧ b.occurrence check_f6f074ff7291_6.second = .yes) :=
  review_iff check_f6f074ff7291_6 a b
example : tests check_f6f074ff7291_6 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二十四条（节选）　台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，可以凭在台湾地区取得的有效机动车驾驶证，向当地公安交通管理部门申领同类型机动车驾驶证，公安交通管理部门应当提供便利。
相邻行为分别核对可选行为与义务
-/
def check_e4eaec802e44_24 : Rule :=
  ⟨⟨"台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，", .option, "凭在台湾地区取得的有效机动车驾驶证，向当地公安交通管理部门申领同类型机动车驾驶证"⟩, ⟨"公安交通管理部门", .duty, "提供便利"⟩⟩
theorem rule_e4eaec802e44_24 (a b : Evidence) :
    review check_e4eaec802e44_24 a b =
      (interpret check_e4eaec802e44_24.first.mode .yes, interpret check_e4eaec802e44_24.second.mode .yes) ↔
      (a.applies check_e4eaec802e44_24.first = .yes ∧ a.occurrence check_e4eaec802e44_24.first = .yes) ∧
      (b.applies check_e4eaec802e44_24.second = .yes ∧ b.occurrence check_e4eaec802e44_24.second = .yes) :=
  review_iff check_e4eaec802e44_24 a b
example : tests check_e4eaec802e44_24 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十一条（节选）　城镇公共供水应当规划、建设备用水源，不具备备用水源条件的地区，应当采取与相邻地区联网供水等应急供水措施。
相邻行为分别核对义务与义务
-/
def check_d8df6690cc69_11 : Rule :=
  ⟨⟨"城镇公共供水", .duty, "规划、建设备用水源，不具备备用水源条件的地区"⟩, ⟨"", .duty, "采取与相邻地区联网供水等应急供水措施"⟩⟩
theorem rule_d8df6690cc69_11 (a b : Evidence) :
    review check_d8df6690cc69_11 a b =
      (interpret check_d8df6690cc69_11.first.mode .yes, interpret check_d8df6690cc69_11.second.mode .yes) ↔
      (a.applies check_d8df6690cc69_11.first = .yes ∧ a.occurrence check_d8df6690cc69_11.first = .yes) ∧
      (b.applies check_d8df6690cc69_11.second = .yes ∧ b.occurrence check_d8df6690cc69_11.second = .yes) :=
  review_iff check_d8df6690cc69_11 a b
example : tests check_d8df6690cc69_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十一条（节选）　公证机构可以在家事、商事等领域开展调解服务，可以对具有给付内容的和解协议、调解协议办理具有强制执行效力的债权文书公证。
相邻行为分别核对可选行为与可选行为
-/
def check_45e59abc919f_21 : Rule :=
  ⟨⟨"公证机构", .option, "在家事、商事等领域开展调解服务"⟩, ⟨"", .option, "对具有给付内容的和解协议、调解协议办理具有强制执行效力的债权文书公证"⟩⟩
theorem rule_45e59abc919f_21 (a b : Evidence) :
    review check_45e59abc919f_21 a b =
      (interpret check_45e59abc919f_21.first.mode .yes, interpret check_45e59abc919f_21.second.mode .yes) ↔
      (a.applies check_45e59abc919f_21.first = .yes ∧ a.occurrence check_45e59abc919f_21.first = .yes) ∧
      (b.applies check_45e59abc919f_21.second = .yes ∧ b.occurrence check_45e59abc919f_21.second = .yes) :=
  review_iff check_45e59abc919f_21 a b
example : tests check_45e59abc919f_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第二十三条（节选）　矿山企业工会依法维护职工生产安全的合法权益，组织职工对矿山安全工作进行监督，参加企业有关安全生产的会议并有权提出意见和建议，参加矿山事故调查，对危及职工人身安全的事故隐患和矿山企业违反矿山安全法律、法规的行为，有权要求企业行政方面及有关部门认真处理。
相邻行为分别核对权利与权利
-/
def check_f641ea2e23fc_23 : Rule :=
  ⟨⟨"矿山企业工会依法维护职工生产安全的合法权益，组织职工对矿山安全工作进行监督，参加企业有关安全生产的会议并", .right, "提出意见和建议，参加矿山事故调查，对危及职工人身安全的事故隐患和矿山企业违反矿山安全法律、法规的行为"⟩, ⟨"", .right, "要求企业行政方面及有关部门认真处理"⟩⟩
theorem rule_f641ea2e23fc_23 (a b : Evidence) :
    review check_f641ea2e23fc_23 a b =
      (interpret check_f641ea2e23fc_23.first.mode .yes, interpret check_f641ea2e23fc_23.second.mode .yes) ↔
      (a.applies check_f641ea2e23fc_23.first = .yes ∧ a.occurrence check_f641ea2e23fc_23.first = .yes) ∧
      (b.applies check_f641ea2e23fc_23.second = .yes ∧ b.occurrence check_f641ea2e23fc_23.second = .yes) :=
  review_iff check_f641ea2e23fc_23 a b
example : tests check_f641ea2e23fc_23 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二十一条（节选）　建设工程的发包单位可以将建设工程的勘察、设计、施工、设备采购一并发包给一个工程总承包单位，也可以将建设工程勘察、设计、施工、设备采购的一项或者多项发包给一个工程承包单位；
相邻行为分别核对可选行为与可选行为
-/
def check_7e4076edc1b0_21 : Rule :=
  ⟨⟨"建设工程的发包单位", .option, "将建设工程的勘察、设计、施工、设备采购一并发包给一个工程总承包单位"⟩, ⟨"也", .option, "将建设工程勘察、设计、施工、设备采购的一项或者多项发包给一个工程承包单位"⟩⟩
theorem rule_7e4076edc1b0_21 (a b : Evidence) :
    review check_7e4076edc1b0_21 a b =
      (interpret check_7e4076edc1b0_21.first.mode .yes, interpret check_7e4076edc1b0_21.second.mode .yes) ↔
      (a.applies check_7e4076edc1b0_21.first = .yes ∧ a.occurrence check_7e4076edc1b0_21.first = .yes) ∧
      (b.applies check_7e4076edc1b0_21.second = .yes ∧ b.occurrence check_7e4076edc1b0_21.second = .yes) :=
  review_iff check_7e4076edc1b0_21 a b
example : tests check_7e4076edc1b0_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第十三条（节选）　公民、法人或者其他组织对违反预算法律、法规的行为，可以向各级人民代表大会及其常务委员会或者其他有关国家机关进行检举、控告，任何单位和个人不得压制和打击报复。
相邻行为分别核对可选行为与禁止
-/
def check_b59635758246_13 : Rule :=
  ⟨⟨"公民、法人或者其他组织对违反预算法律、法规的行为，", .option, "向各级人民代表大会及其常务委员会或者其他有关国家机关进行检举、控告"⟩, ⟨"任何单位和个人", .ban, "压制和打击报复"⟩⟩
theorem rule_b59635758246_13 (a b : Evidence) :
    review check_b59635758246_13 a b =
      (interpret check_b59635758246_13.first.mode .yes, interpret check_b59635758246_13.second.mode .yes) ↔
      (a.applies check_b59635758246_13.first = .yes ∧ a.occurrence check_b59635758246_13.first = .yes) ∧
      (b.applies check_b59635758246_13.second = .yes ∧ b.occurrence check_b59635758246_13.second = .yes) :=
  review_iff check_b59635758246_13 a b
example : tests check_b59635758246_13 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
