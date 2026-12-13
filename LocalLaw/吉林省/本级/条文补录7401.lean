import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第八条（节选）　按照国家粮食安全战略要求，全面落实粮食安全省长责任制，
明列依据与办理记录核对
-/
def check_445e192f3103_8 : Rule :=
  ⟨"", .record, .requirement, "按照国家粮食安全战略要求", "全面落实粮食安全省长责任制"⟩
theorem rule_445e192f3103_8 (e : Evidence) :
    review check_445e192f3103_8 e = .matched ↔ confirmed check_445e192f3103_8 e :=
  matched_iff check_445e192f3103_8 e
example : tests check_445e192f3103_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织依照法律、法规、规章及其章程规定组织开展公益性就业服务，
明列依据与办理记录核对
-/
def check_e3d8dc5376ba_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .record, .rule, "依照法律、法规、规章及其章程规定", "组织开展公益性就业服务"⟩
theorem rule_e3d8dc5376ba_6 (e : Evidence) :
    review check_e3d8dc5376ba_6 e = .matched ↔ confirmed check_e3d8dc5376ba_6 e :=
  matched_iff check_e3d8dc5376ba_6 e
example : tests check_e3d8dc5376ba_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第九条（节选）　常委会组成人员要遵守民主集中制原则，依法按照程序履行职责，
明列依据与办理记录核对
-/
def check_f9c75906eda6_9 : Rule :=
  ⟨"常委会组成人员要遵守民主集中制原则，依法", .record, .process, "按照程序", "履行职责"⟩
theorem rule_f9c75906eda6_9 (e : Evidence) :
    review check_f9c75906eda6_9 e = .matched ↔ confirmed check_f9c75906eda6_9 e :=
  matched_iff check_f9c75906eda6_9 e
example : tests check_f9c75906eda6_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第二十七条（节选）　农业机械驾驶培训收费标准按照省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_5659c0141131_27 : Rule :=
  ⟨"农业机械驾驶培训收费标准", .record, .rule, "按照省人民政府有关规定", "执行"⟩
theorem rule_5659c0141131_27 (e : Evidence) :
    review check_5659c0141131_27 e = .matched ↔ confirmed check_5659c0141131_27 e :=
  matched_iff check_5659c0141131_27 e
example : tests check_5659c0141131_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第三十一条（节选）　拖拉机、联合收割机应当按国家规定进行检验，
明列依据与办理记录核对
-/
def check_5659c0141131_31 : Rule :=
  ⟨"拖拉机、联合收割机", .duty, .rule, "按国家规定", "进行检验"⟩
theorem rule_5659c0141131_31 (e : Evidence) :
    review check_5659c0141131_31 e = .matched ↔ confirmed check_5659c0141131_31 e :=
  matched_iff check_5659c0141131_31 e
example : tests check_5659c0141131_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第十八条（节选）　兴建农村水利工程应当依据流域或区域规划，履行建设程序，
明列依据与办理记录核对
-/
def check_0499cfb75e65_18 : Rule :=
  ⟨"兴建农村水利工程", .duty, .plan, "依据流域或区域规划", "履行建设程序"⟩
theorem rule_0499cfb75e65_18 (e : Evidence) :
    review check_0499cfb75e65_18 e = .matched ↔ confirmed check_0499cfb75e65_18 e :=
  matched_iff check_0499cfb75e65_18 e
example : tests check_0499cfb75e65_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十七条（节选）　抗旱任务较重的县级人民政府水行政主管部门设立的抗旱服务机构，按省有关规定开展抗旱有偿服务工作。
明列依据与办理记录核对
-/
def check_0499cfb75e65_27 : Rule :=
  ⟨"抗旱任务较重的县级人民政府水行政主管部门设立的抗旱服务机构，", .record, .rule, "按省有关规定", "开展抗旱有偿服务工作"⟩
theorem rule_0499cfb75e65_27 (e : Evidence) :
    review check_0499cfb75e65_27 e = .matched ↔ confirmed check_0499cfb75e65_27 e :=
  matched_iff check_0499cfb75e65_27 e
example : tests check_0499cfb75e65_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十一条（节选）　公积金应当按有关法律、法规规定提取、管理和使用。
明列依据与办理记录核对
-/
def check_4837add5bd72_31 : Rule :=
  ⟨"公积金", .duty, .rule, "按有关法律、法规规定", "提取、管理和使用"⟩
theorem rule_4837add5bd72_31 (e : Evidence) :
    review check_4837add5bd72_31 e = .matched ↔ confirmed check_4837add5bd72_31 e :=
  matched_iff check_4837add5bd72_31 e
example : tests check_4837add5bd72_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第十五条（节选）　劳动保障监察以日常巡查、审查用人单位按照要求报送的书面材料以及接受举报投诉等形式进行。
明列依据与办理记录核对
-/
def check_83574a9fca6b_15 : Rule :=
  ⟨"劳动保障监察以日常巡查、审查用人单位", .record, .requirement, "按照要求", "报送的书面材料以及接受举报投诉等形式进行"⟩
theorem rule_83574a9fca6b_15 (e : Evidence) :
    review check_83574a9fca6b_15 e = .matched ↔ confirmed check_83574a9fca6b_15 e :=
  matched_iff check_83574a9fca6b_15 e
example : tests check_83574a9fca6b_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十八条（节选）　博物馆开展陈列展览策划、教育项目设计、文创产品研发取得的事业收入、经营收入和其他收入等，按规定纳入本单位预算统一管理，
明列依据与办理记录核对
-/
def check_c585ace03d55_48 : Rule :=
  ⟨"博物馆开展陈列展览策划、教育项目设计、文创产品研发取得的事业收入、经营收入和其他收入等，", .record, .rule, "按规定", "纳入本单位预算统一管理"⟩
theorem rule_c585ace03d55_48 (e : Evidence) :
    review check_c585ace03d55_48 e = .matched ↔ confirmed check_c585ace03d55_48 e :=
  matched_iff check_c585ace03d55_48 e
example : tests check_c585ace03d55_48 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第六条（节选）　县级以上人民政府发展改革、自然资源、卫生健康、住房城乡建设、农业农村、林业草原、渔业渔政等有关部门按照职责分工，做好城镇饮用水水源保护的相关工作。
明列依据与办理记录核对
-/
def check_38d11e89674b_6 : Rule :=
  ⟨"县级以上人民政府发展改革、自然资源、卫生健康、住房城乡建设、农业农村、林业草原、渔业渔政等有关部门", .record, .division, "按照职责分工", "做好城镇饮用水水源保护的相关工作"⟩
theorem rule_38d11e89674b_6 (e : Evidence) :
    review check_38d11e89674b_6 e = .matched ↔ confirmed check_38d11e89674b_6 e :=
  matched_iff check_38d11e89674b_6 e
example : tests check_38d11e89674b_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十二条（节选）　省人民政府按照国家要求建立公共数据、企业数据、个人数据分类分级确权授权制度，
明列依据与办理记录核对
-/
def check_d64efb7df639_22 : Rule :=
  ⟨"省人民政府", .record, .requirement, "按照国家要求", "建立公共数据、企业数据、个人数据分类分级确权授权制度"⟩
theorem rule_d64efb7df639_22 (e : Evidence) :
    review check_d64efb7df639_22 e = .matched ↔ confirmed check_d64efb7df639_22 e :=
  matched_iff check_d64efb7df639_22 e
example : tests check_d64efb7df639_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第六十条（节选）　本省行政区域内中外合作举办学前教育的，按照《中华人民共和国中外合作办学条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_fa9cb7ce2361_60 : Rule :=
  ⟨"本省行政区域内中外合作举办学前教育的，", .record, .rule, "按照《中华人民共和国中外合作办学条例》的有关规定", "执行"⟩
theorem rule_fa9cb7ce2361_60 (e : Evidence) :
    review check_fa9cb7ce2361_60 e = .matched ↔ confirmed check_fa9cb7ce2361_60 e :=
  matched_iff check_fa9cb7ce2361_60 e
example : tests check_fa9cb7ce2361_60 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十三条（节选）　地方各级人民代表大会代表有权依照法定程序，书面向本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席提议临时召集本级人民代表大会会议。
明列依据与可选行为核对
-/
def check_1ff4c66268bc_33 : Rule :=
  ⟨"地方各级人民代表大会代表", .right, .process, "依照法定程序", "书面向本级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席提议临时召集本级人民代表大会会议"⟩
theorem rule_1ff4c66268bc_33 (e : Evidence) :
    review check_1ff4c66268bc_33 e = .matched ↔ confirmed check_1ff4c66268bc_33 e :=
  matched_iff check_1ff4c66268bc_33 e
example : tests check_1ff4c66268bc_33 =
    [.matched, .outside, .pending, .notExercised, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第八条（节选）　人民代表大会专门委员会或者常务委员会工作机构，根据监督法第九条的规定，于每年十一月下旬提出下一年度听取和审议本级人民政府、人民法院和人民检察院专项工作报告的议题建议。
明列依据与办理记录核对
-/
def check_8c311be551e7_8 : Rule :=
  ⟨"人民代表大会专门委员会或者常务委员会工作机构，", .record, .rule, "根据监督法第九条的规定", "于每年十一月下旬提出下一年度听取和审议本级人民政府、人民法院和人民检察院专项工作报告的议题建议"⟩
theorem rule_8c311be551e7_8 (e : Evidence) :
    review check_8c311be551e7_8 e = .matched ↔ confirmed check_8c311be551e7_8 e :=
  matched_iff check_8c311be551e7_8 e
example : tests check_8c311be551e7_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十三条（节选）　专门委员会或者常务委员会工作机构，根据监督法第九条的规定，于每年十一月下旬提出下一年度执法检查的议题建议。
明列依据与办理记录核对
-/
def check_8c311be551e7_33 : Rule :=
  ⟨"专门委员会或者常务委员会工作机构，", .record, .rule, "根据监督法第九条的规定", "于每年十一月下旬提出下一年度执法检查的议题建议"⟩
theorem rule_8c311be551e7_33 (e : Evidence) :
    review check_8c311be551e7_33 e = .matched ↔ confirmed check_8c311be551e7_33 e :=
  matched_iff check_8c311be551e7_33 e
example : tests check_8c311be551e7_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十二条（节选）　归侨、侨眷用侨汇购买城市住房，按照有关规定，允许其本人或者亲属一户户口迁入其房屋所在城市。
明列依据与办理记录核对
-/
def check_76896c41a232_12 : Rule :=
  ⟨"归侨、侨眷用侨汇购买城市住房，", .record, .rule, "按照有关规定", "允许其本人或者亲属一户户口迁入其房屋所在城市"⟩
theorem rule_76896c41a232_12 (e : Evidence) :
    review check_76896c41a232_12 e = .matched ↔ confirmed check_76896c41a232_12 e :=
  matched_iff check_76896c41a232_12 e
example : tests check_76896c41a232_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三条（节选）　建设工程勘察是指根据建设工程要求，查明、分析、评价建设场地的地质地理环境特征和岩土工程条件，
明列依据与办理记录核对
-/
def check_35b941641280_3 : Rule :=
  ⟨"建设工程勘察是指", .record, .requirement, "根据建设工程要求", "查明、分析、评价建设场地的地质地理环境特征和岩土工程条件"⟩
theorem rule_35b941641280_3 (e : Evidence) :
    review check_35b941641280_3 e = .matched ↔ confirmed check_35b941641280_3 e :=
  matched_iff check_35b941641280_3 e
example : tests check_35b941641280_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第三十一条（节选）　镇的散居少数民族工作按照城市散居少数民族工作的有关条款规定执行。
明列依据与办理记录核对
-/
def check_510bd08061f5_31 : Rule :=
  ⟨"镇的散居少数民族工作", .record, .rule, "按照城市散居少数民族工作的有关条款规定", "执行"⟩
theorem rule_510bd08061f5_31 (e : Evidence) :
    review check_510bd08061f5_31 e = .matched ↔ confirmed check_510bd08061f5_31 e :=
  matched_iff check_510bd08061f5_31 e
example : tests check_510bd08061f5_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第十八条（节选）　无线电爱好者设置、使用业余无线电台（站），按照国家有关业余无线电台（站）管理的规定办理。
明列依据与办理记录核对
-/
def check_f7d5f7ad694b_18 : Rule :=
  ⟨"无线电爱好者设置、使用业余无线电台（站），", .record, .rule, "按照国家有关业余无线电台（站）管理的规定", "办理"⟩
theorem rule_f7d5f7ad694b_18 (e : Evidence) :
    review check_f7d5f7ad694b_18 e = .matched ↔ confirmed check_f7d5f7ad694b_18 e :=
  matched_iff check_f7d5f7ad694b_18 e
example : tests check_f7d5f7ad694b_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第四十七条（节选）　省人民政府水行政主管部门按照职责分工，统筹水利工程供水能力和供水任务，
明列依据与办理记录核对
-/
def check_d30df981da4e_47 : Rule :=
  ⟨"省人民政府水行政主管部门", .record, .division, "按照职责分工", "统筹水利工程供水能力和供水任务"⟩
theorem rule_d30df981da4e_47 (e : Evidence) :
    review check_d30df981da4e_47 e = .matched ↔ confirmed check_d30df981da4e_47 e :=
  matched_iff check_d30df981da4e_47 e
example : tests check_d30df981da4e_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十四条（节选）　外省过境运输木材，按起运省（自治区、直辖市）有关规定执行。
明列依据与办理记录核对
-/
def check_686679d1da66_44 : Rule :=
  ⟨"外省过境运输木材，", .record, .rule, "按起运省（自治区、直辖市）有关规定", "执行"⟩
theorem rule_686679d1da66_44 (e : Evidence) :
    review check_686679d1da66_44 e = .matched ↔ confirmed check_686679d1da66_44 e :=
  matched_iff check_686679d1da66_44 e
example : tests check_686679d1da66_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第十六条（节选）　按照国家有关规定开展民族团结进步创建工作，
明列依据与办理记录核对
-/
def check_a981f432ac65_16 : Rule :=
  ⟨"", .record, .rule, "按照国家有关规定", "开展民族团结进步创建工作"⟩
theorem rule_a981f432ac65_16 (e : Evidence) :
    review check_a981f432ac65_16 e = .matched ↔ confirmed check_a981f432ac65_16 e :=
  matched_iff check_a981f432ac65_16 e
example : tests check_a981f432ac65_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十四条（节选）　县级以上人民政府根据需要，确定河湖长制成员单位，
实际情况和需要核对
-/
def check_9a0e18412545_14 : Rule :=
  ⟨"县级以上人民政府", .record, .need, "根据需要", "确定河湖长制成员单位"⟩
theorem rule_9a0e18412545_14 (e : Evidence) :
    review check_9a0e18412545_14 e = .matched ↔ confirmed check_9a0e18412545_14 e :=
  matched_iff check_9a0e18412545_14 e
example : tests check_9a0e18412545_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十九条（节选）　需要上级河湖长、河湖长制成员单位解决和处理出现的问题、依法查处违法行为的，按照规定履行报告职责；
明列依据与办理记录核对
-/
def check_9a0e18412545_19 : Rule :=
  ⟨"需要上级河湖长、河湖长制成员单位解决和处理出现的问题、依法查处违法行为的，", .record, .rule, "按照规定", "履行报告职责"⟩
theorem rule_9a0e18412545_19 (e : Evidence) :
    review check_9a0e18412545_19 e = .matched ↔ confirmed check_9a0e18412545_19 e :=
  matched_iff check_9a0e18412545_19 e
example : tests check_9a0e18412545_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第五条（节选）　其他有关部门和单位按照各自职责，做好献血相关工作。
明列依据与办理记录核对
-/
def check_470db5baf8b0_5 : Rule :=
  ⟨"其他有关部门和单位", .record, .division, "按照各自职责", "做好献血相关工作"⟩
theorem rule_470db5baf8b0_5 (e : Evidence) :
    review check_470db5baf8b0_5 e = .matched ↔ confirmed check_470db5baf8b0_5 e :=
  matched_iff check_470db5baf8b0_5 e
example : tests check_470db5baf8b0_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第六十五条（节选）　按照国家有关规定建立省级生态环境保护督察制度，
明列依据与办理记录核对
-/
def check_e8d0998cc9fc_65 : Rule :=
  ⟨"", .record, .rule, "按照国家有关规定", "建立省级生态环境保护督察制度"⟩
theorem rule_e8d0998cc9fc_65 (e : Evidence) :
    review check_e8d0998cc9fc_65 e = .matched ↔ confirmed check_e8d0998cc9fc_65 e :=
  matched_iff check_e8d0998cc9fc_65 e
example : tests check_e8d0998cc9fc_65 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第十一条（节选）　生猪定点屠宰厂由设区的市级人民政府根据畜禽屠宰行业发展规划，组织畜禽屠宰、生态环境等有关部门，
明列依据与办理记录核对
-/
def check_4345d502c9a6_11 : Rule :=
  ⟨"生猪定点屠宰厂由设区的市级人民政府", .record, .plan, "根据畜禽屠宰行业发展规划", "组织畜禽屠宰、生态环境等有关部门"⟩
theorem rule_4345d502c9a6_11 (e : Evidence) :
    review check_4345d502c9a6_11 e = .matched ↔ confirmed check_4345d502c9a6_11 e :=
  matched_iff check_4345d502c9a6_11 e
example : tests check_4345d502c9a6_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第十二条（节选）　县级人民政府根据畜禽屠宰行业发展规划，组织畜禽屠宰、生态环境等有关部门进行现场核查，
明列依据与办理记录核对
-/
def check_4345d502c9a6_12 : Rule :=
  ⟨"县级人民政府", .record, .plan, "根据畜禽屠宰行业发展规划", "组织畜禽屠宰、生态环境等有关部门进行现场核查"⟩
theorem rule_4345d502c9a6_12 (e : Evidence) :
    review check_4345d502c9a6_12 e = .matched ↔ confirmed check_4345d502c9a6_12 e :=
  matched_iff check_4345d502c9a6_12 e
example : tests check_4345d502c9a6_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第四十二条（节选）　探矿权、采矿权使用费和探矿权最低勘查投入按国务院有关规定办理。
明列依据与办理记录核对
-/
def check_14d6367da2ce_42 : Rule :=
  ⟨"探矿权、采矿权使用费和探矿权最低勘查投入", .record, .rule, "按国务院有关规定", "办理"⟩
theorem rule_14d6367da2ce_42 (e : Evidence) :
    review check_14d6367da2ce_42 e = .matched ↔ confirmed check_14d6367da2ce_42 e :=
  matched_iff check_14d6367da2ce_42 e
example : tests check_14d6367da2ce_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第五十一条（节选）　不缴纳矿产资源补偿费的，按国家和省有关规定处理。
明列依据与办理记录核对
-/
def check_14d6367da2ce_51 : Rule :=
  ⟨"不缴纳矿产资源补偿费的，", .record, .rule, "按国家和省有关规定", "处理"⟩
theorem rule_14d6367da2ce_51 (e : Evidence) :
    review check_14d6367da2ce_51 e = .matched ↔ confirmed check_14d6367da2ce_51 e :=
  matched_iff check_14d6367da2ce_51 e
example : tests check_14d6367da2ce_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第三十条（节选）　对做出突出贡献的科学技术团体、科学技术工作者、科学技术普及工作者和科协及其所属科学技术团体的专职、兼职人员，按规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_574836463789_30 : Rule :=
  ⟨"对做出突出贡献的科学技术团体、科学技术工作者、科学技术普及工作者和科协及其所属科学技术团体的专职、兼职人员，", .record, .rule, "按规定", "给予表彰和奖励"⟩
theorem rule_574836463789_30 (e : Evidence) :
    review check_574836463789_30 e = .matched ↔ confirmed check_574836463789_30 e :=
  matched_iff check_574836463789_30 e
example : tests check_574836463789_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第九条（节选）　个人会员与团体会员依照中国红十字会章程等有关规定，享有会员权利并承担相应义务。
明列依据与办理记录核对
-/
def check_bdbe34b4f9a2_9 : Rule :=
  ⟨"个人会员与团体会员", .record, .rule, "依照中国红十字会章程等有关规定", "享有会员权利并承担相应义务"⟩
theorem rule_bdbe34b4f9a2_9 (e : Evidence) :
    review check_bdbe34b4f9a2_9 e = .matched ↔ confirmed check_bdbe34b4f9a2_9 e :=
  matched_iff check_bdbe34b4f9a2_9 e
example : tests check_bdbe34b4f9a2_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三十五条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和其他组织应当根据实际情况，以重大历史事件和重要历史人物纪念日、中华民族传统节日、国家公祭仪式等为契机，
实际情况和需要核对
-/
def check_72d025b3457e_35 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和其他组织", .duty, .circumstance, "根据实际情况", "以重大历史事件和重要历史人物纪念日、中华民族传统节日、国家公祭仪式等为契机"⟩
theorem rule_72d025b3457e_35 (e : Evidence) :
    review check_72d025b3457e_35 e = .matched ↔ confirmed check_72d025b3457e_35 e :=
  matched_iff check_72d025b3457e_35 e
example : tests check_72d025b3457e_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十二条（节选）　各级人民政府的林业和草原、城市绿化主管部门要根据总体绿化规划，编制年度实施计划，
明列依据与办理记录核对
-/
def check_7d0bac280339_12 : Rule :=
  ⟨"各级人民政府的林业和草原、城市绿化主管部门要", .record, .plan, "根据总体绿化规划", "编制年度实施计划"⟩
theorem rule_7d0bac280339_12 (e : Evidence) :
    review check_7d0bac280339_12 e = .matched ↔ confirmed check_7d0bac280339_12 e :=
  matched_iff check_7d0bac280339_12 e
example : tests check_7d0bac280339_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十六条（节选）　各森林经营单位、林木所有者和花、草经营管理单位，要按照有关规定加强对林木、花、草的保护管理工作，
明列依据与办理记录核对
-/
def check_7d0bac280339_26 : Rule :=
  ⟨"各森林经营单位、林木所有者和花、草经营管理单位，要", .record, .rule, "按照有关规定", "加强对林木、花、草的保护管理工作"⟩
theorem rule_7d0bac280339_26 (e : Evidence) :
    review check_7d0bac280339_26 e = .matched ↔ confirmed check_7d0bac280339_26 e :=
  matched_iff check_7d0bac280339_26 e
example : tests check_7d0bac280339_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门根据经济社会发展情况和老年人的特殊需要，制定优待老年人的办法，
实际情况和需要核对
-/
def check_d20e77ef9e0b_43 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .record, .need, "根据经济社会发展情况和老年人的特殊需要", "制定优待老年人的办法"⟩
theorem rule_d20e77ef9e0b_43 (e : Evidence) :
    review check_d20e77ef9e0b_43 e = .matched ↔ confirmed check_d20e77ef9e0b_43 e :=
  matched_iff check_d20e77ef9e0b_43 e
example : tests check_d20e77ef9e0b_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第二十八条（节选）　参与校企合作的学校和企业按照国家法律法规和有关规定，享受相关财政、税收和用地等优惠政策。
明列依据与办理记录核对
-/
def check_0cf2fb8e93ea_28 : Rule :=
  ⟨"参与校企合作的学校和企业", .record, .rule, "按照国家法律法规和有关规定", "享受相关财政、税收和用地等优惠政策"⟩
theorem rule_0cf2fb8e93ea_28 (e : Evidence) :
    review check_0cf2fb8e93ea_28 e = .matched ↔ confirmed check_0cf2fb8e93ea_28 e :=
  matched_iff check_0cf2fb8e93ea_28 e
example : tests check_0cf2fb8e93ea_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第十三条（节选）　职业学校和职业培训机构的设立、变更和终止，按照国家和省政府的有关规定执行。
明列依据与办理记录核对
-/
def check_828c7e744b38_13 : Rule :=
  ⟨"职业学校和职业培训机构的设立、变更和终止，", .record, .rule, "按照国家和省政府的有关规定", "执行"⟩
theorem rule_828c7e744b38_13 (e : Evidence) :
    review check_828c7e744b38_13 e = .matched ↔ confirmed check_828c7e744b38_13 e :=
  matched_iff check_828c7e744b38_13 e
example : tests check_828c7e744b38_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第四十四条（节选）　纳入计划用水管理的用水户经县级以上人民政府节约用水主管部门考核合格后，按照有关规定提取节水奖。
明列依据与办理记录核对
-/
def check_79cf5b887d7a_44 : Rule :=
  ⟨"纳入计划用水管理的用水户经县级以上人民政府节约用水主管部门考核合格后，", .record, .rule, "按照有关规定", "提取节水奖"⟩
theorem rule_79cf5b887d7a_44 (e : Evidence) :
    review check_79cf5b887d7a_44 e = .matched ↔ confirmed check_79cf5b887d7a_44 e :=
  matched_iff check_79cf5b887d7a_44 e
example : tests check_79cf5b887d7a_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第四十一条（节选）　依法成立的快递行业协会，依照法律、法规及其章程规定，制定快递行业规范，
明列依据与办理记录核对
-/
def check_efd5e265efff_41 : Rule :=
  ⟨"依法成立的快递行业协会，", .record, .rule, "依照法律、法规及其章程规定", "制定快递行业规范"⟩
theorem rule_efd5e265efff_41 (e : Evidence) :
    review check_efd5e265efff_41 e = .matched ↔ confirmed check_efd5e265efff_41 e :=
  matched_iff check_efd5e265efff_41 e
example : tests check_efd5e265efff_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第十二条（节选）　铁路线路安全保护区的划定，按照《铁路安全管理条例》等法律、行政法规和国家有关规定执行。
明列依据与办理记录核对
-/
def check_72b5d14dd88c_12 : Rule :=
  ⟨"铁路线路安全保护区的划定，", .record, .rule, "按照《铁路安全管理条例》等法律、行政法规和国家有关规定", "执行"⟩
theorem rule_72b5d14dd88c_12 (e : Evidence) :
    review check_72b5d14dd88c_12 e = .matched ↔ confirmed check_72b5d14dd88c_12 e :=
  matched_iff check_72b5d14dd88c_12 e
example : tests check_72b5d14dd88c_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十七条（节选）　虚报、瞒报、伪造、篡改洪涝灾害统计资料的，依照《中华人民共和国统计法》及《吉林省统计管理条例》的有关规定处理。
明列依据与办理记录核对
-/
def check_b7f3355d82a7_47 : Rule :=
  ⟨"虚报、瞒报、伪造、篡改洪涝灾害统计资料的，", .record, .rule, "依照《中华人民共和国统计法》及《吉林省统计管理条例》的有关规定", "处理"⟩
theorem rule_b7f3355d82a7_47 (e : Evidence) :
    review check_b7f3355d82a7_47 e = .matched ↔ confirmed check_b7f3355d82a7_47 e :=
  matched_iff check_b7f3355d82a7_47 e
example : tests check_b7f3355d82a7_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第八条（节选）　发生森林、林木、林地权属争议时，按《中华人民共和国森林法》有关规定处理。
明列依据与办理记录核对
-/
def check_97747815740f_8 : Rule :=
  ⟨"发生森林、林木、林地权属争议时，", .record, .rule, "按《中华人民共和国森林法》有关规定", "处理"⟩
theorem rule_97747815740f_8 (e : Evidence) :
    review check_97747815740f_8 e = .matched ↔ confirmed check_97747815740f_8 e :=
  matched_iff check_97747815740f_8 e
example : tests check_97747815740f_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第十条（节选）　各级人民政府设立的开发区（工业园区）管委会、派出机构按照规定编制预算，
明列依据与办理记录核对
-/
def check_18f635aab24a_10 : Rule :=
  ⟨"各级人民政府设立的开发区（工业园区）管委会、派出机构", .record, .rule, "按照规定", "编制预算"⟩
theorem rule_18f635aab24a_10 (e : Evidence) :
    review check_18f635aab24a_10 e = .matched ↔ confirmed check_18f635aab24a_10 e :=
  matched_iff check_18f635aab24a_10 e
example : tests check_18f635aab24a_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第二十二条（节选）　开发区内的企业外汇的筹措和使用，按国家外汇管理的有关规定执行。
明列依据与办理记录核对
-/
def check_5cb5a7048bcc_22 : Rule :=
  ⟨"开发区内的企业外汇的筹措和使用，", .record, .rule, "按国家外汇管理的有关规定", "执行"⟩
theorem rule_5cb5a7048bcc_22 (e : Evidence) :
    review check_5cb5a7048bcc_22 e = .matched ↔ confirmed check_5cb5a7048bcc_22 e :=
  matched_iff check_5cb5a7048bcc_22 e
example : tests check_5cb5a7048bcc_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
