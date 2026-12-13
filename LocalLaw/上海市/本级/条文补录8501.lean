import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第三条（节选）　本市口岸开放、通关服务优化、口岸环境保障等工作，适用本条例。
直接适用与事项核对
-/
def check_762eb46939fe_3 : Rule :=
  ⟨none, "本市口岸开放、通关服务优化、口岸环境保障等工作", .direct, "本条例", false⟩
theorem rule_762eb46939fe_3 (e : Evidence) :
    review check_762eb46939fe_3 e = expected check_762eb46939fe_3 ↔ applies check_762eb46939fe_3 e :=
  conclusion_iff check_762eb46939fe_3 e
example : tests check_762eb46939fe_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第二十五条（节选）　区和乡、镇人民代表大会代表议案的提出和处理参照本规定执行。
参照执行与事项核对
-/
def check_8b14ba6289a5_25 : Rule :=
  ⟨none, "区和乡、镇人民代表大会代表议案的提出和处理", .byReference, "本规定执行", false⟩
theorem rule_8b14ba6289a5_25 (e : Evidence) :
    review check_8b14ba6289a5_25 e = expected check_8b14ba6289a5_25 ↔ applies check_8b14ba6289a5_25 e :=
  conclusion_iff check_8b14ba6289a5_25 e
example : tests check_8b14ba6289a5_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第二条（节选）　市人大常委会讨论、决定本市政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等各方面工作的重大事项适用本规定。
直接适用与事项核对
-/
def check_d5224918ca12_2 : Rule :=
  ⟨none, "市人大常委会讨论、决定本市政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等各方面工作的重大事项", .direct, "本规定", false⟩
theorem rule_d5224918ca12_2 (e : Evidence) :
    review check_d5224918ca12_2 e = expected check_d5224918ca12_2 ↔ applies check_d5224918ca12_2 e :=
  conclusion_iff check_d5224918ca12_2 e
example : tests check_d5224918ca12_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第十五条（节选）　区（县）人民代表大会常务委员会讨论、决定重大事项参照本规定执行。
参照执行与事项核对
-/
def check_d5224918ca12_15 : Rule :=
  ⟨none, "区（县）人民代表大会常务委员会讨论、决定重大事项", .byReference, "本规定执行", false⟩
theorem rule_d5224918ca12_15 (e : Evidence) :
    review check_d5224918ca12_15 e = expected check_d5224918ca12_15 ↔ applies check_d5224918ca12_15 e :=
  conclusion_iff check_d5224918ca12_15 e
example : tests check_d5224918ca12_15 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第九十四条（节选）　非住宅物业管理，参照本规定执行。
参照执行与事项核对
-/
def check_8951bc663b8b_94 : Rule :=
  ⟨none, "非住宅物业管理", .byReference, "本规定执行", false⟩
theorem rule_8951bc663b8b_94 (e : Evidence) :
    review check_8951bc663b8b_94 e = expected check_8951bc663b8b_94 ↔ applies check_8951bc663b8b_94 e :=
  conclusion_iff check_8951bc663b8b_94 e
example : tests check_8951bc663b8b_94 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第二十二条（节选）　城镇个体工商户及其雇用人员、自由职业者缴存、提取和使用住房公积金的办法，参照本规定执行。
参照执行与事项核对
-/
def check_0ef1299d72aa_22 : Rule :=
  ⟨none, "城镇个体工商户及其雇用人员、自由职业者缴存、提取和使用住房公积金的办法", .byReference, "本规定执行", false⟩
theorem rule_0ef1299d72aa_22 (e : Evidence) :
    review check_0ef1299d72aa_22 e = expected check_0ef1299d72aa_22 ↔ applies check_0ef1299d72aa_22 e :=
  conclusion_iff check_0ef1299d72aa_22 e
example : tests check_0ef1299d72aa_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第二条（节选）　本市促进商务区发展的规划、建设、管理、服务和保障等活动，适用本条例。
直接适用与事项核对
-/
def check_303415c401bf_2 : Rule :=
  ⟨none, "本市促进商务区发展的规划、建设、管理、服务和保障等活动", .direct, "本条例", false⟩
theorem rule_303415c401bf_2 (e : Evidence) :
    review check_303415c401bf_2 e = expected check_303415c401bf_2 ↔ applies check_303415c401bf_2 e :=
  conclusion_iff check_303415c401bf_2 e
example : tests check_303415c401bf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二条（节选）　本市促进示范区一体化高质量发展相关活动，适用本条例。
直接适用与事项核对
-/
def check_5179785fa92b_2 : Rule :=
  ⟨none, "本市促进示范区一体化高质量发展相关活动", .direct, "本条例", false⟩
theorem rule_5179785fa92b_2 (e : Evidence) :
    review check_5179785fa92b_2 e = expected check_5179785fa92b_2 ↔ applies check_5179785fa92b_2 e :=
  conclusion_iff check_5179785fa92b_2 e
example : tests check_5179785fa92b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第四条（节选）　本条例适用于本市各级国家机关的信访工作和信访人的信访活动。
直接适用与事项核对
-/
def check_aed97cad5d74_4 : Rule :=
  ⟨none, "本市各级国家机关的信访工作和信访人的信访活动", .direct, "本条例", false⟩
theorem rule_aed97cad5d74_4 (e : Evidence) :
    review check_aed97cad5d74_4 e = expected check_aed97cad5d74_4 ↔ applies check_aed97cad5d74_4 e :=
  conclusion_iff check_aed97cad5d74_4 e
example : tests check_aed97cad5d74_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第五十二条（节选）　本市各人民团体和承担社会公共管理职能的企事业单位的信访工作，参照本条例执行。
参照执行与事项核对
-/
def check_aed97cad5d74_52 : Rule :=
  ⟨none, "本市各人民团体和承担社会公共管理职能的企事业单位的信访工作", .byReference, "本条例执行", false⟩
theorem rule_aed97cad5d74_52 (e : Evidence) :
    review check_aed97cad5d74_52 e = expected check_aed97cad5d74_52 ↔ applies check_aed97cad5d74_52 e :=
  conclusion_iff check_aed97cad5d74_52 e
example : tests check_aed97cad5d74_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第三条（节选）　本条例适用于本市范围内已建成和在建的综合性公园、专类公园、历史文化名园以及规划确定的公园建设用地。
直接适用与事项核对
-/
def check_90f9289fdf52_3 : Rule :=
  ⟨none, "本市范围内已建成和在建的综合性公园、专类公园、历史文化名园以及规划确定的公园建设用地", .direct, "本条例", false⟩
theorem rule_90f9289fdf52_3 (e : Evidence) :
    review check_90f9289fdf52_3 e = expected check_90f9289fdf52_3 ↔ applies check_90f9289fdf52_3 e :=
  conclusion_iff check_90f9289fdf52_3 e
example : tests check_90f9289fdf52_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三条（节选）　本条例适用于本市出租汽车经营者、从业人员和乘客、用户以及与出租汽车业务相关的单位、个人。
直接适用与事项核对
-/
def check_b73823c17155_3 : Rule :=
  ⟨none, "本市出租汽车经营者、从业人员和乘客、用户以及与出租汽车业务相关的单位、个人", .direct, "本条例", false⟩
theorem rule_b73823c17155_3 (e : Evidence) :
    review check_b73823c17155_3 e = expected check_b73823c17155_3 ↔ applies check_b73823c17155_3 e :=
  conclusion_iff check_b73823c17155_3 e
example : tests check_b73823c17155_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第二十二条（节选）　区人大常委会在产业园区（开发区）设立的工作委员会参照本条例执行。
参照执行与事项核对
-/
def check_6922a75821e5_22 : Rule :=
  ⟨none, "区人大常委会在产业园区（开发区）设立的工作委员会", .byReference, "本条例执行", false⟩
theorem rule_6922a75821e5_22 (e : Evidence) :
    review check_6922a75821e5_22 e = expected check_6922a75821e5_22 ↔ applies check_6922a75821e5_22 e :=
  conclusion_iff check_6922a75821e5_22 e
example : tests check_6922a75821e5_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第三条（节选）　本市范围内，提供方与为生活消费需要购买、使用商品或者接受服务的消费者订立合同采用格式条款的，适用本条例。
直接适用与事项核对
-/
def check_c6cf1b4271b6_3 : Rule :=
  ⟨none, "本市范围内，提供方与为生活消费需要购买、使用商品或者接受服务的消费者订立合同采用格式条款的", .direct, "本条例", false⟩
theorem rule_c6cf1b4271b6_3 (e : Evidence) :
    review check_c6cf1b4271b6_3 e = expected check_c6cf1b4271b6_3 ↔ applies check_c6cf1b4271b6_3 e :=
  conclusion_iff check_c6cf1b4271b6_3 e
example : tests check_c6cf1b4271b6_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第二十条（节选）　农民购买直接用于农业生产的生产资料，与提供方订立含有格式条款的合同，参照本条例执行。
参照执行与事项核对
-/
def check_c6cf1b4271b6_20 : Rule :=
  ⟨none, "农民购买直接用于农业生产的生产资料，与提供方订立含有格式条款的合同", .byReference, "本条例执行", false⟩
theorem rule_c6cf1b4271b6_20 (e : Evidence) :
    review check_c6cf1b4271b6_20 e = expected check_c6cf1b4271b6_20 ↔ applies check_c6cf1b4271b6_20 e :=
  conclusion_iff check_c6cf1b4271b6_20 e
example : tests check_c6cf1b4271b6_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第二条（节选）　本条例适用于在本市行政区域内实施的学前教育与托育服务，以及相关支持保障、监督管理等活动。
直接适用与事项核对
-/
def check_c1af9d7fab8a_2 : Rule :=
  ⟨some "在本市行政区域内", "实施的学前教育与托育服务，以及相关支持保障、监督管理等活动", .direct, "本条例", false⟩
theorem rule_c1af9d7fab8a_2 (e : Evidence) :
    review check_c1af9d7fab8a_2 e = expected check_c1af9d7fab8a_2 ↔ applies check_c1af9d7fab8a_2 e :=
  conclusion_iff check_c1af9d7fab8a_2 e
example : tests check_c1af9d7fab8a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第三条（节选）　本办法适用于本市范围内与农业技术推广工作有关的单位和个人。
直接适用与事项核对
-/
def check_ddc7d9b8d56c_3 : Rule :=
  ⟨none, "本市范围内与农业技术推广工作有关的单位和个人", .direct, "本办法", false⟩
theorem rule_ddc7d9b8d56c_3 (e : Evidence) :
    review check_ddc7d9b8d56c_3 e = expected check_ddc7d9b8d56c_3 ↔ applies check_ddc7d9b8d56c_3 e :=
  conclusion_iff check_ddc7d9b8d56c_3 e
example : tests check_ddc7d9b8d56c_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第三十五条（节选）　香港特别行政区居民、澳门特别行政区居民以及外籍华人居住在本市具有中国国籍的眷属，可以参照本办法执行。
可选参照与事项核对
-/
def check_ddbce27c6e02_35 : Rule :=
  ⟨none, "香港特别行政区居民、澳门特别行政区居民以及外籍华人居住在本市具有中国国籍的眷属", .optional, "本办法执行", false⟩
theorem rule_ddbce27c6e02_35 (e : Evidence) :
    review check_ddbce27c6e02_35 e = expected check_ddbce27c6e02_35 ↔ applies check_ddbce27c6e02_35 e :=
  conclusion_iff check_ddbce27c6e02_35 e
example : tests check_ddbce27c6e02_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二条（节选）　市和区审计机关开展审计监督活动，适用本条例。
直接适用与事项核对
-/
def check_6bc15019d46f_2 : Rule :=
  ⟨none, "市和区审计机关开展审计监督活动", .direct, "本条例", false⟩
theorem rule_6bc15019d46f_2 (e : Evidence) :
    review check_6bc15019d46f_2 e = expected check_6bc15019d46f_2 ↔ applies check_6bc15019d46f_2 e :=
  conclusion_iff check_6bc15019d46f_2 e
example : tests check_6bc15019d46f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第三十二条（节选）　在本市合法临时居住的少数民族公民可参照本条例有关规定执行。
可选参照与事项核对
-/
def check_6ff44c957235_32 : Rule :=
  ⟨none, "在本市合法临时居住的少数民族公民", .optional, "本条例有关规定执行", true⟩
theorem rule_6ff44c957235_32 (e : Evidence) :
    review check_6ff44c957235_32 e = expected check_6ff44c957235_32 ↔ applies check_6ff44c957235_32 e :=
  conclusion_iff check_6ff44c957235_32 e
example : tests check_6ff44c957235_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .unused, .pending] := by rfl

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第十六条（节选）　区、县人民代表大会常务委员会审查监督本级预算可以参照本规定执行。
可选参照与事项核对
-/
def check_ac82bcee2ac5_16 : Rule :=
  ⟨none, "区、县人民代表大会常务委员会审查监督本级预算", .optional, "本规定执行", false⟩
theorem rule_ac82bcee2ac5_16 (e : Evidence) :
    review check_ac82bcee2ac5_16 e = expected check_ac82bcee2ac5_16 ↔ applies check_ac82bcee2ac5_16 e :=
  conclusion_iff check_ac82bcee2ac5_16 e
example : tests check_ac82bcee2ac5_16 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第二条（节选）　本条例适用于在本市行政区域内开展或者发起的志愿服务以及与志愿服务有关的活动。
直接适用与事项核对
-/
def check_bfa4b7a34e12_2 : Rule :=
  ⟨some "在本市行政区域内", "开展或者发起的志愿服务以及与志愿服务有关的活动", .direct, "本条例", false⟩
theorem rule_bfa4b7a34e12_2 (e : Evidence) :
    review check_bfa4b7a34e12_2 e = expected check_bfa4b7a34e12_2 ↔ applies check_bfa4b7a34e12_2 e :=
  conclusion_iff check_bfa4b7a34e12_2 e
example : tests check_bfa4b7a34e12_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二条（节选）　自然人、法人和非法人组织在本市行政区域内开展慈善活动以及与慈善有关的活动，适用本条例。
直接适用与事项核对
-/
def check_c72788648042_2 : Rule :=
  ⟨none, "自然人、法人和非法人组织在本市行政区域内开展慈善活动以及与慈善有关的活动", .direct, "本条例", false⟩
theorem rule_c72788648042_2 (e : Evidence) :
    review check_c72788648042_2 e = expected check_c72788648042_2 ↔ applies check_c72788648042_2 e :=
  conclusion_iff check_c72788648042_2 e
example : tests check_c72788648042_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二条（节选）　公民、法人和其他组织在本市从事技术交易和技术交易服务，适用本条例。
直接适用与事项核对
-/
def check_2c0142faf49a_2 : Rule :=
  ⟨none, "公民、法人和其他组织在本市从事技术交易和技术交易服务", .direct, "本条例", false⟩
theorem rule_2c0142faf49a_2 (e : Evidence) :
    review check_2c0142faf49a_2 e = expected check_2c0142faf49a_2 ↔ applies check_2c0142faf49a_2 e :=
  conclusion_iff check_2c0142faf49a_2 e
example : tests check_2c0142faf49a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二条（节选）　本市推进上海国际航运中心建设工作，适用本条例。
直接适用与事项核对
-/
def check_508530a13f21_2 : Rule :=
  ⟨none, "本市推进上海国际航运中心建设工作", .direct, "本条例", false⟩
theorem rule_508530a13f21_2 (e : Evidence) :
    review check_508530a13f21_2 e = expected check_508530a13f21_2 ↔ applies check_508530a13f21_2 e :=
  conclusion_iff check_508530a13f21_2 e
example : tests check_508530a13f21_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第二条（节选）　本市推进上海国际金融中心建设工作适用本条例。
直接适用与事项核对
-/
def check_7d11432b70f0_2 : Rule :=
  ⟨none, "本市推进上海国际金融中心建设工作", .direct, "本条例", false⟩
theorem rule_7d11432b70f0_2 (e : Evidence) :
    review check_7d11432b70f0_2 e = expected check_7d11432b70f0_2 ↔ applies check_7d11432b70f0_2 e :=
  conclusion_iff check_7d11432b70f0_2 e
example : tests check_7d11432b70f0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第二条（节选）　对本市行政区域内的各级各类教育实施教育督导，适用本条例。
直接适用与事项核对
-/
def check_e1c0a8b502c2_2 : Rule :=
  ⟨none, "对本市行政区域内的各级各类教育实施教育督导", .direct, "本条例", false⟩
theorem rule_e1c0a8b502c2_2 (e : Evidence) :
    review check_e1c0a8b502c2_2 e = expected check_e1c0a8b502c2_2 ↔ applies check_e1c0a8b502c2_2 e :=
  conclusion_iff check_e1c0a8b502c2_2 e
example : tests check_e1c0a8b502c2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第三条（节选）　本条例适用于在本市开办营业性文化娱乐场所和从事文化娱乐经营活动以及对营业性文化娱乐场所和文化娱乐经营活动的管理。
直接适用与事项核对
-/
def check_108575d75441_3 : Rule :=
  ⟨none, "在本市开办营业性文化娱乐场所和从事文化娱乐经营活动以及对营业性文化娱乐场所和文化娱乐经营活动的管理", .direct, "本条例", false⟩
theorem rule_108575d75441_3 (e : Evidence) :
    review check_108575d75441_3 e = expected check_108575d75441_3 ↔ applies check_108575d75441_3 e :=
  conclusion_iff check_108575d75441_3 e
example : tests check_108575d75441_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第二条（节选）　个人建造的自住房屋不适用本规定。
排除适用与事项核对
-/
def check_9f837567d3ad_2 : Rule :=
  ⟨none, "个人建造的自住房屋", .exclude, "本规定", false⟩
theorem rule_9f837567d3ad_2 (e : Evidence) :
    review check_9f837567d3ad_2 e = expected check_9f837567d3ad_2 ↔ applies check_9f837567d3ad_2 e :=
  conclusion_iff check_9f837567d3ad_2 e
example : tests check_9f837567d3ad_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三条（节选）　本市行政区域内旅游的促进和发展，旅游的规划编制和资源保护，旅游经营者的经营活动和旅游者的旅游活动以及相关的监督管理适用本条例。
直接适用与事项核对
-/
def check_e522a675232f_3 : Rule :=
  ⟨some "本市行政区域内", "旅游的促进和发展，旅游的规划编制和资源保护，旅游经营者的经营活动和旅游者的旅游活动以及相关的监督管理", .direct, "本条例", false⟩
theorem rule_e522a675232f_3 (e : Evidence) :
    review check_e522a675232f_3 e = expected check_e522a675232f_3 ↔ applies check_e522a675232f_3 e :=
  conclusion_iff check_e522a675232f_3 e
example : tests check_e522a675232f_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二条（节选）　本市海上搜寻救助责任区域以及内河通航水域的水上搜寻救助及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_c2f81e80b2e6_2 : Rule :=
  ⟨none, "本市海上搜寻救助责任区域以及内河通航水域的水上搜寻救助及其相关活动", .direct, "本条例", false⟩
theorem rule_c2f81e80b2e6_2 (e : Evidence) :
    review check_c2f81e80b2e6_2 e = expected check_c2f81e80b2e6_2 ↔ applies check_c2f81e80b2e6_2 e :=
  conclusion_iff check_c2f81e80b2e6_2 e
example : tests check_c2f81e80b2e6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二条（节选）　本规定适用于本市管辖范围内的渔业水域。
直接适用与事项核对
-/
def check_9902f1bb7bab_2 : Rule :=
  ⟨none, "本市管辖范围内的渔业水域", .direct, "本规定", false⟩
theorem rule_9902f1bb7bab_2 (e : Evidence) :
    review check_9902f1bb7bab_2 e = expected check_9902f1bb7bab_2 ↔ applies check_9902f1bb7bab_2 e :=
  conclusion_iff check_9902f1bb7bab_2 e
example : tests check_9902f1bb7bab_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第八十三条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_f4f5dee5a30b_83 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_f4f5dee5a30b_83 (e : Evidence) :
    review check_f4f5dee5a30b_83 e = expected check_f4f5dee5a30b_83 ↔ applies check_f4f5dee5a30b_83 e :=
  conclusion_iff check_f4f5dee5a30b_83 e
example : tests check_f4f5dee5a30b_83 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第二条（节选）　本市行政区域内燃气的规划与供应、燃气经营与服务、燃气使用、燃气设施的建设与保护以及相关安全管理与应急处置等活动，适用本条例。
直接适用与事项核对
-/
def check_177d5a71248a_2 : Rule :=
  ⟨some "本市行政区域内", "燃气的规划与供应、燃气经营与服务、燃气使用、燃气设施的建设与保护以及相关安全管理与应急处置等活动", .direct, "本条例", false⟩
theorem rule_177d5a71248a_2 (e : Evidence) :
    review check_177d5a71248a_2 e = expected check_177d5a71248a_2 ↔ applies check_177d5a71248a_2 e :=
  conclusion_iff check_177d5a71248a_2 e
example : tests check_177d5a71248a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第二条（节选）　本市各级人民政府及其统计机构和有关部门组织实施的统计活动，适用本条例。
直接适用与事项核对
-/
def check_09241ef1afe9_2 : Rule :=
  ⟨none, "本市各级人民政府及其统计机构和有关部门组织实施的统计活动", .direct, "本条例", false⟩
theorem rule_09241ef1afe9_2 (e : Evidence) :
    review check_09241ef1afe9_2 e = expected check_09241ef1afe9_2 ↔ applies check_09241ef1afe9_2 e :=
  conclusion_iff check_09241ef1afe9_2 e
example : tests check_09241ef1afe9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第四十五条（节选）　本市行政区域内城市基础设施的绿色建筑活动，参照本条例执行。
参照执行与事项核对
-/
def check_83b95ecc25f1_45 : Rule :=
  ⟨some "本市行政区域内", "城市基础设施的绿色建筑活动", .byReference, "本条例执行", false⟩
theorem rule_83b95ecc25f1_45 (e : Evidence) :
    review check_83b95ecc25f1_45 e = expected check_83b95ecc25f1_45 ↔ applies check_83b95ecc25f1_45 e :=
  conclusion_iff check_83b95ecc25f1_45 e
example : tests check_83b95ecc25f1_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二条（节选）　本条例适用于本市管辖航道的规划、建设、养护、保护及其相关监督管理活动。
直接适用与事项核对
-/
def check_3b2b686147cd_2 : Rule :=
  ⟨none, "本市管辖航道的规划、建设、养护、保护及其相关监督管理活动", .direct, "本条例", false⟩
theorem rule_3b2b686147cd_2 (e : Evidence) :
    review check_3b2b686147cd_2 e = expected check_3b2b686147cd_2 ↔ applies check_3b2b686147cd_2 e :=
  conclusion_iff check_3b2b686147cd_2 e
example : tests check_3b2b686147cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第五十五条（节选）　磁浮交通的规划、建设、运营和管理参照本条例执行。
参照执行与事项核对
-/
def check_a0188ff8101d_55 : Rule :=
  ⟨none, "磁浮交通的规划、建设、运营和管理", .byReference, "本条例执行", false⟩
theorem rule_a0188ff8101d_55 (e : Evidence) :
    review check_a0188ff8101d_55 e = expected check_a0188ff8101d_55 ↔ applies check_a0188ff8101d_55 e :=
  conclusion_iff check_a0188ff8101d_55 e
example : tests check_a0188ff8101d_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第四十四条（节选）　专用铁路、铁路专用线的安全管理，参照本条例的规定执行。
参照执行与事项核对
-/
def check_3e5067337c17_44 : Rule :=
  ⟨none, "专用铁路、铁路专用线的安全管理", .byReference, "本条例的规定执行", false⟩
theorem rule_3e5067337c17_44 (e : Evidence) :
    review check_3e5067337c17_44 e = expected check_3e5067337c17_44 ↔ applies check_3e5067337c17_44 e :=
  conclusion_iff check_3e5067337c17_44 e
example : tests check_3e5067337c17_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二条（节选）　市、区人民代表大会及其常务委员会，以及乡、镇人民代表大会审查和批准预算、预算调整方案、决算，监督预算执行及相关活动，适用本条例。
直接适用与事项核对
-/
def check_9b22b1f1488f_2 : Rule :=
  ⟨none, "市、区人民代表大会及其常务委员会，以及乡、镇人民代表大会审查和批准预算、预算调整方案、决算，监督预算执行及相关活动", .direct, "本条例", false⟩
theorem rule_9b22b1f1488f_2 (e : Evidence) :
    review check_9b22b1f1488f_2 e = expected check_9b22b1f1488f_2 ↔ applies check_9b22b1f1488f_2 e :=
  conclusion_iff check_9b22b1f1488f_2 e
example : tests check_9b22b1f1488f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第三条（节选）　本规定适用于本市范围内的吸收与创新活动。
直接适用与事项核对
-/
def check_c7d5c65f8696_3 : Rule :=
  ⟨none, "本市范围内的吸收与创新活动", .direct, "本规定", false⟩
theorem rule_c7d5c65f8696_3 (e : Evidence) :
    review check_c7d5c65f8696_3 e = expected check_c7d5c65f8696_3 ↔ applies check_c7d5c65f8696_3 e :=
  conclusion_iff check_c7d5c65f8696_3 e
example : tests check_c7d5c65f8696_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二条（节选）　本市港口的规划、建设、维护、经营、管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_f3a39d0f87f2_2 : Rule :=
  ⟨none, "本市港口的规划、建设、维护、经营、管理及其相关活动", .direct, "本条例", false⟩
theorem rule_f3a39d0f87f2_2 (e : Evidence) :
    review check_f3a39d0f87f2_2 e = expected check_f3a39d0f87f2_2 ↔ applies check_f3a39d0f87f2_2 e :=
  conclusion_iff check_f3a39d0f87f2_2 e
example : tests check_f3a39d0f87f2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
