import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第五十五条（节选）　违反本条例规定，中医养生保健机构提供医疗服务的，由县级以上人民政府中医药主管部门或者市场监督管理部门按照职责依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_76a53ed93c63_55 : Rule :=
  ⟨"违反本条例规定，中医养生保健机构提供医疗服务的", "由县级以上人民政府中医药主管部门或者市场监督管理部门按照职责依法查处", .assignment⟩
theorem rule_76a53ed93c63_55 (e : Evidence) :
    applyRule check_76a53ed93c63_55 e = result check_76a53ed93c63_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76a53ed93c63_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76a53ed93c63_55.response = .yes :=
  triggered_iff check_76a53ed93c63_55 e
example : tests check_76a53ed93c63_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第五条（节选）　法律、行政法规对产品质量的监督部门另有规定的，依照有关法律、行政法规的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_1b117e7da3da_5 : Rule :=
  ⟨"法律、行政法规对产品质量的监督部门另有规定的", "依照有关法律、行政法规的规定执行", .referral⟩
theorem rule_1b117e7da3da_5 (e : Evidence) :
    applyRule check_1b117e7da3da_5 e = result check_1b117e7da3da_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b117e7da3da_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b117e7da3da_5.response = .yes :=
  triggered_iff check_1b117e7da3da_5 e
example : tests check_1b117e7da3da_5 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十条（节选）　法律、行政法规对药品、食品卫生、特种设备、进出口商品等产品质量检验机构另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_1b117e7da3da_20 : Rule :=
  ⟨"法律、行政法规对药品、食品卫生、特种设备、进出口商品等产品质量检验机构另有规定的", "依照其规定执行", .referral⟩
theorem rule_1b117e7da3da_20 (e : Evidence) :
    applyRule check_1b117e7da3da_20 e = result check_1b117e7da3da_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b117e7da3da_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b117e7da3da_20.response = .yes :=
  triggered_iff check_1b117e7da3da_20 e
example : tests check_1b117e7da3da_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十二条（节选）　人才中介服务机构要求变更名称、场所、经营范围或者停业的，应当向原核发许可证的人力资源社会保障行政部门提出申请，依法办理变更或者注销手续。
分句明示条件·完整前件与应办分支
-/
def check_16809ba9a83b_12 : Rule :=
  ⟨"人才中介服务机构要求变更名称、场所、经营范围或者停业的", "应当向原核发许可证的人力资源社会保障行政部门提出申请，依法办理变更或者注销手续", .duty⟩
theorem rule_16809ba9a83b_12 (e : Evidence) :
    applyRule check_16809ba9a83b_12 e = result check_16809ba9a83b_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16809ba9a83b_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16809ba9a83b_12.response = .yes :=
  triggered_iff check_16809ba9a83b_12 e
example : tests check_16809ba9a83b_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第三十二条（节选）　社会团体、企业事业单位和其他组织及其工作人员在人才资源开发工作中侵害人才合法权益的，由人才工作主管部门或者其他行政主管部门给予通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_6375452b8989_32 : Rule :=
  ⟨"社会团体、企业事业单位和其他组织及其工作人员在人才资源开发工作中侵害人才合法权益的", "由人才工作主管部门或者其他行政主管部门给予通报批评", .assignment⟩
theorem rule_6375452b8989_32 (e : Evidence) :
    applyRule check_6375452b8989_32 e = result check_6375452b8989_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6375452b8989_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6375452b8989_32.response = .yes :=
  triggered_iff check_6375452b8989_32 e
example : tests check_6375452b8989_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第六条（节选）　代表建议、批评和意见涉及国家秘密的，在提出、交办、办理和答复过程中，代表和相关单位应当严格遵守相关法律法规以及有关保密制度规定，做好保密工作。
分句明示条件·完整前件与应办分支
-/
def check_8ced354526ef_6 : Rule :=
  ⟨"代表建议、批评和意见涉及国家秘密的", "在提出、交办、办理和答复过程中，代表和相关单位应当严格遵守相关法律法规以及有关保密制度规定，做好保密工作", .duty⟩
theorem rule_8ced354526ef_6 (e : Evidence) :
    applyRule check_8ced354526ef_6 e = result check_8ced354526ef_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ced354526ef_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ced354526ef_6.response = .yes :=
  triggered_iff check_8ced354526ef_6 e
example : tests check_8ced354526ef_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十九条（节选）　代表本人要求予以保密或者所提建议、批评和意见有可能使代表或者当事人受到打击、报复、要挟等行为侵害的，交办机构、承办单位及其工作人员应当保密。
分句明示条件·完整前件与应办分支
-/
def check_8ced354526ef_19 : Rule :=
  ⟨"代表本人要求予以保密或者所提建议、批评和意见有可能使代表或者当事人受到打击、报复、要挟等行为侵害的", "交办机构、承办单位及其工作人员应当保密", .duty⟩
theorem rule_8ced354526ef_19 (e : Evidence) :
    applyRule check_8ced354526ef_19 e = result check_8ced354526ef_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ced354526ef_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ced354526ef_19.response = .yes :=
  triggered_iff check_8ced354526ef_19 e
example : tests check_8ced354526ef_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第二条（节选）　列入自治区人民代表大会常务委员会（以下简称常委会）会议议程的地方性法规草案需要举行立法听证的，适用本条例。
分句明示条件·完整前件与适用依据分支
-/
def check_56df9d197ce4_2 : Rule :=
  ⟨"列入自治区人民代表大会常务委员会（以下简称常委会）会议议程的地方性法规草案需要举行立法听证的", "适用本条例", .referral⟩
theorem rule_56df9d197ce4_2 (e : Evidence) :
    applyRule check_56df9d197ce4_2 e = result check_56df9d197ce4_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56df9d197ce4_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56df9d197ce4_2.response = .yes :=
  triggered_iff check_56df9d197ce4_2 e
example : tests check_56df9d197ce4_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十九条（节选）　建设单位施工可能影响既有供热设施安全而未采取相应安全保护措施的，由供热主管部门责令限期改正，处以五千元以上一万元以下罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_99fc5d1f9424_59 : Rule :=
  ⟨"建设单位施工可能影响既有供热设施安全而未采取相应安全保护措施的", "由供热主管部门责令限期改正，处以五千元以上一万元以下罚款", .assignment⟩
theorem rule_99fc5d1f9424_59 (e : Evidence) :
    applyRule check_99fc5d1f9424_59 e = result check_99fc5d1f9424_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99fc5d1f9424_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99fc5d1f9424_59.response = .yes :=
  triggered_iff check_99fc5d1f9424_59 e
example : tests check_99fc5d1f9424_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十一条（节选）　公安机关面向优秀辅警招录人民警察的，按照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_d35b3c504bec_21 : Rule :=
  ⟨"公安机关面向优秀辅警招录人民警察的", "按照国家有关规定执行", .referral⟩
theorem rule_d35b3c504bec_21 (e : Evidence) :
    applyRule check_d35b3c504bec_21 e = result check_d35b3c504bec_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d35b3c504bec_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d35b3c504bec_21.response = .yes :=
  triggered_iff check_d35b3c504bec_21 e
example : tests check_d35b3c504bec_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十条（节选）　自然保护区内受保护的野生动物给周围群众造成人身伤害或者造成农作物破坏及其他损失的，由当地人民政府依法给予补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_e8e069265bd5_10 : Rule :=
  ⟨"自然保护区内受保护的野生动物给周围群众造成人身伤害或者造成农作物破坏及其他损失的", "由当地人民政府依法给予补偿", .assignment⟩
theorem rule_e8e069265bd5_10 (e : Evidence) :
    applyRule check_e8e069265bd5_10 e = result check_e8e069265bd5_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8e069265bd5_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8e069265bd5_10.response = .yes :=
  triggered_iff check_e8e069265bd5_10 e
example : tests check_e8e069265bd5_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第五十条（节选）　歧视、侮辱、虐待或者遗弃老年人以及其他侵犯老年人合法权益的，由有关单位给予批评教育；
分句明示条件·完整前件与指定办理分支
-/
def check_89febef5e369_50 : Rule :=
  ⟨"歧视、侮辱、虐待或者遗弃老年人以及其他侵犯老年人合法权益的", "由有关单位给予批评教育", .assignment⟩
theorem rule_89febef5e369_50 (e : Evidence) :
    applyRule check_89febef5e369_50 e = result check_89febef5e369_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89febef5e369_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89febef5e369_50.response = .yes :=
  triggered_iff check_89febef5e369_50 e
example : tests check_89febef5e369_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第三十九条（节选）　终止劳动合同的，按照国家和自治区有关规定给予经济补偿。
分句明示条件·完整前件与适用依据分支
-/
def check_99e644f36e45_39 : Rule :=
  ⟨"终止劳动合同的", "按照国家和自治区有关规定给予经济补偿", .referral⟩
theorem rule_99e644f36e45_39 (e : Evidence) :
    applyRule check_99e644f36e45_39 e = result check_99e644f36e45_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_39.response = .yes :=
  triggered_iff check_99e644f36e45_39 e
example : tests check_99e644f36e45_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十条（节选）　患职业病或者因工致残的劳动者的劳动合同解除或者终止的，按照国家和自治区有关工伤保险待遇的规定给予经济补偿金、医疗补助金和就业补助金。
分句明示条件·完整前件与适用依据分支
-/
def check_99e644f36e45_40 : Rule :=
  ⟨"患职业病或者因工致残的劳动者的劳动合同解除或者终止的", "按照国家和自治区有关工伤保险待遇的规定给予经济补偿金、医疗补助金和就业补助金", .referral⟩
theorem rule_99e644f36e45_40 (e : Evidence) :
    applyRule check_99e644f36e45_40 e = result check_99e644f36e45_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99e644f36e45_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99e644f36e45_40.response = .yes :=
  triggered_iff check_99e644f36e45_40 e
example : tests check_99e644f36e45_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十二条（节选）　经营者违反本条例第七条、第八条第一款规定的，由监督检查部门会同物价部门责令其限期改正，并根据情节处以一千元至二万元的罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_3d6bc906a97c_32 : Rule :=
  ⟨"经营者违反本条例第七条、第八条第一款规定的", "由监督检查部门会同物价部门责令其限期改正，并根据情节处以一千元至二万元的罚款", .assignment⟩
theorem rule_3d6bc906a97c_32 (e : Evidence) :
    applyRule check_3d6bc906a97c_32 e = result check_3d6bc906a97c_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d6bc906a97c_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d6bc906a97c_32.response = .yes :=
  triggered_iff check_3d6bc906a97c_32 e
example : tests check_3d6bc906a97c_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十三条（节选）　经营者违反本条例第九条规定，利用广告或者其他方法，对商品作引人误解的虚假宣传的，监督检查部门应当责令其停止违法行为，消除影响，并根据情节处以一万元至二十万元的罚款。
分句明示条件·完整前件与应办分支
-/
def check_3d6bc906a97c_33 : Rule :=
  ⟨"经营者违反本条例第九条规定，利用广告或者其他方法，对商品作引人误解的虚假宣传的", "监督检查部门应当责令其停止违法行为，消除影响，并根据情节处以一万元至二十万元的罚款", .duty⟩
theorem rule_3d6bc906a97c_33 (e : Evidence) :
    applyRule check_3d6bc906a97c_33 e = result check_3d6bc906a97c_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d6bc906a97c_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d6bc906a97c_33.response = .yes :=
  triggered_iff check_3d6bc906a97c_33 e
example : tests check_3d6bc906a97c_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十七条（节选）　违反本条例第十四条规定，侵犯商业秘密的，监督检查部门应当责令停止违法行为，可根据情节处以一万元至二十万元的罚款。
分句明示条件·完整前件与应办分支
-/
def check_3d6bc906a97c_37 : Rule :=
  ⟨"违反本条例第十四条规定，侵犯商业秘密的", "监督检查部门应当责令停止违法行为，可根据情节处以一万元至二十万元的罚款", .duty⟩
theorem rule_3d6bc906a97c_37 (e : Evidence) :
    applyRule check_3d6bc906a97c_37 e = result check_3d6bc906a97c_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d6bc906a97c_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d6bc906a97c_37.response = .yes :=
  triggered_iff check_3d6bc906a97c_37 e
example : tests check_3d6bc906a97c_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第九条（节选）　司法鉴定机构设立分支机构的，按照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_9325cd749710_9 : Rule :=
  ⟨"司法鉴定机构设立分支机构的", "按照国家有关规定执行", .referral⟩
theorem rule_9325cd749710_9 (e : Evidence) :
    applyRule check_9325cd749710_9 e = result check_9325cd749710_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9325cd749710_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9325cd749710_9.response = .yes :=
  triggered_iff check_9325cd749710_9 e
example : tests check_9325cd749710_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十条（节选）　备案审查工作机构、有关专门委员会、工作委员会经审查，认为规范性文件不存在本条例第三章第二节规定情形，但是存在可能造成理解歧义、执行不当等问题的，可以由备案审查工作机构向制定机关提出有关意见建议。
分句明示条件·完整前件与可选分支
-/
def check_3643bcdc3a72_40 : Rule :=
  ⟨"备案审查工作机构、有关专门委员会、工作委员会经审查，认为规范性文件不存在本条例第三章第二节规定情形，但是存在可能造成理解歧义、执行不当等问题的", "可以由备案审查工作机构向制定机关提出有关意见建议", .option⟩
theorem rule_3643bcdc3a72_40 (e : Evidence) :
    applyRule check_3643bcdc3a72_40 e = result check_3643bcdc3a72_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3643bcdc3a72_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3643bcdc3a72_40.response = .yes :=
  triggered_iff check_3643bcdc3a72_40 e
example : tests check_3643bcdc3a72_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十六条（节选）　国土空间规划组织编制机关委托不具有相应资质等级的单位编制国土空间规划的，由上级人民政府责令改正，通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_2621b1950e60_66 : Rule :=
  ⟨"国土空间规划组织编制机关委托不具有相应资质等级的单位编制国土空间规划的", "由上级人民政府责令改正，通报批评", .assignment⟩
theorem rule_2621b1950e60_66 (e : Evidence) :
    applyRule check_2621b1950e60_66 e = result check_2621b1950e60_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2621b1950e60_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2621b1950e60_66.response = .yes :=
  triggered_iff check_2621b1950e60_66 e
example : tests check_2621b1950e60_66 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十五条（节选）　违反本条例第二十一条第二款规定的，由父母或者其他监护人所在单位或者居住地的村民委员会、居民委员会予以劝诫、制止；
分句明示条件·完整前件与指定办理分支
-/
def check_16696bd43dac_55 : Rule :=
  ⟨"违反本条例第二十一条第二款规定的", "由父母或者其他监护人所在单位或者居住地的村民委员会、居民委员会予以劝诫、制止", .assignment⟩
theorem rule_16696bd43dac_55 (e : Evidence) :
    applyRule check_16696bd43dac_55 e = result check_16696bd43dac_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16696bd43dac_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16696bd43dac_55.response = .yes :=
  triggered_iff check_16696bd43dac_55 e
example : tests check_16696bd43dac_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第六十条（节选）　违反本条例第四十三条第一款规定的，由行为人所在单位或者上级主管部门、有关组织进行批评教育；
分句明示条件·完整前件与指定办理分支
-/
def check_16696bd43dac_60 : Rule :=
  ⟨"违反本条例第四十三条第一款规定的", "由行为人所在单位或者上级主管部门、有关组织进行批评教育", .assignment⟩
theorem rule_16696bd43dac_60 (e : Evidence) :
    applyRule check_16696bd43dac_60 e = result check_16696bd43dac_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16696bd43dac_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16696bd43dac_60.response = .yes :=
  triggered_iff check_16696bd43dac_60 e
example : tests check_16696bd43dac_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二条（节选）　法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_8f7023be3ad0_2 : Rule :=
  ⟨"法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的", "适用其规定", .referral⟩
theorem rule_8f7023be3ad0_2 (e : Evidence) :
    applyRule check_8f7023be3ad0_2 e = result check_8f7023be3ad0_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f7023be3ad0_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f7023be3ad0_2.response = .yes :=
  triggered_iff check_8f7023be3ad0_2 e
example : tests check_8f7023be3ad0_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第六十条（节选）　国家工作人员有第一款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
分句明示条件·完整前件与应办分支
-/
def check_da67b11b6fa3_60 : Rule :=
  ⟨"国家工作人员有第一款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_da67b11b6fa3_60 (e : Evidence) :
    applyRule check_da67b11b6fa3_60 e = result check_da67b11b6fa3_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da67b11b6fa3_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da67b11b6fa3_60.response = .yes :=
  triggered_iff check_da67b11b6fa3_60 e
example : tests check_da67b11b6fa3_60 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第五十条（节选）　违反本办法规定，任何组织和个人侵占工会经费和财产拒不返还的，工会可以向人民法院提起诉讼，要求返还，并赔偿损失。
分句明示条件·完整前件与可选分支
-/
def check_14a8966173ab_50 : Rule :=
  ⟨"违反本办法规定，任何组织和个人侵占工会经费和财产拒不返还的", "工会可以向人民法院提起诉讼，要求返还，并赔偿损失", .option⟩
theorem rule_14a8966173ab_50 (e : Evidence) :
    applyRule check_14a8966173ab_50 e = result check_14a8966173ab_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14a8966173ab_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14a8966173ab_50.response = .yes :=
  triggered_iff check_14a8966173ab_50 e
example : tests check_14a8966173ab_50 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第二十二条（节选）　侮辱、殴打教师的，由有关部门分别给予处分或者行政处罚；
分句明示条件·完整前件与指定办理分支
-/
def check_0b1039559448_22 : Rule :=
  ⟨"侮辱、殴打教师的", "由有关部门分别给予处分或者行政处罚", .assignment⟩
theorem rule_0b1039559448_22 (e : Evidence) :
    applyRule check_0b1039559448_22 e = result check_0b1039559448_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b1039559448_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b1039559448_22.response = .yes :=
  triggered_iff check_0b1039559448_22 e
example : tests check_0b1039559448_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第十条（节选）　法律、行政法规对地方标准的制定和发布另有规定的，依照法律、行政法规的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_f50ca03f939c_10 : Rule :=
  ⟨"法律、行政法规对地方标准的制定和发布另有规定的", "依照法律、行政法规的规定执行", .referral⟩
theorem rule_f50ca03f939c_10 (e : Evidence) :
    applyRule check_f50ca03f939c_10 e = result check_f50ca03f939c_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f50ca03f939c_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f50ca03f939c_10.response = .yes :=
  triggered_iff check_f50ca03f939c_10 e
example : tests check_f50ca03f939c_10 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十九条（节选）　因火灾扑救需要拆除或者破损建（构）筑物、使用养殖水源等，造成有关单位或者个人财产损失的，由火灾发生地县级人民政府依法给予补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_c603a37ff111_29 : Rule :=
  ⟨"因火灾扑救需要拆除或者破损建（构）筑物、使用养殖水源等，造成有关单位或者个人财产损失的", "由火灾发生地县级人民政府依法给予补偿", .assignment⟩
theorem rule_c603a37ff111_29 (e : Evidence) :
    applyRule check_c603a37ff111_29 e = result check_c603a37ff111_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c603a37ff111_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c603a37ff111_29.response = .yes :=
  triggered_iff check_c603a37ff111_29 e
example : tests check_c603a37ff111_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第四十条（节选）　事故调查组对事故的分析和事故责任者的处理如果不能取得一致意见的，由矿山安全行政主管部门提出结论性意见；
分句明示条件·完整前件与指定办理分支
-/
def check_0e915245e41b_40 : Rule :=
  ⟨"事故调查组对事故的分析和事故责任者的处理如果不能取得一致意见的", "由矿山安全行政主管部门提出结论性意见", .assignment⟩
theorem rule_0e915245e41b_40 (e : Evidence) :
    applyRule check_0e915245e41b_40 e = result check_0e915245e41b_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e915245e41b_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e915245e41b_40.response = .yes :=
  triggered_iff check_0e915245e41b_40 e
example : tests check_0e915245e41b_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十九条（节选）　从事节能咨询、设计、评估、检测、审计、认证等服务的机构提供虚假信息的，由县级以上人民政府节能行政主管部门责令改正，没收违法所得，并处以五万元以上十万元以下罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_cc38368cd389_49 : Rule :=
  ⟨"从事节能咨询、设计、评估、检测、审计、认证等服务的机构提供虚假信息的", "由县级以上人民政府节能行政主管部门责令改正，没收违法所得，并处以五万元以上十万元以下罚款", .assignment⟩
theorem rule_cc38368cd389_49 (e : Evidence) :
    applyRule check_cc38368cd389_49 e = result check_cc38368cd389_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc38368cd389_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc38368cd389_49.response = .yes :=
  triggered_iff check_cc38368cd389_49 e
example : tests check_cc38368cd389_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第三十五条（节选）　有服兵役义务的公民拒绝、逃避兵役登记的，由县级人民政府责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_2e6d9f9fe35d_35 : Rule :=
  ⟨"有服兵役义务的公民拒绝、逃避兵役登记的", "由县级人民政府责令限期改正", .assignment⟩
theorem rule_2e6d9f9fe35d_35 (e : Evidence) :
    applyRule check_2e6d9f9fe35d_35 e = result check_2e6d9f9fe35d_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e6d9f9fe35d_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e6d9f9fe35d_35.response = .yes :=
  triggered_iff check_2e6d9f9fe35d_35 e
example : tests check_2e6d9f9fe35d_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第三十六条（节选）　应征公民拒绝、逃避征集服现役的，由县级人民政府责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_2e6d9f9fe35d_36 : Rule :=
  ⟨"应征公民拒绝、逃避征集服现役的", "由县级人民政府责令限期改正", .assignment⟩
theorem rule_2e6d9f9fe35d_36 (e : Evidence) :
    applyRule check_2e6d9f9fe35d_36 e = result check_2e6d9f9fe35d_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e6d9f9fe35d_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e6d9f9fe35d_36.response = .yes :=
  triggered_iff check_2e6d9f9fe35d_36 e
example : tests check_2e6d9f9fe35d_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第十三条（节选）　其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院可以通知法律援助机构指派律师担任辩护人。
分句明示条件·完整前件与可选分支
-/
def check_35eb53f3edd1_13 : Rule :=
  ⟨"其他适用普通程序审理的刑事案件，被告人没有委托辩护人的", "人民法院可以通知法律援助机构指派律师担任辩护人", .option⟩
theorem rule_35eb53f3edd1_13 (e : Evidence) :
    applyRule check_35eb53f3edd1_13 e = result check_35eb53f3edd1_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35eb53f3edd1_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35eb53f3edd1_13.response = .yes :=
  triggered_iff check_35eb53f3edd1_13 e
example : tests check_35eb53f3edd1_13 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第四十四条（节选）　违反本条例规定，取得《清真食品准营证》不再从事清真食品生产、经营，未交回《清真食品准营证》的，由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门责令限期交回；
分句明示条件·完整前件与指定办理分支
-/
def check_90ce0cc03161_44 : Rule :=
  ⟨"违反本条例规定，取得《清真食品准营证》不再从事清真食品生产、经营，未交回《清真食品准营证》的", "由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门责令限期交回", .assignment⟩
theorem rule_90ce0cc03161_44 (e : Evidence) :
    applyRule check_90ce0cc03161_44 e = result check_90ce0cc03161_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_90ce0cc03161_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_90ce0cc03161_44.response = .yes :=
  triggered_iff check_90ce0cc03161_44 e
example : tests check_90ce0cc03161_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十三条（节选）　未设立业主大会，发生物业服务企业停止服务或者其他重大、紧急物业管理事件，需要业主共同决定解聘、选聘物业服务企业或者其他事项的，由物业所在地房地产行政主管部门和街道办事处或者乡（镇）人民政府协助业主决定有关事项。
分句明示条件·完整前件与指定办理分支
-/
def check_165598f092ac_13 : Rule :=
  ⟨"未设立业主大会，发生物业服务企业停止服务或者其他重大、紧急物业管理事件，需要业主共同决定解聘、选聘物业服务企业或者其他事项的", "由物业所在地房地产行政主管部门和街道办事处或者乡（镇）人民政府协助业主决定有关事项", .assignment⟩
theorem rule_165598f092ac_13 (e : Evidence) :
    applyRule check_165598f092ac_13 e = result check_165598f092ac_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_165598f092ac_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_165598f092ac_13.response = .yes :=
  triggered_iff check_165598f092ac_13 e
example : tests check_165598f092ac_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十九条（节选）　生活饮用水污染事件的威胁和危害得到控制或者消除后，集中式供水单位供水水质经检测符合卫生标准的，由卫生健康主管部门会同同级城市供水主管部门或者水行政主管部门报本级人民政府批准后恢复供水。
分句明示条件·完整前件与指定办理分支
-/
def check_ab2880f1a728_29 : Rule :=
  ⟨"生活饮用水污染事件的威胁和危害得到控制或者消除后，集中式供水单位供水水质经检测符合卫生标准的", "由卫生健康主管部门会同同级城市供水主管部门或者水行政主管部门报本级人民政府批准后恢复供水", .assignment⟩
theorem rule_ab2880f1a728_29 (e : Evidence) :
    applyRule check_ab2880f1a728_29 e = result check_ab2880f1a728_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ab2880f1a728_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ab2880f1a728_29.response = .yes :=
  triggered_iff check_ab2880f1a728_29 e
example : tests check_ab2880f1a728_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十五条（节选）　违反本条例第三十九条规定的，由工商、商务管理部门和公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_cde6c0e0527e_45 : Rule :=
  ⟨"违反本条例第三十九条规定的", "由工商、商务管理部门和公安机关依法处理", .assignment⟩
theorem rule_cde6c0e0527e_45 (e : Evidence) :
    applyRule check_cde6c0e0527e_45 e = result check_cde6c0e0527e_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cde6c0e0527e_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cde6c0e0527e_45.response = .yes :=
  triggered_iff check_cde6c0e0527e_45 e
example : tests check_cde6c0e0527e_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第二十条（节选）　公民为维护社会治安，保护、抢救国家、集体财产和人民生命财产，同违法犯罪分子英勇斗争牺牲的，根据《革命烈士褒扬条例》规定，报请授予烈士称号，并依照有关规定对其家属进行抚恤；
分句明示条件·完整前件与适用依据分支
-/
def check_1563c21dc89d_20 : Rule :=
  ⟨"公民为维护社会治安，保护、抢救国家、集体财产和人民生命财产，同违法犯罪分子英勇斗争牺牲的", "根据《革命烈士褒扬条例》规定，报请授予烈士称号，并依照有关规定对其家属进行抚恤", .referral⟩
theorem rule_1563c21dc89d_20 (e : Evidence) :
    applyRule check_1563c21dc89d_20 e = result check_1563c21dc89d_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1563c21dc89d_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1563c21dc89d_20.response = .yes :=
  triggered_iff check_1563c21dc89d_20 e
example : tests check_1563c21dc89d_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二十四条（节选）　违反本条例，篡改统计资料、编造虚假统计数据骗取优惠待遇、荣誉称号、物质奖励或者晋升职务的，由统计部门建议做出决定的有关部门、单位，予以撤销优惠待遇、荣誉称号，追缴物质奖励或者撤销晋升职务。
分句明示条件·完整前件与指定办理分支
-/
def check_08ed4e88bc27_24 : Rule :=
  ⟨"违反本条例，篡改统计资料、编造虚假统计数据骗取优惠待遇、荣誉称号、物质奖励或者晋升职务的", "由统计部门建议做出决定的有关部门、单位，予以撤销优惠待遇、荣誉称号，追缴物质奖励或者撤销晋升职务", .assignment⟩
theorem rule_08ed4e88bc27_24 (e : Evidence) :
    applyRule check_08ed4e88bc27_24 e = result check_08ed4e88bc27_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_08ed4e88bc27_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_08ed4e88bc27_24.response = .yes :=
  triggered_iff check_08ed4e88bc27_24 e
example : tests check_08ed4e88bc27_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十五条（节选）　当事人经行政复议调解达成协议的，行政复议机关应当制作行政复议调解书，经各方当事人签字或者签章，并加盖行政复议机关印章或者行政复议机关行政复议专用章，即具有法律效力。
分句明示条件·完整前件与应办分支
-/
def check_df8f935d28cb_45 : Rule :=
  ⟨"当事人经行政复议调解达成协议的", "行政复议机关应当制作行政复议调解书，经各方当事人签字或者签章，并加盖行政复议机关印章或者行政复议机关行政复议专用章，即具有法律效力", .duty⟩
theorem rule_df8f935d28cb_45 (e : Evidence) :
    applyRule check_df8f935d28cb_45 e = result check_df8f935d28cb_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_45.response = .yes :=
  triggered_iff check_df8f935d28cb_45 e
example : tests check_df8f935d28cb_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第五条（节选）　法定检验以外的进出口商品，对外贸易合同约定或者进出口商品的收货人、发货人申请商检机构签发检验证书的，由宁夏商检机构实施检验。
分句明示条件·完整前件与指定办理分支
-/
def check_f48e19602511_5 : Rule :=
  ⟨"法定检验以外的进出口商品，对外贸易合同约定或者进出口商品的收货人、发货人申请商检机构签发检验证书的", "由宁夏商检机构实施检验", .assignment⟩
theorem rule_f48e19602511_5 (e : Evidence) :
    applyRule check_f48e19602511_5 e = result check_f48e19602511_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_5.response = .yes :=
  triggered_iff check_f48e19602511_5 e
example : tests check_f48e19602511_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第六条（节选）　列入《宁夏商检机构实施检验的进出口商品补充目录》的进出口商品，符合国家进出口商品免验办法规定的，由宁夏商检机构审查批准，予以免验。
分句明示条件·完整前件与指定办理分支
-/
def check_f48e19602511_6 : Rule :=
  ⟨"列入《宁夏商检机构实施检验的进出口商品补充目录》的进出口商品，符合国家进出口商品免验办法规定的", "由宁夏商检机构审查批准，予以免验", .assignment⟩
theorem rule_f48e19602511_6 (e : Evidence) :
    applyRule check_f48e19602511_6 e = result check_f48e19602511_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_6.response = .yes :=
  triggered_iff check_f48e19602511_6 e
example : tests check_f48e19602511_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第九条（节选）　法定检验的进口商品，检验合格的，由宁夏商检机构出具检验合格证明；
分句明示条件·完整前件与指定办理分支
-/
def check_f48e19602511_9 : Rule :=
  ⟨"法定检验的进口商品，检验合格的", "由宁夏商检机构出具检验合格证明", .assignment⟩
theorem rule_f48e19602511_9 (e : Evidence) :
    applyRule check_f48e19602511_9 e = result check_f48e19602511_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_9.response = .yes :=
  triggered_iff check_f48e19602511_9 e
example : tests check_f48e19602511_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十五条（节选）　经宁夏商检机构检验或者抽查检验不合格并已对外索赔的进口商品，不需要换货或者退货的，收货人应当保留一定数量的实物或者样品；
分句明示条件·完整前件与应办分支
-/
def check_f48e19602511_15 : Rule :=
  ⟨"经宁夏商检机构检验或者抽查检验不合格并已对外索赔的进口商品，不需要换货或者退货的", "收货人应当保留一定数量的实物或者样品", .duty⟩
theorem rule_f48e19602511_15 (e : Evidence) :
    applyRule check_f48e19602511_15 e = result check_f48e19602511_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_15.response = .yes :=
  triggered_iff check_f48e19602511_15 e
example : tests check_f48e19602511_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十条（节选）　使用从自治区外购进的出口危险货物包装容器的，必须持有关商检证单到宁夏商检机构办理检验手续，经查验合格后，包装容器方可使用。
分句明示条件·完整前件与应办分支
-/
def check_f48e19602511_20 : Rule :=
  ⟨"使用从自治区外购进的出口危险货物包装容器的", "必须持有关商检证单到宁夏商检机构办理检验手续，经查验合格后，包装容器方可使用", .duty⟩
theorem rule_f48e19602511_20 (e : Evidence) :
    applyRule check_f48e19602511_20 e = result check_f48e19602511_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_20.response = .yes :=
  triggered_iff check_f48e19602511_20 e
example : tests check_f48e19602511_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十六条（节选）　经国家商检部门依法批准在国内设立的外国进出口商品检验、鉴定机构，在自治区内进行检验、鉴定工作的，必须到宁夏商检机构办理登记手续后，方可在指定范围内接受委托办理进出口商品检验、鉴定业务，并接受商检机构的监督管理。
分句明示条件·完整前件与应办分支
-/
def check_f48e19602511_36 : Rule :=
  ⟨"经国家商检部门依法批准在国内设立的外国进出口商品检验、鉴定机构，在自治区内进行检验、鉴定工作的", "必须到宁夏商检机构办理登记手续后，方可在指定范围内接受委托办理进出口商品检验、鉴定业务，并接受商检机构的监督管理", .duty⟩
theorem rule_f48e19602511_36 (e : Evidence) :
    applyRule check_f48e19602511_36 e = result check_f48e19602511_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_36.response = .yes :=
  triggered_iff check_f48e19602511_36 e
example : tests check_f48e19602511_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十七条（节选）　进出口商品的报检人对宁夏商检机构作出的检验结果有异议的，按照《中华人民共和国进出口商品检验法实施条例》第四十九条规定申请复验。
分句明示条件·完整前件与适用依据分支
-/
def check_f48e19602511_37 : Rule :=
  ⟨"进出口商品的报检人对宁夏商检机构作出的检验结果有异议的", "按照《中华人民共和国进出口商品检验法实施条例》第四十九条规定申请复验", .referral⟩
theorem rule_f48e19602511_37 (e : Evidence) :
    applyRule check_f48e19602511_37 e = result check_f48e19602511_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_37.response = .yes :=
  triggered_iff check_f48e19602511_37 e
example : tests check_f48e19602511_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十四条（节选）　车辆在道路以外通行时发生的事故，公安机关交通管理部门接到报案的，参照本条例有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_50e39f718b2e_74 : Rule :=
  ⟨"车辆在道路以外通行时发生的事故，公安机关交通管理部门接到报案的", "参照本条例有关规定办理", .referral⟩
theorem rule_50e39f718b2e_74 (e : Evidence) :
    applyRule check_50e39f718b2e_74 e = result check_50e39f718b2e_74.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50e39f718b2e_74.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50e39f718b2e_74.response = .yes :=
  triggered_iff check_50e39f718b2e_74 e
example : tests check_50e39f718b2e_74 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第五十二条（节选）　从事非经营性危险货物运输的，参照本条例的有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_3e211e1dfab8_52 : Rule :=
  ⟨"从事非经营性危险货物运输的", "参照本条例的有关规定执行", .referral⟩
theorem rule_3e211e1dfab8_52 (e : Evidence) :
    applyRule check_3e211e1dfab8_52 e = result check_3e211e1dfab8_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e211e1dfab8_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e211e1dfab8_52.response = .yes :=
  triggered_iff check_3e211e1dfab8_52 e
example : tests check_3e211e1dfab8_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十八条（节选）　违反本条例第二十一条第三项、第四十一条第一项、第二项、第三项、第四项规定的，由邮政管理部门或者公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_4014c059d9c5_48 : Rule :=
  ⟨"违反本条例第二十一条第三项、第四十一条第一项、第二项、第三项、第四项规定的", "由邮政管理部门或者公安机关依法处理", .assignment⟩
theorem rule_4014c059d9c5_48 (e : Evidence) :
    applyRule check_4014c059d9c5_48 e = result check_4014c059d9c5_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4014c059d9c5_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4014c059d9c5_48.response = .yes :=
  triggered_iff check_4014c059d9c5_48 e
example : tests check_4014c059d9c5_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十八条（节选）　因特殊情况需要出售、收购国家重点保护野生动物或其产品的，依照野生动物保护法第二十二条第一款的规定办理；
分句明示条件·完整前件与适用依据分支
-/
def check_0df778fd1941_18 : Rule :=
  ⟨"因特殊情况需要出售、收购国家重点保护野生动物或其产品的", "依照野生动物保护法第二十二条第一款的规定办理", .referral⟩
theorem rule_0df778fd1941_18 (e : Evidence) :
    applyRule check_0df778fd1941_18 e = result check_0df778fd1941_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0df778fd1941_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0df778fd1941_18.response = .yes :=
  triggered_iff check_0df778fd1941_18 e
example : tests check_0df778fd1941_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十九条（节选）　毁坏自然保护区、禁猎区和重点保护野生动物的主要栖息繁衍地区标志或设施的，由市、县（区）林业行政主管部门或自然保护区、禁猎区管理机构，责令限期恢复原状，并处以二百元以下罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_0df778fd1941_29 : Rule :=
  ⟨"毁坏自然保护区、禁猎区和重点保护野生动物的主要栖息繁衍地区标志或设施的", "由市、县（区）林业行政主管部门或自然保护区、禁猎区管理机构，责令限期恢复原状，并处以二百元以下罚款", .assignment⟩
theorem rule_0df778fd1941_29 (e : Evidence) :
    applyRule check_0df778fd1941_29 e = result check_0df778fd1941_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0df778fd1941_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0df778fd1941_29.response = .yes :=
  triggered_iff check_0df778fd1941_29 e
example : tests check_0df778fd1941_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十三条（节选）　任何单位、组织或者个人对互联网上网服务营业场所违反本条第一款、第二款规定接纳未成年人的，有权进行监督和举报。
分句明示条件·完整前件与行权分支
-/
def check_73080d1649fa_23 : Rule :=
  ⟨"任何单位、组织或者个人对互联网上网服务营业场所违反本条第一款、第二款规定接纳未成年人的", "有权进行监督和举报", .right⟩
theorem rule_73080d1649fa_23 (e : Evidence) :
    applyRule check_73080d1649fa_23 e = result check_73080d1649fa_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73080d1649fa_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73080d1649fa_23.response = .yes :=
  triggered_iff check_73080d1649fa_23 e
example : tests check_73080d1649fa_23 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十六条（节选）　未成年人的父母或者其他监护人不履行监护职责，放任被监护未成年人不良行为或者严重不良行为的，由公安机关对未成年人的父母或者其他监护人予以训诫，责令其严加管教。
分句明示条件·完整前件与指定办理分支
-/
def check_73080d1649fa_36 : Rule :=
  ⟨"未成年人的父母或者其他监护人不履行监护职责，放任被监护未成年人不良行为或者严重不良行为的", "由公安机关对未成年人的父母或者其他监护人予以训诫，责令其严加管教", .assignment⟩
theorem rule_73080d1649fa_36 (e : Evidence) :
    applyRule check_73080d1649fa_36 e = result check_73080d1649fa_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73080d1649fa_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73080d1649fa_36.response = .yes :=
  triggered_iff check_73080d1649fa_36 e
example : tests check_73080d1649fa_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
