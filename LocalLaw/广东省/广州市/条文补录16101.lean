import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十七条（节选）　法律、行政法规对本条第一款规定事项的决策程序另有规定的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_d6ee9170b8fc_17 : Rule :=
  ⟨"法律、行政法规对本条第一款规定事项的决策程序另有规定的", "依照其规定", .referral⟩
theorem rule_d6ee9170b8fc_17 (e : Evidence) :
    applyRule check_d6ee9170b8fc_17 e = result check_d6ee9170b8fc_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6ee9170b8fc_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6ee9170b8fc_17.response = .yes :=
  triggered_iff check_d6ee9170b8fc_17 e
example : tests check_d6ee9170b8fc_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第六十二条（节选）　非公共汽车电车车辆进入公共汽车电车专用车道内行驶或者在公共汽车电车中途站范围内停放的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》等有关法律法规的规定予以行政处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_ac70a1a9a5c4_62 : Rule :=
  ⟨"非公共汽车电车车辆进入公共汽车电车专用车道内行驶或者在公共汽车电车中途站范围内停放的", "由公安机关交通管理部门依照《中华人民共和国道路交通安全法》等有关法律法规的规定予以行政处罚", .assignment⟩
theorem rule_ac70a1a9a5c4_62 (e : Evidence) :
    applyRule check_ac70a1a9a5c4_62 e = result check_ac70a1a9a5c4_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ac70a1a9a5c4_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ac70a1a9a5c4_62.response = .yes :=
  triggered_iff check_ac70a1a9a5c4_62 e
example : tests check_ac70a1a9a5c4_62 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第五十九条（节选）　违反本条例，养犬人三年内被行政管理部门处罚累计达三次，或者被没收犬只、吊销《养犬登记证》的，自最后一次行政处罚作出之日起五年内公安机关不予办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_c559b71113f0_59 : Rule :=
  ⟨"违反本条例，养犬人三年内被行政管理部门处罚累计达三次，或者被没收犬只、吊销《养犬登记证》的", "自最后一次行政处罚作出之日起五年内公安机关不予办理养犬登记", .exclusion⟩
theorem rule_c559b71113f0_59 (e : Evidence) :
    applyRule check_c559b71113f0_59 e = result check_c559b71113f0_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c559b71113f0_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c559b71113f0_59.response = .yes :=
  triggered_iff check_c559b71113f0_59 e
example : tests check_c559b71113f0_59 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第四十六条（节选）　阻碍城市管理综合执法人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_cc21165aaf13_46 : Rule :=
  ⟨"阻碍城市管理综合执法人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚", .assignment⟩
theorem rule_cc21165aaf13_46 (e : Evidence) :
    applyRule check_cc21165aaf13_46 e = result check_cc21165aaf13_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc21165aaf13_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc21165aaf13_46.response = .yes :=
  triggered_iff check_cc21165aaf13_46 e
example : tests check_cc21165aaf13_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三十七条（节选）　违反本条例第十条第二款规定，未经宗教事务部门审查同意或者未在民政部门登记，擅自以宗教团体名义开展活动的，由宗教事务部门、民政部门等依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_e73e734fcea9_37 : Rule :=
  ⟨"违反本条例第十条第二款规定，未经宗教事务部门审查同意或者未在民政部门登记，擅自以宗教团体名义开展活动的", "由宗教事务部门、民政部门等依法处理", .assignment⟩
theorem rule_e73e734fcea9_37 (e : Evidence) :
    applyRule check_e73e734fcea9_37 e = result check_e73e734fcea9_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e73e734fcea9_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e73e734fcea9_37.response = .yes :=
  triggered_iff check_e73e734fcea9_37 e
example : tests check_e73e734fcea9_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第四十二条（节选）　数据交易场所违反本条例第十七条第二款规定，不予配合日常监管工作的，由市数据主管部门责令改正，并由有权机关对责任人员依法给予处理。
分句明示条件·完整前件与指定办理分支
-/
def check_97846c2bffa8_42 : Rule :=
  ⟨"数据交易场所违反本条例第十七条第二款规定，不予配合日常监管工作的", "由市数据主管部门责令改正，并由有权机关对责任人员依法给予处理", .assignment⟩
theorem rule_97846c2bffa8_42 (e : Evidence) :
    applyRule check_97846c2bffa8_42 e = result check_97846c2bffa8_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97846c2bffa8_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97846c2bffa8_42.response = .yes :=
  triggered_iff check_97846c2bffa8_42 e
example : tests check_97846c2bffa8_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第六十七条（节选）　为旅游者提供服务的经营者，在提供饮食、住宿、交通、游览、购物等服务时，违反食品安全、治安管理、公路运输管理、水路运输管理、产品质量管理等法律、法规的，由相关行政管理部门依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_f7b9a5611aae_67 : Rule :=
  ⟨"为旅游者提供服务的经营者，在提供饮食、住宿、交通、游览、购物等服务时，违反食品安全、治安管理、公路运输管理、水路运输管理、产品质量管理等法律、法规的", "由相关行政管理部门依法处理", .assignment⟩
theorem rule_f7b9a5611aae_67 (e : Evidence) :
    applyRule check_f7b9a5611aae_67 e = result check_f7b9a5611aae_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7b9a5611aae_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7b9a5611aae_67.response = .yes :=
  triggered_iff check_f7b9a5611aae_67 e
example : tests check_f7b9a5611aae_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三十三条（节选）　智能网联汽车发生道路交通安全违法行为，属于驾驶人或者随车安全员操作责任的，由公安机关交通管理部门依法对驾驶人或者随车安全员进行处理；
分句明示条件·完整前件与指定办理分支
-/
def check_892ede9c75cb_33 : Rule :=
  ⟨"智能网联汽车发生道路交通安全违法行为，属于驾驶人或者随车安全员操作责任的", "由公安机关交通管理部门依法对驾驶人或者随车安全员进行处理", .assignment⟩
theorem rule_892ede9c75cb_33 (e : Evidence) :
    applyRule check_892ede9c75cb_33 e = result check_892ede9c75cb_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_892ede9c75cb_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_892ede9c75cb_33.response = .yes :=
  triggered_iff check_892ede9c75cb_33 e
example : tests check_892ede9c75cb_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十八条（节选）　未成年人的父母或者其他监护人违反本规定第四十五条、第四十六条、第四十七条、第四十八条、第五十一条的规定，不依法履行监护职责，或者侵害未成年人合法权益的，由其所在单位或者居民委员会、村民委员会予以劝诫、制止；
分句明示条件·完整前件与指定办理分支
-/
def check_d166b0c88325_58 : Rule :=
  ⟨"未成年人的父母或者其他监护人违反本规定第四十五条、第四十六条、第四十七条、第四十八条、第五十一条的规定，不依法履行监护职责，或者侵害未成年人合法权益的", "由其所在单位或者居民委员会、村民委员会予以劝诫、制止", .assignment⟩
theorem rule_d166b0c88325_58 (e : Evidence) :
    applyRule check_d166b0c88325_58 e = result check_d166b0c88325_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d166b0c88325_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d166b0c88325_58.response = .yes :=
  triggered_iff check_d166b0c88325_58 e
example : tests check_d166b0c88325_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第八条（节选）　在本市初次登记上牌和申请迁入本市的机动车，不符合本市执行的新的机动车污染物排放标准的，公安机关不予登记。
分句明示条件·完整前件与排除分支
-/
def check_a1515c96c81a_8 : Rule :=
  ⟨"在本市初次登记上牌和申请迁入本市的机动车，不符合本市执行的新的机动车污染物排放标准的", "公安机关不予登记", .exclusion⟩
theorem rule_a1515c96c81a_8 (e : Evidence) :
    applyRule check_a1515c96c81a_8 e = result check_a1515c96c81a_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1515c96c81a_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1515c96c81a_8.response = .yes :=
  triggered_iff check_a1515c96c81a_8 e
example : tests check_a1515c96c81a_8 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十八条（节选）　围攻殴打执法人员，阻挠执法人员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚条例》予以处罚；
分句明示条件·完整前件与指定办理分支
-/
def check_32b2fa54186e_28 : Rule :=
  ⟨"围攻殴打执法人员，阻挠执法人员依法执行公务的", "由公安机关依照《中华人民共和国治安管理处罚条例》予以处罚", .assignment⟩
theorem rule_32b2fa54186e_28 (e : Evidence) :
    applyRule check_32b2fa54186e_28 e = result check_32b2fa54186e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32b2fa54186e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32b2fa54186e_28.response = .yes :=
  triggered_iff check_32b2fa54186e_28 e
example : tests check_32b2fa54186e_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第六十三条（节选）　违反本条例第四十条规定，未对畜禽养殖场的畜禽尸体、粪便、废水进行无害化处理，未实现污水达标排放的，由生态环境、农业农村行政管理部门依照《中华人民共和国水污染防治法》等有关法律、法规的规定进行查处；
分句明示条件·完整前件与指定办理分支
-/
def check_d74ff28c1361_63 : Rule :=
  ⟨"违反本条例第四十条规定，未对畜禽养殖场的畜禽尸体、粪便、废水进行无害化处理，未实现污水达标排放的", "由生态环境、农业农村行政管理部门依照《中华人民共和国水污染防治法》等有关法律、法规的规定进行查处", .assignment⟩
theorem rule_d74ff28c1361_63 (e : Evidence) :
    applyRule check_d74ff28c1361_63 e = result check_d74ff28c1361_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d74ff28c1361_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d74ff28c1361_63.response = .yes :=
  triggered_iff check_d74ff28c1361_63 e
example : tests check_d74ff28c1361_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十九条（节选）　建筑物未实行物业管理或者未明确统一管理人的，由镇人民政府、街道办事处组织协调其所有人、使用人、管理人做好共有部分的消防安全管理工作。
分句明示条件·完整前件与指定办理分支
-/
def check_6ed59a425910_19 : Rule :=
  ⟨"建筑物未实行物业管理或者未明确统一管理人的", "由镇人民政府、街道办事处组织协调其所有人、使用人、管理人做好共有部分的消防安全管理工作", .assignment⟩
theorem rule_6ed59a425910_19 (e : Evidence) :
    applyRule check_6ed59a425910_19 e = result check_6ed59a425910_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ed59a425910_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ed59a425910_19.response = .yes :=
  triggered_iff check_6ed59a425910_19 e
example : tests check_6ed59a425910_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第五十一条（节选）　在海珠湿地内举办大型群众性活动的，应当征得海珠湿地管理机构同意后，依法向公安机关申请办理大型群众性活动安全许可。
分句明示条件·完整前件与应办分支
-/
def check_67d15eb20b3b_51 : Rule :=
  ⟨"在海珠湿地内举办大型群众性活动的", "应当征得海珠湿地管理机构同意后，依法向公安机关申请办理大型群众性活动安全许可", .duty⟩
theorem rule_67d15eb20b3b_51 (e : Evidence) :
    applyRule check_67d15eb20b3b_51 e = result check_67d15eb20b3b_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67d15eb20b3b_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67d15eb20b3b_51.response = .yes :=
  triggered_iff check_67d15eb20b3b_51 e
example : tests check_67d15eb20b3b_51 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第八十九条（节选）　高等学校、科研机构等事业单位以及国有企业推进科技成果转化，没有达到预期效果或者因成果转化后续价值发生变化造成损失，负有责任的领导人员和直接责任人员已经履行勤勉尽责义务，未牟取非法利益，决策和实施程序符合规定的，不纳入高等学校、科研机构等事业单位以及国有企业国有资产对外投资保值增值考核范围，免责办理亏损资产核销手续。
分句明示条件·完整前件与排除分支
-/
def check_ff3556877d73_89 : Rule :=
  ⟨"高等学校、科研机构等事业单位以及国有企业推进科技成果转化，没有达到预期效果或者因成果转化后续价值发生变化造成损失，负有责任的领导人员和直接责任人员已经履行勤勉尽责义务，未牟取非法利益，决策和实施程序符合规定的", "不纳入高等学校、科研机构等事业单位以及国有企业国有资产对外投资保值增值考核范围，免责办理亏损资产核销手续", .exclusion⟩
theorem rule_ff3556877d73_89 (e : Evidence) :
    applyRule check_ff3556877d73_89 e = result check_ff3556877d73_89.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff3556877d73_89.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff3556877d73_89.response = .yes :=
  triggered_iff check_ff3556877d73_89 e
example : tests check_ff3556877d73_89 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第二条（节选）　土地、河道、公路、林地、绿地、消防、文物保护等方面的法律、法规另有规定的，依照其规定查处。
分句明示条件·完整前件与适用依据分支
-/
def check_a4f4e0273283_2 : Rule :=
  ⟨"土地、河道、公路、林地、绿地、消防、文物保护等方面的法律、法规另有规定的", "依照其规定查处", .referral⟩
theorem rule_a4f4e0273283_2 (e : Evidence) :
    applyRule check_a4f4e0273283_2 e = result check_a4f4e0273283_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4f4e0273283_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4f4e0273283_2.response = .yes :=
  triggered_iff check_a4f4e0273283_2 e
example : tests check_a4f4e0273283_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第六条（节选）　在重大的节日、庆祝、庆典活动中需要燃放烟花的，由主办单位向本市公安局申报，经审查后，报本市人民政府决定并发出通告，在指定的时间、地点燃放。
分句明示条件·完整前件与指定办理分支
-/
def check_3476dca8e565_6 : Rule :=
  ⟨"在重大的节日、庆祝、庆典活动中需要燃放烟花的", "由主办单位向本市公安局申报，经审查后，报本市人民政府决定并发出通告，在指定的时间、地点燃放", .assignment⟩
theorem rule_3476dca8e565_6 (e : Evidence) :
    applyRule check_3476dca8e565_6 e = result check_3476dca8e565_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3476dca8e565_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3476dca8e565_6.response = .yes :=
  triggered_iff check_3476dca8e565_6 e
example : tests check_3476dca8e565_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第十四条（节选）　当事人对行政处罚决定不服的，可按照《中华人民共和国行政复议法》、《中华人民共和国行政诉讼法》申请复议或者向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_3476dca8e565_14 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可按照《中华人民共和国行政复议法》、《中华人民共和国行政诉讼法》申请复议或者向人民法院提起诉讼", .option⟩
theorem rule_3476dca8e565_14 (e : Evidence) :
    applyRule check_3476dca8e565_14 e = result check_3476dca8e565_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3476dca8e565_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3476dca8e565_14.response = .yes :=
  triggered_iff check_3476dca8e565_14 e
example : tests check_3476dca8e565_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第二十七条（节选）　残疾人的配偶或者直系亲属符合本规定第二十三条规定条件且需要共用一辆残疾人机动轮椅车的，由市公安机关交通管理部门凭市残疾人联合会证明核发载明车辆所有人以及一位其他使用人的行驶证。
分句明示条件·完整前件与指定办理分支
-/
def check_670724c0a563_27 : Rule :=
  ⟨"残疾人的配偶或者直系亲属符合本规定第二十三条规定条件且需要共用一辆残疾人机动轮椅车的", "由市公安机关交通管理部门凭市残疾人联合会证明核发载明车辆所有人以及一位其他使用人的行驶证", .assignment⟩
theorem rule_670724c0a563_27 (e : Evidence) :
    applyRule check_670724c0a563_27 e = result check_670724c0a563_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_670724c0a563_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_670724c0a563_27.response = .yes :=
  triggered_iff check_670724c0a563_27 e
example : tests check_670724c0a563_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
