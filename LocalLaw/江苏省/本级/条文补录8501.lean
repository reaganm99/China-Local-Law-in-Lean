import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第二条（节选）　本省中小企业促进工作适用本条例。
直接适用与事项核对
-/
def check_9d2013bf8d66_2 : Rule :=
  ⟨none, "本省中小企业促进工作", .direct, "本条例", false⟩
theorem rule_9d2013bf8d66_2 (e : Evidence) :
    review check_9d2013bf8d66_2 e = expected check_9d2013bf8d66_2 ↔ applies check_9d2013bf8d66_2 e :=
  conclusion_iff check_9d2013bf8d66_2 e
example : tests check_9d2013bf8d66_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第五十二条（节选）　公路、水运基础设施拆除、大修的质量和安全生产监督管理，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_9b3bd28c1598_52 : Rule :=
  ⟨none, "公路、水运基础设施拆除、大修的质量和安全生产监督管理", .byReference, "本条例有关规定执行", true⟩
theorem rule_9b3bd28c1598_52 (e : Evidence) :
    review check_9b3bd28c1598_52 e = expected check_9b3bd28c1598_52 ↔ applies check_9b3bd28c1598_52 e :=
  conclusion_iff check_9b3bd28c1598_52 e
example : tests check_9b3bd28c1598_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二条（节选）　省产研院的组织运行、创新发展、保障促进和监督管理，适用本条例。
直接适用与事项核对
-/
def check_ac22b8742974_2 : Rule :=
  ⟨none, "省产研院的组织运行、创新发展、保障促进和监督管理", .direct, "本条例", false⟩
theorem rule_ac22b8742974_2 (e : Evidence) :
    review check_ac22b8742974_2 e = expected check_ac22b8742974_2 ↔ applies check_ac22b8742974_2 e :=
  conclusion_iff check_ac22b8742974_2 e
example : tests check_ac22b8742974_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第三十一条（节选）　事业单位和民办非企业单位实行民主管理，参照本条例执行。
参照执行与事项核对
-/
def check_ae37a3ab3520_31 : Rule :=
  ⟨none, "事业单位和民办非企业单位实行民主管理", .byReference, "本条例执行", false⟩
theorem rule_ae37a3ab3520_31 (e : Evidence) :
    review check_ae37a3ab3520_31 e = expected check_ae37a3ab3520_31 ↔ applies check_ae37a3ab3520_31 e :=
  conclusion_iff check_ae37a3ab3520_31 e
example : tests check_ae37a3ab3520_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第六十一条（节选）　驻苏研究开发机构、高等学校利用本省财政性资金设立项目开展科技成果转化活动的，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_dffa907e08c8_61 : Rule :=
  ⟨none, "驻苏研究开发机构、高等学校利用本省财政性资金设立项目开展科技成果转化活动的", .byReference, "本条例有关规定执行", true⟩
theorem rule_dffa907e08c8_61 (e : Evidence) :
    review check_dffa907e08c8_61 e = expected check_dffa907e08c8_61 ↔ applies check_dffa907e08c8_61 e :=
  conclusion_iff check_dffa907e08c8_61 e
example : tests check_dffa907e08c8_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二条（节选）　本省促进示范区一体化高质量发展相关活动，适用本条例。
直接适用与事项核对
-/
def check_49cd1e9671ef_2 : Rule :=
  ⟨none, "本省促进示范区一体化高质量发展相关活动", .direct, "本条例", false⟩
theorem rule_49cd1e9671ef_2 (e : Evidence) :
    review check_49cd1e9671ef_2 e = expected check_49cd1e9671ef_2 ↔ applies check_49cd1e9671ef_2 e :=
  conclusion_iff check_49cd1e9671ef_2 e
example : tests check_49cd1e9671ef_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第七十一条（节选）　本省行政区域内工会、共青团、妇联、残联等人民团体，村（居）民委员会、企业事业单位及其他社会组织的信访工作参照本条例执行。
参照执行与事项核对
-/
def check_b6b5b679d27a_71 : Rule :=
  ⟨some "本省行政区域内", "工会、共青团、妇联、残联等人民团体，村（居）民委员会、企业事业单位及其他社会组织的信访工作", .byReference, "本条例执行", false⟩
theorem rule_b6b5b679d27a_71 (e : Evidence) :
    review check_b6b5b679d27a_71 e = expected check_b6b5b679d27a_71 ↔ applies check_b6b5b679d27a_71 e :=
  conclusion_iff check_b6b5b679d27a_71 e
example : tests check_b6b5b679d27a_71 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第七十二条（节选）　对外国人、无国籍人、外国组织信访事项的处理，参照本条例执行。
参照执行与事项核对
-/
def check_b6b5b679d27a_72 : Rule :=
  ⟨none, "对外国人、无国籍人、外国组织信访事项的处理", .byReference, "本条例执行", false⟩
theorem rule_b6b5b679d27a_72 (e : Evidence) :
    review check_b6b5b679d27a_72 e = expected check_b6b5b679d27a_72 ↔ applies check_b6b5b679d27a_72 e :=
  conclusion_iff check_b6b5b679d27a_72 e
example : tests check_b6b5b679d27a_72 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第三十二条（节选）　设区的市、县（市、区）安排农业综合开发财政资金对农业资源进行综合开发的，参照本条例执行。
参照执行与事项核对
-/
def check_10687ce7411d_32 : Rule :=
  ⟨none, "设区的市、县（市、区）安排农业综合开发财政资金对农业资源进行综合开发的", .byReference, "本条例执行", false⟩
theorem rule_10687ce7411d_32 (e : Evidence) :
    review check_10687ce7411d_32 e = expected check_10687ce7411d_32 ↔ applies check_10687ce7411d_32 e :=
  conclusion_iff check_10687ce7411d_32 e
example : tests check_10687ce7411d_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第六十一条（节选）　乡镇集体资产、组集体资产的管理，参照本条例执行。
参照执行与事项核对
-/
def check_59d375b99fa9_61 : Rule :=
  ⟨none, "乡镇集体资产、组集体资产的管理", .byReference, "本条例执行", false⟩
theorem rule_59d375b99fa9_61 (e : Evidence) :
    review check_59d375b99fa9_61 e = expected check_59d375b99fa9_61 ↔ applies check_59d375b99fa9_61 e :=
  conclusion_iff check_59d375b99fa9_61 e
example : tests check_59d375b99fa9_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第二十七条（节选）　港澳同胞、海外华人及其社团、投资企业在本省行政区域内的捐赠，适用本条例。
直接适用与事项核对
-/
def check_920ea95cbe14_27 : Rule :=
  ⟨none, "港澳同胞、海外华人及其社团、投资企业在本省行政区域内的捐赠", .direct, "本条例", false⟩
theorem rule_920ea95cbe14_27 (e : Evidence) :
    review check_920ea95cbe14_27 e = expected check_920ea95cbe14_27 ↔ applies check_920ea95cbe14_27 e :=
  conclusion_iff check_920ea95cbe14_27 e
example : tests check_920ea95cbe14_27 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第二十八条（节选）　捐赠人向企业和其他社会团体、事业单位捐赠财产用于发展公益事业的，参照本条例执行。
参照执行与事项核对
-/
def check_920ea95cbe14_28 : Rule :=
  ⟨none, "捐赠人向企业和其他社会团体、事业单位捐赠财产用于发展公益事业的", .byReference, "本条例执行", false⟩
theorem rule_920ea95cbe14_28 (e : Evidence) :
    review check_920ea95cbe14_28 e = expected check_920ea95cbe14_28 ↔ applies check_920ea95cbe14_28 e :=
  conclusion_iff check_920ea95cbe14_28 e
example : tests check_920ea95cbe14_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第四十四条（节选）　本省行政区域内城市规划区以外的国有土地上的房地产交易，参照本条例的规定执行。
参照执行与事项核对
-/
def check_6f9de4c4238f_44 : Rule :=
  ⟨some "本省行政区域内", "城市规划区以外的国有土地上的房地产交易", .byReference, "本条例的规定执行", false⟩
theorem rule_6f9de4c4238f_44 (e : Evidence) :
    review check_6f9de4c4238f_44 e = expected check_6f9de4c4238f_44 ↔ applies check_6f9de4c4238f_44 e :=
  conclusion_iff check_6f9de4c4238f_44 e
example : tests check_6f9de4c4238f_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第二条（节选）　本条例适用于在本省城市规划区内种植和养护树木花草等城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_bb839f39828d_2 : Rule :=
  ⟨some "在本省城市规划区内", "种植和养护树木花草等城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_bb839f39828d_2 (e : Evidence) :
    review check_bb839f39828d_2 e = expected check_bb839f39828d_2 ↔ applies check_bb839f39828d_2 e :=
  conclusion_iff check_bb839f39828d_2 e
example : tests check_bb839f39828d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二条（节选）　太湖风景名胜区的规划、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_7cb34833cf75_2 : Rule :=
  ⟨none, "太湖风景名胜区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_7cb34833cf75_2 (e : Evidence) :
    review check_7cb34833cf75_2 e = expected check_7cb34833cf75_2 ↔ applies check_7cb34833cf75_2 e :=
  conclusion_iff check_7cb34833cf75_2 e
example : tests check_7cb34833cf75_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十七条（节选）　外籍华人和香港、澳门特别行政区居民在本省居住的眷属参照本办法执行。
参照执行与事项核对
-/
def check_1b8f62231854_27 : Rule :=
  ⟨none, "外籍华人和香港、澳门特别行政区居民在本省居住的眷属", .byReference, "本办法执行", false⟩
theorem rule_1b8f62231854_27 (e : Evidence) :
    review check_1b8f62231854_27 e = expected check_1b8f62231854_27 ↔ applies check_1b8f62231854_27 e :=
  conclusion_iff check_1b8f62231854_27 e
example : tests check_1b8f62231854_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第二条（节选）　本办法适用于本省行政区域内的幼儿园、普通中小学校、中等职业学校（包括职业中学、中等专业学校、技工学校）、特殊教育学校、工读学校、普通高等学校、成人初等中等高等学校和其他教育机构（包括少年宫、教研室、电化教育机构等）专门从事教育教学工作的教师。
直接适用与事项核对
-/
def check_59e9445b233c_2 : Rule :=
  ⟨some "本省行政区域内", "的幼儿园、普通中小学校、中等职业学校（包括职业中学、中等专业学校、技工学校）、特殊教育学校、工读学校、普通高等学校、成人初等中等高等学校和其他教育机构（包括少年宫、教研室、电化教育机构等）专门从事教育教学工作的教师", .direct, "本办法", false⟩
theorem rule_59e9445b233c_2 (e : Evidence) :
    review check_59e9445b233c_2 e = expected check_59e9445b233c_2 ↔ applies check_59e9445b233c_2 e :=
  conclusion_iff check_59e9445b233c_2 e
example : tests check_59e9445b233c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第二条（节选）　本办法适用于在本省境内举行的集会、游行、示威。
直接适用与事项核对
-/
def check_222e627e9f62_2 : Rule :=
  ⟨none, "在本省境内举行的集会、游行、示威", .direct, "本办法", false⟩
theorem rule_222e627e9f62_2 (e : Evidence) :
    review check_222e627e9f62_2 e = expected check_222e627e9f62_2 ↔ applies check_222e627e9f62_2 e :=
  conclusion_iff check_222e627e9f62_2 e
example : tests check_222e627e9f62_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二条（节选）　在本省开展对台经济文化交流合作以及相关服务保障，适用本条例。
直接适用与事项核对
-/
def check_d012392b9e7c_2 : Rule :=
  ⟨none, "在本省开展对台经济文化交流合作以及相关服务保障", .direct, "本条例", false⟩
theorem rule_d012392b9e7c_2 (e : Evidence) :
    review check_d012392b9e7c_2 e = expected check_d012392b9e7c_2 ↔ applies check_d012392b9e7c_2 e :=
  conclusion_iff check_d012392b9e7c_2 e
example : tests check_d012392b9e7c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二条（节选）　广告主、广告经营者、广告发布者以及广告代言人等其他广告参与者在本省行政区域内从事广告活动，适用本条例。
直接适用与事项核对
-/
def check_48cf6f57df5d_2 : Rule :=
  ⟨none, "广告主、广告经营者、广告发布者以及广告代言人等其他广告参与者在本省行政区域内从事广告活动", .direct, "本条例", false⟩
theorem rule_48cf6f57df5d_2 (e : Evidence) :
    review check_48cf6f57df5d_2 e = expected check_48cf6f57df5d_2 ↔ applies check_48cf6f57df5d_2 e :=
  conclusion_iff check_48cf6f57df5d_2 e
example : tests check_48cf6f57df5d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第四十三条（节选）　本省行政区域内经国务院和省人民政府批准设立的海关特殊监管区域、旅游度假区等其他类型的园区，可以参照本条例执行。
可选参照与事项核对
-/
def check_4b9c0512a750_43 : Rule :=
  ⟨some "本省行政区域内", "经国务院和省人民政府批准设立的海关特殊监管区域、旅游度假区等其他类型的园区", .optional, "本条例执行", false⟩
theorem rule_4b9c0512a750_43 (e : Evidence) :
    review check_4b9c0512a750_43 e = expected check_4b9c0512a750_43 ↔ applies check_4b9c0512a750_43 e :=
  conclusion_iff check_4b9c0512a750_43 e
example : tests check_4b9c0512a750_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第二条（节选）　在本省范围内生产、流通和消费等过程中进行的减量化、再利用、资源化等循环经济活动以及相关的管理与服务，适用本条例。
直接适用与事项核对
-/
def check_e3de8dab7a2d_2 : Rule :=
  ⟨none, "在本省范围内生产、流通和消费等过程中进行的减量化、再利用、资源化等循环经济活动以及相关的管理与服务", .direct, "本条例", false⟩
theorem rule_e3de8dab7a2d_2 (e : Evidence) :
    review check_e3de8dab7a2d_2 e = expected check_e3de8dab7a2d_2 ↔ applies check_e3de8dab7a2d_2 e :=
  conclusion_iff check_e3de8dab7a2d_2 e
example : tests check_e3de8dab7a2d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第二条（节选）　本条例适用于在本省行政区域内开展的志愿服务以及与志愿服务有关的活动。
直接适用与事项核对
-/
def check_1baaeea07f40_2 : Rule :=
  ⟨some "在本省行政区域内", "开展的志愿服务以及与志愿服务有关的活动", .direct, "本条例", false⟩
theorem rule_1baaeea07f40_2 (e : Evidence) :
    review check_1baaeea07f40_2 e = expected check_1baaeea07f40_2 ↔ applies check_1baaeea07f40_2 e :=
  conclusion_iff check_1baaeea07f40_2 e
example : tests check_1baaeea07f40_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第二条（节选）　拖拉机的维修活动，不适用本条例。
排除适用与事项核对
-/
def check_dfc0bd9a91ff_2 : Rule :=
  ⟨none, "拖拉机的维修活动", .exclude, "本条例", false⟩
theorem rule_dfc0bd9a91ff_2 (e : Evidence) :
    review check_dfc0bd9a91ff_2 e = expected check_dfc0bd9a91ff_2 ↔ applies check_dfc0bd9a91ff_2 e :=
  conclusion_iff check_dfc0bd9a91ff_2 e
example : tests check_dfc0bd9a91ff_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第二条（节选）　本省行政区域和管辖海域内的气象灾害防御活动，适用本条例。
直接适用与事项核对
-/
def check_4eaed6f18972_2 : Rule :=
  ⟨none, "本省行政区域和管辖海域内的气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_4eaed6f18972_2 (e : Evidence) :
    review check_4eaed6f18972_2 e = expected check_4eaed6f18972_2 ↔ applies check_4eaed6f18972_2 e :=
  conclusion_iff check_4eaed6f18972_2 e
example : tests check_4eaed6f18972_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第二条（节选）　海洋污染防治不适用本条例。
排除适用与事项核对
-/
def check_68c7c935e7ba_2 : Rule :=
  ⟨none, "海洋污染防治", .exclude, "本条例", false⟩
theorem rule_68c7c935e7ba_2 (e : Evidence) :
    review check_68c7c935e7ba_2 e = expected check_68c7c935e7ba_2 ↔ applies check_68c7c935e7ba_2 e :=
  conclusion_iff check_68c7c935e7ba_2 e
example : tests check_68c7c935e7ba_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第二条（节选）　凡在本省行政区域内开发、利用、节约、保护、管理水资源，适用本条例。
直接适用与事项核对
-/
def check_2ec49ccdef84_2 : Rule :=
  ⟨some "凡在本省行政区域内", "开发、利用、节约、保护、管理水资源", .direct, "本条例", false⟩
theorem rule_2ec49ccdef84_2 (e : Evidence) :
    review check_2ec49ccdef84_2 e = expected check_2ec49ccdef84_2 ↔ applies check_2ec49ccdef84_2 e :=
  conclusion_iff check_2ec49ccdef84_2 e
example : tests check_2ec49ccdef84_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第二条（节选）　本省的海洋经济活动及其管理与服务，适用本条例。
直接适用与事项核对
-/
def check_0a7fe08d0cdf_2 : Rule :=
  ⟨none, "本省的海洋经济活动及其管理与服务", .direct, "本条例", false⟩
theorem rule_0a7fe08d0cdf_2 (e : Evidence) :
    review check_0a7fe08d0cdf_2 e = expected check_0a7fe08d0cdf_2 ↔ applies check_0a7fe08d0cdf_2 e :=
  conclusion_iff check_0a7fe08d0cdf_2 e
example : tests check_0a7fe08d0cdf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第六十五条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_5105daa0642a_65 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_5105daa0642a_65 (e : Evidence) :
    review check_5105daa0642a_65 e = expected check_5105daa0642a_65 ↔ applies check_5105daa0642a_65 e :=
  conclusion_iff check_5105daa0642a_65 e
example : tests check_5105daa0642a_65 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第二条（节选）　在本省行政区域和管辖海域内从事渔业港口规划、建设、维护、经营、管理和渔业船舶设计、制造、改造、使用、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_8b440ac3f355_2 : Rule :=
  ⟨none, "在本省行政区域和管辖海域内从事渔业港口规划、建设、维护、经营、管理和渔业船舶设计、制造、改造、使用、管理等活动", .direct, "本条例", false⟩
theorem rule_8b440ac3f355_2 (e : Evidence) :
    review check_8b440ac3f355_2 e = expected check_8b440ac3f355_2 ↔ applies check_8b440ac3f355_2 e :=
  conclusion_iff check_8b440ac3f355_2 e
example : tests check_8b440ac3f355_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第二条（节选）　本省行政区域内燃气的规划、建设、设施保护，管道燃气、瓶装燃气、车用燃气的经营服务，燃气使用以及相关的监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_bd58f25bb91e_2 : Rule :=
  ⟨some "本省行政区域内", "燃气的规划、建设、设施保护，管道燃气、瓶装燃气、车用燃气的经营服务，燃气使用以及相关的监督管理活动", .direct, "本条例", false⟩
theorem rule_bd58f25bb91e_2 (e : Evidence) :
    review check_bd58f25bb91e_2 e = expected check_bd58f25bb91e_2 ↔ applies check_bd58f25bb91e_2 e :=
  conclusion_iff check_bd58f25bb91e_2 e
example : tests check_bd58f25bb91e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第二条（节选）　本省行政区域及本省管理的海域的生态环境保护及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_494db03361b4_2 : Rule :=
  ⟨none, "本省行政区域及本省管理的海域的生态环境保护及其监督管理活动", .direct, "本条例", false⟩
theorem rule_494db03361b4_2 (e : Evidence) :
    review check_494db03361b4_2 e = expected check_494db03361b4_2 ↔ applies check_494db03361b4_2 e :=
  conclusion_iff check_494db03361b4_2 e
example : tests check_494db03361b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第二条（节选）　本省行政区域以及毗邻海域内的电力规划、建设、生产、供应、使用以及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_f19cabe5c762_2 : Rule :=
  ⟨none, "本省行政区域以及毗邻海域内的电力规划、建设、生产、供应、使用以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_f19cabe5c762_2 (e : Evidence) :
    review check_f19cabe5c762_2 e = expected check_f19cabe5c762_2 ↔ applies check_f19cabe5c762_2 e :=
  conclusion_iff check_f19cabe5c762_2 e
example : tests check_f19cabe5c762_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第六十一条（节选）　农民自建低层住宅参照本条例实施。
参照执行与事项核对
-/
def check_8714c60de370_61 : Rule :=
  ⟨none, "农民自建低层住宅", .byReference, "本条例实施", false⟩
theorem rule_8714c60de370_61 (e : Evidence) :
    review check_8714c60de370_61 e = expected check_8714c60de370_61 ↔ applies check_8714c60de370_61 e :=
  conclusion_iff check_8714c60de370_61 e
example : tests check_8714c60de370_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第四十六条（节选）　学校与国家机关、事业单位和其他社会组织开展职业教育合作，可以参照本条例执行。
可选参照与事项核对
-/
def check_0b90049f13c7_46 : Rule :=
  ⟨none, "学校与国家机关、事业单位和其他社会组织开展职业教育合作", .optional, "本条例执行", false⟩
theorem rule_0b90049f13c7_46 (e : Evidence) :
    review check_0b90049f13c7_46 e = expected check_0b90049f13c7_46 ↔ applies check_0b90049f13c7_46 e :=
  conclusion_iff check_0b90049f13c7_46 e
example : tests check_0b90049f13c7_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第二条（节选）　通榆河和沿线地区为通榆河提供水源的主要供水河道以及对通榆河水质有影响的其他河流、渠道等地表水体的污染防治，适用本条例。
直接适用与事项核对
-/
def check_0da37261e464_2 : Rule :=
  ⟨none, "通榆河和沿线地区为通榆河提供水源的主要供水河道以及对通榆河水质有影响的其他河流、渠道等地表水体的污染防治", .direct, "本条例", false⟩
theorem rule_0da37261e464_2 (e : Evidence) :
    review check_0da37261e464_2 e = expected check_0da37261e464_2 ↔ applies check_0da37261e464_2 e :=
  conclusion_iff check_0da37261e464_2 e
example : tests check_0da37261e464_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第六十三条（节选）　专用铁路和铁路专用线的安全管理，参照本条例的规定执行。
参照执行与事项核对
-/
def check_3dd2126df802_63 : Rule :=
  ⟨none, "专用铁路和铁路专用线的安全管理", .byReference, "本条例的规定执行", false⟩
theorem rule_3dd2126df802_63 (e : Evidence) :
    review check_3dd2126df802_63 e = expected check_3dd2126df802_63 ↔ applies check_3dd2126df802_63 e :=
  conclusion_iff check_3dd2126df802_63 e
example : tests check_3dd2126df802_63 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二条（节选）　本省境内一切与防洪有关的活动，适用本条例。
直接适用与事项核对
-/
def check_3744af96fb70_2 : Rule :=
  ⟨none, "本省境内一切与防洪有关的活动", .direct, "本条例", false⟩
theorem rule_3744af96fb70_2 (e : Evidence) :
    review check_3744af96fb70_2 e = expected check_3744af96fb70_2 ↔ applies check_3744af96fb70_2 e :=
  conclusion_iff check_3744af96fb70_2 e
example : tests check_3744af96fb70_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第二条（节选）　苏南国家自主创新示范区的建设及其相关服务与管理活动，适用本条例。
直接适用与事项核对
-/
def check_b469cd6bb122_2 : Rule :=
  ⟨none, "苏南国家自主创新示范区的建设及其相关服务与管理活动", .direct, "本条例", false⟩
theorem rule_b469cd6bb122_2 (e : Evidence) :
    review check_b469cd6bb122_2 e = expected check_b469cd6bb122_2 ↔ applies check_b469cd6bb122_2 e :=
  conclusion_iff check_b469cd6bb122_2 e
example : tests check_b469cd6bb122_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第六十三条（节选）　省人民政府经国家同意划入示范区的其他科技园区，适用本条例。
直接适用与事项核对
-/
def check_b469cd6bb122_63 : Rule :=
  ⟨none, "省人民政府经国家同意划入示范区的其他科技园区", .direct, "本条例", false⟩
theorem rule_b469cd6bb122_63 (e : Evidence) :
    review check_b469cd6bb122_63 e = expected check_b469cd6bb122_63 ↔ applies check_b469cd6bb122_63 e :=
  conclusion_iff check_b469cd6bb122_63 e
example : tests check_b469cd6bb122_63 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
