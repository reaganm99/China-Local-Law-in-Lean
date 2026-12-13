import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第十九条（节选）　自有资金形成的科技资源向社会提供服务的，按照有关规定给予奖励。
分句明示条件·完整前件与适用依据分支
-/
def check_3a3560ea55e1_19 : Rule :=
  ⟨"自有资金形成的科技资源向社会提供服务的", "按照有关规定给予奖励", .referral⟩
theorem rule_3a3560ea55e1_19 (e : Evidence) :
    applyRule check_3a3560ea55e1_19 e = result check_3a3560ea55e1_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a3560ea55e1_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a3560ea55e1_19.response = .yes :=
  triggered_iff check_3a3560ea55e1_19 e
example : tests check_3a3560ea55e1_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四十九条（节选）　因围填海造地等导致海域灭失的，申请人应当在围填海造地等工程竣工后，申请国有建设用地使用权不动产登记，同时申请海域使用权不动产注销登记。
分句明示条件·完整前件与应办分支
-/
def check_33d26e8efb13_49 : Rule :=
  ⟨"因围填海造地等导致海域灭失的", "申请人应当在围填海造地等工程竣工后，申请国有建设用地使用权不动产登记，同时申请海域使用权不动产注销登记", .duty⟩
theorem rule_33d26e8efb13_49 (e : Evidence) :
    applyRule check_33d26e8efb13_49 e = result check_33d26e8efb13_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33d26e8efb13_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33d26e8efb13_49.response = .yes :=
  triggered_iff check_33d26e8efb13_49 e
example : tests check_33d26e8efb13_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_89eb8488d368_27 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者向人民法院起诉", .option⟩
theorem rule_89eb8488d368_27 (e : Evidence) :
    applyRule check_89eb8488d368_27 e = result check_89eb8488d368_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89eb8488d368_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89eb8488d368_27.response = .yes :=
  triggered_iff check_89eb8488d368_27 e
example : tests check_89eb8488d368_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十五条（节选）　经计划生育并发症鉴定机构鉴定，确因计划生育手术引起并发症的，由市或者区人民政府卫生健康主管部门指定的医疗卫生机构负责治疗。
分句明示条件·完整前件与指定办理分支
-/
def check_a0fc0b3c2f55_35 : Rule :=
  ⟨"经计划生育并发症鉴定机构鉴定，确因计划生育手术引起并发症的", "由市或者区人民政府卫生健康主管部门指定的医疗卫生机构负责治疗", .assignment⟩
theorem rule_a0fc0b3c2f55_35 (e : Evidence) :
    applyRule check_a0fc0b3c2f55_35 e = result check_a0fc0b3c2f55_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a0fc0b3c2f55_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a0fc0b3c2f55_35.response = .yes :=
  triggered_iff check_a0fc0b3c2f55_35 e
example : tests check_a0fc0b3c2f55_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第三十条（节选）　经审查，法制工作委员会、相关专委会、工作机构认为规范性文件有本条例第十五条所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_0c36f6d1d318_30 : Rule :=
  ⟨"经审查，法制工作委员会、相关专委会、工作机构认为规范性文件有本条例第十五条所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_0c36f6d1d318_30 (e : Evidence) :
    applyRule check_0c36f6d1d318_30 e = result check_0c36f6d1d318_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c36f6d1d318_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c36f6d1d318_30.response = .yes :=
  triggered_iff check_0c36f6d1d318_30 e
example : tests check_0c36f6d1d318_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第十九条（节选）　需要通过查阅有关案卷了解行政处罚、行政强制等执法情况的，执法检查组应当查阅有关案卷。
分句明示条件·完整前件与应办分支
-/
def check_9b878f7b56ad_19 : Rule :=
  ⟨"需要通过查阅有关案卷了解行政处罚、行政强制等执法情况的", "执法检查组应当查阅有关案卷", .duty⟩
theorem rule_9b878f7b56ad_19 (e : Evidence) :
    applyRule check_9b878f7b56ad_19 e = result check_9b878f7b56ad_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b878f7b56ad_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b878f7b56ad_19.response = .yes :=
  triggered_iff check_9b878f7b56ad_19 e
example : tests check_9b878f7b56ad_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第五十三条（节选）　对劝阻、举报不文明行为的人员进行打击报复的，依法追究其法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_11b3d906f18f_53 : Rule :=
  ⟨"对劝阻、举报不文明行为的人员进行打击报复的", "依法追究其法律责任", .referral⟩
theorem rule_11b3d906f18f_53 (e : Evidence) :
    applyRule check_11b3d906f18f_53 e = result check_11b3d906f18f_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11b3d906f18f_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11b3d906f18f_53.response = .yes :=
  triggered_iff check_11b3d906f18f_53 e
example : tests check_11b3d906f18f_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第二十二条（节选）　委托不具备本条例规定条件的机构承担农民教育培训任务的，由其上级主管部门或者监察机关对主管负责人和有关责任人员，依法给予处分。
分句明示条件·完整前件与指定办理分支
-/
def check_4cf63227d35b_22 : Rule :=
  ⟨"委托不具备本条例规定条件的机构承担农民教育培训任务的", "由其上级主管部门或者监察机关对主管负责人和有关责任人员，依法给予处分", .assignment⟩
theorem rule_4cf63227d35b_22 (e : Evidence) :
    applyRule check_4cf63227d35b_22 e = result check_4cf63227d35b_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cf63227d35b_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cf63227d35b_22.response = .yes :=
  triggered_iff check_4cf63227d35b_22 e
example : tests check_4cf63227d35b_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第二十三条（节选）　其他法律、法规对违反本条例规定的行为已有规定的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_4cf63227d35b_23 : Rule :=
  ⟨"其他法律、法规对违反本条例规定的行为已有规定的", "依照其规定", .referral⟩
theorem rule_4cf63227d35b_23 (e : Evidence) :
    applyRule check_4cf63227d35b_23 e = result check_4cf63227d35b_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cf63227d35b_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cf63227d35b_23.response = .yes :=
  triggered_iff check_4cf63227d35b_23 e
example : tests check_4cf63227d35b_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二十三条（节选）　上次选民登记后迁出本选区的和停止行使选举权利的，不列入选民名单；
分句明示条件·完整前件与排除分支
-/
def check_6c08b68ed8d9_23 : Rule :=
  ⟨"上次选民登记后迁出本选区的和停止行使选举权利的", "不列入选民名单", .exclusion⟩
theorem rule_6c08b68ed8d9_23 (e : Evidence) :
    applyRule check_6c08b68ed8d9_23 e = result check_6c08b68ed8d9_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c08b68ed8d9_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c08b68ed8d9_23.response = .yes :=
  triggered_iff check_6c08b68ed8d9_23 e
example : tests check_6c08b68ed8d9_23 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第三十八条（节选）　违反本条例规定，医疗纠纷人民调解员在医疗纠纷协商、调解过程中违反有关法律、法规或者医疗纠纷处置工作规则的，由市医疗纠纷人民调解委员会依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_d66391822e46_38 : Rule :=
  ⟨"违反本条例规定，医疗纠纷人民调解员在医疗纠纷协商、调解过程中违反有关法律、法规或者医疗纠纷处置工作规则的", "由市医疗纠纷人民调解委员会依法处理", .assignment⟩
theorem rule_d66391822e46_38 (e : Evidence) :
    applyRule check_d66391822e46_38 e = result check_d66391822e46_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d66391822e46_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d66391822e46_38.response = .yes :=
  triggered_iff check_d66391822e46_38 e
example : tests check_d66391822e46_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三十一条（节选）　确因历史文化名镇、名村、街区的保护需要，无法按照标准和规范设置的，由所在地的区人民政府组织相关部门制订相应的防火安全保障方案，提高消防安全水平。
分句明示条件·完整前件与指定办理分支
-/
def check_cb0a147a2168_31 : Rule :=
  ⟨"确因历史文化名镇、名村、街区的保护需要，无法按照标准和规范设置的", "由所在地的区人民政府组织相关部门制订相应的防火安全保障方案，提高消防安全水平", .assignment⟩
theorem rule_cb0a147a2168_31 (e : Evidence) :
    applyRule check_cb0a147a2168_31 e = result check_cb0a147a2168_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb0a147a2168_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb0a147a2168_31.response = .yes :=
  triggered_iff check_cb0a147a2168_31 e
example : tests check_cb0a147a2168_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第四十三条（节选）　违反本条例第二十六条规定，历史风貌建筑的所有权人、经营管理人未及时修缮、保养，致使建筑发生损毁危险的，由房地产行政管理部门督促限期抢救修缮；
分句明示条件·完整前件与指定办理分支
-/
def check_69180cb24895_43 : Rule :=
  ⟨"违反本条例第二十六条规定，历史风貌建筑的所有权人、经营管理人未及时修缮、保养，致使建筑发生损毁危险的", "由房地产行政管理部门督促限期抢救修缮", .assignment⟩
theorem rule_69180cb24895_43 (e : Evidence) :
    applyRule check_69180cb24895_43 e = result check_69180cb24895_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69180cb24895_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69180cb24895_43.response = .yes :=
  triggered_iff check_69180cb24895_43 e
example : tests check_69180cb24895_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第三十五条（节选）　出版行政部门发现正在印刷、销售或者以其他方式经营非法的和含有国家明令禁止内容的图书、报刊的，有权采取检查、封存、扣押等措施。
分句明示条件·完整前件与行权分支
-/
def check_b45572ad6059_35 : Rule :=
  ⟨"出版行政部门发现正在印刷、销售或者以其他方式经营非法的和含有国家明令禁止内容的图书、报刊的", "有权采取检查、封存、扣押等措施", .right⟩
theorem rule_b45572ad6059_35 (e : Evidence) :
    applyRule check_b45572ad6059_35 e = result check_b45572ad6059_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b45572ad6059_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b45572ad6059_35.response = .yes :=
  triggered_iff check_b45572ad6059_35 e
example : tests check_b45572ad6059_35 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_7628bfb9f148_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_7628bfb9f148_2 (e : Evidence) :
    applyRule check_7628bfb9f148_2 e = result check_7628bfb9f148_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7628bfb9f148_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7628bfb9f148_2.response = .yes :=
  triggered_iff check_7628bfb9f148_2 e
example : tests check_7628bfb9f148_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第三十一条（节选）　未经主管机关许可，擅自加入依法举行的集会、游行、示威的，人民警察有权命令其退出、解散；
分句明示条件·完整前件与行权分支
-/
def check_630fae7820ff_31 : Rule :=
  ⟨"未经主管机关许可，擅自加入依法举行的集会、游行、示威的", "人民警察有权命令其退出、解散", .right⟩
theorem rule_630fae7820ff_31 (e : Evidence) :
    applyRule check_630fae7820ff_31 e = result check_630fae7820ff_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_630fae7820ff_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_630fae7820ff_31.response = .yes :=
  triggered_iff check_630fae7820ff_31 e
example : tests check_630fae7820ff_31 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第十九条（节选）　对政治条件有特别要求的，区人民政府征兵办公室应当确定走访对象，组织走访调查；
分句明示条件·完整前件与应办分支
-/
def check_944667664713_19 : Rule :=
  ⟨"对政治条件有特别要求的", "区人民政府征兵办公室应当确定走访对象，组织走访调查", .duty⟩
theorem rule_944667664713_19 (e : Evidence) :
    applyRule check_944667664713_19 e = result check_944667664713_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_944667664713_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_944667664713_19.response = .yes :=
  triggered_iff check_944667664713_19 e
example : tests check_944667664713_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十七条（节选）　异产毗连房屋自然损坏，经鉴定确认为危险房屋的，由相关房屋所有人共同采取处理措施解除危险，所需费用由所有人按照各自房屋建筑面积比例分摊。
分句明示条件·完整前件与指定办理分支
-/
def check_e762b438bbcc_27 : Rule :=
  ⟨"异产毗连房屋自然损坏，经鉴定确认为危险房屋的", "由相关房屋所有人共同采取处理措施解除危险，所需费用由所有人按照各自房屋建筑面积比例分摊", .assignment⟩
theorem rule_e762b438bbcc_27 (e : Evidence) :
    applyRule check_e762b438bbcc_27 e = result check_e762b438bbcc_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e762b438bbcc_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e762b438bbcc_27.response = .yes :=
  triggered_iff check_e762b438bbcc_27 e
example : tests check_e762b438bbcc_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三十二条（节选）　学校对未成年学生实施教育惩戒或者给予处分的，应当按照国家和本市有关规定听取未成年学生及其监护人的陈述、申辩，并对申辩的内容予以答复，遵循审慎、公平、公正的原则作出决定。
分句明示条件·完整前件与应办分支
-/
def check_e3984df81cb9_32 : Rule :=
  ⟨"学校对未成年学生实施教育惩戒或者给予处分的", "应当按照国家和本市有关规定听取未成年学生及其监护人的陈述、申辩，并对申辩的内容予以答复，遵循审慎、公平、公正的原则作出决定", .duty⟩
theorem rule_e3984df81cb9_32 (e : Evidence) :
    applyRule check_e3984df81cb9_32 e = result check_e3984df81cb9_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e3984df81cb9_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e3984df81cb9_32.response = .yes :=
  triggered_iff check_e3984df81cb9_32 e
example : tests check_e3984df81cb9_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十五条（节选）　重型柴油车、重型燃气车进行定期检验，其远程排放管理车载终端无法与生态环境主管部门联网或者不能正常运行的，机动车排放检验机构不予检验通过。
分句明示条件·完整前件与排除分支
-/
def check_2f951d25b636_25 : Rule :=
  ⟨"重型柴油车、重型燃气车进行定期检验，其远程排放管理车载终端无法与生态环境主管部门联网或者不能正常运行的", "机动车排放检验机构不予检验通过", .exclusion⟩
theorem rule_2f951d25b636_25 (e : Evidence) :
    applyRule check_2f951d25b636_25 e = result check_2f951d25b636_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f951d25b636_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f951d25b636_25.response = .yes :=
  triggered_iff check_2f951d25b636_25 e
example : tests check_2f951d25b636_25 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十九条（节选）　机动车排放检验机构在一个记分周期内超过规定的记分值的，由生态环境、市场监管、公安机关交通管理部门加强抽查检查，联合约谈机动车排放检验机构负责人，并向社会公开约谈情况。
分句明示条件·完整前件与指定办理分支
-/
def check_2f951d25b636_29 : Rule :=
  ⟨"机动车排放检验机构在一个记分周期内超过规定的记分值的", "由生态环境、市场监管、公安机关交通管理部门加强抽查检查，联合约谈机动车排放检验机构负责人，并向社会公开约谈情况", .assignment⟩
theorem rule_2f951d25b636_29 (e : Evidence) :
    applyRule check_2f951d25b636_29 e = result check_2f951d25b636_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f951d25b636_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f951d25b636_29.response = .yes :=
  triggered_iff check_2f951d25b636_29 e
example : tests check_2f951d25b636_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第四十八条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_86e101a0c174_48 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法处理", .assignment⟩
theorem rule_86e101a0c174_48 (e : Evidence) :
    applyRule check_86e101a0c174_48 e = result check_86e101a0c174_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86e101a0c174_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86e101a0c174_48.response = .yes :=
  triggered_iff check_86e101a0c174_48 e
example : tests check_86e101a0c174_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第五十二条（节选）　对未按照国家和本市有关规定为教职工缴纳失业、养老、医疗、工伤、生育等相应的社会保险费用的，由人力资源和社会保障行政部门依法予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_34d0618c519f_52 : Rule :=
  ⟨"对未按照国家和本市有关规定为教职工缴纳失业、养老、医疗、工伤、生育等相应的社会保险费用的", "由人力资源和社会保障行政部门依法予以处理", .assignment⟩
theorem rule_34d0618c519f_52 (e : Evidence) :
    applyRule check_34d0618c519f_52 e = result check_34d0618c519f_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34d0618c519f_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34d0618c519f_52.response = .yes :=
  triggered_iff check_34d0618c519f_52 e
example : tests check_34d0618c519f_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第十五条（节选）　刑事案件的犯罪嫌疑人、被告人因经济困难或者其他原因没有委托辩护人的，本人及其近亲属可以向法律援助机构申请法律援助。
分句明示条件·完整前件与可选分支
-/
def check_8a4910fa2c92_15 : Rule :=
  ⟨"刑事案件的犯罪嫌疑人、被告人因经济困难或者其他原因没有委托辩护人的", "本人及其近亲属可以向法律援助机构申请法律援助", .option⟩
theorem rule_8a4910fa2c92_15 (e : Evidence) :
    applyRule check_8a4910fa2c92_15 e = result check_8a4910fa2c92_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8a4910fa2c92_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8a4910fa2c92_15.response = .yes :=
  triggered_iff check_8a4910fa2c92_15 e
example : tests check_8a4910fa2c92_15 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议，或者向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_cdf1fbc5e57d_42 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依法申请行政复议，或者向人民法院起诉", .option⟩
theorem rule_cdf1fbc5e57d_42 (e : Evidence) :
    applyRule check_cdf1fbc5e57d_42 e = result check_cdf1fbc5e57d_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cdf1fbc5e57d_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cdf1fbc5e57d_42.response = .yes :=
  triggered_iff check_cdf1fbc5e57d_42 e
example : tests check_cdf1fbc5e57d_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十一条（节选）　公民有工作或者就学单位的，由其所在单位组织献血。
分句明示条件·完整前件与指定办理分支
-/
def check_56e5d664e1ad_11 : Rule :=
  ⟨"公民有工作或者就学单位的", "由其所在单位组织献血", .assignment⟩
theorem rule_56e5d664e1ad_11 (e : Evidence) :
    applyRule check_56e5d664e1ad_11 e = result check_56e5d664e1ad_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56e5d664e1ad_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56e5d664e1ad_11.response = .yes :=
  triggered_iff check_56e5d664e1ad_11 e
example : tests check_56e5d664e1ad_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五十一条（节选）　自然人、法人和非法人组织因知识产权违法行为受到行政处罚后，五年内重复实施同类违法行为的，知识产权管理部门应当对其依法从重处罚。
分句明示条件·完整前件与应办分支
-/
def check_9845eba9a994_51 : Rule :=
  ⟨"自然人、法人和非法人组织因知识产权违法行为受到行政处罚后，五年内重复实施同类违法行为的", "知识产权管理部门应当对其依法从重处罚", .duty⟩
theorem rule_9845eba9a994_51 (e : Evidence) :
    applyRule check_9845eba9a994_51 e = result check_9845eba9a994_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9845eba9a994_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9845eba9a994_51.response = .yes :=
  triggered_iff check_9845eba9a994_51 e
example : tests check_9845eba9a994_51 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十七条（节选）　违反本办法规定受到行政处罚的，由相关部门按照国家和本市规定，将相关信息纳入信用信息共享平台，依法实施联合惩戒。
分句明示条件·完整前件与指定办理分支
-/
def check_65f63c8970f6_27 : Rule :=
  ⟨"违反本办法规定受到行政处罚的", "由相关部门按照国家和本市规定，将相关信息纳入信用信息共享平台，依法实施联合惩戒", .assignment⟩
theorem rule_65f63c8970f6_27 (e : Evidence) :
    applyRule check_65f63c8970f6_27 e = result check_65f63c8970f6_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65f63c8970f6_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65f63c8970f6_27.response = .yes :=
  triggered_iff check_65f63c8970f6_27 e
example : tests check_65f63c8970f6_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十二条（节选）　经公安机关确认为见义勇为人员的，由市和区人民政府给予通报嘉奖、颁发奖金或者其他奖励。
分句明示条件·完整前件与指定办理分支
-/
def check_43572fc1f7f1_12 : Rule :=
  ⟨"经公安机关确认为见义勇为人员的", "由市和区人民政府给予通报嘉奖、颁发奖金或者其他奖励", .assignment⟩
theorem rule_43572fc1f7f1_12 (e : Evidence) :
    applyRule check_43572fc1f7f1_12 e = result check_43572fc1f7f1_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43572fc1f7f1_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43572fc1f7f1_12.response = .yes :=
  triggered_iff check_43572fc1f7f1_12 e
example : tests check_43572fc1f7f1_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可以按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_7a93d9ae69e7_44 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以按照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者向人民法院起诉", .option⟩
theorem rule_7a93d9ae69e7_44 (e : Evidence) :
    applyRule check_7a93d9ae69e7_44 e = result check_7a93d9ae69e7_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a93d9ae69e7_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a93d9ae69e7_44.response = .yes :=
  triggered_iff check_7a93d9ae69e7_44 e
example : tests check_7a93d9ae69e7_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第六十六条（节选）　发生道路交通事故后未按照规定撤离现场妨碍道路通行的，由公安机关交通管理部门责令当事人撤离现场；
分句明示条件·完整前件与指定办理分支
-/
def check_a97898b6f428_66 : Rule :=
  ⟨"发生道路交通事故后未按照规定撤离现场妨碍道路通行的", "由公安机关交通管理部门责令当事人撤离现场", .assignment⟩
theorem rule_a97898b6f428_66 (e : Evidence) :
    applyRule check_a97898b6f428_66 e = result check_a97898b6f428_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a97898b6f428_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a97898b6f428_66.response = .yes :=
  triggered_iff check_a97898b6f428_66 e
example : tests check_a97898b6f428_66 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第七条（节选）　举报的违法行为经查证属实的，按照国家和本市有关规定给予举报人奖励。
分句明示条件·完整前件与适用依据分支
-/
def check_898ca07b41fa_7 : Rule :=
  ⟨"举报的违法行为经查证属实的", "按照国家和本市有关规定给予举报人奖励", .referral⟩
theorem rule_898ca07b41fa_7 (e : Evidence) :
    applyRule check_898ca07b41fa_7 e = result check_898ca07b41fa_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_898ca07b41fa_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_898ca07b41fa_7.response = .yes :=
  triggered_iff check_898ca07b41fa_7 e
example : tests check_898ca07b41fa_7 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第五十条（节选）　对传统医药、传统工艺美术等的保护，其他法律、行政法规另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_15cc1f10c5cf_50 : Rule :=
  ⟨"对传统医药、传统工艺美术等的保护，其他法律、行政法规另有规定的", "依照其规定执行", .referral⟩
theorem rule_15cc1f10c5cf_50 (e : Evidence) :
    applyRule check_15cc1f10c5cf_50 e = result check_15cc1f10c5cf_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_15cc1f10c5cf_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_15cc1f10c5cf_50.response = .yes :=
  triggered_iff check_15cc1f10c5cf_50 e
example : tests check_15cc1f10c5cf_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第三十二条（节选）　经调查认定为校园欺凌的，对实施校园欺凌的学生，学校应当责令其向被欺凌学生赔礼道歉。
分句明示条件·完整前件与应办分支
-/
def check_7c815777aa26_32 : Rule :=
  ⟨"经调查认定为校园欺凌的", "对实施校园欺凌的学生，学校应当责令其向被欺凌学生赔礼道歉", .duty⟩
theorem rule_7c815777aa26_32 (e : Evidence) :
    applyRule check_7c815777aa26_32 e = result check_7c815777aa26_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c815777aa26_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c815777aa26_32.response = .yes :=
  triggered_iff check_7c815777aa26_32 e
example : tests check_7c815777aa26_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第四十条（节选）　学校负责人和教职工有以下情形之一的，由有关主管部门依法给予处分；
分句明示条件·完整前件与指定办理分支
-/
def check_7c815777aa26_40 : Rule :=
  ⟨"学校负责人和教职工有以下情形之一的", "由有关主管部门依法给予处分", .assignment⟩
theorem rule_7c815777aa26_40 (e : Evidence) :
    applyRule check_7c815777aa26_40 e = result check_7c815777aa26_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c815777aa26_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c815777aa26_40.response = .yes :=
  triggered_iff check_7c815777aa26_40 e
example : tests check_7c815777aa26_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第三十六条（节选）　未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定对其进行专门矫治教育。
分句明示条件·完整前件与可选分支
-/
def check_7748fcb17c58_36 : Rule :=
  ⟨"未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的", "经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定对其进行专门矫治教育", .option⟩
theorem rule_7748fcb17c58_36 (e : Evidence) :
    applyRule check_7748fcb17c58_36 e = result check_7748fcb17c58_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7748fcb17c58_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7748fcb17c58_36.response = .yes :=
  triggered_iff check_7748fcb17c58_36 e
example : tests check_7748fcb17c58_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
