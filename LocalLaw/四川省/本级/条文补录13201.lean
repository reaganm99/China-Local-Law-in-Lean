import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第五十条（节选）　违反本实施办法规定的行为，《中华人民共和国农村土地承包法》等有关法律、法规已有法律责任规定的，从其规定。
完整前件与适用依据分支
-/
def check_80fe59cdfa5f_50 : Rule :=
  ⟨"违反本实施办法规定的行为，《中华人民共和国农村土地承包法》等有关法律、法规已有法律责任规定的", "从其规定", .referral⟩
theorem rule_80fe59cdfa5f_50 (e : Evidence) :
    applyRule check_80fe59cdfa5f_50 e = result check_80fe59cdfa5f_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80fe59cdfa5f_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80fe59cdfa5f_50.response = .yes :=
  triggered_iff check_80fe59cdfa5f_50 e
example : tests check_80fe59cdfa5f_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第二十九条（节选）　建设项目、劳务服务和材料购置属于政府采购的，按照政府采购相关法律法规执行。
完整前件与适用依据分支
-/
def check_9c84d3cee64d_29 : Rule :=
  ⟨"建设项目、劳务服务和材料购置属于政府采购的", "按照政府采购相关法律法规执行", .referral⟩
theorem rule_9c84d3cee64d_29 (e : Evidence) :
    applyRule check_9c84d3cee64d_29 e = result check_9c84d3cee64d_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c84d3cee64d_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c84d3cee64d_29.response = .yes :=
  triggered_iff check_9c84d3cee64d_29 e
example : tests check_9c84d3cee64d_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十八条（节选）　街道办事处依法履行相关土地管理职责的，适用本实施办法关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_151546df6503_78 : Rule :=
  ⟨"街道办事处依法履行相关土地管理职责的", "适用本实施办法关于乡镇人民政府的规定", .referral⟩
theorem rule_151546df6503_78 (e : Evidence) :
    applyRule check_151546df6503_78 e = result check_151546df6503_78.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_151546df6503_78.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_151546df6503_78.response = .yes :=
  triggered_iff check_151546df6503_78 e
example : tests check_151546df6503_78 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五十八条（节选）　工会对违反工会法和本实施办法规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
完整前件与行权分支
-/
def check_77dc3832dd4d_58 : Rule :=
  ⟨"工会对违反工会法和本实施办法规定侵犯其合法权益的", "有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼", .right⟩
theorem rule_77dc3832dd4d_58 (e : Evidence) :
    applyRule check_77dc3832dd4d_58 e = result check_77dc3832dd4d_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77dc3832dd4d_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77dc3832dd4d_58.response = .yes :=
  triggered_iff check_77dc3832dd4d_58 e
example : tests check_77dc3832dd4d_58 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二十八条（节选）　登记失业的残疾人，灵活就业后申报就业并缴纳社会保险费的，按规定给予社会保险补贴。
完整前件与适用依据分支
-/
def check_37f5db8a9828_28 : Rule :=
  ⟨"登记失业的残疾人，灵活就业后申报就业并缴纳社会保险费的", "按规定给予社会保险补贴", .referral⟩
theorem rule_37f5db8a9828_28 (e : Evidence) :
    applyRule check_37f5db8a9828_28 e = result check_37f5db8a9828_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_37f5db8a9828_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_37f5db8a9828_28.response = .yes :=
  triggered_iff check_37f5db8a9828_28 e
example : tests check_37f5db8a9828_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第四十条（节选）　对违反本实施办法规定的行为，《中华人民共和国节约能源法》以及有关法律、行政法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_085d916a94dc_40 : Rule :=
  ⟨"对违反本实施办法规定的行为，《中华人民共和国节约能源法》以及有关法律、行政法规已有规定的", "从其规定", .referral⟩
theorem rule_085d916a94dc_40 (e : Evidence) :
    applyRule check_085d916a94dc_40 e = result check_085d916a94dc_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_085d916a94dc_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_085d916a94dc_40.response = .yes :=
  triggered_iff check_085d916a94dc_40 e
example : tests check_085d916a94dc_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十五条（节选）　省人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查认为设区的市、自治州人民政府制定的规章同宪法、法律、行政法规和本省的地方性法规相抵触，或者存在其他合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向主任会议提出建议，交由省人民政府或者设区的市、自治州人民代表大会常务委员会依法处理。
完整前件与应办分支
-/
def check_1760ab9b4aa8_75 : Rule :=
  ⟨"省人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查认为设区的市、自治州人民政府制定的规章同宪法、法律、行政法规和本省的地方性法规相抵触，或者存在其他合法性问题需要修改或者废止，而制定机关不予修改或者废止的", "应当向主任会议提出建议，交由省人民政府或者设区的市、自治州人民代表大会常务委员会依法处理", .duty⟩
theorem rule_1760ab9b4aa8_75 (e : Evidence) :
    applyRule check_1760ab9b4aa8_75 e = result check_1760ab9b4aa8_75.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1760ab9b4aa8_75.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1760ab9b4aa8_75.response = .yes :=
  triggered_iff check_1760ab9b4aa8_75 e
example : tests check_1760ab9b4aa8_75 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十条（节选）　由省人民代表大会常务委员会任命的其他国家机关工作人员，在省人民代表大会换届后继续担任原职务的，不再提请省人民代表大会常务委员会重新任命。
完整前件与排除分支
-/
def check_18882679a19f_10 : Rule :=
  ⟨"由省人民代表大会常务委员会任命的其他国家机关工作人员，在省人民代表大会换届后继续担任原职务的", "不再提请省人民代表大会常务委员会重新任命", .exclusion⟩
theorem rule_18882679a19f_10 (e : Evidence) :
    applyRule check_18882679a19f_10 e = result check_18882679a19f_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18882679a19f_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18882679a19f_10.response = .yes :=
  triggered_iff check_18882679a19f_10 e
example : tests check_18882679a19f_10 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十九条（节选）　本省地方性法规对相关议案提交时间另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_ccd1be703674_19 : Rule :=
  ⟨"本省地方性法规对相关议案提交时间另有规定的", "从其规定", .referral⟩
theorem rule_ccd1be703674_19 (e : Evidence) :
    applyRule check_ccd1be703674_19 e = result check_ccd1be703674_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ccd1be703674_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ccd1be703674_19.response = .yes :=
  triggered_iff check_ccd1be703674_19 e
example : tests check_ccd1be703674_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第七十三条（节选）　有关国家机关组成人员在省人民代表大会会议期间辞职或者被罢免的，适用本规则第七十二条规定的公布程序。
完整前件与适用依据分支
-/
def check_9e9f764b8b56_73 : Rule :=
  ⟨"有关国家机关组成人员在省人民代表大会会议期间辞职或者被罢免的", "适用本规则第七十二条规定的公布程序", .referral⟩
theorem rule_9e9f764b8b56_73 (e : Evidence) :
    applyRule check_9e9f764b8b56_73 e = result check_9e9f764b8b56_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e9f764b8b56_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e9f764b8b56_73.response = .yes :=
  triggered_iff check_9e9f764b8b56_73 e
example : tests check_9e9f764b8b56_73 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第四十八条（节选）　传统村落保护范围内涉及文物、历史建筑、非物质文化遗产和历史文化名村保护的，依照相关法律法规执行。
完整前件与适用依据分支
-/
def check_2faf9ab3acd2_48 : Rule :=
  ⟨"传统村落保护范围内涉及文物、历史建筑、非物质文化遗产和历史文化名村保护的", "依照相关法律法规执行", .referral⟩
theorem rule_2faf9ab3acd2_48 (e : Evidence) :
    applyRule check_2faf9ab3acd2_48 e = result check_2faf9ab3acd2_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2faf9ab3acd2_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2faf9ab3acd2_48.response = .yes :=
  triggered_iff check_2faf9ab3acd2_48 e
example : tests check_2faf9ab3acd2_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第四十八条（节选）　农村集体经济组织理事会成员、监事会成员及经营管理人员有以上行为之一的，县级以上地方人民政府农业农村主管部门和乡镇人民政府（街道办事处）可以向农村集体经济组织提出暂停职务或者予以罢免的建议。
完整前件与可选分支
-/
def check_54a20cbc41e7_48 : Rule :=
  ⟨"农村集体经济组织理事会成员、监事会成员及经营管理人员有以上行为之一的", "县级以上地方人民政府农业农村主管部门和乡镇人民政府（街道办事处）可以向农村集体经济组织提出暂停职务或者予以罢免的建议", .option⟩
theorem rule_54a20cbc41e7_48 (e : Evidence) :
    applyRule check_54a20cbc41e7_48 e = result check_54a20cbc41e7_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54a20cbc41e7_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54a20cbc41e7_48.response = .yes :=
  triggered_iff check_54a20cbc41e7_48 e
example : tests check_54a20cbc41e7_48 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第二十三条（节选）　用人单位和就业中介服务机构违反其他劳动和社会保障法律、法规规定的，依照有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_30f10677ce82_23 : Rule :=
  ⟨"用人单位和就业中介服务机构违反其他劳动和社会保障法律、法规规定的", "依照有关法律、法规的规定处理", .referral⟩
theorem rule_30f10677ce82_23 (e : Evidence) :
    applyRule check_30f10677ce82_23 e = result check_30f10677ce82_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30f10677ce82_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30f10677ce82_23.response = .yes :=
  triggered_iff check_30f10677ce82_23 e
example : tests check_30f10677ce82_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第二十六条（节选）　夫妻双方原户籍所在地均在本省的华侨，在中国境内生育的，适用国家及本省的生育规定。
完整前件与适用依据分支
-/
def check_3b792411e3e0_26 : Rule :=
  ⟨"夫妻双方原户籍所在地均在本省的华侨，在中国境内生育的", "适用国家及本省的生育规定", .referral⟩
theorem rule_3b792411e3e0_26 (e : Evidence) :
    applyRule check_3b792411e3e0_26 e = result check_3b792411e3e0_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b792411e3e0_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b792411e3e0_26.response = .yes :=
  triggered_iff check_3b792411e3e0_26 e
example : tests check_3b792411e3e0_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十七条（节选）　在诉讼活动之外，需要委托司法鉴定机构、司法鉴定人对本条例第三条规定事项进行鉴定的，参照本条例执行。
完整前件与适用依据分支
-/
def check_7268988f6dfc_57 : Rule :=
  ⟨"在诉讼活动之外，需要委托司法鉴定机构、司法鉴定人对本条例第三条规定事项进行鉴定的", "参照本条例执行", .referral⟩
theorem rule_7268988f6dfc_57 (e : Evidence) :
    applyRule check_7268988f6dfc_57 e = result check_7268988f6dfc_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7268988f6dfc_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7268988f6dfc_57.response = .yes :=
  triggered_iff check_7268988f6dfc_57 e
example : tests check_7268988f6dfc_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二条（节选）　防洪法律、行政法规对洪水引发的崩塌、滑坡、泥石流的防治有规定的，从其规定。
完整前件与适用依据分支
-/
def check_8e7ec063d542_2 : Rule :=
  ⟨"防洪法律、行政法规对洪水引发的崩塌、滑坡、泥石流的防治有规定的", "从其规定", .referral⟩
theorem rule_8e7ec063d542_2 (e : Evidence) :
    applyRule check_8e7ec063d542_2 e = result check_8e7ec063d542_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e7ec063d542_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e7ec063d542_2.response = .yes :=
  triggered_iff check_8e7ec063d542_2 e
example : tests check_8e7ec063d542_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第二十七条（节选）　失业人员在享受失业保险待遇期间死亡的，由失业保险经办机构向其家属一次性发给其10个月失业保险金标准的丧葬补助金和10个月失业保险金标准的抚恤金，以及死亡当月尚未领取的失业保险金。
完整前件与指定办理分支
-/
def check_de1a15ab58c6_27 : Rule :=
  ⟨"失业人员在享受失业保险待遇期间死亡的", "由失业保险经办机构向其家属一次性发给其10个月失业保险金标准的丧葬补助金和10个月失业保险金标准的抚恤金，以及死亡当月尚未领取的失业保险金", .assignment⟩
theorem rule_de1a15ab58c6_27 (e : Evidence) :
    applyRule check_de1a15ab58c6_27 e = result check_de1a15ab58c6_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de1a15ab58c6_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de1a15ab58c6_27.response = .yes :=
  triggered_iff check_de1a15ab58c6_27 e
example : tests check_de1a15ab58c6_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第三十条（节选）　失业人员跨省迁移的，按国家有关规定办理。
完整前件与适用依据分支
-/
def check_de1a15ab58c6_30 : Rule :=
  ⟨"失业人员跨省迁移的", "按国家有关规定办理", .referral⟩
theorem rule_de1a15ab58c6_30 (e : Evidence) :
    applyRule check_de1a15ab58c6_30 e = result check_de1a15ab58c6_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de1a15ab58c6_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de1a15ab58c6_30.response = .yes :=
  triggered_iff check_de1a15ab58c6_30 e
example : tests check_de1a15ab58c6_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第七十七条（节选）　国家工作人员在宗教事务管理工作中有滥用职权、玩忽职守、徇私舞弊等行为的，由有权机关依法给予处理。
完整前件与指定办理分支
-/
def check_41b71eea06fb_77 : Rule :=
  ⟨"国家工作人员在宗教事务管理工作中有滥用职权、玩忽职守、徇私舞弊等行为的", "由有权机关依法给予处理", .assignment⟩
theorem rule_41b71eea06fb_77 (e : Evidence) :
    applyRule check_41b71eea06fb_77 e = result check_41b71eea06fb_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41b71eea06fb_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41b71eea06fb_77.response = .yes :=
  triggered_iff check_41b71eea06fb_77 e
example : tests check_41b71eea06fb_77 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第五十八条（节选）　违反本条例规定，用人单位、职业中介机构、职业技能培训机构、职业技能鉴定机构或者个人骗取就业创业补助资金的，由人力资源社会保障行政部门、财政部门追回并按照有关规定处理。
完整前件与指定办理分支
-/
def check_d6911ad3f3a7_58 : Rule :=
  ⟨"违反本条例规定，用人单位、职业中介机构、职业技能培训机构、职业技能鉴定机构或者个人骗取就业创业补助资金的", "由人力资源社会保障行政部门、财政部门追回并按照有关规定处理", .assignment⟩
theorem rule_d6911ad3f3a7_58 (e : Evidence) :
    applyRule check_d6911ad3f3a7_58 e = result check_d6911ad3f3a7_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6911ad3f3a7_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6911ad3f3a7_58.response = .yes :=
  triggered_iff check_d6911ad3f3a7_58 e
example : tests check_d6911ad3f3a7_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第十八条（节选）　政务部门和财政资金保障运行的公共服务组织为依法履行职责或者提供公共服务需要的数据，不能通过共享方式获取的，经同级数据管理机构确认后可以通过采购获取。
完整前件与可选分支
-/
def check_183c35c39f87_18 : Rule :=
  ⟨"政务部门和财政资金保障运行的公共服务组织为依法履行职责或者提供公共服务需要的数据，不能通过共享方式获取的", "经同级数据管理机构确认后可以通过采购获取", .option⟩
theorem rule_183c35c39f87_18 (e : Evidence) :
    applyRule check_183c35c39f87_18 e = result check_183c35c39f87_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_183c35c39f87_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_183c35c39f87_18.response = .yes :=
  triggered_iff check_183c35c39f87_18 e
example : tests check_183c35c39f87_18 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四十三条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构、残疾儿童康复机构等对未成年人负有教育、培训、康复训练、监护救助等职责的机构或者社会组织，实施或者从事未成年人保护相关活动的，参照适用本章相应规定。
完整前件与适用依据分支
-/
def check_fc14fff78fca_43 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构、残疾儿童康复机构等对未成年人负有教育、培训、康复训练、监护救助等职责的机构或者社会组织，实施或者从事未成年人保护相关活动的", "参照适用本章相应规定", .referral⟩
theorem rule_fc14fff78fca_43 (e : Evidence) :
    applyRule check_fc14fff78fca_43 e = result check_fc14fff78fca_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc14fff78fca_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc14fff78fca_43.response = .yes :=
  triggered_iff check_fc14fff78fca_43 e
example : tests check_fc14fff78fca_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第二十三条（节选）　政府采购工程依法进行招标投标的，按照招标投标相关法律法规执行。
完整前件与适用依据分支
-/
def check_95d83ec817d1_23 : Rule :=
  ⟨"政府采购工程依法进行招标投标的", "按照招标投标相关法律法规执行", .referral⟩
theorem rule_95d83ec817d1_23 (e : Evidence) :
    applyRule check_95d83ec817d1_23 e = result check_95d83ec817d1_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95d83ec817d1_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95d83ec817d1_23.response = .yes :=
  triggered_iff check_95d83ec817d1_23 e
example : tests check_95d83ec817d1_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第十一条（节选）　森林公园按照自然保护地一般控制区管理，实行分区差别化管控，法律法规另有规定的，依照其规定管理。
完整前件与适用依据分支
-/
def check_ff6dbec764d2_11 : Rule :=
  ⟨"森林公园按照自然保护地一般控制区管理，实行分区差别化管控，法律法规另有规定的", "依照其规定管理", .referral⟩
theorem rule_ff6dbec764d2_11 (e : Evidence) :
    applyRule check_ff6dbec764d2_11 e = result check_ff6dbec764d2_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff6dbec764d2_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff6dbec764d2_11.response = .yes :=
  triggered_iff check_ff6dbec764d2_11 e
example : tests check_ff6dbec764d2_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二十四条（节选）　河道采砂涉及通航水域、通航安全等的，还应当到航务（海事）管理机构等部门依法办理相关手续后方可作业。
完整前件与应办分支
-/
def check_eed328498255_24 : Rule :=
  ⟨"河道采砂涉及通航水域、通航安全等的", "还应当到航务（海事）管理机构等部门依法办理相关手续后方可作业", .duty⟩
theorem rule_eed328498255_24 (e : Evidence) :
    applyRule check_eed328498255_24 e = result check_eed328498255_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eed328498255_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eed328498255_24.response = .yes :=
  triggered_iff check_eed328498255_24 e
example : tests check_eed328498255_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十九条（节选）　审计机关在审计或者专项审计调查中发现不属于本行政区管辖的单位违反国家规定的财政收支、财务收支行为的，应当向本级人民政府和上级审计机关报告。
完整前件与应办分支
-/
def check_1efee7485f97_29 : Rule :=
  ⟨"审计机关在审计或者专项审计调查中发现不属于本行政区管辖的单位违反国家规定的财政收支、财务收支行为的", "应当向本级人民政府和上级审计机关报告", .duty⟩
theorem rule_1efee7485f97_29 (e : Evidence) :
    applyRule check_1efee7485f97_29 e = result check_1efee7485f97_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1efee7485f97_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1efee7485f97_29.response = .yes :=
  triggered_iff check_1efee7485f97_29 e
example : tests check_1efee7485f97_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二十四条（节选）　在铁路线路两侧五百米范围内利用塑料薄膜、彩钢瓦、石棉瓦、树脂瓦、防尘网、地膜、铁皮等轻质材料建造生产生活设施或者广告牌（匾）的，其所有权人、使用人或者管理人应当采取安全措施，做好日常管护和后续清理及回收工作。
完整前件与应办分支
-/
def check_48c372b2187b_24 : Rule :=
  ⟨"在铁路线路两侧五百米范围内利用塑料薄膜、彩钢瓦、石棉瓦、树脂瓦、防尘网、地膜、铁皮等轻质材料建造生产生活设施或者广告牌（匾）的", "其所有权人、使用人或者管理人应当采取安全措施，做好日常管护和后续清理及回收工作", .duty⟩
theorem rule_48c372b2187b_24 (e : Evidence) :
    applyRule check_48c372b2187b_24 e = result check_48c372b2187b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48c372b2187b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48c372b2187b_24.response = .yes :=
  triggered_iff check_48c372b2187b_24 e
example : tests check_48c372b2187b_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第四十四条（节选）　负有阆中古城保护职责的行政机关及其工作人员不履行监督管理职责，发现违法行为不依法查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_0ee331bcb530_44 : Rule :=
  ⟨"负有阆中古城保护职责的行政机关及其工作人员不履行监督管理职责，发现违法行为不依法查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的", "由有权机关对直接负责的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_0ee331bcb530_44 (e : Evidence) :
    applyRule check_0ee331bcb530_44 e = result check_0ee331bcb530_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ee331bcb530_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ee331bcb530_44.response = .yes :=
  triggered_iff check_0ee331bcb530_44 e
example : tests check_0ee331bcb530_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第四十三条（节选）　违反集体合同的行为同时违反其他法律法规的，依照有关法律法规处理。
完整前件与适用依据分支
-/
def check_88b13df21348_43 : Rule :=
  ⟨"违反集体合同的行为同时违反其他法律法规的", "依照有关法律法规处理", .referral⟩
theorem rule_88b13df21348_43 (e : Evidence) :
    applyRule check_88b13df21348_43 e = result check_88b13df21348_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88b13df21348_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88b13df21348_43.response = .yes :=
  triggered_iff check_88b13df21348_43 e
example : tests check_88b13df21348_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第二条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律法规的有关规定。
完整前件与适用依据分支
-/
def check_250e377c926c_2 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律法规的有关规定", .referral⟩
theorem rule_250e377c926c_2 (e : Evidence) :
    applyRule check_250e377c926c_2 e = result check_250e377c926c_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_250e377c926c_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_250e377c926c_2.response = .yes :=
  triggered_iff check_250e377c926c_2 e
example : tests check_250e377c926c_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第六十七条（节选）　《中华人民共和国民族区域自治法》对自治州、自治县预算管理另有规定的，依照其规定进行审查监督。
完整前件与适用依据分支
-/
def check_d224da2c6165_67 : Rule :=
  ⟨"《中华人民共和国民族区域自治法》对自治州、自治县预算管理另有规定的", "依照其规定进行审查监督", .referral⟩
theorem rule_d224da2c6165_67 (e : Evidence) :
    applyRule check_d224da2c6165_67 e = result check_d224da2c6165_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d224da2c6165_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d224da2c6165_67.response = .yes :=
  triggered_iff check_d224da2c6165_67 e
example : tests check_d224da2c6165_67 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
