import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第四十三条（节选）　依照本条例没收的物品，属于可能危及人体健康和人身、财产安全的产品的，应当由作出行政处罚的机关监督销毁，所需费用由当事人承担。
分句明示条件·完整前件与应办分支
-/
def check_1987789056d3_43 : Rule :=
  ⟨"依照本条例没收的物品，属于可能危及人体健康和人身、财产安全的产品的", "应当由作出行政处罚的机关监督销毁，所需费用由当事人承担", .duty⟩
theorem rule_1987789056d3_43 (e : Evidence) :
    applyRule check_1987789056d3_43 e = result check_1987789056d3_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1987789056d3_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1987789056d3_43.response = .yes :=
  triggered_iff check_1987789056d3_43 e
example : tests check_1987789056d3_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第二十八条（节选）　辅警因工负伤、死亡或者患职业病的，按照《工伤保险条例》等规定享受相关待遇。
分句明示条件·完整前件与适用依据分支
-/
def check_27ae4f0e088d_28 : Rule :=
  ⟨"辅警因工负伤、死亡或者患职业病的", "按照《工伤保险条例》等规定享受相关待遇", .referral⟩
theorem rule_27ae4f0e088d_28 (e : Evidence) :
    applyRule check_27ae4f0e088d_28 e = result check_27ae4f0e088d_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27ae4f0e088d_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27ae4f0e088d_28.response = .yes :=
  triggered_iff check_27ae4f0e088d_28 e
example : tests check_27ae4f0e088d_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第二十二条（节选）　合作社章程规定的终止事由发生或者被依法解散的，合作社应当成立清算小组，对其资产、债权和债务进行清算。
分句明示条件·完整前件与应办分支
-/
def check_8f538e7242cf_22 : Rule :=
  ⟨"合作社章程规定的终止事由发生或者被依法解散的", "合作社应当成立清算小组，对其资产、债权和债务进行清算", .duty⟩
theorem rule_8f538e7242cf_22 (e : Evidence) :
    applyRule check_8f538e7242cf_22 e = result check_8f538e7242cf_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f538e7242cf_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f538e7242cf_22.response = .yes :=
  triggered_iff check_8f538e7242cf_22 e
example : tests check_8f538e7242cf_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第四十九条（节选）　定点医药机构违反本条例规定被解除服务协议的，医疗保障经办机构应当将医药机构及其负有直接责任人员的信息报送同级医疗保障主管部门。
分句明示条件·完整前件与应办分支
-/
def check_52971fd3a364_49 : Rule :=
  ⟨"定点医药机构违反本条例规定被解除服务协议的", "医疗保障经办机构应当将医药机构及其负有直接责任人员的信息报送同级医疗保障主管部门", .duty⟩
theorem rule_52971fd3a364_49 (e : Evidence) :
    applyRule check_52971fd3a364_49 e = result check_52971fd3a364_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52971fd3a364_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52971fd3a364_49.response = .yes :=
  triggered_iff check_52971fd3a364_49 e
example : tests check_52971fd3a364_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第五十四条（节选）　医药企业违反本条例第四十二条规定，提供虚假材料获取挂网资格，或者无正当理由拒绝定点医疗机构在线采购，或者供应药品、医用耗材的价格低于平台挂网价格且未及时向平台申报下调挂网价格的，由省医疗保障主管部门根据其违规情形取消医药企业或者其产品在平台的挂牌资格。
分句明示条件·完整前件与指定办理分支
-/
def check_52971fd3a364_54 : Rule :=
  ⟨"医药企业违反本条例第四十二条规定，提供虚假材料获取挂网资格，或者无正当理由拒绝定点医疗机构在线采购，或者供应药品、医用耗材的价格低于平台挂网价格且未及时向平台申报下调挂网价格的", "由省医疗保障主管部门根据其违规情形取消医药企业或者其产品在平台的挂牌资格", .assignment⟩
theorem rule_52971fd3a364_54 (e : Evidence) :
    applyRule check_52971fd3a364_54 e = result check_52971fd3a364_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52971fd3a364_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52971fd3a364_54.response = .yes :=
  triggered_iff check_52971fd3a364_54 e
example : tests check_52971fd3a364_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十五条（节选）　按照规定参加基本医疗保险的华侨，回国期间就医的，按照国家和省有关规定享受医疗保险待遇。
分句明示条件·完整前件与适用依据分支
-/
def check_eeb3a9097f59_25 : Rule :=
  ⟨"按照规定参加基本医疗保险的华侨，回国期间就医的", "按照国家和省有关规定享受医疗保险待遇", .referral⟩
theorem rule_eeb3a9097f59_25 (e : Evidence) :
    applyRule check_eeb3a9097f59_25 e = result check_eeb3a9097f59_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eeb3a9097f59_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eeb3a9097f59_25.response = .yes :=
  triggered_iff check_eeb3a9097f59_25 e
example : tests check_eeb3a9097f59_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第十二条（节选）　行政执法部门查缉的案件或者联合执法查缉的案件，涉嫌构成走私违法犯罪的，由海关、海警或者公安机关依法查处；
分句明示条件·完整前件与指定办理分支
-/
def check_c5e39e511937_12 : Rule :=
  ⟨"行政执法部门查缉的案件或者联合执法查缉的案件，涉嫌构成走私违法犯罪的", "由海关、海警或者公安机关依法查处", .assignment⟩
theorem rule_c5e39e511937_12 (e : Evidence) :
    applyRule check_c5e39e511937_12 e = result check_c5e39e511937_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c5e39e511937_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c5e39e511937_12.response = .yes :=
  triggered_iff check_c5e39e511937_12 e
example : tests check_c5e39e511937_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第三十六条（节选）　被征收人、公房承租人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定、腾退决定规定的期限内又不搬迁、腾退的，由设区的市、县（市、区）人民政府依法申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_384a6841e707_36 : Rule :=
  ⟨"被征收人、公房承租人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定、腾退决定规定的期限内又不搬迁、腾退的", "由设区的市、县（市、区）人民政府依法申请人民法院强制执行", .assignment⟩
theorem rule_384a6841e707_36 (e : Evidence) :
    applyRule check_384a6841e707_36 e = result check_384a6841e707_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_384a6841e707_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_384a6841e707_36.response = .yes :=
  triggered_iff check_384a6841e707_36 e
example : tests check_384a6841e707_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十九条（节选）　各级人民政府、土地管理部门及其工作人员，在土地管理活动中违法行使职权，侵犯公民、法人和其他组织合法权益的，应及时纠正；
分句明示条件·完整前件与应办分支
-/
def check_148161758c79_39 : Rule :=
  ⟨"各级人民政府、土地管理部门及其工作人员，在土地管理活动中违法行使职权，侵犯公民、法人和其他组织合法权益的", "应及时纠正", .duty⟩
theorem rule_148161758c79_39 (e : Evidence) :
    applyRule check_148161758c79_39 e = result check_148161758c79_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_148161758c79_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_148161758c79_39.response = .yes :=
  triggered_iff check_148161758c79_39 e
example : tests check_148161758c79_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第三十二条（节选）　城镇社区范围内因历史原因未经产权登记的房屋及其附属设施拟用于配置公共服务设施的，由街道办事处、镇人民政府提请县（市、区）人民政府组织住房城乡建设、自然资源等部门进行调查，查明相关房屋及其附属设施的历史使用情况、权属来源等，依法补办产权登记手续。
分句明示条件·完整前件与指定办理分支
-/
def check_a369c3f6ba6e_32 : Rule :=
  ⟨"城镇社区范围内因历史原因未经产权登记的房屋及其附属设施拟用于配置公共服务设施的", "由街道办事处、镇人民政府提请县（市、区）人民政府组织住房城乡建设、自然资源等部门进行调查，查明相关房屋及其附属设施的历史使用情况、权属来源等，依法补办产权登记手续", .assignment⟩
theorem rule_a369c3f6ba6e_32 (e : Evidence) :
    applyRule check_a369c3f6ba6e_32 e = result check_a369c3f6ba6e_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a369c3f6ba6e_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a369c3f6ba6e_32.response = .yes :=
  triggered_iff check_a369c3f6ba6e_32 e
example : tests check_a369c3f6ba6e_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第十六条（节选）　没有上月缴费数额的，根据该单位的相应行业、职工人数等有关情况，按照规定确定应缴数额。
分句明示条件·完整前件与适用依据分支
-/
def check_42b2993ab379_16 : Rule :=
  ⟨"没有上月缴费数额的", "根据该单位的相应行业、职工人数等有关情况，按照规定确定应缴数额", .referral⟩
theorem rule_42b2993ab379_16 (e : Evidence) :
    applyRule check_42b2993ab379_16 e = result check_42b2993ab379_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42b2993ab379_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42b2993ab379_16.response = .yes :=
  triggered_iff check_42b2993ab379_16 e
example : tests check_42b2993ab379_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第四十条（节选）　因用人单位不按照规定参加失业保险、不按照规定缴纳失业保险费等原因，造成失业人员不能按照规定领取失业保险金的，用人单位应当按照其失业保险金损失的二倍给予赔偿；
分句明示条件·完整前件与应办分支
-/
def check_42b2993ab379_40 : Rule :=
  ⟨"因用人单位不按照规定参加失业保险、不按照规定缴纳失业保险费等原因，造成失业人员不能按照规定领取失业保险金的", "用人单位应当按照其失业保险金损失的二倍给予赔偿", .duty⟩
theorem rule_42b2993ab379_40 (e : Evidence) :
    applyRule check_42b2993ab379_40 e = result check_42b2993ab379_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42b2993ab379_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42b2993ab379_40.response = .yes :=
  triggered_iff check_42b2993ab379_40 e
example : tests check_42b2993ab379_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第三十六条（节选）　剽窃他人成果或者以其他欺骗手段取得荣誉称号的，由授予单位取消其荣誉称号，并由所在单位给予处分。
分句明示条件·完整前件与指定办理分支
-/
def check_f05d2daff2d5_36 : Rule :=
  ⟨"剽窃他人成果或者以其他欺骗手段取得荣誉称号的", "由授予单位取消其荣誉称号，并由所在单位给予处分", .assignment⟩
theorem rule_f05d2daff2d5_36 (e : Evidence) :
    applyRule check_f05d2daff2d5_36 e = result check_f05d2daff2d5_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f05d2daff2d5_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f05d2daff2d5_36.response = .yes :=
  triggered_iff check_f05d2daff2d5_36 e
example : tests check_f05d2daff2d5_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第二十七条（节选）　国家机关、社会团体、企业事业单位和村（居）民委员会未按照本办法的规定开展献血动员、组织工作的，由卫生健康主管部门给予通报批评。
分句明示条件·完整前件与指定办理分支
-/
def check_652dc64df345_27 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和村（居）民委员会未按照本办法的规定开展献血动员、组织工作的", "由卫生健康主管部门给予通报批评", .assignment⟩
theorem rule_652dc64df345_27 (e : Evidence) :
    applyRule check_652dc64df345_27 e = result check_652dc64df345_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_652dc64df345_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_652dc64df345_27.response = .yes :=
  triggered_iff check_652dc64df345_27 e
example : tests check_652dc64df345_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第六十一条（节选）　交通事故中受害人人身伤亡的丧葬费用、部分或者全部抢救费用超出第三者责任强制保险责任限额，或者发生交通事故的机动车未参加第三者责任强制保险，或者发生交通事故后机动车驾驶人逃逸的，由公安机关交通管理部门通知道路交通事故社会救助基金管理机构先行垫付，道路交通事故社会救助基金管理机构有权向赔偿义务人追偿。
分句明示条件·完整前件与行权分支
-/
def check_8466f6c8c5a3_61 : Rule :=
  ⟨"交通事故中受害人人身伤亡的丧葬费用、部分或者全部抢救费用超出第三者责任强制保险责任限额，或者发生交通事故的机动车未参加第三者责任强制保险，或者发生交通事故后机动车驾驶人逃逸的", "由公安机关交通管理部门通知道路交通事故社会救助基金管理机构先行垫付，道路交通事故社会救助基金管理机构有权向赔偿义务人追偿", .right⟩
theorem rule_8466f6c8c5a3_61 (e : Evidence) :
    applyRule check_8466f6c8c5a3_61 e = result check_8466f6c8c5a3_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8466f6c8c5a3_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8466f6c8c5a3_61.response = .yes :=
  triggered_iff check_8466f6c8c5a3_61 e
example : tests check_8466f6c8c5a3_61 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第六十四条（节选）　车辆在道路以外通行时发生的事故，公安机关交通管理部门接到报案的，参照道路交通安全法、道路交通安全法实施条例和本办法的规定处理。
分句明示条件·完整前件与适用依据分支
-/
def check_8466f6c8c5a3_64 : Rule :=
  ⟨"车辆在道路以外通行时发生的事故，公安机关交通管理部门接到报案的", "参照道路交通安全法、道路交通安全法实施条例和本办法的规定处理", .referral⟩
theorem rule_8466f6c8c5a3_64 (e : Evidence) :
    applyRule check_8466f6c8c5a3_64 e = result check_8466f6c8c5a3_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8466f6c8c5a3_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8466f6c8c5a3_64.response = .yes :=
  triggered_iff check_8466f6c8c5a3_64 e
example : tests check_8466f6c8c5a3_64 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第八十四条（节选）　未取得机动车驾驶证驾驶机动车造成交通事故构成犯罪的，自法院判决生效之日起，两年内不得申请机动车驾驶证。
分句明示条件·完整前件与禁止分支
-/
def check_8466f6c8c5a3_84 : Rule :=
  ⟨"未取得机动车驾驶证驾驶机动车造成交通事故构成犯罪的", "自法院判决生效之日起，两年内不得申请机动车驾驶证", .ban⟩
theorem rule_8466f6c8c5a3_84 (e : Evidence) :
    applyRule check_8466f6c8c5a3_84 e = result check_8466f6c8c5a3_84.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8466f6c8c5a3_84.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8466f6c8c5a3_84.response = .yes :=
  triggered_iff check_8466f6c8c5a3_84 e
example : tests check_8466f6c8c5a3_84 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三十六条（节选）　用人单位因破产等原因，无法按月支付一级至四级工伤职工、因工死亡职工供养亲属的工伤保险待遇，但工伤职工、供养亲属仍要求按月支付的，由用人单位向市、县社会保险经办机构一次性缴纳相当于尚未支付待遇总额的工伤保险费，并由工伤保险基金按月支付。
分句明示条件·完整前件与指定办理分支
-/
def check_01e6c2befb13_36 : Rule :=
  ⟨"用人单位因破产等原因，无法按月支付一级至四级工伤职工、因工死亡职工供养亲属的工伤保险待遇，但工伤职工、供养亲属仍要求按月支付的", "由用人单位向市、县社会保险经办机构一次性缴纳相当于尚未支付待遇总额的工伤保险费，并由工伤保险基金按月支付", .assignment⟩
theorem rule_01e6c2befb13_36 (e : Evidence) :
    applyRule check_01e6c2befb13_36 e = result check_01e6c2befb13_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01e6c2befb13_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01e6c2befb13_36.response = .yes :=
  triggered_iff check_01e6c2befb13_36 e
example : tests check_01e6c2befb13_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十一条（节选）　施工中确需修改设计文件的，应由业主签署意见，经设计承包商同意并修改。
分句明示条件·完整前件与应办分支
-/
def check_8ef5f872e704_21 : Rule :=
  ⟨"施工中确需修改设计文件的", "应由业主签署意见，经设计承包商同意并修改", .duty⟩
theorem rule_8ef5f872e704_21 (e : Evidence) :
    applyRule check_8ef5f872e704_21 e = result check_8ef5f872e704_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ef5f872e704_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ef5f872e704_21.response = .yes :=
  triggered_iff check_8ef5f872e704_21 e
example : tests check_8ef5f872e704_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第四十条（节选）　机关、公用企业或其他依法具有独占地位的单位，限定他人购买其指定的经营者的建筑材料、设备、构配件的，按《反不正当竞争法》的有关规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_8ef5f872e704_40 : Rule :=
  ⟨"机关、公用企业或其他依法具有独占地位的单位，限定他人购买其指定的经营者的建筑材料、设备、构配件的", "按《反不正当竞争法》的有关规定处罚", .referral⟩
theorem rule_8ef5f872e704_40 (e : Evidence) :
    applyRule check_8ef5f872e704_40 e = result check_8ef5f872e704_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ef5f872e704_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ef5f872e704_40.response = .yes :=
  triggered_iff check_8ef5f872e704_40 e
example : tests check_8ef5f872e704_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第四十三条（节选）　各级人民政府未完成征兵工作任务的，由其上一级人民政府给予通报批评，并对主管负责人依法给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_639556777e20_43 : Rule :=
  ⟨"各级人民政府未完成征兵工作任务的", "由其上一级人民政府给予通报批评，并对主管负责人依法给予行政处分", .assignment⟩
theorem rule_639556777e20_43 (e : Evidence) :
    applyRule check_639556777e20_43 e = result check_639556777e20_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_639556777e20_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_639556777e20_43.response = .yes :=
  triggered_iff check_639556777e20_43 e
example : tests check_639556777e20_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第四十五条（节选）　市场监督管理、应急管理、公安、民政、教育、文化旅游等部门明知作为生产经营或者公益事业场所的房屋为危险房屋，仍办理相关证照或者登记、备案手续的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
分句明示条件·完整前件与指定办理分支
-/
def check_3386188d33d6_45 : Rule :=
  ⟨"市场监督管理、应急管理、公安、民政、教育、文化旅游等部门明知作为生产经营或者公益事业场所的房屋为危险房屋，仍办理相关证照或者登记、备案手续的", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_3386188d33d6_45 (e : Evidence) :
    applyRule check_3386188d33d6_45 e = result check_3386188d33d6_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3386188d33d6_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3386188d33d6_45.response = .yes :=
  triggered_iff check_3386188d33d6_45 e
example : tests check_3386188d33d6_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第八条（节选）　水利工程建设涉及项目选址、土地（水域）使用、环境保护、移民安置等管理活动的，按照城乡规划、土地（水域）、环境保护、移民安置、地质灾害防治等有关法律、法规的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_5235ea733c1f_8 : Rule :=
  ⟨"水利工程建设涉及项目选址、土地（水域）使用、环境保护、移民安置等管理活动的", "按照城乡规划、土地（水域）、环境保护、移民安置、地质灾害防治等有关法律、法规的规定执行", .referral⟩
theorem rule_5235ea733c1f_8 (e : Evidence) :
    applyRule check_5235ea733c1f_8 e = result check_5235ea733c1f_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5235ea733c1f_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5235ea733c1f_8.response = .yes :=
  triggered_iff check_5235ea733c1f_8 e
example : tests check_5235ea733c1f_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第三十九条（节选）　本条例实施前已经领取《浙江省居住证》和《浙江省临时居住证》的人员，符合本条例规定条件的，可以免费换领本条例规定的《浙江省居住证》。
分句明示条件·完整前件与可选分支
-/
def check_cd41d87a21bb_39 : Rule :=
  ⟨"本条例实施前已经领取《浙江省居住证》和《浙江省临时居住证》的人员，符合本条例规定条件的", "可以免费换领本条例规定的《浙江省居住证》", .option⟩
theorem rule_cd41d87a21bb_39 (e : Evidence) :
    applyRule check_cd41d87a21bb_39 e = result check_cd41d87a21bb_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd41d87a21bb_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd41d87a21bb_39.response = .yes :=
  triggered_iff check_cd41d87a21bb_39 e
example : tests check_cd41d87a21bb_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四十条（节选）　协商不成的，由县级以上人民政府决定。
分句明示条件·完整前件与指定办理分支
-/
def check_1ff1733f35b3_40 : Rule :=
  ⟨"协商不成的", "由县级以上人民政府决定", .assignment⟩
theorem rule_1ff1733f35b3_40 (e : Evidence) :
    applyRule check_1ff1733f35b3_40 e = result check_1ff1733f35b3_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ff1733f35b3_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ff1733f35b3_40.response = .yes :=
  triggered_iff check_1ff1733f35b3_40 e
example : tests check_1ff1733f35b3_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第五十四条（节选）　专利代理机构、专利代理师违反国务院《专利代理条例》规定，由省知识产权主管部门实施行政处罚的，省知识产权主管部门可以委托设区的市知识产权主管部门实施。
分句明示条件·完整前件与可选分支
-/
def check_d649c9985651_54 : Rule :=
  ⟨"专利代理机构、专利代理师违反国务院《专利代理条例》规定，由省知识产权主管部门实施行政处罚的", "省知识产权主管部门可以委托设区的市知识产权主管部门实施", .option⟩
theorem rule_d649c9985651_54 (e : Evidence) :
    applyRule check_d649c9985651_54 e = result check_d649c9985651_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d649c9985651_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d649c9985651_54.response = .yes :=
  triggered_iff check_d649c9985651_54 e
example : tests check_d649c9985651_54 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第五十八条（节选）　阻碍艾滋病防治工作人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_c27d52a2c860_58 : Rule :=
  ⟨"阻碍艾滋病防治工作人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .assignment⟩
theorem rule_c27d52a2c860_58 (e : Evidence) :
    applyRule check_c27d52a2c860_58 e = result check_c27d52a2c860_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c27d52a2c860_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c27d52a2c860_58.response = .yes :=
  triggered_iff check_c27d52a2c860_58 e
example : tests check_c27d52a2c860_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第二十九条（节选）　阻碍自然资源主管部门、其他有关部门、乡镇人民政府的工作人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_da4b94333363_29 : Rule :=
  ⟨"阻碍自然资源主管部门、其他有关部门、乡镇人民政府的工作人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .assignment⟩
theorem rule_da4b94333363_29 (e : Evidence) :
    applyRule check_da4b94333363_29 e = result check_da4b94333363_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da4b94333363_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da4b94333363_29.response = .yes :=
  triggered_iff check_da4b94333363_29 e
example : tests check_da4b94333363_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第二十四条（节选）　食品小作坊、小餐饮店、小食杂店在一年内累计两次受到责令停产停业处罚的，其业主及其他直接责任人员三年内不得从事食品生产经营活动。
分句明示条件·完整前件与禁止分支
-/
def check_e8f2963ffbec_24 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店在一年内累计两次受到责令停产停业处罚的", "其业主及其他直接责任人员三年内不得从事食品生产经营活动", .ban⟩
theorem rule_e8f2963ffbec_24 (e : Evidence) :
    applyRule check_e8f2963ffbec_24 e = result check_e8f2963ffbec_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8f2963ffbec_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8f2963ffbec_24.response = .yes :=
  triggered_iff check_e8f2963ffbec_24 e
example : tests check_e8f2963ffbec_24 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
