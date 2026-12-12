import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二十二条（节选）　自贸试验区应当将企业运营信息纳入征信监管系统，
纳入或列入事项
-/
def check_13bb0ee18277_22 : Rule := ⟨.includeIn "征信监管系统", "自贸试验区", "企业运营信息"⟩
theorem rule_13bb0ee18277_22 (e : Evidence) :
    review check_13bb0ee18277_22 e = .missing ↔ gap check_13bb0ee18277_22 e :=
  gap_iff check_13bb0ee18277_22 e
example : tests check_13bb0ee18277_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十七条（节选）　自贸试验区应当建立覆盖铁路、公路、水运、航空多种运输方式的国际物流运输体系，
建立或设立事项
-/
def check_13bb0ee18277_37 : Rule := ⟨.establish, "自贸试验区", "覆盖铁路、公路、水运、航空多种运输方式的国际物流运输体系"⟩
theorem rule_13bb0ee18277_37 (e : Evidence) :
    review check_13bb0ee18277_37 e = .missing ↔ gap check_13bb0ee18277_37 e :=
  gap_iff check_13bb0ee18277_37 e
example : tests check_13bb0ee18277_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十四条（节选）　自贸试验区应当建立市场主体自律、业界自治、社会监督、政府监管四位一体的综合监管体系，
建立或设立事项
-/
def check_13bb0ee18277_44 : Rule := ⟨.establish, "自贸试验区", "市场主体自律、业界自治、社会监督、政府监管四位一体的综合监管体系"⟩
theorem rule_13bb0ee18277_44 (e : Evidence) :
    review check_13bb0ee18277_44 e = .missing ↔ gap check_13bb0ee18277_44 e :=
  gap_iff check_13bb0ee18277_44 e
example : tests check_13bb0ee18277_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十八条（节选）　自贸试验区应当建立便捷、高效的税收服务体系，
建立或设立事项
-/
def check_13bb0ee18277_48 : Rule := ⟨.establish, "自贸试验区", "便捷、高效的税收服务体系"⟩
theorem rule_13bb0ee18277_48 (e : Evidence) :
    review check_13bb0ee18277_48 e = .missing ↔ gap check_13bb0ee18277_48 e :=
  gap_iff check_13bb0ee18277_48 e
example : tests check_13bb0ee18277_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第二十八条（节选）　市、区县（自治县）人民政府应当将专利有关指标纳入国民经济和社会发展统计范围。
纳入或列入事项
-/
def check_c490ba76abd3_28 : Rule := ⟨.includeIn "国民经济和社会发展统计范围", "市、区县（自治县）人民政府", "专利有关指标"⟩
theorem rule_c490ba76abd3_28 (e : Evidence) :
    review check_c490ba76abd3_28 e = .missing ↔ gap check_c490ba76abd3_28 e :=
  gap_iff check_c490ba76abd3_28 e
example : tests check_c490ba76abd3_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第十条（节选）　政府举办的综合医院、妇幼保健机构和有条件的专科医院，应当健全中西医协同工作机制，
健全或完善事项
-/
def check_d630eb2dfddc_10 : Rule := ⟨.improve, "政府举办的综合医院、妇幼保健机构和有条件的专科医院，", "中西医协同工作机制"⟩
theorem rule_d630eb2dfddc_10 (e : Evidence) :
    review check_d630eb2dfddc_10 e = .missing ↔ gap check_d630eb2dfddc_10 e :=
  gap_iff check_d630eb2dfddc_10 e
example : tests check_d630eb2dfddc_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第十五条（节选）　市、区县（自治县）人民政府应当将中医药服务纳入本市公共卫生服务体系，
纳入或列入事项
-/
def check_d630eb2dfddc_15 : Rule := ⟨.includeIn "本市公共卫生服务体系", "市、区县（自治县）人民政府", "中医药服务"⟩
theorem rule_d630eb2dfddc_15 (e : Evidence) :
    review check_d630eb2dfddc_15 e = .missing ↔ gap check_d630eb2dfddc_15 e :=
  gap_iff check_d630eb2dfddc_15 e
example : tests check_d630eb2dfddc_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第二十四条（节选）　市中医药主管部门应当建立西医医师中医药知识培训考核制度，
建立或设立事项
-/
def check_d630eb2dfddc_24 : Rule := ⟨.establish, "市中医药主管部门", "西医医师中医药知识培训考核制度"⟩
theorem rule_d630eb2dfddc_24 (e : Evidence) :
    review check_d630eb2dfddc_24 e = .missing ↔ gap check_d630eb2dfddc_24 e :=
  gap_iff check_d630eb2dfddc_24 e
example : tests check_d630eb2dfddc_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十一条（节选）　市、区县（自治县）人民政府应当完善政府性融资担保体系，
健全或完善事项
-/
def check_01a011b1d5d0_21 : Rule := ⟨.improve, "市、区县（自治县）人民政府", "政府性融资担保体系"⟩
theorem rule_01a011b1d5d0_21 (e : Evidence) :
    review check_01a011b1d5d0_21 e = .missing ↔ gap check_01a011b1d5d0_21 e :=
  gap_iff check_01a011b1d5d0_21 e
example : tests check_01a011b1d5d0_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十八条（节选）　市、区县（自治县）人民政府及有关部门应当建立健全中小企业数字化转型公共服务体系，
建立与健全事项
-/
def check_01a011b1d5d0_28 : Rule := ⟨.both, "市、区县（自治县）人民政府及有关部门", "中小企业数字化转型公共服务体系"⟩
theorem rule_01a011b1d5d0_28 (e : Evidence) :
    review check_01a011b1d5d0_28 e = .missing ↔ gap check_01a011b1d5d0_28 e :=
  gap_iff check_01a011b1d5d0_28 e
example : tests check_01a011b1d5d0_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第三十九条（节选）　商务部门应当建立健全产业损害预警机制，
建立与健全事项
-/
def check_01a011b1d5d0_39 : Rule := ⟨.both, "商务部门", "产业损害预警机制"⟩
theorem rule_01a011b1d5d0_39 (e : Evidence) :
    review check_01a011b1d5d0_39 e = .missing ↔ gap check_01a011b1d5d0_39 e :=
  gap_iff check_01a011b1d5d0_39 e
example : tests check_01a011b1d5d0_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四十条（节选）　市、区县（自治县）人民政府及有关部门应当完善政府公共服务、市场化服务、社会化公益服务相结合的中小企业公共服务体系。
健全或完善事项
-/
def check_01a011b1d5d0_40 : Rule := ⟨.improve, "市、区县（自治县）人民政府及有关部门", "政府公共服务、市场化服务、社会化公益服务相结合的中小企业公共服务体系"⟩
theorem rule_01a011b1d5d0_40 (e : Evidence) :
    review check_01a011b1d5d0_40 e = .missing ↔ gap check_01a011b1d5d0_40 e :=
  gap_iff check_01a011b1d5d0_40 e
example : tests check_01a011b1d5d0_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四十一条（节选）　市、区县（自治县）人民政府及有关部门应当建立跨部门的政策信息互联网发布平台，
建立或设立事项
-/
def check_01a011b1d5d0_41 : Rule := ⟨.establish, "市、区县（自治县）人民政府及有关部门", "跨部门的政策信息互联网发布平台"⟩
theorem rule_01a011b1d5d0_41 (e : Evidence) :
    review check_01a011b1d5d0_41 e = .missing ↔ gap check_01a011b1d5d0_41 e :=
  gap_iff check_01a011b1d5d0_41 e
example : tests check_01a011b1d5d0_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四十五条（节选）　市、区县（自治县）人民政府以及经济信息、人力社保等部门应当完善人才待遇政策和分类评价制度，
健全或完善事项
-/
def check_01a011b1d5d0_45 : Rule := ⟨.improve, "市、区县（自治县）人民政府以及经济信息、人力社保等部门", "人才待遇政策和分类评价制度"⟩
theorem rule_01a011b1d5d0_45 (e : Evidence) :
    review check_01a011b1d5d0_45 e = .missing ↔ gap check_01a011b1d5d0_45 e :=
  gap_iff check_01a011b1d5d0_45 e
example : tests check_01a011b1d5d0_45 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第五十五条（节选）　市、区县（自治县）人民政府应当建立健全涉及中小企业相关政策跟踪落实制度，
建立与健全事项
-/
def check_01a011b1d5d0_55 : Rule := ⟨.both, "市、区县（自治县）人民政府", "涉及中小企业相关政策跟踪落实制度"⟩
theorem rule_01a011b1d5d0_55 (e : Evidence) :
    review check_01a011b1d5d0_55 e = .missing ↔ gap check_01a011b1d5d0_55 e :=
  gap_iff check_01a011b1d5d0_55 e
example : tests check_01a011b1d5d0_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第四条（节选）　市、区县（自治县）人民政府应当制定城乡义务教育均衡发展规划，
制定文件
-/
def check_309203bf7c3a_4 : Rule := ⟨.formulate, "市、区县（自治县）人民政府", "城乡义务教育均衡发展规划"⟩
theorem rule_309203bf7c3a_4 (e : Evidence) :
    review check_309203bf7c3a_4 e = .missing ↔ gap check_309203bf7c3a_4 e :=
  gap_iff check_309203bf7c3a_4 e
example : tests check_309203bf7c3a_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三十七条（节选）　市、区县（自治县）人民政府应当制定优惠政策，
制定文件
-/
def check_309203bf7c3a_37 : Rule := ⟨.formulate, "市、区县（自治县）人民政府", "优惠政策"⟩
theorem rule_309203bf7c3a_37 (e : Evidence) :
    review check_309203bf7c3a_37 e = .missing ↔ gap check_309203bf7c3a_37 e :=
  gap_iff check_309203bf7c3a_37 e
example : tests check_309203bf7c3a_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十条（节选）　各级人民政府应当建立健全粮食安全保障机制，
建立与健全事项
-/
def check_50f12768379e_10 : Rule := ⟨.both, "各级人民政府", "粮食安全保障机制"⟩
theorem rule_50f12768379e_10 (e : Evidence) :
    review check_50f12768379e_10 e = .missing ↔ gap check_50f12768379e_10 e :=
  gap_iff check_50f12768379e_10 e
example : tests check_50f12768379e_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十二条（节选）　各级人民政府应当建立健全乡村人才工作体制机制，
建立与健全事项
-/
def check_50f12768379e_22 : Rule := ⟨.both, "各级人民政府", "乡村人才工作体制机制"⟩
theorem rule_50f12768379e_22 (e : Evidence) :
    review check_50f12768379e_22 e = .missing ↔ gap check_50f12768379e_22 e :=
  gap_iff check_50f12768379e_22 e
example : tests check_50f12768379e_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十五条（节选）　市、区县（自治县）人民政府应当建立健全协同发展机制，
建立与健全事项
-/
def check_50f12768379e_45 : Rule := ⟨.both, "市、区县（自治县）人民政府", "协同发展机制"⟩
theorem rule_50f12768379e_45 (e : Evidence) :
    review check_50f12768379e_45 e = .missing ↔ gap check_50f12768379e_45 e :=
  gap_iff check_50f12768379e_45 e
example : tests check_50f12768379e_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十九条（节选）　市、区县（自治县）人民政府应当建立健全城乡融合发展体制机制，
建立与健全事项
-/
def check_50f12768379e_49 : Rule := ⟨.both, "市、区县（自治县）人民政府", "城乡融合发展体制机制"⟩
theorem rule_50f12768379e_49 (e : Evidence) :
    review check_50f12768379e_49 e = .missing ↔ gap check_50f12768379e_49 e :=
  gap_iff check_50f12768379e_49 e
example : tests check_50f12768379e_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十六条（节选）　各级人民政府应当建立健全农业支持保护体系和实施乡村振兴战略财政投入保障制度，
建立与健全事项
-/
def check_50f12768379e_56 : Rule := ⟨.both, "各级人民政府", "农业支持保护体系和实施乡村振兴战略财政投入保障制度"⟩
theorem rule_50f12768379e_56 (e : Evidence) :
    review check_50f12768379e_56 e = .missing ↔ gap check_50f12768379e_56 e :=
  gap_iff check_50f12768379e_56 e
example : tests check_50f12768379e_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第六十六条（节选）　市、区县（自治县）人民政府应当健全乡村振兴财政投入资金的管理、监督制度，
健全或完善事项
-/
def check_50f12768379e_66 : Rule := ⟨.improve, "市、区县（自治县）人民政府", "乡村振兴财政投入资金的管理、监督制度"⟩
theorem rule_50f12768379e_66 (e : Evidence) :
    review check_50f12768379e_66 e = .missing ↔ gap check_50f12768379e_66 e :=
  gap_iff check_50f12768379e_66 e
example : tests check_50f12768379e_66 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十六条（节选）　乡、民族乡、镇应当建立人民代表大会主席、副主席和本级人民政府领导人员联系本级人民代表大会代表的制度。
建立或设立事项
-/
def check_2469a33f4d6e_46 : Rule := ⟨.establish, "乡、民族乡、镇", "人民代表大会主席、副主席和本级人民政府领导人员联系本级人民代表大会代表的制度"⟩
theorem rule_2469a33f4d6e_46 (e : Evidence) :
    review check_2469a33f4d6e_46 e = .missing ↔ gap check_2469a33f4d6e_46 e :=
  gap_iff check_2469a33f4d6e_46 e
example : tests check_2469a33f4d6e_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第四条（节选）　市、区县（自治县）人民政府应当把提高产品质量纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0dd2d8b7571c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "提高产品质量"⟩
theorem rule_0dd2d8b7571c_4 (e : Evidence) :
    review check_0dd2d8b7571c_4 e = .missing ↔ gap check_0dd2d8b7571c_4 e :=
  gap_iff check_0dd2d8b7571c_4 e
example : tests check_0dd2d8b7571c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第十三条（节选）　生产者应当建立原辅材料、零部件的进货检查验收制度，
建立或设立事项
-/
def check_0dd2d8b7571c_13 : Rule := ⟨.establish, "生产者", "原辅材料、零部件的进货检查验收制度"⟩
theorem rule_0dd2d8b7571c_13 (e : Evidence) :
    review check_0dd2d8b7571c_13 e = .missing ↔ gap check_0dd2d8b7571c_13 e :=
  gap_iff check_0dd2d8b7571c_13 e
example : tests check_0dd2d8b7571c_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第十四条（节选）　销售者应当建立进货检查验收制度，
建立或设立事项
-/
def check_0dd2d8b7571c_14 : Rule := ⟨.establish, "销售者", "进货检查验收制度"⟩
theorem rule_0dd2d8b7571c_14 (e : Evidence) :
    review check_0dd2d8b7571c_14 e = .missing ↔ gap check_0dd2d8b7571c_14 e :=
  gap_iff check_0dd2d8b7571c_14 e
example : tests check_0dd2d8b7571c_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第三十六条（节选）　质量技术监督部门、工商行政管理部门以及有关部门应当建立产品质量执法信息抄告制度。
建立或设立事项
-/
def check_0dd2d8b7571c_36 : Rule := ⟨.establish, "质量技术监督部门、工商行政管理部门以及有关部门", "产品质量执法信息抄告制度"⟩
theorem rule_0dd2d8b7571c_36 (e : Evidence) :
    review check_0dd2d8b7571c_36 e = .missing ↔ gap check_0dd2d8b7571c_36 e :=
  gap_iff check_0dd2d8b7571c_36 e
example : tests check_0dd2d8b7571c_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当建立覆盖城乡和各行业的人力资源市场供求信息系统，
建立或设立事项
-/
def check_36aa6ed1d30c_12 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "覆盖城乡和各行业的人力资源市场供求信息系统"⟩
theorem rule_36aa6ed1d30c_12 (e : Evidence) :
    review check_36aa6ed1d30c_12 e = .missing ↔ gap check_36aa6ed1d30c_12 e :=
  gap_iff check_36aa6ed1d30c_12 e
example : tests check_36aa6ed1d30c_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十五条（节选）　市、区县（自治县）以及乡镇人民政府应当把人口与计划生育经费纳入同级财政预算，
纳入或列入事项
-/
def check_300e74380f35_15 : Rule := ⟨.includeIn "同级财政预算", "市、区县（自治县）以及乡镇人民政府", "人口与计划生育经费"⟩
theorem rule_300e74380f35_15 (e : Evidence) :
    review check_300e74380f35_15 e = .missing ↔ gap check_300e74380f35_15 e :=
  gap_iff check_300e74380f35_15 e
example : tests check_300e74380f35_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十八条（节选）　市、区县（自治县）以及乡镇人民政府、街道办事处应当建立人口信息资源共享制度。
建立或设立事项
-/
def check_300e74380f35_18 : Rule := ⟨.establish, "市、区县（自治县）以及乡镇人民政府、街道办事处", "人口信息资源共享制度"⟩
theorem rule_300e74380f35_18 (e : Evidence) :
    review check_300e74380f35_18 e = .missing ↔ gap check_300e74380f35_18 e :=
  gap_iff check_300e74380f35_18 e
example : tests check_300e74380f35_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第三十二条（节选）　市、区县（自治县）以及乡镇人民政府、街道办事处应当建立计划生育优生优育、生殖保健、避孕节育综合服务制度，
建立或设立事项
-/
def check_300e74380f35_32 : Rule := ⟨.establish, "市、区县（自治县）以及乡镇人民政府、街道办事处", "计划生育优生优育、生殖保健、避孕节育综合服务制度"⟩
theorem rule_300e74380f35_32 (e : Evidence) :
    review check_300e74380f35_32 e = .missing ↔ gap check_300e74380f35_32 e :=
  gap_iff check_300e74380f35_32 e
example : tests check_300e74380f35_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第四条（节选）　市、区县（自治县）人民代表大会常务委员会应当建立代表提出议案前的沟通协调机制，
建立或设立事项
-/
def check_60e5784da9e6_4 : Rule := ⟨.establish, "市、区县（自治县）人民代表大会常务委员会", "代表提出议案前的沟通协调机制"⟩
theorem rule_60e5784da9e6_4 (e : Evidence) :
    review check_60e5784da9e6_4 e = .missing ↔ gap check_60e5784da9e6_4 e :=
  gap_iff check_60e5784da9e6_4 e
example : tests check_60e5784da9e6_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第七条（节选）　市人民政府应当建立优化营商环境考核和激励机制，
建立或设立事项
-/
def check_f5a18c8da102_7 : Rule := ⟨.establish, "市人民政府", "优化营商环境考核和激励机制"⟩
theorem rule_f5a18c8da102_7 (e : Evidence) :
    review check_f5a18c8da102_7 e = .missing ↔ gap check_f5a18c8da102_7 e :=
  gap_iff check_f5a18c8da102_7 e
example : tests check_f5a18c8da102_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六十九条（节选）　人民法院应当完善破产案件繁简分流、快速审理机制，
健全或完善事项
-/
def check_f5a18c8da102_69 : Rule := ⟨.improve, "人民法院", "破产案件繁简分流、快速审理机制"⟩
theorem rule_f5a18c8da102_69 (e : Evidence) :
    review check_f5a18c8da102_69 e = .missing ↔ gap check_f5a18c8da102_69 e :=
  gap_iff check_f5a18c8da102_69 e
example : tests check_f5a18c8da102_69 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第十一条（节选）　供销合作社应当建立健全管理规范、运行高效、监督有力的社有资产管理制度，
建立与健全事项
-/
def check_b6d4c568f101_11 : Rule := ⟨.both, "供销合作社", "管理规范、运行高效、监督有力的社有资产管理制度"⟩
theorem rule_b6d4c568f101_11 (e : Evidence) :
    review check_b6d4c568f101_11 e = .missing ↔ gap check_b6d4c568f101_11 e :=
  gap_iff check_b6d4c568f101_11 e
example : tests check_b6d4c568f101_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第二十九条（节选）　市、区县（自治县）人民政府应当建立有公众参与的公共体育设施运行效能考核评价制度，
建立或设立事项
-/
def check_324ff434fc20_29 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "有公众参与的公共体育设施运行效能考核评价制度"⟩
theorem rule_324ff434fc20_29 (e : Evidence) :
    review check_324ff434fc20_29 e = .missing ↔ gap check_324ff434fc20_29 e :=
  gap_iff check_324ff434fc20_29 e
example : tests check_324ff434fc20_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第十五条（节选）　卫生健康主管部门应当制订公共场所控制吸烟宣传教育计划，
制定文件
-/
def check_7f803890da3c_15 : Rule := ⟨.formulate, "卫生健康主管部门", "公共场所控制吸烟宣传教育计划"⟩
theorem rule_7f803890da3c_15 (e : Evidence) :
    review check_7f803890da3c_15 e = .missing ↔ gap check_7f803890da3c_15 e :=
  gap_iff check_7f803890da3c_15 e
example : tests check_7f803890da3c_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将辅警队伍建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bbf1aaed97cc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "辅警队伍建设"⟩
theorem rule_bbf1aaed97cc_4 (e : Evidence) :
    review check_bbf1aaed97cc_4 e = .missing ↔ gap check_bbf1aaed97cc_4 e :=
  gap_iff check_bbf1aaed97cc_4 e
example : tests check_bbf1aaed97cc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将养老服务纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d1e863f783fb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "养老服务"⟩
theorem rule_d1e863f783fb_4 (e : Evidence) :
    review check_d1e863f783fb_4 e = .missing ↔ gap check_d1e863f783fb_4 e :=
  gap_iff check_d1e863f783fb_4 e
example : tests check_d1e863f783fb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十三条（节选）　市、区县（自治县）人民政府应当建立健全养老机构分类分级收费管理制度，
建立与健全事项
-/
def check_d1e863f783fb_23 : Rule := ⟨.both, "市、区县（自治县）人民政府", "养老机构分类分级收费管理制度"⟩
theorem rule_d1e863f783fb_23 (e : Evidence) :
    review check_d1e863f783fb_23 e = .missing ↔ gap check_d1e863f783fb_23 e :=
  gap_iff check_d1e863f783fb_23 e
example : tests check_d1e863f783fb_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十四条（节选）　市、区县（自治县）人民政府应当将基本养老服务纳入政府购买养老服务指导性目录，
纳入或列入事项
-/
def check_d1e863f783fb_24 : Rule := ⟨.includeIn "政府购买养老服务指导性目录", "市、区县（自治县）人民政府", "基本养老服务"⟩
theorem rule_d1e863f783fb_24 (e : Evidence) :
    review check_d1e863f783fb_24 e = .missing ↔ gap check_d1e863f783fb_24 e :=
  gap_iff check_d1e863f783fb_24 e
example : tests check_d1e863f783fb_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第六条（节选）　农村公路发展应当建立以财政投入为主、多渠道筹措为辅的资金保障制度。
建立或设立事项
-/
def check_ad3359e67892_6 : Rule := ⟨.establish, "农村公路发展", "以财政投入为主、多渠道筹措为辅的资金保障制度"⟩
theorem rule_ad3359e67892_6 (e : Evidence) :
    review check_ad3359e67892_6 e = .missing ↔ gap check_ad3359e67892_6 e :=
  gap_iff check_ad3359e67892_6 e
example : tests check_ad3359e67892_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将医疗机构设置规划纳入本级国民经济和社会发展规划、城乡建设总体规划；
纳入或列入事项
-/
def check_7f757487f8e1_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、城乡建设总体规划", "市、区县（自治县）人民政府", "医疗机构设置规划"⟩
theorem rule_7f757487f8e1_4 (e : Evidence) :
    review check_7f757487f8e1_4 e = .missing ↔ gap check_7f757487f8e1_4 e :=
  gap_iff check_7f757487f8e1_4 e
example : tests check_7f757487f8e1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第四十八条（节选）　市、区县（自治县）卫生健康主管部门应当建立健全医疗机构监督管理制度，
建立与健全事项
-/
def check_7f757487f8e1_48 : Rule := ⟨.both, "市、区县（自治县）卫生健康主管部门", "医疗机构监督管理制度"⟩
theorem rule_7f757487f8e1_48 (e : Evidence) :
    review check_7f757487f8e1_48 e = .missing ↔ gap check_7f757487f8e1_48 e :=
  gap_iff check_7f757487f8e1_48 e
example : tests check_7f757487f8e1_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第五十二条（节选）　市、区县（自治县）卫生健康主管部门应当建立医疗机构不良执业行为记分制度，
建立或设立事项
-/
def check_7f757487f8e1_52 : Rule := ⟨.establish, "市、区县（自治县）卫生健康主管部门", "医疗机构不良执业行为记分制度"⟩
theorem rule_7f757487f8e1_52 (e : Evidence) :
    review check_7f757487f8e1_52 e = .missing ↔ gap check_7f757487f8e1_52 e :=
  gap_iff check_7f757487f8e1_52 e
example : tests check_7f757487f8e1_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第五十二条（节选）　利用历史文化名镇、名村、街区，传统风貌区进行旅游开发的，应当编制旅游专业规划。
编制文件
-/
def check_ddf2fb5a196c_52 : Rule := ⟨.compile, "利用历史文化名镇、名村、街区，传统风貌区进行旅游开发的，", "旅游专业规划"⟩
theorem rule_ddf2fb5a196c_52 (e : Evidence) :
    review check_ddf2fb5a196c_52 e = .missing ↔ gap check_ddf2fb5a196c_52 e :=
  gap_iff check_ddf2fb5a196c_52 e
example : tests check_ddf2fb5a196c_52 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第五条（节选）　市、区县（自治县）人民政府应当将哲学社会科学发展促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c7dc6621b01a_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "哲学社会科学发展促进工作"⟩
theorem rule_c7dc6621b01a_5 (e : Evidence) :
    review check_c7dc6621b01a_5 e = .missing ↔ gap check_c7dc6621b01a_5 e :=
  gap_iff check_c7dc6621b01a_5 e
example : tests check_c7dc6621b01a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第二十条（节选）　市、区县（自治县）人民政府应当将哲学社会科学普及工作纳入公共文化服务体系、精神文明建设和新时代文明实践活动内容，
纳入或列入事项
-/
def check_c7dc6621b01a_20 : Rule := ⟨.includeIn "公共文化服务体系、精神文明建设和新时代文明实践活动内容", "市、区县（自治县）人民政府", "哲学社会科学普及工作"⟩
theorem rule_c7dc6621b01a_20 (e : Evidence) :
    review check_c7dc6621b01a_20 e = .missing ↔ gap check_c7dc6621b01a_20 e :=
  gap_iff check_c7dc6621b01a_20 e
example : tests check_c7dc6621b01a_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第二十三条（节选）　市、区县（自治县）人才工作部门应当将哲学社会科学人才队伍建设纳入人才发展规划，
纳入或列入事项
-/
def check_c7dc6621b01a_23 : Rule := ⟨.includeIn "人才发展规划", "市、区县（自治县）人才工作部门", "哲学社会科学人才队伍建设"⟩
theorem rule_c7dc6621b01a_23 (e : Evidence) :
    review check_c7dc6621b01a_23 e = .missing ↔ gap check_c7dc6621b01a_23 e :=
  gap_iff check_c7dc6621b01a_23 e
example : tests check_c7dc6621b01a_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第二十七条（节选）　市、区县（自治县）人民政府及有关部门应当建立健全决策咨询制度，
建立与健全事项
-/
def check_c7dc6621b01a_27 : Rule := ⟨.both, "市、区县（自治县）人民政府及有关部门", "决策咨询制度"⟩
theorem rule_c7dc6621b01a_27 (e : Evidence) :
    review check_c7dc6621b01a_27 e = .missing ↔ gap check_c7dc6621b01a_27 e :=
  gap_iff check_c7dc6621b01a_27 e
example : tests check_c7dc6621b01a_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十一条（节选）　市和区县（自治县）教育考试机构应当制订考试安全保密和重大事项应急处置预案，
制定文件
-/
def check_dcc49163d979_31 : Rule := ⟨.formulate, "市和区县（自治县）教育考试机构", "考试安全保密和重大事项应急处置预案"⟩
theorem rule_dcc49163d979_31 (e : Evidence) :
    review check_dcc49163d979_31 e = .missing ↔ gap check_dcc49163d979_31 e :=
  gap_iff check_dcc49163d979_31 e
example : tests check_dcc49163d979_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第十三条（节选）　市、区县（自治县）国防动员委员会应当建立国防动员计划和实施预案评估检查制度，
建立或设立事项
-/
def check_b2f111a027c4_13 : Rule := ⟨.establish, "市、区县（自治县）国防动员委员会", "国防动员计划和实施预案评估检查制度"⟩
theorem rule_b2f111a027c4_13 (e : Evidence) :
    review check_b2f111a027c4_13 e = .missing ↔ gap check_b2f111a027c4_13 e :=
  gap_iff check_b2f111a027c4_13 e
example : tests check_b2f111a027c4_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第四十二条（节选）　市、区县（自治县）国防动员委员会和突发事件应急指挥机构应当建立协调的决策、指挥机制。
建立或设立事项
-/
def check_b2f111a027c4_42 : Rule := ⟨.establish, "市、区县（自治县）国防动员委员会和突发事件应急指挥机构", "协调的决策、指挥机制"⟩
theorem rule_b2f111a027c4_42 (e : Evidence) :
    review check_b2f111a027c4_42 e = .missing ↔ gap check_b2f111a027c4_42 e :=
  gap_iff check_b2f111a027c4_42 e
example : tests check_b2f111a027c4_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第四十四条（节选）　市、区县（自治县）人民政府有关部门和本级国防动员委员会办事机构应当建立情报信息互联互通共享机制，
建立或设立事项
-/
def check_b2f111a027c4_44 : Rule := ⟨.establish, "市、区县（自治县）人民政府有关部门和本级国防动员委员会办事机构", "情报信息互联互通共享机制"⟩
theorem rule_b2f111a027c4_44 (e : Evidence) :
    review check_b2f111a027c4_44 e = .missing ↔ gap check_b2f111a027c4_44 e :=
  gap_iff check_b2f111a027c4_44 e
example : tests check_b2f111a027c4_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第四十五条（节选）　市、区县（自治县）人民政府应当建立国防动员与应急管理通用物资联合储备保障制度，
建立或设立事项
-/
def check_b2f111a027c4_45 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "国防动员与应急管理通用物资联合储备保障制度"⟩
theorem rule_b2f111a027c4_45 (e : Evidence) :
    review check_b2f111a027c4_45 e = .missing ↔ gap check_b2f111a027c4_45 e :=
  gap_iff check_b2f111a027c4_45 e
example : tests check_b2f111a027c4_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第九条（节选）　新闻出版、文化广播电视等部门应当把国防教育列入社会宣传、教育规划，
纳入或列入事项
-/
def check_ea413b64fcc3_9 : Rule := ⟨.includeIn "社会宣传、教育规划", "新闻出版、文化广播电视等部门", "国防教育"⟩
theorem rule_ea413b64fcc3_9 (e : Evidence) :
    review check_ea413b64fcc3_9 e = .missing ↔ gap check_ea413b64fcc3_9 e :=
  gap_iff check_ea413b64fcc3_9 e
example : tests check_ea413b64fcc3_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第二十七条（节选）　市、区县（自治县）人民政府应当建立耕地保护激励机制，
建立或设立事项
-/
def check_22e4e7aa1373_27 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "耕地保护激励机制"⟩
theorem rule_22e4e7aa1373_27 (e : Evidence) :
    review check_22e4e7aa1373_27 e = .missing ↔ gap check_22e4e7aa1373_27 e :=
  gap_iff check_22e4e7aa1373_27 e
example : tests check_22e4e7aa1373_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第二十九条（节选）　有关部门之间应当建立健全地名信息资源共建共享机制。
建立与健全事项
-/
def check_57ba35863e8a_29 : Rule := ⟨.both, "有关部门之间", "地名信息资源共建共享机制"⟩
theorem rule_57ba35863e8a_29 (e : Evidence) :
    review check_57ba35863e8a_29 e = .missing ↔ gap check_57ba35863e8a_29 e :=
  gap_iff check_57ba35863e8a_29 e
example : tests check_57ba35863e8a_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第八条（节选）　市、区县（自治县）人民政府应当将因自然因素造成地质灾害的防治经费列入本级政府预算，
纳入或列入事项
-/
def check_f7dc296989df_8 : Rule := ⟨.includeIn "本级政府预算", "市、区县（自治县）人民政府", "因自然因素造成地质灾害的防治经费"⟩
theorem rule_f7dc296989df_8 (e : Evidence) :
    review check_f7dc296989df_8 e = .missing ↔ gap check_f7dc296989df_8 e :=
  gap_iff check_f7dc296989df_8 e
example : tests check_f7dc296989df_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第二十七条（节选）　市、区县（自治县）民政部门应当建立最低生活保障家庭经济状况信息核对平台，
建立或设立事项
-/
def check_5d91112b9b8a_27 : Rule := ⟨.establish, "市、区县（自治县）民政部门", "最低生活保障家庭经济状况信息核对平台"⟩
theorem rule_5d91112b9b8a_27 (e : Evidence) :
    review check_5d91112b9b8a_27 e = .missing ↔ gap check_5d91112b9b8a_27 e :=
  gap_iff check_5d91112b9b8a_27 e
example : tests check_5d91112b9b8a_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第六条（节选）　本市应当建立统一协调的空间规划体系，
建立或设立事项
-/
def check_be7bfb6ca5d0_6 : Rule := ⟨.establish, "本市", "统一协调的空间规划体系"⟩
theorem rule_be7bfb6ca5d0_6 (e : Evidence) :
    review check_be7bfb6ca5d0_6 e = .missing ↔ gap check_be7bfb6ca5d0_6 e :=
  gap_iff check_be7bfb6ca5d0_6 e
example : tests check_be7bfb6ca5d0_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第二十三条（节选）　历史文化名城、名镇、名村、街区、传统风貌区应当制定保护规划。
制定文件
-/
def check_be7bfb6ca5d0_23 : Rule := ⟨.formulate, "历史文化名城、名镇、名村、街区、传统风貌区", "保护规划"⟩
theorem rule_be7bfb6ca5d0_23 (e : Evidence) :
    review check_be7bfb6ca5d0_23 e = .missing ↔ gap check_be7bfb6ca5d0_23 e :=
  gap_iff check_be7bfb6ca5d0_23 e
example : tests check_be7bfb6ca5d0_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第四十一条（节选）　城乡规划确定的饮用水水源、生态绿地、江河湖库等自然资源和生态环境、历史文化遗产保护区域、机场等需要特殊保护的重大公用设施控制区域，以及因景观特色塑造需要特别控制的区域，市人民政府应当制定专门的管理规定。
制定文件
-/
def check_be7bfb6ca5d0_41 : Rule := ⟨.formulate, "城乡规划确定的饮用水水源、生态绿地、江河湖库等自然资源和生态环境、历史文化遗产保护区域、机场等需要特殊保护的重大公用设施控制区域，以及因景观特色塑造需要特别控制的区域，市人民政府", "专门的管理规定"⟩
theorem rule_be7bfb6ca5d0_41 (e : Evidence) :
    review check_be7bfb6ca5d0_41 e = .missing ↔ gap check_be7bfb6ca5d0_41 e :=
  gap_iff check_be7bfb6ca5d0_41 e
example : tests check_be7bfb6ca5d0_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将城市供水节水工作纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_53c41b5a7915_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区县（自治县）人民政府", "城市供水节水工作"⟩
theorem rule_53c41b5a7915_4 (e : Evidence) :
    review check_53c41b5a7915_4 e = .missing ↔ gap check_53c41b5a7915_4 e :=
  gap_iff check_53c41b5a7915_4 e
example : tests check_53c41b5a7915_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第三十九条（节选）　国家机关、事业单位、社会团体和其他社会组织应当建立和完善节水制度，
建立与健全事项
-/
def check_53c41b5a7915_39 : Rule := ⟨.both, "国家机关、事业单位、社会团体和其他社会组织", "节水制度"⟩
theorem rule_53c41b5a7915_39 (e : Evidence) :
    review check_53c41b5a7915_39 e = .missing ↔ gap check_53c41b5a7915_39 e :=
  gap_iff check_53c41b5a7915_39 e
example : tests check_53c41b5a7915_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第十一条（节选）　城市园林绿化主管部门、规划自然资源部门应当编制城市绿道规划和山城步道规划，
编制文件
-/
def check_11d468cecb90_11 : Rule := ⟨.compile, "城市园林绿化主管部门、规划自然资源部门", "城市绿道规划和山城步道规划"⟩
theorem rule_11d468cecb90_11 (e : Evidence) :
    review check_11d468cecb90_11 e = .missing ↔ gap check_11d468cecb90_11 e :=
  gap_iff check_11d468cecb90_11 e
example : tests check_11d468cecb90_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二十六条（节选）　公园绿地、防护绿地、广场用地以及道路附属绿地绿化施工前，应当编制城市园林绿化工程设计方案，
编制文件
-/
def check_11d468cecb90_26 : Rule := ⟨.compile, "公园绿地、防护绿地、广场用地以及道路附属绿地绿化施工前，", "城市园林绿化工程设计方案"⟩
theorem rule_11d468cecb90_26 (e : Evidence) :
    review check_11d468cecb90_26 e = .missing ↔ gap check_11d468cecb90_26 e :=
  gap_iff check_11d468cecb90_26 e
example : tests check_11d468cecb90_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第十八条（节选）　房地产开发项目应当建立资本金制度，
建立或设立事项
-/
def check_3f74a22250d8_18 : Rule := ⟨.establish, "房地产开发项目", "资本金制度"⟩
theorem rule_3f74a22250d8_18 (e : Evidence) :
    review check_3f74a22250d8_18 e = .missing ↔ gap check_3f74a22250d8_18 e :=
  gap_iff check_3f74a22250d8_18 e
example : tests check_3f74a22250d8_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十五条（节选）　管线行业主管部门应当建立健全城市管线专项体检工作机制，
建立与健全事项
-/
def check_7b5d1b11c9b6_25 : Rule := ⟨.both, "管线行业主管部门", "城市管线专项体检工作机制"⟩
theorem rule_7b5d1b11c9b6_25 (e : Evidence) :
    review check_7b5d1b11c9b6_25 e = .missing ↔ gap check_7b5d1b11c9b6_25 e :=
  gap_iff check_7b5d1b11c9b6_25 e
example : tests check_7b5d1b11c9b6_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第四十条（节选）　住房城乡建设、公安、市场监管、税务等部门应当建立房屋租赁管理协作和信息共享机制，
建立或设立事项
-/
def check_5ac1555f3637_40 : Rule := ⟨.establish, "住房城乡建设、公安、市场监管、税务等部门", "房屋租赁管理协作和信息共享机制"⟩
theorem rule_5ac1555f3637_40 (e : Evidence) :
    review check_5ac1555f3637_40 e = .missing ↔ gap check_5ac1555f3637_40 e :=
  gap_iff check_5ac1555f3637_40 e
example : tests check_5ac1555f3637_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第三十五条（节选）　基层法律服务所应当建立健全执业管理、利益冲突审查、收费与财务管理、投诉查处、年度考核、档案管理等制度，
建立与健全事项
-/
def check_6ddbca4bca15_35 : Rule := ⟨.both, "基层法律服务所", "执业管理、利益冲突审查、收费与财务管理、投诉查处、年度考核、档案管理等制度"⟩
theorem rule_6ddbca4bca15_35 (e : Evidence) :
    review check_6ddbca4bca15_35 e = .missing ↔ gap check_6ddbca4bca15_35 e :=
  gap_iff check_6ddbca4bca15_35 e
example : tests check_6ddbca4bca15_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将大气环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_01c5111672d9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "大气环境保护工作"⟩
theorem rule_01c5111672d9_4 (e : Evidence) :
    review check_01c5111672d9_4 e = .missing ↔ gap check_01c5111672d9_4 e :=
  gap_iff check_01c5111672d9_4 e
example : tests check_01c5111672d9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十四条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当建立大气环境保护责任制度，
建立或设立事项
-/
def check_01c5111672d9_14 : Rule := ⟨.establish, "向大气排放污染物的企业事业单位和其他生产经营者，", "大气环境保护责任制度"⟩
theorem rule_01c5111672d9_14 (e : Evidence) :
    review check_01c5111672d9_14 e = .missing ↔ gap check_01c5111672d9_14 e :=
  gap_iff check_01c5111672d9_14 e
example : tests check_01c5111672d9_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第二十五条（节选）　市、区县（自治县）人民政府应当将行政执法工作纳入法治建设考核，
纳入或列入事项
-/
def check_e4b13ef22c8d_25 : Rule := ⟨.includeIn "法治建设考核", "市、区县（自治县）人民政府", "行政执法工作"⟩
theorem rule_e4b13ef22c8d_25 (e : Evidence) :
    review check_e4b13ef22c8d_25 e = .missing ↔ gap check_e4b13ef22c8d_25 e :=
  gap_iff check_e4b13ef22c8d_25 e
example : tests check_e4b13ef22c8d_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第十四条（节选）　大足石刻保护管理机构实施大足石刻修缮、抢险加固、保护性设施建设等文物保护工程，应当制定文物保护工程方案，
制定文件
-/
def check_b84bd87824c1_14 : Rule := ⟨.formulate, "大足石刻保护管理机构实施大足石刻修缮、抢险加固、保护性设施建设等文物保护工程，", "文物保护工程方案"⟩
theorem rule_b84bd87824c1_14 (e : Evidence) :
    review check_b84bd87824c1_14 e = .missing ↔ gap check_b84bd87824c1_14 e :=
  gap_iff check_b84bd87824c1_14 e
example : tests check_b84bd87824c1_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第四十八条（节选）　天然气经营企业改动市政天然气设施的，应当制定改动方案，
制定文件
-/
def check_bb459f0b56b4_48 : Rule := ⟨.formulate, "天然气经营企业改动市政天然气设施的，", "改动方案"⟩
theorem rule_bb459f0b56b4_48 (e : Evidence) :
    review check_bb459f0b56b4_48 e = .missing ↔ gap check_bb459f0b56b4_48 e :=
  gap_iff check_bb459f0b56b4_48 e
example : tests check_bb459f0b56b4_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第四条（节选）　市人民政府应当建立失业保险调剂基金。
建立或设立事项
-/
def check_e06597f54209_4 : Rule := ⟨.establish, "市人民政府", "失业保险调剂基金"⟩
theorem rule_e06597f54209_4 (e : Evidence) :
    review check_e06597f54209_4 e = .missing ↔ gap check_e06597f54209_4 e :=
  gap_iff check_e06597f54209_4 e
example : tests check_e06597f54209_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第八条（节选）　市人民代表大会常务委员会主持本级人民代表大会代表的选举，指导本行政区域内区县（自治县）和乡、民族乡、镇的人民代表大会代表的选举工作，应当设立选举指导机构，
建立或设立事项
-/
def check_2a1150c521ab_8 : Rule := ⟨.establish, "市人民代表大会常务委员会主持本级人民代表大会代表的选举，指导本行政区域内区县（自治县）和乡、民族乡、镇的人民代表大会代表的选举工作，", "选举指导机构"⟩
theorem rule_2a1150c521ab_8 (e : Evidence) :
    review check_2a1150c521ab_8 e = .missing ↔ gap check_2a1150c521ab_8 e :=
  gap_iff check_2a1150c521ab_8 e
example : tests check_2a1150c521ab_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当将反家庭暴力工作纳入网格治理体系，
纳入或列入事项
-/
def check_dc0456dfb0b0_6 : Rule := ⟨.includeIn "网格治理体系", "乡镇人民政府、街道办事处", "反家庭暴力工作"⟩
theorem rule_dc0456dfb0b0_6 (e : Evidence) :
    review check_dc0456dfb0b0_6 e = .missing ↔ gap check_dc0456dfb0b0_6 e :=
  gap_iff check_dc0456dfb0b0_6 e
example : tests check_dc0456dfb0b0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当将反家庭暴力宣传教育纳入普法工作规划，
纳入或列入事项
-/
def check_dc0456dfb0b0_12 : Rule := ⟨.includeIn "普法工作规划", "市、区县（自治县）人民政府", "反家庭暴力宣传教育"⟩
theorem rule_dc0456dfb0b0_12 (e : Evidence) :
    review check_dc0456dfb0b0_12 e = .missing ↔ gap check_dc0456dfb0b0_12 e :=
  gap_iff check_dc0456dfb0b0_12 e
example : tests check_dc0456dfb0b0_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十一条（节选）　人民法院、公安机关、妇女联合会应当建立一站式人身安全保护令申请工作机制。
建立或设立事项
-/
def check_dc0456dfb0b0_31 : Rule := ⟨.establish, "人民法院、公安机关、妇女联合会", "一站式人身安全保护令申请工作机制"⟩
theorem rule_dc0456dfb0b0_31 (e : Evidence) :
    review check_dc0456dfb0b0_31 e = .missing ↔ gap check_dc0456dfb0b0_31 e :=
  gap_iff check_dc0456dfb0b0_31 e
example : tests check_dc0456dfb0b0_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十条（节选）　人大常委会应当制定年度监督工作计划，
制定文件
-/
def check_5da8a2c44507_10 : Rule := ⟨.formulate, "人大常委会", "年度监督工作计划"⟩
theorem rule_5da8a2c44507_10 (e : Evidence) :
    review check_5da8a2c44507_10 e = .missing ↔ gap check_5da8a2c44507_10 e :=
  gap_iff check_5da8a2c44507_10 e
example : tests check_5da8a2c44507_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三十九条（节选）　人大常委会应当完善备案审查衔接联动机制，
健全或完善事项
-/
def check_5da8a2c44507_39 : Rule := ⟨.improve, "人大常委会", "备案审查衔接联动机制"⟩
theorem rule_5da8a2c44507_39 (e : Evidence) :
    review check_5da8a2c44507_39 e = .missing ↔ gap check_5da8a2c44507_39 e :=
  gap_iff check_5da8a2c44507_39 e
example : tests check_5da8a2c44507_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十九条（节选）　市、区县（自治县）人民政府应当将国家赔偿费用列入本级年度财政预算。
纳入或列入事项
-/
def check_c9128369c006_49 : Rule := ⟨.includeIn "本级年度财政预算", "市、区县（自治县）人民政府", "国家赔偿费用"⟩
theorem rule_c9128369c006_49 (e : Evidence) :
    review check_c9128369c006_49 e = .missing ↔ gap check_c9128369c006_49 e :=
  gap_iff check_c9128369c006_49 e
example : tests check_c9128369c006_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第六条（节选）　教育和其他有关行政管理部门，应当将用语用字规范化列入对学校、幼儿园及其他教育机构进行检查和评估的内容。
纳入或列入事项
-/
def check_1bd6413f0e4d_6 : Rule := ⟨.includeIn "对学校、幼儿园及其他教育机构进行检查和评估的内容", "教育和其他有关行政管理部门，", "用语用字规范化"⟩
theorem rule_1bd6413f0e4d_6 (e : Evidence) :
    review check_1bd6413f0e4d_6 e = .missing ↔ gap check_1bd6413f0e4d_6 e :=
  gap_iff check_1bd6413f0e4d_6 e
example : tests check_1bd6413f0e4d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第四条（节选）　村应当建立村务监督委员会，
建立或设立事项
-/
def check_ec5f7c1f0bbc_4 : Rule := ⟨.establish, "村", "村务监督委员会"⟩
theorem rule_ec5f7c1f0bbc_4 (e : Evidence) :
    review check_ec5f7c1f0bbc_4 e = .missing ↔ gap check_ec5f7c1f0bbc_4 e :=
  gap_iff check_ec5f7c1f0bbc_4 e
example : tests check_ec5f7c1f0bbc_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十一条（节选）　村民委员会应当建立印章管理制度。
建立或设立事项
-/
def check_ec5f7c1f0bbc_21 : Rule := ⟨.establish, "村民委员会", "印章管理制度"⟩
theorem rule_ec5f7c1f0bbc_21 (e : Evidence) :
    review check_ec5f7c1f0bbc_21 e = .missing ↔ gap check_ec5f7c1f0bbc_21 e :=
  gap_iff check_ec5f7c1f0bbc_21 e
example : tests check_ec5f7c1f0bbc_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第五条（节选）　市、区县（自治县）人民政府应当将水土保持工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_8216a44c56b8_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区县（自治县）人民政府", "水土保持工作"⟩
theorem rule_8216a44c56b8_5 (e : Evidence) :
    review check_8216a44c56b8_5 e = .missing ↔ gap check_8216a44c56b8_5 e :=
  gap_iff check_8216a44c56b8_5 e
example : tests check_8216a44c56b8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第六条（节选）　市、区县（自治县）人民政府应当建立水土保持目标责任制和考核奖惩制度，
建立或设立事项
-/
def check_8216a44c56b8_6 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "水土保持目标责任制和考核奖惩制度"⟩
theorem rule_8216a44c56b8_6 (e : Evidence) :
    review check_8216a44c56b8_6 e = .missing ↔ gap check_8216a44c56b8_6 e :=
  gap_iff check_8216a44c56b8_6 e
example : tests check_8216a44c56b8_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三十七条（节选）　市、区县（自治县）人民政府应当将水土保持监测所需经费纳入本级财政预算，
纳入或列入事项
-/
def check_8216a44c56b8_37 : Rule := ⟨.includeIn "本级财政预算", "市、区县（自治县）人民政府", "水土保持监测所需经费"⟩
theorem rule_8216a44c56b8_37 (e : Evidence) :
    review check_8216a44c56b8_37 e = .missing ↔ gap check_8216a44c56b8_37 e :=
  gap_iff check_8216a44c56b8_37 e
example : tests check_8216a44c56b8_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第三条（节选）　市和区县（自治县）人民政府应当把渔业生产纳入国民经济发展计划，
纳入或列入事项
-/
def check_d8770e9b5b00_3 : Rule := ⟨.includeIn "国民经济发展计划", "市和区县（自治县）人民政府", "渔业生产"⟩
theorem rule_d8770e9b5b00_3 (e : Evidence) :
    review check_d8770e9b5b00_3 e = .missing ↔ gap check_d8770e9b5b00_3 e :=
  gap_iff check_d8770e9b5b00_3 e
example : tests check_d8770e9b5b00_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第五条（节选）　市、区县（自治县）红十字会应当建立健全红十字应急救援体系，
建立与健全事项
-/
def check_19c49ad7ff09_5 : Rule := ⟨.both, "市、区县（自治县）红十字会", "红十字应急救援体系"⟩
theorem rule_19c49ad7ff09_5 (e : Evidence) :
    review check_19c49ad7ff09_5 e = .missing ↔ gap check_19c49ad7ff09_5 e :=
  gap_iff check_19c49ad7ff09_5 e
example : tests check_19c49ad7ff09_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第七条（节选）　市、区县（自治县）红十字会应当建立应急救护培训长效机制，
建立或设立事项
-/
def check_19c49ad7ff09_7 : Rule := ⟨.establish, "市、区县（自治县）红十字会", "应急救护培训长效机制"⟩
theorem rule_19c49ad7ff09_7 (e : Evidence) :
    review check_19c49ad7ff09_7 e = .missing ↔ gap check_19c49ad7ff09_7 e :=
  gap_iff check_19c49ad7ff09_7 e
example : tests check_19c49ad7ff09_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当将红十字志愿服务工作纳入志愿服务工作整体规划。
纳入或列入事项
-/
def check_19c49ad7ff09_14 : Rule := ⟨.includeIn "志愿服务工作整体规划", "市、区县（自治县）人民政府", "红十字志愿服务工作"⟩
theorem rule_19c49ad7ff09_14 (e : Evidence) :
    review check_19c49ad7ff09_14 e = .missing ↔ gap check_19c49ad7ff09_14 e :=
  gap_iff check_19c49ad7ff09_14 e
example : tests check_19c49ad7ff09_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十五条（节选）　教育部门应当将红十字青少年工作纳入未成年人思想道德建设和大学生思想政治教育的整体规划，
纳入或列入事项
-/
def check_19c49ad7ff09_15 : Rule := ⟨.includeIn "未成年人思想道德建设和大学生思想政治教育的整体规划", "教育部门", "红十字青少年工作"⟩
theorem rule_19c49ad7ff09_15 (e : Evidence) :
    review check_19c49ad7ff09_15 e = .missing ↔ gap check_19c49ad7ff09_15 e :=
  gap_iff check_19c49ad7ff09_15 e
example : tests check_19c49ad7ff09_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第二十七条（节选）　市、区县（自治县）人民政府应当将职业学校教育经费列入年度财政预算，
纳入或列入事项
-/
def check_7886f47ea6fe_27 : Rule := ⟨.includeIn "年度财政预算", "市、区县（自治县）人民政府", "职业学校教育经费"⟩
theorem rule_7886f47ea6fe_27 (e : Evidence) :
    review check_7886f47ea6fe_27 e = .missing ↔ gap check_7886f47ea6fe_27 e :=
  gap_iff check_7886f47ea6fe_27 e
example : tests check_7886f47ea6fe_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第七条（节选）　市、区县（自治县）人民政府应当将家庭教育事业发展列入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c88e19429304_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "家庭教育事业发展"⟩
theorem rule_c88e19429304_7 (e : Evidence) :
    review check_c88e19429304_7 e = .missing ↔ gap check_c88e19429304_7 e :=
  gap_iff check_c88e19429304_7 e
example : tests check_c88e19429304_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第十九条（节选）　中小学、幼儿园应当建立健全家庭教育工作制度，
建立与健全事项
-/
def check_c88e19429304_19 : Rule := ⟨.both, "中小学、幼儿园", "家庭教育工作制度"⟩
theorem rule_c88e19429304_19 (e : Evidence) :
    review check_c88e19429304_19 e = .missing ↔ gap check_c88e19429304_19 e :=
  gap_iff check_c88e19429304_19 e
example : tests check_c88e19429304_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二十条（节选）　中小学、幼儿园应当将家庭教育工作纳入教职工业务培训内容，
纳入或列入事项
-/
def check_c88e19429304_20 : Rule := ⟨.includeIn "教职工业务培训内容", "中小学、幼儿园", "家庭教育工作"⟩
theorem rule_c88e19429304_20 (e : Evidence) :
    review check_c88e19429304_20 e = .missing ↔ gap check_c88e19429304_20 e :=
  gap_iff check_c88e19429304_20 e
example : tests check_c88e19429304_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二十一条（节选）　教师进修培训机构应当将家庭教育课程纳入师资培训计划。
纳入或列入事项
-/
def check_c88e19429304_21 : Rule := ⟨.includeIn "师资培训计划", "教师进修培训机构", "家庭教育课程"⟩
theorem rule_c88e19429304_21 (e : Evidence) :
    review check_c88e19429304_21 e = .missing ↔ gap check_c88e19429304_21 e :=
  gap_iff check_c88e19429304_21 e
example : tests check_c88e19429304_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十三条（节选）　市、区县（自治县）人民政府应当将家庭教育指导服务纳入城乡公共服务，
纳入或列入事项
-/
def check_c88e19429304_33 : Rule := ⟨.includeIn "城乡公共服务", "市、区县（自治县）人民政府", "家庭教育指导服务"⟩
theorem rule_c88e19429304_33 (e : Evidence) :
    review check_c88e19429304_33 e = .missing ↔ gap check_c88e19429304_33 e :=
  gap_iff check_c88e19429304_33 e
example : tests check_c88e19429304_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十五条（节选）　市、区县（自治县）人民政府应当建立家庭教育培训制度，
建立或设立事项
-/
def check_c88e19429304_35 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "家庭教育培训制度"⟩
theorem rule_c88e19429304_35 (e : Evidence) :
    review check_c88e19429304_35 e = .missing ↔ gap check_c88e19429304_35 e :=
  gap_iff check_c88e19429304_35 e
example : tests check_c88e19429304_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十九条（节选）　市、区县（自治县）人民政府应当制定家庭教育规划和年度工作计划，
制定文件
-/
def check_c88e19429304_39 : Rule := ⟨.formulate, "市、区县（自治县）人民政府", "家庭教育规划和年度工作计划"⟩
theorem rule_c88e19429304_39 (e : Evidence) :
    review check_c88e19429304_39 e = .missing ↔ gap check_c88e19429304_39 e :=
  gap_iff check_c88e19429304_39 e
example : tests check_c88e19429304_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十三条（节选）　市、区县（自治县）人民政府应当建立失业预警制度和支持企业稳定就业制度。
建立或设立事项
-/
def check_e3ea40d64a96_13 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "失业预警制度和支持企业稳定就业制度"⟩
theorem rule_e3ea40d64a96_13 (e : Evidence) :
    review check_e3ea40d64a96_13 e = .missing ↔ gap check_e3ea40d64a96_13 e :=
  gap_iff check_e3ea40d64a96_13 e
example : tests check_e3ea40d64a96_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三十七条（节选）　市、区县（自治县）人民政府应当建立健全高技能人才培养、使用、激励机制，
建立与健全事项
-/
def check_e3ea40d64a96_37 : Rule := ⟨.both, "市、区县（自治县）人民政府", "高技能人才培养、使用、激励机制"⟩
theorem rule_e3ea40d64a96_37 (e : Evidence) :
    review check_e3ea40d64a96_37 e = .missing ↔ gap check_e3ea40d64a96_37 e :=
  gap_iff check_e3ea40d64a96_37 e
example : tests check_e3ea40d64a96_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第十条（节选）　市、区县（自治县）人民政府应当健全川剧传承体系，
健全或完善事项
-/
def check_4efb20da22f9_10 : Rule := ⟨.improve, "市、区县（自治县）人民政府", "川剧传承体系"⟩
theorem rule_4efb20da22f9_10 (e : Evidence) :
    review check_4efb20da22f9_10 e = .missing ↔ gap check_4efb20da22f9_10 e :=
  gap_iff check_4efb20da22f9_10 e
example : tests check_4efb20da22f9_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第十四条（节选）　国有川剧艺术表演团体应当建立健全收入分配激励机制，
建立与健全事项
-/
def check_4efb20da22f9_14 : Rule := ⟨.both, "国有川剧艺术表演团体", "收入分配激励机制"⟩
theorem rule_4efb20da22f9_14 (e : Evidence) :
    review check_4efb20da22f9_14 e = .missing ↔ gap check_4efb20da22f9_14 e :=
  gap_iff check_4efb20da22f9_14 e
example : tests check_4efb20da22f9_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第八条（节选）　经济信息部门应当建立健全工业设计市场主体培育体系，
建立与健全事项
-/
def check_0603ba94536e_8 : Rule := ⟨.both, "经济信息部门", "工业设计市场主体培育体系"⟩
theorem rule_0603ba94536e_8 (e : Evidence) :
    review check_0603ba94536e_8 e = .missing ↔ gap check_0603ba94536e_8 e :=
  gap_iff check_0603ba94536e_8 e
example : tests check_0603ba94536e_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当健全工业设计公共服务体系，
健全或完善事项
-/
def check_0603ba94536e_19 : Rule := ⟨.improve, "市、区县（自治县）人民政府", "工业设计公共服务体系"⟩
theorem rule_0603ba94536e_19 (e : Evidence) :
    review check_0603ba94536e_19 e = .missing ↔ gap check_0603ba94536e_19 e :=
  gap_iff check_0603ba94536e_19 e
example : tests check_0603ba94536e_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第二十二条（节选）　市经济信息、统计等部门应当完善监测和评价体系，
健全或完善事项
-/
def check_0603ba94536e_22 : Rule := ⟨.improve, "市经济信息、统计等部门", "监测和评价体系"⟩
theorem rule_0603ba94536e_22 (e : Evidence) :
    review check_0603ba94536e_22 e = .missing ↔ gap check_0603ba94536e_22 e :=
  gap_iff check_0603ba94536e_22 e
example : tests check_0603ba94536e_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十九条（节选）　企业应当建立劳动争议调解委员会，
建立或设立事项
-/
def check_bbaa37f8d789_29 : Rule := ⟨.establish, "企业", "劳动争议调解委员会"⟩
theorem rule_bbaa37f8d789_29 (e : Evidence) :
    review check_bbaa37f8d789_29 e = .missing ↔ gap check_bbaa37f8d789_29 e :=
  gap_iff check_bbaa37f8d789_29 e
example : tests check_bbaa37f8d789_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十四条（节选）　相关部门应当完善培训、激励、管理制度，
健全或完善事项
-/
def check_0efdf1de99bd_14 : Rule := ⟨.improve, "相关部门", "培训、激励、管理制度"⟩
theorem rule_0efdf1de99bd_14 (e : Evidence) :
    review check_0efdf1de99bd_14 e = .missing ↔ gap check_0efdf1de99bd_14 e :=
  gap_iff check_0efdf1de99bd_14 e
example : tests check_0efdf1de99bd_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十八条（节选）　平安建设统筹协调机构成员单位应当建立健全安全稳定风险隐患分析研判和预警响应机制，
建立与健全事项
-/
def check_0efdf1de99bd_18 : Rule := ⟨.both, "平安建设统筹协调机构成员单位", "安全稳定风险隐患分析研判和预警响应机制"⟩
theorem rule_0efdf1de99bd_18 (e : Evidence) :
    review check_0efdf1de99bd_18 e = .missing ↔ gap check_0efdf1de99bd_18 e :=
  gap_iff check_0efdf1de99bd_18 e
example : tests check_0efdf1de99bd_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十九条（节选）　涉及风险隐患的单位应当建立健全安全稳定风险隐患应急处置机制，
建立与健全事项
-/
def check_0efdf1de99bd_19 : Rule := ⟨.both, "涉及风险隐患的单位", "安全稳定风险隐患应急处置机制"⟩
theorem rule_0efdf1de99bd_19 (e : Evidence) :
    review check_0efdf1de99bd_19 e = .missing ↔ gap check_0efdf1de99bd_19 e :=
  gap_iff check_0efdf1de99bd_19 e
example : tests check_0efdf1de99bd_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十八条（节选）　金融管理部门应当建立健全金融风险防范和化解工作机制，
建立与健全事项
-/
def check_0efdf1de99bd_38 : Rule := ⟨.both, "金融管理部门", "金融风险防范和化解工作机制"⟩
theorem rule_0efdf1de99bd_38 (e : Evidence) :
    review check_0efdf1de99bd_38 e = .missing ↔ gap check_0efdf1de99bd_38 e :=
  gap_iff check_0efdf1de99bd_38 e
example : tests check_0efdf1de99bd_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四十八条（节选）　平安建设统筹协调机构应当建立健全平安建设表彰奖励机制，
建立与健全事项
-/
def check_0efdf1de99bd_48 : Rule := ⟨.both, "平安建设统筹协调机构", "平安建设表彰奖励机制"⟩
theorem rule_0efdf1de99bd_48 (e : Evidence) :
    review check_0efdf1de99bd_48 e = .missing ↔ gap check_0efdf1de99bd_48 e :=
  gap_iff check_0efdf1de99bd_48 e
example : tests check_0efdf1de99bd_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第六条（节选）　市、区县（自治县）人民政府应当将建筑业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_9502480e74c6_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区县（自治县）人民政府", "建筑业"⟩
theorem rule_9502480e74c6_6 (e : Evidence) :
    review check_9502480e74c6_6 e = .missing ↔ gap check_9502480e74c6_6 e :=
  gap_iff check_9502480e74c6_6 e
example : tests check_9502480e74c6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三十四条（节选）　建设单位，勘察、设计单位，监理单位和建筑企业都应当建立健全质量管理和保障体系，
建立与健全事项
-/
def check_9502480e74c6_34 : Rule := ⟨.both, "建设单位，勘察、设计单位，监理单位和建筑企业都", "质量管理和保障体系"⟩
theorem rule_9502480e74c6_34 (e : Evidence) :
    review check_9502480e74c6_34 e = .missing ↔ gap check_9502480e74c6_34 e :=
  gap_iff check_9502480e74c6_34 e
example : tests check_9502480e74c6_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将建筑节能工作纳入本级国民经济和社会发展计划、能源发展规划。
纳入或列入事项
-/
def check_16d9b2888cc0_4 : Rule := ⟨.includeIn "本级国民经济和社会发展计划、能源发展规划", "市、区县（自治县）人民政府", "建筑节能工作"⟩
theorem rule_16d9b2888cc0_4 (e : Evidence) :
    review check_16d9b2888cc0_4 e = .missing ↔ gap check_16d9b2888cc0_4 e :=
  gap_iff check_16d9b2888cc0_4 e
example : tests check_16d9b2888cc0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第六条（节选）　市、区县（自治县）人民政府应当建立健全开发区与其他区域的合作机制，
建立与健全事项
-/
def check_319d75fe0530_6 : Rule := ⟨.both, "市、区县（自治县）人民政府", "开发区与其他区域的合作机制"⟩
theorem rule_319d75fe0530_6 (e : Evidence) :
    review check_319d75fe0530_6 e = .missing ↔ gap check_319d75fe0530_6 e :=
  gap_iff check_319d75fe0530_6 e
example : tests check_319d75fe0530_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二十四条（节选）　市、区县（自治县）人民政府应当建立开发区用地保障机制，
建立或设立事项
-/
def check_319d75fe0530_24 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "开发区用地保障机制"⟩
theorem rule_319d75fe0530_24 (e : Evidence) :
    review check_319d75fe0530_24 e = .missing ↔ gap check_319d75fe0530_24 e :=
  gap_iff check_319d75fe0530_24 e
example : tests check_319d75fe0530_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二十六条（节选）　市、区县（自治县）人民政府应当建立健全开发区存量用地盘活机制，
建立与健全事项
-/
def check_319d75fe0530_26 : Rule := ⟨.both, "市、区县（自治县）人民政府", "开发区存量用地盘活机制"⟩
theorem rule_319d75fe0530_26 (e : Evidence) :
    review check_319d75fe0530_26 e = .missing ↔ gap check_319d75fe0530_26 e :=
  gap_iff check_319d75fe0530_26 e
example : tests check_319d75fe0530_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十条（节选）　开发区应当建立安全风险评估论证机制，
建立或设立事项
-/
def check_319d75fe0530_30 : Rule := ⟨.establish, "开发区", "安全风险评估论证机制"⟩
theorem rule_319d75fe0530_30 (e : Evidence) :
    review check_319d75fe0530_30 e = .missing ↔ gap check_319d75fe0530_30 e :=
  gap_iff check_319d75fe0530_30 e
example : tests check_319d75fe0530_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第五十条（节选）　市、区县（自治县）人民政府以及开发区管理机构应当建立健全维权、投诉协调机制，
建立与健全事项
-/
def check_319d75fe0530_50 : Rule := ⟨.both, "市、区县（自治县）人民政府以及开发区管理机构", "维权、投诉协调机制"⟩
theorem rule_319d75fe0530_50 (e : Evidence) :
    review check_319d75fe0530_50 e = .missing ↔ gap check_319d75fe0530_50 e :=
  gap_iff check_319d75fe0530_50 e
example : tests check_319d75fe0530_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第五十二条（节选）　市、区县（自治县）人民代表大会常务委员会应当建立对开发区建设发展工作的监督机制。
建立或设立事项
-/
def check_319d75fe0530_52 : Rule := ⟨.establish, "市、区县（自治县）人民代表大会常务委员会", "对开发区建设发展工作的监督机制"⟩
theorem rule_319d75fe0530_52 (e : Evidence) :
    review check_319d75fe0530_52 e = .missing ↔ gap check_319d75fe0530_52 e :=
  gap_iff check_319d75fe0530_52 e
example : tests check_319d75fe0530_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第五条（节选）　市、区县（自治县）人民政府应当将志愿服务事业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b0e86174e2ee_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "志愿服务事业发展"⟩
theorem rule_b0e86174e2ee_5 (e : Evidence) :
    review check_b0e86174e2ee_5 e = .missing ↔ gap check_b0e86174e2ee_5 e :=
  gap_iff check_b0e86174e2ee_5 e
example : tests check_b0e86174e2ee_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十四条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关人民政府应当建立协调机制，
建立或设立事项
-/
def check_b0e86174e2ee_24 : Rule := ⟨.establish, "发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关人民政府", "协调机制"⟩
theorem rule_b0e86174e2ee_24 (e : Evidence) :
    review check_b0e86174e2ee_24 e = .missing ↔ gap check_b0e86174e2ee_24 e :=
  gap_iff check_b0e86174e2ee_24 e
example : tests check_b0e86174e2ee_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第三十三条（节选）　教育行政主管部门、学校和有关社会组织应当将培养青少年志愿服务意识纳入思想品德教育内容，
纳入或列入事项
-/
def check_b0e86174e2ee_33 : Rule := ⟨.includeIn "思想品德教育内容", "教育行政主管部门、学校和有关社会组织", "培养青少年志愿服务意识"⟩
theorem rule_b0e86174e2ee_33 (e : Evidence) :
    review check_b0e86174e2ee_33 e = .missing ↔ gap check_b0e86174e2ee_33 e :=
  gap_iff check_b0e86174e2ee_33 e
example : tests check_b0e86174e2ee_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将慈善事业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ebebb7db639a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "慈善事业发展"⟩
theorem rule_ebebb7db639a_4 (e : Evidence) :
    review check_ebebb7db639a_4 e = .missing ↔ gap check_ebebb7db639a_4 e :=
  gap_iff check_ebebb7db639a_4 e
example : tests check_ebebb7db639a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十条（节选）　学校等教育机构应当将慈善教育纳入德育教学内容，
纳入或列入事项
-/
def check_ebebb7db639a_20 : Rule := ⟨.includeIn "德育教学内容", "学校等教育机构", "慈善教育"⟩
theorem rule_ebebb7db639a_20 (e : Evidence) :
    review check_ebebb7db639a_20 e = .missing ↔ gap check_ebebb7db639a_20 e :=
  gap_iff check_ebebb7db639a_20 e
example : tests check_ebebb7db639a_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第二十九条（节选）　国家机关、社会团体、企业事业单位等组织应当将文明行为规范纳入培训内容，
纳入或列入事项
-/
def check_5d1e7e210deb_29 : Rule := ⟨.includeIn "培训内容", "国家机关、社会团体、企业事业单位等组织", "文明行为规范"⟩
theorem rule_5d1e7e210deb_29 (e : Evidence) :
    review check_5d1e7e210deb_29 e = .missing ↔ gap check_5d1e7e210deb_29 e :=
  gap_iff check_5d1e7e210deb_29 e
example : tests check_5d1e7e210deb_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三十条（节选）　学校应当将文明行为规范纳入教育内容，
纳入或列入事项
-/
def check_5d1e7e210deb_30 : Rule := ⟨.includeIn "教育内容", "学校", "文明行为规范"⟩
theorem rule_5d1e7e210deb_30 (e : Evidence) :
    review check_5d1e7e210deb_30 e = .missing ↔ gap check_5d1e7e210deb_30 e :=
  gap_iff check_5d1e7e210deb_30 e
example : tests check_5d1e7e210deb_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三十八条（节选）　市、区县（自治县）人民政府应当将文明行为促进工作纳入工作目标考核，
纳入或列入事项
-/
def check_5d1e7e210deb_38 : Rule := ⟨.includeIn "工作目标考核", "市、区县（自治县）人民政府", "文明行为促进工作"⟩
theorem rule_5d1e7e210deb_38 (e : Evidence) :
    review check_5d1e7e210deb_38 e = .missing ↔ gap check_5d1e7e210deb_38 e :=
  gap_iff check_5d1e7e210deb_38 e
example : tests check_5d1e7e210deb_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十条（节选）　市、区县（自治县）人民政府根据旅游发展规划应当编制重点旅游资源开发利用的专项规划。
编制文件
-/
def check_f9de6045d20c_20 : Rule := ⟨.compile, "市、区县（自治县）人民政府根据旅游发展规划", "重点旅游资源开发利用的专项规划"⟩
theorem rule_f9de6045d20c_20 (e : Evidence) :
    review check_f9de6045d20c_20 e = .missing ↔ gap check_f9de6045d20c_20 e :=
  gap_iff check_f9de6045d20c_20 e
example : tests check_f9de6045d20c_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十条（节选）　本市应当建立健全智能网联汽车安全保障体系，
建立与健全事项
-/
def check_9b47cd5a9146_30 : Rule := ⟨.both, "本市", "智能网联汽车安全保障体系"⟩
theorem rule_9b47cd5a9146_30 (e : Evidence) :
    review check_9b47cd5a9146_30 e = .missing ↔ gap check_9b47cd5a9146_30 e :=
  gap_iff check_9b47cd5a9146_30 e
example : tests check_9b47cd5a9146_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十九条（节选）　市、区县（自治县）人民政府及其有关部门应当建立适应智能网联汽车新业态、新特点的包容审慎监管机制，
建立或设立事项
-/
def check_9b47cd5a9146_39 : Rule := ⟨.establish, "市、区县（自治县）人民政府及其有关部门", "适应智能网联汽车新业态、新特点的包容审慎监管机制"⟩
theorem rule_9b47cd5a9146_39 (e : Evidence) :
    review check_9b47cd5a9146_39 e = .missing ↔ gap check_9b47cd5a9146_39 e :=
  gap_iff check_9b47cd5a9146_39 e
example : tests check_9b47cd5a9146_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第四十一条（节选）　市、区县（自治县）人民政府应当建立健全智能网联汽车产业人才引进、评价与激励机制，
建立与健全事项
-/
def check_9b47cd5a9146_41 : Rule := ⟨.both, "市、区县（自治县）人民政府", "智能网联汽车产业人才引进、评价与激励机制"⟩
theorem rule_9b47cd5a9146_41 (e : Evidence) :
    review check_9b47cd5a9146_41 e = .missing ↔ gap check_9b47cd5a9146_41 e :=
  gap_iff check_9b47cd5a9146_41 e
example : tests check_9b47cd5a9146_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第五条（节选）　市和区县（自治县）人民政府应当将未成年人保护工作、预防未成年人犯罪工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_3319b6f498f7_5 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市和区县（自治县）人民政府", "未成年人保护工作、预防未成年人犯罪工作"⟩
theorem rule_3319b6f498f7_5 (e : Evidence) :
    review check_3319b6f498f7_5 e = .missing ↔ gap check_3319b6f498f7_5 e :=
  gap_iff check_3319b6f498f7_5 e
example : tests check_3319b6f498f7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第四十五条（节选）　市、区县（自治县）人民政府以及乡（镇）人民政府、街道办事处应当制定村镇供水应急预案。
制定文件
-/
def check_c4c5ea623b58_45 : Rule := ⟨.formulate, "市、区县（自治县）人民政府以及乡（镇）人民政府、街道办事处", "村镇供水应急预案"⟩
theorem rule_c4c5ea623b58_45 (e : Evidence) :
    review check_c4c5ea623b58_45 e = .missing ↔ gap check_c4c5ea623b58_45 e :=
  gap_iff check_c4c5ea623b58_45 e
example : tests check_c4c5ea623b58_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
