import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第四十二条（节选）　市、县（市、区）人民政府以及有关部门应当按照国家和省有关规定，对优秀运动员在升学、退役安置、就业招聘等方面给予优待。
遵照依据核对
-/
def check_c7284fbcbe79_42 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", .source, "按照", "国家和省有关规定", "对优秀运动员在升学、退役安置、就业招聘等方面给予优待"⟩
theorem rule_c7284fbcbe79_42 (e : Evidence) :
    review check_c7284fbcbe79_42 e = .met ↔ fulfilled check_c7284fbcbe79_42 e :=
  met_iff check_c7284fbcbe79_42 e
example : tests check_c7284fbcbe79_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第六条（节选）　为使中小学生在学校活动有足够的环境空间，规划和新建学校时，生均占地面积、生均建筑面积必须按国家规定标准执行。
遵照依据核对
-/
def check_4a7065597de8_6 : Rule := ⟨"为使中小学生在学校活动有足够的环境空间，规划和新建学校时，生均占地面积、生均建筑面积", .source, "按", "国家规定标准", "执行"⟩
theorem rule_4a7065597de8_6 (e : Evidence) :
    review check_4a7065597de8_6 e = .met ↔ fulfilled check_4a7065597de8_6 e :=
  met_iff check_4a7065597de8_6 e
example : tests check_4a7065597de8_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十四条（节选）　公园应当根据规划设置游人集散场地和机动车、非机动车停车场点。
遵照依据核对
-/
def check_22daefde6d10_14 : Rule := ⟨"公园", .source, "根据", "规划", "设置游人集散场地和机动车、非机动车停车场点"⟩
theorem rule_22daefde6d10_14 (e : Evidence) :
    review check_22daefde6d10_14 e = .met ↔ fulfilled check_22daefde6d10_14 e :=
  met_iff check_22daefde6d10_14 e
example : tests check_22daefde6d10_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十六条（节选）　公园内的公共厕所、休闲座椅等设施应当按照公园设计规范设置，
遵照依据核对
-/
def check_22daefde6d10_16 : Rule := ⟨"公园内的公共厕所、休闲座椅等设施", .source, "按照", "公园设计", "规范设置"⟩
theorem rule_22daefde6d10_16 (e : Evidence) :
    review check_22daefde6d10_16 e = .met ↔ fulfilled check_22daefde6d10_16 e :=
  met_iff check_22daefde6d10_16 e
example : tests check_22daefde6d10_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第三十条（节选）　市、县（市、区）人民政府应当按照有关规定，对养老机构给予建设和运营等补贴，
遵照依据核对
-/
def check_b05487710c02_30 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "有关规定", "对养老机构给予建设和运营等补贴"⟩
theorem rule_b05487710c02_30 (e : Evidence) :
    review check_b05487710c02_30 e = .met ↔ fulfilled check_b05487710c02_30 e :=
  met_iff check_b05487710c02_30 e
example : tests check_b05487710c02_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十六条（节选）　市、县（市、区）人民政府及其相关部门，乡（镇）人民政府和村级组织，应当采取多种方式，加强对农村自建房法律法规和政策的宣传，
明示途径核对
-/
def check_76cfd516c917_46 : Rule := ⟨"市、县（市、区）人民政府及其相关部门，乡（镇）人民政府和村级组织，", .means, "采取", "多种方式", "加强对农村自建房法律法规和政策的宣传"⟩
theorem rule_76cfd516c917_46 (e : Evidence) :
    review check_76cfd516c917_46 e = .met ↔ fulfilled check_76cfd516c917_46 e :=
  met_iff check_76cfd516c917_46 e
example : tests check_76cfd516c917_46 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第二十九条（节选）　博物馆应当根据自身实际，运用云计算、大数据、人工智能等现代信息技术，
遵照依据核对
-/
def check_d61fdf7a08d0_29 : Rule := ⟨"博物馆", .source, "根据", "自身实际", "运用云计算、大数据、人工智能等现代信息技术"⟩
theorem rule_d61fdf7a08d0_29 (e : Evidence) :
    review check_d61fdf7a08d0_29 e = .met ↔ fulfilled check_d61fdf7a08d0_29 e :=
  met_iff check_d61fdf7a08d0_29 e
example : tests check_d61fdf7a08d0_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第二十四条（节选）　保护规划期限应当与国家、省规定的有关规划期限相一致。
一致关系核对
-/
def check_0484d56bea63_24 : Rule := ⟨"保护规划期限", .relation, "与", "国家、省规定的有关规划期限", "相一致"⟩
theorem rule_0484d56bea63_24 (e : Evidence) :
    review check_0484d56bea63_24 e = .met ↔ fulfilled check_0484d56bea63_24 e :=
  met_iff check_0484d56bea63_24 e
example : tests check_0484d56bea63_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第六条（节选）　如需部分变更，应当按原审批程序，报原批准机关审批。
遵照依据核对
-/
def check_8a78364c442b_6 : Rule := ⟨"如需部分变更，", .source, "按", "原审批程序", "报原批准机关审批"⟩
theorem rule_8a78364c442b_6 (e : Evidence) :
    review check_8a78364c442b_6 e = .met ↔ fulfilled check_8a78364c442b_6 e :=
  met_iff check_8a78364c442b_6 e
example : tests check_8a78364c442b_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当按照政府购买服务指导性目录，研究制定配套政策，
遵照依据核对
-/
def check_d8e921adfebe_42 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "政府购买服务指导性目录", "研究制定配套政策"⟩
theorem rule_d8e921adfebe_42 (e : Evidence) :
    review check_d8e921adfebe_42 e = .met ↔ fulfilled check_d8e921adfebe_42 e :=
  met_iff check_d8e921adfebe_42 e
example : tests check_d8e921adfebe_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十六条（节选）　市、县（市、区）应当按照社区规模、人口密度、服务半径、居民结构、辖区单位数量等因素，合理确定社区工作者数量。
遵照依据核对
-/
def check_d8e921adfebe_46 : Rule := ⟨"市、县（市、区）", .source, "按照", "社区规模、人口密度、服务半径、居民结构、辖区单位数量等因素", "合理确定社区工作者数量"⟩
theorem rule_d8e921adfebe_46 (e : Evidence) :
    review check_d8e921adfebe_46 e = .met ↔ fulfilled check_d8e921adfebe_46 e :=
  met_iff check_d8e921adfebe_46 e
example : tests check_d8e921adfebe_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第二十九条（节选）　经济适用房的上市交易应当按照有关规定执行。
遵照依据核对
-/
def check_e25811167d23_29 : Rule := ⟨"经济适用房的上市交易", .source, "按照", "有关规定", "执行"⟩
theorem rule_e25811167d23_29 (e : Evidence) :
    review check_e25811167d23_29 e = .met ↔ fulfilled check_e25811167d23_29 e :=
  met_iff check_e25811167d23_29 e
example : tests check_e25811167d23_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第十二条（节选）　市、县（市、区）人民政府城市绿化主管部门应当根据城市绿地系统规划编制本行政区域内的城市绿化年度实施计划，
遵照依据核对
-/
def check_c2ddfae5d921_12 : Rule := ⟨"市、县（市、区）人民政府城市绿化主管部门", .source, "根据", "城市绿地系统规划", "编制本行政区域内的城市绿化年度实施计划"⟩
theorem rule_c2ddfae5d921_12 (e : Evidence) :
    review check_c2ddfae5d921_12 e = .met ↔ fulfilled check_c2ddfae5d921_12 e :=
  met_iff check_c2ddfae5d921_12 e
example : tests check_c2ddfae5d921_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第三十三条（节选）　市、县（市）人民政府城市绿化主管部门、其他养护单位以及个人，应当按照城市绿化养护标准和技术规范，对管辖范围内的树木花草和绿化设施进行养护和管理。
遵照依据核对
-/
def check_c2ddfae5d921_33 : Rule := ⟨"市、县（市）人民政府城市绿化主管部门、其他养护单位以及个人，", .source, "按照", "城市绿化养护标准和技术规范", "对管辖范围内的树木花草和绿化设施进行养护和管理"⟩
theorem rule_c2ddfae5d921_33 (e : Evidence) :
    review check_c2ddfae5d921_33 e = .met ↔ fulfilled check_c2ddfae5d921_33 e :=
  met_iff check_c2ddfae5d921_33 e
example : tests check_c2ddfae5d921_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第二十一条（节选）　排放油烟的餐饮服务和经营场所，应当按照要求安装并正常使用高效油烟净化装置，
遵照依据核对
-/
def check_a835eea91058_21 : Rule := ⟨"排放油烟的餐饮服务和经营场所，", .source, "按照", "要求", "安装并正常使用高效油烟净化装置"⟩
theorem rule_a835eea91058_21 (e : Evidence) :
    review check_a835eea91058_21 e = .met ↔ fulfilled check_a835eea91058_21 e :=
  met_iff check_a835eea91058_21 e
example : tests check_a835eea91058_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据天然林面积及分布状况，对担负天然林保护工作的国有森林经营单位，
遵照依据核对
-/
def check_66330a78c297_14 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "天然林面积及分布状况", "对担负天然林保护工作的国有森林经营单位"⟩
theorem rule_66330a78c297_14 (e : Evidence) :
    review check_66330a78c297_14 e = .met ↔ fulfilled check_66330a78c297_14 e :=
  met_iff check_66330a78c297_14 e
example : tests check_66330a78c297_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第三十二条（节选）　有关部门和单位向学前教育机构收取的煤、水、电、供热、房租等公用事业费，应当按照中小学校的标准执行。
遵照依据核对
-/
def check_b700a3725558_32 : Rule := ⟨"有关部门和单位向学前教育机构收取的煤、水、电、供热、房租等公用事业费，", .source, "按照", "中小学校的标准", "执行"⟩
theorem rule_b700a3725558_32 (e : Evidence) :
    review check_b700a3725558_32 e = .met ↔ fulfilled check_b700a3725558_32 e :=
  met_iff check_b700a3725558_32 e
example : tests check_b700a3725558_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十一条（节选）　有关单位和个人应当按照本办法的规定，作好责任区内的市容环境卫生工作。
遵照依据核对
-/
def check_978e1ca95937_11 : Rule := ⟨"有关单位和个人", .source, "按照", "本办法的规定", "作好责任区内的市容环境卫生工作"⟩
theorem rule_978e1ca95937_11 (e : Evidence) :
    review check_978e1ca95937_11 e = .met ↔ fulfilled check_978e1ca95937_11 e :=
  met_iff check_978e1ca95937_11 e
example : tests check_978e1ca95937_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十三条（节选）　储油储气库、加油加气站应当按照国家有关规定安装油气回收装置并保持正常使用，
遵照依据核对
-/
def check_6ba9e0822b7a_13 : Rule := ⟨"储油储气库、加油加气站", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_6ba9e0822b7a_13 (e : Evidence) :
    review check_6ba9e0822b7a_13 e = .met ↔ fulfilled check_6ba9e0822b7a_13 e :=
  met_iff check_6ba9e0822b7a_13 e
example : tests check_6ba9e0822b7a_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十条（节选）　市、县（市、区）人民政府林业主管部门和气象主管机构应当根据森林防火需要建立森林火灾的监测预警机制，
遵照依据核对
-/
def check_79e935a19015_20 : Rule := ⟨"市、县（市、区）人民政府林业主管部门和气象主管机构", .source, "根据", "森林防火需要", "建立森林火灾的监测预警机制"⟩
theorem rule_79e935a19015_20 (e : Evidence) :
    review check_79e935a19015_20 e = .met ↔ fulfilled check_79e935a19015_20 e :=
  met_iff check_79e935a19015_20 e
example : tests check_79e935a19015_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十六条（节选）　市、县（市、区）人民政府应当按照国家、省的规定和本地残疾人数量，建立综合性的特殊教育学校。
遵照依据核对
-/
def check_5adcd3d18e69_16 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "国家、省的规定和本地残疾人数量", "建立综合性的特殊教育学校"⟩
theorem rule_5adcd3d18e69_16 (e : Evidence) :
    review check_5adcd3d18e69_16 e = .met ↔ fulfilled check_5adcd3d18e69_16 e :=
  met_iff check_5adcd3d18e69_16 e
example : tests check_5adcd3d18e69_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十二条（节选）　高等学校应当根据国家规定减免残疾学生的学费和其他费用，保证残疾学生享有国家助学金。
遵照依据核对
-/
def check_5adcd3d18e69_22 : Rule := ⟨"高等学校", .source, "根据", "国家规定减免残疾学生的学费和其他费用", "保证残疾学生享有国家助学金"⟩
theorem rule_5adcd3d18e69_22 (e : Evidence) :
    review check_5adcd3d18e69_22 e = .met ↔ fulfilled check_5adcd3d18e69_22 e :=
  met_iff check_5adcd3d18e69_22 e
example : tests check_5adcd3d18e69_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第八条（节选）　国家机关、企业事业单位、学校和其他组织应当通过各种形式开展电动自行车文明驾驶、道路交通安全法律法规等教育宣传活动，
明示途径核对
-/
def check_034014c7c57e_8 : Rule := ⟨"国家机关、企业事业单位、学校和其他组织", .means, "通过", "各种形式", "开展电动自行车文明驾驶、道路交通安全法律法规等教育宣传活动"⟩
theorem rule_034014c7c57e_8 (e : Evidence) :
    review check_034014c7c57e_8 e = .met ↔ fulfilled check_034014c7c57e_8 e :=
  met_iff check_034014c7c57e_8 e
example : tests check_034014c7c57e_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第四条（节选）　市、县（市、区）人民政府应当采取措施，建立健全以财政拨款为引导、企事业单位投入为主体、银行贷款为支撑、其他科技投入为补充的科技经费投入体系，
明示途径核对
-/
def check_7aa0757f96b2_4 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "措施", "建立健全以财政拨款为引导、企事业单位投入为主体、银行贷款为支撑、其他科技投入为补充的科技经费投入体系"⟩
theorem rule_7aa0757f96b2_4 (e : Evidence) :
    review check_7aa0757f96b2_4 e = .met ↔ fulfilled check_7aa0757f96b2_4 e :=
  met_iff check_7aa0757f96b2_4 e
example : tests check_7aa0757f96b2_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
