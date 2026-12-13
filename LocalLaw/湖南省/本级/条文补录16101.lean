import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第十二条（节选）　对捐赠物资的价值需要进行评估的，由募捐人和捐赠人协商委托专业评估机构评估；
分句明示条件·完整前件与指定办理分支
-/
def check_34028403cd11_12 : Rule :=
  ⟨"对捐赠物资的价值需要进行评估的", "由募捐人和捐赠人协商委托专业评估机构评估", .assignment⟩
theorem rule_34028403cd11_12 (e : Evidence) :
    applyRule check_34028403cd11_12 e = result check_34028403cd11_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34028403cd11_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34028403cd11_12.response = .yes :=
  triggered_iff check_34028403cd11_12 e
example : tests check_34028403cd11_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十二条（节选）　县级以上人民代表大会常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_937e2cef25da_52 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_937e2cef25da_52 (e : Evidence) :
    applyRule check_937e2cef25da_52 e = result check_937e2cef25da_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_937e2cef25da_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_937e2cef25da_52.response = .yes :=
  triggered_iff check_937e2cef25da_52 e
example : tests check_937e2cef25da_52 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十九条（节选）　撤职案由主任会议提出的，由主任会议提请常务委员会审议；
分句明示条件·完整前件与指定办理分支
-/
def check_937e2cef25da_59 : Rule :=
  ⟨"撤职案由主任会议提出的", "由主任会议提请常务委员会审议", .assignment⟩
theorem rule_937e2cef25da_59 (e : Evidence) :
    applyRule check_937e2cef25da_59 e = result check_937e2cef25da_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_937e2cef25da_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_937e2cef25da_59.response = .yes :=
  triggered_iff check_937e2cef25da_59 e
example : tests check_937e2cef25da_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第二十二条（节选）　经营者对行政处罚决定不服的，可以依据《中华人民共和国行政诉讼法》和《中华人民共和国行政复议法》的规定，申请复议或者向人民法院提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_4ca434741c2d_22 : Rule :=
  ⟨"经营者对行政处罚决定不服的", "可以依据《中华人民共和国行政诉讼法》和《中华人民共和国行政复议法》的规定，申请复议或者向人民法院提起行政诉讼", .option⟩
theorem rule_4ca434741c2d_22 (e : Evidence) :
    applyRule check_4ca434741c2d_22 e = result check_4ca434741c2d_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ca434741c2d_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ca434741c2d_22.response = .yes :=
  triggered_iff check_4ca434741c2d_22 e
example : tests check_4ca434741c2d_22 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第六十三条（节选）　省人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的，适用特别规定；
分句明示条件·完整前件与适用依据分支
-/
def check_fc8a9b27dd84_63 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的", "适用特别规定", .referral⟩
theorem rule_fc8a9b27dd84_63 (e : Evidence) :
    applyRule check_fc8a9b27dd84_63 e = result check_fc8a9b27dd84_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc8a9b27dd84_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc8a9b27dd84_63.response = .yes :=
  triggered_iff check_fc8a9b27dd84_63 e
example : tests check_fc8a9b27dd84_63 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第六条（节选）　存在重大火灾隐患的，由消防救援机构出具整改通知书，按照国家和本省关于物业专项维修资金应急使用的规定，立即动用物业专项维修资金进行维修、更新和改造。
分句明示条件·完整前件与指定办理分支
-/
def check_7d0b331d56b6_6 : Rule :=
  ⟨"存在重大火灾隐患的", "由消防救援机构出具整改通知书，按照国家和本省关于物业专项维修资金应急使用的规定，立即动用物业专项维修资金进行维修、更新和改造", .assignment⟩
theorem rule_7d0b331d56b6_6 (e : Evidence) :
    applyRule check_7d0b331d56b6_6 e = result check_7d0b331d56b6_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d0b331d56b6_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d0b331d56b6_6.response = .yes :=
  triggered_iff check_7d0b331d56b6_6 e
example : tests check_7d0b331d56b6_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十七条（节选）　移民自愿投亲靠友的，由迁出地和安置区人民政府与移民商订协议，办理有关手续；
分句明示条件·完整前件与指定办理分支
-/
def check_154248f7cd84_17 : Rule :=
  ⟨"移民自愿投亲靠友的", "由迁出地和安置区人民政府与移民商订协议，办理有关手续", .assignment⟩
theorem rule_154248f7cd84_17 (e : Evidence) :
    applyRule check_154248f7cd84_17 e = result check_154248f7cd84_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_154248f7cd84_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_154248f7cd84_17.response = .yes :=
  triggered_iff check_154248f7cd84_17 e
example : tests check_154248f7cd84_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第三十条（节选）　本办法实施前签订的承包合同继续有效，但合同期限短于法律规定或者合同中关于收回、调整承包地的条款违反法律规定的，必须按照法律的规定执行。
分句明示条件·完整前件与应办分支
-/
def check_48c22238d545_30 : Rule :=
  ⟨"本办法实施前签订的承包合同继续有效，但合同期限短于法律规定或者合同中关于收回、调整承包地的条款违反法律规定的", "必须按照法律的规定执行", .duty⟩
theorem rule_48c22238d545_30 (e : Evidence) :
    applyRule check_48c22238d545_30 e = result check_48c22238d545_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48c22238d545_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48c22238d545_30.response = .yes :=
  triggered_iff check_48c22238d545_30 e
example : tests check_48c22238d545_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第五十条（节选）　违反本办法规定，城市、县人民政府城乡规划主管部门或者镇、乡人民政府作出责令限期拆除的决定后，当事人逾期不拆除的，建设工程所在地城市、县人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
分句明示条件·完整前件与可选分支
-/
def check_b1c5fb2e22f5_50 : Rule :=
  ⟨"违反本办法规定，城市、县人民政府城乡规划主管部门或者镇、乡人民政府作出责令限期拆除的决定后，当事人逾期不拆除的", "建设工程所在地城市、县人民政府可以责成有关部门采取查封施工现场、强制拆除等措施", .option⟩
theorem rule_b1c5fb2e22f5_50 (e : Evidence) :
    applyRule check_b1c5fb2e22f5_50 e = result check_b1c5fb2e22f5_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1c5fb2e22f5_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1c5fb2e22f5_50.response = .yes :=
  triggered_iff check_b1c5fb2e22f5_50 e
example : tests check_b1c5fb2e22f5_50 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第三十六条（节选）　从事母婴保健工作的人员违反本办法规定，出具有关虚假医学证明或者进行胎儿性别鉴定的，由医疗保健机构或者县级以上人民政府卫生健康行政部门根据情节给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_d836c11ece02_36 : Rule :=
  ⟨"从事母婴保健工作的人员违反本办法规定，出具有关虚假医学证明或者进行胎儿性别鉴定的", "由医疗保健机构或者县级以上人民政府卫生健康行政部门根据情节给予行政处分", .assignment⟩
theorem rule_d836c11ece02_36 (e : Evidence) :
    applyRule check_d836c11ece02_36 e = result check_d836c11ece02_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d836c11ece02_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d836c11ece02_36.response = .yes :=
  triggered_iff check_d836c11ece02_36 e
example : tests check_d836c11ece02_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二十四条（节选）　未成年人的父母或者其他监护人不依法履行教育、管理职责，放任未成年人有不良行为或者严重不良行为的，由公安机关依法予以训诫，责令其严加管教。
分句明示条件·完整前件与指定办理分支
-/
def check_edab4d55ca21_24 : Rule :=
  ⟨"未成年人的父母或者其他监护人不依法履行教育、管理职责，放任未成年人有不良行为或者严重不良行为的", "由公安机关依法予以训诫，责令其严加管教", .assignment⟩
theorem rule_edab4d55ca21_24 (e : Evidence) :
    applyRule check_edab4d55ca21_24 e = result check_edab4d55ca21_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edab4d55ca21_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edab4d55ca21_24.response = .yes :=
  triggered_iff check_edab4d55ca21_24 e
example : tests check_edab4d55ca21_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第二十一条（节选）　对森林防火责任落实不到位、工作安排部署不力的，由上级人民政府对下级人民政府负责人进行约谈。
分句明示条件·完整前件与指定办理分支
-/
def check_fed5621a1f4d_21 : Rule :=
  ⟨"对森林防火责任落实不到位、工作安排部署不力的", "由上级人民政府对下级人民政府负责人进行约谈", .assignment⟩
theorem rule_fed5621a1f4d_21 (e : Evidence) :
    applyRule check_fed5621a1f4d_21 e = result check_fed5621a1f4d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fed5621a1f4d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fed5621a1f4d_21.response = .yes :=
  triggered_iff check_fed5621a1f4d_21 e
example : tests check_fed5621a1f4d_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第十七条（节选）　受援人对法律援助机构作出终止法律援助的决定有异议的，按照本条例第十五条第三款规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_750fb3fb3356_17 : Rule :=
  ⟨"受援人对法律援助机构作出终止法律援助的决定有异议的", "按照本条例第十五条第三款规定办理", .referral⟩
theorem rule_750fb3fb3356_17 (e : Evidence) :
    applyRule check_750fb3fb3356_17 e = result check_750fb3fb3356_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_750fb3fb3356_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_750fb3fb3356_17.response = .yes :=
  triggered_iff check_750fb3fb3356_17 e
example : tests check_750fb3fb3356_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十七条（节选）　律师向受援人收取财物或者牟取其他不正当利益的，由设区的市或者自治州人民政府司法行政部门给予警告；
分句明示条件·完整前件与指定办理分支
-/
def check_750fb3fb3356_27 : Rule :=
  ⟨"律师向受援人收取财物或者牟取其他不正当利益的", "由设区的市或者自治州人民政府司法行政部门给予警告", .assignment⟩
theorem rule_750fb3fb3356_27 (e : Evidence) :
    applyRule check_750fb3fb3356_27 e = result check_750fb3fb3356_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_750fb3fb3356_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_750fb3fb3356_27.response = .yes :=
  triggered_iff check_750fb3fb3356_27 e
example : tests check_750fb3fb3356_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第十五条（节选）　法律、行政法规另有规定的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_e35dfb48d30c_15 : Rule :=
  ⟨"法律、行政法规另有规定的", "依照其规定", .referral⟩
theorem rule_e35dfb48d30c_15 (e : Evidence) :
    applyRule check_e35dfb48d30c_15 e = result check_e35dfb48d30c_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e35dfb48d30c_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e35dfb48d30c_15.response = .yes :=
  triggered_iff check_e35dfb48d30c_15 e
example : tests check_e35dfb48d30c_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第二十三条（节选）　县级以上人民政府负有知识产权管理职责的部门作出认定知识产权侵权成立的处理决定，或者人民法院作出认定知识产权侵权成立的判决生效后，侵权人对同一知识产权再次实施相同的侵权行为，知识产权权利人或者利害关系人请求负有知识产权管理职责的部门处理的，负有知识产权管理职责的部门可以直接作出责令立即停止侵权行为的处理决定。
分句明示条件·完整前件与可选分支
-/
def check_e35dfb48d30c_23 : Rule :=
  ⟨"县级以上人民政府负有知识产权管理职责的部门作出认定知识产权侵权成立的处理决定，或者人民法院作出认定知识产权侵权成立的判决生效后，侵权人对同一知识产权再次实施相同的侵权行为，知识产权权利人或者利害关系人请求负有知识产权管理职责的部门处理的", "负有知识产权管理职责的部门可以直接作出责令立即停止侵权行为的处理决定", .option⟩
theorem rule_e35dfb48d30c_23 (e : Evidence) :
    applyRule check_e35dfb48d30c_23 e = result check_e35dfb48d30c_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e35dfb48d30c_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e35dfb48d30c_23.response = .yes :=
  triggered_iff check_e35dfb48d30c_23 e
example : tests check_e35dfb48d30c_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第十八条（节选）　从事通用航空飞行活动的单位、个人根据飞行活动需求，需要划定临时空域、航线的，应当通过省通用航空服务机构提出申请，省通用航空服务机构收到申请后报有关飞行管制部门批准。
分句明示条件·完整前件与应办分支
-/
def check_32d2c9be3bea_18 : Rule :=
  ⟨"从事通用航空飞行活动的单位、个人根据飞行活动需求，需要划定临时空域、航线的", "应当通过省通用航空服务机构提出申请，省通用航空服务机构收到申请后报有关飞行管制部门批准", .duty⟩
theorem rule_32d2c9be3bea_18 (e : Evidence) :
    applyRule check_32d2c9be3bea_18 e = result check_32d2c9be3bea_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32d2c9be3bea_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32d2c9be3bea_18.response = .yes :=
  triggered_iff check_32d2c9be3bea_18 e
example : tests check_32d2c9be3bea_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十七条（节选）　《中华人民共和国生态环境法典》《中华人民共和国野生动物保护法》和其他有关法律禁止猎捕、交易、运输、食用野生动物的，必须严格禁止。
分句明示条件·完整前件与应办分支
-/
def check_34c58cabc6c3_17 : Rule :=
  ⟨"《中华人民共和国生态环境法典》《中华人民共和国野生动物保护法》和其他有关法律禁止猎捕、交易、运输、食用野生动物的", "必须严格禁止", .duty⟩
theorem rule_34c58cabc6c3_17 (e : Evidence) :
    applyRule check_34c58cabc6c3_17 e = result check_34c58cabc6c3_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34c58cabc6c3_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34c58cabc6c3_17.response = .yes :=
  triggered_iff check_34c58cabc6c3_17 e
example : tests check_34c58cabc6c3_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
