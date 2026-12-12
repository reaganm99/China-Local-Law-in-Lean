import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第八条（节选）　自贸试验区内国家机关、企业事业单位和其他组织等应当依照有关规定，真实、准确、完整、及时地提供统计所需的资料。
遵照依据核对
-/
def check_d2f6b02d9abf_8 : Rule := ⟨"自贸试验区内国家机关、企业事业单位和其他组织等", .source, "依照", "有关规定", "真实、准确、完整、及时地提供统计所需的资料"⟩
theorem rule_d2f6b02d9abf_8 (e : Evidence) :
    review check_d2f6b02d9abf_8 e = .met ↔ fulfilled check_d2f6b02d9abf_8 e :=
  met_iff check_d2f6b02d9abf_8 e
example : tests check_d2f6b02d9abf_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府应当根据中小学校、幼儿园布局专项规划和详细规划，有计划地建设中小学校、幼儿园，
遵照依据核对
-/
def check_a8312104dc2c_12 : Rule := ⟨"设区的市、县（市、区）人民政府", .source, "根据", "中小学校、幼儿园布局专项规划和详细规划", "有计划地建设中小学校、幼儿园"⟩
theorem rule_a8312104dc2c_12 (e : Evidence) :
    review check_a8312104dc2c_12 e = .met ↔ fulfilled check_a8312104dc2c_12 e :=
  met_iff check_a8312104dc2c_12 e
example : tests check_a8312104dc2c_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第七条（节选）　乡道、村道规划应当依据国民经济和社会发展规划，符合土地利用总体规划，
遵照依据核对
-/
def check_d40ee9839b61_7 : Rule := ⟨"乡道、村道规划", .source, "依据", "国民经济和社会发展规划", "符合土地利用总体规划"⟩
theorem rule_d40ee9839b61_7 (e : Evidence) :
    review check_d40ee9839b61_7 e = .met ↔ fulfilled check_d40ee9839b61_7 e :=
  met_iff check_d40ee9839b61_7 e
example : tests check_d40ee9839b61_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第十六条（节选）　县级人民政府、乡级人民政府和村民委员会应当采取多种方式，分别将乡村公路建设、养护资金年度使用情况向社会公开。
明示途径核对
-/
def check_d40ee9839b61_16 : Rule := ⟨"县级人民政府、乡级人民政府和村民委员会", .means, "采取", "多种方式", "分别将乡村公路建设、养护资金年度使用情况向社会公开"⟩
theorem rule_d40ee9839b61_16 (e : Evidence) :
    review check_d40ee9839b61_16 e = .met ↔ fulfilled check_d40ee9839b61_16 e :=
  met_iff check_d40ee9839b61_16 e
example : tests check_d40ee9839b61_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第二十二条（节选）　乡镇财政机构应当按照预算，审查用款计划，
遵照依据核对
-/
def check_a3165bd450e6_22 : Rule := ⟨"乡镇财政机构", .source, "按照", "预算", "审查用款计划"⟩
theorem rule_a3165bd450e6_22 (e : Evidence) :
    review check_a3165bd450e6_22 e = .met ↔ fulfilled check_a3165bd450e6_22 e :=
  met_iff check_a3165bd450e6_22 e
example : tests check_a3165bd450e6_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二十一条（节选）　国家机关、社会团体、企业事业单位应当结合实际，为本单位人员开展全民健身活动配置必要的体育设施。
结合情形核对
-/
def check_b53a8b4113ec_21 : Rule := ⟨"国家机关、社会团体、企业事业单位", .circumstance, "结合", "实际", "为本单位人员开展全民健身活动配置必要的体育设施"⟩
theorem rule_b53a8b4113ec_21 (e : Evidence) :
    review check_b53a8b4113ec_21 e = .met ↔ fulfilled check_b53a8b4113ec_21 e :=
  met_iff check_b53a8b4113ec_21 e
example : tests check_b53a8b4113ec_21 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第十一条（节选）　在有地热能、微水能、风能的地区，当地人民政府及其有关部门应当采取扶持措施，试点示范，
明示途径核对
-/
def check_3c4cde2b26c8_11 : Rule := ⟨"在有地热能、微水能、风能的地区，当地人民政府及其有关部门", .means, "采取", "扶持措施", "试点示范"⟩
theorem rule_3c4cde2b26c8_11 (e : Evidence) :
    review check_3c4cde2b26c8_11 e = .met ↔ fulfilled check_3c4cde2b26c8_11 e :=
  met_iff check_3c4cde2b26c8_11 e
example : tests check_3c4cde2b26c8_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第二十二条（节选）　其周边的规划建设应当与宗教活动场所的风格、环境相协调。
协调关系核对
-/
def check_2190882a59d1_22 : Rule := ⟨"其周边的规划建设", .relation, "与", "宗教活动场所的风格、环境", "相协调"⟩
theorem rule_2190882a59d1_22 (e : Evidence) :
    review check_2190882a59d1_22 e = .met ↔ fulfilled check_2190882a59d1_22 e :=
  met_iff check_2190882a59d1_22 e
example : tests check_2190882a59d1_22 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第二十三条（节选）　在南岳衡山风景名胜区内进行建设活动，施工单位应当采取有效措施保护施工现场周围的景物、植被、水体和地貌，
明示途径核对
-/
def check_2190882a59d1_23 : Rule := ⟨"在南岳衡山风景名胜区内进行建设活动，施工单位", .means, "采取", "有效措施", "保护施工现场周围的景物、植被、水体和地貌"⟩
theorem rule_2190882a59d1_23 (e : Evidence) :
    review check_2190882a59d1_23 e = .met ↔ fulfilled check_2190882a59d1_23 e :=
  met_iff check_2190882a59d1_23 e
example : tests check_2190882a59d1_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第二十五条（节选）　南岳区人民政府应当根据规划确定的游览接待容量，
遵照依据核对
-/
def check_2190882a59d1_25 : Rule := ⟨"南岳区人民政府", .source, "根据", "规划", "确定的游览接待容量"⟩
theorem rule_2190882a59d1_25 (e : Evidence) :
    review check_2190882a59d1_25 e = .met ↔ fulfilled check_2190882a59d1_25 e :=
  met_iff check_2190882a59d1_25 e
example : tests check_2190882a59d1_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第二十三条（节选）　在土地利用总体规划制定前已经制定的城市总体规划、村庄和集镇规划的建设用地规模，超过土地利用总体规划确定的建设用地规模的，应当根据土地利用总体规划进行修改。
遵照依据核对
-/
def check_7d17c1adf523_23 : Rule := ⟨"在土地利用总体规划制定前已经制定的城市总体规划、村庄和集镇规划的建设用地规模，超过土地利用总体规划确定的建设用地规模的，", .source, "根据", "土地利用总体规划", "进行修改"⟩
theorem rule_7d17c1adf523_23 (e : Evidence) :
    review check_7d17c1adf523_23 e = .met ↔ fulfilled check_7d17c1adf523_23 e :=
  met_iff check_7d17c1adf523_23 e
example : tests check_7d17c1adf523_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第三十条（节选）　地方金融组织的董事、监事和高级管理人员应当按照国家和本省相关监督管理及岗位职责要求，忠实勤勉尽责，
遵照依据核对
-/
def check_3267d4dc36fb_30 : Rule := ⟨"地方金融组织的董事、监事和高级管理人员", .source, "按照", "国家和本省相关监督管理及岗位职责要求", "忠实勤勉尽责"⟩
theorem rule_3267d4dc36fb_30 (e : Evidence) :
    review check_3267d4dc36fb_30 e = .met ↔ fulfilled check_3267d4dc36fb_30 e :=
  met_iff check_3267d4dc36fb_30 e
example : tests check_3267d4dc36fb_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第十四条（节选）　采矿权人在采矿过程中应当依据矿山地质环境综合防治方案，对造成的地质灾害、土地损毁、地下含水层和地形地貌景观破坏等问题完成恢复治理。
遵照依据核对
-/
def check_d18d4c4b1a83_14 : Rule := ⟨"采矿权人在采矿过程中", .source, "依据", "矿山地质环境综合防治方案", "对造成的地质灾害、土地损毁、地下含水层和地形地貌景观破坏等问题完成恢复治理"⟩
theorem rule_d18d4c4b1a83_14 (e : Evidence) :
    review check_d18d4c4b1a83_14 e = .met ↔ fulfilled check_d18d4c4b1a83_14 e :=
  met_iff check_d18d4c4b1a83_14 e
example : tests check_d18d4c4b1a83_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十一条（节选）　项目法人应当根据移民安置实施进度，将审定的淹没补偿费及时足额缴入对大中型水库有管理权限的同级人民政府财政专户。
遵照依据核对
-/
def check_154248f7cd84_31 : Rule := ⟨"项目法人", .source, "根据", "移民安置实施进度", "将审定的淹没补偿费及时足额缴入对大中型水库有管理权限的同级人民政府财政专户"⟩
theorem rule_154248f7cd84_31 (e : Evidence) :
    review check_154248f7cd84_31 e = .met ↔ fulfilled check_154248f7cd84_31 e :=
  met_iff check_154248f7cd84_31 e
example : tests check_154248f7cd84_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门，应当采取措施，保障教师合法待遇，
明示途径核对
-/
def check_86fa7b368847_28 : Rule := ⟨"县级以上人民政府及其有关部门，", .means, "采取", "措施", "保障教师合法待遇"⟩
theorem rule_86fa7b368847_28 (e : Evidence) :
    review check_86fa7b368847_28 e = .met ↔ fulfilled check_86fa7b368847_28 e :=
  met_iff check_86fa7b368847_28 e
example : tests check_86fa7b368847_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十六条（节选）　经营性收费公路收取的车辆通行费应当按照国家和省的有关规定以及企业章程、合同的约定使用和管理。
遵照依据核对
-/
def check_34628f8b2e6d_26 : Rule := ⟨"经营性收费公路收取的车辆通行费", .source, "按照", "国家和省的有关规定以及企业章程、合同的约定", "使用和管理"⟩
theorem rule_34628f8b2e6d_26 (e : Evidence) :
    review check_34628f8b2e6d_26 e = .met ↔ fulfilled check_34628f8b2e6d_26 e :=
  met_iff check_34628f8b2e6d_26 e
example : tests check_34628f8b2e6d_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第十条（节选）　从事畜禽、水产养殖的单位和个人，应当采取科学的饲养方式，减少养殖废弃物产生量；
明示途径核对
-/
def check_08778ddacb4f_10 : Rule := ⟨"从事畜禽、水产养殖的单位和个人，", .means, "采取", "科学的饲养方式", "减少养殖废弃物产生量"⟩
theorem rule_08778ddacb4f_10 (e : Evidence) :
    review check_08778ddacb4f_10 e = .met ↔ fulfilled check_08778ddacb4f_10 e :=
  met_iff check_08778ddacb4f_10 e
example : tests check_08778ddacb4f_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第十五条（节选）　涉重金属、化工等重点行业企业新建、改建、扩建污水处理池、污水管网等污染防治设施，应当采取可视可监测的技术措施，防止污水渗漏造成土壤和地下水污染。
明示途径核对
-/
def check_08778ddacb4f_15 : Rule := ⟨"涉重金属、化工等重点行业企业新建、改建、扩建污水处理池、污水管网等污染防治设施，", .means, "采取", "可视可监测的技术措施", "防止污水渗漏造成土壤和地下水污染"⟩
theorem rule_08778ddacb4f_15 (e : Evidence) :
    review check_08778ddacb4f_15 e = .met ↔ fulfilled check_08778ddacb4f_15 e :=
  met_iff check_08778ddacb4f_15 e
example : tests check_08778ddacb4f_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第二十二条（节选）　城市、县人民政府应当依据近期建设规划制定规划年度实施计划，报同级人民代表大会常务委员会备案。
遵照依据核对
-/
def check_b1c5fb2e22f5_22 : Rule := ⟨"城市、县人民政府", .source, "依据", "近期建设规划制定规划年度实施计划", "报同级人民代表大会常务委员会备案"⟩
theorem rule_b1c5fb2e22f5_22 (e : Evidence) :
    review check_b1c5fb2e22f5_22 e = .met ↔ fulfilled check_b1c5fb2e22f5_22 e :=
  met_iff check_b1c5fb2e22f5_22 e
example : tests check_b1c5fb2e22f5_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第四条（节选）　广播、电视、报刊、网络等大众传播媒介应当采取多种形式进行就业法律法规和政策宣传，
明示途径核对
-/
def check_af64e3cfc67c_4 : Rule := ⟨"广播、电视、报刊、网络等大众传播媒介", .means, "采取", "多种形式", "进行就业法律法规和政策宣传"⟩
theorem rule_af64e3cfc67c_4 (e : Evidence) :
    review check_af64e3cfc67c_4 e = .met ↔ fulfilled check_af64e3cfc67c_4 e :=
  met_iff check_af64e3cfc67c_4 e
example : tests check_af64e3cfc67c_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第三十八条（节选）　中标人应当按照合同约定履行义务，
遵照依据核对
-/
def check_4067b4996b07_38 : Rule := ⟨"中标人", .source, "按照", "合同约定", "履行义务"⟩
theorem rule_4067b4996b07_38 (e : Evidence) :
    review check_4067b4996b07_38 e = .met ↔ fulfilled check_4067b4996b07_38 e :=
  met_iff check_4067b4996b07_38 e
example : tests check_4067b4996b07_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第十四条（节选）　普通义务教育学校应当按照就近、便利的原则，接收具有普通教育能力的残疾适龄儿童、少年随班就读。
遵照依据核对
-/
def check_8ff6bb81b949_14 : Rule := ⟨"普通义务教育学校", .source, "按照", "就近、便利的原则", "接收具有普通教育能力的残疾适龄儿童、少年随班就读"⟩
theorem rule_8ff6bb81b949_14 (e : Evidence) :
    review check_8ff6bb81b949_14 e = .met ↔ fulfilled check_8ff6bb81b949_14 e :=
  met_iff check_8ff6bb81b949_14 e
example : tests check_8ff6bb81b949_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十九条（节选）　县级以上人民政府公开政务信息应当采取信息无障碍措施，方便残疾人获取信息。
明示途径核对
-/
def check_8ff6bb81b949_39 : Rule := ⟨"县级以上人民政府公开政务信息", .means, "采取", "信息无障碍措施", "方便残疾人获取信息"⟩
theorem rule_8ff6bb81b949_39 (e : Evidence) :
    review check_8ff6bb81b949_39 e = .met ↔ fulfilled check_8ff6bb81b949_39 e :=
  met_iff check_8ff6bb81b949_39 e
example : tests check_8ff6bb81b949_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第十三条（节选）　县级以上人民政府教育行政主管部门和有关高等院校、职业技术学校，应当采取措施加强清洁生产知识的教育。
明示途径核对
-/
def check_60933b87521f_13 : Rule := ⟨"县级以上人民政府教育行政主管部门和有关高等院校、职业技术学校，", .means, "采取", "措施", "加强清洁生产知识的教育"⟩
theorem rule_60933b87521f_13 (e : Evidence) :
    review check_60933b87521f_13 e = .met ↔ fulfilled check_60933b87521f_13 e :=
  met_iff check_60933b87521f_13 e
example : tests check_60933b87521f_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第三十三条（节选）　突发事件发生后，负责组织处置突发事件的人民政府应当根据突发事件的类别，立即依法采取相应措施，
遵照依据核对
-/
def check_29affa43c86a_33 : Rule := ⟨"突发事件发生后，负责组织处置突发事件的人民政府", .source, "根据", "突发事件的类别", "立即依法采取相应措施"⟩
theorem rule_29affa43c86a_33 (e : Evidence) :
    review check_29affa43c86a_33 e = .met ↔ fulfilled check_29affa43c86a_33 e :=
  met_iff check_29affa43c86a_33 e
example : tests check_29affa43c86a_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十四条（节选）　勘察设计业务的发包与承包，双方应当按照《中华人民共和国合同法》和其他有关法律、法规规定，参照使用国家推荐的示范文本，
遵照依据核对
-/
def check_3a45e4edce13_24 : Rule := ⟨"勘察设计业务的发包与承包，双方", .source, "按照", "《中华人民共和国合同法》和其他有关法律、法规规定", "参照使用国家推荐的示范文本"⟩
theorem rule_3a45e4edce13_24 (e : Evidence) :
    review check_3a45e4edce13_24 e = .met ↔ fulfilled check_3a45e4edce13_24 e :=
  met_iff check_3a45e4edce13_24 e
example : tests check_3a45e4edce13_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第六条（节选）　宣传、教育、文化等部门应当采取多种形式进行国防教育、爱国主义教育，
明示途径核对
-/
def check_aee67845f267_6 : Rule := ⟨"宣传、教育、文化等部门", .means, "采取", "多种形式", "进行国防教育、爱国主义教育"⟩
theorem rule_aee67845f267_6 (e : Evidence) :
    review check_aee67845f267_6 e = .met ↔ fulfilled check_aee67845f267_6 e :=
  met_iff check_aee67845f267_6 e
example : tests check_aee67845f267_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第十条（节选）　各类非居住区停车场所应当按照省有关规定，对持有本人残疾人证、驾驶证和车辆行驶证的残疾人驾驶的本人专用车辆免收机动车停放服务费。
遵照依据核对
-/
def check_16f71831bde0_10 : Rule := ⟨"各类非居住区停车场所", .source, "按照", "省有关规定", "对持有本人残疾人证、驾驶证和车辆行驶证的残疾人驾驶的本人专用车辆免收机动车停放服务费"⟩
theorem rule_16f71831bde0_10 (e : Evidence) :
    review check_16f71831bde0_10 e = .met ↔ fulfilled check_16f71831bde0_10 e :=
  met_iff check_16f71831bde0_10 e
example : tests check_16f71831bde0_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第十七条（节选）　采伐森林、林木应当采用合理的采伐方式，防止水土流失。
明示途径核对
-/
def check_fd04f3864540_17 : Rule := ⟨"采伐森林、林木", .means, "采用", "合理的采伐方式", "防止水土流失"⟩
theorem rule_fd04f3864540_17 (e : Evidence) :
    review check_fd04f3864540_17 e = .met ↔ fulfilled check_fd04f3864540_17 e :=
  met_iff check_fd04f3864540_17 e
example : tests check_fd04f3864540_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第三条（节选）　民族自治地方的人民政府应当结合本行政区域的实际，围绕实行科教兴州、兴县和推动科学技术进步的战略，
结合情形核对
-/
def check_704c6151e89b_3 : Rule := ⟨"民族自治地方的人民政府", .circumstance, "结合", "本行政区域的实际", "围绕实行科教兴州、兴县和推动科学技术进步的战略"⟩
theorem rule_704c6151e89b_3 (e : Evidence) :
    review check_704c6151e89b_3 e = .met ↔ fulfilled check_704c6151e89b_3 e :=
  met_iff check_704c6151e89b_3 e
example : tests check_704c6151e89b_3 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第八条（节选）　机场所在地县级以上人民政府应当采取措施保障机场用电、用水、用气和交通、通讯等畅通。
明示途径核对
-/
def check_98fe292538e0_8 : Rule := ⟨"机场所在地县级以上人民政府", .means, "采取", "措施", "保障机场用电、用水、用气和交通、通讯等畅通"⟩
theorem rule_98fe292538e0_8 (e : Evidence) :
    review check_98fe292538e0_8 e = .met ↔ fulfilled check_98fe292538e0_8 e :=
  met_iff check_98fe292538e0_8 e
example : tests check_98fe292538e0_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第十六条（节选）　广播、电视、报纸、电信等媒体应当根据气象灾害防御的要求，采用高频插播、滚动字幕、加开视频窗口、手机短信等方式及时无偿播发、刊登暴雨（雪）、冰冻、台风等气象灾害红色预警信息和雷电、大风、龙卷风、冰雹等突发性气象灾害预警信息及有关防御知识。
遵照依据核对
-/
def check_079f02ecaa64_16 : Rule := ⟨"广播、电视、报纸、电信等媒体", .source, "根据", "气象灾害防御的要求", "采用高频插播、滚动字幕、加开视频窗口、手机短信等方式及时无偿播发、刊登暴雨（雪）、冰冻、台风等气象灾害红色预警信息和雷电、大风、龙卷风、冰雹等突发性气象灾害预警信息及有关防御知识"⟩
theorem rule_079f02ecaa64_16 (e : Evidence) :
    review check_079f02ecaa64_16 e = .met ↔ fulfilled check_079f02ecaa64_16 e :=
  met_iff check_079f02ecaa64_16 e
example : tests check_079f02ecaa64_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第五条（节选）　水文事业发展规划应当与国土空间规划、水利发展规划等相衔接。
衔接关系核对
-/
def check_989158f71ca5_5 : Rule := ⟨"水文事业发展规划", .relation, "与", "国土空间规划、水利发展规划等", "相衔接"⟩
theorem rule_989158f71ca5_5 (e : Evidence) :
    review check_989158f71ca5_5 e = .met ↔ fulfilled check_989158f71ca5_5 e :=
  met_iff check_989158f71ca5_5 e
example : tests check_989158f71ca5_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第九条（节选）　河道采砂规划应当依据国土空间总体规划制定，
遵照依据核对
-/
def check_21f949f58c39_9 : Rule := ⟨"河道采砂规划", .source, "依据", "国土空间总体规划", "制定"⟩
theorem rule_21f949f58c39_9 (e : Evidence) :
    review check_21f949f58c39_9 e = .met ↔ fulfilled check_21f949f58c39_9 e :=
  met_iff check_21f949f58c39_9 e
example : tests check_21f949f58c39_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十六条（节选）　省、洞庭湖区设区的市和县（市、区）人民政府应当采取措施，定期组织江河、湖泊和干渠清淤，
明示途径核对
-/
def check_ef5783cf724e_16 : Rule := ⟨"省、洞庭湖区设区的市和县（市、区）人民政府", .means, "采取", "措施", "定期组织江河、湖泊和干渠清淤"⟩
theorem rule_ef5783cf724e_16 (e : Evidence) :
    review check_ef5783cf724e_16 e = .met ↔ fulfilled check_ef5783cf724e_16 e :=
  met_iff check_ef5783cf724e_16 e
example : tests check_ef5783cf724e_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第十条（节选）　省人民政府自然资源主管部门应当按照省、市、县统筹的原则，加强对基础测绘重大项目的统筹协调和部署。
遵照依据核对
-/
def check_9f50402cc913_10 : Rule := ⟨"省人民政府自然资源主管部门", .source, "按照", "省、市、县统筹的原则", "加强对基础测绘重大项目的统筹协调和部署"⟩
theorem rule_9f50402cc913_10 (e : Evidence) :
    review check_9f50402cc913_10 e = .met ↔ fulfilled check_9f50402cc913_10 e :=
  met_iff check_9f50402cc913_10 e
example : tests check_9f50402cc913_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第六十七条（节选）　因开发利用水资源对河段造成影响的，应当采取措施，保护和修复水生生态系统。
明示途径核对
-/
def check_e44140fc931c_67 : Rule := ⟨"因开发利用水资源对河段造成影响的，", .means, "采取", "措施", "保护和修复水生生态系统"⟩
theorem rule_e44140fc931c_67 (e : Evidence) :
    review check_e44140fc931c_67 e = .met ↔ fulfilled check_e44140fc931c_67 e :=
  met_iff check_e44140fc931c_67 e
example : tests check_e44140fc931c_67 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第二十五条（节选）　在业主大会选聘物业服务企业之前，建设单位应当按照国家和省有关规定选聘前期物业服务企业，
遵照依据核对
-/
def check_f6cb45b649f8_25 : Rule := ⟨"在业主大会选聘物业服务企业之前，建设单位", .source, "按照", "国家和省有关规定", "选聘前期物业服务企业"⟩
theorem rule_f6cb45b649f8_25 (e : Evidence) :
    review check_f6cb45b649f8_25 e = .met ↔ fulfilled check_f6cb45b649f8_25 e :=
  met_iff check_f6cb45b649f8_25 e
example : tests check_f6cb45b649f8_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第二十六条（节选）　对暂时不能利用的矿石和暂时不能综合回收的共生、伴生矿产应当采取有效的保护措施，防止资源损失、破坏。
明示途径核对
-/
def check_f909db27834b_26 : Rule := ⟨"对暂时不能利用的矿石和暂时不能综合回收的共生、伴生矿产", .means, "采取", "有效的保护措施", "防止资源损失、破坏"⟩
theorem rule_f909db27834b_26 (e : Evidence) :
    review check_f909db27834b_26 e = .met ↔ fulfilled check_f909db27834b_26 e :=
  met_iff check_f909db27834b_26 e
example : tests check_f909db27834b_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第七条（节选）　工会、共青团、妇联等社会团体和学术组织应当根据自身特点开展各项科普活动。
遵照依据核对
-/
def check_b78ca03ad620_7 : Rule := ⟨"工会、共青团、妇联等社会团体和学术组织", .source, "根据", "自身特点", "开展各项科普活动"⟩
theorem rule_b78ca03ad620_7 (e : Evidence) :
    review check_b78ca03ad620_7 e = .met ↔ fulfilled check_b78ca03ad620_7 e :=
  met_iff check_b78ca03ad620_7 e
example : tests check_b78ca03ad620_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第二十一条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当根据国家有关规定，将防范和惩治统计造假、弄虚作假纳入依法行政、依法履职责任范围，
遵照依据核对
-/
def check_e7735d7e2f8d_21 : Rule := ⟨"各级人民政府、县级以上人民政府统计机构和有关部门", .source, "根据", "国家有关规定", "将防范和惩治统计造假、弄虚作假纳入依法行政、依法履职责任范围"⟩
theorem rule_e7735d7e2f8d_21 (e : Evidence) :
    review check_e7735d7e2f8d_21 e = .met ↔ fulfilled check_e7735d7e2f8d_21 e :=
  met_iff check_e7735d7e2f8d_21 e
example : tests check_e7735d7e2f8d_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第三条（节选）　国土空间规划确定的城镇开发边界范围内新建民用建筑，应当按照基本级以上标准建设。
遵照依据核对
-/
def check_373c4c22b665_3 : Rule := ⟨"国土空间规划确定的城镇开发边界范围内新建民用建筑，", .source, "按照", "基本级以上标准", "建设"⟩
theorem rule_373c4c22b665_3 (e : Evidence) :
    review check_373c4c22b665_3 e = .met ↔ fulfilled check_373c4c22b665_3 e :=
  met_iff check_373c4c22b665_3 e
example : tests check_373c4c22b665_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第十一条（节选）　通用机场的功能定位、建设规模和标准应当与当地经济社会发展水平和通航服务需求相适应，
适应关系核对
-/
def check_32d2c9be3bea_11 : Rule := ⟨"通用机场的功能定位、建设规模和标准", .relation, "与", "当地经济社会发展水平和通航服务需求", "相适应"⟩
theorem rule_32d2c9be3bea_11 (e : Evidence) :
    review check_32d2c9be3bea_11 e = .met ↔ fulfilled check_32d2c9be3bea_11 e :=
  met_iff check_32d2c9be3bea_11 e
example : tests check_32d2c9be3bea_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第十三条（节选）　铁路运输企业应当采取信息化手段，对铁路桥梁、铁路隧道、道路铁路并行路段、立交设施、道口等铁路沿线交通事故易发路段进行监控，
明示途径核对
-/
def check_ae299a7a036a_13 : Rule := ⟨"铁路运输企业", .means, "采取", "信息化手段", "对铁路桥梁、铁路隧道、道路铁路并行路段、立交设施、道口等铁路沿线交通事故易发路段进行监控"⟩
theorem rule_ae299a7a036a_13 (e : Evidence) :
    review check_ae299a7a036a_13 e = .met ↔ fulfilled check_ae299a7a036a_13 e :=
  met_iff check_ae299a7a036a_13 e
example : tests check_ae299a7a036a_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第九条（节选）　省人民政府有关部门和长株潭三市人民政府有关部门编制的与自创区建设有关的专项规划，应当与自创区发展规划相衔接。
衔接关系核对
-/
def check_92f6502760a3_9 : Rule := ⟨"省人民政府有关部门和长株潭三市人民政府有关部门编制的与自创区建设有关的专项规划，", .relation, "与", "自创区发展规划", "相衔接"⟩
theorem rule_92f6502760a3_9 (e : Evidence) :
    review check_92f6502760a3_9 e = .met ↔ fulfilled check_92f6502760a3_9 e :=
  met_iff check_92f6502760a3_9 e
example : tests check_92f6502760a3_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第二条（节选）　预算审查监督应当依照法定职责和范围，遵守法定程序，
遵照依据核对
-/
def check_7f6c61f49d03_2 : Rule := ⟨"预算审查监督", .source, "依照", "法定职责和范围", "遵守法定程序"⟩
theorem rule_7f6c61f49d03_2 (e : Evidence) :
    review check_7f6c61f49d03_2 e = .met ↔ fulfilled check_7f6c61f49d03_2 e :=
  met_iff check_7f6c61f49d03_2 e
example : tests check_7f6c61f49d03_2 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十二条（节选）　风景名胜区内的镇、乡、村庄规划应当与风景名胜区规划相协调。
协调关系核对
-/
def check_5c502569772d_12 : Rule := ⟨"风景名胜区内的镇、乡、村庄规划", .relation, "与", "风景名胜区规划", "相协调"⟩
theorem rule_5c502569772d_12 (e : Evidence) :
    review check_5c502569772d_12 e = .met ↔ fulfilled check_5c502569772d_12 e :=
  met_iff check_5c502569772d_12 e
example : tests check_5c502569772d_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第二十八条（节选）　以宗教活动场所为主要游览内容的风景名胜区，其规划、建设应当与宗教活动场所的风格、环境相协调。
协调关系核对
-/
def check_5c502569772d_28 : Rule := ⟨"以宗教活动场所为主要游览内容的风景名胜区，其规划、建设", .relation, "与", "宗教活动场所的风格、环境", "相协调"⟩
theorem rule_5c502569772d_28 (e : Evidence) :
    review check_5c502569772d_28 e = .met ↔ fulfilled check_5c502569772d_28 e :=
  met_iff check_5c502569772d_28 e
example : tests check_5c502569772d_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第八条（节选）　饮用水水源地的确定，应当与水功能区划、水环境功能区划相衔接，
衔接关系核对
-/
def check_f37370784f9c_8 : Rule := ⟨"饮用水水源地的确定，", .relation, "与", "水功能区划、水环境功能区划", "相衔接"⟩
theorem rule_f37370784f9c_8 (e : Evidence) :
    review check_f37370784f9c_8 e = .met ↔ fulfilled check_f37370784f9c_8 e :=
  met_iff check_f37370784f9c_8 e
example : tests check_f37370784f9c_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十一条（节选）　高新技术成果完成单位将其职务成果转化的，应当按照法律、法规、规章的规定，对完成该项成果做出重要贡献的人员给予奖励。
遵照依据核对
-/
def check_416b856e0530_11 : Rule := ⟨"高新技术成果完成单位将其职务成果转化的，", .source, "按照", "法律、法规、规章的规定", "对完成该项成果做出重要贡献的人员给予奖励"⟩
theorem rule_416b856e0530_11 (e : Evidence) :
    review check_416b856e0530_11 e = .met ↔ fulfilled check_416b856e0530_11 e :=
  met_iff check_416b856e0530_11 e
example : tests check_416b856e0530_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
