import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第五十五条（节选）　县级以上人民政府设立的专项资金、基金应当按照规定加大对乡村振兴的支持。
明示办理依据核对
-/
def check_27fb002d2d23_55 : Rule :=
  ⟨"县级以上人民政府设立的专项资金、基金应当", false, "按照规定", "加大对乡村振兴的支持", .rules, false⟩
theorem rule_27fb002d2d23_55 (e : Evidence) :
    review check_27fb002d2d23_55 e = .met ↔ observed check_27fb002d2d23_55 e :=
  met_iff check_27fb002d2d23_55 e
example : tests check_27fb002d2d23_55 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十二条（节选）　电力用户发用电工程建设与改造，应当按照规定程序向供电企业申报并办理相关手续；
明示办理依据核对
-/
def check_ceb74e470c72_32 : Rule :=
  ⟨"电力用户发用电工程建设与改造，应当", false, "按照规定程序", "向供电企业申报并办理相关手续", .process, false⟩
theorem rule_ceb74e470c72_32 (e : Evidence) :
    review check_ceb74e470c72_32 e = .met ↔ observed check_ceb74e470c72_32 e :=
  met_iff check_ceb74e470c72_32 e
example : tests check_ceb74e470c72_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第二十条（节选）　从事居家社区养老服务的组织应当按照规定办理登记或者备案，
明示办理依据核对
-/
def check_cc23b9ca1c1b_20 : Rule :=
  ⟨"从事居家社区养老服务的组织应当", false, "按照规定", "办理登记或者备案", .rules, false⟩
theorem rule_cc23b9ca1c1b_20 (e : Evidence) :
    review check_cc23b9ca1c1b_20 e = .met ↔ observed check_cc23b9ca1c1b_20 e :=
  met_iff check_cc23b9ca1c1b_20 e
example : tests check_cc23b9ca1c1b_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十七条（节选）　交付省人民代表大会或者常务委员会全体会议表决未获得通过的法规案，如果提案人认为确有必要制定该法规，可以按照法定程序重新提出，
可选办理依据核对
-/
def check_32091514bb1a_57 : Rule :=
  ⟨"交付省人民代表大会或者常务委员会全体会议表决未获得通过的法规案，如果提案人认为确有必要制定该法规，可以", true, "按照法定程序", "重新提出", .process, false⟩
theorem rule_32091514bb1a_57 (e : Evidence) :
    review check_32091514bb1a_57 e = .met ↔ observed check_32091514bb1a_57 e :=
  met_iff check_32091514bb1a_57 e
example : tests check_32091514bb1a_57 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第二十条（节选）　广播电台、电视台应当按照规定播放公益性广告。
明示办理依据核对
-/
def check_f2d1f22e0c42_20 : Rule :=
  ⟨"广播电台、电视台应当", false, "按照规定", "播放公益性广告", .rules, false⟩
theorem rule_f2d1f22e0c42_20 (e : Evidence) :
    review check_f2d1f22e0c42_20 e = .met ↔ observed check_f2d1f22e0c42_20 e :=
  met_iff check_f2d1f22e0c42_20 e
example : tests check_f2d1f22e0c42_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第十六条（节选）　建设单位交付的住宅工程应当按照规定向房屋产权所有人提供房屋使用说明书和工程质量保证书。
明示办理依据核对
-/
def check_40eb5e28222a_16 : Rule :=
  ⟨"建设单位交付的住宅工程应当", false, "按照规定", "向房屋产权所有人提供房屋使用说明书和工程质量保证书", .rules, false⟩
theorem rule_40eb5e28222a_16 (e : Evidence) :
    review check_40eb5e28222a_16 e = .met ↔ observed check_40eb5e28222a_16 e :=
  met_iff check_40eb5e28222a_16 e
example : tests check_40eb5e28222a_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十八条（节选）　机关、团体、企业事业单位和其他组织应当按照规定编制本单位档案分类方案、文件材料归档范围和档案保管期限表，
明示办理依据核对
-/
def check_bc9a48e43f00_18 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当", false, "按照规定", "编制本单位档案分类方案、文件材料归档范围和档案保管期限表", .rules, false⟩
theorem rule_bc9a48e43f00_18 (e : Evidence) :
    review check_bc9a48e43f00_18 e = .met ↔ observed check_bc9a48e43f00_18 e :=
  met_iff check_bc9a48e43f00_18 e
example : tests check_bc9a48e43f00_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第三十条（节选）　船员应当按照规定取得相应的船员适任证书。
明示办理依据核对
-/
def check_644bd831af48_30 : Rule :=
  ⟨"船员应当", false, "按照规定", "取得相应的船员适任证书", .rules, false⟩
theorem rule_644bd831af48_30 (e : Evidence) :
    review check_644bd831af48_30 e = .met ↔ observed check_644bd831af48_30 e :=
  met_iff check_644bd831af48_30 e
example : tests check_644bd831af48_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十四条（节选）　新设、改设、扩大入河排污口，应当按照规定报经有管辖权的生态环境主管部门或者国务院生态环境主管部门流域生态环境监督管理机构同意。
明示办理依据核对
-/
def check_e2029201b2bb_24 : Rule :=
  ⟨"新设、改设、扩大入河排污口，应当", false, "按照规定", "报经有管辖权的生态环境主管部门或者国务院生态环境主管部门流域生态环境监督管理机构同意", .rules, false⟩
theorem rule_e2029201b2bb_24 (e : Evidence) :
    review check_e2029201b2bb_24 e = .met ↔ observed check_e2029201b2bb_24 e :=
  met_iff check_e2029201b2bb_24 e
example : tests check_e2029201b2bb_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三十三条（节选）　具备开放条件的红色旧址、遗址和红色主题博物馆、纪念馆、纪念设施或者场所，应当按照有关规定，免费或者优惠向社会公众开放。
明示办理依据核对
-/
def check_746700117999_33 : Rule :=
  ⟨"具备开放条件的红色旧址、遗址和红色主题博物馆、纪念馆、纪念设施或者场所，应当", false, "按照有关规定", "免费或者优惠向社会公众开放", .rules, false⟩
theorem rule_746700117999_33 (e : Evidence) :
    review check_746700117999_33 e = .met ↔ observed check_746700117999_33 e :=
  met_iff check_746700117999_33 e
example : tests check_746700117999_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三十五条（节选）　接到投诉的部门应当按照职责分工，会同同级工会在三十日内进行调查、核实，
明示办理依据核对
-/
def check_90463e8bf2b2_35 : Rule :=
  ⟨"接到投诉的部门应当", false, "按照职责分工", "会同同级工会在三十日内进行调查、核实", .division, false⟩
theorem rule_90463e8bf2b2_35 (e : Evidence) :
    review check_90463e8bf2b2_35 e = .met ↔ observed check_90463e8bf2b2_35 e :=
  met_iff check_90463e8bf2b2_35 e
example : tests check_90463e8bf2b2_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九十九条（节选）　交通警察执行职务时，应当按照规定着装，
明示办理依据核对
-/
def check_00d78b626194_99 : Rule :=
  ⟨"交通警察执行职务时，应当", false, "按照规定", "着装", .rules, false⟩
theorem rule_00d78b626194_99 (e : Evidence) :
    review check_00d78b626194_99 e = .met ↔ observed check_00d78b626194_99 e :=
  met_iff check_00d78b626194_99 e
example : tests check_00d78b626194_99 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第二十条（节选）　已取得道路运输证的班车客运、包车客运和旅游客运车辆应当按照规定随车携带和放置客运标志牌，
明示办理依据核对
-/
def check_1e792596ecdc_20 : Rule :=
  ⟨"已取得道路运输证的班车客运、包车客运和旅游客运车辆应当", false, "按照规定", "随车携带和放置客运标志牌", .rules, false⟩
theorem rule_1e792596ecdc_20 (e : Evidence) :
    review check_1e792596ecdc_20 e = .met ↔ observed check_1e792596ecdc_20 e :=
  met_iff check_1e792596ecdc_20 e
example : tests check_1e792596ecdc_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第十六条（节选）　县级以上人民政府报送本级人民代表大会审查和批准的预算草案应当按照规定细化。
明示办理依据核对
-/
def check_82d8b8c1f167_16 : Rule :=
  ⟨"县级以上人民政府报送本级人民代表大会审查和批准的预算草案应当", false, "按照规定", "细化", .rules, false⟩
theorem rule_82d8b8c1f167_16 (e : Evidence) :
    review check_82d8b8c1f167_16 e = .met ↔ observed check_82d8b8c1f167_16 e :=
  met_iff check_82d8b8c1f167_16 e
example : tests check_82d8b8c1f167_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第三十三条（节选）　在风景名胜区内从事经营活动的单位和个人，应当按照规定向风景名胜区管理机构缴纳风景名胜资源有偿使用费。
明示办理依据核对
-/
def check_32153ea0e1b6_33 : Rule :=
  ⟨"在风景名胜区内从事经营活动的单位和个人，应当", false, "按照规定", "向风景名胜区管理机构缴纳风景名胜资源有偿使用费", .rules, false⟩
theorem rule_32153ea0e1b6_33 (e : Evidence) :
    review check_32153ea0e1b6_33 e = .met ↔ observed check_32153ea0e1b6_33 e :=
  met_iff check_32153ea0e1b6_33 e
example : tests check_32153ea0e1b6_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
