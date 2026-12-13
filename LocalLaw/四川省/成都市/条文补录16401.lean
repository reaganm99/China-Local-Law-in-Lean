import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十八条（节选）　市人大常委会会议在审议任免案中，认为情况不清，任免理由不充分，需作进一步了解的，经主任会议提出，征得多数委员的同意，可以暂不提付表决，待了解清楚提出书面报告后再行审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fd803b1c39d5_18 : Rule :=
  ⟨"市人大常委会会议在审议任免案中，认为情况不清，任免理由不充分，需作进一步了解的，经主任会议提出，征得多数委员的同意，", "本分句依上下文确定的适用主体", "", "暂不提付表决，待了解清楚提出书面报告后再行审议", .choice⟩
theorem rule_fd803b1c39d5_18 (e : Evidence) :
    review check_fd803b1c39d5_18 e = outcome check_fd803b1c39d5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd803b1c39d5_18.context = .yes ∧ e.party check_fd803b1c39d5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd803b1c39d5_18.action = .yes ∧ qualification check_fd803b1c39d5_18 e = .yes :=
  review_iff check_fd803b1c39d5_18 e
example : tests check_fd803b1c39d5_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第二十一条（节选）　禁止涂改、污损、遮蔽、覆盖和擅自移动、拆除地名标志等损坏地名标志的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9d4a7a2729ee_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "涂改、污损、遮蔽、覆盖和擅自移动、拆除地名标志等损坏地名标志的行为", .ban⟩
theorem rule_9d4a7a2729ee_21 (e : Evidence) :
    review check_9d4a7a2729ee_21 e = outcome check_9d4a7a2729ee_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d4a7a2729ee_21.context = .yes ∧ e.party check_9d4a7a2729ee_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d4a7a2729ee_21.action = .yes ∧ qualification check_9d4a7a2729ee_21 e = .yes :=
  review_iff check_9d4a7a2729ee_21 e
example : tests check_9d4a7a2729ee_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第三十八条（节选）　确需作业的，应当事先征求管廊管理单位意见，并提供安全评估报告和安全保护方案，在施工中采取相应安全保护措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9d62371b0773_38 : Rule :=
  ⟨"确需作业的，", "本分句依上下文确定的适用主体", "", "事先征求管廊管理单位意见，并提供安全评估报告和安全保护方案，在施工中采取相应安全保护措施", .duty⟩
theorem rule_9d62371b0773_38 (e : Evidence) :
    review check_9d62371b0773_38 e = outcome check_9d62371b0773_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d62371b0773_38.context = .yes ∧ e.party check_9d62371b0773_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d62371b0773_38.action = .yes ∧ qualification check_9d62371b0773_38 e = .yes :=
  review_iff check_9d62371b0773_38 e
example : tests check_9d62371b0773_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第三十一条（节选）　未经许可，任何人或者车辆不得进入校园；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_999769ae7558_31 : Rule :=
  ⟨"未经许可，任何人或者车辆", "本分句依上下文确定的适用主体", "", "进入校园", .ban⟩
theorem rule_999769ae7558_31 (e : Evidence) :
    review check_999769ae7558_31 e = outcome check_999769ae7558_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_31.context = .yes ∧ e.party check_999769ae7558_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_31.action = .yes ∧ qualification check_999769ae7558_31 e = .yes :=
  review_iff check_999769ae7558_31 e
example : tests check_999769ae7558_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第四十七条（节选）　公安交通管理部门在学生上学和放学时应当加强校门口的道路交通安全管理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_999769ae7558_47 : Rule :=
  ⟨"公安交通管理部门在学生上学和放学时", "本分句依上下文确定的适用主体", "", "加强校门口的道路交通安全管理", .duty⟩
theorem rule_999769ae7558_47 (e : Evidence) :
    review check_999769ae7558_47 e = outcome check_999769ae7558_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_999769ae7558_47.context = .yes ∧ e.party check_999769ae7558_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_999769ae7558_47.action = .yes ∧ qualification check_999769ae7558_47 e = .yes :=
  review_iff check_999769ae7558_47 e
example : tests check_999769ae7558_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第十六条（节选）　公安机关、人民检察院、人民法院依法通知法律援助机构为犯罪嫌疑人、被告人提供法律援助的，或者人民法院通知法律援助机构为强制医疗被申请人、被告人指派律师的，法律援助机构应当提供法律援助，无需进行经济状况审查。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_05f22fa19209_16 : Rule :=
  ⟨"公安机关、人民检察院、人民法院依法通知法律援助机构为犯罪嫌疑人、被告人提供法律援助的，或者人民法院通知法律援助机构为强制医疗被申请人、被告人指派律师的", "法律援助机构", "", "提供法律援助，无需进行经济状况审查", .duty⟩
theorem rule_05f22fa19209_16 (e : Evidence) :
    review check_05f22fa19209_16 e = outcome check_05f22fa19209_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_05f22fa19209_16.context = .yes ∧ e.party check_05f22fa19209_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05f22fa19209_16.action = .yes ∧ qualification check_05f22fa19209_16 e = .yes :=
  review_iff check_05f22fa19209_16 e
example : tests check_05f22fa19209_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第三十八条（节选）　在刑事法律援助事项办理过程中，公安机关的起诉意见书，人民检察院的起诉书、不起诉决定书，人民法院的判决书、裁定书等法律文书，应当载明作出指派的法律援助机构名称、法律援助人员姓名以及所属单位等内容。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_05f22fa19209_38 : Rule :=
  ⟨"在刑事法律援助事项办理过程中，公安机关的起诉意见书，人民检察院的起诉书、不起诉决定书，人民法院的判决书、裁定书等法律文书，", "本分句依上下文确定的适用主体", "", "载明作出指派的法律援助机构名称、法律援助人员姓名以及所属单位等内容", .duty⟩
theorem rule_05f22fa19209_38 (e : Evidence) :
    review check_05f22fa19209_38 e = outcome check_05f22fa19209_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_05f22fa19209_38.context = .yes ∧ e.party check_05f22fa19209_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05f22fa19209_38.action = .yes ∧ qualification check_05f22fa19209_38 e = .yes :=
  review_iff check_05f22fa19209_38 e
example : tests check_05f22fa19209_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第四十七条（节选）　禁止畜禽养殖场利用未经无害化处理的厨余垃圾饲喂畜禽。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2a90d6335968_47 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "畜禽养殖场利用未经无害化处理的厨余垃圾饲喂畜禽", .ban⟩
theorem rule_2a90d6335968_47 (e : Evidence) :
    review check_2a90d6335968_47 e = outcome check_2a90d6335968_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a90d6335968_47.context = .yes ∧ e.party check_2a90d6335968_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a90d6335968_47.action = .yes ∧ qualification check_2a90d6335968_47 e = .yes :=
  review_iff check_2a90d6335968_47 e
example : tests check_2a90d6335968_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十七条（节选）　符合设立条件的，可以补办审批手续;
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_76cf1a8fa0d1_47 : Rule :=
  ⟨"符合设立条件的，", "本分句依上下文确定的适用主体", "", "补办审批手续", .choice⟩
theorem rule_76cf1a8fa0d1_47 (e : Evidence) :
    review check_76cf1a8fa0d1_47 e = outcome check_76cf1a8fa0d1_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_76cf1a8fa0d1_47.context = .yes ∧ e.party check_76cf1a8fa0d1_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76cf1a8fa0d1_47.action = .yes ∧ qualification check_76cf1a8fa0d1_47 e = .yes :=
  review_iff check_76cf1a8fa0d1_47 e
example : tests check_76cf1a8fa0d1_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四十一条（节选）　禁止砍伐、擅自移植灌区内的古树名木和天然原生珍贵树木。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_54ccddac04ca_41 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "砍伐、擅自移植灌区内的古树名木和天然原生珍贵树木", .ban⟩
theorem rule_54ccddac04ca_41 (e : Evidence) :
    review check_54ccddac04ca_41 e = outcome check_54ccddac04ca_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_54ccddac04ca_41.context = .yes ∧ e.party check_54ccddac04ca_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54ccddac04ca_41.action = .yes ∧ qualification check_54ccddac04ca_41 e = .yes :=
  review_iff check_54ccddac04ca_41 e
example : tests check_54ccddac04ca_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第二十一条（节选）　禁止擅自在城市森林公园内进行放牧、捕捞、采药、采土、采种、采脂等活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e581c3678186_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "擅自在城市森林公园内进行放牧、捕捞、采药、采土、采种、采脂等活动", .ban⟩
theorem rule_e581c3678186_21 (e : Evidence) :
    review check_e581c3678186_21 e = outcome check_e581c3678186_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e581c3678186_21.context = .yes ∧ e.party check_e581c3678186_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e581c3678186_21.action = .yes ∧ qualification check_e581c3678186_21 e = .yes :=
  review_iff check_e581c3678186_21 e
example : tests check_e581c3678186_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第三十条（节选）　在城市森林公园内举办大型群众性活动，应当征得城市森林公园管理机构的同意，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e581c3678186_30 : Rule :=
  ⟨"在城市森林公园内举办大型群众性活动，", "本分句依上下文确定的适用主体", "", "征得城市森林公园管理机构的同意", .duty⟩
theorem rule_e581c3678186_30 (e : Evidence) :
    review check_e581c3678186_30 e = outcome check_e581c3678186_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e581c3678186_30.context = .yes ∧ e.party check_e581c3678186_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e581c3678186_30.action = .yes ∧ qualification check_e581c3678186_30 e = .yes :=
  review_iff check_e581c3678186_30 e
example : tests check_e581c3678186_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
