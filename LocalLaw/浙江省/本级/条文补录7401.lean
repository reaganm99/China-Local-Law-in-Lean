import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十条（节选）　义乌试验区按照多规合一要求编制国土空间规划，
明列依据与办理记录核对
-/
def check_f257573178d3_10 : Rule :=
  ⟨"义乌试验区", .record, .requirement, "按照多规合一要求", "编制国土空间规划"⟩
theorem rule_f257573178d3_10 (e : Evidence) :
    review check_f257573178d3_10 e = .matched ↔ confirmed check_f257573178d3_10 e :=
  matched_iff check_f257573178d3_10 e
example : tests check_f257573178d3_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第四十五条（节选）　县（市、区）人民政府以及乡镇人民政府、街道办事处应当结合实际，在行政村设立便民服务场所，
实际情况和需要核对
-/
def check_d8a1775960fc_45 : Rule :=
  ⟨"县（市、区）人民政府以及乡镇人民政府、街道办事处", .duty, .circumstance, "结合实际", "在行政村设立便民服务场所"⟩
theorem rule_d8a1775960fc_45 (e : Evidence) :
    review check_d8a1775960fc_45 e = .matched ↔ confirmed check_d8a1775960fc_45 e :=
  matched_iff check_d8a1775960fc_45 e
example : tests check_d8a1775960fc_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第十条（节选）　专利的申请、授权，依照专利法有关规定执行。
明列依据与办理记录核对
-/
def check_22d3c53fcb99_10 : Rule :=
  ⟨"专利的申请、授权，", .record, .rule, "依照专利法有关规定", "执行"⟩
theorem rule_22d3c53fcb99_10 (e : Evidence) :
    review check_22d3c53fcb99_10 e = .matched ↔ confirmed check_22d3c53fcb99_10 e :=
  matched_iff check_22d3c53fcb99_10 e
example : tests check_22d3c53fcb99_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第五十一条（节选）　民办学校实施义务教育依照《中华人民共和国民办教育促进法》及其实施条例的规定执行；
明列依据与办理记录核对
-/
def check_741d521c1464_51 : Rule :=
  ⟨"民办学校实施义务教育", .record, .rule, "依照《中华人民共和国民办教育促进法》及其实施条例的规定", "执行"⟩
theorem rule_741d521c1464_51 (e : Evidence) :
    review check_741d521c1464_51 e = .matched ↔ confirmed check_741d521c1464_51 e :=
  matched_iff check_741d521c1464_51 e
example : tests check_741d521c1464_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三十三条（节选）　县级以上人民政府设立的中小微企业发展基金，按照政策性导向和市场化运作要求使用管理，
明列依据与办理记录核对
-/
def check_11feac31dc92_33 : Rule :=
  ⟨"县级以上人民政府设立的中小微企业发展基金，", .record, .requirement, "按照政策性导向和市场化运作要求", "使用管理"⟩
theorem rule_11feac31dc92_33 (e : Evidence) :
    review check_11feac31dc92_33 e = .matched ↔ confirmed check_11feac31dc92_33 e :=
  matched_iff check_11feac31dc92_33 e
example : tests check_11feac31dc92_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第二十三条（节选）　水泥、预拌混凝土和预拌砂浆生产、经营、使用单位，应当依照统计法律法规和统计制度的规定，真实、准确、完整、及时地提供统计调查所需的资料，
明列依据与办理记录核对
-/
def check_dfafabc849dc_23 : Rule :=
  ⟨"水泥、预拌混凝土和预拌砂浆生产、经营、使用单位，", .duty, .rule, "依照统计法律法规和统计制度的规定", "真实、准确、完整、及时地提供统计调查所需的资料"⟩
theorem rule_dfafabc849dc_23 (e : Evidence) :
    review check_dfafabc849dc_23 e = .matched ↔ confirmed check_dfafabc849dc_23 e :=
  matched_iff check_dfafabc849dc_23 e
example : tests check_dfafabc849dc_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十条（节选）　示范区国土空间总体规划按照行政区划管辖权限纳入本省国土空间规划，建立规划实施的动态监测、定期评估和及时维护制度，
明列依据与办理记录核对
-/
def check_e6b96dfa6709_20 : Rule :=
  ⟨"示范区国土空间总体规划", .record, .plan, "按照行政区划管辖权限纳入本省国土空间规划", "建立规划实施的动态监测、定期评估和及时维护制度"⟩
theorem rule_e6b96dfa6709_20 (e : Evidence) :
    review check_e6b96dfa6709_20 e = .matched ↔ confirmed check_e6b96dfa6709_20 e :=
  matched_iff check_e6b96dfa6709_20 e
example : tests check_e6b96dfa6709_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第四十一条（节选）　县级以上人民政府交通运输主管部门依照《浙江省公共信用信息管理条例》以及国家和省有关规定，记录违法超限运输车辆相关单位和人员的信用信息，
明列依据与办理记录核对
-/
def check_d18ec3078464_41 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", .record, .rule, "依照《浙江省公共信用信息管理条例》以及国家和省有关规定", "记录违法超限运输车辆相关单位和人员的信用信息"⟩
theorem rule_d18ec3078464_41 (e : Evidence) :
    review check_d18ec3078464_41 e = .matched ↔ confirmed check_d18ec3078464_41 e :=
  matched_iff check_d18ec3078464_41 e
example : tests check_d18ec3078464_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第八条（节选）　县（市、区）人力资源社会保障主管部门根据劳动保障监察工作需要，在本行政区域内的乡镇、街道设立劳动保障监察派出机构或者兼职人员，
实际情况和需要核对
-/
def check_6dd90267e2bc_8 : Rule :=
  ⟨"县（市、区）人力资源社会保障主管部门", .record, .need, "根据劳动保障监察工作需要", "在本行政区域内的乡镇、街道设立劳动保障监察派出机构或者兼职人员"⟩
theorem rule_6dd90267e2bc_8 (e : Evidence) :
    review check_6dd90267e2bc_8 e = .matched ↔ confirmed check_6dd90267e2bc_8 e :=
  matched_iff check_6dd90267e2bc_8 e
example : tests check_6dd90267e2bc_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第九条（节选）　历史文化名镇、名村和国家历史文化名城的申报、批准和直接确定的条件与程序，依照国务院《历史文化名城名镇名村保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_40b7dda35bc5_9 : Rule :=
  ⟨"历史文化名镇、名村和国家历史文化名城的申报、批准和直接确定的条件与程序，", .record, .rule, "依照国务院《历史文化名城名镇名村保护条例》的规定", "执行"⟩
theorem rule_40b7dda35bc5_9 (e : Evidence) :
    review check_40b7dda35bc5_9 e = .matched ↔ confirmed check_40b7dda35bc5_9 e :=
  matched_iff check_40b7dda35bc5_9 e
example : tests check_40b7dda35bc5_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第七条（节选）　人民代表大会有关专门委员会（以下简称有关专门委员会）和常务委员会工作机构、办事机构，按照职责分工，做好常务委员会行使监督职权的相关工作。
明列依据与办理记录核对
-/
def check_7dd7269b174e_7 : Rule :=
  ⟨"人民代表大会有关专门委员会（以下简称有关专门委员会）和常务委员会工作机构、办事机构，", .record, .division, "按照职责分工", "做好常务委员会行使监督职权的相关工作"⟩
theorem rule_7dd7269b174e_7 (e : Evidence) :
    review check_7dd7269b174e_7 e = .matched ↔ confirmed check_7dd7269b174e_7 e :=
  matched_iff check_7dd7269b174e_7 e
example : tests check_7dd7269b174e_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十一条（节选）　有关专门委员会、常务委员会工作机构根据年度监督工作计划，拟订执法检查工作方案，
明列依据与办理记录核对
-/
def check_7dd7269b174e_31 : Rule :=
  ⟨"有关专门委员会、常务委员会工作机构", .record, .plan, "根据年度监督工作计划", "拟订执法检查工作方案"⟩
theorem rule_7dd7269b174e_31 (e : Evidence) :
    review check_7dd7269b174e_31 e = .matched ↔ confirmed check_7dd7269b174e_31 e :=
  matched_iff check_7dd7269b174e_31 e
example : tests check_7dd7269b174e_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第五十六条（节选）　有关专门委员会和常务委员会工作机构、办事机构按照规定承担监督工作公开的具体职责。
明列依据与办理记录核对
-/
def check_7dd7269b174e_56 : Rule :=
  ⟨"有关专门委员会和常务委员会工作机构、办事机构", .record, .rule, "按照规定", "承担监督工作公开的具体职责"⟩
theorem rule_7dd7269b174e_56 (e : Evidence) :
    review check_7dd7269b174e_56 e = .matched ↔ confirmed check_7dd7269b174e_56 e :=
  matched_iff check_7dd7269b174e_56 e
example : tests check_7dd7269b174e_56 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第三十二条（节选）　开展捐赠活动或者成立学术基金的，按照相关规定享受国家优惠政策。
明列依据与办理记录核对
-/
def check_847150fa57fb_32 : Rule :=
  ⟨"开展捐赠活动或者成立学术基金的，", .record, .rule, "按照相关规定", "享受国家优惠政策"⟩
theorem rule_847150fa57fb_32 (e : Evidence) :
    review check_847150fa57fb_32 e = .matched ↔ confirmed check_847150fa57fb_32 e :=
  matched_iff check_847150fa57fb_32 e
example : tests check_847150fa57fb_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十二条（节选）　海域和海岛保护、开发、利用等建设活动的规划许可，依照海域使用管理和海岛保护等法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_60cad60d0f0b_42 : Rule :=
  ⟨"海域和海岛保护、开发、利用等建设活动的规划许可，", .record, .rule, "依照海域使用管理和海岛保护等法律、法规的规定", "执行"⟩
theorem rule_60cad60d0f0b_42 (e : Evidence) :
    review check_60cad60d0f0b_42 e = .matched ↔ confirmed check_60cad60d0f0b_42 e :=
  matched_iff check_60cad60d0f0b_42 e
example : tests check_60cad60d0f0b_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第九十五条（节选）　省和设区的市人民政府制定规章的程序，依照国务院的有关规定执行。
明列依据与办理记录核对
-/
def check_c36d7bfedabb_95 : Rule :=
  ⟨"省和设区的市人民政府制定规章的程序，", .record, .rule, "依照国务院的有关规定", "执行"⟩
theorem rule_c36d7bfedabb_95 (e : Evidence) :
    review check_c36d7bfedabb_95 e = .matched ↔ confirmed check_c36d7bfedabb_95 e :=
  matched_iff check_c36d7bfedabb_95 e
example : tests check_c36d7bfedabb_95 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第四十四条（节选）　幼儿园的用水、用电、用气、垃圾清运等价格，按照中小学相关价格标准执行。
明列依据与办理记录核对
-/
def check_0c1cdcfae74b_44 : Rule :=
  ⟨"幼儿园的用水、用电、用气、垃圾清运等价格，", .record, .standard, "按照中小学相关价格标准", "执行"⟩
theorem rule_0c1cdcfae74b_44 (e : Evidence) :
    review check_0c1cdcfae74b_44 e = .matched ↔ confirmed check_0c1cdcfae74b_44 e :=
  matched_iff check_0c1cdcfae74b_44 e
example : tests check_0c1cdcfae74b_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第二十一条（节选）　学校体育工作按照《学校体育工作条例》有关规定执行。
明列依据与办理记录核对
-/
def check_f0cabe18ee21_21 : Rule :=
  ⟨"学校体育工作", .record, .rule, "按照《学校体育工作条例》有关规定", "执行"⟩
theorem rule_f0cabe18ee21_21 (e : Evidence) :
    review check_f0cabe18ee21_21 e = .matched ↔ confirmed check_f0cabe18ee21_21 e :=
  matched_iff check_f0cabe18ee21_21 e
example : tests check_f0cabe18ee21_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第三十三条（节选）　优秀运动员、退役优秀运动员的入学、升学，按照国家和省的有关规定享受优惠待遇。
明列依据与办理记录核对
-/
def check_f0cabe18ee21_33 : Rule :=
  ⟨"优秀运动员、退役优秀运动员的入学、升学，", .record, .rule, "按照国家和省的有关规定", "享受优惠待遇"⟩
theorem rule_f0cabe18ee21_33 (e : Evidence) :
    review check_f0cabe18ee21_33 e = .matched ↔ confirmed check_f0cabe18ee21_33 e :=
  matched_iff check_f0cabe18ee21_33 e
example : tests check_f0cabe18ee21_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第三十九条（节选）　土地承包经营权证的颁发、变更、收回、注销等具体程序按照国家规定办理。
明列依据与办理记录核对
-/
def check_368ae3638870_39 : Rule :=
  ⟨"土地承包经营权证的颁发、变更、收回、注销等具体程序", .record, .rule, "按照国家规定", "办理"⟩
theorem rule_368ae3638870_39 (e : Evidence) :
    review check_368ae3638870_39 e = .matched ↔ confirmed check_368ae3638870_39 e :=
  matched_iff check_368ae3638870_39 e
example : tests check_368ae3638870_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四十三条（节选）　县级以上地方总工会、产业工会及其所属的事业单位的在职职工、离休、退休人员的社会保险和其他待遇，按照国家和省的有关规定执行。
明列依据与办理记录核对
-/
def check_685ed0246023_43 : Rule :=
  ⟨"县级以上地方总工会、产业工会及其所属的事业单位的在职职工、离休、退休人员的社会保险和其他待遇，", .record, .rule, "按照国家和省的有关规定", "执行"⟩
theorem rule_685ed0246023_43 (e : Evidence) :
    review check_685ed0246023_43 e = .matched ↔ confirmed check_685ed0246023_43 e :=
  matched_iff check_685ed0246023_43 e
example : tests check_685ed0246023_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二十条（节选）　开采有自然发火或者水害的矿山，必须按照矿山安全规程的要求制定预防措施，
明列依据与办理记录核对
-/
def check_faaa796157c7_20 : Rule :=
  ⟨"开采有自然发火或者水害的矿山，", .duty, .requirement, "按照矿山安全规程的要求", "制定预防措施"⟩
theorem rule_faaa796157c7_20 (e : Evidence) :
    review check_faaa796157c7_20 e = .matched ↔ confirmed check_faaa796157c7_20 e :=
  matched_iff check_faaa796157c7_20 e
example : tests check_faaa796157c7_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第十六条（节选）　固定资产投资项目节能审查实行分级负责,具体按照国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_c8c53797ea94_16 : Rule :=
  ⟨"固定资产投资项目节能审查实行分级负责,具体", .record, .rule, "按照国家和省有关规定", "执行"⟩
theorem rule_c8c53797ea94_16 (e : Evidence) :
    review check_c8c53797ea94_16 e = .matched ↔ confirmed check_c8c53797ea94_16 e :=
  matched_iff check_c8c53797ea94_16 e
example : tests check_c8c53797ea94_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第二十条（节选）　民用建筑的节能审查和验收依照《浙江省绿色建筑条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_c8c53797ea94_20 : Rule :=
  ⟨"民用建筑的节能审查和验收", .record, .rule, "依照《浙江省绿色建筑条例》的有关规定", "执行"⟩
theorem rule_c8c53797ea94_20 (e : Evidence) :
    review check_c8c53797ea94_20 e = .matched ↔ confirmed check_c8c53797ea94_20 e :=
  matched_iff check_c8c53797ea94_20 e
example : tests check_c8c53797ea94_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第四十六条（节选）　具体按照国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_c8c53797ea94_46 : Rule :=
  ⟨"具体", .record, .rule, "按照国家和省有关规定", "执行"⟩
theorem rule_c8c53797ea94_46 (e : Evidence) :
    review check_c8c53797ea94_46 e = .matched ↔ confirmed check_c8c53797ea94_46 e :=
  matched_iff check_c8c53797ea94_46 e
example : tests check_c8c53797ea94_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第五十六条（节选）　领导干部经济责任审计和自然资源资产离任审计，依照《中华人民共和国审计法》和国家、省有关规定执行。
明列依据与办理记录核对
-/
def check_0c47ceb99515_56 : Rule :=
  ⟨"领导干部经济责任审计和自然资源资产离任审计，", .record, .rule, "依照《中华人民共和国审计法》和国家、省有关规定", "执行"⟩
theorem rule_0c47ceb99515_56 (e : Evidence) :
    review check_0c47ceb99515_56 e = .matched ↔ confirmed check_0c47ceb99515_56 e :=
  matched_iff check_0c47ceb99515_56 e
example : tests check_0c47ceb99515_56 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第三十六条（节选）　工会、共产主义青年团、妇女联合会等团体可以按照国家和省有关规定，建立和完善家政服务机构和家政服务人员的评优、评先制度，
明列依据与可选行为核对
-/
def check_78ffd45f68da_36 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会等团体", .option, .rule, "按照国家和省有关规定", "建立和完善家政服务机构和家政服务人员的评优、评先制度"⟩
theorem rule_78ffd45f68da_36 (e : Evidence) :
    review check_78ffd45f68da_36 e = .matched ↔ confirmed check_78ffd45f68da_36 e :=
  matched_iff check_78ffd45f68da_36 e
example : tests check_78ffd45f68da_36 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第十三条（节选）　少数民族干部、职工参加本民族重大节日活动的假期和工资待遇，按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_adda88e9c657_13 : Rule :=
  ⟨"少数民族干部、职工参加本民族重大节日活动的假期和工资待遇，", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_adda88e9c657_13 (e : Evidence) :
    review check_adda88e9c657_13 e = .matched ↔ confirmed check_adda88e9c657_13 e :=
  matched_iff check_adda88e9c657_13 e
example : tests check_adda88e9c657_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第十六条（节选）　本省按照国家规定推进普惠金融发展，
明列依据与办理记录核对
-/
def check_14fe127ce9b8_16 : Rule :=
  ⟨"本省", .record, .rule, "按照国家规定", "推进普惠金融发展"⟩
theorem rule_14fe127ce9b8_16 (e : Evidence) :
    review check_14fe127ce9b8_16 e = .matched ↔ confirmed check_14fe127ce9b8_16 e :=
  matched_iff check_14fe127ce9b8_16 e
example : tests check_14fe127ce9b8_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第十一条（节选）　工会可以根据工作需要，聘请专家学者、法律工作者等专业人士担任特邀工会劳动法律监督员，
明列依据与可选行为核对
-/
def check_27b8b8410cb3_11 : Rule :=
  ⟨"工会", .option, .need, "根据工作需要", "聘请专家学者、法律工作者等专业人士担任特邀工会劳动法律监督员"⟩
theorem rule_27b8b8410cb3_11 (e : Evidence) :
    review check_27b8b8410cb3_11 e = .matched ↔ confirmed check_27b8b8410cb3_11 e :=
  matched_iff check_27b8b8410cb3_11 e
example : tests check_27b8b8410cb3_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第七条（节选）　其提取比例、使用和管理，按照国家相关规定执行。
明列依据与办理记录核对
-/
def check_01e6c2befb13_7 : Rule :=
  ⟨"其提取比例、使用和管理，", .record, .rule, "按照国家相关规定", "执行"⟩
theorem rule_01e6c2befb13_7 (e : Evidence) :
    review check_01e6c2befb13_7 e = .matched ↔ confirmed check_01e6c2befb13_7 e :=
  matched_iff check_01e6c2befb13_7 e
example : tests check_01e6c2befb13_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三十二条（节选）　法律、行政法规对因第三人原因造成工伤的赔偿作出明确规定的，依照法律、行政法规规定执行。
明列依据与办理记录核对
-/
def check_01e6c2befb13_32 : Rule :=
  ⟨"法律、行政法规对因第三人原因造成工伤的赔偿作出明确规定的，", .record, .rule, "依照法律、行政法规规定", "执行"⟩
theorem rule_01e6c2befb13_32 (e : Evidence) :
    review check_01e6c2befb13_32 e = .matched ↔ confirmed check_01e6c2befb13_32 e :=
  matched_iff check_01e6c2befb13_32 e
example : tests check_01e6c2befb13_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第四十二条（节选）　业主和工程勘察设计单位在工程勘察设计活动中进行不正当竞争的，按《中华人民共和国反不正当竞争法》和有关法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_9a4dde59e5ff_42 : Rule :=
  ⟨"业主和工程勘察设计单位在工程勘察设计活动中进行不正当竞争的，", .record, .rule, "按《中华人民共和国反不正当竞争法》和有关法律、法规的规定", "处理"⟩
theorem rule_9a4dde59e5ff_42 (e : Evidence) :
    review check_9a4dde59e5ff_42 e = .matched ↔ confirmed check_9a4dde59e5ff_42 e :=
  matched_iff check_9a4dde59e5ff_42 e
example : tests check_9a4dde59e5ff_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第四条（节选）　交通、水利、电力等行政主管部门按照国家和本条例的规定，对本专业建设工程监理活动实施监督管理。
明列依据与办理记录核对
-/
def check_7de2d199d388_4 : Rule :=
  ⟨"交通、水利、电力等行政主管部门", .record, .rule, "按照国家和本条例的规定", "对本专业建设工程监理活动实施监督管理"⟩
theorem rule_7de2d199d388_4 (e : Evidence) :
    review check_7de2d199d388_4 e = .matched ↔ confirmed check_7de2d199d388_4 e :=
  matched_iff check_7de2d199d388_4 e
example : tests check_7de2d199d388_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第八条（节选）　业主应在施工前按规定向工程所在地的建设工程质量监督机构办理工程质量监督手续。
明列依据与办理记录核对
-/
def check_8ef5f872e704_8 : Rule :=
  ⟨"业主应在施工前", .record, .rule, "按规定", "向工程所在地的建设工程质量监督机构办理工程质量监督手续"⟩
theorem rule_8ef5f872e704_8 (e : Evidence) :
    review check_8ef5f872e704_8 e = .matched ↔ confirmed check_8ef5f872e704_8 e :=
  matched_iff check_8ef5f872e704_8 e
example : tests check_8ef5f872e704_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第十七条（节选）　勘察设计承包商应负责向业主和施工承包商进行施工图纸技术交底，按规定做好现场服务，
明列依据与办理记录核对
-/
def check_8ef5f872e704_17 : Rule :=
  ⟨"勘察设计承包商应负责向业主和施工承包商进行施工图纸技术交底，", .record, .rule, "按规定", "做好现场服务"⟩
theorem rule_8ef5f872e704_17 (e : Evidence) :
    review check_8ef5f872e704_17 e = .matched ↔ confirmed check_8ef5f872e704_17 e :=
  matched_iff check_8ef5f872e704_17 e
example : tests check_8ef5f872e704_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三十条（节选）　建设工程的保修期限自竣工验收合格之日起计算，具体保修期限按国家和省的有关规定办理；
明列依据与办理记录核对
-/
def check_8ef5f872e704_30 : Rule :=
  ⟨"建设工程的保修期限自竣工验收合格之日起计算，具体保修期限", .record, .rule, "按国家和省的有关规定", "办理"⟩
theorem rule_8ef5f872e704_30 (e : Evidence) :
    review check_8ef5f872e704_30 e = .matched ↔ confirmed check_8ef5f872e704_30 e :=
  matched_iff check_8ef5f872e704_30 e
example : tests check_8ef5f872e704_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第四条（节选）　征集女性公民服现役，按照国务院、中央军委有关规定执行。
明列依据与办理记录核对
-/
def check_639556777e20_4 : Rule :=
  ⟨"征集女性公民服现役，", .record, .rule, "按照国务院、中央军委有关规定", "执行"⟩
theorem rule_639556777e20_4 (e : Evidence) :
    review check_639556777e20_4 e = .matched ↔ confirmed check_639556777e20_4 e :=
  matched_iff check_639556777e20_4 e
example : tests check_639556777e20_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十九条（节选）　县（市、区）人民政府征兵办公室应当根据上级人民政府征兵办公室或者部队的要求，认真核查新兵入伍后出现或者反映的政治、身体方面的疑点和问题，
明列依据与办理记录核对
-/
def check_639556777e20_29 : Rule :=
  ⟨"县（市、区）人民政府征兵办公室", .duty, .requirement, "根据上级人民政府征兵办公室或者部队的要求", "认真核查新兵入伍后出现或者反映的政治、身体方面的疑点和问题"⟩
theorem rule_639556777e20_29 (e : Evidence) :
    review check_639556777e20_29 e = .matched ↔ confirmed check_639556777e20_29 e :=
  matched_iff check_639556777e20_29 e
example : tests check_639556777e20_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十二条（节选）　政府性基金、彩票公益金项目的设立，按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_bfbeabfd8dc9_12 : Rule :=
  ⟨"政府性基金、彩票公益金项目的设立，", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_bfbeabfd8dc9_12 (e : Evidence) :
    review check_bfbeabfd8dc9_12 e = .matched ↔ confirmed check_bfbeabfd8dc9_12 e :=
  matched_iff check_bfbeabfd8dc9_12 e
example : tests check_bfbeabfd8dc9_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第十二条（节选）　文物流通中的执法活动按照国家、省有关规定执行。
明列依据与办理记录核对
-/
def check_50e39c7537f2_12 : Rule :=
  ⟨"文物流通中的执法活动", .record, .rule, "按照国家、省有关规定", "执行"⟩
theorem rule_50e39c7537f2_12 (e : Evidence) :
    review check_50e39c7537f2_12 e = .matched ↔ confirmed check_50e39c7537f2_12 e :=
  matched_iff check_50e39c7537f2_12 e
example : tests check_50e39c7537f2_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二十七条（节选）　国家级文物保护单位确需改变其管理部门的，按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_50e39c7537f2_27 : Rule :=
  ⟨"国家级文物保护单位确需改变其管理部门的，", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_50e39c7537f2_27 (e : Evidence) :
    review check_50e39c7537f2_27 e = .matched ↔ confirmed check_50e39c7537f2_27 e :=
  matched_iff check_50e39c7537f2_27 e
example : tests check_50e39c7537f2_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第三十四条（节选）　具体办法按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_50e39c7537f2_34 : Rule :=
  ⟨"具体办法", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_50e39c7537f2_34 (e : Evidence) :
    review check_50e39c7537f2_34 e = .matched ↔ confirmed check_50e39c7537f2_34 e :=
  matched_iff check_50e39c7537f2_34 e
example : tests check_50e39c7537f2_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第十八条（节选）　无名、无主遗体的火化费用，按省有关规定执行。
明列依据与办理记录核对
-/
def check_a5d48e7916ba_18 : Rule :=
  ⟨"无名、无主遗体的火化费用，", .record, .rule, "按省有关规定", "执行"⟩
theorem rule_a5d48e7916ba_18 (e : Evidence) :
    review check_a5d48e7916ba_18 e = .matched ↔ confirmed check_a5d48e7916ba_18 e :=
  matched_iff check_a5d48e7916ba_18 e
example : tests check_a5d48e7916ba_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十条（节选）　殡仪服务收费项目和标准按省的有关规定执行。
明列依据与办理记录核对
-/
def check_a5d48e7916ba_20 : Rule :=
  ⟨"殡仪服务收费项目和标准", .record, .rule, "按省的有关规定", "执行"⟩
theorem rule_a5d48e7916ba_20 (e : Evidence) :
    review check_a5d48e7916ba_20 e = .matched ↔ confirmed check_a5d48e7916ba_20 e :=
  matched_iff check_a5d48e7916ba_20 e
example : tests check_a5d48e7916ba_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第五十条（节选）　香港特别行政区居民、澳门同胞、台湾同胞、华侨和外国人的丧葬事宜以及已建坟墓的有关事宜，按国家有关规定办理。
明列依据与办理记录核对
-/
def check_a5d48e7916ba_50 : Rule :=
  ⟨"香港特别行政区居民、澳门同胞、台湾同胞、华侨和外国人的丧葬事宜以及已建坟墓的有关事宜，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_a5d48e7916ba_50 (e : Evidence) :
    review check_a5d48e7916ba_50 e = .matched ↔ confirmed check_a5d48e7916ba_50 e :=
  matched_iff check_a5d48e7916ba_50 e
example : tests check_a5d48e7916ba_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第十条（节选）　市场准入按照国家有关规定实行负面清单制度。
明列依据与办理记录核对
-/
def check_e1daa62f07b2_10 : Rule :=
  ⟨"市场准入", .record, .rule, "按照国家有关规定", "实行负面清单制度"⟩
theorem rule_e1daa62f07b2_10 (e : Evidence) :
    review check_e1daa62f07b2_10 e = .matched ↔ confirmed check_e1daa62f07b2_10 e :=
  matched_iff check_e1daa62f07b2_10 e
example : tests check_e1daa62f07b2_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第六条（节选）　船舶的检验、登记和船员考试、发证等管理，按照国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_b99909327e05_6 : Rule :=
  ⟨"船舶的检验、登记和船员考试、发证等管理，", .record, .rule, "按照国家和省有关规定", "执行"⟩
theorem rule_b99909327e05_6 (e : Evidence) :
    review check_b99909327e05_6 e = .matched ↔ confirmed check_b99909327e05_6 e :=
  matched_iff check_b99909327e05_6 e
example : tests check_b99909327e05_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第三十二条（节选）　在建和已建的跨（穿、拦）通航水域建筑物、构筑物，其建设单位、管理单位应当按照国家标准设置防撞设施以及相应的助航标志、桥梁警示标志或者水上安全标志。
明列依据与办理记录核对
-/
def check_b99909327e05_32 : Rule :=
  ⟨"在建和已建的跨（穿、拦）通航水域建筑物、构筑物，其建设单位、管理单位", .duty, .standard, "按照国家标准", "设置防撞设施以及相应的助航标志、桥梁警示标志或者水上安全标志"⟩
theorem rule_b99909327e05_32 (e : Evidence) :
    review check_b99909327e05_32 e = .matched ↔ confirmed check_b99909327e05_32 e :=
  matched_iff check_b99909327e05_32 e
example : tests check_b99909327e05_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第九条（节选）　水文站网建设按照国家固定资产投资项目建设程序组织实施。
明列依据与办理记录核对
-/
def check_611dfddf80fa_9 : Rule :=
  ⟨"水文站网建设", .record, .process, "按照国家固定资产投资项目建设程序", "组织实施"⟩
theorem rule_611dfddf80fa_9 (e : Evidence) :
    review check_611dfddf80fa_9 e = .matched ↔ confirmed check_611dfddf80fa_9 e :=
  matched_iff check_611dfddf80fa_9 e
example : tests check_611dfddf80fa_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第十二条（节选）　饮用水水源保护区的划定、调整和饮用水水源的保护，按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_f995474ca4e9_12 : Rule :=
  ⟨"饮用水水源保护区的划定、调整和饮用水水源的保护，", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_f995474ca4e9_12 (e : Evidence) :
    review check_f995474ca4e9_12 e = .matched ↔ confirmed check_f995474ca4e9_12 e :=
  matched_iff check_f995474ca4e9_12 e
example : tests check_f995474ca4e9_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第五条（节选）　总河长和河（湖）长的设立及其具体职责，按照国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_0f4c5c2f849f_5 : Rule :=
  ⟨"总河长和河（湖）长的设立及其具体职责，", .record, .rule, "按照国家和省有关规定", "执行"⟩
theorem rule_0f4c5c2f849f_5 (e : Evidence) :
    review check_0f4c5c2f849f_5 e = .matched ↔ confirmed check_0f4c5c2f849f_5 e :=
  matched_iff check_0f4c5c2f849f_5 e
example : tests check_0f4c5c2f849f_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第五十三条（节选）　蓄滞洪区的建设和管理，按照国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_0f4c5c2f849f_53 : Rule :=
  ⟨"蓄滞洪区的建设和管理，", .record, .rule, "按照国家和省有关规定", "执行"⟩
theorem rule_0f4c5c2f849f_53 (e : Evidence) :
    review check_0f4c5c2f849f_53 e = .matched ↔ confirmed check_0f4c5c2f849f_53 e :=
  matched_iff check_0f4c5c2f849f_53 e
example : tests check_0f4c5c2f849f_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第三十八条（节选）　外国人、无国籍人和香港、澳门特别行政区居民、台湾地区居民的居住登记，按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_cd41d87a21bb_38 : Rule :=
  ⟨"外国人、无国籍人和香港、澳门特别行政区居民、台湾地区居民的居住登记，", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_cd41d87a21bb_38 (e : Evidence) :
    review check_cd41d87a21bb_38 e = .matched ↔ confirmed check_cd41d87a21bb_38 e :=
  matched_iff check_cd41d87a21bb_38 e
example : tests check_cd41d87a21bb_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第二十六条（节选）　国务院批准的用海，按照国家有关规定办理登记。
明列依据与办理记录核对
-/
def check_9f30a973ea2c_26 : Rule :=
  ⟨"国务院批准的用海，", .record, .rule, "按照国家有关规定", "办理登记"⟩
theorem rule_9f30a973ea2c_26 (e : Evidence) :
    review check_9f30a973ea2c_26 e = .matched ↔ confirmed check_9f30a973ea2c_26 e :=
  matched_iff check_9f30a973ea2c_26 e
example : tests check_9f30a973ea2c_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第十一条（节选）　海塘建设项目的审批或者核准，按照国家和省有关政府投资、企业投资项目管理相关规定办理。
明列依据与办理记录核对
-/
def check_6ee22d207577_11 : Rule :=
  ⟨"海塘建设项目的审批或者核准，", .record, .rule, "按照国家和省有关政府投资、企业投资项目管理相关规定", "办理"⟩
theorem rule_6ee22d207577_11 (e : Evidence) :
    review check_6ee22d207577_11 e = .matched ↔ confirmed check_6ee22d207577_11 e :=
  matched_iff check_6ee22d207577_11 e
example : tests check_6ee22d207577_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第十七条（节选）　在渔港区域范围内新建、改建、扩建各种设施或者进行其他水上、水下施工作业的，按照国家规定办理审批手续，
明列依据与办理记录核对
-/
def check_2b02537c1054_17 : Rule :=
  ⟨"在渔港区域范围内新建、改建、扩建各种设施或者进行其他水上、水下施工作业的，", .record, .rule, "按照国家规定", "办理审批手续"⟩
theorem rule_2b02537c1054_17 (e : Evidence) :
    review check_2b02537c1054_17 e = .matched ↔ confirmed check_2b02537c1054_17 e :=
  matched_iff check_2b02537c1054_17 e
example : tests check_2b02537c1054_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第二十条（节选）　渔港水域的环境保护，按照《中华人民共和国海洋环境保护法》等有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_2b02537c1054_20 : Rule :=
  ⟨"渔港水域的环境保护，", .record, .rule, "按照《中华人民共和国海洋环境保护法》等有关法律、法规的规定", "执行"⟩
theorem rule_2b02537c1054_20 (e : Evidence) :
    review check_2b02537c1054_20 e = .matched ↔ confirmed check_2b02537c1054_20 e :=
  matched_iff check_2b02537c1054_20 e
example : tests check_2b02537c1054_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第二十四条（节选）　渔业船舶及船用产品的检验按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_2b02537c1054_24 : Rule :=
  ⟨"渔业船舶及船用产品的检验", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_2b02537c1054_24 (e : Evidence) :
    review check_2b02537c1054_24 e = .matched ↔ confirmed check_2b02537c1054_24 e :=
  matched_iff check_2b02537c1054_24 e
example : tests check_2b02537c1054_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第三十九条（节选）　省交通运输主管部门及所在地港口主管部门应当依照《中华人民共和国港口法》及有关安全生产法律、法规规定，对港口安全生产责任制的落实、预案的建立实施及安全生产情况实施监督检查，
明列依据与办理记录核对
-/
def check_8c2858cb0fb8_39 : Rule :=
  ⟨"省交通运输主管部门及所在地港口主管部门", .duty, .rule, "依照《中华人民共和国港口法》及有关安全生产法律、法规规定", "对港口安全生产责任制的落实、预案的建立实施及安全生产情况实施监督检查"⟩
theorem rule_8c2858cb0fb8_39 (e : Evidence) :
    review check_8c2858cb0fb8_39 e = .matched ↔ confirmed check_8c2858cb0fb8_39 e :=
  matched_iff check_8c2858cb0fb8_39 e
example : tests check_8c2858cb0fb8_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第十条（节选）　业主共同决定的重大事项的表决程序，依照《中华人民共和国民法典》的规定执行。
明列依据与办理记录核对
-/
def check_5c9164b4ade8_10 : Rule :=
  ⟨"业主共同决定的重大事项的表决程序，", .record, .rule, "依照《中华人民共和国民法典》的规定", "执行"⟩
theorem rule_5c9164b4ade8_10 (e : Evidence) :
    review check_5c9164b4ade8_10 e = .matched ↔ confirmed check_5c9164b4ade8_10 e :=
  matched_iff check_5c9164b4ade8_10 e
example : tests check_5c9164b4ade8_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第十四条（节选）　生活垃圾管理部门会同有关部门，根据生活垃圾治理专项规划，制定生活垃圾分类投放、分类收集、分类运输、分类处理设施建设的年度计划。
明列依据与办理记录核对
-/
def check_8356279fe0f8_14 : Rule :=
  ⟨"生活垃圾管理部门会同有关部门，", .record, .plan, "根据生活垃圾治理专项规划", "制定生活垃圾分类投放、分类收集、分类运输、分类处理设施建设的年度计划"⟩
theorem rule_8356279fe0f8_14 (e : Evidence) :
    review check_8356279fe0f8_14 e = .matched ↔ confirmed check_8356279fe0f8_14 e :=
  matched_iff check_8356279fe0f8_14 e
example : tests check_8356279fe0f8_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照职责分工做好电力相关工作。
明列依据与办理记录核对
-/
def check_db3c70e51283_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门", .record, .division, "按照职责分工", "做好电力相关工作"⟩
theorem rule_db3c70e51283_5 (e : Evidence) :
    review check_db3c70e51283_5 e = .matched ↔ confirmed check_db3c70e51283_5 e :=
  matched_iff check_db3c70e51283_5 e
example : tests check_db3c70e51283_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第三十五条（节选）　对参与需求响应的用户，按照规定给予补偿。
明列依据与办理记录核对
-/
def check_db3c70e51283_35 : Rule :=
  ⟨"对参与需求响应的用户，", .record, .rule, "按照规定", "给予补偿"⟩
theorem rule_db3c70e51283_35 (e : Evidence) :
    review check_db3c70e51283_35 e = .matched ↔ confirmed check_db3c70e51283_35 e :=
  matched_iff check_db3c70e51283_35 e
example : tests check_db3c70e51283_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五十四条（节选）　电力设施的运行维护管理以及安全责任范围的分界点，依照法律、法规的规定确定；
明列依据与办理记录核对
-/
def check_db3c70e51283_54 : Rule :=
  ⟨"电力设施的运行维护管理以及安全责任范围的分界点，", .record, .rule, "依照法律、法规的规定", "确定"⟩
theorem rule_db3c70e51283_54 (e : Evidence) :
    review check_db3c70e51283_54 e = .matched ↔ confirmed check_db3c70e51283_54 e :=
  matched_iff check_db3c70e51283_54 e
example : tests check_db3c70e51283_54 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第二十一条（节选）　管道建设工程与其他建设工程相遇关系的处理及其费用承担，依照《中华人民共和国石油天然气管道保护法》以及有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_2076f8be197a_21 : Rule :=
  ⟨"管道建设工程与其他建设工程相遇关系的处理及其费用承担，", .record, .rule, "依照《中华人民共和国石油天然气管道保护法》以及有关法律、法规的规定", "执行"⟩
theorem rule_2076f8be197a_21 (e : Evidence) :
    review check_2076f8be197a_21 e = .matched ↔ confirmed check_2076f8be197a_21 e :=
  matched_iff check_2076f8be197a_21 e
example : tests check_2076f8be197a_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第三十二条（节选）　省地质矿产主管部门根据需要，可向重点矿山企业派遣矿产督察员或者向矿业开发集中的地区派遣巡回矿产督察员，
实际情况和需要核对
-/
def check_92bb65534183_32 : Rule :=
  ⟨"省地质矿产主管部门", .record, .need, "根据需要", "可向重点矿山企业派遣矿产督察员或者向矿业开发集中的地区派遣巡回矿产督察员"⟩
theorem rule_92bb65534183_32 (e : Evidence) :
    review check_92bb65534183_32 e = .matched ↔ confirmed check_92bb65534183_32 e :=
  matched_iff check_92bb65534183_32 e
example : tests check_92bb65534183_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第三十九条（节选）　各级人民政府根据省有关规定，对社区居家养老服务照料中心、养老机构，
明列依据与办理记录核对
-/
def check_cc537830a43c_39 : Rule :=
  ⟨"各级人民政府", .record, .rule, "根据省有关规定", "对社区居家养老服务照料中心、养老机构"⟩
theorem rule_cc537830a43c_39 (e : Evidence) :
    review check_cc537830a43c_39 e = .matched ↔ confirmed check_cc537830a43c_39 e :=
  matched_iff check_cc537830a43c_39 e
example : tests check_cc537830a43c_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第三十四条（节选）　展示大纲和解说词由红色资源保护传承有关部门按照有关规定报送审定，
明列依据与办理记录核对
-/
def check_a0a93f3d2fce_34 : Rule :=
  ⟨"展示大纲和解说词由红色资源保护传承有关部门", .record, .rule, "按照有关规定", "报送审定"⟩
theorem rule_a0a93f3d2fce_34 (e : Evidence) :
    review check_a0a93f3d2fce_34 e = .matched ↔ confirmed check_a0a93f3d2fce_34 e :=
  matched_iff check_a0a93f3d2fce_34 e
example : tests check_a0a93f3d2fce_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十二条（节选）　计发比例按照省人民政府规定执行。
明列依据与办理记录核对
-/
def check_e81b1a594a42_32 : Rule :=
  ⟨"计发比例", .record, .rule, "按照省人民政府规定", "执行"⟩
theorem rule_e81b1a594a42_32 (e : Evidence) :
    review check_e81b1a594a42_32 e = .matched ↔ confirmed check_e81b1a594a42_32 e :=
  matched_iff check_e81b1a594a42_32 e
example : tests check_e81b1a594a42_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十八条（节选）　参保人员退休后死亡的丧葬费、一次性抚恤费由社会保险经办机构按国家和省有关规定支付。
明列依据与办理记录核对
-/
def check_e81b1a594a42_38 : Rule :=
  ⟨"参保人员退休后死亡的丧葬费、一次性抚恤费由社会保险经办机构", .record, .rule, "按国家和省有关规定", "支付"⟩
theorem rule_e81b1a594a42_38 (e : Evidence) :
    review check_e81b1a594a42_38 e = .matched ↔ confirmed check_e81b1a594a42_38 e :=
  matched_iff check_e81b1a594a42_38 e
example : tests check_e81b1a594a42_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第七条（节选）　单位和个人向艾滋病防治事业捐赠的，依照有关规定享受税收优惠。
明列依据与办理记录核对
-/
def check_c27d52a2c860_7 : Rule :=
  ⟨"单位和个人向艾滋病防治事业捐赠的，", .record, .rule, "依照有关规定", "享受税收优惠"⟩
theorem rule_c27d52a2c860_7 (e : Evidence) :
    review check_c27d52a2c860_7 e = .matched ↔ confirmed check_c27d52a2c860_7 e :=
  matched_iff check_c27d52a2c860_7 e
example : tests check_c27d52a2c860_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第十一条（节选）　高等院校、科研机构对完成、转化职务科技成果做出重要贡献的人员给予奖励,依照《浙江省促进科技成果转化条例》有关规定执行。
明列依据与办理记录核对
-/
def check_1eb9bd6134b5_11 : Rule :=
  ⟨"高等院校、科研机构对完成、转化职务科技成果做出重要贡献的人员给予奖励,", .record, .rule, "依照《浙江省促进科技成果转化条例》有关规定", "执行"⟩
theorem rule_1eb9bd6134b5_11 (e : Evidence) :
    review check_1eb9bd6134b5_11 e = .matched ↔ confirmed check_1eb9bd6134b5_11 e :=
  matched_iff check_1eb9bd6134b5_11 e
example : tests check_1eb9bd6134b5_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
