import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第四十六条（节选）　县、区人民政府应当制定老旧住宅小区改造整治规划、整治标准和年度计划，
制定文件
-/
def check_f5f9713e0230_46 : Rule := ⟨.formulate, "县、区人民政府", "老旧住宅小区改造整治规划、整治标准和年度计划"⟩
theorem rule_f5f9713e0230_46 (e : Evidence) :
    review check_f5f9713e0230_46 e = .missing ↔ gap check_f5f9713e0230_46 e :=
  gap_iff check_f5f9713e0230_46 e
example : tests check_f5f9713e0230_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第五条（节选）　市、县（区）人民政府应当将公园和广场规划、建设、保护与管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9884e0b93c7b_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "公园和广场规划、建设、保护与管理"⟩
theorem rule_9884e0b93c7b_5 (e : Evidence) :
    review check_9884e0b93c7b_5 e = .missing ↔ gap check_9884e0b93c7b_5 e :=
  gap_iff check_9884e0b93c7b_5 e
example : tests check_9884e0b93c7b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第七条（节选）　市、县（市）人民政府应当将城市公共交通发展纳入当地国民经济和社会发展中长期规划及年度计划，
纳入或列入事项
-/
def check_f26ccb379476_7 : Rule := ⟨.includeIn "当地国民经济和社会发展中长期规划及年度计划", "市、县（市）人民政府", "城市公共交通发展"⟩
theorem rule_f26ccb379476_7 (e : Evidence) :
    review check_f26ccb379476_7 e = .missing ↔ gap check_f26ccb379476_7 e :=
  gap_iff check_f26ccb379476_7 e
example : tests check_f26ccb379476_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第九条（节选）　市、县（市）人民政府应当建立、健全城市公共交通运营者（以下简称公交企业）成本费用和政策性亏损审计与评价制度以及财政补贴、补偿机制。
建立与健全事项
-/
def check_f26ccb379476_9 : Rule := ⟨.both, "市、县（市）人民政府", "城市公共交通运营者（以下简称公交企业）成本费用和政策性亏损审计与评价制度以及财政补贴、补偿机制"⟩
theorem rule_f26ccb379476_9 (e : Evidence) :
    review check_f26ccb379476_9 e = .missing ↔ gap check_f26ccb379476_9 e :=
  gap_iff check_f26ccb379476_9 e
example : tests check_f26ccb379476_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三条（节选）　市、县、区人民政府应当将市容环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_093afb1bf54f_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县、区人民政府", "市容环境卫生事业"⟩
theorem rule_093afb1bf54f_3 (e : Evidence) :
    review check_093afb1bf54f_3 e = .missing ↔ gap check_093afb1bf54f_3 e :=
  gap_iff check_093afb1bf54f_3 e
example : tests check_093afb1bf54f_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第四条（节选）　市、县、区人民政府应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c00ed16539d1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县、区人民政府", "城市绿化建设"⟩
theorem rule_c00ed16539d1_4 (e : Evidence) :
    review check_c00ed16539d1_4 e = .missing ↔ gap check_c00ed16539d1_4 e :=
  gap_iff check_c00ed16539d1_4 e
example : tests check_c00ed16539d1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第十五条（节选）　新建、改建和扩建的建设工程项目应当将附属绿化工程费用纳入投资预算。
纳入或列入事项
-/
def check_c00ed16539d1_15 : Rule := ⟨.includeIn "投资预算", "新建、改建和扩建的建设工程项目", "附属绿化工程费用"⟩
theorem rule_c00ed16539d1_15 (e : Evidence) :
    review check_c00ed16539d1_15 e = .missing ↔ gap check_c00ed16539d1_15 e :=
  gap_iff check_c00ed16539d1_15 e
example : tests check_c00ed16539d1_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第十一条（节选）　未达到国家大气环境质量标准的县、区人民政府，应当制定大气环境质量限期达标规划和大气污染防治年度实施计划，
制定文件
-/
def check_93b9ec6be6c3_11 : Rule := ⟨.formulate, "未达到国家大气环境质量标准的县、区人民政府，", "大气环境质量限期达标规划和大气污染防治年度实施计划"⟩
theorem rule_93b9ec6be6c3_11 (e : Evidence) :
    review check_93b9ec6be6c3_11 e = .missing ↔ gap check_93b9ec6be6c3_11 e :=
  gap_iff check_93b9ec6be6c3_11 e
example : tests check_93b9ec6be6c3_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三十九条（节选）　生态环境主管部门、气象机构应当建立重污染天气监测预警、会商和信息通报等机制，
建立或设立事项
-/
def check_93b9ec6be6c3_39 : Rule := ⟨.establish, "生态环境主管部门、气象机构", "重污染天气监测预警、会商和信息通报等机制"⟩
theorem rule_93b9ec6be6c3_39 (e : Evidence) :
    review check_93b9ec6be6c3_39 e = .missing ↔ gap check_93b9ec6be6c3_39 e :=
  gap_iff check_93b9ec6be6c3_39 e
example : tests check_93b9ec6be6c3_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第四十条（节选）　市人民政府以及可能发生重污染天气的县、区人民政府应当制定重污染天气应对预案，
制定文件
-/
def check_93b9ec6be6c3_40 : Rule := ⟨.formulate, "市人民政府以及可能发生重污染天气的县、区人民政府", "重污染天气应对预案"⟩
theorem rule_93b9ec6be6c3_40 (e : Evidence) :
    review check_93b9ec6be6c3_40 e = .missing ↔ gap check_93b9ec6be6c3_40 e :=
  gap_iff check_93b9ec6be6c3_40 e
example : tests check_93b9ec6be6c3_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第十七条（节选）　调整后的年度政府投资项目总规模超过原批准的年度政府投资项目总规模的，以及调整后总投资一亿元以上的重大项目，市人民政府应当编制调整方案，
编制文件
-/
def check_7af87f512e5e_17 : Rule := ⟨.compile, "调整后的年度政府投资项目总规模超过原批准的年度政府投资项目总规模的，以及调整后总投资一亿元以上的重大项目，市人民政府", "调整方案"⟩
theorem rule_7af87f512e5e_17 (e : Evidence) :
    review check_7af87f512e5e_17 e = .missing ↔ gap check_7af87f512e5e_17 e :=
  gap_iff check_7af87f512e5e_17 e
example : tests check_7af87f512e5e_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《洛阳市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
原文节选
第五条（节选）　市、县（市、区）人民政府应当将森林公园纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1e94a356f417_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "森林公园"⟩
theorem rule_1e94a356f417_5 (e : Evidence) :
    review check_1e94a356f417_5 e = .missing ↔ gap check_1e94a356f417_5 e :=
  gap_iff check_1e94a356f417_5 e
example : tests check_1e94a356f417_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位和其他组织应当将法制宣传教育列入工作计划，
纳入或列入事项
-/
def check_745bc3093c10_9 : Rule := ⟨.includeIn "工作计划", "国家机关、社会团体、企业事业单位和其他组织", "法制宣传教育"⟩
theorem rule_745bc3093c10_9 (e : Evidence) :
    review check_745bc3093c10_9 e = .missing ↔ gap check_745bc3093c10_9 e :=
  gap_iff check_745bc3093c10_9 e
example : tests check_745bc3093c10_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第三十条（节选）　市、县（区）人民政府应当建立湿地保护工作目标责任制，
建立或设立事项
-/
def check_feaebb307d06_30 : Rule := ⟨.establish, "市、县（区）人民政府", "湿地保护工作目标责任制"⟩
theorem rule_feaebb307d06_30 (e : Evidence) :
    review check_feaebb307d06_30 e = .missing ↔ gap check_feaebb307d06_30 e :=
  gap_iff check_feaebb307d06_30 e
example : tests check_feaebb307d06_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第十五条（节选）　国家机关、企事业单位、社会团体和其他组织应当将环境保护教育工作纳入年度工作计划，
纳入或列入事项
-/
def check_bc61a6a7e48a_15 : Rule := ⟨.includeIn "年度工作计划", "国家机关、企事业单位、社会团体和其他组织", "环境保护教育工作"⟩
theorem rule_bc61a6a7e48a_15 (e : Evidence) :
    review check_bc61a6a7e48a_15 e = .missing ↔ gap check_bc61a6a7e48a_15 e :=
  gap_iff check_bc61a6a7e48a_15 e
example : tests check_bc61a6a7e48a_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立创新型企业培育机制，
建立或设立事项
-/
def check_9bd25fc7e989_8 : Rule := ⟨.establish, "市、县（市、区）人民政府", "创新型企业培育机制"⟩
theorem rule_9bd25fc7e989_8 (e : Evidence) :
    review check_9bd25fc7e989_8 e = .missing ↔ gap check_9bd25fc7e989_8 e :=
  gap_iff check_9bd25fc7e989_8 e
example : tests check_9bd25fc7e989_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当制订科技人才发展规划，
制定文件
-/
def check_9bd25fc7e989_22 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "科技人才发展规划"⟩
theorem rule_9bd25fc7e989_22 (e : Evidence) :
    review check_9bd25fc7e989_22 e = .missing ↔ gap check_9bd25fc7e989_22 e :=
  gap_iff check_9bd25fc7e989_22 e
example : tests check_9bd25fc7e989_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十七条（节选）　科研机构、高等院校和企业应当建立以科研能力和创新成果等为导向的科学技术人员评价标准，
建立或设立事项
-/
def check_9bd25fc7e989_27 : Rule := ⟨.establish, "科研机构、高等院校和企业", "以科研能力和创新成果等为导向的科学技术人员评价标准"⟩
theorem rule_9bd25fc7e989_27 (e : Evidence) :
    review check_9bd25fc7e989_27 e = .missing ↔ gap check_9bd25fc7e989_27 e :=
  gap_iff check_9bd25fc7e989_27 e
example : tests check_9bd25fc7e989_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第二十八条（节选）　科学技术行政部门和科研机构、高等院校、企业应当建立科学技术人员诚信档案，
建立或设立事项
-/
def check_9bd25fc7e989_28 : Rule := ⟨.establish, "科学技术行政部门和科研机构、高等院校、企业", "科学技术人员诚信档案"⟩
theorem rule_9bd25fc7e989_28 (e : Evidence) :
    review check_9bd25fc7e989_28 e = .missing ↔ gap check_9bd25fc7e989_28 e :=
  gap_iff check_9bd25fc7e989_28 e
example : tests check_9bd25fc7e989_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当建立科学技术投资风险财政有限补偿制度，
建立或设立事项
-/
def check_9bd25fc7e989_37 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科学技术投资风险财政有限补偿制度"⟩
theorem rule_9bd25fc7e989_37 (e : Evidence) :
    review check_9bd25fc7e989_37 e = .missing ↔ gap check_9bd25fc7e989_37 e :=
  gap_iff check_9bd25fc7e989_37 e
example : tests check_9bd25fc7e989_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第八条（节选）　市、县（市）人民政府应当制定奖励措施，
制定文件
-/
def check_e0e9044255aa_8 : Rule := ⟨.formulate, "市、县（市）人民政府", "奖励措施"⟩
theorem rule_e0e9044255aa_8 (e : Evidence) :
    review check_e0e9044255aa_8 e = .missing ↔ gap check_e0e9044255aa_8 e :=
  gap_iff check_e0e9044255aa_8 e
example : tests check_e0e9044255aa_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十四条（节选）　农业灌溉供水单位应当健全水费收取制度，
健全或完善事项
-/
def check_e0e9044255aa_24 : Rule := ⟨.improve, "农业灌溉供水单位", "水费收取制度"⟩
theorem rule_e0e9044255aa_24 (e : Evidence) :
    review check_e0e9044255aa_24 e = .missing ↔ gap check_e0e9044255aa_24 e :=
  gap_iff check_e0e9044255aa_24 e
example : tests check_e0e9044255aa_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十五条（节选）　新建、改建、扩建建设项目，应当制定节约用水措施方案，
制定文件
-/
def check_e0e9044255aa_25 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，", "节约用水措施方案"⟩
theorem rule_e0e9044255aa_25 (e : Evidence) :
    review check_e0e9044255aa_25 e = .missing ↔ gap check_e0e9044255aa_25 e :=
  gap_iff check_e0e9044255aa_25 e
example : tests check_e0e9044255aa_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第三十九条（节选）　市、县（市）人民政府和有关部门应当制定优惠政策，
制定文件
-/
def check_e0e9044255aa_39 : Rule := ⟨.formulate, "市、县（市）人民政府和有关部门", "优惠政策"⟩
theorem rule_e0e9044255aa_39 (e : Evidence) :
    review check_e0e9044255aa_39 e = .missing ↔ gap check_e0e9044255aa_39 e :=
  gap_iff check_e0e9044255aa_39 e
example : tests check_e0e9044255aa_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第四条（节选）　市人民政府和嵩县、栾川县人民政府应当将陆浑水库饮用水水源保护工作纳入本地区国民经济和社会发展规划，
纳入或列入事项
-/
def check_3cf0aa85e823_4 : Rule := ⟨.includeIn "本地区国民经济和社会发展规划", "市人民政府和嵩县、栾川县人民政府", "陆浑水库饮用水水源保护工作"⟩
theorem rule_3cf0aa85e823_4 (e : Evidence) :
    review check_3cf0aa85e823_4 e = .missing ↔ gap check_3cf0aa85e823_4 e :=
  gap_iff check_3cf0aa85e823_4 e
example : tests check_3cf0aa85e823_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
