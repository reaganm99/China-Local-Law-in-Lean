import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第六十三条（节选）　自贸试验区实行相对集中行政复议权制度，属于相对集中行政复议权范围的行政复议案件，申请人可以向片区管理机构申请行政复议。
可选程序对象核对
-/
def check_8238a70eabf2_63 : Rule := ⟨"自贸试验区实行相对集中行政复议权制度，属于相对集中行政复议权范围的行政复议案件，申请人", .permission, none, "片区管理机构", "申请", "行政复议"⟩
theorem rule_8238a70eabf2_63 (e : Evidence) (c : Claim) :
    review check_8238a70eabf2_63 e c = .matched ↔ matchesRule check_8238a70eabf2_63 e c :=
  matches_iff check_8238a70eabf2_63 e c
example : tests check_8238a70eabf2_63 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第七条（节选）　省人民代表大会主席团可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_a8dc95d80edd_7 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_a8dc95d80edd_7 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_7 e c = .matched ↔ matchesRule check_a8dc95d80edd_7 e c :=
  matches_iff check_a8dc95d80edd_7 e c
example : tests check_a8dc95d80edd_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第八条（节选）　十名以上的省人民代表大会代表联名，可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_a8dc95d80edd_8 : Rule := ⟨"十名以上的省人民代表大会代表联名，", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_a8dc95d80edd_8 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_8 e c = .matched ↔ matchesRule check_a8dc95d80edd_8 e c :=
  matches_iff check_a8dc95d80edd_8 e c
example : tests check_a8dc95d80edd_8 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第十七条（节选）　常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_a8dc95d80edd_17 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_a8dc95d80edd_17 (e : Evidence) (c : Claim) :
    review check_a8dc95d80edd_17 e c = .matched ↔ matchesRule check_a8dc95d80edd_17 e c :=
  matches_iff check_a8dc95d80edd_17 e c
example : tests check_a8dc95d80edd_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十二条（节选）　个别特殊情况不能按时报送的，提名人应当向主任会议作出说明，
义务接收对象核对
-/
def check_810702b3ed5d_12 : Rule := ⟨"个别特殊情况不能按时报送的，提名人", .obligation, none, "主任会议", "作出", "说明"⟩
theorem rule_810702b3ed5d_12 (e : Evidence) (c : Claim) :
    review check_810702b3ed5d_12 e c = .matched ↔ matchesRule check_810702b3ed5d_12 e c :=
  matches_iff check_810702b3ed5d_12 e c
example : tests check_810702b3ed5d_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第三条（节选）　职工在其合法权益受到侵害时，被侵害人及其近亲属有权向劳动行政部门和工会投诉，
权利行使对象核对
-/
def check_f623fb229e98_3 : Rule := ⟨"职工在其合法权益受到侵害时，被侵害人及其近亲属", .right, none, "劳动行政部门和工会", "投诉", ""⟩
theorem rule_f623fb229e98_3 (e : Evidence) (c : Claim) :
    review check_f623fb229e98_3 e c = .matched ↔ matchesRule check_f623fb229e98_3 e c :=
  matches_iff check_f623fb229e98_3 e c
example : tests check_f623fb229e98_3 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第二十四条（节选）　从事闽台职业教育合作的台湾地区的组织、个人合法权益受到侵害时，可以向县级以上地方人民政府教育行政部门和其他有关部门投诉，
可选程序对象核对
-/
def check_52a10519b3e4_24 : Rule := ⟨"从事闽台职业教育合作的台湾地区的组织、个人合法权益受到侵害时，", .permission, none, "县级以上地方人民政府教育行政部门和其他有关部门", "投诉", ""⟩
theorem rule_52a10519b3e4_24 (e : Evidence) (c : Claim) :
    review check_52a10519b3e4_24 e c = .matched ↔ matchesRule check_52a10519b3e4_24 e c :=
  matches_iff check_52a10519b3e4_24 e c
example : tests check_52a10519b3e4_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第十四条（节选）　按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当向所在地的县级人民政府自然资源主管部门提出申请，
义务接收对象核对
-/
def check_a6764ba02342_14 : Rule := ⟨"按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，", .obligation, none, "所在地的县级人民政府自然资源主管部门", "提出", "申请"⟩
theorem rule_a6764ba02342_14 (e : Evidence) (c : Claim) :
    review check_a6764ba02342_14 e c = .matched ↔ matchesRule check_a6764ba02342_14 e c :=
  matches_iff check_a6764ba02342_14 e c
example : tests check_a6764ba02342_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十五条（节选）　职工和退休人员享受基本养老保险的合法权益受到侵害时，可以依法向劳动争议仲裁委员会申请仲裁，
可选程序对象核对
-/
def check_ba140424a521_45 : Rule := ⟨"职工和退休人员享受基本养老保险的合法权益受到侵害时，", .permission, some "依法", "劳动争议仲裁委员会", "申请", "仲裁"⟩
theorem rule_ba140424a521_45 (e : Evidence) (c : Claim) :
    review check_ba140424a521_45 e c = .matched ↔ matchesRule check_ba140424a521_45 e c :=
  matches_iff check_ba140424a521_45 e c
example : tests check_ba140424a521_45 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四十五条（节选）　妇女持身份证、户口本和结婚证等证明夫妻关系的有效证件，可以依法向房地产行政管理、车辆管理等单位申请查询配偶的财产状况，
可选程序对象核对
-/
def check_6b6067f62677_45 : Rule := ⟨"妇女持身份证、户口本和结婚证等证明夫妻关系的有效证件，", .permission, some "依法", "房地产行政管理、车辆管理等单位", "申请", "查询配偶的财产状况"⟩
theorem rule_6b6067f62677_45 (e : Evidence) (c : Claim) :
    review check_6b6067f62677_45 e c = .matched ↔ matchesRule check_6b6067f62677_45 e c :=
  matches_iff check_6b6067f62677_45 e c
example : tests check_6b6067f62677_45 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十五条（节选）　被征收方对补偿款额有异议，经协商达不成协议的，可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_c72ec35c080a_15 : Rule := ⟨"被征收方对补偿款额有异议，经协商达不成协议的，", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_c72ec35c080a_15 (e : Evidence) (c : Claim) :
    review check_c72ec35c080a_15 e c = .matched ↔ matchesRule check_c72ec35c080a_15 e c :=
  matches_iff check_c72ec35c080a_15 e c
example : tests check_c72ec35c080a_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第五十三条（节选）　县级以上地方各级人民政府、监察委员会、人民法院和人民检察院，可以向本级人民代表大会常务委员会提出对监督法第六十条所列国家机关工作人员的撤职案，
可选程序对象核对
-/
def check_0b08bedcdc43_53 : Rule := ⟨"县级以上地方各级人民政府、监察委员会、人民法院和人民检察院，", .permission, none, "本级人民代表大会常务委员会", "提出", "对监督法第六十条所列国家机关工作人员的撤职案"⟩
theorem rule_0b08bedcdc43_53 (e : Evidence) (c : Claim) :
    review check_0b08bedcdc43_53 e c = .matched ↔ matchesRule check_0b08bedcdc43_53 e c :=
  matches_iff check_0b08bedcdc43_53 e c
example : tests check_0b08bedcdc43_53 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第十一条（节选）　建设单位在建设工程开工前，应当向所在地县级人民政府广播电视行政管理部门查询广播电视地下管线等资料，
义务接收对象核对
-/
def check_568a48b678f6_11 : Rule := ⟨"建设单位在建设工程开工前，", .obligation, none, "所在地县级人民政府广播电视行政管理部门", "查询", "广播电视地下管线等资料"⟩
theorem rule_568a48b678f6_11 (e : Evidence) (c : Claim) :
    review check_568a48b678f6_11 e c = .matched ↔ matchesRule check_568a48b678f6_11 e c :=
  matches_iff check_568a48b678f6_11 e c
example : tests check_568a48b678f6_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十条（节选）　法律规定的机关和社会组织提起公益诉讼，可以依法向负有水环境保护监督管理职责的部门申请调取监测数据、污染损害证据等协助，
可选程序对象核对
-/
def check_b68f96ee18c7_10 : Rule := ⟨"法律规定的机关和社会组织提起公益诉讼，", .permission, some "依法", "负有水环境保护监督管理职责的部门", "申请", "调取监测数据、污染损害证据等协助"⟩
theorem rule_b68f96ee18c7_10 (e : Evidence) (c : Claim) :
    review check_b68f96ee18c7_10 e c = .matched ↔ matchesRule check_b68f96ee18c7_10 e c :=
  matches_iff check_b68f96ee18c7_10 e c
example : tests check_b68f96ee18c7_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第十一条（节选）　申请滩涂水产养殖证的，应当向所在地的乡（镇）人民政府提出申请，
义务接收对象核对
-/
def check_c9b5488f0aca_11 : Rule := ⟨"申请滩涂水产养殖证的，", .obligation, none, "所在地的乡（镇）人民政府", "提出", "申请"⟩
theorem rule_c9b5488f0aca_11 (e : Evidence) (c : Claim) :
    review check_c9b5488f0aca_11 e c = .matched ↔ matchesRule check_c9b5488f0aca_11 e c :=
  matches_iff check_c9b5488f0aca_11 e c
example : tests check_c9b5488f0aca_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第二十八条（节选）　本行政区域内调整补充有困难的，应当向上一级人民政府提出申请，
义务接收对象核对
-/
def check_f4396bc09c9d_28 : Rule := ⟨"本行政区域内调整补充有困难的，", .obligation, none, "上一级人民政府", "提出", "申请"⟩
theorem rule_f4396bc09c9d_28 (e : Evidence) (c : Claim) :
    review check_f4396bc09c9d_28 e c = .matched ↔ matchesRule check_f4396bc09c9d_28 e c :=
  matches_iff check_f4396bc09c9d_28 e c
example : tests check_f4396bc09c9d_28 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第七条（节选）　勘查矿产资源，必须依法向地质矿产主管部门申请取得探矿权。
义务接收对象核对
-/
def check_db10386e0afb_7 : Rule := ⟨"勘查矿产资源，", .obligation, some "依法", "地质矿产主管部门", "申请", "取得探矿权"⟩
theorem rule_db10386e0afb_7 (e : Evidence) (c : Claim) :
    review check_db10386e0afb_7 e c = .matched ↔ matchesRule check_db10386e0afb_7 e c :=
  matches_iff check_db10386e0afb_7 e c
example : tests check_db10386e0afb_7 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十七条（节选）　开采矿产资源，必须依法向地质矿产主管部门申请取得采矿权。
义务接收对象核对
-/
def check_db10386e0afb_17 : Rule := ⟨"开采矿产资源，", .obligation, some "依法", "地质矿产主管部门", "申请", "取得采矿权"⟩
theorem rule_db10386e0afb_17 (e : Evidence) (c : Claim) :
    review check_db10386e0afb_17 e c = .matched ↔ matchesRule check_db10386e0afb_17 e c :=
  matches_iff check_db10386e0afb_17 e c
example : tests check_db10386e0afb_17 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第十条（节选）　公民、法人和其他组织可以向县级以上地方人民政府文化主管部门提供非物质文化遗产线索，
可选程序对象核对
-/
def check_a7b32e078eb1_10 : Rule := ⟨"公民、法人和其他组织", .permission, none, "县级以上地方人民政府文化主管部门", "提供", "非物质文化遗产线索"⟩
theorem rule_a7b32e078eb1_10 (e : Evidence) (c : Claim) :
    review check_a7b32e078eb1_10 e c = .matched ↔ matchesRule check_a7b32e078eb1_10 e c :=
  matches_iff check_a7b32e078eb1_10 e c
example : tests check_a7b32e078eb1_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第十二条（节选）　公民、法人和其他组织认为某项非物质文化遗产体现当地优秀传统文化，具有重要历史、文学、艺术、科学价值，可以向县级以上地方人民政府文化主管部门提出列入代表性项目名录的建议。
可选程序对象核对
-/
def check_a7b32e078eb1_12 : Rule := ⟨"公民、法人和其他组织认为某项非物质文化遗产体现当地优秀传统文化，具有重要历史、文学、艺术、科学价值，", .permission, none, "县级以上地方人民政府文化主管部门", "提出", "列入代表性项目名录的建议"⟩
theorem rule_a7b32e078eb1_12 (e : Evidence) (c : Claim) :
    review check_a7b32e078eb1_12 e c = .matched ↔ matchesRule check_a7b32e078eb1_12 e c :=
  matches_iff check_a7b32e078eb1_12 e c
example : tests check_a7b32e078eb1_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
