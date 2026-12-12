import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十三条（节选）　试验区应当建立高效便捷的商事登记制度。
建立或设立事项
-/
def check_7fc69fc23cde_23 : Rule := ⟨.establish, "试验区", "高效便捷的商事登记制度"⟩
theorem rule_7fc69fc23cde_23 (e : Evidence) :
    review check_7fc69fc23cde_23 e = .missing ↔ gap check_7fc69fc23cde_23 e :=
  gap_iff check_7fc69fc23cde_23 e
example : tests check_7fc69fc23cde_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二十三条（节选）　承办单位、有关机关应当建立健全数据分析制度，
建立与健全事项
-/
def check_aa13687ab1fb_23 : Rule := ⟨.both, "承办单位、有关机关", "数据分析制度"⟩
theorem rule_aa13687ab1fb_23 (e : Evidence) :
    review check_aa13687ab1fb_23 e = .missing ↔ gap check_aa13687ab1fb_23 e :=
  gap_iff check_aa13687ab1fb_23 e
example : tests check_aa13687ab1fb_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第五条（节选）　地方各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5137605e8517_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "地方各级人民政府", "乡村振兴促进工作"⟩
theorem rule_5137605e8517_5 (e : Evidence) :
    review check_5137605e8517_5 e = .missing ↔ gap check_5137605e8517_5 e :=
  gap_iff check_5137605e8517_5 e
example : tests check_5137605e8517_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第二十条（节选）　地方各级人民政府应当健全农业技术推广体系，
健全或完善事项
-/
def check_5137605e8517_20 : Rule := ⟨.improve, "地方各级人民政府", "农业技术推广体系"⟩
theorem rule_5137605e8517_20 (e : Evidence) :
    review check_5137605e8517_20 e = .missing ↔ gap check_5137605e8517_20 e :=
  gap_iff check_5137605e8517_20 e
example : tests check_5137605e8517_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第五十五条（节选）　省人民政府应当制定农民增收计划，
制定文件
-/
def check_5137605e8517_55 : Rule := ⟨.formulate, "省人民政府", "农民增收计划"⟩
theorem rule_5137605e8517_55 (e : Evidence) :
    review check_5137605e8517_55 e = .missing ↔ gap check_5137605e8517_55 e :=
  gap_iff check_5137605e8517_55 e
example : tests check_5137605e8517_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第五条（节选）　省人民政府应当将省产研院改革发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ac22b8742974_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府", "省产研院改革发展"⟩
theorem rule_ac22b8742974_5 (e : Evidence) :
    review check_ac22b8742974_5 e = .missing ↔ gap check_ac22b8742974_5 e :=
  gap_iff check_ac22b8742974_5 e
example : tests check_ac22b8742974_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十八条（节选）　理事会应当建立完善以支持创新为导向的考核评价体系，
建立与健全事项
-/
def check_ac22b8742974_28 : Rule := ⟨.both, "理事会", "以支持创新为导向的考核评价体系"⟩
theorem rule_ac22b8742974_28 (e : Evidence) :
    review check_ac22b8742974_28 e = .missing ↔ gap check_ac22b8742974_28 e :=
  gap_iff check_ac22b8742974_28 e
example : tests check_ac22b8742974_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十九条（节选）　省产研院应当建立健全全过程预算绩效管理机制，
建立与健全事项
-/
def check_ac22b8742974_29 : Rule := ⟨.both, "省产研院", "全过程预算绩效管理机制"⟩
theorem rule_ac22b8742974_29 (e : Evidence) :
    review check_ac22b8742974_29 e = .missing ↔ gap check_ac22b8742974_29 e :=
  gap_iff check_ac22b8742974_29 e
example : tests check_ac22b8742974_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第三十八条（节选）　提供档案管理服务的公共人力资源服务机构应当建立健全档案接收机制，
建立与健全事项
-/
def check_4ca68e2d3199_38 : Rule := ⟨.both, "提供档案管理服务的公共人力资源服务机构", "档案接收机制"⟩
theorem rule_4ca68e2d3199_38 (e : Evidence) :
    review check_4ca68e2d3199_38 e = .missing ↔ gap check_4ca68e2d3199_38 e :=
  gap_iff check_4ca68e2d3199_38 e
example : tests check_4ca68e2d3199_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第三十条（节选）　人民调解委员会对调解的纠纷，应当建立调解档案。
建立或设立事项
-/
def check_1ea037ef26d3_30 : Rule := ⟨.establish, "人民调解委员会对调解的纠纷，", "调解档案"⟩
theorem rule_1ea037ef26d3_30 (e : Evidence) :
    review check_1ea037ef26d3_30 e = .missing ↔ gap check_1ea037ef26d3_30 e :=
  gap_iff check_1ea037ef26d3_30 e
example : tests check_1ea037ef26d3_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第四十七条（节选）　集中行使行政许可权的行政机关与原行政机关应当建立行政许可和事中事后监管信息双向推送机制，
建立或设立事项
-/
def check_7f9882335c0b_47 : Rule := ⟨.establish, "集中行使行政许可权的行政机关与原行政机关", "行政许可和事中事后监管信息双向推送机制"⟩
theorem rule_7f9882335c0b_47 (e : Evidence) :
    review check_7f9882335c0b_47 e = .missing ↔ gap check_7f9882335c0b_47 e :=
  gap_iff check_7f9882335c0b_47 e
example : tests check_7f9882335c0b_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第五十一条（节选）　行政机关对已经取消、调整的行政许可权限事项，以及实行告知承诺、区域评估等措施的政务服务事项，应当制定对应每个事项的监管措施，
制定文件
-/
def check_7f9882335c0b_51 : Rule := ⟨.formulate, "行政机关对已经取消、调整的行政许可权限事项，以及实行告知承诺、区域评估等措施的政务服务事项，", "对应每个事项的监管措施"⟩
theorem rule_7f9882335c0b_51 (e : Evidence) :
    review check_7f9882335c0b_51 e = .missing ↔ gap check_7f9882335c0b_51 e :=
  gap_iff check_7f9882335c0b_51 e
example : tests check_7f9882335c0b_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第五十二条（节选）　研究开发机构、高等学校等单位应当建立完善有利于促进科技成果转化的人才考核评价制度，
建立与健全事项
-/
def check_dffa907e08c8_52 : Rule := ⟨.both, "研究开发机构、高等学校等单位", "有利于促进科技成果转化的人才考核评价制度"⟩
theorem rule_dffa907e08c8_52 (e : Evidence) :
    review check_dffa907e08c8_52 e = .missing ↔ gap check_dffa907e08c8_52 e :=
  gap_iff check_dffa907e08c8_52 e
example : tests check_dffa907e08c8_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第五条（节选）　省、设区的市和华侨投资集中的县（市、区）应当设立华侨投资权益保障协调委员会，
建立或设立事项
-/
def check_1787c6279cac_5 : Rule := ⟨.establish, "省、设区的市和华侨投资集中的县（市、区）", "华侨投资权益保障协调委员会"⟩
theorem rule_1787c6279cac_5 (e : Evidence) :
    review check_1787c6279cac_5 e = .missing ↔ gap check_1787c6279cac_5 e :=
  gap_iff check_1787c6279cac_5 e
example : tests check_1787c6279cac_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第七条（节选）　国家机关应当建立健全信访工作制度，
建立与健全事项
-/
def check_b6b5b679d27a_7 : Rule := ⟨.both, "国家机关", "信访工作制度"⟩
theorem rule_b6b5b679d27a_7 (e : Evidence) :
    review check_b6b5b679d27a_7 e = .missing ↔ gap check_b6b5b679d27a_7 e :=
  gap_iff check_b6b5b679d27a_7 e
example : tests check_b6b5b679d27a_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第十三条（节选）　公共交通经营者应当建立治安隐患排查和风险预警机制，
建立或设立事项
-/
def check_fc8eb89f6135_13 : Rule := ⟨.establish, "公共交通经营者", "治安隐患排查和风险预警机制"⟩
theorem rule_fc8eb89f6135_13 (e : Evidence) :
    review check_fc8eb89f6135_13 e = .missing ↔ gap check_fc8eb89f6135_13 e :=
  gap_iff check_fc8eb89f6135_13 e
example : tests check_fc8eb89f6135_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当将公共图书馆事业发展与服务纳入公益宣传内容。
纳入或列入事项
-/
def check_4e288de2f90d_9 : Rule := ⟨.includeIn "公益宣传内容", "报刊、广播、电视、网络等媒体", "公共图书馆事业发展与服务"⟩
theorem rule_4e288de2f90d_9 (e : Evidence) :
    review check_4e288de2f90d_9 e = .missing ↔ gap check_4e288de2f90d_9 e :=
  gap_iff check_4e288de2f90d_9 e
example : tests check_4e288de2f90d_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第四十八条（节选）　县级以上地方人民政府应当建立健全公共文化服务资金的审计监督和统计公告制度，
建立与健全事项
-/
def check_17f09cc88a5e_48 : Rule := ⟨.both, "县级以上地方人民政府", "公共文化服务资金的审计监督和统计公告制度"⟩
theorem rule_17f09cc88a5e_48 (e : Evidence) :
    review check_17f09cc88a5e_48 e = .missing ↔ gap check_17f09cc88a5e_48 e :=
  gap_iff check_17f09cc88a5e_48 e
example : tests check_17f09cc88a5e_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第三十六条（节选）　地方各级人民政府、有关部门和单位，人民法院、人民检察院，应当建立公共法律服务协同制度，
建立或设立事项
-/
def check_0c30386814eb_36 : Rule := ⟨.establish, "地方各级人民政府、有关部门和单位，人民法院、人民检察院，", "公共法律服务协同制度"⟩
theorem rule_0c30386814eb_36 (e : Evidence) :
    review check_0c30386814eb_36 e = .missing ↔ gap check_0c30386814eb_36 e :=
  gap_iff check_0c30386814eb_36 e
example : tests check_0c30386814eb_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第五十二条（节选）　有重型货物装载配载作业的生产企业、运输企业、贸易市场，以及港口、货运站场等货物集散地和建筑工地的经营人、管理人（以下统称货物装载源头单位），应当建立健全车辆装载配载安全管理制度，
建立与健全事项
-/
def check_e1ae4f51926f_52 : Rule := ⟨.both, "有重型货物装载配载作业的生产企业、运输企业、贸易市场，以及港口、货运站场等货物集散地和建筑工地的经营人、管理人（以下统称货物装载源头单位），", "车辆装载配载安全管理制度"⟩
theorem rule_e1ae4f51926f_52 (e : Evidence) :
    review check_e1ae4f51926f_52 e = .missing ↔ gap check_e1ae4f51926f_52 e :=
  gap_iff check_e1ae4f51926f_52 e
example : tests check_e1ae4f51926f_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第三十六条（节选）　县（市、区）人民政府应当建立居家应急服务机制，
建立或设立事项
-/
def check_56e31841522b_36 : Rule := ⟨.establish, "县（市、区）人民政府", "居家应急服务机制"⟩
theorem rule_56e31841522b_36 (e : Evidence) :
    review check_56e31841522b_36 e = .missing ↔ gap check_56e31841522b_36 e :=
  gap_iff check_56e31841522b_36 e
example : tests check_56e31841522b_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第十八条（节选）　省、设区的市、开发县人民政府财政部门应当将农业综合开发财政资金纳入年度预算，
纳入或列入事项
-/
def check_10687ce7411d_18 : Rule := ⟨.includeIn "年度预算", "省、设区的市、开发县人民政府财政部门", "农业综合开发财政资金"⟩
theorem rule_10687ce7411d_18 (e : Evidence) :
    review check_10687ce7411d_18 e = .missing ↔ gap check_10687ce7411d_18 e :=
  gap_iff check_10687ce7411d_18 e
example : tests check_10687ce7411d_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三十九条（节选）　农产品批发市场、零售市场（含农贸市场）等农产品集中交易市场，应当建立健全承诺达标合格证等农产品质量安全合格证明和进货凭证查验制度。
建立与健全事项
-/
def check_712c51b3bf79_39 : Rule := ⟨.both, "农产品批发市场、零售市场（含农贸市场）等农产品集中交易市场，", "承诺达标合格证等农产品质量安全合格证明和进货凭证查验制度"⟩
theorem rule_712c51b3bf79_39 (e : Evidence) :
    review check_712c51b3bf79_39 e = .missing ↔ gap check_712c51b3bf79_39 e :=
  gap_iff check_712c51b3bf79_39 e
example : tests check_712c51b3bf79_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第十条（节选）　县级以上地方人民政府对经确认的农村扶贫开发对象，应当建立信息档案，
建立或设立事项
-/
def check_bd0e0ea9d2b9_10 : Rule := ⟨.establish, "县级以上地方人民政府对经确认的农村扶贫开发对象，", "信息档案"⟩
theorem rule_bd0e0ea9d2b9_10 (e : Evidence) :
    review check_bd0e0ea9d2b9_10 e = .missing ↔ gap check_bd0e0ea9d2b9_10 e :=
  gap_iff check_bd0e0ea9d2b9_10 e
example : tests check_bd0e0ea9d2b9_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第十四条（节选）　省、设区的市人民政府应当建立健全挂钩帮扶机制。
建立与健全事项
-/
def check_bd0e0ea9d2b9_14 : Rule := ⟨.both, "省、设区的市人民政府", "挂钩帮扶机制"⟩
theorem rule_bd0e0ea9d2b9_14 (e : Evidence) :
    review check_bd0e0ea9d2b9_14 e = .missing ↔ gap check_bd0e0ea9d2b9_14 e :=
  gap_iff check_bd0e0ea9d2b9_14 e
example : tests check_bd0e0ea9d2b9_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第四十六条（节选）　县（市、区）人民政府水行政主管部门应当制定农村水利培训计划，
制定文件
-/
def check_f9e081984c0b_46 : Rule := ⟨.formulate, "县（市、区）人民政府水行政主管部门", "农村水利培训计划"⟩
theorem rule_f9e081984c0b_46 (e : Evidence) :
    review check_f9e081984c0b_46 e = .missing ↔ gap check_f9e081984c0b_46 e :=
  gap_iff check_f9e081984c0b_46 e
example : tests check_f9e081984c0b_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第三十二条（节选）　农村产权流转交易市场应当建立健全业务受理、信息发布、交易签约、交易（合同）鉴证、档案管理等制度，
建立与健全事项
-/
def check_59d375b99fa9_32 : Rule := ⟨.both, "农村产权流转交易市场", "业务受理、信息发布、交易签约、交易（合同）鉴证、档案管理等制度"⟩
theorem rule_59d375b99fa9_32 (e : Evidence) :
    review check_59d375b99fa9_32 e = .missing ↔ gap check_59d375b99fa9_32 e :=
  gap_iff check_59d375b99fa9_32 e
example : tests check_59d375b99fa9_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第十九条（节选）　农民专业合作社应当建立健全基础台账，
建立与健全事项
-/
def check_fdf7ffda665f_19 : Rule := ⟨.both, "农民专业合作社", "基础台账"⟩
theorem rule_fdf7ffda665f_19 (e : Evidence) :
    review check_fdf7ffda665f_19 e = .missing ↔ gap check_fdf7ffda665f_19 e :=
  gap_iff check_fdf7ffda665f_19 e
example : tests check_fdf7ffda665f_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十三条（节选）　省和设区的市人民政府应当完善长期护理保险的资金筹集、失能评估、保障范围、待遇支付、监督管理等制度，
健全或完善事项
-/
def check_270edf5e71bd_33 : Rule := ⟨.improve, "省和设区的市人民政府", "长期护理保险的资金筹集、失能评估、保障范围、待遇支付、监督管理等制度"⟩
theorem rule_270edf5e71bd_33 (e : Evidence) :
    review check_270edf5e71bd_33 e = .missing ↔ gap check_270edf5e71bd_33 e :=
  gap_iff check_270edf5e71bd_33 e
example : tests check_270edf5e71bd_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第十七条（节选）　对捐赠人捐款设立的基金，受赠人应当建立管理组织和管理制度，
建立或设立事项
-/
def check_920ea95cbe14_17 : Rule := ⟨.establish, "对捐赠人捐款设立的基金，受赠人", "管理组织和管理制度"⟩
theorem rule_920ea95cbe14_17 (e : Evidence) :
    review check_920ea95cbe14_17 e = .missing ↔ gap check_920ea95cbe14_17 e :=
  gap_iff check_920ea95cbe14_17 e
example : tests check_920ea95cbe14_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第三十二条（节选）　高新技术产业开发区（园）应当建立高新技术创业服务中心，
建立或设立事项
-/
def check_84326c0042c0_32 : Rule := ⟨.establish, "高新技术产业开发区（园）", "高新技术创业服务中心"⟩
theorem rule_84326c0042c0_32 (e : Evidence) :
    review check_84326c0042c0_32 e = .missing ↔ gap check_84326c0042c0_32 e :=
  gap_iff check_84326c0042c0_32 e
example : tests check_84326c0042c0_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第四十一条（节选）　哲学社会科学工作主管部门、有关部门、社科联和哲学社会科学机构，应当建立完善科研监督管理体系和制度，
建立与健全事项
-/
def check_2d0a2d9c3018_41 : Rule := ⟨.both, "哲学社会科学工作主管部门、有关部门、社科联和哲学社会科学机构，", "科研监督管理体系和制度"⟩
theorem rule_2d0a2d9c3018_41 (e : Evidence) :
    review check_2d0a2d9c3018_41 e = .missing ↔ gap check_2d0a2d9c3018_41 e :=
  gap_iff check_2d0a2d9c3018_41 e
example : tests check_2d0a2d9c3018_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第八条（节选）　文化和旅游、新闻出版、广播电视、电影、网信等部门和单位应当把国防教育列入社会宣传、教育规划，
纳入或列入事项
-/
def check_3954124550da_8 : Rule := ⟨.includeIn "社会宣传、教育规划", "文化和旅游、新闻出版、广播电视、电影、网信等部门和单位", "国防教育"⟩
theorem rule_3954124550da_8 (e : Evidence) :
    review check_3954124550da_8 e = .missing ↔ gap check_3954124550da_8 e :=
  gap_iff check_3954124550da_8 e
example : tests check_3954124550da_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第十三条（节选）　本省各级党校、行政学院、社会主义学院等干部教育培训机构应当将国防教育纳入培训内容，
纳入或列入事项
-/
def check_3954124550da_13 : Rule := ⟨.includeIn "培训内容", "本省各级党校、行政学院、社会主义学院等干部教育培训机构", "国防教育"⟩
theorem rule_3954124550da_13 (e : Evidence) :
    review check_3954124550da_13 e = .missing ↔ gap check_3954124550da_13 e :=
  gap_iff check_3954124550da_13 e
example : tests check_3954124550da_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十八条（节选）　设区的市、县（市、区）人民政府应当建立耕地保护激励机制，
建立或设立事项
-/
def check_9ab3ca9b6267_28 : Rule := ⟨.establish, "设区的市、县（市、区）人民政府", "耕地保护激励机制"⟩
theorem rule_9ab3ca9b6267_28 (e : Evidence) :
    review check_9ab3ca9b6267_28 e = .missing ↔ gap check_9ab3ca9b6267_28 e :=
  gap_iff check_9ab3ca9b6267_28 e
example : tests check_9ab3ca9b6267_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十五条（节选）　监理单位在修复施工前应当编制监理方案，
编制文件
-/
def check_0a2b1f5bf235_35 : Rule := ⟨.compile, "监理单位在修复施工前", "监理方案"⟩
theorem rule_0a2b1f5bf235_35 (e : Evidence) :
    review check_0a2b1f5bf235_35 e = .missing ↔ gap check_0a2b1f5bf235_35 e :=
  gap_iff check_0a2b1f5bf235_35 e
example : tests check_0a2b1f5bf235_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第四条（节选）　县级以上地方人民政府对本行政区域内的地下水管理负责，应当将地下水管理纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_3aa230e66e8c_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "县级以上地方人民政府对本行政区域内的地下水管理负责，", "地下水管理"⟩
theorem rule_3aa230e66e8c_4 (e : Evidence) :
    review check_3aa230e66e8c_4 e = .missing ↔ gap check_3aa230e66e8c_4 e :=
  gap_iff check_3aa230e66e8c_4 e
example : tests check_3aa230e66e8c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第三十五条（节选）　民政、公安、自然资源、住房城乡建设、交通运输、水利、文化和旅游、市场监管、新闻出版等部门应当建立跨部门综合监管机制，
建立或设立事项
-/
def check_fb58d434371f_35 : Rule := ⟨.establish, "民政、公安、自然资源、住房城乡建设、交通运输、水利、文化和旅游、市场监管、新闻出版等部门", "跨部门综合监管机制"⟩
theorem rule_fb58d434371f_35 (e : Evidence) :
    review check_fb58d434371f_35 e = .missing ↔ gap check_fb58d434371f_35 e :=
  gap_iff check_fb58d434371f_35 e
example : tests check_fb58d434371f_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十六条（节选）　历史文化名城、名镇和历史文化保护区应当编制专门的保护规划。
编制文件
-/
def check_29cc7912d1b1_16 : Rule := ⟨.compile, "历史文化名城、名镇和历史文化保护区", "专门的保护规划"⟩
theorem rule_29cc7912d1b1_16 (e : Evidence) :
    review check_29cc7912d1b1_16 e = .missing ↔ gap check_29cc7912d1b1_16 e :=
  gap_iff check_29cc7912d1b1_16 e
example : tests check_29cc7912d1b1_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第三十九条（节选）　卫生健康部门应当建立基层医疗卫生人员定期岗位培训制度，
建立或设立事项
-/
def check_cbe0ac9e59a3_39 : Rule := ⟨.establish, "卫生健康部门", "基层医疗卫生人员定期岗位培训制度"⟩
theorem rule_cbe0ac9e59a3_39 (e : Evidence) :
    review check_cbe0ac9e59a3_39 e = .missing ↔ gap check_cbe0ac9e59a3_39 e :=
  gap_iff check_cbe0ac9e59a3_39 e
example : tests check_cbe0ac9e59a3_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第四十三条（节选）　卫生健康、财政、人力资源社会保障等部门应当建立完善以全科医生为主的基层卫生骨干人才遴选机制，
建立与健全事项
-/
def check_cbe0ac9e59a3_43 : Rule := ⟨.both, "卫生健康、财政、人力资源社会保障等部门", "以全科医生为主的基层卫生骨干人才遴选机制"⟩
theorem rule_cbe0ac9e59a3_43 (e : Evidence) :
    review check_cbe0ac9e59a3_43 e = .missing ↔ gap check_cbe0ac9e59a3_43 e :=
  gap_iff check_cbe0ac9e59a3_43 e
example : tests check_cbe0ac9e59a3_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第四十八条（节选）　医疗保障部门应当将符合条件的基层医疗卫生机构纳入基本医疗保险定点范围，
纳入或列入事项
-/
def check_cbe0ac9e59a3_48 : Rule := ⟨.includeIn "基本医疗保险定点范围", "医疗保障部门", "符合条件的基层医疗卫生机构"⟩
theorem rule_cbe0ac9e59a3_48 (e : Evidence) :
    review check_cbe0ac9e59a3_48 e = .missing ↔ gap check_cbe0ac9e59a3_48 e :=
  gap_iff check_cbe0ac9e59a3_48 e
example : tests check_cbe0ac9e59a3_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十八条（节选）　生态环境主管部门应当建立污染源自动监控数据公布制度。
建立或设立事项
-/
def check_f5c26ac4078e_28 : Rule := ⟨.establish, "生态环境主管部门", "污染源自动监控数据公布制度"⟩
theorem rule_f5c26ac4078e_28 (e : Evidence) :
    review check_f5c26ac4078e_28 e = .missing ↔ gap check_f5c26ac4078e_28 e :=
  gap_iff check_f5c26ac4078e_28 e
example : tests check_f5c26ac4078e_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二十二条（节选）　在太湖风景名胜区内进行建设活动的，建设单位、施工单位应当制定景观修复、植被保护、污染防治和水土保持方案，
制定文件
-/
def check_7cb34833cf75_22 : Rule := ⟨.formulate, "在太湖风景名胜区内进行建设活动的，建设单位、施工单位", "景观修复、植被保护、污染防治和水土保持方案"⟩
theorem rule_7cb34833cf75_22 (e : Evidence) :
    review check_7cb34833cf75_22 e = .missing ↔ gap check_7cb34833cf75_22 e :=
  gap_iff check_7cb34833cf75_22 e
example : tests check_7cb34833cf75_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二十三条（节选）　公共交通经营者应当建立对猥亵、性骚扰行为的防范和干预机制；
建立或设立事项
-/
def check_d09616cdb5f5_23 : Rule := ⟨.establish, "公共交通经营者", "对猥亵、性骚扰行为的防范和干预机制"⟩
theorem rule_d09616cdb5f5_23 (e : Evidence) :
    review check_d09616cdb5f5_23 e = .missing ↔ gap check_d09616cdb5f5_23 e :=
  gap_iff check_d09616cdb5f5_23 e
example : tests check_d09616cdb5f5_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十一条（节选）　地方各级人民政府和预防化解矛盾纠纷工作牵头部门、人民法院、人民检察院、司法行政等有关部门、社会团体、基层群众性自治组织以及其他社会组织，应当将婚姻家庭纠纷预防化解纳入矛盾纠纷风险预防、排查分析、依法处理等机制，
纳入或列入事项
-/
def check_d09616cdb5f5_51 : Rule := ⟨.includeIn "矛盾纠纷风险预防、排查分析、依法处理等机制", "地方各级人民政府和预防化解矛盾纠纷工作牵头部门、人民法院、人民检察院、司法行政等有关部门、社会团体、基层群众性自治组织以及其他社会组织，", "婚姻家庭纠纷预防化解"⟩
theorem rule_d09616cdb5f5_51 (e : Evidence) :
    review check_d09616cdb5f5_51 e = .missing ↔ gap check_d09616cdb5f5_51 e :=
  gap_iff check_d09616cdb5f5_51 e
example : tests check_d09616cdb5f5_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第十一条（节选）　省教育、人力资源社会保障等部门应当将安全生产知识普及纳入国民教育，
纳入或列入事项
-/
def check_003a0d56f5bc_11 : Rule := ⟨.includeIn "国民教育", "省教育、人力资源社会保障等部门", "安全生产知识普及"⟩
theorem rule_003a0d56f5bc_11 (e : Evidence) :
    review check_003a0d56f5bc_11 e = .missing ↔ gap check_003a0d56f5bc_11 e :=
  gap_iff check_003a0d56f5bc_11 e
example : tests check_003a0d56f5bc_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第十四条（节选）　生产经营单位应当建立健全全员安全生产责任制，
建立与健全事项
-/
def check_003a0d56f5bc_14 : Rule := ⟨.both, "生产经营单位", "全员安全生产责任制"⟩
theorem rule_003a0d56f5bc_14 (e : Evidence) :
    review check_003a0d56f5bc_14 e = .missing ↔ gap check_003a0d56f5bc_14 e :=
  gap_iff check_003a0d56f5bc_14 e
example : tests check_003a0d56f5bc_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第二十六条（节选）　生产经营单位对存在的重大安全风险，应当制定专项管控方案，
制定文件
-/
def check_003a0d56f5bc_26 : Rule := ⟨.formulate, "生产经营单位对存在的重大安全风险，", "专项管控方案"⟩
theorem rule_003a0d56f5bc_26 (e : Evidence) :
    review check_003a0d56f5bc_26 e = .missing ↔ gap check_003a0d56f5bc_26 e :=
  gap_iff check_003a0d56f5bc_26 e
example : tests check_003a0d56f5bc_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第六十条（节选）　县级以上地方人民政府应当制定本行政区域生产安全事故应急救援预案；
制定文件
-/
def check_003a0d56f5bc_60 : Rule := ⟨.formulate, "县级以上地方人民政府", "本行政区域生产安全事故应急救援预案"⟩
theorem rule_003a0d56f5bc_60 (e : Evidence) :
    review check_003a0d56f5bc_60 e = .missing ↔ gap check_003a0d56f5bc_60 e :=
  gap_iff check_003a0d56f5bc_60 e
example : tests check_003a0d56f5bc_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第九条（节选）　宗教团体应当建立宗教活动场所及其负责人、宗教教职人员档案，
建立或设立事项
-/
def check_35d9f85b351c_9 : Rule := ⟨.establish, "宗教团体", "宗教活动场所及其负责人、宗教教职人员档案"⟩
theorem rule_35d9f85b351c_9 (e : Evidence) :
    review check_35d9f85b351c_9 e = .missing ↔ gap check_35d9f85b351c_9 e :=
  gap_iff check_35d9f85b351c_9 e
example : tests check_35d9f85b351c_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二十条（节选）　宗教活动场所应当建立居住人员管理档案。
建立或设立事项
-/
def check_35d9f85b351c_20 : Rule := ⟨.establish, "宗教活动场所", "居住人员管理档案"⟩
theorem rule_35d9f85b351c_20 (e : Evidence) :
    review check_35d9f85b351c_20 e = .missing ↔ gap check_35d9f85b351c_20 e :=
  gap_iff check_35d9f85b351c_20 e
example : tests check_35d9f85b351c_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十四条（节选）　县级以上的地方各级人民代表大会常务委员会、乡级人民代表大会主席团应当完善代表联系人民群众制度，
健全或完善事项
-/
def check_082aca1a2496_34 : Rule := ⟨.improve, "县级以上的地方各级人民代表大会常务委员会、乡级人民代表大会主席团", "代表联系人民群众制度"⟩
theorem rule_082aca1a2496_34 (e : Evidence) :
    review check_082aca1a2496_34 e = .missing ↔ gap check_082aca1a2496_34 e :=
  gap_iff check_082aca1a2496_34 e
example : tests check_082aca1a2496_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第八条（节选）　学校以及其他教育机构应当把学生使用国家通用语言文字的能力纳入培养目标，
纳入或列入事项
-/
def check_19eec91bc319_8 : Rule := ⟨.includeIn "培养目标", "学校以及其他教育机构", "学生使用国家通用语言文字的能力"⟩
theorem rule_19eec91bc319_8 (e : Evidence) :
    review check_19eec91bc319_8 e = .missing ↔ gap check_19eec91bc319_8 e :=
  gap_iff check_19eec91bc319_8 e
example : tests check_19eec91bc319_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十四条（节选）　用人单位应当建立厂务、事务公开制度，
建立或设立事项
-/
def check_7c677d2a6b44_14 : Rule := ⟨.establish, "用人单位", "厂务、事务公开制度"⟩
theorem rule_7c677d2a6b44_14 (e : Evidence) :
    review check_7c677d2a6b44_14 e = .missing ↔ gap check_7c677d2a6b44_14 e :=
  gap_iff check_7c677d2a6b44_14 e
example : tests check_7c677d2a6b44_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第十七条（节选）　各级教育行政部门、有关部门和学校应当制定教师培训规划，
制定文件
-/
def check_59e9445b233c_17 : Rule := ⟨.formulate, "各级教育行政部门、有关部门和学校", "教师培训规划"⟩
theorem rule_59e9445b233c_17 (e : Evidence) :
    review check_59e9445b233c_17 e = .missing ↔ gap check_59e9445b233c_17 e :=
  gap_iff check_59e9445b233c_17 e
example : tests check_59e9445b233c_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第六十六条（节选）　企业应当建立健全职工教育和培训制度，
建立与健全事项
-/
def check_496d2491ef89_66 : Rule := ⟨.both, "企业", "职工教育和培训制度"⟩
theorem rule_496d2491ef89_66 (e : Evidence) :
    review check_496d2491ef89_66 e = .missing ↔ gap check_496d2491ef89_66 e :=
  gap_iff check_496d2491ef89_66 e
example : tests check_496d2491ef89_66 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第八十三条（节选）　人力资源社会保障部门应当建立举报制度，
建立或设立事项
-/
def check_496d2491ef89_83 : Rule := ⟨.establish, "人力资源社会保障部门", "举报制度"⟩
theorem rule_496d2491ef89_83 (e : Evidence) :
    review check_496d2491ef89_83 e = .missing ↔ gap check_496d2491ef89_83 e :=
  gap_iff check_496d2491ef89_83 e
example : tests check_496d2491ef89_83 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第三条（节选）　用人单位应当建立正常的工资增长机制，
建立或设立事项
-/
def check_3a48a7636af6_3 : Rule := ⟨.establish, "用人单位", "正常的工资增长机制"⟩
theorem rule_3a48a7636af6_3 (e : Evidence) :
    review check_3a48a7636af6_3 e = .missing ↔ gap check_3a48a7636af6_3 e :=
  gap_iff check_3a48a7636af6_3 e
example : tests check_3a48a7636af6_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十二条（节选）　人大街道工委应当建立健全会议、代表活动、代表联系群众、代表接待选民、代表向选民报告履职情况等制度，
建立与健全事项
-/
def check_123c48696ff8_12 : Rule := ⟨.both, "人大街道工委", "会议、代表活动、代表联系群众、代表接待选民、代表向选民报告履职情况等制度"⟩
theorem rule_123c48696ff8_12 (e : Evidence) :
    review check_123c48696ff8_12 e = .missing ↔ gap check_123c48696ff8_12 e :=
  gap_iff check_123c48696ff8_12 e
example : tests check_123c48696ff8_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二十二条（节选）　广告经营者、广告发布者应当建立健全广告业务的承接登记、审核、档案管理制度，
建立与健全事项
-/
def check_48cf6f57df5d_22 : Rule := ⟨.both, "广告经营者、广告发布者", "广告业务的承接登记、审核、档案管理制度"⟩
theorem rule_48cf6f57df5d_22 (e : Evidence) :
    review check_48cf6f57df5d_22 e = .missing ↔ gap check_48cf6f57df5d_22 e :=
  gap_iff check_48cf6f57df5d_22 e
example : tests check_48cf6f57df5d_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第五十条（节选）　市场监督管理部门、广告审查机关应当建立违法广告公告制度，
建立或设立事项
-/
def check_48cf6f57df5d_50 : Rule := ⟨.establish, "市场监督管理部门、广告审查机关", "违法广告公告制度"⟩
theorem rule_48cf6f57df5d_50 (e : Evidence) :
    review check_48cf6f57df5d_50 e = .missing ↔ gap check_48cf6f57df5d_50 e :=
  gap_iff check_48cf6f57df5d_50 e
example : tests check_48cf6f57df5d_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第十五条（节选）　开发区应当建立安全风险评估论证机制，
建立或设立事项
-/
def check_4b9c0512a750_15 : Rule := ⟨.establish, "开发区", "安全风险评估论证机制"⟩
theorem rule_4b9c0512a750_15 (e : Evidence) :
    review check_4b9c0512a750_15 e = .missing ↔ gap check_4b9c0512a750_15 e :=
  gap_iff check_4b9c0512a750_15 e
example : tests check_4b9c0512a750_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第三十八条（节选）　开发区应当建立健全人才培养、引进机制，
建立与健全事项
-/
def check_4b9c0512a750_38 : Rule := ⟨.both, "开发区", "人才培养、引进机制"⟩
theorem rule_4b9c0512a750_38 (e : Evidence) :
    review check_4b9c0512a750_38 e = .missing ↔ gap check_4b9c0512a750_38 e :=
  gap_iff check_4b9c0512a750_38 e
example : tests check_4b9c0512a750_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第四十三条（节选）　设区的市、县（市）人民政府应当建立和完善生活垃圾分类收集系统，
建立与健全事项
-/
def check_e3de8dab7a2d_43 : Rule := ⟨.both, "设区的市、县（市）人民政府", "生活垃圾分类收集系统"⟩
theorem rule_e3de8dab7a2d_43 (e : Evidence) :
    review check_e3de8dab7a2d_43 e = .missing ↔ gap check_e3de8dab7a2d_43 e :=
  gap_iff check_e3de8dab7a2d_43 e
example : tests check_e3de8dab7a2d_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第十五条（节选）　设区的市、县（市、区）人民政府对收费公路提出提前终止收费的，应当制定撤站方案，
制定文件
-/
def check_1fe930c4113d_15 : Rule := ⟨.formulate, "设区的市、县（市、区）人民政府对收费公路提出提前终止收费的，", "撤站方案"⟩
theorem rule_1fe930c4113d_15 (e : Evidence) :
    review check_1fe930c4113d_15 e = .missing ↔ gap check_1fe930c4113d_15 e :=
  gap_iff check_1fe930c4113d_15 e
example : tests check_1fe930c4113d_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第二十二条（节选）　数据主管部门应当制定公共数据汇聚清单。
制定文件
-/
def check_6b8312be9606_22 : Rule := ⟨.formulate, "数据主管部门", "公共数据汇聚清单"⟩
theorem rule_6b8312be9606_22 (e : Evidence) :
    review check_6b8312be9606_22 e = .missing ↔ gap check_6b8312be9606_22 e :=
  gap_iff check_6b8312be9606_22 e
example : tests check_6b8312be9606_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第七十条（节选）　县级以上地方人民政府、有关部门应当完善监管体系，
健全或完善事项
-/
def check_6b8312be9606_70 : Rule := ⟨.improve, "县级以上地方人民政府、有关部门", "监管体系"⟩
theorem rule_6b8312be9606_70 (e : Evidence) :
    review check_6b8312be9606_70 e = .missing ↔ gap check_6b8312be9606_70 e :=
  gap_iff check_6b8312be9606_70 e
example : tests check_6b8312be9606_70 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第二十一条（节选）　旅游资源丰富的乡镇人民政府应当把乡村旅游发展纳入新农村建设、新型城镇化建设等相关规划，
纳入或列入事项
-/
def check_744ed1c0d3b9_21 : Rule := ⟨.includeIn "新农村建设、新型城镇化建设等相关规划", "旅游资源丰富的乡镇人民政府", "乡村旅游发展"⟩
theorem rule_744ed1c0d3b9_21 (e : Evidence) :
    review check_744ed1c0d3b9_21 e = .missing ↔ gap check_744ed1c0d3b9_21 e :=
  gap_iff check_744ed1c0d3b9_21 e
example : tests check_744ed1c0d3b9_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第二十三条（节选）　交通运输主管部门应当建立机动车维修投诉举报制度，
建立或设立事项
-/
def check_dfc0bd9a91ff_23 : Rule := ⟨.establish, "交通运输主管部门", "机动车维修投诉举报制度"⟩
theorem rule_dfc0bd9a91ff_23 (e : Evidence) :
    review check_dfc0bd9a91ff_23 e = .missing ↔ gap check_dfc0bd9a91ff_23 e :=
  gap_iff check_dfc0bd9a91ff_23 e
example : tests check_dfc0bd9a91ff_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二十四条（节选）　核应急委员会成员单位和承担核事故应急任务的单位应当制定培训计划，
制定文件
-/
def check_933d4736365f_24 : Rule := ⟨.formulate, "核应急委员会成员单位和承担核事故应急任务的单位", "培训计划"⟩
theorem rule_933d4736365f_24 (e : Evidence) :
    review check_933d4736365f_24 e = .missing ↔ gap check_933d4736365f_24 e :=
  gap_iff check_933d4736365f_24 e
example : tests check_933d4736365f_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第十八条（节选）　各级各类档案馆（室）应当建立健全档案的接收、收集、整理、保管、保密、保护、鉴定、销毁、统计、利用等制度。
建立与健全事项
-/
def check_65364a9ef3d4_18 : Rule := ⟨.both, "各级各类档案馆（室）", "档案的接收、收集、整理、保管、保密、保护、鉴定、销毁、统计、利用等制度"⟩
theorem rule_65364a9ef3d4_18 (e : Evidence) :
    review check_65364a9ef3d4_18 e = .missing ↔ gap check_65364a9ef3d4_18 e :=
  gap_iff check_65364a9ef3d4_18 e
example : tests check_65364a9ef3d4_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第十三条（节选）　卫生健康等部门和残疾人联合会应当制定残疾预防行动计划，
制定文件
-/
def check_fa87354493a0_13 : Rule := ⟨.formulate, "卫生健康等部门和残疾人联合会", "残疾预防行动计划"⟩
theorem rule_fa87354493a0_13 (e : Evidence) :
    review check_fa87354493a0_13 e = .missing ↔ gap check_fa87354493a0_13 e :=
  gap_iff check_fa87354493a0_13 e
example : tests check_fa87354493a0_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第十五条（节选）　卫生健康等部门和残疾人联合会应当建立出生实名登记、新生儿残疾筛查、残疾预防干预信息共享制度。
建立或设立事项
-/
def check_fa87354493a0_15 : Rule := ⟨.establish, "卫生健康等部门和残疾人联合会", "出生实名登记、新生儿残疾筛查、残疾预防干预信息共享制度"⟩
theorem rule_fa87354493a0_15 (e : Evidence) :
    review check_fa87354493a0_15 e = .missing ↔ gap check_fa87354493a0_15 e :=
  gap_iff check_fa87354493a0_15 e
example : tests check_fa87354493a0_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第二十二条（节选）　县级以上地方人民政府有关部门和残疾人联合会应当建立、完善残疾人康复救助制度，
建立与健全事项
-/
def check_fa87354493a0_22 : Rule := ⟨.both, "县级以上地方人民政府有关部门和残疾人联合会", "残疾人康复救助制度"⟩
theorem rule_fa87354493a0_22 (e : Evidence) :
    review check_fa87354493a0_22 e = .missing ↔ gap check_fa87354493a0_22 e :=
  gap_iff check_fa87354493a0_22 e
example : tests check_fa87354493a0_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第三十九条（节选）　人力资源社会保障部门和残疾人联合会应当建立残疾人就业、失业登记制度，
建立或设立事项
-/
def check_fa87354493a0_39 : Rule := ⟨.establish, "人力资源社会保障部门和残疾人联合会", "残疾人就业、失业登记制度"⟩
theorem rule_fa87354493a0_39 (e : Evidence) :
    review check_fa87354493a0_39 e = .missing ↔ gap check_fa87354493a0_39 e :=
  gap_iff check_fa87354493a0_39 e
example : tests check_fa87354493a0_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第六十条（节选）　公安、交通运输等部门和残疾人联合会应当完善残疾人驾驶机动车管理制度，
健全或完善事项
-/
def check_fa87354493a0_60 : Rule := ⟨.improve, "公安、交通运输等部门和残疾人联合会", "残疾人驾驶机动车管理制度"⟩
theorem rule_fa87354493a0_60 (e : Evidence) :
    review check_fa87354493a0_60 e = .missing ↔ gap check_fa87354493a0_60 e :=
  gap_iff check_fa87354493a0_60 e
example : tests check_fa87354493a0_60 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第十条（节选）　运输机场所在地设区的市、县（市）人民政府应当将运输机场总体规划纳入土地利用总体规划和城乡规划，
纳入或列入事项
-/
def check_7995fee0d640_10 : Rule := ⟨.includeIn "土地利用总体规划和城乡规划", "运输机场所在地设区的市、县（市）人民政府", "运输机场总体规划"⟩
theorem rule_7995fee0d640_10 (e : Evidence) :
    review check_7995fee0d640_10 e = .missing ↔ gap check_7995fee0d640_10 e :=
  gap_iff check_7995fee0d640_10 e
example : tests check_7995fee0d640_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第四十三条（节选）　县级以上地方人民政府应当完善民营经济组织参与重大项目建设长效机制，
健全或完善事项
-/
def check_4db926376db4_43 : Rule := ⟨.improve, "县级以上地方人民政府", "民营经济组织参与重大项目建设长效机制"⟩
theorem rule_4db926376db4_43 (e : Evidence) :
    review check_4db926376db4_43 e = .missing ↔ gap check_4db926376db4_43 e :=
  gap_iff check_4db926376db4_43 e
example : tests check_4db926376db4_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第四十六条（节选）　县级以上地方人民政府应当建立涉企紧急事态应对机制，
建立或设立事项
-/
def check_4db926376db4_46 : Rule := ⟨.establish, "县级以上地方人民政府", "涉企紧急事态应对机制"⟩
theorem rule_4db926376db4_46 (e : Evidence) :
    review check_4db926376db4_46 e = .missing ↔ gap check_4db926376db4_46 e :=
  gap_iff check_4db926376db4_46 e
example : tests check_4db926376db4_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第十二条（节选）　县级以上地方人民政府有关部门和相关单位以及从事专业搜寻救助和被确定为搜寻救助力量的单位，应当建立健全应急值班及通信联络制度，
建立与健全事项
-/
def check_87c1b1e47fd8_12 : Rule := ⟨.both, "县级以上地方人民政府有关部门和相关单位以及从事专业搜寻救助和被确定为搜寻救助力量的单位，", "应急值班及通信联络制度"⟩
theorem rule_87c1b1e47fd8_12 (e : Evidence) :
    review check_87c1b1e47fd8_12 e = .missing ↔ gap check_87c1b1e47fd8_12 e :=
  gap_iff check_87c1b1e47fd8_12 e
example : tests check_87c1b1e47fd8_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第二十四条（节选）　公安机关、海事管理机构、渔政渔港监督管理机构应当建立船舶、船员信息互通机制，
建立或设立事项
-/
def check_0ff3dfd51d73_24 : Rule := ⟨.establish, "公安机关、海事管理机构、渔政渔港监督管理机构", "船舶、船员信息互通机制"⟩
theorem rule_0ff3dfd51d73_24 (e : Evidence) :
    review check_0ff3dfd51d73_24 e = .missing ↔ gap check_0ff3dfd51d73_24 e :=
  gap_iff check_0ff3dfd51d73_24 e
example : tests check_0ff3dfd51d73_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第三条（节选）　省人民政府应当将水文事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ea3356327426_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府", "水文事业"⟩
theorem rule_ea3356327426_3 (e : Evidence) :
    review check_ea3356327426_3 e = .missing ↔ gap check_ea3356327426_3 e :=
  gap_iff check_ea3356327426_3 e
example : tests check_ea3356327426_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第四十四条（节选）　司法行政部门应当建立法律援助工作投诉查处制度，
建立或设立事项
-/
def check_32614bfcebe5_44 : Rule := ⟨.establish, "司法行政部门", "法律援助工作投诉查处制度"⟩
theorem rule_32614bfcebe5_44 (e : Evidence) :
    review check_32614bfcebe5_44 e = .missing ↔ gap check_32614bfcebe5_44 e :=
  gap_iff check_32614bfcebe5_44 e
example : tests check_32614bfcebe5_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第四十五条（节选）　司法行政部门、法律援助机构应当建立法律援助信息公开制度，
建立或设立事项
-/
def check_32614bfcebe5_45 : Rule := ⟨.establish, "司法行政部门、法律援助机构", "法律援助信息公开制度"⟩
theorem rule_32614bfcebe5_45 (e : Evidence) :
    review check_32614bfcebe5_45 e = .missing ↔ gap check_32614bfcebe5_45 e :=
  gap_iff check_32614bfcebe5_45 e
example : tests check_32614bfcebe5_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第四条（节选）　省人民政府和相关设区的市、县（区）人民政府（以下统称相关县级以上地方人民政府）应当将洪泽湖保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5e510dac9013_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府和相关设区的市、县（区）人民政府（以下统称相关县级以上地方人民政府）", "洪泽湖保护工作"⟩
theorem rule_5e510dac9013_4 (e : Evidence) :
    review check_5e510dac9013_4 e = .missing ↔ gap check_5e510dac9013_4 e :=
  gap_iff check_5e510dac9013_4 e
example : tests check_5e510dac9013_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第五十六条（节选）　测绘地理信息主管部门与国家安全、保密、工商、新闻出版广电、网信、海关等部门和单位应当建立联合执法工作机制，
建立或设立事项
-/
def check_c6c452e0011e_56 : Rule := ⟨.establish, "测绘地理信息主管部门与国家安全、保密、工商、新闻出版广电、网信、海关等部门和单位", "联合执法工作机制"⟩
theorem rule_c6c452e0011e_56 (e : Evidence) :
    review check_c6c452e0011e_56 e = .missing ↔ gap check_c6c452e0011e_56 e :=
  gap_iff check_c6c452e0011e_56 e
example : tests check_c6c452e0011e_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第八条（节选）　省自然资源部门应当健全海洋经济统计制度，
健全或完善事项
-/
def check_0a7fe08d0cdf_8 : Rule := ⟨.improve, "省自然资源部门", "海洋经济统计制度"⟩
theorem rule_0a7fe08d0cdf_8 (e : Evidence) :
    review check_0a7fe08d0cdf_8 e = .missing ↔ gap check_0a7fe08d0cdf_8 e :=
  gap_iff check_0a7fe08d0cdf_8 e
example : tests check_0a7fe08d0cdf_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第三十四条（节选）　省以及沿海设区的市、县（市、区）人民政府应当将海洋生态环境保护纳入生态保护与建设总体规划，
纳入或列入事项
-/
def check_0a7fe08d0cdf_34 : Rule := ⟨.includeIn "生态保护与建设总体规划", "省以及沿海设区的市、县（市、区）人民政府", "海洋生态环境保护"⟩
theorem rule_0a7fe08d0cdf_34 (e : Evidence) :
    review check_0a7fe08d0cdf_34 e = .missing ↔ gap check_0a7fe08d0cdf_34 e :=
  gap_iff check_0a7fe08d0cdf_34 e
example : tests check_0a7fe08d0cdf_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第六十三条（节选）　应急管理部门、消防救援机构应当建立应急协调联动机制，
建立或设立事项
-/
def check_01a9c73ee46d_63 : Rule := ⟨.establish, "应急管理部门、消防救援机构", "应急协调联动机制"⟩
theorem rule_01a9c73ee46d_63 (e : Evidence) :
    review check_01a9c73ee46d_63 e = .missing ↔ gap check_01a9c73ee46d_63 e :=
  gap_iff check_01a9c73ee46d_63 e
example : tests check_01a9c73ee46d_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第二条（节选）　省人民政府应当将面积在0.5平方公里以上的湖泊、城市市区内的湖泊、作为城市饮用水水源的湖泊列入江苏省湖泊保护名录，
纳入或列入事项
-/
def check_d6e230d5e98c_2 : Rule := ⟨.includeIn "江苏省湖泊保护名录", "省人民政府", "面积在0.5平方公里以上的湖泊、城市市区内的湖泊、作为城市饮用水水源的湖泊"⟩
theorem rule_d6e230d5e98c_2 (e : Evidence) :
    review check_d6e230d5e98c_2 e = .missing ↔ gap check_d6e230d5e98c_2 e :=
  gap_iff check_d6e230d5e98c_2 e
example : tests check_d6e230d5e98c_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第三十五条（节选）　非居民用户应当建立健全燃气安全管理制度，
建立与健全事项
-/
def check_bd58f25bb91e_35 : Rule := ⟨.both, "非居民用户", "燃气安全管理制度"⟩
theorem rule_bd58f25bb91e_35 (e : Evidence) :
    review check_bd58f25bb91e_35 e = .missing ↔ gap check_bd58f25bb91e_35 e :=
  gap_iff check_bd58f25bb91e_35 e
example : tests check_bd58f25bb91e_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第十一条（节选）　国家机关、企业事业单位和其他组织应当建立卫生管理制度，
建立或设立事项
-/
def check_2229c3ad0e74_11 : Rule := ⟨.establish, "国家机关、企业事业单位和其他组织", "卫生管理制度"⟩
theorem rule_2229c3ad0e74_11 (e : Evidence) :
    review check_2229c3ad0e74_11 e = .missing ↔ gap check_2229c3ad0e74_11 e :=
  gap_iff check_2229c3ad0e74_11 e
example : tests check_2229c3ad0e74_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四十九条（节选）　爱卫会应当建立委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度，
建立或设立事项
-/
def check_2229c3ad0e74_49 : Rule := ⟨.establish, "爱卫会", "委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度"⟩
theorem rule_2229c3ad0e74_49 (e : Evidence) :
    review check_2229c3ad0e74_49 e = .missing ↔ gap check_2229c3ad0e74_49 e :=
  gap_iff check_2229c3ad0e74_49 e
example : tests check_2229c3ad0e74_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三条（节选）　县级以上地方人民政府应当将物业服务纳入现代服务业发展规划、社区建设和社区管理体系，
纳入或列入事项
-/
def check_4ba1afce5484_3 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设和社区管理体系", "县级以上地方人民政府", "物业服务"⟩
theorem rule_4ba1afce5484_3 (e : Evidence) :
    review check_4ba1afce5484_3 e = .missing ↔ gap check_4ba1afce5484_3 e :=
  gap_iff check_4ba1afce5484_3 e
example : tests check_4ba1afce5484_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第九条（节选）　县（市、区）物业管理行政主管部门应当建立物业管理区域档案。
建立或设立事项
-/
def check_4ba1afce5484_9 : Rule := ⟨.establish, "县（市、区）物业管理行政主管部门", "物业管理区域档案"⟩
theorem rule_4ba1afce5484_9 (e : Evidence) :
    review check_4ba1afce5484_9 e = .missing ↔ gap check_4ba1afce5484_9 e :=
  gap_iff check_4ba1afce5484_9 e
example : tests check_4ba1afce5484_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第二十九条（节选）　街道办事处（乡镇人民政府）应当建立物业管理矛盾投诉调解、协调物业应急维修服务等社区服务机构，
建立或设立事项
-/
def check_4ba1afce5484_29 : Rule := ⟨.establish, "街道办事处（乡镇人民政府）", "物业管理矛盾投诉调解、协调物业应急维修服务等社区服务机构"⟩
theorem rule_4ba1afce5484_29 (e : Evidence) :
    review check_4ba1afce5484_29 e = .missing ↔ gap check_4ba1afce5484_29 e :=
  gap_iff check_4ba1afce5484_29 e
example : tests check_4ba1afce5484_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第二十七条（节选）　省、设区的市人民政府应当将生态环境保护目标完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人的考核内容，
纳入或列入事项
-/
def check_494db03361b4_27 : Rule := ⟨.includeIn "对本级人民政府有关部门及其负责人和下级人民政府及其负责人的考核内容", "省、设区的市人民政府", "生态环境保护目标完成情况"⟩
theorem rule_494db03361b4_27 (e : Evidence) :
    review check_494db03361b4_27 e = .missing ↔ gap check_494db03361b4_27 e :=
  gap_iff check_494db03361b4_27 e
example : tests check_494db03361b4_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十二条（节选）　省人民政府应当编制自然生态保护修复行为负面清单，
编制文件
-/
def check_494db03361b4_42 : Rule := ⟨.compile, "省人民政府", "自然生态保护修复行为负面清单"⟩
theorem rule_494db03361b4_42 (e : Evidence) :
    review check_494db03361b4_42 e = .missing ↔ gap check_494db03361b4_42 e :=
  gap_iff check_494db03361b4_42 e
example : tests check_494db03361b4_42 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第四十七条（节选）　省人民政府应当将生物多样性保护工作情况纳入生态环境保护督察范围。
纳入或列入事项
-/
def check_022ee3b00685_47 : Rule := ⟨.includeIn "生态环境保护督察范围", "省人民政府", "生物多样性保护工作情况"⟩
theorem rule_022ee3b00685_47 (e : Evidence) :
    review check_022ee3b00685_47 e = .missing ↔ gap check_022ee3b00685_47 e :=
  gap_iff check_022ee3b00685_47 e
example : tests check_022ee3b00685_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第十六条（节选）　人力资源社会保障部门和有关行业主管部门应当将知识产权创造、运用情况纳入专业技术人员职称评价内容，
纳入或列入事项
-/
def check_62f02681b3e1_16 : Rule := ⟨.includeIn "专业技术人员职称评价内容", "人力资源社会保障部门和有关行业主管部门", "知识产权创造、运用情况"⟩
theorem rule_62f02681b3e1_16 (e : Evidence) :
    review check_62f02681b3e1_16 e = .missing ↔ gap check_62f02681b3e1_16 e :=
  gap_iff check_62f02681b3e1_16 e
example : tests check_62f02681b3e1_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十七条（节选）　知识产权、市场监督管理、商务等部门应当健全境外知识产权纠纷预警防范机制，
健全或完善事项
-/
def check_62f02681b3e1_27 : Rule := ⟨.improve, "知识产权、市场监督管理、商务等部门", "境外知识产权纠纷预警防范机制"⟩
theorem rule_62f02681b3e1_27 (e : Evidence) :
    review check_62f02681b3e1_27 e = .missing ↔ gap check_62f02681b3e1_27 e :=
  gap_iff check_62f02681b3e1_27 e
example : tests check_62f02681b3e1_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十八条（节选）　知识产权、市场监督管理部门应当建立健全商标保护制度，
建立与健全事项
-/
def check_62f02681b3e1_28 : Rule := ⟨.both, "知识产权、市场监督管理部门", "商标保护制度"⟩
theorem rule_62f02681b3e1_28 (e : Evidence) :
    review check_62f02681b3e1_28 e = .missing ↔ gap check_62f02681b3e1_28 e :=
  gap_iff check_62f02681b3e1_28 e
example : tests check_62f02681b3e1_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第三十六条（节选）　人民法院、人民检察院和负有知识产权管理职责的部门，应当建立知识产权保护典型案例发布制度，
建立或设立事项
-/
def check_62f02681b3e1_36 : Rule := ⟨.establish, "人民法院、人民检察院和负有知识产权管理职责的部门，", "知识产权保护典型案例发布制度"⟩
theorem rule_62f02681b3e1_36 (e : Evidence) :
    review check_62f02681b3e1_36 e = .missing ↔ gap check_62f02681b3e1_36 e :=
  gap_iff check_62f02681b3e1_36 e
example : tests check_62f02681b3e1_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第二十二条（节选）　社会保险行政部门、财政部门、审计机关、税务机关应当建立健全社会保险基金现场监督制度，
建立与健全事项
-/
def check_c4ffbea6240c_22 : Rule := ⟨.both, "社会保险行政部门、财政部门、审计机关、税务机关", "社会保险基金现场监督制度"⟩
theorem rule_c4ffbea6240c_22 (e : Evidence) :
    review check_c4ffbea6240c_22 e = .missing ↔ gap check_c4ffbea6240c_22 e :=
  gap_iff check_c4ffbea6240c_22 e
example : tests check_c4ffbea6240c_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第三十七条（节选）　社会保险行政部门、税务机关应当建立健全社会保险信用档案制度。
建立与健全事项
-/
def check_c4ffbea6240c_37 : Rule := ⟨.both, "社会保险行政部门、税务机关", "社会保险信用档案制度"⟩
theorem rule_c4ffbea6240c_37 (e : Evidence) :
    review check_c4ffbea6240c_37 e = .missing ↔ gap check_c4ffbea6240c_37 e :=
  gap_iff check_c4ffbea6240c_37 e
example : tests check_c4ffbea6240c_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第六十条（节选）　社会信用综合管理部门、行业领域信用管理部门、公共信用信息工作机构以及信用服务机构、行业协会商会等，应当建立健全异议处理、信用修复、投诉举报、责任追究等制度，
建立与健全事项
-/
def check_1e7b9c7ee0a1_60 : Rule := ⟨.both, "社会信用综合管理部门、行业领域信用管理部门、公共信用信息工作机构以及信用服务机构、行业协会商会等，", "异议处理、信用修复、投诉举报、责任追究等制度"⟩
theorem rule_1e7b9c7ee0a1_60 (e : Evidence) :
    review check_1e7b9c7ee0a1_60 e = .missing ↔ gap check_1e7b9c7ee0a1_60 e :=
  gap_iff check_1e7b9c7ee0a1_60 e
example : tests check_1e7b9c7ee0a1_60 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第九条（节选）　各机关、部门和社会团体应当建立以法定代表人为主要责任人的社会治安综合治理工作责任制。
建立或设立事项
-/
def check_04dab6aed38c_9 : Rule := ⟨.establish, "各机关、部门和社会团体", "以法定代表人为主要责任人的社会治安综合治理工作责任制"⟩
theorem rule_04dab6aed38c_9 (e : Evidence) :
    review check_04dab6aed38c_9 e = .missing ↔ gap check_04dab6aed38c_9 e :=
  gap_iff check_04dab6aed38c_9 e
example : tests check_04dab6aed38c_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第八条（节选）　文化、新闻出版广电主管部门应当将社会科学普及纳入公共文化服务内容，
纳入或列入事项
-/
def check_7c737ddaa256_8 : Rule := ⟨.includeIn "公共文化服务内容", "文化、新闻出版广电主管部门", "社会科学普及"⟩
theorem rule_7c737ddaa256_8 (e : Evidence) :
    review check_7c737ddaa256_8 e = .missing ↔ gap check_7c737ddaa256_8 e :=
  gap_iff check_7c737ddaa256_8 e
example : tests check_7c737ddaa256_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十八条（节选）　学校及其他教育机构应当把科普教育纳入教学计划；
纳入或列入事项
-/
def check_612dcd9a0340_18 : Rule := ⟨.includeIn "教学计划", "学校及其他教育机构", "科普教育"⟩
theorem rule_612dcd9a0340_18 (e : Evidence) :
    review check_612dcd9a0340_18 e = .missing ↔ gap check_612dcd9a0340_18 e :=
  gap_iff check_612dcd9a0340_18 e
example : tests check_612dcd9a0340_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第八十条（节选）　科学技术研究开发机构、高等学校、企业事业单位等是科研作风学风建设的责任主体，应当完善学术民主机制，
健全或完善事项
-/
def check_1ee820d50066_80 : Rule := ⟨.improve, "科学技术研究开发机构、高等学校、企业事业单位等是科研作风学风建设的责任主体，", "学术民主机制"⟩
theorem rule_1ee820d50066_80 (e : Evidence) :
    review check_1ee820d50066_80 e = .missing ↔ gap check_1ee820d50066_80 e :=
  gap_iff check_1ee820d50066_80 e
example : tests check_1ee820d50066_80 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第三十五条（节选）　民政部门、卫生健康部门应当建立精神障碍康复转介机制，
建立或设立事项
-/
def check_ac36e71ba5c1_35 : Rule := ⟨.establish, "民政部门、卫生健康部门", "精神障碍康复转介机制"⟩
theorem rule_ac36e71ba5c1_35 (e : Evidence) :
    review check_ac36e71ba5c1_35 e = .missing ↔ gap check_ac36e71ba5c1_35 e :=
  gap_iff check_ac36e71ba5c1_35 e
example : tests check_ac36e71ba5c1_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十七条（节选）　县级以上地方红十字会应当建立红十字应急救护培训体系，
建立或设立事项
-/
def check_b65dfe32da79_17 : Rule := ⟨.establish, "县级以上地方红十字会", "红十字应急救护培训体系"⟩
theorem rule_b65dfe32da79_17 (e : Evidence) :
    review check_b65dfe32da79_17 e = .missing ↔ gap check_b65dfe32da79_17 e :=
  gap_iff check_b65dfe32da79_17 e
example : tests check_b65dfe32da79_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第四十七条（节选）　县级以上地方红十字会应当健全监督制度，
健全或完善事项
-/
def check_b65dfe32da79_47 : Rule := ⟨.improve, "县级以上地方红十字会", "监督制度"⟩
theorem rule_b65dfe32da79_47 (e : Evidence) :
    review check_b65dfe32da79_47 e = .missing ↔ gap check_b65dfe32da79_47 e :=
  gap_iff check_b65dfe32da79_47 e
example : tests check_b65dfe32da79_47 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第四十八条（节选）　县级以上地方红十字会应当建立财务管理、内部控制和监督检查等制度，
建立或设立事项
-/
def check_b65dfe32da79_48 : Rule := ⟨.establish, "县级以上地方红十字会", "财务管理、内部控制和监督检查等制度"⟩
theorem rule_b65dfe32da79_48 (e : Evidence) :
    review check_b65dfe32da79_48 e = .missing ↔ gap check_b65dfe32da79_48 e :=
  gap_iff check_b65dfe32da79_48 e
example : tests check_b65dfe32da79_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五十一条（节选）　县级以上地方红十字会应当建立健全信息公开制度，
建立与健全事项
-/
def check_b65dfe32da79_51 : Rule := ⟨.both, "县级以上地方红十字会", "信息公开制度"⟩
theorem rule_b65dfe32da79_51 (e : Evidence) :
    review check_b65dfe32da79_51 e = .missing ↔ gap check_b65dfe32da79_51 e :=
  gap_iff check_b65dfe32da79_51 e
example : tests check_b65dfe32da79_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第五十一条（节选）　鼓励企业和相关机构开展绿色建筑咨询服务，省建设主管部门应当建立绿色建筑咨询服务的评价和监督管理机制。
建立或设立事项
-/
def check_8714c60de370_51 : Rule := ⟨.establish, "鼓励企业和相关机构开展绿色建筑咨询服务，省建设主管部门", "绿色建筑咨询服务的评价和监督管理机制"⟩
theorem rule_8714c60de370_51 (e : Evidence) :
    review check_8714c60de370_51 e = .missing ↔ gap check_8714c60de370_51 e :=
  gap_iff check_8714c60de370_51 e
example : tests check_8714c60de370_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第三十九条（节选）　教育、人力资源社会保障等部门应当建立校企合作考核评价制度，
建立或设立事项
-/
def check_0b90049f13c7_39 : Rule := ⟨.establish, "教育、人力资源社会保障等部门", "校企合作考核评价制度"⟩
theorem rule_0b90049f13c7_39 (e : Evidence) :
    review check_0b90049f13c7_39 e = .missing ↔ gap check_0b90049f13c7_39 e :=
  gap_iff check_0b90049f13c7_39 e
example : tests check_0b90049f13c7_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第二十六条（节选）　行业协会应当建立健全独立的财务管理和监督制度，
建立与健全事项
-/
def check_13a0435d95ff_26 : Rule := ⟨.both, "行业协会", "独立的财务管理和监督制度"⟩
theorem rule_13a0435d95ff_26 (e : Evidence) :
    review check_13a0435d95ff_26 e = .missing ↔ gap check_13a0435d95ff_26 e :=
  gap_iff check_13a0435d95ff_26 e
example : tests check_13a0435d95ff_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十九条（节选）　开展专项监督应当编制年度监督计划，
编制文件
-/
def check_4f7a9ca15ba2_19 : Rule := ⟨.compile, "开展专项监督", "年度监督计划"⟩
theorem rule_4f7a9ca15ba2_19 (e : Evidence) :
    review check_4f7a9ca15ba2_19 e = .missing ↔ gap check_4f7a9ca15ba2_19 e :=
  gap_iff check_4f7a9ca15ba2_19 e
example : tests check_4f7a9ca15ba2_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第五条（节选）　省人民政府、沿线地区县级以上地方人民政府应当将通榆河水污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0da37261e464_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府、沿线地区县级以上地方人民政府", "通榆河水污染防治工作"⟩
theorem rule_0da37261e464_5 (e : Evidence) :
    review check_0da37261e464_5 e = .missing ↔ gap check_0da37261e464_5 e :=
  gap_iff check_0da37261e464_5 e
example : tests check_0da37261e464_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第七条（节选）　学校应当将道路交通安全教育纳入法治教育的内容，
纳入或列入事项
-/
def check_ea992f929534_7 : Rule := ⟨.includeIn "法治教育的内容", "学校", "道路交通安全教育"⟩
theorem rule_ea992f929534_7 (e : Evidence) :
    review check_ea992f929534_7 e = .missing ↔ gap check_ea992f929534_7 e :=
  gap_iff check_ea992f929534_7 e
example : tests check_ea992f929534_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第六十二条（节选）　交通运输、公安、文化和旅游、应急管理、市场监管等有关部门应当建立健全道路运输安全生产管理、考核通报、联合约谈、协同监管等机制，
建立与健全事项
-/
def check_11c787d5efb1_62 : Rule := ⟨.both, "交通运输、公安、文化和旅游、应急管理、市场监管等有关部门", "道路运输安全生产管理、考核通报、联合约谈、协同监管等机制"⟩
theorem rule_11c787d5efb1_62 (e : Evidence) :
    review check_11c787d5efb1_62 e = .missing ↔ gap check_11c787d5efb1_62 e :=
  gap_iff check_11c787d5efb1_62 e
example : tests check_11c787d5efb1_62 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十四条（节选）　经营快递业务的企业应当建立快递运单实物及电子数据档案管理制度，
建立或设立事项
-/
def check_9bfbcb0f3f29_44 : Rule := ⟨.establish, "经营快递业务的企业", "快递运单实物及电子数据档案管理制度"⟩
theorem rule_9bfbcb0f3f29_44 (e : Evidence) :
    review check_9bfbcb0f3f29_44 e = .missing ↔ gap check_9bfbcb0f3f29_44 e :=
  gap_iff check_9bfbcb0f3f29_44 e
example : tests check_9bfbcb0f3f29_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十九条（节选）　县级以上地方人民政府野生动物保护主管部门和市场监督管理部门，应当建立野生动物经营利用监督检查制度，
建立或设立事项
-/
def check_cb938474e9d3_29 : Rule := ⟨.establish, "县级以上地方人民政府野生动物保护主管部门和市场监督管理部门，", "野生动物经营利用监督检查制度"⟩
theorem rule_cb938474e9d3_29 (e : Evidence) :
    review check_cb938474e9d3_29 e = .missing ↔ gap check_cb938474e9d3_29 e :=
  gap_iff check_cb938474e9d3_29 e
example : tests check_cb938474e9d3_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第五条（节选）　省人民政府和沿江地区各级人民政府应当将长江水污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d9f6219c5c9a_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府和沿江地区各级人民政府", "长江水污染防治工作"⟩
theorem rule_d9f6219c5c9a_5 (e : Evidence) :
    review check_d9f6219c5c9a_5 e = .missing ↔ gap check_d9f6219c5c9a_5 e :=
  gap_iff check_d9f6219c5c9a_5 e
example : tests check_d9f6219c5c9a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第十三条（节选）　船舶洗舱站应当建立健全洗舱安全与污染防治管理制度，
建立与健全事项
-/
def check_f7c43b52ef60_13 : Rule := ⟨.both, "船舶洗舱站", "洗舱安全与污染防治管理制度"⟩
theorem rule_f7c43b52ef60_13 (e : Evidence) :
    review check_f7c43b52ef60_13 e = .missing ↔ gap check_f7c43b52ef60_13 e :=
  gap_iff check_f7c43b52ef60_13 e
example : tests check_f7c43b52ef60_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第五十四条（节选）　沿江设区的市、县（市、区）人民政府应当建立跨行政区域船舶污染防治协作机制，
建立或设立事项
-/
def check_f7c43b52ef60_54 : Rule := ⟨.establish, "沿江设区的市、县（市、区）人民政府", "跨行政区域船舶污染防治协作机制"⟩
theorem rule_f7c43b52ef60_54 (e : Evidence) :
    review check_f7c43b52ef60_54 e = .missing ↔ gap check_f7c43b52ef60_54 e :=
  gap_iff check_f7c43b52ef60_54 e
example : tests check_f7c43b52ef60_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第九条（节选）　沿江、沿海地区的设区的市、县人民政府，应当把防御风暴潮纳入本地区的防洪规划。
纳入或列入事项
-/
def check_3744af96fb70_9 : Rule := ⟨.includeIn "本地区的防洪规划", "沿江、沿海地区的设区的市、县人民政府，", "防御风暴潮"⟩
theorem rule_3744af96fb70_9 (e : Evidence) :
    review check_3744af96fb70_9 e = .missing ↔ gap check_3744af96fb70_9 e :=
  gap_iff check_3744af96fb70_9 e
example : tests check_3744af96fb70_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第四条（节选）　县级以上地方人民政府应当将防震减灾工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_63d1cbdae674_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "县级以上地方人民政府", "防震减灾工作"⟩
theorem rule_63d1cbdae674_4 (e : Evidence) :
    review check_63d1cbdae674_4 e = .missing ↔ gap check_63d1cbdae674_4 e :=
  gap_iff check_63d1cbdae674_4 e
example : tests check_63d1cbdae674_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第三十四条（节选）　全省应当建立健全地震应急预案体系。
建立与健全事项
-/
def check_63d1cbdae674_34 : Rule := ⟨.both, "全省", "地震应急预案体系"⟩
theorem rule_63d1cbdae674_34 (e : Evidence) :
    review check_63d1cbdae674_34 e = .missing ↔ gap check_63d1cbdae674_34 e :=
  gap_iff check_63d1cbdae674_34 e
example : tests check_63d1cbdae674_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第六条（节选）　推进集体协商工作，应当建立健全党委领导、政府负责、社会协同、职工和用人单位共同参与的工作机制。
建立与健全事项
-/
def check_7456336c1af2_6 : Rule := ⟨.both, "推进集体协商工作，", "党委领导、政府负责、社会协同、职工和用人单位共同参与的工作机制"⟩
theorem rule_7456336c1af2_6 (e : Evidence) :
    review check_7456336c1af2_6 e = .missing ↔ gap check_7456336c1af2_6 e :=
  gap_iff check_7456336c1af2_6 e
example : tests check_7456336c1af2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四十八条（节选）　县级以上地方总工会应当建立集体协商指导员队伍，
建立或设立事项
-/
def check_7456336c1af2_48 : Rule := ⟨.establish, "县级以上地方总工会", "集体协商指导员队伍"⟩
theorem rule_7456336c1af2_48 (e : Evidence) :
    review check_7456336c1af2_48 e = .missing ↔ gap check_7456336c1af2_48 e :=
  gap_iff check_7456336c1af2_48 e
example : tests check_7456336c1af2_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第三十三条（节选）　执收单位和代理银行应当建立健全非税收入的内部财务、审计、管理制度，
建立与健全事项
-/
def check_77baf3d05e85_33 : Rule := ⟨.both, "执收单位和代理银行", "非税收入的内部财务、审计、管理制度"⟩
theorem rule_77baf3d05e85_33 (e : Evidence) :
    review check_77baf3d05e85_33 e = .missing ↔ gap check_77baf3d05e85_33 e :=
  gap_iff check_77baf3d05e85_33 e
example : tests check_77baf3d05e85_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第五条（节选）　省、设区的市、县（市、区）应当建立健全预防化解矛盾纠纷工作推进机制，
建立与健全事项
-/
def check_bfddedf5b047_5 : Rule := ⟨.both, "省、设区的市、县（市、区）", "预防化解矛盾纠纷工作推进机制"⟩
theorem rule_bfddedf5b047_5 (e : Evidence) :
    review check_bfddedf5b047_5 e = .missing ↔ gap check_bfddedf5b047_5 e :=
  gap_iff check_bfddedf5b047_5 e
example : tests check_bfddedf5b047_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第七条（节选）　省、设区的市、县（市、区）应当建立健全预防未成年人犯罪工作推进机制，
建立与健全事项
-/
def check_e484e80ff537_7 : Rule := ⟨.both, "省、设区的市、县（市、区）", "预防未成年人犯罪工作推进机制"⟩
theorem rule_e484e80ff537_7 (e : Evidence) :
    review check_e484e80ff537_7 e = .missing ↔ gap check_e484e80ff537_7 e :=
  gap_iff check_e484e80ff537_7 e
example : tests check_e484e80ff537_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第十二条（节选）　教育部门应当将预防犯罪教育的工作效果纳入学校年度考核内容。
纳入或列入事项
-/
def check_e484e80ff537_12 : Rule := ⟨.includeIn "学校年度考核内容", "教育部门", "预防犯罪教育的工作效果"⟩
theorem rule_e484e80ff537_12 (e : Evidence) :
    review check_e484e80ff537_12 e = .missing ↔ gap check_e484e80ff537_12 e :=
  gap_iff check_e484e80ff537_12 e
example : tests check_e484e80ff537_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四十八条（节选）　高速交警机构、省高速公路管理机构、高速公路经营管理单位应当制定雨、雪、雾、冰冻等恶劣天气、突发事件等影响道路通行时的处置预案，
制定文件
-/
def check_c88e4faede7c_48 : Rule := ⟨.formulate, "高速交警机构、省高速公路管理机构、高速公路经营管理单位", "雨、雪、雾、冰冻等恶劣天气、突发事件等影响道路通行时的处置预案"⟩
theorem rule_c88e4faede7c_48 (e : Evidence) :
    review check_c88e4faede7c_48 e = .missing ↔ gap check_c88e4faede7c_48 e :=
  gap_iff check_c88e4faede7c_48 e
example : tests check_c88e4faede7c_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第七条（节选）　消防救援、公安、卫生健康等部门和机构应当建立高速公路交通救援救治联动机制，
建立或设立事项
-/
def check_aef4f1b806b2_7 : Rule := ⟨.establish, "消防救援、公安、卫生健康等部门和机构", "高速公路交通救援救治联动机制"⟩
theorem rule_aef4f1b806b2_7 (e : Evidence) :
    review check_aef4f1b806b2_7 e = .missing ↔ gap check_aef4f1b806b2_7 e :=
  gap_iff check_aef4f1b806b2_7 e
example : tests check_aef4f1b806b2_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第四条（节选）　示范区所在地设区的市人民政府以及国家高新区管理机构应当建立健全相应的领导和工作推进机制，
建立与健全事项
-/
def check_b469cd6bb122_4 : Rule := ⟨.both, "示范区所在地设区的市人民政府以及国家高新区管理机构", "相应的领导和工作推进机制"⟩
theorem rule_b469cd6bb122_4 (e : Evidence) :
    review check_b469cd6bb122_4 e = .missing ↔ gap check_b469cd6bb122_4 e :=
  gap_iff check_b469cd6bb122_4 e
example : tests check_b469cd6bb122_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
