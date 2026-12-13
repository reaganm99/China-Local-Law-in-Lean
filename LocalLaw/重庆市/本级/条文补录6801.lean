import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第二十六条（节选）　专门教育学校所在地的教育行政部门负责业务监督、指导。
分工和事项分别核对
-/
def check_309203bf7c3a_26 : Rule :=
  ⟨"专门教育学校所在地的教育行政部门", "", .responsible, none, "业务监督、指导"⟩
theorem rule_309203bf7c3a_26 (e : Evidence) :
    review check_309203bf7c3a_26 e = .matched ↔ confirmed check_309203bf7c3a_26 e :=
  matched_iff check_309203bf7c3a_26 e
example : tests check_309203bf7c3a_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三十二条（节选）　市教育行政部门统一组织教师资格考试和资格认定，
分工和事项分别核对
-/
def check_309203bf7c3a_32 : Rule :=
  ⟨"市教育行政部门", "统一", .organize, none, "教师资格考试和资格认定"⟩
theorem rule_309203bf7c3a_32 (e : Evidence) :
    review check_309203bf7c3a_32 e = .matched ↔ confirmed check_309203bf7c3a_32 e :=
  matched_iff check_309203bf7c3a_32 e
example : tests check_309203bf7c3a_32 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二十条（节选）　代表资格审查委员会负责审查本级人民代表大会在本届内补选的代表和换届时选出的下一届代表的代表资格，
分工和事项分别核对
-/
def check_2469a33f4d6e_20 : Rule :=
  ⟨"代表资格审查委员会", "", .responsible, none, "审查本级人民代表大会在本届内补选的代表和换届时选出的下一届代表的代表资格"⟩
theorem rule_2469a33f4d6e_20 (e : Evidence) :
    review check_2469a33f4d6e_20 e = .matched ↔ confirmed check_2469a33f4d6e_20 e :=
  matched_iff check_2469a33f4d6e_20 e
example : tests check_2469a33f4d6e_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第四条（节选）　区县（自治县）人民政府负责本行政区域内停车管理工作，
分工和明示地域核对
-/
def check_6771ebc2688f_4 : Rule :=
  ⟨"区县（自治县）人民政府", "", .responsible, (some "本行政区域内"), "停车管理工作"⟩
theorem rule_6771ebc2688f_4 (e : Evidence) :
    review check_6771ebc2688f_4 e = .matched ↔ confirmed check_6771ebc2688f_4 e :=
  matched_iff check_6771ebc2688f_4 e
example : tests check_6771ebc2688f_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第五条（节选）　市交通运输主管部门主管全市公路管理工作，
分工和明示地域核对
-/
def check_bd6e978d743a_5 : Rule :=
  ⟨"市交通运输主管部门", "", .inCharge, (some "全市"), "公路管理工作"⟩
theorem rule_bd6e978d743a_5 (e : Evidence) :
    review check_bd6e978d743a_5 e = .matched ↔ confirmed check_bd6e978d743a_5 e :=
  matched_iff check_bd6e978d743a_5 e
example : tests check_bd6e978d743a_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第十八条（节选）　区县（自治县）人民政府负责筹集乡道、村道养护资金，
分工和事项分别核对
-/
def check_bd6e978d743a_18 : Rule :=
  ⟨"区县（自治县）人民政府", "", .responsible, none, "筹集乡道、村道养护资金"⟩
theorem rule_bd6e978d743a_18 (e : Evidence) :
    review check_bd6e978d743a_18 e = .matched ↔ confirmed check_bd6e978d743a_18 e :=
  matched_iff check_bd6e978d743a_18 e
example : tests check_bd6e978d743a_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第五条（节选）　区县（自治县）人民政府负责本行政区域历史文化名城、名镇、名村、街区，
分工和事项分别核对
-/
def check_ddf2fb5a196c_5 : Rule :=
  ⟨"区县（自治县）人民政府", "", .responsible, none, "本行政区域历史文化名城、名镇、名村、街区"⟩
theorem rule_ddf2fb5a196c_5 (e : Evidence) :
    review check_ddf2fb5a196c_5 e = .matched ↔ confirmed check_ddf2fb5a196c_5 e :=
  matched_iff check_ddf2fb5a196c_5 e
example : tests check_ddf2fb5a196c_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第六条（节选）　市司法行政部门所属的司法鉴定工作机构承担本市行政区域内司法鉴定管理的技术辅助工作。
分工和事项分别核对
-/
def check_7ec003e486ca_6 : Rule :=
  ⟨"市司法行政部门所属的司法鉴定工作机构", "", .undertake, none, "本市行政区域内司法鉴定管理的技术辅助工作"⟩
theorem rule_7ec003e486ca_6 (e : Evidence) :
    review check_7ec003e486ca_6 e = .matched ↔ confirmed check_7ec003e486ca_6 e :=
  matched_iff check_7ec003e486ca_6 e
example : tests check_7ec003e486ca_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第六十二条（节选）　乡镇人民代表大会主席团负责对报送备案的行政规范性文件进行审查，
分工和事项分别核对
-/
def check_db50c4654fe3_62 : Rule :=
  ⟨"乡镇人民代表大会主席团", "", .responsible, none, "对报送备案的行政规范性文件进行审查"⟩
theorem rule_db50c4654fe3_62 (e : Evidence) :
    review check_db50c4654fe3_62 e = .matched ↔ confirmed check_db50c4654fe3_62 e :=
  matched_iff check_db50c4654fe3_62 e
example : tests check_db50c4654fe3_62 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第四十条（节选）　市城市管线综合管理部门负责建设和维护城市数字管线应用系统，
分工和事项分别核对
-/
def check_7b5d1b11c9b6_40 : Rule :=
  ⟨"市城市管线综合管理部门", "", .responsible, none, "建设和维护城市数字管线应用系统"⟩
theorem rule_7b5d1b11c9b6_40 (e : Evidence) :
    review check_7b5d1b11c9b6_40 e = .matched ↔ confirmed check_7b5d1b11c9b6_40 e :=
  matched_iff check_7b5d1b11c9b6_40 e
example : tests check_7b5d1b11c9b6_40 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第十八条（节选）　市司法行政部门负责建设、管理全市统一的行政执法以及执法监督数字应用，
分工和事项分别核对
-/
def check_e4b13ef22c8d_18 : Rule :=
  ⟨"市司法行政部门", "", .responsible, none, "建设、管理全市统一的行政执法以及执法监督数字应用"⟩
theorem rule_e4b13ef22c8d_18 (e : Evidence) :
    review check_e4b13ef22c8d_18 e = .matched ↔ confirmed check_e4b13ef22c8d_18 e :=
  matched_iff check_e4b13ef22c8d_18 e
example : tests check_e4b13ef22c8d_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第七条（节选）　市人民政府组织大足区人民政府和市文物、发展改革、住房城乡建设、规划自然资源等有关部门编制大足石刻保护规划，
分工和事项分别核对
-/
def check_b84bd87824c1_7 : Rule :=
  ⟨"市人民政府", "", .organize, none, "大足区人民政府和市文物、发展改革、住房城乡建设、规划自然资源等有关部门编制大足石刻保护规划"⟩
theorem rule_b84bd87824c1_7 (e : Evidence) :
    review check_b84bd87824c1_7 e = .matched ↔ confirmed check_b84bd87824c1_7 e :=
  matched_iff check_b84bd87824c1_7 e
example : tests check_b84bd87824c1_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第六条（节选）　各级人民政府负责本条例的贯彻实施。
分工和事项分别核对
-/
def check_9d665c54bbbc_6 : Rule :=
  ⟨"各级人民政府", "", .responsible, none, "本条例的贯彻实施"⟩
theorem rule_9d665c54bbbc_6 (e : Evidence) :
    review check_9d665c54bbbc_6 e = .matched ↔ confirmed check_9d665c54bbbc_6 e :=
  matched_iff check_9d665c54bbbc_6 e
example : tests check_9d665c54bbbc_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十八条（节选）　县级以上妇幼保健机构承担本地区母婴保健业务工作的质量监测、技术指导与信息管理。
分工和明示地域核对
-/
def check_e957d3c4857e_38 : Rule :=
  ⟨"县级以上妇幼保健机构", "", .undertake, (some "本地区"), "母婴保健业务工作的质量监测、技术指导与信息管理"⟩
theorem rule_e957d3c4857e_38 (e : Evidence) :
    review check_e957d3c4857e_38 e = .matched ↔ confirmed check_e957d3c4857e_38 e :=
  matched_iff check_e957d3c4857e_38 e
example : tests check_e957d3c4857e_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十二条（节选）　红十字会基层组织负责发展会员、志愿者，
分工和事项分别核对
-/
def check_19c49ad7ff09_12 : Rule :=
  ⟨"红十字会基层组织", "", .responsible, none, "发展会员、志愿者"⟩
theorem rule_19c49ad7ff09_12 (e : Evidence) :
    review check_19c49ad7ff09_12 e = .matched ↔ confirmed check_19c49ad7ff09_12 e :=
  matched_iff check_19c49ad7ff09_12 e
example : tests check_19c49ad7ff09_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第六条（节选）　市和区县（自治县）民族事务主管部门分别负责本行政区域内的民族事务工作，
分工和明示地域核对
-/
def check_e64bb3ae9cd4_6 : Rule :=
  ⟨"市和区县（自治县）民族事务主管部门", "分别", .responsible, (some "本行政区域内的"), "民族事务工作"⟩
theorem rule_e64bb3ae9cd4_6 (e : Evidence) :
    review check_e64bb3ae9cd4_6 e = .matched ↔ confirmed check_e64bb3ae9cd4_6 e :=
  matched_iff check_e64bb3ae9cd4_6 e
example : tests check_e64bb3ae9cd4_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十四条（节选）　市规划自然资源主管部门负责建立和维护测绘仪器检定场，
分工和事项分别核对
-/
def check_df27ece25c7e_14 : Rule :=
  ⟨"市规划自然资源主管部门", "", .responsible, none, "建立和维护测绘仪器检定场"⟩
theorem rule_df27ece25c7e_14 (e : Evidence) :
    review check_df27ece25c7e_14 e = .matched ↔ confirmed check_df27ece25c7e_14 e :=
  matched_iff check_df27ece25c7e_14 e
example : tests check_df27ece25c7e_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十条（节选）　市规划自然资源主管部门负责统筹管理全市通用性强、使用频率高、使用财政资金的航空航天遥感影像数据，
分工和事项分别核对
-/
def check_df27ece25c7e_20 : Rule :=
  ⟨"市规划自然资源主管部门", "", .responsible, none, "统筹管理全市通用性强、使用频率高、使用财政资金的航空航天遥感影像数据"⟩
theorem rule_df27ece25c7e_20 (e : Evidence) :
    review check_df27ece25c7e_20 e = .matched ↔ confirmed check_df27ece25c7e_20 e :=
  matched_iff check_df27ece25c7e_20 e
example : tests check_df27ece25c7e_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第三十九条（节选）　市规划自然资源主管部门负责组织编制全市大型地图集（册）和政务工作用图，
分工和事项分别核对
-/
def check_df27ece25c7e_39 : Rule :=
  ⟨"市规划自然资源主管部门", "", .responsible, none, "组织编制全市大型地图集（册）和政务工作用图"⟩
theorem rule_df27ece25c7e_39 (e : Evidence) :
    review check_df27ece25c7e_39 e = .matched ↔ confirmed check_df27ece25c7e_39 e :=
  matched_iff check_df27ece25c7e_39 e
example : tests check_df27ece25c7e_39 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作，
分工和明示地域核对
-/
def check_e044c29a15fc_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "消防工作"⟩
theorem rule_e044c29a15fc_4 (e : Evidence) :
    review check_e044c29a15fc_4 e = .matched ↔ confirmed check_e044c29a15fc_4 e :=
  matched_iff check_e044c29a15fc_4 e
example : tests check_e044c29a15fc_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第四条（节选）　市燃气管理部门负责全市液化气经营监督管理工作，
分工和明示地域核对
-/
def check_cd55c1200222_4 : Rule :=
  ⟨"市燃气管理部门", "", .responsible, (some "全市"), "液化气经营监督管理工作"⟩
theorem rule_cd55c1200222_4 (e : Evidence) :
    review check_cd55c1200222_4 e = .matched ↔ confirmed check_cd55c1200222_4 e :=
  matched_iff check_cd55c1200222_4 e
example : tests check_cd55c1200222_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第五条（节选）　生态环境主管部门负责组织协调、监督指导本行政区域内的生态文明宣传教育工作，
分工和事项分别核对
-/
def check_37dd5b3ab33a_5 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "组织协调、监督指导本行政区域内的生态文明宣传教育工作"⟩
theorem rule_37dd5b3ab33a_5 (e : Evidence) :
    review check_37dd5b3ab33a_5 e = .matched ↔ confirmed check_37dd5b3ab33a_5 e :=
  matched_iff check_37dd5b3ab33a_5 e
example : tests check_37dd5b3ab33a_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第五条（节选）　社会保障卡合作金融机构负责社会保障卡金融功能的服务和保障，
分工和事项分别核对
-/
def check_c0ee4c4494de_5 : Rule :=
  ⟨"社会保障卡合作金融机构", "", .responsible, none, "社会保障卡金融功能的服务和保障"⟩
theorem rule_c0ee4c4494de_5 (e : Evidence) :
    review check_c0ee4c4494de_5 e = .matched ↔ confirmed check_c0ee4c4494de_5 e :=
  matched_iff check_c0ee4c4494de_5 e
example : tests check_c0ee4c4494de_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第五条（节选）　县级以上地方人民政府绿化委员会，统一负责本行政区的绿化工作，
分工和事项分别核对
-/
def check_6a51f6bb66ea_5 : Rule :=
  ⟨"县级以上地方人民政府绿化委员会", "统一", .responsible, none, "本行政区的绿化工作"⟩
theorem rule_6a51f6bb66ea_5 (e : Evidence) :
    review check_6a51f6bb66ea_5 e = .matched ↔ confirmed check_6a51f6bb66ea_5 e :=
  matched_iff check_6a51f6bb66ea_5 e
example : tests check_6a51f6bb66ea_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第十二条（节选）　市家蚕品种审定委员会负责对全市新蚕品种和引进蚕品种的审定，
分工和事项分别核对
-/
def check_bc4b0a915e8e_12 : Rule :=
  ⟨"市家蚕品种审定委员会", "", .responsible, none, "对全市新蚕品种和引进蚕品种的审定"⟩
theorem rule_bc4b0a915e8e_12 (e : Evidence) :
    review check_bc4b0a915e8e_12 e = .matched ↔ confirmed check_bc4b0a915e8e_12 e :=
  matched_iff check_bc4b0a915e8e_12 e
example : tests check_bc4b0a915e8e_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第十四条（节选）　轨道交通建设单位负责组织实施轨道交通工程建设，
分工和事项分别核对
-/
def check_ffbbccced29c_14 : Rule :=
  ⟨"轨道交通建设单位", "", .responsible, none, "组织实施轨道交通工程建设"⟩
theorem rule_ffbbccced29c_14 (e : Evidence) :
    review check_ffbbccced29c_14 e = .matched ↔ confirmed check_ffbbccced29c_14 e :=
  matched_iff check_ffbbccced29c_14 e
example : tests check_ffbbccced29c_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第四十三条（节选）　运营单位负责轨道交通设施范围内的环境卫生、运营秩序等公共事务的日常管理，
分工和事项分别核对
-/
def check_ffbbccced29c_43 : Rule :=
  ⟨"运营单位", "", .responsible, none, "轨道交通设施范围内的环境卫生、运营秩序等公共事务的日常管理"⟩
theorem rule_ffbbccced29c_43 (e : Evidence) :
    review check_ffbbccced29c_43 e = .matched ↔ confirmed check_ffbbccced29c_43 e :=
  matched_iff check_ffbbccced29c_43 e
example : tests check_ffbbccced29c_43 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十四条（节选）　电力部门负责落实防汛抗旱应急供电保障措施，
分工和事项分别核对
-/
def check_fc6ab9ce9327_44 : Rule :=
  ⟨"电力部门", "", .responsible, none, "落实防汛抗旱应急供电保障措施"⟩
theorem rule_fc6ab9ce9327_44 (e : Evidence) :
    review check_fc6ab9ce9327_44 e = .matched ↔ confirmed check_fc6ab9ce9327_44 e :=
  matched_iff check_fc6ab9ce9327_44 e
example : tests check_fc6ab9ce9327_44 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
