import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十九条（节选）　报请批准的地方性法规和自治条例、单行条例，在交付常务委员会会议表决前，报请机关要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该地方性法规和自治条例、单行条例的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_e847b4816944_59 : Rule :=
  ⟨"报请批准的地方性法规和自治条例、单行条例，在交付常务委员会会议表决前，报请机关要求撤回的", "应当说明理由，经主任会议同意，并向常务委员会报告，对该地方性法规和自治条例、单行条例的审议即行终止", .duty⟩
theorem rule_e847b4816944_59 (e : Evidence) :
    applyRule check_e847b4816944_59 e = result check_e847b4816944_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e847b4816944_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e847b4816944_59.response = .yes :=
  triggered_iff check_e847b4816944_59 e
example : tests check_e847b4816944_59 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二十四条（节选）　经预防接种异常反应和事故鉴定小组鉴定，确属预防接种异常反应或者事故的，依照国家有关规定予以处理和赔偿。
分句明示条件·完整前件与适用依据分支
-/
def check_b889432c816e_24 : Rule :=
  ⟨"经预防接种异常反应和事故鉴定小组鉴定，确属预防接种异常反应或者事故的", "依照国家有关规定予以处理和赔偿", .referral⟩
theorem rule_b889432c816e_24 (e : Evidence) :
    applyRule check_b889432c816e_24 e = result check_b889432c816e_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b889432c816e_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b889432c816e_24.response = .yes :=
  triggered_iff check_b889432c816e_24 e
example : tests check_b889432c816e_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第二十七条（节选）　申报材料不符合要求的，不予受理，并说明理由。
分句明示条件·完整前件与排除分支
-/
def check_00325e101a4f_27 : Rule :=
  ⟨"申报材料不符合要求的", "不予受理，并说明理由", .exclusion⟩
theorem rule_00325e101a4f_27 (e : Evidence) :
    applyRule check_00325e101a4f_27 e = result check_00325e101a4f_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_00325e101a4f_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_00325e101a4f_27.response = .yes :=
  triggered_iff check_00325e101a4f_27 e
example : tests check_00325e101a4f_27 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第十八条（节选）　可可西里自然遗产地内的原生生态系统、濒危特有物种栖息地、自然遗迹受到威胁，需要采取人为干预措施的，可可西里自然遗产地管理机构应当报告省人民政府林业草原主管部门，经专家论证后方可实施。
分句明示条件·完整前件与应办分支
-/
def check_a5cdea476cfb_18 : Rule :=
  ⟨"可可西里自然遗产地内的原生生态系统、濒危特有物种栖息地、自然遗迹受到威胁，需要采取人为干预措施的", "可可西里自然遗产地管理机构应当报告省人民政府林业草原主管部门，经专家论证后方可实施", .duty⟩
theorem rule_a5cdea476cfb_18 (e : Evidence) :
    applyRule check_a5cdea476cfb_18 e = result check_a5cdea476cfb_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5cdea476cfb_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5cdea476cfb_18.response = .yes :=
  triggered_iff check_a5cdea476cfb_18 e
example : tests check_a5cdea476cfb_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第三十二条（节选）　经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第三章第二节所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_b29b9a103b77_32 : Rule :=
  ⟨"经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第三章第二节所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_b29b9a103b77_32 (e : Evidence) :
    applyRule check_b29b9a103b77_32 e = result check_b29b9a103b77_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b29b9a103b77_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b29b9a103b77_32.response = .yes :=
  triggered_iff check_b29b9a103b77_32 e
example : tests check_b29b9a103b77_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第七十二条（节选）　违反本条例规定，在星宿海、扎陵湖、鄂陵湖等泥炭沼泽湿地开采泥炭或者开（围）垦、排干自然湿地的，由县级以上人民政府有关主管部门依照有关法律法规的规定从重处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_725980c6b219_72 : Rule :=
  ⟨"违反本条例规定，在星宿海、扎陵湖、鄂陵湖等泥炭沼泽湿地开采泥炭或者开（围）垦、排干自然湿地的", "由县级以上人民政府有关主管部门依照有关法律法规的规定从重处罚", .assignment⟩
theorem rule_725980c6b219_72 (e : Evidence) :
    applyRule check_725980c6b219_72 e = result check_725980c6b219_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_725980c6b219_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_725980c6b219_72.response = .yes :=
  triggered_iff check_725980c6b219_72 e
example : tests check_725980c6b219_72 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第七十三条（节选）　违反本条例规定，擅自引进、释放或者丢弃外来物种的，由县级以上人民政府有关主管部门依照有关法律法规的规定从重处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_725980c6b219_73 : Rule :=
  ⟨"违反本条例规定，擅自引进、释放或者丢弃外来物种的", "由县级以上人民政府有关主管部门依照有关法律法规的规定从重处罚", .assignment⟩
theorem rule_725980c6b219_73 (e : Evidence) :
    applyRule check_725980c6b219_73 e = result check_725980c6b219_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_725980c6b219_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_725980c6b219_73.response = .yes :=
  triggered_iff check_725980c6b219_73 e
example : tests check_725980c6b219_73 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第四十三条（节选）　被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的，由作出房屋征收决定的市、县级人民政府依法申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_4379b9a28128_43 : Rule :=
  ⟨"被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的", "由作出房屋征收决定的市、县级人民政府依法申请人民法院强制执行", .assignment⟩
theorem rule_4379b9a28128_43 (e : Evidence) :
    applyRule check_4379b9a28128_43 e = result check_4379b9a28128_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4379b9a28128_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4379b9a28128_43.response = .yes :=
  triggered_iff check_4379b9a28128_43 e
example : tests check_4379b9a28128_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第二条（节选）　有关法律法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_4a0c77326696_2 : Rule :=
  ⟨"有关法律法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_4a0c77326696_2 (e : Evidence) :
    applyRule check_4a0c77326696_2 e = result check_4a0c77326696_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a0c77326696_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a0c77326696_2.response = .yes :=
  triggered_iff check_4a0c77326696_2 e
example : tests check_4a0c77326696_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十八条（节选）　未经批准擅自异地重建、扩建宗教活动场所，或者在宗教活动场所内改建、新建建筑物的，由宗教事务和自然资源、住房和城乡建设等部门按照职责依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_f3c20823b84a_68 : Rule :=
  ⟨"未经批准擅自异地重建、扩建宗教活动场所，或者在宗教活动场所内改建、新建建筑物的", "由宗教事务和自然资源、住房和城乡建设等部门按照职责依法处理", .assignment⟩
theorem rule_f3c20823b84a_68 (e : Evidence) :
    applyRule check_f3c20823b84a_68 e = result check_f3c20823b84a_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3c20823b84a_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3c20823b84a_68.response = .yes :=
  triggered_iff check_f3c20823b84a_68 e
example : tests check_f3c20823b84a_68 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第五十六条（节选）　代表暂时停止执行代表职务或者在任期内恢复其执行代表职务的，由本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会通知代表本人、原选举单位或者原选区。
分句明示条件·完整前件与指定办理分支
-/
def check_934efe060df5_56 : Rule :=
  ⟨"代表暂时停止执行代表职务或者在任期内恢复其执行代表职务的", "由本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会通知代表本人、原选举单位或者原选区", .assignment⟩
theorem rule_934efe060df5_56 (e : Evidence) :
    applyRule check_934efe060df5_56 e = result check_934efe060df5_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_934efe060df5_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_934efe060df5_56.response = .yes :=
  triggered_iff check_934efe060df5_56 e
example : tests check_934efe060df5_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二十四条（节选）　发包方将农村牧区土地通过其他方式发包给本集体经济组织以外的单位或者个人的，应当事先经本集体经济组织成员的村（牧）民会议三分之二以上成员或者三分之二以上村（牧）民代表同意，报乡（镇）人民政府批准后，依法签订土地承包合同。
分句明示条件·完整前件与应办分支
-/
def check_3f743455ffc4_24 : Rule :=
  ⟨"发包方将农村牧区土地通过其他方式发包给本集体经济组织以外的单位或者个人的", "应当事先经本集体经济组织成员的村（牧）民会议三分之二以上成员或者三分之二以上村（牧）民代表同意，报乡（镇）人民政府批准后，依法签订土地承包合同", .duty⟩
theorem rule_3f743455ffc4_24 (e : Evidence) :
    applyRule check_3f743455ffc4_24 e = result check_3f743455ffc4_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f743455ffc4_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f743455ffc4_24.response = .yes :=
  triggered_iff check_3f743455ffc4_24 e
example : tests check_3f743455ffc4_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十四条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_29cdf146ee94_44 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_29cdf146ee94_44 (e : Evidence) :
    applyRule check_29cdf146ee94_44 e = result check_29cdf146ee94_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_29cdf146ee94_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_29cdf146ee94_44.response = .yes :=
  triggered_iff check_29cdf146ee94_44 e
example : tests check_29cdf146ee94_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第十八条（节选）　使用财政资金购置卫星遥感测绘资料和进行航空摄影的，由省测绘行政主管部门统一组织实施。
分句明示条件·完整前件与指定办理分支
-/
def check_21a7bf31c675_18 : Rule :=
  ⟨"使用财政资金购置卫星遥感测绘资料和进行航空摄影的", "由省测绘行政主管部门统一组织实施", .assignment⟩
theorem rule_21a7bf31c675_18 (e : Evidence) :
    applyRule check_21a7bf31c675_18 e = result check_21a7bf31c675_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21a7bf31c675_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21a7bf31c675_18.response = .yes :=
  triggered_iff check_21a7bf31c675_18 e
example : tests check_21a7bf31c675_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第九条（节选）　设置户外广告涉及城市规划、市容市貌、市政设施、园林绿化、交通、消防安全的，应当到有关部门办理审批手续后，方可向工商行政管理机关办理登记手续，领取户外广告登记证。
分句明示条件·完整前件与应办分支
-/
def check_0466b24a3275_9 : Rule :=
  ⟨"设置户外广告涉及城市规划、市容市貌、市政设施、园林绿化、交通、消防安全的", "应当到有关部门办理审批手续后，方可向工商行政管理机关办理登记手续，领取户外广告登记证", .duty⟩
theorem rule_0466b24a3275_9 (e : Evidence) :
    applyRule check_0466b24a3275_9 e = result check_0466b24a3275_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0466b24a3275_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0466b24a3275_9.response = .yes :=
  triggered_iff check_0466b24a3275_9 e
example : tests check_0466b24a3275_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_0466b24a3275_27 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者向人民法院提起诉讼", .option⟩
theorem rule_0466b24a3275_27 (e : Evidence) :
    applyRule check_0466b24a3275_27 e = result check_0466b24a3275_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0466b24a3275_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0466b24a3275_27.response = .yes :=
  triggered_iff check_0466b24a3275_27 e
example : tests check_0466b24a3275_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第二十五条（节选）　未经设计审核或者设计审核不合格的，不得施工；
分句明示条件·完整前件与禁止分支
-/
def check_6da46b3c6fbf_25 : Rule :=
  ⟨"未经设计审核或者设计审核不合格的", "不得施工", .ban⟩
theorem rule_6da46b3c6fbf_25 (e : Evidence) :
    applyRule check_6da46b3c6fbf_25 e = result check_6da46b3c6fbf_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6da46b3c6fbf_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6da46b3c6fbf_25.response = .yes :=
  triggered_iff check_6da46b3c6fbf_25 e
example : tests check_6da46b3c6fbf_25 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十七条（节选）　本条例施行之前，水利工程已经划定管理范围和保护范围的，不再重新划定。
分句明示条件·完整前件与排除分支
-/
def check_a5ccae2ed23d_27 : Rule :=
  ⟨"本条例施行之前，水利工程已经划定管理范围和保护范围的", "不再重新划定", .exclusion⟩
theorem rule_a5ccae2ed23d_27 (e : Evidence) :
    applyRule check_a5ccae2ed23d_27 e = result check_a5ccae2ed23d_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5ccae2ed23d_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5ccae2ed23d_27.response = .yes :=
  triggered_iff check_a5ccae2ed23d_27 e
example : tests check_a5ccae2ed23d_27 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第二十六条（节选）　货物运输车辆经检测认定为超限超载的，当事人应当自行卸载、分装，经复检符合规定后方可上路行驶。
分句明示条件·完整前件与应办分支
-/
def check_673cae17021f_26 : Rule :=
  ⟨"货物运输车辆经检测认定为超限超载的", "当事人应当自行卸载、分装，经复检符合规定后方可上路行驶", .duty⟩
theorem rule_673cae17021f_26 (e : Evidence) :
    applyRule check_673cae17021f_26 e = result check_673cae17021f_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_673cae17021f_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_673cae17021f_26.response = .yes :=
  triggered_iff check_673cae17021f_26 e
example : tests check_673cae17021f_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第二十四条（节选）　居民住宅电梯经检验检测机构认定存在严重事故隐患，不采取重大修理、改造或者更新难以消除隐患，且相关方对经费筹集、整改方案等达不成一致的，由所在地乡镇人民政府、街道办事处组织协调，确定电梯重大修理、改造、更新和费用筹集方案。
分句明示条件·完整前件与指定办理分支
-/
def check_f59bb485620d_24 : Rule :=
  ⟨"居民住宅电梯经检验检测机构认定存在严重事故隐患，不采取重大修理、改造或者更新难以消除隐患，且相关方对经费筹集、整改方案等达不成一致的", "由所在地乡镇人民政府、街道办事处组织协调，确定电梯重大修理、改造、更新和费用筹集方案", .assignment⟩
theorem rule_f59bb485620d_24 (e : Evidence) :
    applyRule check_f59bb485620d_24 e = result check_f59bb485620d_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f59bb485620d_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f59bb485620d_24.response = .yes :=
  triggered_iff check_f59bb485620d_24 e
example : tests check_f59bb485620d_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第十五条（节选）　商品交易市场、网络交易平台等发现违法买卖野生动物及其制品或者禁止使用的猎捕工具的，应当依法采取必要的处置措施，并及时向所在地市场监管部门或者野生动物保护主管部门报告。
分句明示条件·完整前件与应办分支
-/
def check_3080f840915f_15 : Rule :=
  ⟨"商品交易市场、网络交易平台等发现违法买卖野生动物及其制品或者禁止使用的猎捕工具的", "应当依法采取必要的处置措施，并及时向所在地市场监管部门或者野生动物保护主管部门报告", .duty⟩
theorem rule_3080f840915f_15 (e : Evidence) :
    applyRule check_3080f840915f_15 e = result check_3080f840915f_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3080f840915f_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3080f840915f_15.response = .yes :=
  triggered_iff check_3080f840915f_15 e
example : tests check_3080f840915f_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
