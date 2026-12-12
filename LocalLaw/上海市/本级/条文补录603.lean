import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第四十二条（节选）　医疗机构委托有关单位提供代煎服务的，应当与受托单位签订代煎质量协议，并加强对代煎中药饮片的审方、配方、煎煮以及发药等关键环节的全过程管理和质量控制。
条件下的两项义务
-/
def check_0b9a2e7e1cb4_42 : Branch := ⟨.dd, "医疗机构委托有关单位提供代煎服务的", "", "与受托单位签订代煎质量协议", "加强对代煎中药饮片的审方、配方、煎煮以及发药等关键环节的全过程管理和质量控制"⟩
theorem rule_0b9a2e7e1cb4_42 (e) :
    evaluate check_0b9a2e7e1cb4_42 e = .opposed ↔ Violated check_0b9a2e7e1cb4_42 e :=
  conflict_iff _ _
example : tests check_0b9a2e7e1cb4_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第四十三条（节选）　平台经营者发现存在违法行为的，应当依法采取必要的处置措施，并向药品监管部门报告。
条件下的两项义务
-/
def check_0b9a2e7e1cb4_43 : Branch := ⟨.dd, "平台经营者发现存在违法行为的", "", "依法采取必要的处置措施", "向药品监管部门报告"⟩
theorem rule_0b9a2e7e1cb4_43 (e) :
    evaluate check_0b9a2e7e1cb4_43 e = .opposed ↔ Violated check_0b9a2e7e1cb4_43 e :=
  conflict_iff _ _
example : tests check_0b9a2e7e1cb4_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十四条（节选）　市、区人民政府及其职能部门在制定与街道有关的社区建设规划和公共服务设施建设规划、研究事关街道辖区内群众利益的重大决策和重大事项时，应当征求街道办事处的意见，并将处理情况及时向街道办事处反馈。
条件下的两项义务
-/
def check_bc3d8a37042e_14 : Branch := ⟨.dd, "市、区人民政府及其职能部门在制定与街道有关的社区建设规划和公共服务设施建设规划、研究事关街道辖区内群众利益的重大决策和重大事项时", "", "征求街道办事处的意见", "将处理情况及时向街道办事处反馈"⟩
theorem rule_bc3d8a37042e_14 (e) :
    evaluate check_bc3d8a37042e_14 e = .opposed ↔ Violated check_bc3d8a37042e_14 e :=
  conflict_iff _ _
example : tests check_bc3d8a37042e_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第十五条（节选）　轨道交通工程完工后，轨道交通企业应当按照规定，进行不载客试运行。
分句条件义务
-/
def check_a0188ff8101d_15 : Branch := ⟨.d, "轨道交通工程完工后", "轨道交通企业", "按照规定，进行不载客试运行", ""⟩
theorem rule_a0188ff8101d_15 (e) :
    evaluate check_a0188ff8101d_15 e = .opposed ↔ Violated check_a0188ff8101d_15 e :=
  conflict_iff _ _
example : tests check_a0188ff8101d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第二十八条（节选）　一时无法恢复运行的，轨道交通企业应当组织乘客疏散和换乘，并及时向市交通行政管理部门报告。
条件下的两项义务
-/
def check_a0188ff8101d_28 : Branch := ⟨.dd, "一时无法恢复运行的", "轨道交通企业", "组织乘客疏散和换乘", "及时向市交通行政管理部门报告"⟩
theorem rule_a0188ff8101d_28 (e) :
    evaluate check_a0188ff8101d_28 e = .opposed ↔ Violated check_a0188ff8101d_28 e :=
  conflict_iff _ _
example : tests check_a0188ff8101d_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第四十四条（节选）　当发生轨道交通客流量激增而可能危及运营安全等紧急情况时，轨道交通企业应当按照有关规定采取限制客流量的措施，确保运营安全。
分句条件义务
-/
def check_a0188ff8101d_44 : Branch := ⟨.d, "当发生轨道交通客流量激增而可能危及运营安全等紧急情况时", "轨道交通企业", "按照有关规定采取限制客流量的措施，确保运营安全", ""⟩
theorem rule_a0188ff8101d_44 (e) :
    evaluate check_a0188ff8101d_44 e = .opposed ↔ Violated check_a0188ff8101d_44 e :=
  conflict_iff _ _
example : tests check_a0188ff8101d_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第四十五条（节选）　发生轨道交通运营安全事故时，轨道交通企业应当立即排查事故原因；
分句条件义务
-/
def check_a0188ff8101d_45 : Branch := ⟨.d, "发生轨道交通运营安全事故时", "轨道交通企业", "立即排查事故原因", ""⟩
theorem rule_a0188ff8101d_45 (e) :
    evaluate check_a0188ff8101d_45 e = .opposed ↔ Violated check_a0188ff8101d_45 e :=
  conflict_iff _ _
example : tests check_a0188ff8101d_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十一条（节选）　对反映集中的意见不予采纳的，应当予以回应。
分句条件义务
-/
def check_6554fedcb342_61 : Branch := ⟨.d, "对反映集中的意见不予采纳的", "", "予以回应", ""⟩
theorem rule_6554fedcb342_61 (e) :
    evaluate check_6554fedcb342_61 e = .opposed ↔ Violated check_6554fedcb342_61 e :=
  conflict_iff _ _
example : tests check_6554fedcb342_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第七条（节选）　客运经营者、客运站经营者需要终止经营的，应当在终止经营三十日前告知原审批机关，并同时向社会公告。
条件下的两项义务
-/
def check_2306ce51d710_7 : Branch := ⟨.dd, "客运经营者、客运站经营者需要终止经营的", "", "在终止经营三十日前告知原审批机关", "同时向社会公告"⟩
theorem rule_2306ce51d710_7 (e) :
    evaluate check_2306ce51d710_7 e = .opposed ↔ Violated check_2306ce51d710_7 e :=
  conflict_iff _ _
example : tests check_2306ce51d710_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第二十七条（节选）　机动车制造企业未提供机动车维修工时定额的，应当执行市交通行政管理部门制定的机动车维修工时定额。
分句条件义务
-/
def check_2306ce51d710_27 : Branch := ⟨.d, "机动车制造企业未提供机动车维修工时定额的", "", "执行市交通行政管理部门制定的机动车维修工时定额", ""⟩
theorem rule_2306ce51d710_27 (e) :
    evaluate check_2306ce51d710_27 e = .opposed ↔ Violated check_2306ce51d710_27 e :=
  conflict_iff _ _
example : tests check_2306ce51d710_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第三十六条（节选）　市交通执法总队、区道路运输管理机构在暂扣物品时，应当向当事人出具暂扣物品文书和清单，告知执法依据、理由和接受处理的地点、时限；
分句条件义务
-/
def check_2306ce51d710_36 : Branch := ⟨.d, "市交通执法总队、区道路运输管理机构在暂扣物品时", "", "向当事人出具暂扣物品文书和清单，告知执法依据、理由和接受处理的地点、时限", ""⟩
theorem rule_2306ce51d710_36 (e) :
    evaluate check_2306ce51d710_36 e = .opposed ↔ Violated check_2306ce51d710_36 e :=
  conflict_iff _ _
example : tests check_2306ce51d710_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十条（节选）　收容救护工作涉及跨区或者需要其他区予以协助的，相关区野生动物保护主管部门应当充分协商、积极配合；
分句条件义务
-/
def check_60f84f94d5f0_20 : Branch := ⟨.d, "收容救护工作涉及跨区或者需要其他区予以协助的", "相关区野生动物保护主管部门", "充分协商、积极配合", ""⟩
theorem rule_60f84f94d5f0_20 (e) :
    evaluate check_60f84f94d5f0_20 e = .opposed ↔ Violated check_60f84f94d5f0_20 e :=
  conflict_iff _ _
example : tests check_60f84f94d5f0_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十八条（节选）　发现相关违法行为的，应当予以劝阻、制止，并向野生动物保护主管部门报告。
条件下的两项义务
-/
def check_60f84f94d5f0_28 : Branch := ⟨.dd, "发现相关违法行为的", "", "予以劝阻、制止", "向野生动物保护主管部门报告"⟩
theorem rule_60f84f94d5f0_28 (e) :
    evaluate check_60f84f94d5f0_28 e = .opposed ↔ Violated check_60f84f94d5f0_28 e :=
  conflict_iff _ _
example : tests check_60f84f94d5f0_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第三十三条（节选）　有关部门接到投诉举报后，应当及时核实、处理，并对投诉举报人的相关信息予以保密；
条件下的两项义务
-/
def check_60f84f94d5f0_33 : Branch := ⟨.dd, "有关部门接到投诉举报后", "", "及时核实、处理", "对投诉举报人的相关信息予以保密"⟩
theorem rule_60f84f94d5f0_33 (e) :
    evaluate check_60f84f94d5f0_33 e = .opposed ↔ Violated check_60f84f94d5f0_33 e :=
  conflict_iff _ _
example : tests check_60f84f94d5f0_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第十九条（节选）　未采取安全防护措施或者采取的安全防护措施无法保障铁路运营安全的，施工单位应当立即停止施工，并采取相应的安全处置措施。
条件下的两项义务
-/
def check_3e5067337c17_19 : Branch := ⟨.dd, "未采取安全防护措施或者采取的安全防护措施无法保障铁路运营安全的", "施工单位", "立即停止施工", "采取相应的安全处置措施"⟩
theorem rule_3e5067337c17_19 (e) :
    evaluate check_3e5067337c17_19 e = .opposed ↔ Violated check_3e5067337c17_19 e :=
  conflict_iff _ _
example : tests check_3e5067337c17_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第三十条（节选）　铁路运营指挥调度无线电频率受到干扰的，铁路运输企业应当立即采取排查措施并报告市无线电管理机构、铁路安全监管部门；
分句条件义务
-/
def check_3e5067337c17_30 : Branch := ⟨.d, "铁路运营指挥调度无线电频率受到干扰的", "铁路运输企业", "立即采取排查措施并报告市无线电管理机构、铁路安全监管部门", ""⟩
theorem rule_3e5067337c17_30 (e) :
    evaluate check_3e5067337c17_30 e = .opposed ↔ Violated check_3e5067337c17_30 e :=
  conflict_iff _ _
example : tests check_3e5067337c17_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第十七条（节选）　防汛工程设施建设立项审批时，应当按照分级负责原则，明确市管、区管或者乡镇管防汛工程设施和维修养护管理职责。
分句条件义务
-/
def check_80cb2a349fed_17 : Branch := ⟨.d, "防汛工程设施建设立项审批时", "", "按照分级负责原则，明确市管、区管或者乡镇管防汛工程设施和维修养护管理职责", ""⟩
theorem rule_80cb2a349fed_17 (e) :
    evaluate check_80cb2a349fed_17 e = .opposed ↔ Violated check_80cb2a349fed_17 e :=
  conflict_iff _ _
example : tests check_80cb2a349fed_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第十九条（节选）　防汛工程设施运行中出现可能影响防汛安全要求状况的，应当及时进行安全鉴定。
分句条件义务
-/
def check_80cb2a349fed_19 : Branch := ⟨.d, "防汛工程设施运行中出现可能影响防汛安全要求状况的", "", "及时进行安全鉴定", ""⟩
theorem rule_80cb2a349fed_19 (e) :
    evaluate check_80cb2a349fed_19 e = .opposed ↔ Violated check_80cb2a349fed_19 e :=
  conflict_iff _ _
example : tests check_80cb2a349fed_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十九条（节选）　发现危害或者影响防汛安全的工程设施或者行为的，应当责令有关单位限期整改或者采取其他防汛安全措施。
分句条件义务
-/
def check_80cb2a349fed_29 : Branch := ⟨.d, "发现危害或者影响防汛安全的工程设施或者行为的", "", "责令有关单位限期整改或者采取其他防汛安全措施", ""⟩
theorem rule_80cb2a349fed_29 (e) :
    evaluate check_80cb2a349fed_29 e = .opposed ↔ Violated check_80cb2a349fed_29 e :=
  conflict_iff _ _
example : tests check_80cb2a349fed_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第十六条（节选）　企业一方建议开展集体协商的，应当向本企业工会提出。
分句条件义务
-/
def check_1a6e6038a7bd_16 : Branch := ⟨.d, "企业一方建议开展集体协商的", "", "向本企业工会提出", ""⟩
theorem rule_1a6e6038a7bd_16 (e) :
    evaluate check_1a6e6038a7bd_16 e = .opposed ↔ Violated check_1a6e6038a7bd_16 e :=
  conflict_iff _ _
example : tests check_1a6e6038a7bd_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十一条（节选）　在进行集体协商期间，企业及其职工应当维护本企业正常的生产、工作秩序，不得采取任何影响生产、工作秩序或者社会稳定的行为。
条件下的义务与禁止
-/
def check_1a6e6038a7bd_21 : Branch := ⟨.db, "在进行集体协商期间", "企业及其职工", "维护本企业正常的生产、工作秩序", "采取任何影响生产、工作秩序或者社会稳定的行为"⟩
theorem rule_1a6e6038a7bd_21 (e) :
    evaluate check_1a6e6038a7bd_21 e = .opposed ↔ Violated check_1a6e6038a7bd_21 e :=
  conflict_iff _ _
example : tests check_1a6e6038a7bd_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第二十九条（节选）　对不听劝阻、制止的，应当向城管执法部门或者负有消防监督管理职责的部门报告。
分句条件义务
-/
def check_6ce655c35f24_29 : Branch := ⟨.d, "对不听劝阻、制止的", "", "向城管执法部门或者负有消防监督管理职责的部门报告", ""⟩
theorem rule_6ce655c35f24_29 (e) :
    evaluate check_6ce655c35f24_29 e = .opposed ↔ Violated check_6ce655c35f24_29 e :=
  conflict_iff _ _
example : tests check_6ce655c35f24_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第四十七条（节选）　非机动车所有人、管理人将非机动车交由他人驾驶的，应当通知驾驶人按照规定期限接受处理。
分句条件义务
-/
def check_6ce655c35f24_47 : Branch := ⟨.d, "非机动车所有人、管理人将非机动车交由他人驾驶的", "", "通知驾驶人按照规定期限接受处理", ""⟩
theorem rule_6ce655c35f24_47 (e) :
    evaluate check_6ce655c35f24_47 e = .opposed ↔ Violated check_6ce655c35f24_47 e :=
  conflict_iff _ _
example : tests check_6ce655c35f24_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第二十三条（节选）　音像复制单位接受委托复制境外音像制品的，应当经市出版主管部门批准，并持著作权人的授权书向著作权主管部门登记。
条件下的两项义务
-/
def check_1b77d9107148_23 : Branch := ⟨.dd, "音像复制单位接受委托复制境外音像制品的", "", "经市出版主管部门批准", "持著作权人的授权书向著作权主管部门登记"⟩
theorem rule_1b77d9107148_23 (e) :
    evaluate check_1b77d9107148_23 e = .opposed ↔ Violated check_1b77d9107148_23 e :=
  conflict_iff _ _
example : tests check_1b77d9107148_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十九条（节选）　市和区人大财经委、人大常委会预算工委在开展初步审查监督工作时，应当广泛听取本级人大代表与有关方面的意见和建议，应当组织本级人大代表参加相关座谈会、通报会和预算初步审查会议等。
条件下的两项义务
-/
def check_9b22b1f1488f_19 : Branch := ⟨.dd, "市和区人大财经委、人大常委会预算工委在开展初步审查监督工作时", "", "广泛听取本级人大代表与有关方面的意见和建议", "组织本级人大代表参加相关座谈会、通报会和预算初步审查会议等"⟩
theorem rule_9b22b1f1488f_19 (e) :
    evaluate check_9b22b1f1488f_19 e = .opposed ↔ Violated check_9b22b1f1488f_19 e :=
  conflict_iff _ _
example : tests check_9b22b1f1488f_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十二条（节选）　各级政府、各部门、各单位应当依法将所有政府收入、支出全部列入预算，不得隐瞒、少列。
义务与禁止
-/
def check_9b22b1f1488f_22 : Branch := ⟨.db, "", "各级政府、各部门、各单位", "依法将所有政府收入、支出全部列入预算", "隐瞒、少列"⟩
theorem rule_9b22b1f1488f_22 (e) :
    evaluate check_9b22b1f1488f_22 e = .opposed ↔ Violated check_9b22b1f1488f_22 e :=
  conflict_iff _ _
example : tests check_9b22b1f1488f_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三十二条（节选）　市、区人民代表大会批准本级预算后，本级政府财政部门应当将批复本级各部门预算和下达下级政府的转移支付预算的情况，抄送本级人大财经委、人大常委会预算工委。
分句条件义务
-/
def check_9b22b1f1488f_32 : Branch := ⟨.d, "市、区人民代表大会批准本级预算后", "本级政府财政部门", "将批复本级各部门预算和下达下级政府的转移支付预算的情况，抄送本级人大财经委、人大常委会预算工委", ""⟩
theorem rule_9b22b1f1488f_32 (e) :
    evaluate check_9b22b1f1488f_32 e = .opposed ↔ Violated check_9b22b1f1488f_32 e :=
  conflict_iff _ _
example : tests check_9b22b1f1488f_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十九条（节选）　可能存在犯罪行为或者未成年人遭受不法侵害的，应当立即向公安机关报告。
分句条件义务
-/
def check_861079669184_19 : Branch := ⟨.d, "可能存在犯罪行为或者未成年人遭受不法侵害的", "", "立即向公安机关报告", ""⟩
theorem rule_861079669184_19 (e) :
    evaluate check_861079669184_19 e = .opposed ↔ Violated check_861079669184_19 e :=
  conflict_iff _ _
example : tests check_861079669184_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十三条（节选）　学校决定对未成年学生采取管理教育措施的，应当及时告知其父母或者其他监护人；
分句条件义务
-/
def check_861079669184_33 : Branch := ⟨.d, "学校决定对未成年学生采取管理教育措施的", "", "及时告知其父母或者其他监护人", ""⟩
theorem rule_861079669184_33 (e) :
    evaluate check_861079669184_33 e = .opposed ↔ Violated check_861079669184_33 e :=
  conflict_iff _ _
example : tests check_861079669184_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十六条（节选）　无法与其父母或者其他监护人、学校取得联系的，应当护送未成年人到救助保护机构接受救助。
分句条件义务
-/
def check_861079669184_36 : Branch := ⟨.d, "无法与其父母或者其他监护人、学校取得联系的", "", "护送未成年人到救助保护机构接受救助", ""⟩
theorem rule_861079669184_36 (e) :
    evaluate check_861079669184_36 e = .opposed ↔ Violated check_861079669184_36 e :=
  conflict_iff _ _
example : tests check_861079669184_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第十五条（节选）　市市场监督管理、农业农村等部门在监督管理工作中发现需要进行食品安全风险评估的，应当向市卫生健康部门提出食品安全风险评估的建议，并提供风险来源、相关检验数据和结论等信息、资料。
条件下的两项义务
-/
def check_aabc3adf7d85_15 : Branch := ⟨.dd, "市市场监督管理、农业农村等部门在监督管理工作中发现需要进行食品安全风险评估的", "", "向市卫生健康部门提出食品安全风险评估的建议", "提供风险来源、相关检验数据和结论等信息、资料"⟩
theorem rule_aabc3adf7d85_15 (e) :
    evaluate check_aabc3adf7d85_15 e = .opposed ↔ Violated check_aabc3adf7d85_15 e :=
  conflict_iff _ _
example : tests check_aabc3adf7d85_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第十六条（节选）　需要制定、修订相关食品安全地方标准的，市卫生健康部门应当会同市市场监督管理等部门立即制定、修订。
分句条件义务
-/
def check_aabc3adf7d85_16 : Branch := ⟨.d, "需要制定、修订相关食品安全地方标准的", "市卫生健康部门", "会同市市场监督管理等部门立即制定、修订", ""⟩
theorem rule_aabc3adf7d85_16 (e) :
    evaluate check_aabc3adf7d85_16 e = .opposed ↔ Violated check_aabc3adf7d85_16 e :=
  conflict_iff _ _
example : tests check_aabc3adf7d85_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十条（节选）　采取承包、委托等方式经营食堂的，应当依法通过招投标等方式公开选择取得相应食品经营许可的餐饮服务提供者，并加强对食堂承包方、受委托经营方的监督。
条件下的两项义务
-/
def check_aabc3adf7d85_40 : Branch := ⟨.dd, "采取承包、委托等方式经营食堂的", "", "依法通过招投标等方式公开选择取得相应食品经营许可的餐饮服务提供者", "加强对食堂承包方、受委托经营方的监督"⟩
theorem rule_aabc3adf7d85_40 (e) :
    evaluate check_aabc3adf7d85_40 e = .opposed ↔ Violated check_aabc3adf7d85_40 e :=
  conflict_iff _ _
example : tests check_aabc3adf7d85_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第五十条（节选）　农业投入品经营者销售农业投入品时，应当向购货者提供说明书，告知其农业投入品的用法、用量、使用范围等信息。
分句条件义务
-/
def check_aabc3adf7d85_50 : Branch := ⟨.d, "农业投入品经营者销售农业投入品时", "", "向购货者提供说明书，告知其农业投入品的用法、用量、使用范围等信息", ""⟩
theorem rule_aabc3adf7d85_50 (e) :
    evaluate check_aabc3adf7d85_50 e = .opposed ↔ Violated check_aabc3adf7d85_50 e :=
  conflict_iff _ _
example : tests check_aabc3adf7d85_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第六十条（节选）　有效期满需要延续的，应当在届满三十日前，向原发证部门提出申请。
分句条件义务
-/
def check_aabc3adf7d85_60 : Branch := ⟨.d, "有效期满需要延续的", "", "在届满三十日前，向原发证部门提出申请", ""⟩
theorem rule_aabc3adf7d85_60 (e) :
    evaluate check_aabc3adf7d85_60 e = .opposed ↔ Violated check_aabc3adf7d85_60 e :=
  conflict_iff _ _
example : tests check_aabc3adf7d85_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第二十条（节选）　发现异常情况的，应当及时向同级人民政府报告，并采取有效措施防止污染饮用水水源。
条件下的两项义务
-/
def check_7cffcf441d6c_20 : Branch := ⟨.dd, "发现异常情况的", "", "及时向同级人民政府报告", "采取有效措施防止污染饮用水水源"⟩
theorem rule_7cffcf441d6c_20 (e) :
    evaluate check_7cffcf441d6c_20 e = .opposed ↔ Violated check_7cffcf441d6c_20 e :=
  conflict_iff _ _
example : tests check_7cffcf441d6c_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第三十八条（节选）　发现存在污损、毁坏、安全隐患以及无法正常使用等情形的，应当及时修复或者更换。
分句条件义务
-/
def check_4eb9d9312d05_38 : Branch := ⟨.d, "发现存在污损、毁坏、安全隐患以及无法正常使用等情形的", "", "及时修复或者更换", ""⟩
theorem rule_4eb9d9312d05_38 (e) :
    evaluate check_4eb9d9312d05_38 e = .opposed ↔ Violated check_4eb9d9312d05_38 e :=
  conflict_iff _ _
example : tests check_4eb9d9312d05_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十五条（节选）　临时封闭或者特定时间段封闭相应区段的，应当经沿岸区工作机构同意，并报市住房城乡建设管理部门备案后向社会公布。
条件下的两项义务
-/
def check_4eb9d9312d05_45 : Branch := ⟨.dd, "临时封闭或者特定时间段封闭相应区段的", "", "经沿岸区工作机构同意", "报市住房城乡建设管理部门备案后向社会公布"⟩
theorem rule_4eb9d9312d05_45 (e) :
    evaluate check_4eb9d9312d05_45 e = .opposed ↔ Violated check_4eb9d9312d05_45 e :=
  conflict_iff _ _
example : tests check_4eb9d9312d05_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十六条（节选）　船舶在黄浦江、苏州河水域进行航行、停泊、作业的，应当保持船容船貌规范、整洁，并按照规定采取相应的污染防治措施。
条件下的两项义务
-/
def check_4eb9d9312d05_46 : Branch := ⟨.dd, "船舶在黄浦江、苏州河水域进行航行、停泊、作业的", "", "保持船容船貌规范、整洁", "按照规定采取相应的污染防治措施"⟩
theorem rule_4eb9d9312d05_46 (e) :
    evaluate check_4eb9d9312d05_46 e = .opposed ↔ Violated check_4eb9d9312d05_46 e :=
  conflict_iff _ _
example : tests check_4eb9d9312d05_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第七条（节选）　港口岸线使用人应当按照经批准的范围和用途使用港口岸线，不得擅自改变港口岸线的使用范围和使用功能。
义务与禁止
-/
def check_f3a39d0f87f2_7 : Branch := ⟨.db, "", "港口岸线使用人", "按照经批准的范围和用途使用港口岸线", "擅自改变港口岸线的使用范围和使用功能"⟩
theorem rule_f3a39d0f87f2_7 (e) :
    evaluate check_f3a39d0f87f2_7 e = .opposed ↔ Violated check_f3a39d0f87f2_7 e :=
  conflict_iff _ _
example : tests check_f3a39d0f87f2_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十条（节选）　规划行政管理部门审批有关建设项目时，应当听取港口行政管理部门的意见。
分句条件义务
-/
def check_f3a39d0f87f2_10 : Branch := ⟨.d, "规划行政管理部门审批有关建设项目时", "", "听取港口行政管理部门的意见", ""⟩
theorem rule_f3a39d0f87f2_10 (e) :
    evaluate check_f3a39d0f87f2_10 e = .opposed ↔ Violated check_f3a39d0f87f2_10 e :=
  conflict_iff _ _
example : tests check_f3a39d0f87f2_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十三条（节选）　港口设施建设项目具备国务院交通主管部门规定的施工条件的，建设单位应当在开工前依法向港口行政管理部门申请施工许可；
分句条件义务
-/
def check_f3a39d0f87f2_13 : Branch := ⟨.d, "港口设施建设项目具备国务院交通主管部门规定的施工条件的", "建设单位", "在开工前依法向港口行政管理部门申请施工许可", ""⟩
theorem rule_f3a39d0f87f2_13 (e) :
    evaluate check_f3a39d0f87f2_13 e = .opposed ↔ Violated check_f3a39d0f87f2_13 e :=
  conflict_iff _ _
example : tests check_f3a39d0f87f2_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二十条（节选）　港口经营人在港区内对堆存的货物实施卫生除害处理的，应当在港口行政管理部门批准的专用场所实施，并在处理的二十四小时前向港口行政管理部门报告被处理货物名称、数量和处理原因、时间、地点、措施以及应急预案等事项。
条件下的两项义务
-/
def check_f3a39d0f87f2_20 : Branch := ⟨.dd, "港口经营人在港区内对堆存的货物实施卫生除害处理的", "", "在港口行政管理部门批准的专用场所实施", "在处理的二十四小时前向港口行政管理部门报告被处理货物名称、数量和处理原因、时间、地点、措施以及应急预案等事项"⟩
theorem rule_f3a39d0f87f2_20 (e) :
    evaluate check_f3a39d0f87f2_20 e = .opposed ↔ Violated check_f3a39d0f87f2_20 e :=
  conflict_iff _ _
example : tests check_f3a39d0f87f2_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二十六条（节选）　港口引航机构在接到船舶引航申请后，应当及时安排持有有效证书的引航员，并将引航方案通知申请人。
条件下的两项义务
-/
def check_f3a39d0f87f2_26 : Branch := ⟨.dd, "港口引航机构在接到船舶引航申请后", "", "及时安排持有有效证书的引航员", "将引航方案通知申请人"⟩
theorem rule_f3a39d0f87f2_26 (e) :
    evaluate check_f3a39d0f87f2_26 e = .opposed ↔ Violated check_f3a39d0f87f2_26 e :=
  conflict_iff _ _
example : tests check_f3a39d0f87f2_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三十七条（节选）　为船舶提供港口设施服务的港口经营人发现前两款所列违法行为的，应当及时制止，并报告港口行政管理部门。
条件下的两项义务
-/
def check_f3a39d0f87f2_37 : Branch := ⟨.dd, "为船舶提供港口设施服务的港口经营人发现前两款所列违法行为的", "", "及时制止", "报告港口行政管理部门"⟩
theorem rule_f3a39d0f87f2_37 (e) :
    evaluate check_f3a39d0f87f2_37 e = .opposed ↔ Violated check_f3a39d0f87f2_37 e :=
  conflict_iff _ _
example : tests check_f3a39d0f87f2_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三十八条（节选）　情况紧急的，应当直接予以清除。
分句条件义务
-/
def check_f3a39d0f87f2_38 : Branch := ⟨.d, "情况紧急的", "", "直接予以清除", ""⟩
theorem rule_f3a39d0f87f2_38 (e) :
    evaluate check_f3a39d0f87f2_38 e = .opposed ↔ Violated check_f3a39d0f87f2_38 e :=
  conflict_iff _ _
example : tests check_f3a39d0f87f2_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十条（节选）　通过并公布后，应当对社会各方意见的处理情况作出说明；
分句条件义务
-/
def check_61edc11408c6_60 : Branch := ⟨.d, "通过并公布后", "", "对社会各方意见的处理情况作出说明", ""⟩
theorem rule_61edc11408c6_60 (e) :
    evaluate check_61edc11408c6_60 e = .opposed ↔ Violated check_61edc11408c6_60 e :=
  conflict_iff _ _
example : tests check_61edc11408c6_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
