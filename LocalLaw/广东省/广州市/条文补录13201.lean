import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四十三条（节选）　在符合规划、不改变用途的前提下，企业在工业用地、仓储用地上对工矿厂房、仓储用房进行改建、扩建和利用地下空间，提高容积率、建筑密度的，不再增收新增工业、仓储用途建筑面积的土地价款。
完整前件与排除分支
-/
def check_0b518ae15e59_43 : Rule :=
  ⟨"在符合规划、不改变用途的前提下，企业在工业用地、仓储用地上对工矿厂房、仓储用房进行改建、扩建和利用地下空间，提高容积率、建筑密度的", "不再增收新增工业、仓储用途建筑面积的土地价款", .exclusion⟩
theorem rule_0b518ae15e59_43 (e : Evidence) :
    applyRule check_0b518ae15e59_43 e = result check_0b518ae15e59_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b518ae15e59_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b518ae15e59_43.response = .yes :=
  triggered_iff check_0b518ae15e59_43 e
example : tests check_0b518ae15e59_43 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第十三条（节选）　在适飞空域开展低空飞行活动依法无需提出飞行活动申请的，应当在市级低空飞行综合管理服务平台报备实名登记信息，确保民用无人驾驶航空器全过程实时向市级低空飞行综合管理服务平台报送飞行活动信息和动态数据。
完整前件与应办分支
-/
def check_565ba11932a5_13 : Rule :=
  ⟨"在适飞空域开展低空飞行活动依法无需提出飞行活动申请的", "应当在市级低空飞行综合管理服务平台报备实名登记信息，确保民用无人驾驶航空器全过程实时向市级低空飞行综合管理服务平台报送飞行活动信息和动态数据", .duty⟩
theorem rule_565ba11932a5_13 (e : Evidence) :
    applyRule check_565ba11932a5_13 e = result check_565ba11932a5_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_565ba11932a5_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_565ba11932a5_13.response = .yes :=
  triggered_iff check_565ba11932a5_13 e
example : tests check_565ba11932a5_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第四十条（节选）　宗教团体、宗教院校、宗教活动场所违反本条例第三十条第二款规定，未按时向宗教事务部门报告财务状况、收支情况和接受、使用捐赠情况的，依照有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_e73e734fcea9_40 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所违反本条例第三十条第二款规定，未按时向宗教事务部门报告财务状况、收支情况和接受、使用捐赠情况的", "依照有关法律、法规的规定处理", .referral⟩
theorem rule_e73e734fcea9_40 (e : Evidence) :
    applyRule check_e73e734fcea9_40 e = result check_e73e734fcea9_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e73e734fcea9_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e73e734fcea9_40.response = .yes :=
  triggered_iff check_e73e734fcea9_40 e
example : tests check_e73e734fcea9_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第六十条（节选）　（二）违反本规定第五十五条规定，单位和个人损坏或者擅自拆除、关闭或者闲置环境卫生设施的，依照《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等相关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_96bfb17d468d_60 : Rule :=
  ⟨"（二）违反本规定第五十五条规定，单位和个人损坏或者擅自拆除、关闭或者闲置环境卫生设施的", "依照《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等相关法律、法规的规定处理", .referral⟩
theorem rule_96bfb17d468d_60 (e : Evidence) :
    applyRule check_96bfb17d468d_60 e = result check_96bfb17d468d_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96bfb17d468d_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96bfb17d468d_60.response = .yes :=
  triggered_iff check_96bfb17d468d_60 e
example : tests check_96bfb17d468d_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第三十五条（节选）　慈善组织及其直接负责的主管人员和其他直接责任人员违反本条例开展慈善活动的，依照《中华人民共和国慈善法》有关规定处理。
完整前件与适用依据分支
-/
def check_c057acaf272e_35 : Rule :=
  ⟨"慈善组织及其直接负责的主管人员和其他直接责任人员违反本条例开展慈善活动的", "依照《中华人民共和国慈善法》有关规定处理", .referral⟩
theorem rule_c057acaf272e_35 (e : Evidence) :
    applyRule check_c057acaf272e_35 e = result check_c057acaf272e_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c057acaf272e_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c057acaf272e_35.response = .yes :=
  triggered_iff check_c057acaf272e_35 e
example : tests check_c057acaf272e_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十四条（节选）　未成年人保护委员会的工作人员未依照本规定第九条、第三十九条的规定履行保护未成年人合法权益的职责的，由监察机关对直接负责的主管人员和直接责任人员依法给予处分。
完整前件与指定办理分支
-/
def check_d166b0c88325_54 : Rule :=
  ⟨"未成年人保护委员会的工作人员未依照本规定第九条、第三十九条的规定履行保护未成年人合法权益的职责的", "由监察机关对直接负责的主管人员和直接责任人员依法给予处分", .assignment⟩
theorem rule_d166b0c88325_54 (e : Evidence) :
    applyRule check_d166b0c88325_54 e = result check_d166b0c88325_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d166b0c88325_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d166b0c88325_54.response = .yes :=
  triggered_iff check_d166b0c88325_54 e
example : tests check_d166b0c88325_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第七条（节选）　侨居国外的中国公民和香港特别行政区居民，澳门、台湾同胞以及外国人在本市死亡，其亲属要求将遗体运往境外或者特别行政区的，按国家有关规定办理。
完整前件与适用依据分支
-/
def check_32b2fa54186e_7 : Rule :=
  ⟨"侨居国外的中国公民和香港特别行政区居民，澳门、台湾同胞以及外国人在本市死亡，其亲属要求将遗体运往境外或者特别行政区的", "按国家有关规定办理", .referral⟩
theorem rule_32b2fa54186e_7 (e : Evidence) :
    applyRule check_32b2fa54186e_7 e = result check_32b2fa54186e_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32b2fa54186e_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32b2fa54186e_7.response = .yes :=
  triggered_iff check_32b2fa54186e_7 e
example : tests check_32b2fa54186e_7 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第五十六条（节选）　违反本条例第二十五条规定的，依照《中华人民共和国大气污染防治法》《中华人民共和国水污染防治法》《排污许可管理条例》《广东省环境保护条例》等法律、法规有关规定处理。
完整前件与适用依据分支
-/
def check_369481497de3_56 : Rule :=
  ⟨"违反本条例第二十五条规定的", "依照《中华人民共和国大气污染防治法》《中华人民共和国水污染防治法》《排污许可管理条例》《广东省环境保护条例》等法律、法规有关规定处理", .referral⟩
theorem rule_369481497de3_56 (e : Evidence) :
    applyRule check_369481497de3_56 e = result check_369481497de3_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_369481497de3_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_369481497de3_56.response = .yes :=
  triggered_iff check_369481497de3_56 e
example : tests check_369481497de3_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第五十三条（节选）　驾驶不符合强制性国家标准的电动自行车上道路行驶，车辆经依法鉴定为机动车的，适用法律法规关于驾驶机动车的相关规定处理。
完整前件与适用依据分支
-/
def check_4d4de3aad202_53 : Rule :=
  ⟨"驾驶不符合强制性国家标准的电动自行车上道路行驶，车辆经依法鉴定为机动车的", "适用法律法规关于驾驶机动车的相关规定处理", .referral⟩
theorem rule_4d4de3aad202_53 (e : Evidence) :
    applyRule check_4d4de3aad202_53 e = result check_4d4de3aad202_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d4de3aad202_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d4de3aad202_53.response = .yes :=
  triggered_iff check_4d4de3aad202_53 e
example : tests check_4d4de3aad202_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第九十条（节选）　法律、行政法规和本省地方性法规对免责和从轻、减轻处理另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_ff3556877d73_90 : Rule :=
  ⟨"法律、行政法规和本省地方性法规对免责和从轻、减轻处理另有规定的", "从其规定", .referral⟩
theorem rule_ff3556877d73_90 (e : Evidence) :
    applyRule check_ff3556877d73_90 e = result check_ff3556877d73_90.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff3556877d73_90.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff3556877d73_90.response = .yes :=
  triggered_iff check_ff3556877d73_90 e
example : tests check_ff3556877d73_90 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第十八条（节选）　违法建设的建设单位、施工单位和监理单位的直接责任人和主管人员，属于监察对象的，查处机关应当及时向有权机关通报，并移交相关线索材料。
完整前件与应办分支
-/
def check_a4f4e0273283_18 : Rule :=
  ⟨"违法建设的建设单位、施工单位和监理单位的直接责任人和主管人员，属于监察对象的", "查处机关应当及时向有权机关通报，并移交相关线索材料", .duty⟩
theorem rule_a4f4e0273283_18 (e : Evidence) :
    applyRule check_a4f4e0273283_18 e = result check_a4f4e0273283_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4f4e0273283_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4f4e0273283_18.response = .yes :=
  triggered_iff check_a4f4e0273283_18 e
example : tests check_a4f4e0273283_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第二十九条（节选）　由于邮政企业的责任造成给据邮件丢失、损毁、内件短少或邮政汇款被冒领的，按《中华人民共和国邮政法》的有关规定进行处理。
完整前件与适用依据分支
-/
def check_34af9452b85c_29 : Rule :=
  ⟨"由于邮政企业的责任造成给据邮件丢失、损毁、内件短少或邮政汇款被冒领的", "按《中华人民共和国邮政法》的有关规定进行处理", .referral⟩
theorem rule_34af9452b85c_29 (e : Evidence) :
    applyRule check_34af9452b85c_29 e = result check_34af9452b85c_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34af9452b85c_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34af9452b85c_29.response = .yes :=
  triggered_iff check_34af9452b85c_29 e
example : tests check_34af9452b85c_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第五十一条（节选）　国家标准规定电动三轮车属于非机动车的，参照本规定中的电动自行车处理。
完整前件与适用依据分支
-/
def check_670724c0a563_51 : Rule :=
  ⟨"国家标准规定电动三轮车属于非机动车的", "参照本规定中的电动自行车处理", .referral⟩
theorem rule_670724c0a563_51 (e : Evidence) :
    applyRule check_670724c0a563_51 e = result check_670724c0a563_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_670724c0a563_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_670724c0a563_51.response = .yes :=
  triggered_iff check_670724c0a563_51 e
example : tests check_670724c0a563_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
