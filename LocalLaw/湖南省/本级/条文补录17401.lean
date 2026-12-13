import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第三十五条（节选）　土地管理部门负责人和土地监察人员对发生的土地违法行为隐瞒不报、不查处的，或者在查处土地违法案件中贪污受贿、徇私舞弊、失职渎职的，由任免机关或者行政监察部门给予行政处分；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5139f0d95453_35 : Rule :=
  ⟨"土地管理部门负责人和土地监察人员对发生的土地违法行为隐瞒不报、不查处的，或者在查处土地违法案件中贪污受贿、徇私舞弊、失职渎职的", "由任免机关或者行政监察部门给予行政处分", .assignment⟩
theorem rule_5139f0d95453_35 (e : Evidence) :
    applyRule check_5139f0d95453_35 e = result check_5139f0d95453_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5139f0d95453_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5139f0d95453_35.response = .yes :=
  triggered_iff check_5139f0d95453_35 e
example : tests check_5139f0d95453_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第二十二条（节选）　触犯刑律构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5265bac1856e_22 : Rule :=
  ⟨"触犯刑律构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_5265bac1856e_22 (e : Evidence) :
    applyRule check_5265bac1856e_22 e = result check_5265bac1856e_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5265bac1856e_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5265bac1856e_22.response = .yes :=
  triggered_iff check_5265bac1856e_22 e
example : tests check_5265bac1856e_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第二十二条（节选）　政府设立的研究开发机构、高等院校以科技成果入股实施转化活动，单位负责人已履行勤勉尽责义务且没有牟取非法利益的，其成果股权权益下降，经主管部门会同国有资产监督管理部门审核后，不纳入国有资产对外投资保值增值考核范围，免责办理亏损资产核销手续。
条件或办理时点对应的完整前件与排除分支
-/
def check_47414119b925_22 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校以科技成果入股实施转化活动，单位负责人已履行勤勉尽责义务且没有牟取非法利益的，其成果股权权益下降，经主管部门会同国有资产监督管理部门审核后", "不纳入国有资产对外投资保值增值考核范围，免责办理亏损资产核销手续", .exclusion⟩
theorem rule_47414119b925_22 (e : Evidence) :
    applyRule check_47414119b925_22 e = result check_47414119b925_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_47414119b925_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_47414119b925_22.response = .yes :=
  triggered_iff check_47414119b925_22 e
example : tests check_47414119b925_22 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第十三条（节选）　未改划为城市道路的，仍由公路管理机构负责养护和管理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_34628f8b2e6d_13 : Rule :=
  ⟨"未改划为城市道路的", "仍由公路管理机构负责养护和管理", .assignment⟩
theorem rule_34628f8b2e6d_13 (e : Evidence) :
    applyRule check_34628f8b2e6d_13 e = result check_34628f8b2e6d_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34628f8b2e6d_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34628f8b2e6d_13.response = .yes :=
  triggered_iff check_34628f8b2e6d_13 e
example : tests check_34628f8b2e6d_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第十六条（节选）　未经批准直接推广的，由推广方对推广后果负责。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0850954ee4bd_16 : Rule :=
  ⟨"未经批准直接推广的", "由推广方对推广后果负责", .assignment⟩
theorem rule_0850954ee4bd_16 (e : Evidence) :
    applyRule check_0850954ee4bd_16 e = result check_0850954ee4bd_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0850954ee4bd_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0850954ee4bd_16.response = .yes :=
  triggered_iff check_0850954ee4bd_16 e
example : tests check_0850954ee4bd_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第五条（节选）　无法明确责任主体的，由所在地县级以上人民政府按照管辖权限确定有关责任主体履行污染环境防治责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fc4674586c53_5 : Rule :=
  ⟨"无法明确责任主体的", "由所在地县级以上人民政府按照管辖权限确定有关责任主体履行污染环境防治责任", .assignment⟩
theorem rule_fc4674586c53_5 (e : Evidence) :
    applyRule check_fc4674586c53_5 e = result check_fc4674586c53_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4674586c53_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4674586c53_5.response = .yes :=
  triggered_iff check_fc4674586c53_5 e
example : tests check_fc4674586c53_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第二十二条（节选）　经批评教育仍不使用普通话或者经培训仍达不到普通话等级要求的，由有关部门或者单位对其作出岗位调整等处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_113011d98c25_22 : Rule :=
  ⟨"经批评教育仍不使用普通话或者经培训仍达不到普通话等级要求的", "由有关部门或者单位对其作出岗位调整等处理", .assignment⟩
theorem rule_113011d98c25_22 (e : Evidence) :
    applyRule check_113011d98c25_22 e = result check_113011d98c25_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_113011d98c25_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_113011d98c25_22.response = .yes :=
  triggered_iff check_113011d98c25_22 e
example : tests check_113011d98c25_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第十四条（节选）　经产前检查，发现或者怀疑胎儿异常时，由医疗保健机构进行产前诊断，提出医学指导意见。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d836c11ece02_14 : Rule :=
  ⟨"经产前检查，发现或者怀疑胎儿异常时", "由医疗保健机构进行产前诊断，提出医学指导意见", .assignment⟩
theorem rule_d836c11ece02_14 (e : Evidence) :
    applyRule check_d836c11ece02_14 e = result check_d836c11ece02_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d836c11ece02_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d836c11ece02_14.response = .yes :=
  triggered_iff check_d836c11ece02_14 e
example : tests check_d836c11ece02_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第五十八条（节选）　单位专职消防队、志愿消防队参加外单位火灾扑救或者应急救援所损耗的燃料、灭火剂和器材、装备等，经消防救援机构核实后，可以向火灾或者其他灾害事故发生地的县级人民政府申请补偿。
条件或办理时点对应的完整前件与可选分支
-/
def check_043552042f00_58 : Rule :=
  ⟨"单位专职消防队、志愿消防队参加外单位火灾扑救或者应急救援所损耗的燃料、灭火剂和器材、装备等，经消防救援机构核实后", "可以向火灾或者其他灾害事故发生地的县级人民政府申请补偿", .option⟩
theorem rule_043552042f00_58 (e : Evidence) :
    applyRule check_043552042f00_58 e = result check_043552042f00_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_043552042f00_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_043552042f00_58.response = .yes :=
  triggered_iff check_043552042f00_58 e
example : tests check_043552042f00_58 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三十九条（节选）　违反本办法第十四条第二款规定，旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所未建立和落实禁毒巡查制度，或者未对本单位从业人员进行实名登记和禁毒知识培训，或者未在显著位置设置禁毒警示标语标牌、公布公安机关禁毒举报电话的，由县级人民政府文化主管部门、公安机关依照法定职权责令改正，给予警告；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_796b1feae33f_39 : Rule :=
  ⟨"违反本办法第十四条第二款规定，旅店、歌舞厅、酒吧、网吧、休闲会馆、俱乐部、美容美发、桑拿、足浴等经营服务场所未建立和落实禁毒巡查制度，或者未对本单位从业人员进行实名登记和禁毒知识培训，或者未在显著位置设置禁毒警示标语标牌、公布公安机关禁毒举报电话的", "由县级人民政府文化主管部门、公安机关依照法定职权责令改正，给予警告", .assignment⟩
theorem rule_796b1feae33f_39 (e : Evidence) :
    applyRule check_796b1feae33f_39 e = result check_796b1feae33f_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_796b1feae33f_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_796b1feae33f_39.response = .yes :=
  triggered_iff check_796b1feae33f_39 e
example : tests check_796b1feae33f_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第四十三条（节选）　违反本办法其他规定，《中华人民共和国禁毒法》、《中华人民共和国治安管理处罚法》、《戒毒条例》、《娱乐场所管理条例》等法律、行政法规规定了处罚的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_796b1feae33f_43 : Rule :=
  ⟨"违反本办法其他规定，《中华人民共和国禁毒法》、《中华人民共和国治安管理处罚法》、《戒毒条例》、《娱乐场所管理条例》等法律、行政法规规定了处罚的", "从其规定", .referral⟩
theorem rule_796b1feae33f_43 (e : Evidence) :
    applyRule check_796b1feae33f_43 e = result check_796b1feae33f_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_796b1feae33f_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_796b1feae33f_43.response = .yes :=
  triggered_iff check_796b1feae33f_43 e
example : tests check_796b1feae33f_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第四十一条（节选）　接兵部队人员违反征兵法律法规的，由县级以上人民政府征兵办公室将情况通报所在部队处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_aee67845f267_41 : Rule :=
  ⟨"接兵部队人员违反征兵法律法规的", "由县级以上人民政府征兵办公室将情况通报所在部队处理", .assignment⟩
theorem rule_aee67845f267_41 (e : Evidence) :
    applyRule check_aee67845f267_41 e = result check_aee67845f267_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aee67845f267_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aee67845f267_41.response = .yes :=
  triggered_iff check_aee67845f267_41 e
example : tests check_aee67845f267_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第十二条（节选）　跨县级以上行政区域的，由争议各方共同的上一级林业主管部门协调确定。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0dada6e1046a_12 : Rule :=
  ⟨"跨县级以上行政区域的", "由争议各方共同的上一级林业主管部门协调确定", .assignment⟩
theorem rule_0dada6e1046a_12 (e : Evidence) :
    applyRule check_0dada6e1046a_12 e = result check_0dada6e1046a_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0dada6e1046a_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0dada6e1046a_12.response = .yes :=
  triggered_iff check_0dada6e1046a_12 e
example : tests check_0dada6e1046a_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十二条（节选）　在武陵源世界自然遗产保护范围内，禁止焚烧垃圾、沥青、油毡、橡胶、塑料、皮革以及其他产生有毒有害烟尘和恶臭气体的物质。
条件或办理时点对应的完整前件与禁止分支
-/
def check_74947b0dd3d5_22 : Rule :=
  ⟨"在武陵源世界自然遗产保护范围内", "禁止焚烧垃圾、沥青、油毡、橡胶、塑料、皮革以及其他产生有毒有害烟尘和恶臭气体的物质", .ban⟩
theorem rule_74947b0dd3d5_22 (e : Evidence) :
    applyRule check_74947b0dd3d5_22 e = result check_74947b0dd3d5_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74947b0dd3d5_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74947b0dd3d5_22.response = .yes :=
  triggered_iff check_74947b0dd3d5_22 e
example : tests check_74947b0dd3d5_22 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十九条（节选）　有第五、六、七项行为之一的，由司法行政部门责令退还或者追回；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_750fb3fb3356_29 : Rule :=
  ⟨"有第五、六、七项行为之一的", "由司法行政部门责令退还或者追回", .assignment⟩
theorem rule_750fb3fb3356_29 (e : Evidence) :
    applyRule check_750fb3fb3356_29 e = result check_750fb3fb3356_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_750fb3fb3356_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_750fb3fb3356_29.response = .yes :=
  triggered_iff check_750fb3fb3356_29 e
example : tests check_750fb3fb3356_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第九条（节选）　消费者在购买、使用商品或者接受服务时，有权根据商品或者服务的不同情况，要求经营者提供商品的价格、产地、生产者、用途、性能、规格、等级、主要成份、生产日期、有效期限、检验合格证明、使用方法说明书、售后服务，或者服务的内容、规格、费用、标准、检验检测报告、维修服务记录等。
条件或办理时点对应的完整前件与行权分支
-/
def check_9719d3949c56_9 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时", "有权根据商品或者服务的不同情况，要求经营者提供商品的价格、产地、生产者、用途、性能、规格、等级、主要成份、生产日期、有效期限、检验合格证明、使用方法说明书、售后服务，或者服务的内容、规格、费用、标准、检验检测报告、维修服务记录等", .right⟩
theorem rule_9719d3949c56_9 (e : Evidence) :
    applyRule check_9719d3949c56_9 e = result check_9719d3949c56_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9719d3949c56_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9719d3949c56_9.response = .yes :=
  triggered_iff check_9719d3949c56_9 e
example : tests check_9719d3949c56_9 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第二十条（节选）　达到卫生城市、卫生县城、卫生乡（镇）村和文明卫生单位标准的，由县级以上人民政府或者爱卫会授予相应的荣誉称号。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e37cac71110d_20 : Rule :=
  ⟨"达到卫生城市、卫生县城、卫生乡（镇）村和文明卫生单位标准的", "由县级以上人民政府或者爱卫会授予相应的荣誉称号", .assignment⟩
theorem rule_e37cac71110d_20 (e : Evidence) :
    applyRule check_e37cac71110d_20 e = result check_e37cac71110d_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e37cac71110d_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e37cac71110d_20.response = .yes :=
  triggered_iff check_e37cac71110d_20 e
example : tests check_e37cac71110d_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第二十二条（节选）　违反本条例第十六条规定，生产、经营不符合国家标准的杀灭病媒生物的药品、工具的，由有关行政主管部门依法处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e37cac71110d_22 : Rule :=
  ⟨"违反本条例第十六条规定，生产、经营不符合国家标准的杀灭病媒生物的药品、工具的", "由有关行政主管部门依法处罚", .assignment⟩
theorem rule_e37cac71110d_22 (e : Evidence) :
    applyRule check_e37cac71110d_22 e = result check_e37cac71110d_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e37cac71110d_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e37cac71110d_22.response = .yes :=
  triggered_iff check_e37cac71110d_22 e
example : tests check_e37cac71110d_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第六十七条（节选）　违反第五项规定，违法搭建建筑物、构筑物的，由县级以上人民政府城市管理执法部门责令限期拆除。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f6cb45b649f8_67 : Rule :=
  ⟨"违反第五项规定，违法搭建建筑物、构筑物的", "由县级以上人民政府城市管理执法部门责令限期拆除", .assignment⟩
theorem rule_f6cb45b649f8_67 (e : Evidence) :
    applyRule check_f6cb45b649f8_67 e = result check_f6cb45b649f8_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f6cb45b649f8_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f6cb45b649f8_67.response = .yes :=
  triggered_iff check_f6cb45b649f8_67 e
example : tests check_f6cb45b649f8_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二十七条（节选）　对公民、法人或者其他组织合法权益造成损害的，由所在公安机关依法承担赔偿责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_59148009aa74_27 : Rule :=
  ⟨"对公民、法人或者其他组织合法权益造成损害的", "由所在公安机关依法承担赔偿责任", .assignment⟩
theorem rule_59148009aa74_27 (e : Evidence) :
    applyRule check_59148009aa74_27 e = result check_59148009aa74_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59148009aa74_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59148009aa74_27.response = .yes :=
  triggered_iff check_59148009aa74_27 e
example : tests check_59148009aa74_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第五十八条（节选）　逾期未改正的，由省人民政府交通运输主管部门指定其他具备相应资质的单位进行养护，养护费用由高速公路经营者承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d85874de50f2_58 : Rule :=
  ⟨"逾期未改正的", "由省人民政府交通运输主管部门指定其他具备相应资质的单位进行养护，养护费用由高速公路经营者承担", .assignment⟩
theorem rule_d85874de50f2_58 (e : Evidence) :
    applyRule check_d85874de50f2_58 e = result check_d85874de50f2_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d85874de50f2_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d85874de50f2_58.response = .yes :=
  triggered_iff check_d85874de50f2_58 e
example : tests check_d85874de50f2_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
