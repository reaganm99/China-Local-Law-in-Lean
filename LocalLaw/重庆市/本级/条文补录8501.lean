import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第三条（节选）　本市各类企业、事业单位的专业技术人员继续教育及其管理，适用本条例。
直接适用与事项核对
-/
def check_a0da3fb73045_3 : Rule :=
  ⟨none, "本市各类企业、事业单位的专业技术人员继续教育及其管理", .direct, "本条例", false⟩
theorem rule_a0da3fb73045_3 (e : Evidence) :
    review check_a0da3fb73045_3 e = expected check_a0da3fb73045_3 ↔ applies check_a0da3fb73045_3 e :=
  conclusion_iff check_a0da3fb73045_3 e
example : tests check_a0da3fb73045_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二条（节选）　本市中小企业促进工作适用本条例。
直接适用与事项核对
-/
def check_01a011b1d5d0_2 : Rule :=
  ⟨none, "本市中小企业促进工作", .direct, "本条例", false⟩
theorem rule_01a011b1d5d0_2 (e : Evidence) :
    review check_01a011b1d5d0_2 e = expected check_01a011b1d5d0_2 ↔ applies check_01a011b1d5d0_2 e :=
  conclusion_iff check_01a011b1d5d0_2 e
example : tests check_01a011b1d5d0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二条（节选）　本市行政区域内促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动适用本条例。
直接适用与事项核对
-/
def check_50f12768379e_2 : Rule :=
  ⟨some "本市行政区域内", "促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", .direct, "本条例", false⟩
theorem rule_50f12768379e_2 (e : Evidence) :
    review check_50f12768379e_2 e = expected check_50f12768379e_2 ↔ applies check_50f12768379e_2 e :=
  conclusion_iff check_50f12768379e_2 e
example : tests check_50f12768379e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第二条（节选）　本条例适用于本市各级国家机关的信访工作和信访人的信访活动。
直接适用与事项核对
-/
def check_1c2cf33144fc_2 : Rule :=
  ⟨none, "本市各级国家机关的信访工作和信访人的信访活动", .direct, "本条例", false⟩
theorem rule_1c2cf33144fc_2 (e : Evidence) :
    review check_1c2cf33144fc_2 e = expected check_1c2cf33144fc_2 ↔ applies check_1c2cf33144fc_2 e :=
  conclusion_iff check_1c2cf33144fc_2 e
example : tests check_1c2cf33144fc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第六十一条（节选）　社会团体、企业事业单位、村（居）民委员会和其他组织的信访工作，参照本条例执行。
参照执行与事项核对
-/
def check_1c2cf33144fc_61 : Rule :=
  ⟨none, "社会团体、企业事业单位、村（居）民委员会和其他组织的信访工作", .byReference, "本条例执行", false⟩
theorem rule_1c2cf33144fc_61 (e : Evidence) :
    review check_1c2cf33144fc_61 e = expected check_1c2cf33144fc_61 ↔ applies check_1c2cf33144fc_61 e :=
  conclusion_iff check_1c2cf33144fc_61 e
example : tests check_1c2cf33144fc_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第六十二条（节选）　外国人、无国籍人、外国组织提出的信访事项，参照本条例执行。
参照执行与事项核对
-/
def check_1c2cf33144fc_62 : Rule :=
  ⟨none, "外国人、无国籍人、外国组织提出的信访事项", .byReference, "本条例执行", false⟩
theorem rule_1c2cf33144fc_62 (e : Evidence) :
    review check_1c2cf33144fc_62 e = expected check_1c2cf33144fc_62 ↔ applies check_1c2cf33144fc_62 e :=
  conclusion_iff check_1c2cf33144fc_62 e
example : tests check_1c2cf33144fc_62 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第二条（节选）　用于停放城市公共交通车辆、道路旅客运输车辆、道路货物运输车辆等的停车场，不适用本条例。
排除适用与事项核对
-/
def check_6771ebc2688f_2 : Rule :=
  ⟨none, "用于停放城市公共交通车辆、道路旅客运输车辆、道路货物运输车辆等的停车场", .exclude, "本条例", false⟩
theorem rule_6771ebc2688f_2 (e : Evidence) :
    review check_6771ebc2688f_2 e = expected check_6771ebc2688f_2 ↔ applies check_6771ebc2688f_2 e :=
  conclusion_iff check_6771ebc2688f_2 e
example : tests check_6771ebc2688f_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第二条（节选）　本市行政区域内公路的养护、路政、应急等管理适用本条例。
直接适用与事项核对
-/
def check_bd6e978d743a_2 : Rule :=
  ⟨some "本市行政区域内", "公路的养护、路政、应急等管理", .direct, "本条例", false⟩
theorem rule_bd6e978d743a_2 (e : Evidence) :
    review check_bd6e978d743a_2 e = expected check_bd6e978d743a_2 ↔ applies check_bd6e978d743a_2 e :=
  conclusion_iff check_bd6e978d743a_2 e
example : tests check_bd6e978d743a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第二条（节选）　本市农村公路的规划、建设、养护、使用、运营和管理，适用本条例。
直接适用与事项核对
-/
def check_ad3359e67892_2 : Rule :=
  ⟨none, "本市农村公路的规划、建设、养护、使用、运营和管理", .direct, "本条例", false⟩
theorem rule_ad3359e67892_2 (e : Evidence) :
    review check_ad3359e67892_2 e = expected check_ad3359e67892_2 ↔ applies check_ad3359e67892_2 e :=
  conclusion_iff check_ad3359e67892_2 e
example : tests check_ad3359e67892_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第五十四条（节选）　在诉讼活动外，司法鉴定机构和司法鉴定人开展法医类鉴定、物证类鉴定、声像资料鉴定，以及环境损害鉴定等国务院司法行政部门商最高人民法院、最高人民检察院确定的鉴定事项的活动，参照本条例执行。
参照执行与事项核对
-/
def check_7ec003e486ca_54 : Rule :=
  ⟨none, "在诉讼活动外，司法鉴定机构和司法鉴定人开展法医类鉴定、物证类鉴定、声像资料鉴定，以及环境损害鉴定等国务院司法行政部门商最高人民法院、最高人民检察院确定的鉴定事项的活动", .byReference, "本条例执行", false⟩
theorem rule_7ec003e486ca_54 (e : Evidence) :
    review check_7ec003e486ca_54 e = expected check_7ec003e486ca_54 ↔ applies check_7ec003e486ca_54 e :=
  conclusion_iff check_7ec003e486ca_54 e
example : tests check_7ec003e486ca_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第二条（节选）　本市居民最低生活保障适用本条例。
直接适用与事项核对
-/
def check_5d91112b9b8a_2 : Rule :=
  ⟨none, "本市居民最低生活保障", .direct, "本条例", false⟩
theorem rule_5d91112b9b8a_2 (e : Evidence) :
    review check_5d91112b9b8a_2 e = expected check_5d91112b9b8a_2 ↔ applies check_5d91112b9b8a_2 e :=
  conclusion_iff check_5d91112b9b8a_2 e
example : tests check_5d91112b9b8a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二条（节选）　本市城市规划区、镇规划区内的城市园林绿化规划、建设、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_11d468cecb90_2 : Rule :=
  ⟨none, "本市城市规划区、镇规划区内的城市园林绿化规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_11d468cecb90_2 (e : Evidence) :
    review check_11d468cecb90_2 e = expected check_11d468cecb90_2 ↔ applies check_11d468cecb90_2 e :=
  conclusion_iff check_11d468cecb90_2 e
example : tests check_11d468cecb90_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第二条（节选）　在本市城市、镇规划区内国有土地上从事房地产开发经营活动，实施房地产开发经营监督管理，适用本条例。
直接适用与事项核对
-/
def check_3f74a22250d8_2 : Rule :=
  ⟨none, "在本市城市、镇规划区内国有土地上从事房地产开发经营活动，实施房地产开发经营监督管理", .direct, "本条例", false⟩
theorem rule_3f74a22250d8_2 (e : Evidence) :
    review check_3f74a22250d8_2 e = expected check_3f74a22250d8_2 ↔ applies check_3f74a22250d8_2 e :=
  conclusion_iff check_3f74a22250d8_2 e
example : tests check_3f74a22250d8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二条（节选）　本市城镇开发边界内城市管线规划、建设、运行、维护以及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_7b5d1b11c9b6_2 : Rule :=
  ⟨none, "本市城镇开发边界内城市管线规划、建设、运行、维护以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_7b5d1b11c9b6_2 (e : Evidence) :
    review check_7b5d1b11c9b6_2 e = expected check_7b5d1b11c9b6_2 ↔ applies check_7b5d1b11c9b6_2 e :=
  conclusion_iff check_7b5d1b11c9b6_2 e
example : tests check_7b5d1b11c9b6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第二条（节选）　在本市城市、镇规划区国有土地上的房地产交易、房地产中介服务及其相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_5ac1555f3637_2 : Rule :=
  ⟨none, "在本市城市、镇规划区国有土地上的房地产交易、房地产中介服务及其相关管理活动", .direct, "本条例", false⟩
theorem rule_5ac1555f3637_2 (e : Evidence) :
    review check_5ac1555f3637_2 e = expected check_5ac1555f3637_2 ↔ applies check_5ac1555f3637_2 e :=
  conclusion_iff check_5ac1555f3637_2 e
example : tests check_5ac1555f3637_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第七十一条（节选）　本市公共租赁房的交易管理不适用本条例。
排除适用与事项核对
-/
def check_5ac1555f3637_71 : Rule :=
  ⟨none, "本市公共租赁房的交易管理", .exclude, "本条例", false⟩
theorem rule_5ac1555f3637_71 (e : Evidence) :
    review check_5ac1555f3637_71 e = expected check_5ac1555f3637_71 ↔ applies check_5ac1555f3637_71 e :=
  conclusion_iff check_5ac1555f3637_71 e
example : tests check_5ac1555f3637_71 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第二条（节选）　大足石刻的保护、利用、研究和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_b84bd87824c1_2 : Rule :=
  ⟨none, "大足石刻的保护、利用、研究和管理等活动", .direct, "本条例", false⟩
theorem rule_b84bd87824c1_2 (e : Evidence) :
    review check_b84bd87824c1_2 e = expected check_b84bd87824c1_2 ↔ applies check_b84bd87824c1_2 e :=
  conclusion_iff check_b84bd87824c1_2 e
example : tests check_b84bd87824c1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二十八条（节选）　在本市定居的香港特别行政区和澳门特别行政区居民及其眷属，外籍华人居住在本市的具有中国国籍的眷属，参照本办法执行。
参照执行与事项核对
-/
def check_9c2f813d52fd_28 : Rule :=
  ⟨none, "在本市定居的香港特别行政区和澳门特别行政区居民及其眷属，外籍华人居住在本市的具有中国国籍的眷属", .byReference, "本办法执行", false⟩
theorem rule_9c2f813d52fd_28 (e : Evidence) :
    review check_9c2f813d52fd_28 e = expected check_9c2f813d52fd_28 ↔ applies check_9c2f813d52fd_28 e :=
  conclusion_iff check_9c2f813d52fd_28 e
example : tests check_9c2f813d52fd_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第四十三条（节选）　街道办事处所辖的村适用本办法。
直接适用与事项核对
-/
def check_ec5f7c1f0bbc_43 : Rule :=
  ⟨none, "街道办事处所辖的村", .direct, "本办法", false⟩
theorem rule_ec5f7c1f0bbc_43 (e : Evidence) :
    review check_ec5f7c1f0bbc_43 e = expected check_ec5f7c1f0bbc_43 ↔ applies check_ec5f7c1f0bbc_43 e :=
  conclusion_iff check_ec5f7c1f0bbc_43 e
example : tests check_ec5f7c1f0bbc_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二条（节选）　本行政区域内家庭教育的实施、指导和服务，适用本条例。
直接适用与事项核对
-/
def check_c88e19429304_2 : Rule :=
  ⟨none, "本行政区域内家庭教育的实施、指导和服务", .direct, "本条例", false⟩
theorem rule_c88e19429304_2 (e : Evidence) :
    review check_c88e19429304_2 e = expected check_c88e19429304_2 ↔ applies check_c88e19429304_2 e :=
  conclusion_iff check_c88e19429304_2 e
example : tests check_c88e19429304_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第三十一条（节选）　梁山灯戏、秀山花灯、酉阳阳戏等本市其他地方戏曲剧种在流传分布区县（自治县）的保护传承，参照本条例执行。
参照执行与事项核对
-/
def check_4efb20da22f9_31 : Rule :=
  ⟨none, "梁山灯戏、秀山花灯、酉阳阳戏等本市其他地方戏曲剧种在流传分布区县（自治县）的保护传承", .byReference, "本条例执行", false⟩
theorem rule_4efb20da22f9_31 (e : Evidence) :
    review check_4efb20da22f9_31 e = expected check_4efb20da22f9_31 ↔ applies check_4efb20da22f9_31 e :=
  conclusion_iff check_4efb20da22f9_31 e
example : tests check_4efb20da22f9_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第二十四条（节选）　本市工程设计、时尚设计的创新发展、应用推广以及相关支持保障活动，参照本条例执行。
参照执行与事项核对
-/
def check_0603ba94536e_24 : Rule :=
  ⟨none, "本市工程设计、时尚设计的创新发展、应用推广以及相关支持保障活动", .byReference, "本条例执行", false⟩
theorem rule_0603ba94536e_24 (e : Evidence) :
    review check_0603ba94536e_24 e = expected check_0603ba94536e_24 ↔ applies check_0603ba94536e_24 e :=
  conclusion_iff check_0603ba94536e_24 e
example : tests check_0603ba94536e_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第二条（节选）　本条例适用于本市主城区的城市建成区和主城区以外的区县（自治县）政府所在地的城市建成区。
直接适用与事项核对
-/
def check_2d3be3925d68_2 : Rule :=
  ⟨none, "本市主城区的城市建成区和主城区以外的区县（自治县）政府所在地的城市建成区", .direct, "本条例", false⟩
theorem rule_2d3be3925d68_2 (e : Evidence) :
    review check_2d3be3925d68_2 e = expected check_2d3be3925d68_2 ↔ applies check_2d3be3925d68_2 e :=
  conclusion_iff check_2d3be3925d68_2 e
example : tests check_2d3be3925d68_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第五十五条（节选）　国家级新区、国家物流枢纽经济区、海关特殊监管区域，参照本条例执行。
参照执行与事项核对
-/
def check_319d75fe0530_55 : Rule :=
  ⟨none, "国家级新区、国家物流枢纽经济区、海关特殊监管区域", .byReference, "本条例执行", false⟩
theorem rule_319d75fe0530_55 (e : Evidence) :
    review check_319d75fe0530_55 e = expected check_319d75fe0530_55 ↔ applies check_319d75fe0530_55 e :=
  conclusion_iff check_319d75fe0530_55 e
example : tests check_319d75fe0530_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第四十条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和其他依法成立的组织开展志愿服务活动，参照本条例执行。
参照执行与事项核对
-/
def check_b0e86174e2ee_40 : Rule :=
  ⟨none, "国家机关、人民团体、企业事业单位、基层群众性自治组织和其他依法成立的组织开展志愿服务活动", .byReference, "本条例执行", false⟩
theorem rule_b0e86174e2ee_40 (e : Evidence) :
    review check_b0e86174e2ee_40 e = expected check_b0e86174e2ee_40 ↔ applies check_b0e86174e2ee_40 e :=
  conclusion_iff check_b0e86174e2ee_40 e
example : tests check_b0e86174e2ee_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第三条（节选）　在本市行政区域从事技术市场管理和技术贸易活动，适用本条例。
直接适用与事项核对
-/
def check_a3e27370ee86_3 : Rule :=
  ⟨none, "在本市行政区域从事技术市场管理和技术贸易活动", .direct, "本条例", false⟩
theorem rule_a3e27370ee86_3 (e : Evidence) :
    review check_a3e27370ee86_3 e = expected check_a3e27370ee86_3 ↔ applies check_a3e27370ee86_3 e :=
  conclusion_iff check_a3e27370ee86_3 e
example : tests check_a3e27370ee86_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二条（节选）　本市行政区域内渔业船舶和渔港水域的水上交通安全管理，参照本条例执行。
参照执行与事项核对
-/
def check_9ab1719119f5_2 : Rule :=
  ⟨some "本市行政区域内", "渔业船舶和渔港水域的水上交通安全管理", .byReference, "本条例执行", false⟩
theorem rule_9ab1719119f5_2 (e : Evidence) :
    review check_9ab1719119f5_2 e = expected check_9ab1719119f5_2 ↔ applies check_9ab1719119f5_2 e :=
  conclusion_iff check_9ab1719119f5_2 e
example : tests check_9ab1719119f5_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二条（节选）　国家流域管理机构在本市行政区域内的水文活动可以参照本条例执行。
可选参照与事项核对
-/
def check_0a720ed8e961_2 : Rule :=
  ⟨none, "国家流域管理机构在本市行政区域内的水文活动", .optional, "本条例执行", false⟩
theorem rule_0a720ed8e961_2 (e : Evidence) :
    review check_0a720ed8e961_2 e = expected check_0a720ed8e961_2 ↔ applies check_0a720ed8e961_2 e :=
  conclusion_iff check_0a720ed8e961_2 e
example : tests check_0a720ed8e961_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第二条（节选）　乡镇客运渡船运输的管理，不适用本条例。
排除适用与事项核对
-/
def check_fe14586dbbc0_2 : Rule :=
  ⟨none, "乡镇客运渡船运输的管理", .exclude, "本条例", false⟩
theorem rule_fe14586dbbc0_2 (e : Evidence) :
    review check_fe14586dbbc0_2 e = expected check_fe14586dbbc0_2 ↔ applies check_fe14586dbbc0_2 e :=
  conclusion_iff check_fe14586dbbc0_2 e
example : tests check_fe14586dbbc0_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第六十一条（节选）　农民购买、使用直接用于农业生产的生产资料或者接受相关服务，参照本条例执行。
参照执行与事项核对
-/
def check_04601ef9c3f2_61 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料或者接受相关服务", .byReference, "本条例执行", false⟩
theorem rule_04601ef9c3f2_61 (e : Evidence) :
    review check_04601ef9c3f2_61 e = expected check_04601ef9c3f2_61 ↔ applies check_04601ef9c3f2_61 e :=
  conclusion_iff check_04601ef9c3f2_61 e
example : tests check_04601ef9c3f2_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第二条（节选）　本市港口的规划、建设、维护、经营、管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_cc0e1a55e400_2 : Rule :=
  ⟨none, "本市港口的规划、建设、维护、经营、管理及其相关活动", .direct, "本条例", false⟩
theorem rule_cc0e1a55e400_2 (e : Evidence) :
    review check_cc0e1a55e400_2 e = expected check_cc0e1a55e400_2 ↔ applies check_cc0e1a55e400_2 e :=
  conclusion_iff check_cc0e1a55e400_2 e
example : tests check_cc0e1a55e400_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第二条（节选）　本条例适用于本市各级人民政府，市、区县（自治县）人民政府统计机构和有关部门组织实施的统计活动。
直接适用与事项核对
-/
def check_842985b7e795_2 : Rule :=
  ⟨none, "本市各级人民政府，市、区县（自治县）人民政府统计机构和有关部门组织实施的统计活动", .direct, "本条例", false⟩
theorem rule_842985b7e795_2 (e : Evidence) :
    review check_842985b7e795_2 e = expected check_842985b7e795_2 ↔ applies check_842985b7e795_2 e :=
  conclusion_iff check_842985b7e795_2 e
example : tests check_842985b7e795_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二条（节选）　因人为因素造成的地质灾害、高层建筑火灾等危及人员生命安全，需要实施避险人员转移的，参照本条例执行。
参照执行与事项核对
-/
def check_7204e72cd1df_2 : Rule :=
  ⟨none, "因人为因素造成的地质灾害、高层建筑火灾等危及人员生命安全，需要实施避险人员转移的", .byReference, "本条例执行", false⟩
theorem rule_7204e72cd1df_2 (e : Evidence) :
    review check_7204e72cd1df_2 e = expected check_7204e72cd1df_2 ↔ applies check_7204e72cd1df_2 e :=
  conclusion_iff check_7204e72cd1df_2 e
example : tests check_7204e72cd1df_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第二条（节选）　行政复议、审计、监察等专门监督活动，不适用本条例。
排除适用与事项核对
-/
def check_aef139b56dc8_2 : Rule :=
  ⟨none, "行政复议、审计、监察等专门监督活动", .exclude, "本条例", false⟩
theorem rule_aef139b56dc8_2 (e : Evidence) :
    review check_aef139b56dc8_2 e = expected check_aef139b56dc8_2 ↔ applies check_aef139b56dc8_2 e :=
  conclusion_iff check_aef139b56dc8_2 e
example : tests check_aef139b56dc8_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第四十四条（节选）　对见义勇为群体的表彰、奖励和保护，参照本条例相关规定执行。
参照执行与事项核对
-/
def check_96d0ed89e8f3_44 : Rule :=
  ⟨none, "对见义勇为群体的表彰、奖励和保护", .byReference, "本条例相关规定执行", true⟩
theorem rule_96d0ed89e8f3_44 (e : Evidence) :
    review check_96d0ed89e8f3_44 e = expected check_96d0ed89e8f3_44 ↔ applies check_96d0ed89e8f3_44 e :=
  conclusion_iff check_96d0ed89e8f3_44 e
example : tests check_96d0ed89e8f3_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第四十二条（节选）　乡（民族乡）、镇人民代表大会的预算审查监督参照本条例执行。
参照执行与事项核对
-/
def check_cba3fcc5f6a4_42 : Rule :=
  ⟨none, "乡（民族乡）、镇人民代表大会的预算审查监督", .byReference, "本条例执行", false⟩
theorem rule_cba3fcc5f6a4_42 (e : Evidence) :
    review check_cba3fcc5f6a4_42 e = expected check_cba3fcc5f6a4_42 ↔ applies check_cba3fcc5f6a4_42 e :=
  conclusion_iff check_cba3fcc5f6a4_42 e
example : tests check_cba3fcc5f6a4_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第二条（节选）　在本市经营的其他类型火锅的产业发展促进活动，参照本条例执行。
参照执行与事项核对
-/
def check_e17ec1af8ed5_2 : Rule :=
  ⟨none, "在本市经营的其他类型火锅的产业发展促进活动", .byReference, "本条例执行", false⟩
theorem rule_e17ec1af8ed5_2 (e : Evidence) :
    review check_e17ec1af8ed5_2 e = expected check_e17ec1af8ed5_2 ↔ applies check_e17ec1af8ed5_2 e :=
  conclusion_iff check_e17ec1af8ed5_2 e
example : tests check_e17ec1af8ed5_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
