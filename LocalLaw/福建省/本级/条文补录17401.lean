import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十五条（节选）　省人民政府专项工作报告涉及综合性或者重大事项的，由省长或者受省长委托的副省长向会议作报告；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4a0f2003a56d_35 : Rule :=
  ⟨"省人民政府专项工作报告涉及综合性或者重大事项的", "由省长或者受省长委托的副省长向会议作报告", .assignment⟩
theorem rule_4a0f2003a56d_35 (e : Evidence) :
    applyRule check_4a0f2003a56d_35 e = result check_4a0f2003a56d_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a0f2003a56d_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a0f2003a56d_35.response = .yes :=
  triggered_iff check_4a0f2003a56d_35 e
example : tests check_4a0f2003a56d_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第三十六条（节选）　中小企业参加符合产业导向的全国性、区域性或者重点展览展销活动的，由财政资金给予适当资助。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_26a4d8af53d9_36 : Rule :=
  ⟨"中小企业参加符合产业导向的全国性、区域性或者重点展览展销活动的", "由财政资金给予适当资助", .assignment⟩
theorem rule_26a4d8af53d9_36 (e : Evidence) :
    applyRule check_26a4d8af53d9_36 e = result check_26a4d8af53d9_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_26a4d8af53d9_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_26a4d8af53d9_36.response = .yes :=
  triggered_iff check_26a4d8af53d9_36 e
example : tests check_26a4d8af53d9_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第三十七条（节选）　中小企业开展质量管理体系认证、环境管理体系认证和产品质量认证、社会责任标准认证等国际标准认证的，由财政资金予以支持。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_26a4d8af53d9_37 : Rule :=
  ⟨"中小企业开展质量管理体系认证、环境管理体系认证和产品质量认证、社会责任标准认证等国际标准认证的", "由财政资金予以支持", .assignment⟩
theorem rule_26a4d8af53d9_37 (e : Evidence) :
    applyRule check_26a4d8af53d9_37 e = result check_26a4d8af53d9_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_26a4d8af53d9_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_26a4d8af53d9_37.response = .yes :=
  triggered_iff check_26a4d8af53d9_37 e
example : tests check_26a4d8af53d9_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第十三条（节选）　空间格局、景观风貌、建筑样式等较完整地体现地方某一历史时期地域文化特点，具有一定规模，但尚未达到历史文化街区建筑物、构筑物总用地标准的，应当公布为历史风貌区，其保护与管理，参照历史文化街区执行。
条件或办理时点对应的完整前件与应办分支
-/
def check_87beb5c038b7_13 : Rule :=
  ⟨"空间格局、景观风貌、建筑样式等较完整地体现地方某一历史时期地域文化特点，具有一定规模，但尚未达到历史文化街区建筑物、构筑物总用地标准的", "应当公布为历史风貌区，其保护与管理，参照历史文化街区执行", .duty⟩
theorem rule_87beb5c038b7_13 (e : Evidence) :
    applyRule check_87beb5c038b7_13 e = result check_87beb5c038b7_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87beb5c038b7_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87beb5c038b7_13.response = .yes :=
  triggered_iff check_87beb5c038b7_13 e
example : tests check_87beb5c038b7_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二十八条（节选）　不能行使选举权利的精神病患者，无法表达意志的痴呆人员，在取得县级以上医院证明或者征得其监护人同意，并经选举委员会确认后，不列入选民名单。
条件或办理时点对应的完整前件与排除分支
-/
def check_27c48bbf3fdd_28 : Rule :=
  ⟨"不能行使选举权利的精神病患者，无法表达意志的痴呆人员，在取得县级以上医院证明或者征得其监护人同意，并经选举委员会确认后", "不列入选民名单", .exclusion⟩
theorem rule_27c48bbf3fdd_28 (e : Evidence) :
    applyRule check_27c48bbf3fdd_28 e = result check_27c48bbf3fdd_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27c48bbf3fdd_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27c48bbf3fdd_28.response = .yes :=
  triggered_iff check_27c48bbf3fdd_28 e
example : tests check_27c48bbf3fdd_28 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第四十四条（节选）　因登记部门及工作人员过错造成错、漏登记的，登记部门应及时负责更正或补登记，给权利人造成经济损失的，依照国家赔偿法规定负责赔偿。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_2e6325da2d62_44 : Rule :=
  ⟨"因登记部门及工作人员过错造成错、漏登记的，登记部门应及时负责更正或补登记，给权利人造成经济损失的", "依照国家赔偿法规定负责赔偿", .referral⟩
theorem rule_2e6325da2d62_44 (e : Evidence) :
    applyRule check_2e6325da2d62_44 e = result check_2e6325da2d62_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e6325da2d62_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e6325da2d62_44.response = .yes :=
  triggered_iff check_2e6325da2d62_44 e
example : tests check_2e6325da2d62_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第二十条（节选）　依法由国务院批准的，由省人民政府审核后上报。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a6764ba02342_20 : Rule :=
  ⟨"依法由国务院批准的", "由省人民政府审核后上报", .assignment⟩
theorem rule_a6764ba02342_20 (e : Evidence) :
    applyRule check_a6764ba02342_20 e = result check_a6764ba02342_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a6764ba02342_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a6764ba02342_20.response = .yes :=
  triggered_iff check_a6764ba02342_20 e
example : tests check_a6764ba02342_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第三十六条（节选）　土壤污染责任人无法认定的，由土地使用权人实施土壤污染风险管控和修复；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6460a94dc013_36 : Rule :=
  ⟨"土壤污染责任人无法认定的", "由土地使用权人实施土壤污染风险管控和修复", .assignment⟩
theorem rule_6460a94dc013_36 (e : Evidence) :
    applyRule check_6460a94dc013_36 e = result check_6460a94dc013_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6460a94dc013_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6460a94dc013_36.response = .yes :=
  triggered_iff check_6460a94dc013_36 e
example : tests check_6460a94dc013_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十二条（节选）　本条例实施前退休的人员，仍按国家原来规定，发给养老金，同时，执行基本养老金调整办法。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ba140424a521_32 : Rule :=
  ⟨"本条例实施前退休的人员，仍按国家原来规定，发给养老金，同时", "执行基本养老金调整办法", .referral⟩
theorem rule_ba140424a521_32 (e : Evidence) :
    applyRule check_ba140424a521_32 e = result check_ba140424a521_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba140424a521_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba140424a521_32.response = .yes :=
  triggered_iff check_ba140424a521_32 e
example : tests check_ba140424a521_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十六条（节选）　无固定收入，生活困难的，由见义勇为发生地县级人民政府按照每月不低于当地上年度城镇单位在岗职工月平均工资的标准给予生活补助。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0f8ef197873c_16 : Rule :=
  ⟨"无固定收入，生活困难的", "由见义勇为发生地县级人民政府按照每月不低于当地上年度城镇单位在岗职工月平均工资的标准给予生活补助", .assignment⟩
theorem rule_0f8ef197873c_16 (e : Evidence) :
    applyRule check_0f8ef197873c_16 e = result check_0f8ef197873c_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f8ef197873c_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f8ef197873c_16.response = .yes :=
  triggered_iff check_0f8ef197873c_16 e
example : tests check_0f8ef197873c_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第二十二条（节选）　情节严重的，由发给证书的卫生行政部门取消其《母婴保健技术考核合格证书》或者《家庭接生员技术合格证书》。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_66e0ce365311_22 : Rule :=
  ⟨"情节严重的", "由发给证书的卫生行政部门取消其《母婴保健技术考核合格证书》或者《家庭接生员技术合格证书》", .assignment⟩
theorem rule_66e0ce365311_22 (e : Evidence) :
    applyRule check_66e0ce365311_22 e = result check_66e0ce365311_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66e0ce365311_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66e0ce365311_22.response = .yes :=
  triggered_iff check_66e0ce365311_22 e
example : tests check_66e0ce365311_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第十一条（节选）　上道路行驶的机动车因未放置检验合格标志被扣留，经查属未按规定进行安全技术检验的，公安机关交通管理部门可以通知清障单位将机动车拖移至由机动车所有人、管理人或者驾驶人自行选定的机动车安全技术检验机构进行检验。
条件或办理时点对应的完整前件与可选分支
-/
def check_cfc84faa2a5f_11 : Rule :=
  ⟨"上道路行驶的机动车因未放置检验合格标志被扣留，经查属未按规定进行安全技术检验的", "公安机关交通管理部门可以通知清障单位将机动车拖移至由机动车所有人、管理人或者驾驶人自行选定的机动车安全技术检验机构进行检验", .option⟩
theorem rule_cfc84faa2a5f_11 (e : Evidence) :
    applyRule check_cfc84faa2a5f_11 e = result check_cfc84faa2a5f_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cfc84faa2a5f_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cfc84faa2a5f_11.response = .yes :=
  triggered_iff check_cfc84faa2a5f_11 e
example : tests check_cfc84faa2a5f_11 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第三十九条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0e1c11fbaba7_39 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法处理", .assignment⟩
theorem rule_0e1c11fbaba7_39 (e : Evidence) :
    applyRule check_0e1c11fbaba7_39 e = result check_0e1c11fbaba7_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e1c11fbaba7_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e1c11fbaba7_39.response = .yes :=
  triggered_iff check_0e1c11fbaba7_39 e
example : tests check_0e1c11fbaba7_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第十七条（节选）　业主自行管理的，由房屋使用安全责任人共同承担；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_acc8978a5a84_17 : Rule :=
  ⟨"业主自行管理的", "由房屋使用安全责任人共同承担", .assignment⟩
theorem rule_acc8978a5a84_17 (e : Evidence) :
    applyRule check_acc8978a5a84_17 e = result check_acc8978a5a84_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_acc8978a5a84_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_acc8978a5a84_17.response = .yes :=
  triggered_iff check_acc8978a5a84_17 e
example : tests check_acc8978a5a84_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第三十四条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ef70b5ebcc81_34 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_ef70b5ebcc81_34 (e : Evidence) :
    applyRule check_ef70b5ebcc81_34 e = result check_ef70b5ebcc81_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef70b5ebcc81_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef70b5ebcc81_34.response = .yes :=
  triggered_iff check_ef70b5ebcc81_34 e
example : tests check_ef70b5ebcc81_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十二条（节选）　协商不成的，由当事人所在地人民政府共同的上一级地方人民政府确定林木林地权属。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4d05489d519a_12 : Rule :=
  ⟨"协商不成的", "由当事人所在地人民政府共同的上一级地方人民政府确定林木林地权属", .assignment⟩
theorem rule_4d05489d519a_12 (e : Evidence) :
    applyRule check_4d05489d519a_12 e = result check_4d05489d519a_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d05489d519a_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d05489d519a_12.response = .yes :=
  triggered_iff check_4d05489d519a_12 e
example : tests check_4d05489d519a_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第五十二条（节选）　重点防火期、高森林火险等级期间，可以要求暂停野外科研、调研等活动。
条件或办理时点对应的完整前件与可选分支
-/
def check_3111ea86d4ef_52 : Rule :=
  ⟨"重点防火期、高森林火险等级期间", "可以要求暂停野外科研、调研等活动", .option⟩
theorem rule_3111ea86d4ef_52 (e : Evidence) :
    applyRule check_3111ea86d4ef_52 e = result check_3111ea86d4ef_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3111ea86d4ef_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3111ea86d4ef_52.response = .yes :=
  triggered_iff check_3111ea86d4ef_52 e
example : tests check_3111ea86d4ef_52 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十八条（节选）　需要省外、港澳地区和国外搜寻救助力量参加海上搜寻救助行动的，由省海上搜救中心向国家海上搜救中心报告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f310a655a25c_28 : Rule :=
  ⟨"需要省外、港澳地区和国外搜寻救助力量参加海上搜寻救助行动的", "由省海上搜救中心向国家海上搜救中心报告", .assignment⟩
theorem rule_f310a655a25c_28 (e : Evidence) :
    applyRule check_f310a655a25c_28 e = result check_f310a655a25c_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f310a655a25c_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f310a655a25c_28.response = .yes :=
  triggered_iff check_f310a655a25c_28 e
example : tests check_f310a655a25c_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十六条（节选）　保修期满后，业主与物业服务人有约定的，从其约定；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ef8e53219b83_26 : Rule :=
  ⟨"保修期满后，业主与物业服务人有约定的", "从其约定", .referral⟩
theorem rule_ef8e53219b83_26 (e : Evidence) :
    applyRule check_ef8e53219b83_26 e = result check_ef8e53219b83_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef8e53219b83_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef8e53219b83_26.response = .yes :=
  triggered_iff check_ef8e53219b83_26 e
example : tests check_ef8e53219b83_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第二十条（节选）　已获得爱国卫生先进称号的单位和个人，经查实有弄虚作假或者卫生质量明显下降的，由授予先进称号的爱卫会取消其爱国卫生先进称号。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_25d68d00f837_20 : Rule :=
  ⟨"已获得爱国卫生先进称号的单位和个人，经查实有弄虚作假或者卫生质量明显下降的", "由授予先进称号的爱卫会取消其爱国卫生先进称号", .assignment⟩
theorem rule_25d68d00f837_20 (e : Evidence) :
    applyRule check_25d68d00f837_20 e = result check_25d68d00f837_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25d68d00f837_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25d68d00f837_20.response = .yes :=
  triggered_iff check_25d68d00f837_20 e
example : tests check_25d68d00f837_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第四条（节选）　未设立人大财经委的，由人大常委会有关工作机构研究提出意见。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d4eef2272051_4 : Rule :=
  ⟨"未设立人大财经委的", "由人大常委会有关工作机构研究提出意见", .assignment⟩
theorem rule_d4eef2272051_4 (e : Evidence) :
    applyRule check_d4eef2272051_4 e = result check_d4eef2272051_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4eef2272051_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4eef2272051_4.response = .yes :=
  triggered_iff check_d4eef2272051_4 e
example : tests check_d4eef2272051_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
