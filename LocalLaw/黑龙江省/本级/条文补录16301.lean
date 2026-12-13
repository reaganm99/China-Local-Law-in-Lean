import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第二十八条（节选）　专门委员会组成人员有下列不履职情形之一的，本人应当辞去或者由组织责成其辞去专门委员会的职务：（一）一年内无故不参加专门委员会会议两次以上的；（二）一年内请假次数超过专门委员会全年会议次数三分之二的；
按引导语核对前两项的归属
-/
def check_0637f9d1bc83_28 : Rule :=
  ⟨"专门委员会组成人员有下列不履职情形之一的，本人应当辞去或者由组织责成其辞去专门委员会的职务", .member, "一年内无故不参加专门委员会会议两次以上的", "一年内请假次数超过专门委员会全年会议次数三分之二的"⟩
theorem rule_0637f9d1bc83_28 (e : Evidence) (i : Position) :
    review check_0637f9d1bc83_28 e i = .listed ↔
    e.applies check_0637f9d1bc83_28 i (words check_0637f9d1bc83_28 i) = .yes ∧
    e.fact check_0637f9d1bc83_28 i (words check_0637f9d1bc83_28 i) = .yes :=
  positive_iff check_0637f9d1bc83_28 e i
example : tests check_0637f9d1bc83_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第九十条（节选）　设区的市的地方性法规在适用中，发现与省人民政府的规章规定不一致的，由省人民代表大会法制委员会研究、提出处理意见：（一）如果省人民政府的规章不适当，应当向主任会议报告，由主任会议建议省人民政府修改，或者提请常务委员会会议决定，撤销省人民政府的规章；（二）如果常务委员会批准的地方性法规不适当，应当向主任会议报告，并建议设区的市人民代表大会常务委员会修改地方性法规，也可以提请省人民代表大会予以改变或者撤销。
按引导语核对前两项的归属
-/
def check_56ec4f7d4708_90 : Rule :=
  ⟨"设区的市的地方性法规在适用中，发现与省人民政府的规章规定不一致的，由省人民代表大会法制委员会研究、提出处理意见", .member, "如果省人民政府的规章不适当，应当向主任会议报告，由主任会议建议省人民政府修改，或者提请常务委员会会议决定，撤销省人民政府的规章", "如果常务委员会批准的地方性法规不适当，应当向主任会议报告，并建议设区的市人民代表大会常务委员会修改地方性法规，也可以提请省人民代表大会予以改变或者撤销"⟩
theorem rule_56ec4f7d4708_90 (e : Evidence) (i : Position) :
    review check_56ec4f7d4708_90 e i = .listed ↔
    e.applies check_56ec4f7d4708_90 i (words check_56ec4f7d4708_90 i) = .yes ∧
    e.fact check_56ec4f7d4708_90 i (words check_56ec4f7d4708_90 i) = .yes :=
  positive_iff check_56ec4f7d4708_90 e i
example : tests check_56ec4f7d4708_90 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第十三条（节选）　物业管理区域内的下列部分依法属于业主共有：（一）道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的除外；（二）占用业主共有的道路或者其他场地用于停放汽车的车位；
按引导语核对前两项的归属
-/
def check_e2ed5c52b1e0_13 : Rule :=
  ⟨"物业管理区域内的下列部分依法属于业主共有", .member, "道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的除外", "占用业主共有的道路或者其他场地用于停放汽车的车位"⟩
theorem rule_e2ed5c52b1e0_13 (e : Evidence) (i : Position) :
    review check_e2ed5c52b1e0_13 e i = .listed ↔
    e.applies check_e2ed5c52b1e0_13 i (words check_e2ed5c52b1e0_13 i) = .yes ∧
    e.fact check_e2ed5c52b1e0_13 i (words check_e2ed5c52b1e0_13 i) = .yes :=
  positive_iff check_e2ed5c52b1e0_13 e i
example : tests check_e2ed5c52b1e0_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第八十三条（节选）　本条例下列用语的含义：（一）承接查验，是指承接新建物业前，物业服务企业和建设单位按照国家有关规定以及前期物业服务合同的约定，共同对物业共用部位、共用设施设备进行检查和验收的活动。（二）专业经营设施设备，是指变（配）电、二次供水、换热、燃气调压、通信、有线电视等设施设备及相关管线和计量装置。
按引导语核对前两项的归属
-/
def check_e2ed5c52b1e0_83 : Rule :=
  ⟨"本条例下列用语的含义", .member, "承接查验，是指承接新建物业前，物业服务企业和建设单位按照国家有关规定以及前期物业服务合同的约定，共同对物业共用部位、共用设施设备进行检查和验收的活动", "专业经营设施设备，是指变（配）电、二次供水、换热、燃气调压、通信、有线电视等设施设备及相关管线和计量装置"⟩
theorem rule_e2ed5c52b1e0_83 (e : Evidence) (i : Position) :
    review check_e2ed5c52b1e0_83 e i = .listed ↔
    e.applies check_e2ed5c52b1e0_83 i (words check_e2ed5c52b1e0_83 i) = .yes ∧
    e.fact check_e2ed5c52b1e0_83 i (words check_e2ed5c52b1e0_83 i) = .yes :=
  positive_iff check_e2ed5c52b1e0_83 e i
example : tests check_e2ed5c52b1e0_83 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第八十四条（节选）　本条例规定的面积和人数，除国家另有规定外，按照下列方式计算：（一）专有部分面积，按照不动产登记簿记载的面积计算；尚未进行物权登记的，暂按测绘机构的实测面积计算；尚未进行实测的，暂按房屋买卖合同记载的面积计算。（二）业主人数，按照专有部分的数量计算，一个专有部分按照一人计算。但建设单位尚未出售和虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算。
按引导语核对前两项的归属
-/
def check_e2ed5c52b1e0_84 : Rule :=
  ⟨"本条例规定的面积和人数，除国家另有规定外，按照下列方式计算", .member, "专有部分面积，按照不动产登记簿记载的面积计算；尚未进行物权登记的，暂按测绘机构的实测面积计算；尚未进行实测的，暂按房屋买卖合同记载的面积计算", "业主人数，按照专有部分的数量计算，一个专有部分按照一人计算。但建设单位尚未出售和虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算"⟩
theorem rule_e2ed5c52b1e0_84 (e : Evidence) (i : Position) :
    review check_e2ed5c52b1e0_84 e i = .listed ↔
    e.applies check_e2ed5c52b1e0_84 i (words check_e2ed5c52b1e0_84 i) = .yes ∧
    e.fact check_e2ed5c52b1e0_84 i (words check_e2ed5c52b1e0_84 i) = .yes :=
  positive_iff check_e2ed5c52b1e0_84 e i
example : tests check_e2ed5c52b1e0_84 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十九条（节选）　违反本条例，有下列行为之一的单位或者个人，由当地教育行政部门责令改正，并视情节对直接责任人员给予行政处分：（一）不按规定开设或者随意停止体育课的。（二）未保证中小学生每天体育活动时间的。
按引导语核对前两项的归属
-/
def check_bb38994544c2_39 : Rule :=
  ⟨"违反本条例，有下列行为之一的单位或者个人，由当地教育行政部门责令改正，并视情节对直接责任人员给予行政处分", .member, "不按规定开设或者随意停止体育课的", "未保证中小学生每天体育活动时间的"⟩
theorem rule_bb38994544c2_39 (e : Evidence) (i : Position) :
    review check_bb38994544c2_39 e i = .listed ↔
    e.applies check_bb38994544c2_39 i (words check_bb38994544c2_39 i) = .yes ∧
    e.fact check_bb38994544c2_39 i (words check_bb38994544c2_39 i) = .yes :=
  positive_iff check_bb38994544c2_39 e i
example : tests check_bb38994544c2_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第四十二条（节选）　体育部门的工作人员在体育活动管理过程中有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）对将体育场所挪作他用等行为不予处罚、制止的。（二）体育行政执法人员在执行公务时，使用不正当方法，给国家和公民造成损失的。
按引导语核对前两项的归属
-/
def check_bb38994544c2_42 : Rule :=
  ⟨"体育部门的工作人员在体育活动管理过程中有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任", .member, "对将体育场所挪作他用等行为不予处罚、制止的", "体育行政执法人员在执行公务时，使用不正当方法，给国家和公民造成损失的"⟩
theorem rule_bb38994544c2_42 (e : Evidence) (i : Position) :
    review check_bb38994544c2_42 e i = .listed ↔
    e.applies check_bb38994544c2_42 i (words check_bb38994544c2_42 i) = .yes ∧
    e.fact check_bb38994544c2_42 i (words check_bb38994544c2_42 i) = .yes :=
  positive_iff check_bb38994544c2_42 e i
example : tests check_bb38994544c2_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第四十一条（节选）　散装水泥行政主管部门、散装水泥管理机构违反本条例规定，有下列行为之一的，给予批评教育；情节严重的，由有关部门按照管理权限对负有直接责任的主管人员和其他责任人员给予行政处分：（一）擅自改变专项资金征收范围、标准和对象的；（二）不按规定征收、使用和管理专项资金的；
按引导语核对前两项的归属
-/
def check_7511d632e827_41 : Rule :=
  ⟨"散装水泥行政主管部门、散装水泥管理机构违反本条例规定，有下列行为之一的，给予批评教育；情节严重的，由有关部门按照管理权限对负有直接责任的主管人员和其他责任人员给予行政处分", .member, "擅自改变专项资金征收范围、标准和对象的", "不按规定征收、使用和管理专项资金的"⟩
theorem rule_7511d632e827_41 (e : Evidence) (i : Position) :
    review check_7511d632e827_41 e i = .listed ↔
    e.applies check_7511d632e827_41 i (words check_7511d632e827_41 i) = .yes ∧
    e.fact check_7511d632e827_41 i (words check_7511d632e827_41 i) = .yes :=
  positive_iff check_7511d632e827_41 e i
example : tests check_7511d632e827_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第十七条（节选）　经营旅馆业的，应当遵守下列规定：（一）对旅客实行入住登记，查验有效身份证件，并按规定向公安机关报送相关信息。无身份证件的，经负责人同意，并立即报告当地公安机关；（二）洗浴等场所提供住宿服务的，超过零时对留宿人员应当登记，并按规定向公安机关报送相关信息；
按引导语核对前两项义务
-/
def check_864f6caba34a_17 : Rule :=
  ⟨"经营旅馆业的，应当遵守下列规定", .must, "对旅客实行入住登记，查验有效身份证件，并按规定向公安机关报送相关信息。无身份证件的，经负责人同意，并立即报告当地公安机关", "洗浴等场所提供住宿服务的，超过零时对留宿人员应当登记，并按规定向公安机关报送相关信息"⟩
theorem rule_864f6caba34a_17 (e : Evidence) (i : Position) :
    review check_864f6caba34a_17 e i = .fulfilled ↔
    e.applies check_864f6caba34a_17 i (words check_864f6caba34a_17 i) = .yes ∧
    e.fact check_864f6caba34a_17 i (words check_864f6caba34a_17 i) = .yes :=
  positive_iff check_864f6caba34a_17 e i
example : tests check_864f6caba34a_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第十六条（节选）　内部审计机构或者人员履行职责时，具有下列权限：（一）要求被审计单位报送生产、经营、财务收支计划，预算执行情况和决算，会计报表和其他有关文件、资料；（二）参加或者列席本单位及其所属单位的重大投资、资产处理、资金调度和其他重要经营决策等会议；
按引导语核对前两项的归属
-/
def check_b8a8b0246b34_16 : Rule :=
  ⟨"内部审计机构或者人员履行职责时，具有下列权限", .member, "要求被审计单位报送生产、经营、财务收支计划，预算执行情况和决算，会计报表和其他有关文件、资料", "参加或者列席本单位及其所属单位的重大投资、资产处理、资金调度和其他重要经营决策等会议"⟩
theorem rule_b8a8b0246b34_16 (e : Evidence) (i : Position) :
    review check_b8a8b0246b34_16 e i = .listed ↔
    e.applies check_b8a8b0246b34_16 i (words check_b8a8b0246b34_16 i) = .yes ∧
    e.fact check_b8a8b0246b34_16 i (words check_b8a8b0246b34_16 i) = .yes :=
  positive_iff check_b8a8b0246b34_16 e i
example : tests check_b8a8b0246b34_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十二条（节选）　农民专业合作社享受下列税收优惠：（一）销售本社成员生产的农产品视同农业生产者销售自产农产品，免征增值税；（二）增值税一般纳税人从农民专业合作社购进的免税农产品，可以按13%扣除率计算抵扣增值税进项税额；
按引导语核对前两项的归属
-/
def check_6d6745983cbc_22 : Rule :=
  ⟨"农民专业合作社享受下列税收优惠", .member, "销售本社成员生产的农产品视同农业生产者销售自产农产品，免征增值税", "增值税一般纳税人从农民专业合作社购进的免税农产品，可以按13%扣除率计算抵扣增值税进项税额"⟩
theorem rule_6d6745983cbc_22 (e : Evidence) (i : Position) :
    review check_6d6745983cbc_22 e i = .listed ↔
    e.applies check_6d6745983cbc_22 i (words check_6d6745983cbc_22 i) = .yes ∧
    e.fact check_6d6745983cbc_22 i (words check_6d6745983cbc_22 i) = .yes :=
  positive_iff check_6d6745983cbc_22 e i
example : tests check_6d6745983cbc_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十八条（节选）　农民专业合作社的理事长、理事和管理人员有下列行为之一，构成犯罪的，依法追究刑事责任；给农民专业合作社及其成员造成损失的，依法承担赔偿责任：（一）弄虚作假，套取国家财政直接补助资金的；（二）侵占、挪用、私分农民专业合作社财产的；
按引导语核对前两项的归属
-/
def check_6d6745983cbc_28 : Rule :=
  ⟨"农民专业合作社的理事长、理事和管理人员有下列行为之一，构成犯罪的，依法追究刑事责任；给农民专业合作社及其成员造成损失的，依法承担赔偿责任", .member, "弄虚作假，套取国家财政直接补助资金的", "侵占、挪用、私分农民专业合作社财产的"⟩
theorem rule_6d6745983cbc_28 (e : Evidence) (i : Position) :
    review check_6d6745983cbc_28 e i = .listed ↔
    e.applies check_6d6745983cbc_28 i (words check_6d6745983cbc_28 i) = .yes ∧
    e.fact check_6d6745983cbc_28 i (words check_6d6745983cbc_28 i) = .yes :=
  positive_iff check_6d6745983cbc_28 e i
example : tests check_6d6745983cbc_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第四十二条（节选）　违反本条例规定，有下列行为之一的，由县以上水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施；逾期不恢复原状或者采取补救措施的，依法强制执行；造成损失的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）堆放阻碍农田水利工程设施蓄水、输水、排水的物体；（二）建设妨碍农田水利工程设施蓄水、输水、排水的建筑物和构筑物；
按引导语核对前两项的归属
-/
def check_342de8a767b8_42 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县以上水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施；逾期不恢复原状或者采取补救措施的，依法强制执行；造成损失的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "堆放阻碍农田水利工程设施蓄水、输水、排水的物体", "建设妨碍农田水利工程设施蓄水、输水、排水的建筑物和构筑物"⟩
theorem rule_342de8a767b8_42 (e : Evidence) (i : Position) :
    review check_342de8a767b8_42 e i = .listed ↔
    e.applies check_342de8a767b8_42 i (words check_342de8a767b8_42 i) = .yes ∧
    e.fact check_342de8a767b8_42 i (words check_342de8a767b8_42 i) = .yes :=
  positive_iff check_342de8a767b8_42 e i
example : tests check_342de8a767b8_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第九条（节选）　人力资源和社会保障行政部门对下列事项实施劳动保障监察：（一）劳动合同、集体合同订立和履行的情况；（二）用人单位遵守女职工、未成年工特殊劳动保护规定和禁止使用童工规定的情况；
按引导语核对前两项的归属
-/
def check_87247e0a3ac6_9 : Rule :=
  ⟨"人力资源和社会保障行政部门对下列事项实施劳动保障监察", .member, "劳动合同、集体合同订立和履行的情况", "用人单位遵守女职工、未成年工特殊劳动保护规定和禁止使用童工规定的情况"⟩
theorem rule_87247e0a3ac6_9 (e : Evidence) (i : Position) :
    review check_87247e0a3ac6_9 e i = .listed ↔
    e.applies check_87247e0a3ac6_9 i (words check_87247e0a3ac6_9 i) = .yes ∧
    e.fact check_87247e0a3ac6_9 i (words check_87247e0a3ac6_9 i) = .yes :=
  positive_iff check_87247e0a3ac6_9 e i
example : tests check_87247e0a3ac6_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十五条（节选）　选举办事处的任务：（一）指导选民小组的工作；（二）培训本选区宣传员、登记员和其他工作人员；
按引导语核对前两项的归属
-/
def check_187968d4aeae_15 : Rule :=
  ⟨"选举办事处的任务", .member, "指导选民小组的工作", "培训本选区宣传员、登记员和其他工作人员"⟩
theorem rule_187968d4aeae_15 (e : Evidence) (i : Position) :
    review check_187968d4aeae_15 e i = .listed ↔
    e.applies check_187968d4aeae_15 i (words check_187968d4aeae_15 i) = .yes ∧
    e.fact check_187968d4aeae_15 i (words check_187968d4aeae_15 i) = .yes :=
  positive_iff check_187968d4aeae_15 e i
example : tests check_187968d4aeae_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第三十条（节选）　有下列情形之一，且已经按照供电企业要求达到安全供电状态的，对居民用电户，供电企业应当立即恢复供电；对其他用电户，应当在二十四小时内恢复供电：（一）被中断供电的用电户停止窃电行为并承担了相应民事责任；（二）被中断供电的用电户依法提供了适当担保；
按引导语核对前两项的归属
-/
def check_ad98c66443ab_30 : Rule :=
  ⟨"有下列情形之一，且已经按照供电企业要求达到安全供电状态的，对居民用电户，供电企业应当立即恢复供电；对其他用电户，应当在二十四小时内恢复供电", .member, "被中断供电的用电户停止窃电行为并承担了相应民事责任", "被中断供电的用电户依法提供了适当担保"⟩
theorem rule_ad98c66443ab_30 (e : Evidence) (i : Position) :
    review check_ad98c66443ab_30 e i = .listed ↔
    e.applies check_ad98c66443ab_30 i (words check_ad98c66443ab_30 i) = .yes ∧
    e.fact check_ad98c66443ab_30 i (words check_ad98c66443ab_30 i) = .yes :=
  positive_iff check_ad98c66443ab_30 e i
example : tests check_ad98c66443ab_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第十七条（节选）　司法鉴定机构应当履行下列职责：（一）建立健全执业、收费、公示、鉴定材料、业务档案、财务、投诉处理等管理制度；（二）在登记的业务范围内接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定，按照规定或者约定的时限完成司法鉴定；
按引导语核对前两项义务
-/
def check_a7757cac9279_17 : Rule :=
  ⟨"司法鉴定机构应当履行下列职责", .must, "建立健全执业、收费、公示、鉴定材料、业务档案、财务、投诉处理等管理制度", "在登记的业务范围内接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定，按照规定或者约定的时限完成司法鉴定"⟩
theorem rule_a7757cac9279_17 (e : Evidence) (i : Position) :
    review check_a7757cac9279_17 e i = .fulfilled ↔
    e.applies check_a7757cac9279_17 i (words check_a7757cac9279_17 i) = .yes ∧
    e.fact check_a7757cac9279_17 i (words check_a7757cac9279_17 i) = .yes :=
  positive_iff check_a7757cac9279_17 e i
example : tests check_a7757cac9279_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第四十二条（节选）　违反本条例规定，司法鉴定机构有下列情形之一的，由省或市（地）司法行政部门依法给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，由省司法行政部门撤销登记：（一）因违反执业纪律、操作规范等给当事人合法权益造成重大损失的；（二）具有本条例第四十条规定的情形之一，并造成严重后果的；
按引导语核对前两项的归属
-/
def check_a7757cac9279_42 : Rule :=
  ⟨"违反本条例规定，司法鉴定机构有下列情形之一的，由省或市（地）司法行政部门依法给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，由省司法行政部门撤销登记", .member, "因违反执业纪律、操作规范等给当事人合法权益造成重大损失的", "具有本条例第四十条规定的情形之一，并造成严重后果的"⟩
theorem rule_a7757cac9279_42 (e : Evidence) (i : Position) :
    review check_a7757cac9279_42 e i = .listed ↔
    e.applies check_a7757cac9279_42 i (words check_a7757cac9279_42 i) = .yes ∧
    e.fact check_a7757cac9279_42 i (words check_a7757cac9279_42 i) = .yes :=
  positive_iff check_a7757cac9279_42 e i
example : tests check_a7757cac9279_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第四十六条（节选）　司法行政部门工作人员和其他国家机关的工作人员在司法鉴定管理工作中有下列行为的，依法给予处分；涉嫌犯罪的，移送司法机关：（一）批准申报材料不符合本条例要求的司法鉴定机构或者司法鉴定人从事司法鉴定业务的；（二）故意拖延不批准符合条件的司法鉴定机构或者司法鉴定人从事司法鉴定业务的申请的；
按引导语核对前两项的归属
-/
def check_a7757cac9279_46 : Rule :=
  ⟨"司法行政部门工作人员和其他国家机关的工作人员在司法鉴定管理工作中有下列行为的，依法给予处分；涉嫌犯罪的，移送司法机关", .member, "批准申报材料不符合本条例要求的司法鉴定机构或者司法鉴定人从事司法鉴定业务的", "故意拖延不批准符合条件的司法鉴定机构或者司法鉴定人从事司法鉴定业务的申请的"⟩
theorem rule_a7757cac9279_46 (e : Evidence) (i : Position) :
    review check_a7757cac9279_46 e i = .listed ↔
    e.applies check_a7757cac9279_46 i (words check_a7757cac9279_46 i) = .yes ∧
    e.fact check_a7757cac9279_46 i (words check_a7757cac9279_46 i) = .yes :=
  positive_iff check_a7757cac9279_46 e i
example : tests check_a7757cac9279_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第五条（节选）　人大常委会审议下列事项，可以作出决定决议：（一）法律、法规执行情况；（二）人民代表大会及其常务委员会决定决议的执行情况；
按引导语核对前两项的归属
-/
def check_bfd7338bf585_5 : Rule :=
  ⟨"人大常委会审议下列事项，可以作出决定决议", .member, "法律、法规执行情况", "人民代表大会及其常务委员会决定决议的执行情况"⟩
theorem rule_bfd7338bf585_5 (e : Evidence) (i : Position) :
    review check_bfd7338bf585_5 e i = .listed ↔
    e.applies check_bfd7338bf585_5 i (words check_bfd7338bf585_5 i) = .yes ∧
    e.fact check_bfd7338bf585_5 i (words check_bfd7338bf585_5 i) = .yes :=
  positive_iff check_bfd7338bf585_5 e i
example : tests check_bfd7338bf585_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第八条（节选）　哲学社会科学普及的主要形式包括：（一）举办哲学社会科学讲座、论坛、培训、研讨会、座谈会、报告会、读书会、成果展示、知识竞赛、文艺演出、交流合作等活动；（二）编写、制作、出版、评选、推荐哲学社会科学普及图书、期刊、音像制品和电子出版物等；
按引导语核对前两项的归属
-/
def check_0f36afe8b8b3_8 : Rule :=
  ⟨"哲学社会科学普及的主要形式包括", .member, "举办哲学社会科学讲座、论坛、培训、研讨会、座谈会、报告会、读书会、成果展示、知识竞赛、文艺演出、交流合作等活动", "编写、制作、出版、评选、推荐哲学社会科学普及图书、期刊、音像制品和电子出版物等"⟩
theorem rule_0f36afe8b8b3_8 (e : Evidence) (i : Position) :
    review check_0f36afe8b8b3_8 e i = .listed ↔
    e.applies check_0f36afe8b8b3_8 i (words check_0f36afe8b8b3_8 i) = .yes ∧
    e.fact check_0f36afe8b8b3_8 i (words check_0f36afe8b8b3_8 i) = .yes :=
  positive_iff check_0f36afe8b8b3_8 e i
example : tests check_0f36afe8b8b3_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十一条（节选）　市容环境卫生责任区的责任要求：（一）保持市容整洁，无乱设摊、乱搭建、乱吊挂、乱堆放等行为。（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹、渣土。
按引导语核对前两项的归属
-/
def check_0de4efdd2590_11 : Rule :=
  ⟨"市容环境卫生责任区的责任要求", .member, "保持市容整洁，无乱设摊、乱搭建、乱吊挂、乱堆放等行为", "保持环境卫生整洁，无暴露垃圾、粪便、污水、污迹、渣土"⟩
theorem rule_0de4efdd2590_11 (e : Evidence) (i : Position) :
    review check_0de4efdd2590_11 e i = .listed ↔
    e.applies check_0de4efdd2590_11 i (words check_0de4efdd2590_11 i) = .yes ∧
    e.fact check_0de4efdd2590_11 i (words check_0de4efdd2590_11 i) = .yes :=
  positive_iff check_0de4efdd2590_11 e i
example : tests check_0de4efdd2590_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十五条（节选）　道路设施应当符合以下规定：（一）车行道和人行道路面平整，道路无障碍设施及路边石完好。（二）立交桥、人行过街天桥和地下通道设施完好。
按引导语核对前两项义务
-/
def check_0de4efdd2590_15 : Rule :=
  ⟨"道路设施应当符合以下规定", .must, "车行道和人行道路面平整，道路无障碍设施及路边石完好", "立交桥、人行过街天桥和地下通道设施完好"⟩
theorem rule_0de4efdd2590_15 (e : Evidence) (i : Position) :
    review check_0de4efdd2590_15 e i = .fulfilled ↔
    e.applies check_0de4efdd2590_15 i (words check_0de4efdd2590_15 i) = .yes ∧
    e.fact check_0de4efdd2590_15 i (words check_0de4efdd2590_15 i) = .yes :=
  positive_iff check_0de4efdd2590_15 e i
example : tests check_0de4efdd2590_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十九条（节选）　禁止下列影响环境卫生的行为：（一）随地吐痰、便溺。（二）乱扔果皮、纸屑、烟蒂、口香糖、塑料袋等废弃物。
按引导语核对前两项禁止事项
-/
def check_0de4efdd2590_39 : Rule :=
  ⟨"禁止下列影响环境卫生的行为", .ban, "随地吐痰、便溺", "乱扔果皮、纸屑、烟蒂、口香糖、塑料袋等废弃物"⟩
theorem rule_0de4efdd2590_39 (e : Evidence) (i : Position) :
    review check_0de4efdd2590_39 e i = .prohibited ↔
    e.applies check_0de4efdd2590_39 i (words check_0de4efdd2590_39 i) = .yes ∧
    e.fact check_0de4efdd2590_39 i (words check_0de4efdd2590_39 i) = .yes :=
  positive_iff check_0de4efdd2590_39 e i
example : tests check_0de4efdd2590_39 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第四十三条（节选）　城市市容环境卫生行政执法人员在执法过程中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依照法定权限和程序执法的。（二）利用职权乱收费、乱罚款、乱采取行政强制措施的。
按引导语核对前两项的归属
-/
def check_0de4efdd2590_43 : Rule :=
  ⟨"城市市容环境卫生行政执法人员在执法过程中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "未依照法定权限和程序执法的", "利用职权乱收费、乱罚款、乱采取行政强制措施的"⟩
theorem rule_0de4efdd2590_43 (e : Evidence) (i : Position) :
    review check_0de4efdd2590_43 e i = .listed ↔
    e.applies check_0de4efdd2590_43 i (words check_0de4efdd2590_43 i) = .yes ∧
    e.fact check_0de4efdd2590_43 i (words check_0de4efdd2590_43 i) = .yes :=
  positive_iff check_0de4efdd2590_43 e i
example : tests check_0de4efdd2590_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第十条（节选）　高空气象站、大气本底站、气象雷达站、酸雨站、雷电监测站等特种气象探测环境，除符合本办法第九条规定的保护范围外，实行特殊保护：（一）天气雷达天线与周围障碍物的仰角小于0.5度；（二）观测场主导风向上风方5公里内无大型污染排放源；
按引导语核对前两项的归属
-/
def check_7e0b5c96dda3_10 : Rule :=
  ⟨"高空气象站、大气本底站、气象雷达站、酸雨站、雷电监测站等特种气象探测环境，除符合本办法第九条规定的保护范围外，实行特殊保护", .member, "天气雷达天线与周围障碍物的仰角小于0.5度", "观测场主导风向上风方5公里内无大型污染排放源"⟩
theorem rule_7e0b5c96dda3_10 (e : Evidence) (i : Position) :
    review check_7e0b5c96dda3_10 e i = .listed ↔
    e.applies check_7e0b5c96dda3_10 i (words check_7e0b5c96dda3_10 i) = .yes ∧
    e.fact check_7e0b5c96dda3_10 i (words check_7e0b5c96dda3_10 i) = .yes :=
  positive_iff check_7e0b5c96dda3_10 e i
example : tests check_7e0b5c96dda3_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十条（节选）　经省级审定的主要农作物品种和林木良种，具有下列情形之一的，经省农作物品种审定委员会、省林木品种审定委员会审核确认后，撤销审定，由省种子管理部门予以公告，停止推广、销售：（一）使用过程中出现不可克服严重缺陷的；（二）种性严重退化或者失去利用价值的；
按引导语核对前两项的归属
-/
def check_9c206fe880b5_10 : Rule :=
  ⟨"经省级审定的主要农作物品种和林木良种，具有下列情形之一的，经省农作物品种审定委员会、省林木品种审定委员会审核确认后，撤销审定，由省种子管理部门予以公告，停止推广、销售", .member, "使用过程中出现不可克服严重缺陷的", "种性严重退化或者失去利用价值的"⟩
theorem rule_9c206fe880b5_10 (e : Evidence) (i : Position) :
    review check_9c206fe880b5_10 e i = .listed ↔
    e.applies check_9c206fe880b5_10 i (words check_9c206fe880b5_10 i) = .yes ∧
    e.fact check_9c206fe880b5_10 i (words check_9c206fe880b5_10 i) = .yes :=
  positive_iff check_9c206fe880b5_10 e i
example : tests check_9c206fe880b5_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第十七条（节选）　县级以上教育督导机构对本行政区域内学校实施的教育督导，包括下列事项：（一）党的建设，党建带团建、队建，以及思想政治和意识形态工作情况；（二）坚持立德树人，实施素质教育，开展学生综合素质评价，促进学生德智体美劳全面发展情况；
按引导语核对前两项的归属
-/
def check_48947e66ee34_17 : Rule :=
  ⟨"县级以上教育督导机构对本行政区域内学校实施的教育督导，包括下列事项", .member, "党的建设，党建带团建、队建，以及思想政治和意识形态工作情况", "坚持立德树人，实施素质教育，开展学生综合素质评价，促进学生德智体美劳全面发展情况"⟩
theorem rule_48947e66ee34_17 (e : Evidence) (i : Position) :
    review check_48947e66ee34_17 e i = .listed ↔
    e.applies check_48947e66ee34_17 i (words check_48947e66ee34_17 i) = .yes ∧
    e.fact check_48947e66ee34_17 i (words check_48947e66ee34_17 i) = .yes :=
  positive_iff check_48947e66ee34_17 e i
example : tests check_48947e66ee34_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第三十一条（节选）　文明单位有下列情形之一的，由命名机关撤销其荣誉称号：（一）领导班子成员有严重违纪、违法犯罪行为被追究责任的，或者职工违法犯罪被追究刑事责任数量超过规定标准的。（二）单位或者单位法定代表人被列为失信联合惩戒对象或者被列入严重失信违法名录的。
按引导语核对前两项的归属
-/
def check_199f3cada03f_31 : Rule :=
  ⟨"文明单位有下列情形之一的，由命名机关撤销其荣誉称号", .member, "领导班子成员有严重违纪、违法犯罪行为被追究责任的，或者职工违法犯罪被追究刑事责任数量超过规定标准的", "单位或者单位法定代表人被列为失信联合惩戒对象或者被列入严重失信违法名录的"⟩
theorem rule_199f3cada03f_31 (e : Evidence) (i : Position) :
    review check_199f3cada03f_31 e i = .listed ↔
    e.applies check_199f3cada03f_31 i (words check_199f3cada03f_31 i) = .yes ∧
    e.fact check_199f3cada03f_31 i (words check_199f3cada03f_31 i) = .yes :=
  positive_iff check_199f3cada03f_31 e i
example : tests check_199f3cada03f_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第五条（节选）　森林防火指挥机构的主要职责是：（一）负责森林防火法律、法规的宣传和组织实施；（二）协调解决本辖区部门之间、地区之间有关森林防火的重大问题；
按引导语核对前两项义务
-/
def check_ca5fde6b4452_5 : Rule :=
  ⟨"森林防火指挥机构的主要职责是", .must, "负责森林防火法律、法规的宣传和组织实施", "协调解决本辖区部门之间、地区之间有关森林防火的重大问题"⟩
theorem rule_ca5fde6b4452_5 (e : Evidence) (i : Position) :
    review check_ca5fde6b4452_5 e i = .fulfilled ↔
    e.applies check_ca5fde6b4452_5 i (words check_ca5fde6b4452_5 i) = .yes ∧
    e.fact check_ca5fde6b4452_5 i (words check_ca5fde6b4452_5 i) = .yes :=
  positive_iff check_ca5fde6b4452_5 e i
example : tests check_ca5fde6b4452_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十五条（节选）　医疗保健机构应当为育龄妇女和孕产妇提供以孕产期保健为主要内容的生殖健康保健服务：（一）为孕育健康后代提供医学指导与咨询；（二）为孕妇提供系统保健服务，对高危孕妇进行重点管理；
按引导语核对前两项的归属
-/
def check_2faecfb8e650_15 : Rule :=
  ⟨"医疗保健机构应当为育龄妇女和孕产妇提供以孕产期保健为主要内容的生殖健康保健服务", .member, "为孕育健康后代提供医学指导与咨询", "为孕妇提供系统保健服务，对高危孕妇进行重点管理"⟩
theorem rule_2faecfb8e650_15 (e : Evidence) (i : Position) :
    review check_2faecfb8e650_15 e i = .listed ↔
    e.applies check_2faecfb8e650_15 i (words check_2faecfb8e650_15 i) = .yes ∧
    e.fact check_2faecfb8e650_15 i (words check_2faecfb8e650_15 i) = .yes :=
  positive_iff check_2faecfb8e650_15 e i
example : tests check_2faecfb8e650_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第二十七条（节选）　医疗保健机构应当为婴幼儿提供下列服务：（一）母乳喂养、合理膳食和科学育儿的宣传、教育、咨询与指导；（二）对新生儿进行家庭访视；
按引导语核对前两项义务
-/
def check_2faecfb8e650_27 : Rule :=
  ⟨"医疗保健机构应当为婴幼儿提供下列服务", .must, "母乳喂养、合理膳食和科学育儿的宣传、教育、咨询与指导", "对新生儿进行家庭访视"⟩
theorem rule_2faecfb8e650_27 (e : Evidence) (i : Position) :
    review check_2faecfb8e650_27 e i = .fulfilled ↔
    e.applies check_2faecfb8e650_27 i (words check_2faecfb8e650_27 i) = .yes ∧
    e.fact check_2faecfb8e650_27 i (words check_2faecfb8e650_27 i) = .yes :=
  positive_iff check_2faecfb8e650_27 e i
example : tests check_2faecfb8e650_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三十六条（节选）　凡开展母婴保健专项技术服务的机构，应当获得卫生和计划生育行政部门颁发的医疗机构执业许可证，并按下列审批程序取得母婴保健技术服务执业许可证后，方可从业：（一）开展结扎手术、助产技术、终止妊娠手术，应当经县级以上卫生和计划生育行政部门审批；（二）开展婚前医学检查，应当经市行署级以上卫生和计划生育行政部门审批；
按引导语核对前两项的归属
-/
def check_2faecfb8e650_36 : Rule :=
  ⟨"凡开展母婴保健专项技术服务的机构，应当获得卫生和计划生育行政部门颁发的医疗机构执业许可证，并按下列审批程序取得母婴保健技术服务执业许可证后，方可从业", .member, "开展结扎手术、助产技术、终止妊娠手术，应当经县级以上卫生和计划生育行政部门审批", "开展婚前医学检查，应当经市行署级以上卫生和计划生育行政部门审批"⟩
theorem rule_2faecfb8e650_36 (e : Evidence) (i : Position) :
    review check_2faecfb8e650_36 e i = .listed ↔
    e.applies check_2faecfb8e650_36 i (words check_2faecfb8e650_36 i) = .yes ∧
    e.fact check_2faecfb8e650_36 i (words check_2faecfb8e650_36 i) = .yes :=
  positive_iff check_2faecfb8e650_36 e i
example : tests check_2faecfb8e650_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第五十五条（节选）　卫生和计划生育行政部门及其工作人员、母婴保健监督员在母婴保健工作中玩忽职守、徇私舞弊、滥用职权，有下列情形之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）未履行法定职责造成后果的；（二）违法实施行政许可的；
按引导语核对前两项的归属
-/
def check_2faecfb8e650_55 : Rule :=
  ⟨"卫生和计划生育行政部门及其工作人员、母婴保健监督员在母婴保健工作中玩忽职守、徇私舞弊、滥用职权，有下列情形之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任", .member, "未履行法定职责造成后果的", "违法实施行政许可的"⟩
theorem rule_2faecfb8e650_55 (e : Evidence) (i : Position) :
    review check_2faecfb8e650_55 e i = .listed ↔
    e.applies check_2faecfb8e650_55 i (words check_2faecfb8e650_55 i) = .yes ∧
    e.fact check_2faecfb8e650_55 i (words check_2faecfb8e650_55 i) = .yes :=
  positive_iff check_2faecfb8e650_55 e i
example : tests check_2faecfb8e650_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第五十三条（节选）　民办学校有下列行为之一的，由审批机关责令限期改正，并予以警告；逾期未改正的，责令停止招生；情节严重，造成恶劣社会影响的，吊销办学许可证：（一）将承担的教育教学任务转交给其他组织或者个人的；（二）减少教学课时，未按教学计划开展教育教学活动，导致教学质量低下的；
按引导语核对前两项的归属
-/
def check_22f965fc617c_53 : Rule :=
  ⟨"民办学校有下列行为之一的，由审批机关责令限期改正，并予以警告；逾期未改正的，责令停止招生；情节严重，造成恶劣社会影响的，吊销办学许可证", .member, "将承担的教育教学任务转交给其他组织或者个人的", "减少教学课时，未按教学计划开展教育教学活动，导致教学质量低下的"⟩
theorem rule_22f965fc617c_53 (e : Evidence) (i : Position) :
    review check_22f965fc617c_53 e i = .listed ↔
    e.applies check_22f965fc617c_53 i (words check_22f965fc617c_53 i) = .yes ∧
    e.fact check_22f965fc617c_53 i (words check_22f965fc617c_53 i) = .yes :=
  positive_iff check_22f965fc617c_53 e i
example : tests check_22f965fc617c_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第四十五条（节选）　本条例中下列用语的含义：（一）畜禽养殖户，是指生猪年出栏不低于五十头，奶牛年存栏不低于五头，肉牛年出栏不低于十头，蛋鸡、鸭、鹅年存栏不低于五百羽，肉鸡、鸭、鹅年存栏不低于两千羽，且未达到畜禽养殖场规模标准的养殖户。其他畜种由设区的市级人民政府自行划定标准。（二）畜禽散养密集区，是指以行政村为单元，单元内未达到畜禽养殖场规模标准的养殖户畜禽养殖总量与土地面积的比值超过县级人民政府确定的限制比值的区域。
按引导语核对前两项的归属
-/
def check_2c25f6946a96_45 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "畜禽养殖户，是指生猪年出栏不低于五十头，奶牛年存栏不低于五头，肉牛年出栏不低于十头，蛋鸡、鸭、鹅年存栏不低于五百羽，肉鸡、鸭、鹅年存栏不低于两千羽，且未达到畜禽养殖场规模标准的养殖户。其他畜种由设区的市级人民政府自行划定标准", "畜禽散养密集区，是指以行政村为单元，单元内未达到畜禽养殖场规模标准的养殖户畜禽养殖总量与土地面积的比值超过县级人民政府确定的限制比值的区域"⟩
theorem rule_2c25f6946a96_45 (e : Evidence) (i : Position) :
    review check_2c25f6946a96_45 e i = .listed ↔
    e.applies check_2c25f6946a96_45 i (words check_2c25f6946a96_45 i) = .yes ∧
    e.fact check_2c25f6946a96_45 i (words check_2c25f6946a96_45 i) = .yes :=
  positive_iff check_2c25f6946a96_45 e i
example : tests check_2c25f6946a96_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第十五条（节选）　河道管理范围内禁止从事下列行为：（一）建设妨碍行洪的建筑物、构筑物；（二）修建围堤、阻水渠道、阻水道路；
按引导语核对前两项禁止事项
-/
def check_e30c4a30459d_15 : Rule :=
  ⟨"河道管理范围内禁止从事下列行为", .ban, "建设妨碍行洪的建筑物、构筑物", "修建围堤、阻水渠道、阻水道路"⟩
theorem rule_e30c4a30459d_15 (e : Evidence) (i : Position) :
    review check_e30c4a30459d_15 e i = .prohibited ↔
    e.applies check_e30c4a30459d_15 i (words check_e30c4a30459d_15 i) = .yes ∧
    e.fact check_e30c4a30459d_15 i (words check_e30c4a30459d_15 i) = .yes :=
  positive_iff check_e30c4a30459d_15 e i
example : tests check_e30c4a30459d_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第二十六条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_f3f7af0b30d0_26 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_f3f7af0b30d0_26 (e : Evidence) (i : Position) :
    review check_f3f7af0b30d0_26 e i = .listed ↔
    e.applies check_f3f7af0b30d0_26 i (words check_f3f7af0b30d0_26 i) = .yes ∧
    e.fact check_f3f7af0b30d0_26 i (words check_f3f7af0b30d0_26 i) = .yes :=
  positive_iff check_f3f7af0b30d0_26 e i
example : tests check_f3f7af0b30d0_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十六条（节选）　经营者在提供商品或者服务时，不得有下列欺诈行为：（一）与人合谋或者雇佣他人进行销售诱导;（二）采用虚构交易、虚标成交量、虚假评论等方式进行销售诱导;
按引导语核对前两项禁止事项
-/
def check_5f56872ff003_16 : Rule :=
  ⟨"经营者在提供商品或者服务时，不得有下列欺诈行为", .ban, "与人合谋或者雇佣他人进行销售诱导", "采用虚构交易、虚标成交量、虚假评论等方式进行销售诱导"⟩
theorem rule_5f56872ff003_16 (e : Evidence) (i : Position) :
    review check_5f56872ff003_16 e i = .prohibited ↔
    e.applies check_5f56872ff003_16 i (words check_5f56872ff003_16 i) = .yes ∧
    e.fact check_5f56872ff003_16 i (words check_5f56872ff003_16 i) = .yes :=
  positive_iff check_5f56872ff003_16 e i
example : tests check_5f56872ff003_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四十四条（节选）　经营者以格式条款、通知、声明、店堂告示等方式为消费者提供商品或者服务时，对与消费者有重大利害关系的内容，应当用显著方式提示消费者，并按照消费者的要求予以说明，不得作出含有下列内容的规定：（一）免除或者部分免除经营者对其提供的商品或者服务应当承担的修理、重作、更换、退货、退还货款和服务费用或者赔偿损失等责任；（二）排除或者限制消费者提出修理、重作、更换、退货、退还货款和服务费用或者赔偿损失以及获得违约金和其他合理赔偿的权利；
按引导语核对前两项的归属
-/
def check_5f56872ff003_44 : Rule :=
  ⟨"经营者以格式条款、通知、声明、店堂告示等方式为消费者提供商品或者服务时，对与消费者有重大利害关系的内容，应当用显著方式提示消费者，并按照消费者的要求予以说明，不得作出含有下列内容的规定", .member, "免除或者部分免除经营者对其提供的商品或者服务应当承担的修理、重作、更换、退货、退还货款和服务费用或者赔偿损失等责任", "排除或者限制消费者提出修理、重作、更换、退货、退还货款和服务费用或者赔偿损失以及获得违约金和其他合理赔偿的权利"⟩
theorem rule_5f56872ff003_44 (e : Evidence) (i : Position) :
    review check_5f56872ff003_44 e i = .listed ↔
    e.applies check_5f56872ff003_44 i (words check_5f56872ff003_44 i) = .yes ∧
    e.fact check_5f56872ff003_44 i (words check_5f56872ff003_44 i) = .yes :=
  positive_iff check_5f56872ff003_44 e i
example : tests check_5f56872ff003_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第七十一条（节选）　有关行政部门及其工作人员、消费者协会及其工作人员违反本条例规定，有下列行为之一的，由有关部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）应当受理消费者投诉未依法受理的；（二）受理消费者投诉后，未在法定期限内办理的；
按引导语核对前两项的归属
-/
def check_5f56872ff003_71 : Rule :=
  ⟨"有关行政部门及其工作人员、消费者协会及其工作人员违反本条例规定，有下列行为之一的，由有关部门依法给予处分；构成犯罪的，依法追究刑事责任", .member, "应当受理消费者投诉未依法受理的", "受理消费者投诉后，未在法定期限内办理的"⟩
theorem rule_5f56872ff003_71 (e : Evidence) (i : Position) :
    review check_5f56872ff003_71 e i = .listed ↔
    e.applies check_5f56872ff003_71 i (words check_5f56872ff003_71 i) = .yes ∧
    e.fact check_5f56872ff003_71 i (words check_5f56872ff003_71 i) = .yes :=
  positive_iff check_5f56872ff003_71 e i
example : tests check_5f56872ff003_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十二条（节选）　在全省境内实行如下爱国卫生制度:（一）每年春秋两季开展爱国卫生月活动;（二）城市、城镇各单位实行门前清扫保洁、绿化、美化、卫生秩序三包制度和周末卫生日制度;
按引导语核对前两项的归属
-/
def check_7ef417de5629_12 : Rule :=
  ⟨"在全省境内实行如下爱国卫生制度", .member, "每年春秋两季开展爱国卫生月活动", "城市、城镇各单位实行门前清扫保洁、绿化、美化、卫生秩序三包制度和周末卫生日制度"⟩
theorem rule_7ef417de5629_12 (e : Evidence) (i : Position) :
    review check_7ef417de5629_12 e i = .listed ↔
    e.applies check_7ef417de5629_12 i (words check_7ef417de5629_12 i) = .yes ∧
    e.fact check_7ef417de5629_12 i (words check_7ef417de5629_12 i) = .yes :=
  positive_iff check_7ef417de5629_12 e i
example : tests check_7ef417de5629_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第十一条（节选）　任何单位和个人不得有下列行为：（一）拼装电动车的;（二）在电动车上加装座位、伞具、车篷（厢）、高分贝音响、高强度照明装置的;
按引导语核对前两项禁止事项
-/
def check_687c4032369b_11 : Rule :=
  ⟨"任何单位和个人不得有下列行为", .ban, "拼装电动车的", "在电动车上加装座位、伞具、车篷（厢）、高分贝音响、高强度照明装置的"⟩
theorem rule_687c4032369b_11 (e : Evidence) (i : Position) :
    review check_687c4032369b_11 e i = .prohibited ↔
    e.applies check_687c4032369b_11 i (words check_687c4032369b_11 i) = .yes ∧
    e.fact check_687c4032369b_11 i (words check_687c4032369b_11 i) = .yes :=
  positive_iff check_687c4032369b_11 e i
example : tests check_687c4032369b_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第三十一条（节选）　电梯维护保养单位发现有下列影响电梯安全使用情形之一的，应当书面告知电梯使用单位，并向所在地负责特种设备安全监督管理的部门报告：（一）使用未依法办理使用登记电梯的；（二）使用未经检验或者检验不合格电梯的；
按引导语核对前两项的归属
-/
def check_d706d33accc0_31 : Rule :=
  ⟨"电梯维护保养单位发现有下列影响电梯安全使用情形之一的，应当书面告知电梯使用单位，并向所在地负责特种设备安全监督管理的部门报告", .member, "使用未依法办理使用登记电梯的", "使用未经检验或者检验不合格电梯的"⟩
theorem rule_d706d33accc0_31 (e : Evidence) (i : Position) :
    review check_d706d33accc0_31 e i = .listed ↔
    e.applies check_d706d33accc0_31 i (words check_d706d33accc0_31 i) = .yes ∧
    e.fact check_d706d33accc0_31 i (words check_d706d33accc0_31 i) = .yes :=
  positive_iff check_d706d33accc0_31 e i
example : tests check_d706d33accc0_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第五十条（节选）　自然人、法人或者非法人组织有下列失信行为之一的，负有知识产权管理职责的部门应当将其列入严重失信主体名单：（一）实施侵犯商业秘密，故意侵犯知识产权，提交非正常专利申请、恶意注册商标申请损害社会公共利益，从事专利、商标代理严重违法活动等破坏公平竞争秩序和扰乱市场秩序的违法行为，受到较重行政处罚的；（二）有能力履行但拒不履行生效的涉及知识产权的司法裁判文书，仲裁文书，行政处罚、行政裁决等行政决定文书的行为；
按引导语核对前两项的归属
-/
def check_7035628d2f11_50 : Rule :=
  ⟨"自然人、法人或者非法人组织有下列失信行为之一的，负有知识产权管理职责的部门应当将其列入严重失信主体名单", .member, "实施侵犯商业秘密，故意侵犯知识产权，提交非正常专利申请、恶意注册商标申请损害社会公共利益，从事专利、商标代理严重违法活动等破坏公平竞争秩序和扰乱市场秩序的违法行为，受到较重行政处罚的", "有能力履行但拒不履行生效的涉及知识产权的司法裁判文书，仲裁文书，行政处罚、行政裁决等行政决定文书的行为"⟩
theorem rule_7035628d2f11_50 (e : Evidence) (i : Position) :
    review check_7035628d2f11_50 e i = .listed ↔
    e.applies check_7035628d2f11_50 i (words check_7035628d2f11_50 i) = .yes ∧
    e.fact check_7035628d2f11_50 i (words check_7035628d2f11_50 i) = .yes :=
  positive_iff check_7035628d2f11_50 e i
example : tests check_7035628d2f11_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第二十九条（节选）　信用主体有下列严重失信行为之一的，应当纳入严重失信主体名单：（一）行政机关不履行法定职责或者通过招商引资、政府采购、政府投资项目招标投标、公共资源交易等活动产生的约定义务且情节严重的行为；（二）国家机关、国有企事业单位或者大型企业不履行及时支付中小微企业款项义务且情节严重的行为；
按引导语核对前两项的归属
-/
def check_2d20dc786b57_29 : Rule :=
  ⟨"信用主体有下列严重失信行为之一的，应当纳入严重失信主体名单", .member, "行政机关不履行法定职责或者通过招商引资、政府采购、政府投资项目招标投标、公共资源交易等活动产生的约定义务且情节严重的行为", "国家机关、国有企事业单位或者大型企业不履行及时支付中小微企业款项义务且情节严重的行为"⟩
theorem rule_2d20dc786b57_29 (e : Evidence) (i : Position) :
    review check_2d20dc786b57_29 e i = .listed ↔
    e.applies check_2d20dc786b57_29 i (words check_2d20dc786b57_29 i) = .yes ∧
    e.fact check_2d20dc786b57_29 i (words check_2d20dc786b57_29 i) = .yes :=
  positive_iff check_2d20dc786b57_29 e i
example : tests check_2d20dc786b57_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第五十一条（节选）　违反本条例规定，公共信用信息提供单位、公共信用工作机构及其工作人员有下列行为之一的，由有权机关责令改正；情节严重的，对主要负责人、主管负责人和其他直接责任人依法给予处分：（一）未按照规定采集、归集、共享、开放、应用公共信用信息的；（二）未按照规定认定严重失信主体的；
按引导语核对前两项的归属
-/
def check_2d20dc786b57_51 : Rule :=
  ⟨"违反本条例规定，公共信用信息提供单位、公共信用工作机构及其工作人员有下列行为之一的，由有权机关责令改正；情节严重的，对主要负责人、主管负责人和其他直接责任人依法给予处分", .member, "未按照规定采集、归集、共享、开放、应用公共信用信息的", "未按照规定认定严重失信主体的"⟩
theorem rule_2d20dc786b57_51 (e : Evidence) (i : Position) :
    review check_2d20dc786b57_51 e i = .listed ↔
    e.applies check_2d20dc786b57_51 i (words check_2d20dc786b57_51 i) = .yes ∧
    e.fact check_2d20dc786b57_51 i (words check_2d20dc786b57_51 i) = .yes :=
  positive_iff check_2d20dc786b57_51 e i
example : tests check_2d20dc786b57_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第十一条（节选）　县级以上社会治安综合治理委员会主要职责:（一）贯彻执行社会治安综合治理法律、法规和方针政策；（二）研究部署本地区社会治安综合治理工作，并监督指导实施；
按引导语核对前两项义务
-/
def check_ee201675896d_11 : Rule :=
  ⟨"县级以上社会治安综合治理委员会主要职责", .must, "贯彻执行社会治安综合治理法律、法规和方针政策", "研究部署本地区社会治安综合治理工作，并监督指导实施"⟩
theorem rule_ee201675896d_11 (e : Evidence) (i : Position) :
    review check_ee201675896d_11 e i = .fulfilled ↔
    e.applies check_ee201675896d_11 i (words check_ee201675896d_11 i) = .yes ∧
    e.fact check_ee201675896d_11 i (words check_ee201675896d_11 i) = .yes :=
  positive_iff check_ee201675896d_11 e i
example : tests check_ee201675896d_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第十二条（节选）　乡（镇）、街道办事处社会治安综合治理委员会主要职责:（一）贯彻执行上级社会治安综合治理工作部署，制定实施方案，推动落实；（二）分析社会治安形势，排查本辖区内矛盾纠纷、社会治安和公共安全突出问题和隐患，落实治理措施；
按引导语核对前两项义务
-/
def check_ee201675896d_12 : Rule :=
  ⟨"乡（镇）、街道办事处社会治安综合治理委员会主要职责", .must, "贯彻执行上级社会治安综合治理工作部署，制定实施方案，推动落实", "分析社会治安形势，排查本辖区内矛盾纠纷、社会治安和公共安全突出问题和隐患，落实治理措施"⟩
theorem rule_ee201675896d_12 (e : Evidence) (i : Position) :
    review check_ee201675896d_12 e i = .fulfilled ↔
    e.applies check_ee201675896d_12 i (words check_ee201675896d_12 i) = .yes ∧
    e.fact check_ee201675896d_12 i (words check_ee201675896d_12 i) = .yes :=
  positive_iff check_ee201675896d_12 e i
example : tests check_ee201675896d_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第四十条（节选）　社区居民委员会、村民委员会应当以网格化管理、社会化服务为方向，健全基层综合服务管理平台，组织专门力量，有效承接和协助有关部门落实社会治安综合治理各项工作措施，并负责以下具体工作：（一）宣传法律、法规和方针政策，对居民、村民进行思想道德教育和法制教育，提高居民、村民自防自治能力；（二）动员和组织居民、村民参与社会治安综合治理，协助公安、司法机关调查违法犯罪活动；
按引导语核对前两项的归属
-/
def check_ee201675896d_40 : Rule :=
  ⟨"社区居民委员会、村民委员会应当以网格化管理、社会化服务为方向，健全基层综合服务管理平台，组织专门力量，有效承接和协助有关部门落实社会治安综合治理各项工作措施，并负责以下具体工作", .member, "宣传法律、法规和方针政策，对居民、村民进行思想道德教育和法制教育，提高居民、村民自防自治能力", "动员和组织居民、村民参与社会治安综合治理，协助公安、司法机关调查违法犯罪活动"⟩
theorem rule_ee201675896d_40 (e : Evidence) (i : Position) :
    review check_ee201675896d_40 e i = .listed ↔
    e.applies check_ee201675896d_40 i (words check_ee201675896d_40 i) = .yes ∧
    e.fact check_ee201675896d_40 i (words check_ee201675896d_40 i) = .yes :=
  positive_iff check_ee201675896d_40 e i
example : tests check_ee201675896d_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第五十条（节选）　符合下列条件之一的个人，由县级以上人民政府或者社会治安综合治理委员会给予表彰和奖励：（一）组织、推动本地区、本部门、本单位社会治安综合治理工作，取得显著成效；（二）志愿向群众开展思想道德教育和法制宣传教育，成绩显著；
按引导语核对前两项的归属
-/
def check_ee201675896d_50 : Rule :=
  ⟨"符合下列条件之一的个人，由县级以上人民政府或者社会治安综合治理委员会给予表彰和奖励", .member, "组织、推动本地区、本部门、本单位社会治安综合治理工作，取得显著成效", "志愿向群众开展思想道德教育和法制宣传教育，成绩显著"⟩
theorem rule_ee201675896d_50 (e : Evidence) (i : Position) :
    review check_ee201675896d_50 e i = .listed ↔
    e.applies check_ee201675896d_50 i (words check_ee201675896d_50 i) = .yes ∧
    e.fact check_ee201675896d_50 i (words check_ee201675896d_50 i) = .yes :=
  positive_iff check_ee201675896d_50 e i
example : tests check_ee201675896d_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第六十条（节选）　人民政府、人民政府所属部门、人民法院、人民检察院有下列情形之一的，由本级或者上一级社会治安综合治理部门予以通报、约谈、督办；造成严重后果的，建议有权机关对主管人员和其他直接责任人员依法处分：（一）未建立社会矛盾纠纷化解责任制或者未明确纠纷化解责任承办工作机构和人员的；（二）负有纠纷化解职责，无正当理由，拒不受理纠纷化解申请的；
按引导语核对前两项的归属
-/
def check_982cf178c284_60 : Rule :=
  ⟨"人民政府、人民政府所属部门、人民法院、人民检察院有下列情形之一的，由本级或者上一级社会治安综合治理部门予以通报、约谈、督办；造成严重后果的，建议有权机关对主管人员和其他直接责任人员依法处分", .member, "未建立社会矛盾纠纷化解责任制或者未明确纠纷化解责任承办工作机构和人员的", "负有纠纷化解职责，无正当理由，拒不受理纠纷化解申请的"⟩
theorem rule_982cf178c284_60 (e : Evidence) (i : Position) :
    review check_982cf178c284_60 e i = .listed ↔
    e.applies check_982cf178c284_60 i (words check_982cf178c284_60 i) = .yes ∧
    e.fact check_982cf178c284_60 i (words check_982cf178c284_60 i) = .yes :=
  positive_iff check_982cf178c284_60 e i
example : tests check_982cf178c284_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第二十四条（节选）　省和市级人民政府科学技术行政部门应当会同有关部门开展科学技术基础条件资源调查，建立科学技术资源的信息交流发布平台，及时向社会公布下列科学技术资源信息,但依法应当保密的内容除外：（一）科学技术研究基地、科学仪器设备；（二）科学技术文献、科学技术数据、科学技术自然资源、科学技术成果、科学技术普及资源；
按引导语核对前两项的归属
-/
def check_93e5f2919bfa_24 : Rule :=
  ⟨"省和市级人民政府科学技术行政部门应当会同有关部门开展科学技术基础条件资源调查，建立科学技术资源的信息交流发布平台，及时向社会公布下列科学技术资源信息,但依法应当保密的内容除外", .member, "科学技术研究基地、科学仪器设备", "科学技术文献、科学技术数据、科学技术自然资源、科学技术成果、科学技术普及资源"⟩
theorem rule_93e5f2919bfa_24 (e : Evidence) (i : Position) :
    review check_93e5f2919bfa_24 e i = .listed ↔
    e.applies check_93e5f2919bfa_24 i (words check_93e5f2919bfa_24 i) = .yes ∧
    e.fact check_93e5f2919bfa_24 i (words check_93e5f2919bfa_24 i) = .yes :=
  positive_iff check_93e5f2919bfa_24 e i
example : tests check_93e5f2919bfa_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第六十三条（节选）　县级以上人民政府及其有关部门违反本条例规定，有下列情形之一的，由有权机关责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未将老龄事业纳入国民经济和社会发展规划的；（二）未对符合条件的老年人参加城乡居民基本医疗保险所需个人缴费部分给予补贴的；
按引导语核对前两项的归属
-/
def check_73a0691bbe17_63 : Rule :=
  ⟨"县级以上人民政府及其有关部门违反本条例规定，有下列情形之一的，由有权机关责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未将老龄事业纳入国民经济和社会发展规划的", "未对符合条件的老年人参加城乡居民基本医疗保险所需个人缴费部分给予补贴的"⟩
theorem rule_73a0691bbe17_63 (e : Evidence) (i : Position) :
    review check_73a0691bbe17_63 e i = .listed ↔
    e.applies check_73a0691bbe17_63 i (words check_73a0691bbe17_63 i) = .yes ∧
    e.fact check_73a0691bbe17_63 i (words check_73a0691bbe17_63 i) = .yes :=
  positive_iff check_73a0691bbe17_63 e i
example : tests check_73a0691bbe17_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第三十二条（节选）　耕地范围内禁止下列行为:（一）建窑、建坟;（二）擅自建房、挖砂、采石、采矿、取土等;
按引导语核对前两项禁止事项
-/
def check_cb770fcd9e39_32 : Rule :=
  ⟨"耕地范围内禁止下列行为", .ban, "建窑、建坟", "擅自建房、挖砂、采石、采矿、取土等"⟩
theorem rule_cb770fcd9e39_32 (e : Evidence) (i : Position) :
    review check_cb770fcd9e39_32 e i = .prohibited ↔
    e.applies check_cb770fcd9e39_32 i (words check_cb770fcd9e39_32 i) = .yes ∧
    e.fact check_cb770fcd9e39_32 i (words check_cb770fcd9e39_32 i) = .yes :=
  positive_iff check_cb770fcd9e39_32 e i
example : tests check_cb770fcd9e39_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第七十二条（节选）　有关行政机关或者具有行政许可监督职责的机关依据职责可以采取下列方式追究行政机关工作人员责任：（一）责令公开道歉；（二）诫勉谈话；
按引导语核对前两项的归属
-/
def check_5c0b07f7e66c_72 : Rule :=
  ⟨"有关行政机关或者具有行政许可监督职责的机关依据职责可以采取下列方式追究行政机关工作人员责任", .member, "责令公开道歉", "诫勉谈话"⟩
theorem rule_5c0b07f7e66c_72 (e : Evidence) (i : Position) :
    review check_5c0b07f7e66c_72 e i = .listed ↔
    e.applies check_5c0b07f7e66c_72 i (words check_5c0b07f7e66c_72 i) = .yes ∧
    e.fact check_5c0b07f7e66c_72 i (words check_5c0b07f7e66c_72 i) = .yes :=
  positive_iff check_5c0b07f7e66c_72 e i
example : tests check_5c0b07f7e66c_72 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第七十三条（节选）　行政机关工作人员违反本条例规定，依法应当追究责任的，按照下列规定承担行政责任：（一）具体承办人直接作出的行为，该承办人承担全部责任；（二）经审核、批准作出的行为，审核人、批准人承担主要责任，具体承办人承担次要责任，但由于具体承办人隐瞒真实情况致使审核人、批准人失误造成的行为，具体承办人承担主要责任，审核人、批准人承担次要责任；
按引导语核对前两项的归属
-/
def check_5c0b07f7e66c_73 : Rule :=
  ⟨"行政机关工作人员违反本条例规定，依法应当追究责任的，按照下列规定承担行政责任", .member, "具体承办人直接作出的行为，该承办人承担全部责任", "经审核、批准作出的行为，审核人、批准人承担主要责任，具体承办人承担次要责任，但由于具体承办人隐瞒真实情况致使审核人、批准人失误造成的行为，具体承办人承担主要责任，审核人、批准人承担次要责任"⟩
theorem rule_5c0b07f7e66c_73 (e : Evidence) (i : Position) :
    review check_5c0b07f7e66c_73 e i = .listed ↔
    e.applies check_5c0b07f7e66c_73 i (words check_5c0b07f7e66c_73 i) = .yes ∧
    e.fact check_5c0b07f7e66c_73 i (words check_5c0b07f7e66c_73 i) = .yes :=
  positive_iff check_5c0b07f7e66c_73 e i
example : tests check_5c0b07f7e66c_73 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百三十三条（节选）　机动车驾驶人有下列行为之一的，处以五十元罚款：（一）驾驶机动车上道路行驶时，未按照规定放置机动车检验合格标志、保险标志，或者未携带机动车行驶证、驾驶证的；（二）在同车道行驶中，未按照规定与前车保持安全距离的；
按引导语核对前两项的归属
-/
def check_d3f68cd1e21b_133 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处以五十元罚款", .member, "驾驶机动车上道路行驶时，未按照规定放置机动车检验合格标志、保险标志，或者未携带机动车行驶证、驾驶证的", "在同车道行驶中，未按照规定与前车保持安全距离的"⟩
theorem rule_d3f68cd1e21b_133 (e : Evidence) (i : Position) :
    review check_d3f68cd1e21b_133 e i = .listed ↔
    e.applies check_d3f68cd1e21b_133 i (words check_d3f68cd1e21b_133 i) = .yes ∧
    e.fact check_d3f68cd1e21b_133 i (words check_d3f68cd1e21b_133 i) = .yes :=
  positive_iff check_d3f68cd1e21b_133 e i
example : tests check_d3f68cd1e21b_133 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百三十八条（节选）　有下列行为之一的，由公安机关交通管理部门责令行为人排除妨碍；拒不执行的，处以二百元罚款：（一）在道路上方安设的牌匾、横幅、管、线等净空高度不符合标准的；（二）在车行道和人行道上晾晒物品、搭棚盖房、抛撒残冰残雪或者从事妨碍道路交通安全的摆摊设点等活动的；
按引导语核对前两项的归属
-/
def check_d3f68cd1e21b_138 : Rule :=
  ⟨"有下列行为之一的，由公安机关交通管理部门责令行为人排除妨碍；拒不执行的，处以二百元罚款", .member, "在道路上方安设的牌匾、横幅、管、线等净空高度不符合标准的", "在车行道和人行道上晾晒物品、搭棚盖房、抛撒残冰残雪或者从事妨碍道路交通安全的摆摊设点等活动的"⟩
theorem rule_d3f68cd1e21b_138 (e : Evidence) (i : Position) :
    review check_d3f68cd1e21b_138 e i = .listed ↔
    e.applies check_d3f68cd1e21b_138 i (words check_d3f68cd1e21b_138 i) = .yes ∧
    e.fact check_d3f68cd1e21b_138 i (words check_d3f68cd1e21b_138 i) = .yes :=
  positive_iff check_d3f68cd1e21b_138 e i
example : tests check_d3f68cd1e21b_138 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第二十条（节选）　下列建设工程应当按照有关规定进行地震安全性评价：（一）国家和省重大建设工程；（二）国家建筑工程抗震设防分类标准规定应当进行地震安全性评价的建设工程；
按引导语核对前两项的归属
-/
def check_8120980145dc_20 : Rule :=
  ⟨"下列建设工程应当按照有关规定进行地震安全性评价", .member, "国家和省重大建设工程", "国家建筑工程抗震设防分类标准规定应当进行地震安全性评价的建设工程"⟩
theorem rule_8120980145dc_20 (e : Evidence) (i : Position) :
    review check_8120980145dc_20 e i = .listed ↔
    e.applies check_8120980145dc_20 i (words check_8120980145dc_20 i) = .yes ∧
    e.fact check_8120980145dc_20 i (words check_8120980145dc_20 i) = .yes :=
  positive_iff check_8120980145dc_20 e i
example : tests check_8120980145dc_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百三十一条（节选）　本条例下列用语的含义：（一）食品生产，包括食品的生产和加工。（二）食品经营，包括食品销售和餐饮服务。
按引导语核对前两项的归属
-/
def check_0060519ef94d_131 : Rule :=
  ⟨"本条例下列用语的含义", .member, "食品生产，包括食品的生产和加工", "食品经营，包括食品销售和餐饮服务"⟩
theorem rule_0060519ef94d_131 (e : Evidence) (i : Position) :
    review check_0060519ef94d_131 e i = .listed ↔
    e.applies check_0060519ef94d_131 i (words check_0060519ef94d_131 i) = .yes ∧
    e.fact check_0060519ef94d_131 i (words check_0060519ef94d_131 i) = .yes :=
  positive_iff check_0060519ef94d_131 e i
example : tests check_0060519ef94d_131 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
