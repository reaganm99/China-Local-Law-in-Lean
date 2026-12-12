import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第七十七条（节选）　造成业主损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_3a4804a65aff_77 : Branch := ⟨.d, "造成业主损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_3a4804a65aff_77 (e) :
    evaluate check_3a4804a65aff_77 e = .opposed ↔ Violated check_3a4804a65aff_77 e :=
  conflict_iff _ _
example : tests check_3a4804a65aff_77 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第三十八条（节选）　特种设备检验检测机构跨地区从事检验检测工作时，应当在实施检验检测前书面告知自治区人民政府特种设备安全监督管理部门和负责设备登记的特种设备安全监督管理部门，并将检验检测结果按照有关规定报负责设备登记的特种设备安全监督管理部门。
条件下的两项义务
-/
def check_9e1afc177b30_38 : Branch := ⟨.dd, "特种设备检验检测机构跨地区从事检验检测工作时", "", "在实施检验检测前书面告知自治区人民政府特种设备安全监督管理部门和负责设备登记的特种设备安全监督管理部门", "将检验检测结果按照有关规定报负责设备登记的特种设备安全监督管理部门"⟩
theorem rule_9e1afc177b30_38 (e) :
    evaluate check_9e1afc177b30_38 e = .opposed ↔ Violated check_9e1afc177b30_38 e :=
  conflict_iff _ _
example : tests check_9e1afc177b30_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第十八条（节选）　电信设施建设单位在民用建筑物上附挂电信线路或者设置小型天线、移动通信基站等公用电信设施的，应当优先设置在公共设施和公共机构所属建筑物上；
分句条件义务
-/
def check_4ec95f7c3ceb_18 : Branch := ⟨.d, "电信设施建设单位在民用建筑物上附挂电信线路或者设置小型天线、移动通信基站等公用电信设施的", "", "优先设置在公共设施和公共机构所属建筑物上", ""⟩
theorem rule_4ec95f7c3ceb_18 (e) :
    evaluate check_4ec95f7c3ceb_18 e = .opposed ↔ Violated check_4ec95f7c3ceb_18 e :=
  conflict_iff _ _
example : tests check_4ec95f7c3ceb_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第二十条（节选）　民用建筑物的产权人或者管理人应当支持和配合电信业务经营者实施光纤到户国家标准及其配套设施的建设，不得收取进场费、协调费、分摊费、抵押金、保证金等费用。
义务与禁止
-/
def check_4ec95f7c3ceb_20 : Branch := ⟨.db, "", "民用建筑物的产权人或者管理人", "支持和配合电信业务经营者实施光纤到户国家标准及其配套设施的建设", "收取进场费、协调费、分摊费、抵押金、保证金等费用"⟩
theorem rule_4ec95f7c3ceb_20 (e) :
    evaluate check_4ec95f7c3ceb_20 e = .opposed ↔ Violated check_4ec95f7c3ceb_20 e :=
  conflict_iff _ _
example : tests check_4ec95f7c3ceb_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第二十一条（节选）　电信设施建设单位在施工结束后，应当将施工过程中损坏的建筑物、小区绿地、道路等恢复原状；
分句条件义务
-/
def check_4ec95f7c3ceb_21 : Branch := ⟨.d, "电信设施建设单位在施工结束后", "", "将施工过程中损坏的建筑物、小区绿地、道路等恢复原状", ""⟩
theorem rule_4ec95f7c3ceb_21 (e) :
    evaluate check_4ec95f7c3ceb_21 e = .opposed ↔ Violated check_4ec95f7c3ceb_21 e :=
  conflict_iff _ _
example : tests check_4ec95f7c3ceb_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第二十九条（节选）　造成损害的，应当依法赔偿相应的经济损失。
分句条件义务
-/
def check_4ec95f7c3ceb_29 : Branch := ⟨.d, "造成损害的", "", "依法赔偿相应的经济损失", ""⟩
theorem rule_4ec95f7c3ceb_29 (e) :
    evaluate check_4ec95f7c3ceb_29 e = .opposed ↔ Violated check_4ec95f7c3ceb_29 e :=
  conflict_iff _ _
example : tests check_4ec95f7c3ceb_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第三十一条（节选）　建设架空或者地下油、气、水、电等管线需要与电信管线交叉穿越、平行设置时，应当符合国家规定的安全距离；
分句条件义务
-/
def check_4ec95f7c3ceb_31 : Branch := ⟨.d, "建设架空或者地下油、气、水、电等管线需要与电信管线交叉穿越、平行设置时", "", "符合国家规定的安全距离", ""⟩
theorem rule_4ec95f7c3ceb_31 (e) :
    evaluate check_4ec95f7c3ceb_31 e = .opposed ↔ Violated check_4ec95f7c3ceb_31 e :=
  conflict_iff _ _
example : tests check_4ec95f7c3ceb_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第十二条（节选）　地下电缆铺设和水底电缆敷设后，应当设立永久性标志，并将电缆所在的位置书面通知有关部门。
条件下的两项义务
-/
def check_cf1ce8b61574_12 : Branch := ⟨.dd, "地下电缆铺设和水底电缆敷设后", "", "设立永久性标志", "将电缆所在的位置书面通知有关部门"⟩
theorem rule_cf1ce8b61574_12 (e) :
    evaluate check_cf1ce8b61574_12 e = .opposed ↔ Violated check_cf1ce8b61574_12 e :=
  conflict_iff _ _
example : tests check_cf1ce8b61574_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第九条（节选）　发现平台内销售的电动自行车违反相关法律、法规规定的，应当依法采取必要的处置措施，并向市场监督管理部门报告。
条件下的两项义务
-/
def check_9139632c2e46_9 : Branch := ⟨.dd, "发现平台内销售的电动自行车违反相关法律、法规规定的", "", "依法采取必要的处置措施", "向市场监督管理部门报告"⟩
theorem rule_9139632c2e46_9 (e) :
    evaluate check_9139632c2e46_9 e = .opposed ↔ Violated check_9139632c2e46_9 e :=
  conflict_iff _ _
example : tests check_9139632c2e46_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第十七条（节选）　公安机关交通管理部门或者电动自行车登记代办服务点对申请材料齐全、符合法定要求的，应当当场登记并发放电动自行车号牌；
分句条件义务
-/
def check_9139632c2e46_17 : Branch := ⟨.d, "公安机关交通管理部门或者电动自行车登记代办服务点对申请材料齐全、符合法定要求的", "", "当场登记并发放电动自行车号牌", ""⟩
theorem rule_9139632c2e46_17 (e) :
    evaluate check_9139632c2e46_17 e = .opposed ↔ Violated check_9139632c2e46_17 e :=
  conflict_iff _ _
example : tests check_9139632c2e46_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第三十条（节选）　充换电设施运营管理单位应当公示充电和服务价格，不得收取未经公示的费用。
义务与禁止
-/
def check_9139632c2e46_30 : Branch := ⟨.db, "", "充换电设施运营管理单位", "公示充电和服务价格", "收取未经公示的费用"⟩
theorem rule_9139632c2e46_30 (e) :
    evaluate check_9139632c2e46_30 e = .opposed ↔ Violated check_9139632c2e46_30 e :=
  conflict_iff _ _
example : tests check_9139632c2e46_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第二十一条（节选）　未取得相应许可证的，不得进行勘查、开采作业。
分句条件禁止
-/
def check_4b2c6d067d90_21 : Branch := ⟨.b, "未取得相应许可证的", "", "进行勘查、开采作业", ""⟩
theorem rule_4b2c6d067d90_21 (e) :
    evaluate check_4b2c6d067d90_21 e = .opposed ↔ Violated check_4b2c6d067d90_21 e :=
  conflict_iff _ _
example : tests check_4b2c6d067d90_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第三十六条（节选）　勘查、开采矿产资源时发现重要地质遗迹、古生物化石和文物的，应当按照国家和自治区有关规定进行保护，并及时向旗县级以上人民政府有关部门报告。
条件下的两项义务
-/
def check_4b2c6d067d90_36 : Branch := ⟨.dd, "勘查、开采矿产资源时发现重要地质遗迹、古生物化石和文物的", "", "按照国家和自治区有关规定进行保护", "及时向旗县级以上人民政府有关部门报告"⟩
theorem rule_4b2c6d067d90_36 (e) :
    evaluate check_4b2c6d067d90_36 e = .opposed ↔ Violated check_4b2c6d067d90_36 e :=
  conflict_iff _ _
example : tests check_4b2c6d067d90_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第四十一条（节选）　采矿权人对矿区生态修复方案作出调整的，应当按照国务院自然资源主管部门的规定报原矿业权出让部门备案；
分句条件义务
-/
def check_4b2c6d067d90_41 : Branch := ⟨.d, "采矿权人对矿区生态修复方案作出调整的", "", "按照国务院自然资源主管部门的规定报原矿业权出让部门备案", ""⟩
theorem rule_4b2c6d067d90_41 (e) :
    evaluate check_4b2c6d067d90_41 e = .opposed ↔ Violated check_4b2c6d067d90_41 e :=
  conflict_iff _ _
example : tests check_4b2c6d067d90_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第四十三条（节选）　采矿权人按照矿区生态修复方案完成生态修复后，应当及时向矿区所在地旗县级以上人民政府自然资源主管部门申请验收；
分句条件义务
-/
def check_4b2c6d067d90_43 : Branch := ⟨.d, "采矿权人按照矿区生态修复方案完成生态修复后", "", "及时向矿区所在地旗县级以上人民政府自然资源主管部门申请验收", ""⟩
theorem rule_4b2c6d067d90_43 (e) :
    evaluate check_4b2c6d067d90_43 e = .opposed ↔ Violated check_4b2c6d067d90_43 e :=
  conflict_iff _ _
example : tests check_4b2c6d067d90_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第四十一条（节选）　强制隔离戒毒场所发现戒毒人员患有严重疾病或者自伤、自残、自杀的，应当及时进行医疗救治，并通知其家属；
条件下的两项义务
-/
def check_ebdd3694c9a4_41 : Branch := ⟨.dd, "强制隔离戒毒场所发现戒毒人员患有严重疾病或者自伤、自残、自杀的", "", "及时进行医疗救治", "通知其家属"⟩
theorem rule_ebdd3694c9a4_41 (e) :
    evaluate check_ebdd3694c9a4_41 e = .opposed ↔ Violated check_ebdd3694c9a4_41 e :=
  conflict_iff _ _
example : tests check_ebdd3694c9a4_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第四十二条（节选）　现居住地与户籍所在地不一致的，应当书面通知现居住地苏木乡镇人民政府或者街道办事处。
分句条件义务
-/
def check_ebdd3694c9a4_42 : Branch := ⟨.d, "现居住地与户籍所在地不一致的", "", "书面通知现居住地苏木乡镇人民政府或者街道办事处", ""⟩
theorem rule_ebdd3694c9a4_42 (e) :
    evaluate check_ebdd3694c9a4_42 e = .opposed ↔ Violated check_ebdd3694c9a4_42 e :=
  conflict_iff _ _
example : tests check_ebdd3694c9a4_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第九条（节选）　确需占用耕地的，应当依法严格落实补充耕地责任，补充与所占用耕地数量相等、质量相当的耕地。
分句条件义务
-/
def check_feef28811da8_9 : Branch := ⟨.d, "确需占用耕地的", "", "依法严格落实补充耕地责任，补充与所占用耕地数量相等、质量相当的耕地", ""⟩
theorem rule_feef28811da8_9 (e) :
    evaluate check_feef28811da8_9 e = .opposed ↔ Violated check_feef28811da8_9 e :=
  conflict_iff _ _
example : tests check_feef28811da8_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第十五条（节选）　发现就诊者可能患有精神障碍的，应当建议其到精神卫生医疗机构就诊。
分句条件义务
-/
def check_b498fa8ea938_15 : Branch := ⟨.d, "发现就诊者可能患有精神障碍的", "", "建议其到精神卫生医疗机构就诊", ""⟩
theorem rule_b498fa8ea938_15 (e) :
    evaluate check_b498fa8ea938_15 e = .opposed ↔ Violated check_b498fa8ea938_15 e :=
  conflict_iff _ _
example : tests check_b498fa8ea938_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第二十八条（节选）　住院的精神障碍患者伴发传染性疾病或者急危重躯体疾病的，精神卫生医疗机构应当及时组织会诊；
分句条件义务
-/
def check_b498fa8ea938_28 : Branch := ⟨.d, "住院的精神障碍患者伴发传染性疾病或者急危重躯体疾病的", "精神卫生医疗机构", "及时组织会诊", ""⟩
theorem rule_b498fa8ea938_28 (e) :
    evaluate check_b498fa8ea938_28 e = .opposed ↔ Violated check_b498fa8ea938_28 e :=
  conflict_iff _ _
example : tests check_b498fa8ea938_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第四十九条（节选）　卫生健康、民政、残疾人联合会等部门和团体以及苏木乡镇人民政府、街道办事处、嘎查村民委员会和居民委员会在工作中发现精神障碍患者的监护人怠于履行监护职责的，应当对其进行批评教育，督促其履行监护职责。
分句条件义务
-/
def check_b498fa8ea938_49 : Branch := ⟨.d, "卫生健康、民政、残疾人联合会等部门和团体以及苏木乡镇人民政府、街道办事处、嘎查村民委员会和居民委员会在工作中发现精神障碍患者的监护人怠于履行监护职责的", "", "对其进行批评教育，督促其履行监护职责", ""⟩
theorem rule_b498fa8ea938_49 (e) :
    evaluate check_b498fa8ea938_49 e = .opposed ↔ Violated check_b498fa8ea938_49 e :=
  conflict_iff _ _
example : tests check_b498fa8ea938_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三十六条（节选）　确需改变捐赠财产用途的，应当征得捐赠人的书面同意。
分句条件义务
-/
def check_6d56e5c5938b_36 : Branch := ⟨.d, "确需改变捐赠财产用途的", "", "征得捐赠人的书面同意", ""⟩
theorem rule_6d56e5c5938b_36 (e) :
    evaluate check_6d56e5c5938b_36 e = .opposed ↔ Violated check_6d56e5c5938b_36 e :=
  conflict_iff _ _
example : tests check_6d56e5c5938b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第十五条（节选）　任何单位和个人不得侵占、损毁、擅自移动用水计量设施，不得干扰用水计量。
两项禁止
-/
def check_ca4ab8dafed7_15 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自移动用水计量设施", "干扰用水计量"⟩
theorem rule_ca4ab8dafed7_15 (e) :
    evaluate check_ca4ab8dafed7_15 e = .opposed ↔ Violated check_ca4ab8dafed7_15 e :=
  conflict_iff _ _
example : tests check_ca4ab8dafed7_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十五条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_5f6b287f57d4_15 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_5f6b287f57d4_15 (e) :
    evaluate check_5f6b287f57d4_15 e = .opposed ↔ Violated check_5f6b287f57d4_15 e :=
  conflict_iff _ _
example : tests check_5f6b287f57d4_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十三条（节选）　工商企业等社会资本依法通过流转方式取得草原经营权的，应当由旗县级人民政府依法开展资格审查、项目审核和风险评估。
分句条件义务
-/
def check_0a9b6a3c3d84_13 : Branch := ⟨.d, "工商企业等社会资本依法通过流转方式取得草原经营权的", "", "由旗县级人民政府依法开展资格审查、项目审核和风险评估", ""⟩
theorem rule_0a9b6a3c3d84_13 (e) :
    evaluate check_0a9b6a3c3d84_13 e = .opposed ↔ Violated check_0a9b6a3c3d84_13 e :=
  conflict_iff _ _
example : tests check_0a9b6a3c3d84_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第二十八条（节选）　已造成沙化、盐碱化的，应当限期治理。
分句条件义务
-/
def check_0a9b6a3c3d84_28 : Branch := ⟨.d, "已造成沙化、盐碱化的", "", "限期治理", ""⟩
theorem rule_0a9b6a3c3d84_28 (e) :
    evaluate check_0a9b6a3c3d84_28 e = .opposed ↔ Violated check_0a9b6a3c3d84_28 e :=
  conflict_iff _ _
example : tests check_0a9b6a3c3d84_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第十八条（节选）　草原使用者、草原承包经营者应当配合、协助草原行政主管部门等相关部门开展草原生态保护修复治理工作，不得阻碍草原生态保护修复治理工程项目施工。
义务与禁止
-/
def check_f8399a4da9b8_18 : Branch := ⟨.db, "", "草原使用者、草原承包经营者", "配合、协助草原行政主管部门等相关部门开展草原生态保护修复治理工作", "阻碍草原生态保护修复治理工程项目施工"⟩
theorem rule_f8399a4da9b8_18 (e) :
    evaluate check_f8399a4da9b8_18 e = .opposed ↔ Violated check_f8399a4da9b8_18 e :=
  conflict_iff _ _
example : tests check_f8399a4da9b8_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十三条（节选）　行政执法部门委托行政执法的，应当符合法律、法规和规章的规定，并报本级人民政府司法行政部门备案。
条件下的两项义务
-/
def check_b978bc9677f3_13 : Branch := ⟨.dd, "行政执法部门委托行政执法的", "", "符合法律、法规和规章的规定", "报本级人民政府司法行政部门备案"⟩
theorem rule_b978bc9677f3_13 (e) :
    evaluate check_b978bc9677f3_13 e = .opposed ↔ Violated check_b978bc9677f3_13 e :=
  conflict_iff _ _
example : tests check_b978bc9677f3_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第十六条（节选）　无工作单位的，应当由见义勇为行为发生地的见义勇为基金组织从见义勇为基金中给予经济补助。
分句条件义务
-/
def check_3e34661575be_16 : Branch := ⟨.d, "无工作单位的", "", "由见义勇为行为发生地的见义勇为基金组织从见义勇为基金中给予经济补助", ""⟩
theorem rule_3e34661575be_16 (e) :
    evaluate check_3e34661575be_16 e = .opposed ↔ Violated check_3e34661575be_16 e :=
  conflict_iff _ _
example : tests check_3e34661575be_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第十七条（节选）　职工因见义勇为负伤致残部分丧失劳动能力的，所在单位应当根据其致残情况，安排力所能及的工作。
分句条件义务
-/
def check_3e34661575be_17 : Branch := ⟨.d, "职工因见义勇为负伤致残部分丧失劳动能力的", "所在单位", "根据其致残情况，安排力所能及的工作", ""⟩
theorem rule_3e34661575be_17 (e) :
    evaluate check_3e34661575be_17 e = .opposed ↔ Violated check_3e34661575be_17 e :=
  conflict_iff _ _
example : tests check_3e34661575be_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第十六条（节选）　经营者在农畜产品收购和农牧业生产资料销售过程中，应当正确使用计量器具，不得多收少计、缺斤短量。
条件下的义务与禁止
-/
def check_67c8054eef66_16 : Branch := ⟨.db, "经营者在农畜产品收购和农牧业生产资料销售过程中", "", "正确使用计量器具", "多收少计、缺斤短量"⟩
theorem rule_67c8054eef66_16 (e) :
    evaluate check_67c8054eef66_16 e = .opposed ↔ Violated check_67c8054eef66_16 e :=
  conflict_iff _ _
example : tests check_67c8054eef66_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第十三条（节选）　发现界标、通视道有异常情况的，应当及时报告当地人民政府、外事、边境管理部门或者解放军边防部队，不得擅自处理。
条件下的义务与禁止
-/
def check_bb974b80623e_13 : Branch := ⟨.db, "发现界标、通视道有异常情况的", "", "及时报告当地人民政府、外事、边境管理部门或者解放军边防部队", "擅自处理"⟩
theorem rule_bb974b80623e_13 (e) :
    evaluate check_bb974b80623e_13 e = .opposed ↔ Violated check_bb974b80623e_13 e :=
  conflict_iff _ _
example : tests check_bb974b80623e_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第十四条（节选）　任何组织和个人不得擅自进行影响或者可能影响陆地国界走向、界河（湖）水道航道稳定的活动，不得擅自堆砌或者修建影响国界线清晰的设施。
两项禁止
-/
def check_bb974b80623e_14 : Branch := ⟨.bb, "", "任何组织和个人", "擅自进行影响或者可能影响陆地国界走向、界河（湖）水道航道稳定的活动", "擅自堆砌或者修建影响国界线清晰的设施"⟩
theorem rule_bb974b80623e_14 (e) :
    evaluate check_bb974b80623e_14 e = .opposed ↔ Violated check_bb974b80623e_14 e :=
  conflict_iff _ _
example : tests check_bb974b80623e_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第二十九条（节选）　无人驾驶航空器、模型航空器、三角翼、无人驾驶自由气球等越入邻国境内的，应当立即报告当地边境管理部门或者解放军边防部队，不得擅自越界找寻、捡拾等。
条件下的义务与禁止
-/
def check_bb974b80623e_29 : Branch := ⟨.db, "无人驾驶航空器、模型航空器、三角翼、无人驾驶自由气球等越入邻国境内的", "", "立即报告当地边境管理部门或者解放军边防部队", "擅自越界找寻、捡拾等"⟩
theorem rule_bb974b80623e_29 (e) :
    evaluate check_bb974b80623e_29 e = .opposed ↔ Violated check_bb974b80623e_29 e :=
  conflict_iff _ _
example : tests check_bb974b80623e_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第十五条（节选）　客运经营者应当进站经营，不得在道路运输站(场)外揽客。
义务与禁止
-/
def check_71cb0ec0684f_15 : Branch := ⟨.db, "", "客运经营者", "进站经营", "在道路运输站(场)外揽客"⟩
theorem rule_71cb0ec0684f_15 (e) :
    evaluate check_71cb0ec0684f_15 e = .opposed ↔ Violated check_71cb0ec0684f_15 e :=
  conflict_iff _ _
example : tests check_71cb0ec0684f_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第三十一条（节选）　旗县级以上人民政府交通运输主管部门实施监督检查时，应当有两名以上工作人员参加，并向当事人出示行政执法证件。
条件下的两项义务
-/
def check_71cb0ec0684f_31 : Branch := ⟨.dd, "旗县级以上人民政府交通运输主管部门实施监督检查时", "", "有两名以上工作人员参加", "向当事人出示行政执法证件"⟩
theorem rule_71cb0ec0684f_31 (e) :
    evaluate check_71cb0ec0684f_31 e = .opposed ↔ Violated check_71cb0ec0684f_31 e :=
  conflict_iff _ _
example : tests check_71cb0ec0684f_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第二十八条（节选）　用户交寄信函、明信片时，应当使用符合国家标准的信封、明信片，并正确书写收件人姓名、地址、邮政编码。
条件下的两项义务
-/
def check_af706742a885_28 : Branch := ⟨.dd, "用户交寄信函、明信片时", "", "使用符合国家标准的信封、明信片", "正确书写收件人姓名、地址、邮政编码"⟩
theorem rule_af706742a885_28 (e) :
    evaluate check_af706742a885_28 e = .opposed ↔ Violated check_af706742a885_28 e :=
  conflict_iff _ _
example : tests check_af706742a885_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第二十九条（节选）　用户变更名称、投递地址的，应当在变更十日前书面通知邮政企业；
分句条件义务
-/
def check_af706742a885_29 : Branch := ⟨.d, "用户变更名称、投递地址的", "", "在变更十日前书面通知邮政企业", ""⟩
theorem rule_af706742a885_29 (e) :
    evaluate check_af706742a885_29 e = .opposed ↔ Violated check_af706742a885_29 e :=
  conflict_iff _ _
example : tests check_af706742a885_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第四十二条（节选）　邮政企业不得利用带有邮政专用标志的车辆从事邮件运递以外的经营性活动，不得以出租等方式允许其他单位或者个人使用带有邮政专用标志的车辆。
两项禁止
-/
def check_af706742a885_42 : Branch := ⟨.bb, "", "邮政企业", "利用带有邮政专用标志的车辆从事邮件运递以外的经营性活动", "以出租等方式允许其他单位或者个人使用带有邮政专用标志的车辆"⟩
theorem rule_af706742a885_42 (e) :
    evaluate check_af706742a885_42 e = .opposed ↔ Violated check_af706742a885_42 e :=
  conflict_iff _ _
example : tests check_af706742a885_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第十五条（节选）　旗县级以上人民政府在收到土地发生沙化或者沙化程度加重的报告后，应当责成有关部门制止导致土地沙化的行为，并采取有效措施进行治理。
条件下的两项义务
-/
def check_25760ed43daa_15 : Branch := ⟨.dd, "旗县级以上人民政府在收到土地发生沙化或者沙化程度加重的报告后", "", "责成有关部门制止导致土地沙化的行为", "采取有效措施进行治理"⟩
theorem rule_25760ed43daa_15 (e) :
    evaluate check_25760ed43daa_15 e = .opposed ↔ Violated check_25760ed43daa_15 e :=
  conflict_iff _ _
example : tests check_25760ed43daa_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第三十九条（节选）　地震灾害发生后，自治区人民政府地震工作主管部门应当及时将震情和初步判定的灾情报告自治区人民政府，并通报地震灾害发生地旗县级人民政府。
条件下的两项义务
-/
def check_92768b507d8b_39 : Branch := ⟨.dd, "地震灾害发生后", "自治区人民政府地震工作主管部门", "及时将震情和初步判定的灾情报告自治区人民政府", "通报地震灾害发生地旗县级人民政府"⟩
theorem rule_92768b507d8b_39 (e) :
    evaluate check_92768b507d8b_39 e = .opposed ↔ Violated check_92768b507d8b_39 e :=
  conflict_iff _ _
example : tests check_92768b507d8b_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第四十六条（节选）　到期未转为永久性用地的，应当复垦后交还原土地使用者。
分句条件义务
-/
def check_92768b507d8b_46 : Branch := ⟨.d, "到期未转为永久性用地的", "", "复垦后交还原土地使用者", ""⟩
theorem rule_92768b507d8b_46 (e) :
    evaluate check_92768b507d8b_46 e = .opposed ↔ Violated check_92768b507d8b_46 e :=
  conflict_iff _ _
example : tests check_92768b507d8b_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第五十三条（节选）　在进行必要修葺时，不得改变其原始风貌和文化内涵。
分句条件禁止
-/
def check_6aff1fe5dfaf_53 : Branch := ⟨.b, "在进行必要修葺时", "", "改变其原始风貌和文化内涵", ""⟩
theorem rule_6aff1fe5dfaf_53 (e) :
    evaluate check_6aff1fe5dfaf_53 e = .opposed ↔ Violated check_6aff1fe5dfaf_53 e :=
  conflict_iff _ _
example : tests check_6aff1fe5dfaf_53 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第十八条（节选）　认定为革命文物的，组织认定的文物行政部门应当及时予以登记，并向上一级人民政府文物行政部门备案。
条件下的两项义务
-/
def check_2076cf565ee9_18 : Branch := ⟨.dd, "认定为革命文物的", "组织认定的文物行政部门", "及时予以登记", "向上一级人民政府文物行政部门备案"⟩
theorem rule_2076cf565ee9_18 (e) :
    evaluate check_2076cf565ee9_18 e = .opposed ↔ Violated check_2076cf565ee9_18 e :=
  conflict_iff _ _
example : tests check_2076cf565ee9_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第十一条（节选）　旗县级以上人民政府在重大财政政策出台前，应当向本级人民代表大会常务委员会报告；
分句条件义务
-/
def check_2d1d29bf5950_11 : Branch := ⟨.d, "旗县级以上人民政府在重大财政政策出台前", "", "向本级人民代表大会常务委员会报告", ""⟩
theorem rule_2d1d29bf5950_11 (e) :
    evaluate check_2d1d29bf5950_11 e = .opposed ↔ Violated check_2d1d29bf5950_11 e :=
  conflict_iff _ _
example : tests check_2d1d29bf5950_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第二十四条（节选）　电力行政管理部门对窃电行为认定错误的，应当及时纠正；
分句条件义务
-/
def check_e2c2f9f0e4c1_24 : Branch := ⟨.d, "电力行政管理部门对窃电行为认定错误的", "", "及时纠正", ""⟩
theorem rule_e2c2f9f0e4c1_24 (e) :
    evaluate check_e2c2f9f0e4c1_24 e = .opposed ↔ Violated check_e2c2f9f0e4c1_24 e :=
  conflict_iff _ _
example : tests check_e2c2f9f0e4c1_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第十六条（节选）　确需变更的，应当按照胡杨林保护规划编制程序进行，并报原审批机关批准。
条件下的两项义务
-/
def check_8a02c131fe2b_16 : Branch := ⟨.dd, "确需变更的", "", "按照胡杨林保护规划编制程序进行", "报原审批机关批准"⟩
theorem rule_8a02c131fe2b_16 (e) :
    evaluate check_8a02c131fe2b_16 e = .opposed ↔ Violated check_8a02c131fe2b_16 e :=
  conflict_iff _ _
example : tests check_8a02c131fe2b_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第三十一条（节选）　法律、法规规定需要办理审批手续的，应当依法办理。
分句条件义务
-/
def check_8a02c131fe2b_31 : Branch := ⟨.d, "法律、法规规定需要办理审批手续的", "", "依法办理", ""⟩
theorem rule_8a02c131fe2b_31 (e) :
    evaluate check_8a02c131fe2b_31 e = .opposed ↔ Violated check_8a02c131fe2b_31 e :=
  conflict_iff _ _
example : tests check_8a02c131fe2b_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第四十二条（节选）　任何组织和个人不得隐瞒、谎报、缓报食品安全事故，不得隐匿、伪造、毁灭有关证据。
两项禁止
-/
def check_0c1b0e5c5225_42 : Branch := ⟨.bb, "", "任何组织和个人", "隐瞒、谎报、缓报食品安全事故", "隐匿、伪造、毁灭有关证据"⟩
theorem rule_0c1b0e5c5225_42 (e) :
    evaluate check_0c1b0e5c5225_42 e = .opposed ↔ Violated check_0c1b0e5c5225_42 e :=
  conflict_iff _ _
example : tests check_0c1b0e5c5225_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第三十四条（节选）　对于不属于本部门职责范围的，应当及时移送有关部门依法查处。
分句条件义务
-/
def check_c8d78feeb680_34 : Branch := ⟨.d, "对于不属于本部门职责范围的", "", "及时移送有关部门依法查处", ""⟩
theorem rule_c8d78feeb680_34 (e) :
    evaluate check_c8d78feeb680_34 e = .opposed ↔ Violated check_c8d78feeb680_34 e :=
  conflict_iff _ _
example : tests check_c8d78feeb680_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第十三条（节选）　建设单位在领取施工许可证前，应当按照国家有关规定办理工程质量监督手续。
分句条件义务
-/
def check_3e52f676acb8_13 : Branch := ⟨.d, "建设单位在领取施工许可证前", "", "按照国家有关规定办理工程质量监督手续", ""⟩
theorem rule_3e52f676acb8_13 (e) :
    evaluate check_3e52f676acb8_13 e = .opposed ↔ Violated check_3e52f676acb8_13 e :=
  conflict_iff _ _
example : tests check_3e52f676acb8_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第二十四条（节选）　养护作业专用车辆和专用机械设备作业时，应当设置明显的作业标志，并开启危险报警闪光灯；
条件下的两项义务
-/
def check_3e52f676acb8_24 : Branch := ⟨.dd, "养护作业专用车辆和专用机械设备作业时", "", "设置明显的作业标志", "开启危险报警闪光灯"⟩
theorem rule_3e52f676acb8_24 (e) :
    evaluate check_3e52f676acb8_24 e = .opposed ↔ Violated check_3e52f676acb8_24 e :=
  conflict_iff _ _
example : tests check_3e52f676acb8_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第三十五条（节选）　盟行政公署、设区的市以上人民政府交通运输主管部门扣留车辆、工具的，应当当场出具凭证，并告知当事人在规定期限内到盟行政公署、设区的市以上人民政府交通运输主管部门接受处理。
条件下的两项义务
-/
def check_3e52f676acb8_35 : Branch := ⟨.dd, "盟行政公署、设区的市以上人民政府交通运输主管部门扣留车辆、工具的", "", "当场出具凭证", "告知当事人在规定期限内到盟行政公署、设区的市以上人民政府交通运输主管部门接受处理"⟩
theorem rule_3e52f676acb8_35 (e) :
    evaluate check_3e52f676acb8_35 e = .opposed ↔ Violated check_3e52f676acb8_35 e :=
  conflict_iff _ _
example : tests check_3e52f676acb8_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第五十二条（节选）　高速公路经营者对事故车辆实施清障救援时，应当将车辆拖至与当事人商定的地点；
分句条件义务
-/
def check_3e52f676acb8_52 : Branch := ⟨.d, "高速公路经营者对事故车辆实施清障救援时", "", "将车辆拖至与当事人商定的地点", ""⟩
theorem rule_3e52f676acb8_52 (e) :
    evaluate check_3e52f676acb8_52 e = .opposed ↔ Violated check_3e52f676acb8_52 e :=
  conflict_iff _ _
example : tests check_3e52f676acb8_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
