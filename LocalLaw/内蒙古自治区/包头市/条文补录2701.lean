import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第十三条（节选）　机关、团体、企业事业单位、街道办事处和苏木乡镇人民政府应当根据旗县区人民政府林业和草原行政主管部门下达的义务植树任务，落实参加义务植树的具体人员。
遵照依据核对
-/
def check_f22c9cd98c73_13 : Rule := ⟨"机关、团体、企业事业单位、街道办事处和苏木乡镇人民政府", .source, "根据", "旗县区人民政府林业和草原行政主管部门下达的义务植树任务", "落实参加义务植树的具体人员"⟩
theorem rule_f22c9cd98c73_13 (e : Evidence) :
    review check_f22c9cd98c73_13 e = .met ↔ fulfilled check_f22c9cd98c73_13 e :=
  met_iff check_f22c9cd98c73_13 e
example : tests check_f22c9cd98c73_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第二十一条（节选）　对义务栽植树木的采伐、更新，应当按照《中华人民共和国森林法》、《包头市城市绿化条例》的规定执行。
遵照依据核对
-/
def check_f22c9cd98c73_21 : Rule := ⟨"对义务栽植树木的采伐、更新，", .source, "按照", "《中华人民共和国森林法》、《包头市城市绿化条例》的规定", "执行"⟩
theorem rule_f22c9cd98c73_21 (e : Evidence) :
    review check_f22c9cd98c73_21 e = .met ↔ fulfilled check_f22c9cd98c73_21 e :=
  met_iff check_f22c9cd98c73_21 e
example : tests check_f22c9cd98c73_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第十三条（节选）　五当召建设控制地带新建建筑物、构筑物、园林景观的风格、色调、高度、体量应当与五当召的整体历史风貌和自然环境相协调。
协调关系核对
-/
def check_4028106d266e_13 : Rule := ⟨"五当召建设控制地带新建建筑物、构筑物、园林景观的风格、色调、高度、体量", .relation, "与", "五当召的整体历史风貌和自然环境", "相协调"⟩
theorem rule_4028106d266e_13 (e : Evidence) :
    review check_4028106d266e_13 e = .met ↔ fulfilled check_4028106d266e_13 e :=
  met_iff check_4028106d266e_13 e
example : tests check_4028106d266e_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十九条（节选）　海关、商务等部门应当根据有关规定，精简进出口监管证件和优化办证程序，
遵照依据核对
-/
def check_bdab6769688f_19 : Rule := ⟨"海关、商务等部门", .source, "根据", "有关规定", "精简进出口监管证件和优化办证程序"⟩
theorem rule_bdab6769688f_19 (e : Evidence) :
    review check_bdab6769688f_19 e = .met ↔ fulfilled check_bdab6769688f_19 e :=
  met_iff check_bdab6769688f_19 e
example : tests check_bdab6769688f_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第二十条（节选）　行业协会商会应当依照法律、法规和章程，加强行业自律，
遵照依据核对
-/
def check_bdab6769688f_20 : Rule := ⟨"行业协会商会", .source, "依照", "法律、法规和章程", "加强行业自律"⟩
theorem rule_bdab6769688f_20 (e : Evidence) :
    review check_bdab6769688f_20 e = .met ↔ fulfilled check_bdab6769688f_20 e :=
  met_iff check_bdab6769688f_20 e
example : tests check_bdab6769688f_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第四十七条（节选）　供水价格应当按照国家、自治区有关规定执行。
遵照依据核对
-/
def check_dd076b7da067_47 : Rule := ⟨"供水价格", .source, "按照", "国家、自治区有关规定", "执行"⟩
theorem rule_dd076b7da067_47 (e : Evidence) :
    review check_dd076b7da067_47 e = .met ↔ fulfilled check_dd076b7da067_47 e :=
  met_iff check_dd076b7da067_47 e
example : tests check_dd076b7da067_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第九条（节选）　修编湿地保护区规划应当通过论证会、听证会等形式，广泛征求有关方面、专家和公众意见，
明示途径核对
-/
def check_f60b14a063bb_9 : Rule := ⟨"修编湿地保护区规划", .means, "通过", "论证会、听证会等形式", "广泛征求有关方面、专家和公众意见"⟩
theorem rule_f60b14a063bb_9 (e : Evidence) :
    review check_f60b14a063bb_9 e = .met ↔ fulfilled check_f60b14a063bb_9 e :=
  met_iff check_f60b14a063bb_9 e
example : tests check_f60b14a063bb_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十一条（节选）　市、旗县区人民政府城市更新主管部门应当依据城市更新专项规划组织编制重点区域城市更新片区策划。
遵照依据核对
-/
def check_ece0151f5db6_11 : Rule := ⟨"市、旗县区人民政府城市更新主管部门", .source, "依据", "城市更新专项规划", "组织编制重点区域城市更新片区策划"⟩
theorem rule_ece0151f5db6_11 (e : Evidence) :
    review check_ece0151f5db6_11 e = .met ↔ fulfilled check_ece0151f5db6_11 e :=
  met_iff check_ece0151f5db6_11 e
example : tests check_ece0151f5db6_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十八条（节选）　城市更新应当根据更新区域的现状特征和发展需求，分类采取保护利用、改造提升、拆除新建等方式实施，
遵照依据核对
-/
def check_ece0151f5db6_18 : Rule := ⟨"城市更新", .source, "根据", "更新区域的现状特征和发展需求", "分类采取保护利用、改造提升、拆除新建等方式实施"⟩
theorem rule_ece0151f5db6_18 (e : Evidence) :
    review check_ece0151f5db6_18 e = .met ↔ fulfilled check_ece0151f5db6_18 e :=
  met_iff check_ece0151f5db6_18 e
example : tests check_ece0151f5db6_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第二十六条（节选）　市和旗县区人民政府应当采取措施加快重点企业铁路专用线、绕城公路、绿色工业园区、绿色物流园区建设，
明示途径核对
-/
def check_c5a1cc5473a8_26 : Rule := ⟨"市和旗县区人民政府", .means, "采取", "措施", "加快重点企业铁路专用线、绕城公路、绿色工业园区、绿色物流园区建设"⟩
theorem rule_c5a1cc5473a8_26 (e : Evidence) :
    review check_c5a1cc5473a8_26 e = .met ↔ fulfilled check_c5a1cc5473a8_26 e :=
  met_iff check_c5a1cc5473a8_26 e
example : tests check_c5a1cc5473a8_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第十二条（节选）　企业职工代表大会和工会中的女职工代表、委员比例应当与本企业女职工所占的比例相适应。
适应关系核对
-/
def check_a0e9d924ed5c_12 : Rule := ⟨"企业职工代表大会和工会中的女职工代表、委员比例", .relation, "与", "本企业女职工所占的比例", "相适应"⟩
theorem rule_a0e9d924ed5c_12 (e : Evidence) :
    review check_a0e9d924ed5c_12 e = .met ↔ fulfilled check_a0e9d924ed5c_12 e :=
  met_iff check_a0e9d924ed5c_12 e
example : tests check_a0e9d924ed5c_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第三十五条（节选）　国家机关、社会团体、企业事业单位及其他组织应当采取有效措施，预防和制止性骚扰。
明示途径核对
-/
def check_a0e9d924ed5c_35 : Rule := ⟨"国家机关、社会团体、企业事业单位及其他组织", .means, "采取", "有效措施", "预防和制止性骚扰"⟩
theorem rule_a0e9d924ed5c_35 (e : Evidence) :
    review check_a0e9d924ed5c_35 e = .met ↔ fulfilled check_a0e9d924ed5c_35 e :=
  met_iff check_a0e9d924ed5c_35 e
example : tests check_a0e9d924ed5c_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第十八条（节选）　国家机关、社会团体、企业事业单位和民办非企业单位，应当按在职职工总数的1.5％的比例安排残疾人就业。
遵照依据核对
-/
def check_b020486b7c59_18 : Rule := ⟨"国家机关、社会团体、企业事业单位和民办非企业单位，", .source, "按", "在职职工总数的1.5％的比例", "安排残疾人就业"⟩
theorem rule_b020486b7c59_18 (e : Evidence) :
    review check_b020486b7c59_18 e = .met ↔ fulfilled check_b020486b7c59_18 e :=
  met_iff check_b020486b7c59_18 e
example : tests check_b020486b7c59_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第十二条（节选）　市、旗县区人民政府应当根据本地气象灾害特点，每三年至少进行一次气象灾害应急演练。
遵照依据核对
-/
def check_fbcaefad7311_12 : Rule := ⟨"市、旗县区人民政府", .source, "根据", "本地气象灾害特点", "每三年至少进行一次气象灾害应急演练"⟩
theorem rule_fbcaefad7311_12 (e : Evidence) :
    review check_fbcaefad7311_12 e = .met ↔ fulfilled check_fbcaefad7311_12 e :=
  met_iff check_fbcaefad7311_12 e
example : tests check_fbcaefad7311_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第八条（节选）　水土保持规划的修改，应当按照规划编制程序报原审批机关批准。
遵照依据核对
-/
def check_c36a0377ffda_8 : Rule := ⟨"水土保持规划的修改，", .source, "按照", "规划", "编制程序报原审批机关批准"⟩
theorem rule_c36a0377ffda_8 (e : Evidence) :
    review check_c36a0377ffda_8 e = .met ↔ fulfilled check_c36a0377ffda_8 e :=
  met_iff check_c36a0377ffda_8 e
example : tests check_c36a0377ffda_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第九条（节选）　各级人民政府应当按照水土保持规划，综合运用封育保护、自然修复、工程防护、重点治理等模式，
遵照依据核对
-/
def check_c36a0377ffda_9 : Rule := ⟨"各级人民政府", .source, "按照", "水土保持规划", "综合运用封育保护、自然修复、工程防护、重点治理等模式"⟩
theorem rule_c36a0377ffda_9 (e : Evidence) :
    review check_c36a0377ffda_9 e = .met ↔ fulfilled check_c36a0377ffda_9 e :=
  met_iff check_c36a0377ffda_9 e
example : tests check_c36a0377ffda_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第三十条（节选）　市和旗县区人民政府应当通过规划建设、政府购买服务等形式，统筹保障违法超限超载车辆货物卸载的场地需求。
明示途径核对
-/
def check_9192bddd54e8_30 : Rule := ⟨"市和旗县区人民政府", .means, "通过", "规划建设、政府购买服务等形式", "统筹保障违法超限超载车辆货物卸载的场地需求"⟩
theorem rule_9192bddd54e8_30 (e : Evidence) :
    review check_9192bddd54e8_30 e = .met ↔ fulfilled check_9192bddd54e8_30 e :=
  met_iff check_9192bddd54e8_30 e
example : tests check_9192bddd54e8_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第十条（节选）　编制湿地保护规划应当与城乡规划、土地利用规划、环境保护规划、防洪规划、水资源综合规划、水功能区划、绿地系统规划等相衔接。
衔接关系核对
-/
def check_3a11f916d54c_10 : Rule := ⟨"编制湿地保护规划", .relation, "与", "城乡规划、土地利用规划、环境保护规划、防洪规划、水资源综合规划、水功能区划、绿地系统规划等", "相衔接"⟩
theorem rule_3a11f916d54c_10 (e : Evidence) :
    review check_3a11f916d54c_10 e = .met ↔ fulfilled check_3a11f916d54c_10 e :=
  met_iff check_3a11f916d54c_10 e
example : tests check_3a11f916d54c_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第二十八条（节选）　从事燃气器具安装、维修的企业和个人，应当按照国家有关标准安装维修燃气器具，
遵照依据核对
-/
def check_7ab5320e6888_28 : Rule := ⟨"从事燃气器具安装、维修的企业和个人，", .source, "按照", "国家有关标准", "安装维修燃气器具"⟩
theorem rule_7ab5320e6888_28 (e : Evidence) :
    review check_7ab5320e6888_28 e = .met ↔ fulfilled check_7ab5320e6888_28 e :=
  met_iff check_7ab5320e6888_28 e
example : tests check_7ab5320e6888_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第六条（节选）　嘎查村民委员会、居民委员会、社区工作站应当按照苏木乡镇、街道办事处的工作安排，做好爱国卫生工作。
遵照依据核对
-/
def check_a9f5e7c9cad1_6 : Rule := ⟨"嘎查村民委员会、居民委员会、社区工作站", .source, "按照", "苏木乡镇、街道办事处的工作安排", "做好爱国卫生工作"⟩
theorem rule_a9f5e7c9cad1_6 (e : Evidence) :
    review check_a9f5e7c9cad1_6 e = .met ↔ fulfilled check_a9f5e7c9cad1_6 e :=
  met_iff check_a9f5e7c9cad1_6 e
example : tests check_a9f5e7c9cad1_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第二十六条（节选）　市和旗县区爱卫会应当通过专项检查、随机抽查、受理举报投诉等方式，对同级爱卫会各成员单位的爱国卫生工作开展情况和制度落实情况进行考核。
明示途径核对
-/
def check_a9f5e7c9cad1_26 : Rule := ⟨"市和旗县区爱卫会", .means, "通过", "专项检查、随机抽查、受理举报投诉等方式", "对同级爱卫会各成员单位的爱国卫生工作开展情况和制度落实情况进行考核"⟩
theorem rule_a9f5e7c9cad1_26 (e : Evidence) :
    review check_a9f5e7c9cad1_26 e = .met ↔ fulfilled check_a9f5e7c9cad1_26 e :=
  met_iff check_a9f5e7c9cad1_26 e
example : tests check_a9f5e7c9cad1_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第十二条（节选）　各级工会、共青团、妇联等社会团体应当根据本行政区域内的科普工作规划并结合各自的特点开展科普活动。
遵照依据核对
-/
def check_db1eac3e8e24_12 : Rule := ⟨"各级工会、共青团、妇联等社会团体", .source, "根据", "本行政区域内的科普工作规划并结合各自的特点", "开展科普活动"⟩
theorem rule_db1eac3e8e24_12 (e : Evidence) :
    review check_db1eac3e8e24_12 e = .met ↔ fulfilled check_db1eac3e8e24_12 e :=
  met_iff check_db1eac3e8e24_12 e
example : tests check_db1eac3e8e24_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第十三条（节选）　在城中草原周边一公里范围内进行的各项建设，其高度、体量、造型、风格和色调等，应当与城中草原自然生态景观相协调。
协调关系核对
-/
def check_36e36358ffd1_13 : Rule := ⟨"在城中草原周边一公里范围内进行的各项建设，其高度、体量、造型、风格和色调等，", .relation, "与", "城中草原自然生态景观", "相协调"⟩
theorem rule_36e36358ffd1_13 (e : Evidence) :
    review check_36e36358ffd1_13 e = .met ↔ fulfilled check_36e36358ffd1_13 e :=
  met_iff check_36e36358ffd1_13 e
example : tests check_36e36358ffd1_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
