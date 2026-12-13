import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十五条（节选）　有代表三人以上的居民地区或者生产单位可以组建代表小组；不足三人的，可以同邻近的居民地区或者生产单位的代表组建代表小组。
选项和选项分句分别核对
-/
def check_d4a1151fe19d_45 : Rule :=
  ⟨⟨"有代表三人以上的居民地区或者生产单位", .option, "组建代表小组"⟩, ⟨"不足三人的，", .option, "同邻近的居民地区或者生产单位的代表组建代表小组"⟩⟩
theorem rule_d4a1151fe19d_45 (a b : Evidence) :
    verified check_d4a1151fe19d_45.first a (review check_d4a1151fe19d_45 a b).1 ∧
    verified check_d4a1151fe19d_45.second b (review check_d4a1151fe19d_45 a b).2 :=
  verified_pair check_d4a1151fe19d_45 a b
example : tests check_d4a1151fe19d_45 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第三十六条（节选）　乡村房屋的所有人或者使用人应当保证房屋的使用安全，禁止危及公共安全的房屋使用行为。
义务和禁令分句分别核对
-/
def check_0506156c8070_36 : Rule :=
  ⟨⟨"乡村房屋的所有人或者使用人", .duty, "保证房屋的使用安全"⟩, ⟨"", .ban, "危及公共安全的房屋使用行为"⟩⟩
theorem rule_0506156c8070_36 (a b : Evidence) :
    verified check_0506156c8070_36.first a (review check_0506156c8070_36 a b).1 ∧
    verified check_0506156c8070_36.second b (review check_0506156c8070_36 a b).2 :=
  verified_pair check_0506156c8070_36 a b
example : tests check_0506156c8070_36 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十二条（节选）　专门委员会在审议代表议案时，应当邀请部分提案代表列席会议、发表意见；还可以邀请部分提案代表参加调研、座谈等活动，听取其对议案处理的意见。
义务和选项分句分别核对
-/
def check_e269e9779c04_22 : Rule :=
  ⟨⟨"专门委员会在审议代表议案时，", .duty, "邀请部分提案代表列席会议、发表意见"⟩, ⟨"还", .option, "邀请部分提案代表参加调研、座谈等活动，听取其对议案处理的意见"⟩⟩
theorem rule_e269e9779c04_22 (a b : Evidence) :
    verified check_e269e9779c04_22.first a (review check_e269e9779c04_22 a b).1 ∧
    verified check_e269e9779c04_22.second b (review check_e269e9779c04_22 a b).2 :=
  verified_pair check_e269e9779c04_22 a b
example : tests check_e269e9779c04_22 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十四条（节选）　任免案、撤职案应当附有拟任免、撤职人员的基本情况和任免、撤职理由；必要时，有关负责人应当到会回答询问。
义务和义务分句分别核对
-/
def check_20a0ab9dc7a3_24 : Rule :=
  ⟨⟨"任免案、撤职案", .duty, "附有拟任免、撤职人员的基本情况和任免、撤职理由"⟩, ⟨"必要时，有关负责人", .duty, "到会回答询问"⟩⟩
theorem rule_20a0ab9dc7a3_24 (a b : Evidence) :
    verified check_20a0ab9dc7a3_24.first a (review check_20a0ab9dc7a3_24 a b).1 ∧
    verified check_20a0ab9dc7a3_24.second b (review check_20a0ab9dc7a3_24 a b).2 :=
  verified_pair check_20a0ab9dc7a3_24 a b
example : tests check_20a0ab9dc7a3_24 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十七条（节选）　企业方和职工方应当按照工资集体合同的约定全面履行各自义务，协商双方首席代表应当将合同履行情况每年向职工代表大会或者职工大会报告，接受职工的监督。
义务和义务分句分别核对
-/
def check_666f3d3ea3ae_37 : Rule :=
  ⟨⟨"企业方和职工方", .duty, "按照工资集体合同的约定全面履行各自义务"⟩, ⟨"协商双方首席代表", .duty, "将合同履行情况每年向职工代表大会或者职工大会报告，接受职工的监督"⟩⟩
theorem rule_666f3d3ea3ae_37 (a b : Evidence) :
    verified check_666f3d3ea3ae_37.first a (review check_666f3d3ea3ae_37 a b).1 ∧
    verified check_666f3d3ea3ae_37.second b (review check_666f3d3ea3ae_37 a b).2 :=
  verified_pair check_666f3d3ea3ae_37 a b
example : tests check_666f3d3ea3ae_37 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当公布实行企业投资项目承诺制证明事项清单，列明设定依据、开具单位、办理指南等；未纳入清单的证明事项，不得要求企业提供。
义务和禁令分句分别核对
-/
def check_971ee6c30b3c_15 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .duty, "公布实行企业投资项目承诺制证明事项清单，列明设定依据、开具单位、办理指南等"⟩, ⟨"未纳入清单的证明事项，", .ban, "要求企业提供"⟩⟩
theorem rule_971ee6c30b3c_15 (a b : Evidence) :
    verified check_971ee6c30b3c_15.first a (review check_971ee6c30b3c_15 a b).1 ∧
    verified check_971ee6c30b3c_15.second b (review check_971ee6c30b3c_15 a b).2 :=
  verified_pair check_971ee6c30b3c_15 a b
example : tests check_971ee6c30b3c_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门应当公布证明事项清单，列明设定依据、开具单位、办理指南等；未纳入清单的证明事项，不得要求市场主体提供。
义务和禁令分句分别核对
-/
def check_07de1756cc35_31 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .duty, "公布证明事项清单，列明设定依据、开具单位、办理指南等"⟩, ⟨"未纳入清单的证明事项，", .ban, "要求市场主体提供"⟩⟩
theorem rule_07de1756cc35_31 (a b : Evidence) :
    verified check_07de1756cc35_31.first a (review check_07de1756cc35_31 a b).1 ∧
    verified check_07de1756cc35_31.second b (review check_07de1756cc35_31 a b).2 :=
  verified_pair check_07de1756cc35_31 a b
example : tests check_07de1756cc35_31 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十六条（节选）　各级人民政府及其有关部门应当建立规章、行政规范性文件定期评估和清理制度，将评估结果作为修改、废止有关规章、行政规范性文件的重要参考；发现与相关法律法规相抵触、对营商环境有损害的，与全面深化改革、全面依法治国、经济社会发展需要不相适应的，以及规章之间、规范性文件之间、规章与规范性文件之间互相矛盾冲突的，应当及时修改或者废止。
义务和义务分句分别核对
-/
def check_07de1756cc35_66 : Rule :=
  ⟨⟨"各级人民政府及其有关部门", .duty, "建立规章、行政规范性文件定期评估和清理制度，将评估结果作为修改、废止有关规章、行政规范性文件的重要参考"⟩, ⟨"发现与相关法律法规相抵触、对营商环境有损害的，与全面深化改革、全面依法治国、经济社会发展需要不相适应的，以及规章之间、规范性文件之间、规章与规范性文件之间互相矛盾冲突的，", .duty, "及时修改或者废止"⟩⟩
theorem rule_07de1756cc35_66 (a b : Evidence) :
    verified check_07de1756cc35_66.first a (review check_07de1756cc35_66 a b).1 ∧
    verified check_07de1756cc35_66.second b (review check_07de1756cc35_66 a b).2 :=
  verified_pair check_07de1756cc35_66 a b
example : tests check_07de1756cc35_66 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第七条（节选）　各级人民政府及有关部门对新建、扩建的各级各类学校的体育场地面积，应当按照国家教育行政主管部门制定的各级各类学校校舍规划面积定额标准，给予保证；尚未达到体育场地用地面积定额标准的各级各类学校，应当采取措施，逐步实现定额标准。
义务和义务分句分别核对
-/
def check_ad8573023733_7 : Rule :=
  ⟨⟨"各级人民政府及有关部门对新建、扩建的各级各类学校的体育场地面积，", .duty, "按照国家教育行政主管部门制定的各级各类学校校舍规划面积定额标准，给予保证"⟩, ⟨"尚未达到体育场地用地面积定额标准的各级各类学校，", .duty, "采取措施，逐步实现定额标准"⟩⟩
theorem rule_ad8573023733_7 (a b : Evidence) :
    verified check_ad8573023733_7.first a (review check_ad8573023733_7 a b).1 ∧
    verified check_ad8573023733_7.second b (review check_ad8573023733_7 a b).2 :=
  verified_pair check_ad8573023733_7 a b
example : tests check_ad8573023733_7 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十三条（节选）　禁止现场搅拌区域内的建设工程，禁止使用袋装水泥、现场搅拌混凝土或者砂浆。
禁令和禁令分句分别核对
-/
def check_bb61ac1fccbc_13 : Rule :=
  ⟨⟨"", .ban, "现场搅拌区域内的建设工程"⟩, ⟨"", .ban, "使用袋装水泥、现场搅拌混凝土或者砂浆"⟩⟩
theorem rule_bb61ac1fccbc_13 (a b : Evidence) :
    verified check_bb61ac1fccbc_13.first a (review check_bb61ac1fccbc_13 a b).1 ∧
    verified check_bb61ac1fccbc_13.second b (review check_bb61ac1fccbc_13 a b).2 :=
  verified_pair check_bb61ac1fccbc_13 a b
example : tests check_bb61ac1fccbc_13 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十六条（节选）　县级人民政府民政部门应当将政府投资、资助或者城区、居住区配套、配置的养老服务设施优先用于提供基本养老服务，可以通过竞争择优的方式，无偿或者低收费委托给养老服务机构运营。
义务和选项分句分别核对
-/
def check_9d2660b36a4d_16 : Rule :=
  ⟨⟨"县级人民政府民政部门", .duty, "将政府投资、资助或者城区、居住区配套、配置的养老服务设施优先用于提供基本养老服务"⟩, ⟨"", .option, "通过竞争择优的方式，无偿或者低收费委托给养老服务机构运营"⟩⟩
theorem rule_9d2660b36a4d_16 (a b : Evidence) :
    verified check_9d2660b36a4d_16.first a (review check_9d2660b36a4d_16 a b).1 ∧
    verified check_9d2660b36a4d_16.second b (review check_9d2660b36a4d_16 a b).2 :=
  verified_pair check_9d2660b36a4d_16 a b
example : tests check_9d2660b36a4d_16 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十二条（节选）　因国家建设需要，经依法批准改变养老服务设施建设用地用途和政府投资、资助或者配套、配置的养老服务设施使用性质或者拆除政府投资、资助或者配套、配置的养老服务设施的，应当按照不低于原有规模和标准就近建设或者置换；建设期间，应当安排过渡用房，满足老年人的养老服务需求。
义务和义务分句分别核对
-/
def check_9d2660b36a4d_22 : Rule :=
  ⟨⟨"因国家建设需要，经依法批准改变养老服务设施建设用地用途和政府投资、资助或者配套、配置的养老服务设施使用性质或者拆除政府投资、资助或者配套、配置的养老服务设施的，", .duty, "按照不低于原有规模和标准就近建设或者置换"⟩, ⟨"建设期间，", .duty, "安排过渡用房，满足老年人的养老服务需求"⟩⟩
theorem rule_9d2660b36a4d_22 (a b : Evidence) :
    verified check_9d2660b36a4d_22.first a (review check_9d2660b36a4d_22 a b).1 ∧
    verified check_9d2660b36a4d_22.second b (review check_9d2660b36a4d_22 a b).2 :=
  verified_pair check_9d2660b36a4d_22 a b
example : tests check_9d2660b36a4d_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十六条（节选）　政府举办的养老机构应当坚持公益属性，在满足特困人员集中供养需求的前提下，重点为经济困难的计划生育特殊家庭、孤寡、失能、高龄、见义勇为伤残、重度残疾、重点优抚对象等老年人提供无偿或者低收费养老服务；床位还有剩余的，可以按照见义勇为伤残、计划生育家庭等老年人优先轮候入住方式向社会开放。
义务和选项分句分别核对
-/
def check_9d2660b36a4d_36 : Rule :=
  ⟨⟨"政府举办的养老机构", .duty, "坚持公益属性，在满足特困人员集中供养需求的前提下，重点为经济困难的计划生育特殊家庭、孤寡、失能、高龄、见义勇为伤残、重度残疾、重点优抚对象等老年人提供无偿或者低收费养老服务"⟩, ⟨"床位还有剩余的，", .option, "按照见义勇为伤残、计划生育家庭等老年人优先轮候入住方式向社会开放"⟩⟩
theorem rule_9d2660b36a4d_36 (a b : Evidence) :
    verified check_9d2660b36a4d_36.first a (review check_9d2660b36a4d_36 a b).1 ∧
    verified check_9d2660b36a4d_36.second b (review check_9d2660b36a4d_36 a b).2 :=
  verified_pair check_9d2660b36a4d_36 a b
example : tests check_9d2660b36a4d_36 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十三条（节选）　提供公众服务的企事业组织应当尊重并支持老年人使用符合其能力和习惯的服务方式，保留并完善现场服务、现金支付等传统服务渠道；现场设置适老化智能终端的，应当为老年人提供引导和帮助。
义务和义务分句分别核对
-/
def check_9d2660b36a4d_63 : Rule :=
  ⟨⟨"提供公众服务的企事业组织", .duty, "尊重并支持老年人使用符合其能力和习惯的服务方式，保留并完善现场服务、现金支付等传统服务渠道"⟩, ⟨"现场设置适老化智能终端的，", .duty, "为老年人提供引导和帮助"⟩⟩
theorem rule_9d2660b36a4d_63 (a b : Evidence) :
    verified check_9d2660b36a4d_63.first a (review check_9d2660b36a4d_63 a b).1 ∧
    verified check_9d2660b36a4d_63.second b (review check_9d2660b36a4d_63 a b).2 :=
  verified_pair check_9d2660b36a4d_63 a b
example : tests check_9d2660b36a4d_63 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三十一条（节选）　运行管护主体应当按照国家规定的水压标准，保持不间断供水或者按照供水合同分时段供水，不得擅自停止供水。
义务和禁令分句分别核对
-/
def check_a762b80d8c52_31 : Rule :=
  ⟨⟨"运行管护主体", .duty, "按照国家规定的水压标准，保持不间断供水或者按照供水合同分时段供水"⟩, ⟨"", .ban, "擅自停止供水"⟩⟩
theorem rule_a762b80d8c52_31 (a b : Evidence) :
    verified check_a762b80d8c52_31.first a (review check_a762b80d8c52_31 a b).1 ∧
    verified check_a762b80d8c52_31.second b (review check_a762b80d8c52_31 a b).2 :=
  verified_pair check_a762b80d8c52_31 a b
example : tests check_a762b80d8c52_31 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第三条（节选）　订立和履行承包合同，必须遵守法律、法规，坚持民主议定、协商一致、诚实信用、公平的原则，不得损害国家、集体、社会公共利益和他人合法权益。
义务和禁令分句分别核对
-/
def check_3b4bc875ad85_3 : Rule :=
  ⟨⟨"订立和履行承包合同，", .duty, "遵守法律、法规，坚持民主议定、协商一致、诚实信用、公平的原则"⟩, ⟨"", .ban, "损害国家、集体、社会公共利益和他人合法权益"⟩⟩
theorem rule_3b4bc875ad85_3 (a b : Evidence) :
    verified check_3b4bc875ad85_3.first a (review check_3b4bc875ad85_3 a b).1 ∧
    verified check_3b4bc875ad85_3.second b (review check_3b4bc875ad85_3 a b).2 :=
  verified_pair check_3b4bc875ad85_3 a b
example : tests check_3b4bc875ad85_3 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第十条（节选）　土地的租赁经营，应当经本集体经济组织成员大会三分之二以上成员或者成员代表会议三分之二以上成员代表同意，并经到会人员签名或者盖章后报乡（镇）人民政府批准；其他自然资源、资产的租赁经营，应当经本集体经济组织成员大会半数以上成员或者成员代表会议半数以上成员代表同意，并经到会人员签名或者盖章。
义务和义务分句分别核对
-/
def check_3b4bc875ad85_10 : Rule :=
  ⟨⟨"土地的租赁经营，", .duty, "经本集体经济组织成员大会三分之二以上成员或者成员代表会议三分之二以上成员代表同意，并经到会人员签名或者盖章后报乡（镇）人民政府批准"⟩, ⟨"其他自然资源、资产的租赁经营，", .duty, "经本集体经济组织成员大会半数以上成员或者成员代表会议半数以上成员代表同意，并经到会人员签名或者盖章"⟩⟩
theorem rule_3b4bc875ad85_10 (a b : Evidence) :
    verified check_3b4bc875ad85_10.first a (review check_3b4bc875ad85_10 a b).1 ∧
    verified check_3b4bc875ad85_10.second b (review check_3b4bc875ad85_10 a b).2 :=
  verified_pair check_3b4bc875ad85_10 a b
example : tests check_3b4bc875ad85_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十五条（节选）　合同被确认无效后，当事人依据该合同取得的财产，应当返还对方；不能返还的，应当给予补偿。
义务和义务分句分别核对
-/
def check_3b4bc875ad85_25 : Rule :=
  ⟨⟨"合同被确认无效后，当事人依据该合同取得的财产，", .duty, "返还对方"⟩, ⟨"不能返还的，", .duty, "给予补偿"⟩⟩
theorem rule_3b4bc875ad85_25 (a b : Evidence) :
    verified check_3b4bc875ad85_25.first a (review check_3b4bc875ad85_25 a b).1 ∧
    verified check_3b4bc875ad85_25.second b (review check_3b4bc875ad85_25 a b).2 :=
  verified_pair check_3b4bc875ad85_25 a b
example : tests check_3b4bc875ad85_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十八条（节选）　当事人一方因不可抗力不能履行合同的，应当及时通知对方，以减轻可能给对方造成的损失，并应当在合理期限内提供证明。
义务和义务分句分别核对
-/
def check_3b4bc875ad85_28 : Rule :=
  ⟨⟨"当事人一方因不可抗力不能履行合同的，", .duty, "及时通知对方，以减轻可能给对方造成的损失"⟩, ⟨"并", .duty, "在合理期限内提供证明"⟩⟩
theorem rule_3b4bc875ad85_28 (a b : Evidence) :
    verified check_3b4bc875ad85_28.first a (review check_3b4bc875ad85_28 a b).1 ∧
    verified check_3b4bc875ad85_28.second b (review check_3b4bc875ad85_28 a b).2 :=
  verified_pair check_3b4bc875ad85_28 a b
example : tests check_3b4bc875ad85_28 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十七条（节选）　禁止在沙滩随地倾倒、抛洒废水、固体废物等污染物，不得抛洒、丢弃废弃物品。
禁令和禁令分句分别核对
-/
def check_a758dd9a3a8e_27 : Rule :=
  ⟨⟨"", .ban, "在沙滩随地倾倒、抛洒废水、固体废物等污染物"⟩, ⟨"", .ban, "抛洒、丢弃废弃物品"⟩⟩
theorem rule_a758dd9a3a8e_27 (a b : Evidence) :
    verified check_a758dd9a3a8e_27.first a (review check_a758dd9a3a8e_27 a b).1 ∧
    verified check_a758dd9a3a8e_27.second b (review check_a758dd9a3a8e_27 a b).2 :=
  verified_pair check_a758dd9a3a8e_27 a b
example : tests check_a758dd9a3a8e_27 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十四条（节选）　监督检查部门工作人员监督检查不正当竞争行为时，应当出示检查证件；不出示检查证件的，被检查的经营者有权拒绝检查。
义务和权利分句分别核对
-/
def check_1249672d3bd7_24 : Rule :=
  ⟨⟨"监督检查部门工作人员监督检查不正当竞争行为时，", .duty, "出示检查证件"⟩, ⟨"不出示检查证件的，被检查的经营者", .right, "拒绝检查"⟩⟩
theorem rule_1249672d3bd7_24 (a b : Evidence) :
    verified check_1249672d3bd7_24.first a (review check_1249672d3bd7_24 a b).1 ∧
    verified check_1249672d3bd7_24.second b (review check_1249672d3bd7_24 a b).2 :=
  verified_pair check_1249672d3bd7_24 a b
example : tests check_1249672d3bd7_24 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第六条（节选）　合同提供方应当遵循合法、公平和诚实信用原则，确定与对方之间的权利和义务，不得利用自身优势地位拟定不公平、不合理的合同条款，损害对方和第三人权益，损害国家利益和社会公共利益。
义务和禁令分句分别核对
-/
def check_27510068e21b_6 : Rule :=
  ⟨⟨"合同提供方", .duty, "遵循合法、公平和诚实信用原则，确定与对方之间的权利和义务"⟩, ⟨"", .ban, "利用自身优势地位拟定不公平、不合理的合同条款，损害对方和第三人权益，损害国家利益和社会公共利益"⟩⟩
theorem rule_27510068e21b_6 (a b : Evidence) :
    verified check_27510068e21b_6.first a (review check_27510068e21b_6 a b).1 ∧
    verified check_27510068e21b_6.second b (review check_27510068e21b_6 a b).2 :=
  verified_pair check_27510068e21b_6 a b
example : tests check_27510068e21b_6 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十六条（节选）　对方因合同格式条款与合同提供方发生纠纷，可以自行协商解决，以及向当地市场监督管理部门或者消费者权益保护组织申请调解，也可以申请仲裁机构仲裁或者依法向人民法院起诉。
选项和选项分句分别核对
-/
def check_27510068e21b_26 : Rule :=
  ⟨⟨"对方因合同格式条款与合同提供方发生纠纷，", .option, "自行协商解决，以及向当地市场监督管理部门或者消费者权益保护组织申请调解"⟩, ⟨"也", .option, "申请仲裁机构仲裁或者依法向人民法院起诉"⟩⟩
theorem rule_27510068e21b_26 (a b : Evidence) :
    verified check_27510068e21b_26.first a (review check_27510068e21b_26 a b).1 ∧
    verified check_27510068e21b_26.second b (review check_27510068e21b_26 a b).2 :=
  verified_pair check_27510068e21b_26 a b
example : tests check_27510068e21b_26 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第八条（节选）　地方金融组织应当按照国家规定的经营规则开展业务，遵守合法经营、诚实守信、控制风险的原则，不得损害国家利益、社会公共利益和他人合法权益。
义务和禁令分句分别核对
-/
def check_5d3eb1b531dd_8 : Rule :=
  ⟨⟨"地方金融组织", .duty, "按照国家规定的经营规则开展业务，遵守合法经营、诚实守信、控制风险的原则"⟩, ⟨"", .ban, "损害国家利益、社会公共利益和他人合法权益"⟩⟩
theorem rule_5d3eb1b531dd_8 (a b : Evidence) :
    verified check_5d3eb1b531dd_8.first a (review check_5d3eb1b531dd_8 a b).1 ∧
    verified check_5d3eb1b531dd_8.second b (review check_5d3eb1b531dd_8 a b).2 :=
  verified_pair check_5d3eb1b531dd_8 a b
example : tests check_5d3eb1b531dd_8 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十四条（节选）　对申请注册名称或者经营范围包含投资、信用互助、众筹、交易场所等字样的企业，市场监督管理部门应当将其注册信息及时告知注册地的地方金融监督管理部门；地方金融监督管理部门、市场监督管理部门应当将其列入重点监督管理对象，及时发现企业擅自从事金融活动的风险，根据情况采取整治措施。
义务和义务分句分别核对
-/
def check_5d3eb1b531dd_24 : Rule :=
  ⟨⟨"对申请注册名称或者经营范围包含投资、信用互助、众筹、交易场所等字样的企业，市场监督管理部门", .duty, "将其注册信息及时告知注册地的地方金融监督管理部门"⟩, ⟨"地方金融监督管理部门、市场监督管理部门", .duty, "将其列入重点监督管理对象，及时发现企业擅自从事金融活动的风险，根据情况采取整治措施"⟩⟩
theorem rule_5d3eb1b531dd_24 (a b : Evidence) :
    verified check_5d3eb1b531dd_24.first a (review check_5d3eb1b531dd_24 a b).1 ∧
    verified check_5d3eb1b531dd_24.second b (review check_5d3eb1b531dd_24 a b).2 :=
  verified_pair check_5d3eb1b531dd_24 a b
example : tests check_5d3eb1b531dd_24 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十一条（节选）　享受税费减免等优惠政策的保障性安居工程住房，应当按国家和自治区的规定销售给中低收入的住房困难户，不得向社会公开出售。
义务和禁令分句分别核对
-/
def check_9dd09d1d19e5_31 : Rule :=
  ⟨⟨"享受税费减免等优惠政策的保障性安居工程住房，", .duty, "按国家和自治区的规定销售给中低收入的住房困难户"⟩, ⟨"", .ban, "向社会公开出售"⟩⟩
theorem rule_9dd09d1d19e5_31 (a b : Evidence) :
    verified check_9dd09d1d19e5_31.first a (review check_9dd09d1d19e5_31 a b).1 ∧
    verified check_9dd09d1d19e5_31.second b (review check_9dd09d1d19e5_31 a b).2 :=
  verified_pair check_9dd09d1d19e5_31 a b
example : tests check_9dd09d1d19e5_31 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十二条（节选）　城市管理综合执法文书应当依法直接送达当事人；无法直接送达的，应当依照《中华人民共和国民事诉讼法》有关规定送达。
义务和义务分句分别核对
-/
def check_168518b7c9d2_32 : Rule :=
  ⟨⟨"城市管理综合执法文书", .duty, "依法直接送达当事人"⟩, ⟨"无法直接送达的，", .duty, "依照《中华人民共和国民事诉讼法》有关规定送达"⟩⟩
theorem rule_168518b7c9d2_32 (a b : Evidence) :
    verified check_168518b7c9d2_32.first a (review check_168518b7c9d2_32 a b).1 ∧
    verified check_168518b7c9d2_32.second b (review check_168518b7c9d2_32 a b).2 :=
  verified_pair check_168518b7c9d2_32 a b
example : tests check_168518b7c9d2_32 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十七条（节选）　对于依法应当由行政机关或者仲裁机构先行处理的矛盾纠纷，有关单位、组织和人员应当告知当事人向行政机关或者仲裁机构申请先行处理。
义务和义务分句分别核对
-/
def check_e482dc81a3c5_27 : Rule :=
  ⟨⟨"对于依法", .duty, "由行政机关或者仲裁机构先行处理的矛盾纠纷"⟩, ⟨"有关单位、组织和人员", .duty, "告知当事人向行政机关或者仲裁机构申请先行处理"⟩⟩
theorem rule_e482dc81a3c5_27 (a b : Evidence) :
    verified check_e482dc81a3c5_27.first a (review check_e482dc81a3c5_27 a b).1 ∧
    verified check_e482dc81a3c5_27.second b (review check_e482dc81a3c5_27 a b).2 :=
  verified_pair check_e482dc81a3c5_27 a b
example : tests check_e482dc81a3c5_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十三条（节选）　各级人民政府土地储备机构在实施土地储备前，应当向城乡规划主管部门申请，城乡规划主管部门应当提出书面的规划条件，作为实施土地储备批准文件的组成部分。
义务和义务分句分别核对
-/
def check_eb01f3285929_23 : Rule :=
  ⟨⟨"各级人民政府土地储备机构在实施土地储备前，", .duty, "向城乡规划主管部门申请"⟩, ⟨"城乡规划主管部门", .duty, "提出书面的规划条件，作为实施土地储备批准文件的组成部分"⟩⟩
theorem rule_eb01f3285929_23 (a b : Evidence) :
    verified check_eb01f3285929_23.first a (review check_eb01f3285929_23 a b).1 ∧
    verified check_eb01f3285929_23.second b (review check_eb01f3285929_23 a b).2 :=
  verified_pair check_eb01f3285929_23 a b
example : tests check_eb01f3285929_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十七条（节选）　夫妻离婚后，男方不得以任何借口干预女方的正常生活和自由，不得侵犯女方的人身权利和财产权利。
禁令和禁令分句分别核对
-/
def check_33663d30cb0a_37 : Rule :=
  ⟨⟨"夫妻离婚后，男方", .ban, "以任何借口干预女方的正常生活和自由"⟩, ⟨"", .ban, "侵犯女方的人身权利和财产权利"⟩⟩
theorem rule_33663d30cb0a_37 (a b : Evidence) :
    verified check_33663d30cb0a_37.first a (review check_33663d30cb0a_37 a b).1 ∧
    verified check_33663d30cb0a_37.second b (review check_33663d30cb0a_37 a b).2 :=
  verified_pair check_33663d30cb0a_37 a b
example : tests check_33663d30cb0a_37 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第二条（节选）　任何组织和个人不得以职工户籍、就业期限、就业形式等为由，也不得以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠和限制职工依法参加和组织工会。
禁令和禁令分句分别核对
-/
def check_2b85398524fc_2 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "以职工户籍、就业期限、就业形式等为由"⟩, ⟨"也", .ban, "以解除劳动合同、降低工资、不缴纳社会保险费等为手段，阻挠和限制职工依法参加和组织工会"⟩⟩
theorem rule_2b85398524fc_2 (a b : Evidence) :
    verified check_2b85398524fc_2.first a (review check_2b85398524fc_2 a b).1 ∧
    verified check_2b85398524fc_2.second b (review check_2b85398524fc_2 a b).2 :=
  verified_pair check_2b85398524fc_2 a b
example : tests check_2b85398524fc_2 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十五条（节选）　归侨、侨眷认为有关单位或者个人侵害其合法权益的，有权依法申请有关部门处理，或者依法向人民法院提起诉讼；受理机关在办理该案件时，同级人民政府侨务工作机构和归国华侨联合会可以反映意见。
权利和选项分句分别核对
-/
def check_fc59ea3c9b87_15 : Rule :=
  ⟨⟨"归侨、侨眷认为有关单位或者个人侵害其合法权益的，", .right, "依法申请有关部门处理，或者依法向人民法院提起诉讼"⟩, ⟨"受理机关在办理该案件时，同级人民政府侨务工作机构和归国华侨联合会", .option, "反映意见"⟩⟩
theorem rule_fc59ea3c9b87_15 (a b : Evidence) :
    verified check_fc59ea3c9b87_15.first a (review check_fc59ea3c9b87_15 a b).1 ∧
    verified check_fc59ea3c9b87_15.second b (review check_fc59ea3c9b87_15 a b).2 :=
  verified_pair check_fc59ea3c9b87_15 a b
example : tests check_fc59ea3c9b87_15 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十二条（节选）　招标人不具备自行招标条件的，应当委托具有国家规定相应资格的招标代理机构代理招标，任何单位和个人不得以任何方式为其指定招标代理机构。
义务和禁令分句分别核对
-/
def check_a840c81e489b_32 : Rule :=
  ⟨⟨"招标人不具备自行招标条件的，", .duty, "委托具有国家规定相应资格的招标代理机构代理招标"⟩, ⟨"任何单位和个人", .ban, "以任何方式为其指定招标代理机构"⟩⟩
theorem rule_a840c81e489b_32 (a b : Evidence) :
    verified check_a840c81e489b_32.first a (review check_a840c81e489b_32 a b).1 ∧
    verified check_a840c81e489b_32.second b (review check_a840c81e489b_32 a b).2 :=
  verified_pair check_a840c81e489b_32 a b
example : tests check_a840c81e489b_32 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十九条（节选）　在饮用水水源保护区及江河、湖泊、水库、渠道的管理和保护范围内，禁止毁林、开荒，防止水土流失；经批准的采矿，应当采取有效措施，防止水体受到污染和破坏。
禁令和义务分句分别核对
-/
def check_1082d7ebd9a5_19 : Rule :=
  ⟨⟨"在饮用水水源保护区及江河、湖泊、水库、渠道的管理和保护范围内，", .ban, "毁林、开荒，防止水土流失"⟩, ⟨"经批准的采矿，", .duty, "采取有效措施，防止水体受到污染和破坏"⟩⟩
theorem rule_1082d7ebd9a5_19 (a b : Evidence) :
    verified check_1082d7ebd9a5_19.first a (review check_1082d7ebd9a5_19 a b).1 ∧
    verified check_1082d7ebd9a5_19.second b (review check_1082d7ebd9a5_19 a b).2 :=
  verified_pair check_1082d7ebd9a5_19 a b
example : tests check_1082d7ebd9a5_19 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二十一条（节选）　巴马盘阳河流域重大建设项目的布局，应当与巴马盘阳河流域水资源条件以及生态环境保护相适应，禁止新建耗水量大的项目。
义务和禁令分句分别核对
-/
def check_43f787d9297f_21 : Rule :=
  ⟨⟨"巴马盘阳河流域重大建设项目的布局，", .duty, "与巴马盘阳河流域水资源条件以及生态环境保护相适应"⟩, ⟨"", .ban, "新建耗水量大的项目"⟩⟩
theorem rule_43f787d9297f_21 (a b : Evidence) :
    verified check_43f787d9297f_21.first a (review check_43f787d9297f_21 a b).1 ∧
    verified check_43f787d9297f_21.second b (review check_43f787d9297f_21 a b).2 :=
  verified_pair check_43f787d9297f_21 a b
example : tests check_43f787d9297f_21 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第二十八条（节选）　巴马盘阳河流域县级人民政府应当合理规划巴马盘阳河沿岸餐饮项目布局；禁止在当地人民政府划定的重点保护河段河堤、河滩、洲岛经营餐饮、自助烧烤和野炊。
义务和禁令分句分别核对
-/
def check_43f787d9297f_28 : Rule :=
  ⟨⟨"巴马盘阳河流域县级人民政府", .duty, "合理规划巴马盘阳河沿岸餐饮项目布局"⟩, ⟨"", .ban, "在当地人民政府划定的重点保护河段河堤、河滩、洲岛经营餐饮、自助烧烤和野炊"⟩⟩
theorem rule_43f787d9297f_28 (a b : Evidence) :
    verified check_43f787d9297f_28.first a (review check_43f787d9297f_28 a b).1 ∧
    verified check_43f787d9297f_28.second b (review check_43f787d9297f_28 a b).2 :=
  verified_pair check_43f787d9297f_28 a b
example : tests check_43f787d9297f_28 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第十九条（节选）　技术市场主管机关以及从事技术贸易活动的单位和个人，必须按照国家规定，提供技术市场统计资料，不得虚报、瞒报、拒报、迟报。
义务和禁令分句分别核对
-/
def check_c787f8783220_19 : Rule :=
  ⟨⟨"技术市场主管机关以及从事技术贸易活动的单位和个人，", .duty, "按照国家规定，提供技术市场统计资料"⟩, ⟨"", .ban, "虚报、瞒报、拒报、迟报"⟩⟩
theorem rule_c787f8783220_19 (a b : Evidence) :
    verified check_c787f8783220_19.first a (review check_c787f8783220_19 a b).1 ∧
    verified check_c787f8783220_19.second b (review check_c787f8783220_19 a b).2 :=
  verified_pair check_c787f8783220_19 a b
example : tests check_c787f8783220_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十七条（节选）　执收单位收取政府非税收入，应当向缴款义务人出具政府非税收入票据；不出具政府非税收入票据的，缴款义务人有权拒绝缴款。
义务和权利分句分别核对
-/
def check_875437753adb_17 : Rule :=
  ⟨⟨"执收单位收取政府非税收入，", .duty, "向缴款义务人出具政府非税收入票据"⟩, ⟨"不出具政府非税收入票据的，缴款义务人", .right, "拒绝缴款"⟩⟩
theorem rule_875437753adb_17 (a b : Evidence) :
    verified check_875437753adb_17.first a (review check_875437753adb_17 a b).1 ∧
    verified check_875437753adb_17.second b (review check_875437753adb_17 a b).2 :=
  verified_pair check_875437753adb_17 a b
example : tests check_875437753adb_17 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十四条（节选）　公民应当文明上网，不得编造、发布和传播虚假信息、低俗淫秽信息以及损害他人合法权益的信息，不泄露他人隐私。
义务和禁令分句分别核对
-/
def check_641e3d33b94c_24 : Rule :=
  ⟨⟨"公民", .duty, "文明上网"⟩, ⟨"", .ban, "编造、发布和传播虚假信息、低俗淫秽信息以及损害他人合法权益的信息，不泄露他人隐私"⟩⟩
theorem rule_641e3d33b94c_24 (a b : Evidence) :
    verified check_641e3d33b94c_24.first a (review check_641e3d33b94c_24 a b).1 ∧
    verified check_641e3d33b94c_24.second b (review check_641e3d33b94c_24 a b).2 :=
  verified_pair check_641e3d33b94c_24 a b
example : tests check_641e3d33b94c_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十二条（节选）　村民委员会成员的选举，可以一次性投票选举主任、副主任和委员；也可以采取分次投票先选主任，再选副主任，最后选委员。
选项和选项分句分别核对
-/
def check_94fa0fd9c1e6_22 : Rule :=
  ⟨⟨"村民委员会成员的选举，", .option, "一次性投票选举主任、副主任和委员"⟩, ⟨"也", .option, "采取分次投票先选主任，再选副主任，最后选委员"⟩⟩
theorem rule_94fa0fd9c1e6_22 (a b : Evidence) :
    verified check_94fa0fd9c1e6_22.first a (review check_94fa0fd9c1e6_22 a b).1 ∧
    verified check_94fa0fd9c1e6_22.second b (review check_94fa0fd9c1e6_22 a b).2 :=
  verified_pair check_94fa0fd9c1e6_22 a b
example : tests check_94fa0fd9c1e6_22 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第十九条（节选）　县级以上人民政府应当加强对人工影响天气工作的领导，可以根据实际情况，有计划地组织专业队伍，保证所需经费。
义务和选项分句分别核对
-/
def check_9444dac13ef7_19 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "加强对人工影响天气工作的领导"⟩, ⟨"", .option, "根据实际情况，有计划地组织专业队伍，保证所需经费"⟩⟩
theorem rule_9444dac13ef7_19 (a b : Evidence) :
    verified check_9444dac13ef7_19.first a (review check_9444dac13ef7_19 a b).1 ∧
    verified check_9444dac13ef7_19.second b (review check_9444dac13ef7_19 a b).2 :=
  verified_pair check_9444dac13ef7_19 a b
example : tests check_9444dac13ef7_19 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十八条（节选）　工程设施竣工验收时，应当有河道主管机关参加；未经河道主管机关参加验收或者验收不合格的建设项目，不得投入使用。
义务和禁令分句分别核对
-/
def check_43bbf5a33ccd_18 : Rule :=
  ⟨⟨"工程设施竣工验收时，", .duty, "有河道主管机关参加"⟩, ⟨"未经河道主管机关参加验收或者验收不合格的建设项目，", .ban, "投入使用"⟩⟩
theorem rule_43bbf5a33ccd_18 (a b : Evidence) :
    verified check_43bbf5a33ccd_18.first a (review check_43bbf5a33ccd_18 a b).1 ∧
    verified check_43bbf5a33ccd_18.second b (review check_43bbf5a33ccd_18 a b).2 :=
  verified_pair check_43bbf5a33ccd_18 a b
example : tests check_43bbf5a33ccd_18 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第四十四条（节选）　经营者应当保证其销售的二手汽车安全性能良好；自开具二手汽车销售统一发票之日起六十日内且行驶里程未超过三千公里，二手汽车发生安全性能故障的，经营者应当承担包修责任，使二手汽车达到国家规定的机动车运行安全技术条件。
义务和义务分句分别核对
-/
def check_806d2f66e240_44 : Rule :=
  ⟨⟨"经营者", .duty, "保证其销售的二手汽车安全性能良好"⟩, ⟨"自开具二手汽车销售统一发票之日起六十日内且行驶里程未超过三千公里，二手汽车发生安全性能故障的，经营者", .duty, "承担包修责任，使二手汽车达到国家规定的机动车运行安全技术条件"⟩⟩
theorem rule_806d2f66e240_44 (a b : Evidence) :
    verified check_806d2f66e240_44.first a (review check_806d2f66e240_44 a b).1 ∧
    verified check_806d2f66e240_44.second b (review check_806d2f66e240_44 a b).2 :=
  verified_pair check_806d2f66e240_44 a b
example : tests check_806d2f66e240_44 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十一条（节选）　保护漓江洲岛景观，对于适于游览的洲岛应当以自然景观为主，禁止与自然景观不相协调的建设活动。
义务和禁令分句分别核对
-/
def check_7f50d9566151_41 : Rule :=
  ⟨⟨"保护漓江洲岛景观，对于适于游览的洲岛", .duty, "以自然景观为主"⟩, ⟨"", .ban, "与自然景观不相协调的建设活动"⟩⟩
theorem rule_7f50d9566151_41 (a b : Evidence) :
    verified check_7f50d9566151_41.first a (review check_7f50d9566151_41 a b).1 ∧
    verified check_7f50d9566151_41.second b (review check_7f50d9566151_41 a b).2 :=
  verified_pair check_7f50d9566151_41 a b
example : tests check_7f50d9566151_41 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十八条（节选）　进入漓江流域生态环境保护区域内的游客，应当爱护旅游环境和旅游设施，遵守旅游秩序和安全、卫生规定，不得随意丢弃废弃物污染环境。
义务和禁令分句分别核对
-/
def check_7f50d9566151_58 : Rule :=
  ⟨⟨"进入漓江流域生态环境保护区域内的游客，", .duty, "爱护旅游环境和旅游设施，遵守旅游秩序和安全、卫生规定"⟩, ⟨"", .ban, "随意丢弃废弃物污染环境"⟩⟩
theorem rule_7f50d9566151_58 (a b : Evidence) :
    verified check_7f50d9566151_58.first a (review check_7f50d9566151_58 a b).1 ∧
    verified check_7f50d9566151_58.second b (review check_7f50d9566151_58 a b).2 :=
  verified_pair check_7f50d9566151_58 a b
example : tests check_7f50d9566151_58 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十条（节选）　在漓江沿岸以及风景区进行摄影摄像、教学科研、参观考察、攀岩登山等活动，应当遵守各项管理制度，爱护生态环境，禁止破坏生态环境的行为。
义务和禁令分句分别核对
-/
def check_7f50d9566151_60 : Rule :=
  ⟨⟨"在漓江沿岸以及风景区进行摄影摄像、教学科研、参观考察、攀岩登山等活动，", .duty, "遵守各项管理制度，爱护生态环境"⟩, ⟨"", .ban, "破坏生态环境的行为"⟩⟩
theorem rule_7f50d9566151_60 (a b : Evidence) :
    verified check_7f50d9566151_60.first a (review check_7f50d9566151_60 a b).1 ∧
    verified check_7f50d9566151_60.second b (review check_7f50d9566151_60 a b).2 :=
  verified_pair check_7f50d9566151_60 a b
example : tests check_7f50d9566151_60 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十六条（节选）　从事管道燃气经营的企业，除具备燃气经营企业应当具备的条件外，还应当具备国家和自治区规定的市政公用事业特许经营条件。
义务和义务分句分别核对
-/
def check_b298f7706940_16 : Rule :=
  ⟨⟨"从事管道燃气经营的企业，除具备燃气经营企业", .duty, "具备的条件外"⟩, ⟨"还", .duty, "具备国家和自治区规定的市政公用事业特许经营条件"⟩⟩
theorem rule_b298f7706940_16 (a b : Evidence) :
    verified check_b298f7706940_16.first a (review check_b298f7706940_16 a b).1 ∧
    verified check_b298f7706940_16.second b (review check_b298f7706940_16 a b).2 :=
  verified_pair check_b298f7706940_16 a b
example : tests check_b298f7706940_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十七条（节选）　城市应当设置数量充足、布局合理、男女厕位比例恰当、指引清晰、标识规范的公共厕所，根据实际配备供残疾人使用的无障碍设施；农村应当普及户用无害化卫生厕所，按照人口密度设置数量适当的无害化卫生公共厕所。
义务和义务分句分别核对
-/
def check_ffdad61ffdf1_27 : Rule :=
  ⟨⟨"城市", .duty, "设置数量充足、布局合理、男女厕位比例恰当、指引清晰、标识规范的公共厕所，根据实际配备供残疾人使用的无障碍设施"⟩, ⟨"农村", .duty, "普及户用无害化卫生厕所，按照人口密度设置数量适当的无害化卫生公共厕所"⟩⟩
theorem rule_ffdad61ffdf1_27 (a b : Evidence) :
    verified check_ffdad61ffdf1_27.first a (review check_ffdad61ffdf1_27 a b).1 ∧
    verified check_ffdad61ffdf1_27.second b (review check_ffdad61ffdf1_27 a b).2 :=
  verified_pair check_ffdad61ffdf1_27 a b
example : tests check_ffdad61ffdf1_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十九条（节选）　固体废弃物产生者应当按照国家规定对固体废弃物进行资源化利用或者无害化处置；不能自行利用或者处置的，应当提供给符合环境保护要求的企业利用或者处置。
义务和义务分句分别核对
-/
def check_bb557d6e4999_49 : Rule :=
  ⟨⟨"固体废弃物产生者", .duty, "按照国家规定对固体废弃物进行资源化利用或者无害化处置"⟩, ⟨"不能自行利用或者处置的，", .duty, "提供给符合环境保护要求的企业利用或者处置"⟩⟩
theorem rule_bb557d6e4999_49 (a b : Evidence) :
    verified check_bb557d6e4999_49.first a (review check_bb557d6e4999_49 a b).1 ∧
    verified check_bb557d6e4999_49.second b (review check_bb557d6e4999_49 a b).2 :=
  verified_pair check_bb557d6e4999_49 a b
example : tests check_bb557d6e4999_49 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第四条（节选）　自治区人民政府应当加强对全区一卡通工作的组织领导，及时协调解决一卡通工作中的重大问题；设区的市、县级人民政府应当建立健全一卡通工作推进机制，统筹本行政区域一卡通工作。
义务和义务分句分别核对
-/
def check_65ff37285e87_4 : Rule :=
  ⟨⟨"自治区人民政府", .duty, "加强对全区一卡通工作的组织领导，及时协调解决一卡通工作中的重大问题"⟩, ⟨"设区的市、县级人民政府", .duty, "建立健全一卡通工作推进机制，统筹本行政区域一卡通工作"⟩⟩
theorem rule_65ff37285e87_4 (a b : Evidence) :
    verified check_65ff37285e87_4.first a (review check_65ff37285e87_4 a b).1 ∧
    verified check_65ff37285e87_4.second b (review check_65ff37285e87_4 a b).2 :=
  verified_pair check_65ff37285e87_4 a b
example : tests check_65ff37285e87_4 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十七条（节选）　各级价格、财政部门应当建立收费单位收支状况年度报告制度，各收费单位应当建立健全收费台账制度，每年向同级价格、财政部门报送单位收费及财务情况。
义务和义务分句分别核对
-/
def check_78251c3ff5b0_17 : Rule :=
  ⟨⟨"各级价格、财政部门", .duty, "建立收费单位收支状况年度报告制度"⟩, ⟨"各收费单位", .duty, "建立健全收费台账制度，每年向同级价格、财政部门报送单位收费及财务情况"⟩⟩
theorem rule_78251c3ff5b0_17 (a b : Evidence) :
    verified check_78251c3ff5b0_17.first a (review check_78251c3ff5b0_17 a b).1 ∧
    verified check_78251c3ff5b0_17.second b (review check_78251c3ff5b0_17 a b).2 :=
  verified_pair check_78251c3ff5b0_17 a b
example : tests check_78251c3ff5b0_17 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十五条（节选）　机动车号牌应当在指定位置使用统一的固封装置固封，保持端正，不得变形和遮盖。
义务和禁令分句分别核对
-/
def check_2ae4e0e4396f_15 : Rule :=
  ⟨⟨"机动车号牌", .duty, "在指定位置使用统一的固封装置固封，保持端正"⟩, ⟨"", .ban, "变形和遮盖"⟩⟩
theorem rule_2ae4e0e4396f_15 (a b : Evidence) :
    verified check_2ae4e0e4396f_15.first a (review check_2ae4e0e4396f_15 a b).1 ∧
    verified check_2ae4e0e4396f_15.second b (review check_2ae4e0e4396f_15 a b).2 :=
  verified_pair check_2ae4e0e4396f_15 a b
example : tests check_2ae4e0e4396f_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十三条（节选）　地名主管部门以及相关部门应当按照有关规范设置村屯、街道的地名地址牌以及住宅区和单位的门牌，标明所在地的邮政编码；地名地址和门牌发生变更的，应当及时告知邮政企业或者分支机构。
义务和义务分句分别核对
-/
def check_395b168e7eb3_13 : Rule :=
  ⟨⟨"地名主管部门以及相关部门", .duty, "按照有关规范设置村屯、街道的地名地址牌以及住宅区和单位的门牌，标明所在地的邮政编码"⟩, ⟨"地名地址和门牌发生变更的，", .duty, "及时告知邮政企业或者分支机构"⟩⟩
theorem rule_395b168e7eb3_13 (a b : Evidence) :
    verified check_395b168e7eb3_13.first a (review check_395b168e7eb3_13 a b).1 ∧
    verified check_395b168e7eb3_13.second b (review check_395b168e7eb3_13 a b).2 :=
  verified_pair check_395b168e7eb3_13 a b
example : tests check_395b168e7eb3_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四条（节选）　涉及非物质文化遗产项目有关的保护、开发、利用、经营等活动，应当尊重其形式和内涵，尊重各民族风俗习惯，禁止以歪曲、贬损等方式使用非物质文化遗产。
义务和禁令分句分别核对
-/
def check_f7666d3403b1_4 : Rule :=
  ⟨⟨"涉及非物质文化遗产项目有关的保护、开发、利用、经营等活动，", .duty, "尊重其形式和内涵，尊重各民族风俗习惯"⟩, ⟨"", .ban, "以歪曲、贬损等方式使用非物质文化遗产"⟩⟩
theorem rule_f7666d3403b1_4 (a b : Evidence) :
    verified check_f7666d3403b1_4.first a (review check_f7666d3403b1_4 a b).1 ∧
    verified check_f7666d3403b1_4.second b (review check_f7666d3403b1_4 a b).2 :=
  verified_pair check_f7666d3403b1_4 a b
example : tests check_f7666d3403b1_4 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
