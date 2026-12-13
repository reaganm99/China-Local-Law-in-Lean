import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二条（节选）　根据自贸试验区建设与发展的需要，报经国务院批准的自贸试验区扩展区域，
实际情况和需要核对
-/
def check_13bb0ee18277_2 : Rule :=
  ⟨"", .record, .need, "根据自贸试验区建设与发展的需要", "报经国务院批准的自贸试验区扩展区域"⟩
theorem rule_13bb0ee18277_2 (e : Evidence) :
    review check_13bb0ee18277_2 e = .matched ↔ confirmed check_13bb0ee18277_2 e :=
  matched_iff check_13bb0ee18277_2 e
example : tests check_13bb0ee18277_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第八条（节选）　本市对促进我市经济社会发展作出突出贡献的专利权人和发明人、设计人，按照有关规定给予表彰奖励。
明列依据与办理记录核对
-/
def check_c490ba76abd3_8 : Rule :=
  ⟨"本市对促进我市经济社会发展作出突出贡献的专利权人和发明人、设计人，", .record, .rule, "按照有关规定", "给予表彰奖励"⟩
theorem rule_c490ba76abd3_8 (e : Evidence) :
    review check_c490ba76abd3_8 e = .matched ↔ confirmed check_c490ba76abd3_8 e :=
  matched_iff check_c490ba76abd3_8 e
example : tests check_c490ba76abd3_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第六条（节选）　发展改革、教育、科技、财政、人力社保、规划自然资源、农业农村、商务、市场监管、知识产权、税务、金融管理、海关等部门和单位按照各自职责做好中小企业促进相关工作。
明列依据与办理记录核对
-/
def check_01a011b1d5d0_6 : Rule :=
  ⟨"发展改革、教育、科技、财政、人力社保、规划自然资源、农业农村、商务、市场监管、知识产权、税务、金融管理、海关等部门和单位", .record, .division, "按照各自职责", "做好中小企业促进相关工作"⟩
theorem rule_01a011b1d5d0_6 (e : Evidence) :
    review check_01a011b1d5d0_6 e = .matched ↔ confirmed check_01a011b1d5d0_6 e :=
  matched_iff check_01a011b1d5d0_6 e
example : tests check_01a011b1d5d0_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第八条（节选）　市、区县（自治县）人民政府以及有关市级部门对在人口与计划生育工作中作出显著成绩的组织、个人，按照规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_300e74380f35_8 : Rule :=
  ⟨"市、区县（自治县）人民政府以及有关市级部门对在人口与计划生育工作中作出显著成绩的组织、个人，", .record, .rule, "按照规定", "给予表彰和奖励"⟩
theorem rule_300e74380f35_8 (e : Evidence) :
    review check_300e74380f35_8 e = .matched ↔ confirmed check_300e74380f35_8 e :=
  matched_iff check_300e74380f35_8 e
example : tests check_300e74380f35_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二条（节选）　常委会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_e4757f3902c2_2 : Rule :=
  ⟨"常委会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_e4757f3902c2_2 (e : Evidence) :
    review check_e4757f3902c2_2 e = .matched ↔ confirmed check_e4757f3902c2_2 e :=
  matched_iff check_e4757f3902c2_2 e
example : tests check_e4757f3902c2_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，依照《重庆市地方立法条例》的有关规定办理。
明列依据与办理记录核对
-/
def check_d51fe30272d4_32 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，", .record, .rule, "依照《重庆市地方立法条例》的有关规定", "办理"⟩
theorem rule_d51fe30272d4_32 (e : Evidence) :
    review check_d51fe30272d4_32 e = .matched ↔ confirmed check_d51fe30272d4_32 e :=
  matched_iff check_d51fe30272d4_32 e
example : tests check_d51fe30272d4_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第三十九条（节选）　监察委员会、人民法院、人民检察院对收到的信访事项，依照法律、法规或者相关规定办理。
明列依据与办理记录核对
-/
def check_1c2cf33144fc_39 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院对收到的信访事项，", .record, .rule, "依照法律、法规或者相关规定", "办理"⟩
theorem rule_1c2cf33144fc_39 (e : Evidence) :
    review check_1c2cf33144fc_39 e = .matched ↔ confirmed check_1c2cf33144fc_39 e :=
  matched_iff check_1c2cf33144fc_39 e
example : tests check_1c2cf33144fc_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第四十条（节选）　路内停车泊位收费按照发展改革部门的有关规定执行，
明列依据与办理记录核对
-/
def check_6771ebc2688f_40 : Rule :=
  ⟨"路内停车泊位收费", .record, .rule, "按照发展改革部门的有关规定", "执行"⟩
theorem rule_6771ebc2688f_40 (e : Evidence) :
    review check_6771ebc2688f_40 e = .matched ↔ confirmed check_6771ebc2688f_40 e :=
  matched_iff check_6771ebc2688f_40 e
example : tests check_6771ebc2688f_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第二十一条（节选）　因基础设施建设确需临时占用公园绿地或修剪、移植、砍伐公园树木的，按照《重庆市城市园林绿化条例》规定执行。
明列依据与办理记录核对
-/
def check_52d3e02b61e6_21 : Rule :=
  ⟨"因基础设施建设确需临时占用公园绿地或修剪、移植、砍伐公园树木的，", .record, .rule, "按照《重庆市城市园林绿化条例》规定", "执行"⟩
theorem rule_52d3e02b61e6_21 (e : Evidence) :
    review check_52d3e02b61e6_21 e = .matched ↔ confirmed check_52d3e02b61e6_21 e :=
  matched_iff check_52d3e02b61e6_21 e
example : tests check_52d3e02b61e6_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第七条（节选）　市、区县（自治县）人民政府及其农业农村主管部门对促进农业机械化做出显著成绩的组织和个人，按照有关规定给予表彰。
明列依据与办理记录核对
-/
def check_546193f402a3_7 : Rule :=
  ⟨"市、区县（自治县）人民政府及其农业农村主管部门对促进农业机械化做出显著成绩的组织和个人，", .record, .rule, "按照有关规定", "给予表彰"⟩
theorem rule_546193f402a3_7 (e : Evidence) :
    review check_546193f402a3_7 e = .matched ↔ confirmed check_546193f402a3_7 e :=
  matched_iff check_546193f402a3_7 e
example : tests check_546193f402a3_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十五条（节选）　农村中小学校应当按照国家规定开设健康教育课，
明列依据与办理记录核对
-/
def check_d6e6436cdffa_15 : Rule :=
  ⟨"农村中小学校", .duty, .rule, "按照国家规定", "开设健康教育课"⟩
theorem rule_d6e6436cdffa_15 (e : Evidence) :
    review check_d6e6436cdffa_15 e = .matched ↔ confirmed check_d6e6436cdffa_15 e :=
  matched_iff check_d6e6436cdffa_15 e
example : tests check_d6e6436cdffa_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第二十一条（节选）　到期仍不合格的，按责任书的有关规定处理。
明列依据与办理记录核对
-/
def check_d6e6436cdffa_21 : Rule :=
  ⟨"到期仍不合格的，", .record, .rule, "按责任书的有关规定", "处理"⟩
theorem rule_d6e6436cdffa_21 (e : Evidence) :
    review check_d6e6436cdffa_21 e = .matched ↔ confirmed check_d6e6436cdffa_21 e :=
  matched_iff check_d6e6436cdffa_21 e
example : tests check_d6e6436cdffa_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第二十三条（节选）　销售非加碘盐或不合格加碘盐的，按照国家有关法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_d6e6436cdffa_23 : Rule :=
  ⟨"销售非加碘盐或不合格加碘盐的，", .record, .rule, "按照国家有关法律、法规的规定", "处理"⟩
theorem rule_d6e6436cdffa_23 (e : Evidence) :
    review check_d6e6436cdffa_23 e = .matched ↔ confirmed check_d6e6436cdffa_23 e :=
  matched_iff check_d6e6436cdffa_23 e
example : tests check_d6e6436cdffa_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第二十条（节选）　剩余的可分配收益可以按照农村集体经济组织章程规定提取一定比例用于经营管理人员的奖励，
明列依据与可选行为核对
-/
def check_10fd189dace9_20 : Rule :=
  ⟨"剩余的可分配收益", .option, .rule, "按照农村集体经济组织章程规定", "提取一定比例用于经营管理人员的奖励"⟩
theorem rule_10fd189dace9_20 (e : Evidence) :
    review check_10fd189dace9_20 e = .matched ↔ confirmed check_10fd189dace9_20 e :=
  matched_iff check_10fd189dace9_20 e
example : tests check_10fd189dace9_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十条（节选）　台湾同胞在本市投资的，根据国家和本市有关规定，享受促进民营企业高质量发展的有关待遇，
明列依据与办理记录核对
-/
def check_da46986c004a_10 : Rule :=
  ⟨"台湾同胞在本市投资的，", .record, .rule, "根据国家和本市有关规定", "享受促进民营企业高质量发展的有关待遇"⟩
theorem rule_da46986c004a_10 (e : Evidence) :
    review check_da46986c004a_10 e = .matched ↔ confirmed check_da46986c004a_10 e :=
  matched_iff check_da46986c004a_10 e
example : tests check_da46986c004a_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十四条（节选）　经人大常委会决定任命、任命、批准任命的国家工作人员，依照《重庆市宪法宣誓实施办法》的规定进行宣誓。
明列依据与办理记录核对
-/
def check_d247b3f1c772_24 : Rule :=
  ⟨"经人大常委会决定任命、任命、批准任命的国家工作人员，", .record, .rule, "依照《重庆市宪法宣誓实施办法》的规定", "进行宣誓"⟩
theorem rule_d247b3f1c772_24 (e : Evidence) :
    review check_d247b3f1c772_24 e = .matched ↔ confirmed check_d247b3f1c772_24 e :=
  matched_iff check_d247b3f1c772_24 e
example : tests check_d247b3f1c772_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第二十九条（节选）　开展捐赠活动或者成立学术基金的，按照有关规定享受国家优惠政策。
明列依据与办理记录核对
-/
def check_c7dc6621b01a_29 : Rule :=
  ⟨"开展捐赠活动或者成立学术基金的，", .record, .rule, "按照有关规定", "享受国家优惠政策"⟩
theorem rule_c7dc6621b01a_29 (e : Evidence) :
    review check_c7dc6621b01a_29 e = .matched ↔ confirmed check_c7dc6621b01a_29 e :=
  matched_iff check_c7dc6621b01a_29 e
example : tests check_c7dc6621b01a_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第二十二条（节选）　企业事业单位投资或者参与投资列入目录的建设项目或者重要产品研究、开发、生产和管理的，依照有关规定享受补贴或者价格、信贷、对外贸易等有关优惠政策。
明列依据与办理记录核对
-/
def check_b2f111a027c4_22 : Rule :=
  ⟨"企业事业单位投资或者参与投资列入目录的建设项目或者重要产品研究、开发、生产和管理的，", .record, .rule, "依照有关规定", "享受补贴或者价格、信贷、对外贸易等有关优惠政策"⟩
theorem rule_b2f111a027c4_22 (e : Evidence) :
    review check_b2f111a027c4_22 e = .matched ↔ confirmed check_b2f111a027c4_22 e :=
  matched_iff check_b2f111a027c4_22 e
example : tests check_b2f111a027c4_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第八十五条（节选）　市政府规章的制定、修改和废止程序，依照国务院和市人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_6e1533977beb_85 : Rule :=
  ⟨"市政府规章的制定、修改和废止程序，", .record, .rule, "依照国务院和市人民政府的有关规定", "执行"⟩
theorem rule_6e1533977beb_85 (e : Evidence) :
    review check_6e1533977beb_85 e = .matched ↔ confirmed check_6e1533977beb_85 e :=
  matched_iff check_6e1533977beb_85 e
example : tests check_6e1533977beb_85 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第四条（节选）　编制城乡总体规划、城市总体规划、镇总体规划、乡规划和村规划，应当根据城乡经济社会发展水平和统筹城乡发展的需要划定规划区，
实际情况和需要核对
-/
def check_be7bfb6ca5d0_4 : Rule :=
  ⟨"编制城乡总体规划、城市总体规划、镇总体规划、乡规划和村规划，", .duty, .need, "根据城乡经济社会发展水平和统筹城乡发展的需要", "划定规划区"⟩
theorem rule_be7bfb6ca5d0_4 (e : Evidence) :
    review check_be7bfb6ca5d0_4 e = .matched ↔ confirmed check_be7bfb6ca5d0_4 e :=
  matched_iff check_be7bfb6ca5d0_4 e
example : tests check_be7bfb6ca5d0_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第二十五条（节选）　失业保险金的标准，按照低于最低工资标准，高于城市居民最低生活保障标准的原则，
明列依据与办理记录核对
-/
def check_e06597f54209_25 : Rule :=
  ⟨"失业保险金的标准，", .record, .standard, "按照低于最低工资标准", "高于城市居民最低生活保障标准的原则"⟩
theorem rule_e06597f54209_25 (e : Evidence) :
    review check_e06597f54209_25 e = .matched ↔ confirmed check_e06597f54209_25 e :=
  matched_iff check_e06597f54209_25 e
example : tests check_e06597f54209_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第四十四条（节选）　结婚或离婚妇女有权根据户籍管理规定，选择落户地点并享有和当地村（居）民同等的权利。
明列依据与可选行为核对
-/
def check_9d665c54bbbc_44 : Rule :=
  ⟨"结婚或离婚妇女", .right, .rule, "根据户籍管理规定", "选择落户地点并享有和当地村（居）民同等的权利"⟩
theorem rule_9d665c54bbbc_44 (e : Evidence) :
    review check_9d665c54bbbc_44 e = .matched ↔ confirmed check_9d665c54bbbc_44 e :=
  matched_iff check_9d665c54bbbc_44 e
example : tests check_9d665c54bbbc_44 =
    [.matched, .outside, .pending, .notExercised, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第十一条（节选）　区县（自治县）和乡、民族乡、镇选举委员会下设办公室，根据工作需要，配备相应的工作人员，
实际情况和需要核对
-/
def check_2a1150c521ab_11 : Rule :=
  ⟨"区县（自治县）和乡、民族乡、镇选举委员会下设办公室，", .record, .need, "根据工作需要", "配备相应的工作人员"⟩
theorem rule_2a1150c521ab_11 (e : Evidence) :
    review check_2a1150c521ab_11 e = .matched ↔ confirmed check_2a1150c521ab_11 e :=
  matched_iff check_2a1150c521ab_11 e
example : tests check_2a1150c521ab_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第十四条（节选）　国家农业技术推广机构的人员编制，按照国家和市编制管理规定核定，
明列依据与办理记录核对
-/
def check_103868b70616_14 : Rule :=
  ⟨"国家农业技术推广机构的人员编制，", .record, .rule, "按照国家和市编制管理规定", "核定"⟩
theorem rule_103868b70616_14 (e : Evidence) :
    review check_103868b70616_14 e = .matched ↔ confirmed check_103868b70616_14 e :=
  matched_iff check_103868b70616_14 e
example : tests check_103868b70616_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第三十条（节选）　农民专业合作社建设配套辅助设施需要使用建设用地的，市、区县（自治县）规划和自然资源部门按照国土空间规划，在年度建设用地指标中优先安排。
明列依据与办理记录核对
-/
def check_e7d876fb22de_30 : Rule :=
  ⟨"农民专业合作社建设配套辅助设施需要使用建设用地的，市、区县（自治县）规划和自然资源部门", .record, .plan, "按照国土空间规划", "在年度建设用地指标中优先安排"⟩
theorem rule_e7d876fb22de_30 (e : Evidence) :
    review check_e7d876fb22de_30 e = .matched ↔ confirmed check_e7d876fb22de_30 e :=
  matched_iff check_e7d876fb22de_30 e
example : tests check_e7d876fb22de_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八条（节选）　人民代表大会专门委员会（以下简称人大专门委员会）、常委会工作机构在本级人大常委会领导下，按照职责分工依法开展具体监督工作。
明列依据与办理记录核对
-/
def check_5da8a2c44507_8 : Rule :=
  ⟨"人民代表大会专门委员会（以下简称人大专门委员会）、常委会工作机构在本级人大常委会领导下，", .record, .division, "按照职责分工", "依法开展具体监督工作"⟩
theorem rule_5da8a2c44507_8 (e : Evidence) :
    review check_5da8a2c44507_8 e = .matched ↔ confirmed check_5da8a2c44507_8 e :=
  matched_iff check_5da8a2c44507_8 e
example : tests check_5da8a2c44507_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十二条（节选）　历史遗留的归侨、侨眷私房问题，按国家有关政策规定办理。
明列依据与办理记录核对
-/
def check_9c2f813d52fd_12 : Rule :=
  ⟨"历史遗留的归侨、侨眷私房问题，", .record, .rule, "按国家有关政策规定", "办理"⟩
theorem rule_9c2f813d52fd_12 (e : Evidence) :
    review check_9c2f813d52fd_12 e = .matched ↔ confirmed check_9c2f813d52fd_12 e :=
  matched_iff check_9c2f813d52fd_12 e
example : tests check_9c2f813d52fd_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二十四条（节选）　房屋需出售、出租的，按有关规定办理。
明列依据与办理记录核对
-/
def check_9c2f813d52fd_24 : Rule :=
  ⟨"房屋需出售、出租的，", .record, .rule, "按有关规定", "办理"⟩
theorem rule_9c2f813d52fd_24 (e : Evidence) :
    review check_9c2f813d52fd_24 e = .matched ↔ confirmed check_9c2f813d52fd_24 e :=
  matched_iff check_9c2f813d52fd_24 e
example : tests check_9c2f813d52fd_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第二十三条（节选）　民族自治地方可以根据当地实际，在符合国家和本市社会发展规划的情况下，
明列依据与可选行为核对
-/
def check_637354c87c7d_23 : Rule :=
  ⟨"民族自治地方", .option, .circumstance, "根据当地实际", "在符合国家和本市社会发展规划的情况下"⟩
theorem rule_637354c87c7d_23 (e : Evidence) :
    review check_637354c87c7d_23 e = .matched ↔ confirmed check_637354c87c7d_23 e :=
  matched_iff check_637354c87c7d_23 e
example : tests check_637354c87c7d_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十七条（节选）　市、区县（自治县）人民政府及其有关部门应当根据水土保持规划，以小流域为单元，
明列依据与办理记录核对
-/
def check_8216a44c56b8_27 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门", .duty, .plan, "根据水土保持规划", "以小流域为单元"⟩
theorem rule_8216a44c56b8_27 (e : Evidence) :
    review check_8216a44c56b8_27 e = .matched ↔ confirmed check_8216a44c56b8_27 e :=
  matched_iff check_8216a44c56b8_27 e
example : tests check_8216a44c56b8_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第十八条（节选）　市内跨区县（自治县）和出市外迁移民的安置补偿费、补助费、搬迁运输费按国家规定执行。
明列依据与办理记录核对
-/
def check_540e00300e52_18 : Rule :=
  ⟨"市内跨区县（自治县）和出市外迁移民的安置补偿费、补助费、搬迁运输费", .record, .rule, "按国家规定", "执行"⟩
theorem rule_540e00300e52_18 (e : Evidence) :
    review check_540e00300e52_18 e = .matched ↔ confirmed check_540e00300e52_18 e :=
  matched_iff check_540e00300e52_18 e
example : tests check_540e00300e52_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第二十五条（节选）　城镇迁建规划区内的占地移民生产安置费统一按三峡工程库区淹没线下农村移民生产安置补偿标准执行。
明列依据与办理记录核对
-/
def check_540e00300e52_25 : Rule :=
  ⟨"城镇迁建规划区内的占地移民生产安置费统一", .record, .standard, "按三峡工程库区淹没线下农村移民生产安置补偿标准", "执行"⟩
theorem rule_540e00300e52_25 (e : Evidence) :
    review check_540e00300e52_25 e = .matched ↔ confirmed check_540e00300e52_25 e :=
  matched_iff check_540e00300e52_25 e
example : tests check_540e00300e52_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第三条（节选）　审计机关依据有关财政收支、财务收支的法律、法规和国家其他有关规定进行审计评价，
明列依据与办理记录核对
-/
def check_81c1be8200d1_3 : Rule :=
  ⟨"审计机关", .record, .rule, "依据有关财政收支、财务收支的法律、法规和国家其他有关规定", "进行审计评价"⟩
theorem rule_81c1be8200d1_3 (e : Evidence) :
    review check_81c1be8200d1_3 e = .matched ↔ confirmed check_81c1be8200d1_3 e :=
  matched_iff check_81c1be8200d1_3 e
example : tests check_81c1be8200d1_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第五十条（节选）　领导干部经济责任审计和自然资源资产离任审计，依照法律和国家有关规定执行。
明列依据与办理记录核对
-/
def check_81c1be8200d1_50 : Rule :=
  ⟨"领导干部经济责任审计和自然资源资产离任审计，", .record, .rule, "依照法律和国家有关规定", "执行"⟩
theorem rule_81c1be8200d1_50 (e : Evidence) :
    review check_81c1be8200d1_50 e = .matched ↔ confirmed check_81c1be8200d1_50 e :=
  matched_iff check_81c1be8200d1_50 e
example : tests check_81c1be8200d1_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第六十一条（节选）　城市快速路的管理范围按照有关规定执行；
明列依据与办理记录核对
-/
def check_c13323a40263_61 : Rule :=
  ⟨"城市快速路的管理范围", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_c13323a40263_61 (e : Evidence) :
    review check_c13323a40263_61 e = .matched ↔ confirmed check_c13323a40263_61 e :=
  matched_iff check_c13323a40263_61 e
example : tests check_c13323a40263_61 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三十五条（节选）　建设单位必须根据工程的规模、性质和质量要求，择优选择具有相应资质等级的勘察、设计、监理单位和建筑企业，
明列依据与办理记录核对
-/
def check_9502480e74c6_35 : Rule :=
  ⟨"建设单位", .duty, .requirement, "根据工程的规模、性质和质量要求", "择优选择具有相应资质等级的勘察、设计、监理单位和建筑企业"⟩
theorem rule_9502480e74c6_35 (e : Evidence) :
    review check_9502480e74c6_35 e = .matched ↔ confirmed check_9502480e74c6_35 e :=
  matched_iff check_9502480e74c6_35 e
example : tests check_9502480e74c6_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第三十六条（节选）　城镇房屋建筑及其附属设施和市政工程施工图设计文件的审查，按国务院住房城乡建设主管部门的有关规定执行。
明列依据与办理记录核对
-/
def check_5bd4a108cdc1_36 : Rule :=
  ⟨"城镇房屋建筑及其附属设施和市政工程施工图设计文件的审查，", .record, .rule, "按国务院住房城乡建设主管部门的有关规定", "执行"⟩
theorem rule_5bd4a108cdc1_36 (e : Evidence) :
    review check_5bd4a108cdc1_36 e = .matched ↔ confirmed check_5bd4a108cdc1_36 e :=
  matched_iff check_5bd4a108cdc1_36 e
example : tests check_5bd4a108cdc1_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第三十五条（节选）　按照国家有关标准实行注册志愿者星级认定制度。
明列依据与办理记录核对
-/
def check_b0e86174e2ee_35 : Rule :=
  ⟨"", .record, .standard, "按照国家有关标准", "实行注册志愿者星级认定制度"⟩
theorem rule_b0e86174e2ee_35 (e : Evidence) :
    review check_b0e86174e2ee_35 e = .matched ↔ confirmed check_b0e86174e2ee_35 e :=
  matched_iff check_b0e86174e2ee_35 e
example : tests check_b0e86174e2ee_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第八条（节选）　市和区县（自治县）各级人民代表大会少数民族代表的选举，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和本市有关规定执行。
明列依据与办理记录核对
-/
def check_e64bb3ae9cd4_8 : Rule :=
  ⟨"市和区县（自治县）各级人民代表大会少数民族代表的选举，", .record, .rule, "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和本市有关规定", "执行"⟩
theorem rule_e64bb3ae9cd4_8 (e : Evidence) :
    review check_e64bb3ae9cd4_8 e = .matched ↔ confirmed check_e64bb3ae9cd4_8 e :=
  matched_iff check_e64bb3ae9cd4_8 e
example : tests check_e64bb3ae9cd4_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五条（节选）　有关部门依据各自职责，做好旅游业发展和监督管理的相关工作。
明列依据与办理记录核对
-/
def check_f9de6045d20c_5 : Rule :=
  ⟨"有关部门", .record, .division, "依据各自职责", "做好旅游业发展和监督管理的相关工作"⟩
theorem rule_f9de6045d20c_5 (e : Evidence) :
    review check_f9de6045d20c_5 e = .matched ↔ confirmed check_f9de6045d20c_5 e :=
  matched_iff check_f9de6045d20c_5 e
example : tests check_f9de6045d20c_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第四十二条（节选）　贫困区县（自治县）脱贫及政策过渡期以后，村镇供水用电价格由市人民政府按照有关规定确定。
明列依据与办理记录核对
-/
def check_c4c5ea623b58_42 : Rule :=
  ⟨"贫困区县（自治县）脱贫及政策过渡期以后，村镇供水用电价格由市人民政府", .record, .rule, "按照有关规定", "确定"⟩
theorem rule_c4c5ea623b58_42 (e : Evidence) :
    review check_c4c5ea623b58_42 e = .matched ↔ confirmed check_c4c5ea623b58_42 e :=
  matched_iff check_c4c5ea623b58_42 e
example : tests check_c4c5ea623b58_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第十条（节选）　具体办法按国家有关规定办理。
明列依据与办理记录核对
-/
def check_2e959ad86fb5_10 : Rule :=
  ⟨"具体办法", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_2e959ad86fb5_10 (e : Evidence) :
    review check_2e959ad86fb5_10 e = .matched ↔ confirmed check_2e959ad86fb5_10 e :=
  matched_iff check_2e959ad86fb5_10 e
example : tests check_2e959ad86fb5_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十八条（节选）　林业主管部门、土地管理部门的工作人员玩忽职守、徇私枉法、滥用职权、侵犯林地所有者、使用者合法权益的，依照有关规定处理。
明列依据与办理记录核对
-/
def check_2e959ad86fb5_28 : Rule :=
  ⟨"林业主管部门、土地管理部门的工作人员玩忽职守、徇私枉法、滥用职权、侵犯林地所有者、使用者合法权益的，", .record, .rule, "依照有关规定", "处理"⟩
theorem rule_2e959ad86fb5_28 (e : Evidence) :
    review check_2e959ad86fb5_28 e = .matched ↔ confirmed check_2e959ad86fb5_28 e :=
  matched_iff check_2e959ad86fb5_28 e
example : tests check_2e959ad86fb5_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四条（节选）　市、区县（自治县）有关行业主管部门根据档案管理需要，加强对本行业档案工作的指导。
实际情况和需要核对
-/
def check_c2fc4ef72123_4 : Rule :=
  ⟨"市、区县（自治县）有关行业主管部门", .record, .need, "根据档案管理需要", "加强对本行业档案工作的指导"⟩
theorem rule_c2fc4ef72123_4 (e : Evidence) :
    review check_c2fc4ef72123_4 e = .matched ↔ confirmed check_c2fc4ef72123_4 e :=
  matched_iff check_c2fc4ef72123_4 e
example : tests check_c2fc4ef72123_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第九条（节选）　本市对作出突出贡献的民营经济组织及其经营者，按照有关规定进行表彰奖励。
明列依据与办理记录核对
-/
def check_b9136bcbbbc2_9 : Rule :=
  ⟨"本市对作出突出贡献的民营经济组织及其经营者，", .record, .rule, "按照有关规定", "进行表彰奖励"⟩
theorem rule_b9136bcbbbc2_9 (e : Evidence) :
    review check_b9136bcbbbc2_9 e = .matched ↔ confirmed check_b9136bcbbbc2_9 e :=
  matched_iff check_b9136bcbbbc2_9 e
example : tests check_b9136bcbbbc2_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第三十九条（节选）　本条例中水文监测、水文测站、国家基本水文测站、国家重要水文测站、专用水文测站、水文情报预报、水文监测设施、水文监测环境的含义依照《中华人民共和国水文条例》规定确定。
明列依据与办理记录核对
-/
def check_0a720ed8e961_39 : Rule :=
  ⟨"本条例中水文监测、水文测站、国家基本水文测站、国家重要水文测站、专用水文测站、水文情报预报、水文监测设施、水文监测环境的含义", .record, .rule, "依照《中华人民共和国水文条例》规定", "确定"⟩
theorem rule_0a720ed8e961_39 (e : Evidence) :
    review check_0a720ed8e961_39 e = .matched ↔ confirmed check_0a720ed8e961_39 e :=
  matched_iff check_0a720ed8e961_39 e
example : tests check_0a720ed8e961_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第十八条（节选）　河长制牵头单位依照有关规定，协助相应河长做好河长制相关工作。
明列依据与办理记录核对
-/
def check_f39c581669da_18 : Rule :=
  ⟨"河长制牵头单位", .record, .rule, "依照有关规定", "协助相应河长做好河长制相关工作"⟩
theorem rule_f39c581669da_18 (e : Evidence) :
    review check_f39c581669da_18 e = .matched ↔ confirmed check_f39c581669da_18 e :=
  matched_iff check_f39c581669da_18 e
example : tests check_f39c581669da_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十条（节选）　经营者向消费者提供商品或者服务，应当依照《中华人民共和国消费者权益保护法》、《中华人民共和国产品质量法》等有关法律、法规和本条例的规定履行义务。
明列依据与办理记录核对
-/
def check_04601ef9c3f2_10 : Rule :=
  ⟨"经营者向消费者提供商品或者服务，", .duty, .rule, "依照《中华人民共和国消费者权益保护法》、《中华人民共和国产品质量法》等有关法律、法规和本条例的规定", "履行义务"⟩
theorem rule_04601ef9c3f2_10 (e : Evidence) :
    review check_04601ef9c3f2_10 e = .matched ↔ confirmed check_04601ef9c3f2_10 e :=
  matched_iff check_04601ef9c3f2_10 e
example : tests check_04601ef9c3f2_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第六条（节选）　修改港口总体规划按照编制程序办理。
明列依据与办理记录核对
-/
def check_cc0e1a55e400_6 : Rule :=
  ⟨"修改港口总体规划", .record, .process, "按照编制程序", "办理"⟩
theorem rule_cc0e1a55e400_6 (e : Evidence) :
    review check_cc0e1a55e400_6 e = .matched ↔ confirmed check_cc0e1a55e400_6 e :=
  matched_iff check_cc0e1a55e400_6 e
example : tests check_cc0e1a55e400_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第二十二条（节选）　湿地自然保护区的建立和管理按照自然保护区管理有关规定执行。
明列依据与办理记录核对
-/
def check_9640681e89ec_22 : Rule :=
  ⟨"湿地自然保护区的建立和管理", .record, .rule, "按照自然保护区管理有关规定", "执行"⟩
theorem rule_9640681e89ec_22 (e : Evidence) :
    review check_9640681e89ec_22 e = .matched ↔ confirmed check_9640681e89ec_22 e :=
  matched_iff check_9640681e89ec_22 e
example : tests check_9640681e89ec_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第二十三条（节选）　在主体工程设计阶段，建设单位应当按照生态环境影响报告书或者报告表及其批准书规定，完成生态环境保护设施设计，
明列依据与办理记录核对
-/
def check_35b3ceb95a12_23 : Rule :=
  ⟨"在主体工程设计阶段，建设单位", .duty, .rule, "按照生态环境影响报告书或者报告表及其批准书规定", "完成生态环境保护设施设计"⟩
theorem rule_35b3ceb95a12_23 (e : Evidence) :
    review check_35b3ceb95a12_23 e = .matched ↔ confirmed check_35b3ceb95a12_23 e :=
  matched_iff check_35b3ceb95a12_23 e
example : tests check_35b3ceb95a12_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十八条（节选）　市、区县（自治县）人民政府应当按照节约资源、保护生态环境与保障生产生活安全的要求，在生产、流通、消费等领域建立促进生活垃圾源头减量的工作机制。
明列依据与办理记录核对
-/
def check_087a2ec4ec71_18 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, .requirement, "按照节约资源、保护生态环境与保障生产生活安全的要求", "在生产、流通、消费等领域建立促进生活垃圾源头减量的工作机制"⟩
theorem rule_087a2ec4ec71_18 (e : Evidence) :
    review check_087a2ec4ec71_18 e = .matched ↔ confirmed check_087a2ec4ec71_18 e :=
  matched_iff check_087a2ec4ec71_18 e
example : tests check_087a2ec4ec71_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十九条（节选）　从事工艺、设备、产品及包装物设计，应当按照减少资源消耗和废物产生的要求，优先选择采用易回收、易拆解、易降解、无毒无害或者低毒低害的材料和设计方案，
明列依据与办理记录核对
-/
def check_087a2ec4ec71_19 : Rule :=
  ⟨"从事工艺、设备、产品及包装物设计，", .duty, .requirement, "按照减少资源消耗和废物产生的要求", "优先选择采用易回收、易拆解、易降解、无毒无害或者低毒低害的材料和设计方案"⟩
theorem rule_087a2ec4ec71_19 (e : Evidence) :
    review check_087a2ec4ec71_19 e = .matched ↔ confirmed check_087a2ec4ec71_19 e :=
  matched_iff check_087a2ec4ec71_19 e
example : tests check_087a2ec4ec71_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十四条（节选）　对科学技术基金捐赠，按照有关规定享受优惠政策。
明列依据与办理记录核对
-/
def check_5d8cb914bc4c_54 : Rule :=
  ⟨"对科学技术基金捐赠，", .record, .rule, "按照有关规定", "享受优惠政策"⟩
theorem rule_5d8cb914bc4c_54 (e : Evidence) :
    review check_5d8cb914bc4c_54 e = .matched ↔ confirmed check_5d8cb914bc4c_54 e :=
  matched_iff check_5d8cb914bc4c_54 e
example : tests check_5d8cb914bc4c_54 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第五条（节选）　国务院交通运输主管部门在本市设立的海事管理机构（以下简称海事管理机构）和交通运输主管部门按照职责分工，对船舶污染防治实施监督管理。
明列依据与办理记录核对
-/
def check_f2ca92bce3e8_5 : Rule :=
  ⟨"国务院交通运输主管部门在本市设立的海事管理机构（以下简称海事管理机构）和交通运输主管部门", .record, .division, "按照职责分工", "对船舶污染防治实施监督管理"⟩
theorem rule_f2ca92bce3e8_5 (e : Evidence) :
    review check_f2ca92bce3e8_5 e = .matched ↔ confirmed check_f2ca92bce3e8_5 e :=
  matched_iff check_f2ca92bce3e8_5 e
example : tests check_f2ca92bce3e8_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第十七条（节选）　《蚕种生产许可证》和《蚕种冷藏许可证》由市蚕种管理机构根据全市蚕种需求总量和本条例第十八条、第十九条规定审查，
明列依据与办理记录核对
-/
def check_bc4b0a915e8e_17 : Rule :=
  ⟨"《蚕种生产许可证》和《蚕种冷藏许可证》由市蚕种管理机构", .record, .rule, "根据全市蚕种需求总量和本条例第十八条、第十九条规定", "审查"⟩
theorem rule_bc4b0a915e8e_17 (e : Evidence) :
    review check_bc4b0a915e8e_17 e = .matched ↔ confirmed check_bc4b0a915e8e_17 e :=
  matched_iff check_bc4b0a915e8e_17 e
example : tests check_bc4b0a915e8e_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第六条（节选）　行政规范性文件登记审查工作按照市人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_aef139b56dc8_6 : Rule :=
  ⟨"行政规范性文件登记审查工作", .record, .rule, "按照市人民政府有关规定", "执行"⟩
theorem rule_aef139b56dc8_6 (e : Evidence) :
    review check_aef139b56dc8_6 e = .matched ↔ confirmed check_aef139b56dc8_6 e :=
  matched_iff check_aef139b56dc8_6 e
example : tests check_aef139b56dc8_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第六条（节选）　国家法定计量单位的名称、符号按照国务院有关规定执行。
明列依据与办理记录核对
-/
def check_450c84cac489_6 : Rule :=
  ⟨"国家法定计量单位的名称、符号", .record, .rule, "按照国务院有关规定", "执行"⟩
theorem rule_450c84cac489_6 (e : Evidence) :
    review check_450c84cac489_6 e = .matched ↔ confirmed check_450c84cac489_6 e :=
  matched_iff check_450c84cac489_6 e
example : tests check_450c84cac489_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第十五条（节选）　使用强制检定工作计量器具的单位和个人，应当按规定向当地县级以上质量技术监督行政管理部门指定的法定计量检定机构或者授权的计量检定机构（以下合称计量检定机构）申请周期检定或者首次强制检定。
明列依据与办理记录核对
-/
def check_450c84cac489_15 : Rule :=
  ⟨"使用强制检定工作计量器具的单位和个人，", .duty, .rule, "按规定", "向当地县级以上质量技术监督行政管理部门指定的法定计量检定机构或者授权的计量检定机构（以下合称计量检定机构）申请周期检定或者首次强制检定"⟩
theorem rule_450c84cac489_15 (e : Evidence) :
    review check_450c84cac489_15 e = .matched ↔ confirmed check_450c84cac489_15 e :=
  matched_iff check_450c84cac489_15 e
example : tests check_450c84cac489_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第六十条（节选）　住房城乡建设、交通运输、经济信息、规划自然资源、生态环境、城市管理、水利、能源、通信管理等部门根据各自职责，做好安全保护区内建设以及施工作业的监管工作，
明列依据与办理记录核对
-/
def check_ffbbccced29c_60 : Rule :=
  ⟨"住房城乡建设、交通运输、经济信息、规划自然资源、生态环境、城市管理、水利、能源、通信管理等部门", .record, .division, "根据各自职责", "做好安全保护区内建设以及施工作业的监管工作"⟩
theorem rule_ffbbccced29c_60 (e : Evidence) :
    review check_ffbbccced29c_60 e = .matched ↔ confirmed check_ffbbccced29c_60 e :=
  matched_iff check_ffbbccced29c_60 e
example : tests check_ffbbccced29c_60 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第九十五条（节选）　公共汽车客运的经营和管理按照有关规定执行。
明列依据与办理记录核对
-/
def check_054a00526d21_95 : Rule :=
  ⟨"公共汽车客运的经营和管理", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_054a00526d21_95 (e : Evidence) :
    review check_054a00526d21_95 e = .matched ↔ confirmed check_054a00526d21_95 e :=
  matched_iff check_054a00526d21_95 e
example : tests check_054a00526d21_95 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三十七条（节选）　经营快递业务应当按照《中华人民共和国邮政法》的规定，取得快递业务经营许可。
明列依据与办理记录核对
-/
def check_579a902cfc87_37 : Rule :=
  ⟨"经营快递业务", .duty, .rule, "按照《中华人民共和国邮政法》的规定", "取得快递业务经营许可"⟩
theorem rule_579a902cfc87_37 (e : Evidence) :
    review check_579a902cfc87_37 e = .matched ↔ confirmed check_579a902cfc87_37 e :=
  matched_iff check_579a902cfc87_37 e
example : tests check_579a902cfc87_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第三十一条（节选）　地震、建设、交通、铁路、水利、电力等有关部门按照职责分工，加强对抗震设防要求执行情况、地震安全性评价工作和工程建设强制性标准的监督检查。
明列依据与办理记录核对
-/
def check_552d0ab6a9d8_31 : Rule :=
  ⟨"地震、建设、交通、铁路、水利、电力等有关部门", .record, .division, "按照职责分工", "加强对抗震设防要求执行情况、地震安全性评价工作和工程建设强制性标准的监督检查"⟩
theorem rule_552d0ab6a9d8_31 (e : Evidence) :
    review check_552d0ab6a9d8_31 e = .matched ↔ confirmed check_552d0ab6a9d8_31 e :=
  matched_iff check_552d0ab6a9d8_31 e
example : tests check_552d0ab6a9d8_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
