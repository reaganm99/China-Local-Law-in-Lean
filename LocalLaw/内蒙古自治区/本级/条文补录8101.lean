import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第三十九条（节选）　区内举办的国际性展览展销活动，主办单位应当为中小企业安排适当数量的展位，
为字限定与同案行为核对
-/
def check_f5d37619ae8b_39 : Rule :=
  ⟨"区内举办的国际性展览展销活动，主办单位", false, .forParty, "中小企业", "安排", "适当数量的展位"⟩
theorem rule_f5d37619ae8b_39 (e : Evidence) :
    review check_f5d37619ae8b_39 e = .matched ↔ confirmed check_f5d37619ae8b_39 e :=
  matched_iff check_f5d37619ae8b_39 e
example : tests check_f5d37619ae8b_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第十六条（节选）　代表可以对承办单位的确定提出建议，
对字限定与同案行为核对
-/
def check_9fc243516b90_16 : Rule :=
  ⟨"代表", true, .regarding, "承办单位的确定", "提出", "建议"⟩
theorem rule_9fc243516b90_16 (e : Evidence) :
    review check_9fc243516b90_16 e = .matched ↔ confirmed check_9fc243516b90_16 e :=
  matched_iff check_9fc243516b90_16 e
example : tests check_9fc243516b90_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十条（节选）　有关的专门委员会或者常务委员会有关工作机构应当对地方性法规案的必要性、合法性、可行性进行审查，
对字限定与同案行为核对
-/
def check_da16ed88b4cb_30 : Rule :=
  ⟨"有关的专门委员会或者常务委员会有关工作机构", false, .regarding, "地方性法规案的必要性、合法性、可行性", "进行", "审查"⟩
theorem rule_da16ed88b4cb_30 (e : Evidence) :
    review check_da16ed88b4cb_30 e = .matched ↔ confirmed check_da16ed88b4cb_30 e :=
  matched_iff check_da16ed88b4cb_30 e
example : tests check_da16ed88b4cb_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八十二条（节选）　常务委员会法制工作机构可以对有关地方性法规、自治条例和单行条例的询问予以答复，
对字限定与同案行为核对
-/
def check_da16ed88b4cb_82 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规、自治条例和单行条例的询问", "予以", "答复"⟩
theorem rule_da16ed88b4cb_82 (e : Evidence) :
    review check_da16ed88b4cb_82 e = .matched ↔ confirmed check_da16ed88b4cb_82 e :=
  matched_iff check_da16ed88b4cb_82 e
example : tests check_da16ed88b4cb_82 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二十六条（节选）　常务委员会主任会议、自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院、自治区人民代表大会专门委员会或者常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案。
向字限定与同案行为核对
-/
def check_3f6593e7d9cb_26 : Rule :=
  ⟨"常务委员会主任会议、自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院、自治区人民代表大会专门委员会或者常务委员会组成人员五人以上联名，", true, .toward, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_3f6593e7d9cb_26 (e : Evidence) :
    review check_3f6593e7d9cb_26 e = .matched ↔ confirmed check_3f6593e7d9cb_26 e :=
  matched_iff check_3f6593e7d9cb_26 e
example : tests check_3f6593e7d9cb_26 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十二条（节选）　自治区人民代表大会举行会议的时候，自治区人民代表大会代表可以对各方面工作提出建议、批评和意见。
对字限定与同案行为核对
-/
def check_f3c0ede61e6b_62 : Rule :=
  ⟨"自治区人民代表大会举行会议的时候，自治区人民代表大会代表", true, .regarding, "各方面工作", "提出", "建议、批评和意见"⟩
theorem rule_f3c0ede61e6b_62 (e : Evidence) :
    review check_f3c0ede61e6b_62 e = .matched ↔ confirmed check_f3c0ede61e6b_62 e :=
  matched_iff check_f3c0ede61e6b_62 e
example : tests check_f3c0ede61e6b_62 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十九条（节选）　旗县级以上人民代表大会常务委员会加强企业国有资产监督，听取和审议本级人民政府履行出资人职责的情况和企业国有资产监督管理情况的专项工作报告，应当与预算决算审查监督紧密衔接，
与字限定与同案行为核对
-/
def check_f2e590ff8ada_39 : Rule :=
  ⟨"旗县级以上人民代表大会常务委员会加强企业国有资产监督，听取和审议本级人民政府履行出资人职责的情况和企业国有资产监督管理情况的专项工作报告，", false, .withParty, "预算决算审查监督紧密", "衔接", ""⟩
theorem rule_f2e590ff8ada_39 (e : Evidence) :
    review check_f2e590ff8ada_39 e = .matched ↔ confirmed check_f2e590ff8ada_39 e :=
  matched_iff check_f2e590ff8ada_39 e
example : tests check_f2e590ff8ada_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第六条（节选）　旗县级以上人民政府人力资源社会保障行政部门、工会组织和代表企业方面的组织，应当对劳动关系的重大问题建立三方协商制度。
对字限定与同案行为核对
-/
def check_71cb23cbecdd_6 : Rule :=
  ⟨"旗县级以上人民政府人力资源社会保障行政部门、工会组织和代表企业方面的组织，", false, .regarding, "劳动关系的重大问题", "建立", "三方协商制度"⟩
theorem rule_71cb23cbecdd_6 (e : Evidence) :
    review check_71cb23cbecdd_6 e = .matched ↔ confirmed check_71cb23cbecdd_6 e :=
  matched_iff check_71cb23cbecdd_6 e
example : tests check_71cb23cbecdd_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第十九条（节选）　施工总承包单位应当在施工现场醒目位置设立维权信息告示牌，
在字限定与同案行为核对
-/
def check_fc13c1e6f29c_19 : Rule :=
  ⟨"施工总承包单位", false, .setting, "施工现场醒目位置", "设立", "维权信息告示牌"⟩
theorem rule_fc13c1e6f29c_19 (e : Evidence) :
    review check_fc13c1e6f29c_19 e = .matched ↔ confirmed check_fc13c1e6f29c_19 e :=
  matched_iff check_fc13c1e6f29c_19 e
example : tests check_fc13c1e6f29c_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第三条（节选）　公共图书馆是社会主义公共文化服务体系的重要组成部分，应当将推动、引导、服务全民阅读作为重要任务。
将字限定与同案行为核对
-/
def check_f58708f0fc6f_3 : Rule :=
  ⟨"公共图书馆是社会主义公共文化服务体系的重要组成部分，", false, .object, "推动、引导、服务全民阅读", "作为", "重要任务"⟩
theorem rule_f58708f0fc6f_3 (e : Evidence) :
    review check_f58708f0fc6f_3 e = .matched ↔ confirmed check_f58708f0fc6f_3 e :=
  matched_iff check_f58708f0fc6f_3 e
example : tests check_f58708f0fc6f_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第十三条（节选）　公共图书馆应当为读者利用文献信息创造便利条件，
为字限定与同案行为核对
-/
def check_f58708f0fc6f_13 : Rule :=
  ⟨"公共图书馆", false, .forParty, "读者利用文献信息", "创造", "便利条件"⟩
theorem rule_f58708f0fc6f_13 (e : Evidence) :
    review check_f58708f0fc6f_13 e = .matched ↔ confirmed check_f58708f0fc6f_13 e :=
  matched_iff check_f58708f0fc6f_13 e
example : tests check_f58708f0fc6f_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三十三条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_e14b1fca1121_33 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_e14b1fca1121_33 (e : Evidence) :
    review check_e14b1fca1121_33 e = .matched ↔ confirmed check_e14b1fca1121_33 e :=
  matched_iff check_e14b1fca1121_33 e
example : tests check_e14b1fca1121_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第三十四条（节选）　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位应当向建设项目所在地的城市、旗县人民政府城乡规划主管部门提出建设用地规划许可申请，
向字限定与同案行为核对
-/
def check_cb61adabdd67_34 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位", false, .toward, "建设项目所在地的城市、旗县人民政府城乡规划主管部门", "提出", "建设用地规划许可申请"⟩
theorem rule_cb61adabdd67_34 (e : Evidence) :
    review check_cb61adabdd67_34 e = .matched ↔ confirmed check_cb61adabdd67_34 e :=
  matched_iff check_cb61adabdd67_34 e
example : tests check_cb61adabdd67_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第十一条（节选）　承包农村牧区土地的，发包方应当与承包方签订书面土地承包合同，
与字限定与同案行为核对
-/
def check_b4e427d19eb2_11 : Rule :=
  ⟨"承包农村牧区土地的，发包方", false, .withParty, "承包方", "签订", "书面土地承包合同"⟩
theorem rule_b4e427d19eb2_11 (e : Evidence) :
    review check_b4e427d19eb2_11 e = .matched ↔ confirmed check_b4e427d19eb2_11 e :=
  matched_iff check_b4e427d19eb2_11 e
example : tests check_b4e427d19eb2_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第八条（节选）　经营者应当对销售商品的质量、数量负责，
对字限定与同案行为核对
-/
def check_ea70e8b522a3_8 : Rule :=
  ⟨"经营者", false, .regarding, "销售商品的质量、数量", "负责", ""⟩
theorem rule_ea70e8b522a3_8 (e : Evidence) :
    review check_ea70e8b522a3_8 e = .matched ↔ confirmed check_ea70e8b522a3_8 e :=
  matched_iff check_ea70e8b522a3_8 e
example : tests check_ea70e8b522a3_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第三十九条（节选）　旗县级以上人民政府住房和城乡建设、规划管理部门应当对建筑工程的规划设计方案、施工图设计文件进行审查，
对字限定与同案行为核对
-/
def check_bba3928a378a_39 : Rule :=
  ⟨"旗县级以上人民政府住房和城乡建设、规划管理部门", false, .regarding, "建筑工程的规划设计方案、施工图设计文件", "进行", "审查"⟩
theorem rule_bba3928a378a_39 (e : Evidence) :
    review check_bba3928a378a_39 e = .matched ↔ confirmed check_bba3928a378a_39 e :=
  matched_iff check_bba3928a378a_39 e
example : tests check_bba3928a378a_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第五条（节选）　上级行政复议机构应当对下级行政复议机构的行政复议工作进行指导、监督。
对字限定与同案行为核对
-/
def check_87f5d04844de_5 : Rule :=
  ⟨"上级行政复议机构", false, .regarding, "下级行政复议机构的行政复议工作", "进行", "指导、监督"⟩
theorem rule_87f5d04844de_5 (e : Evidence) :
    review check_87f5d04844de_5 e = .matched ↔ confirmed check_87f5d04844de_5 e :=
  matched_iff check_87f5d04844de_5 e
example : tests check_87f5d04844de_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当将立德树人作为家庭教育的根本任务，
将字限定与同案行为核对
-/
def check_96cd3e3aa08c_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人", false, .object, "立德树人", "作为", "家庭教育的根本任务"⟩
theorem rule_96cd3e3aa08c_9 (e : Evidence) :
    review check_96cd3e3aa08c_9 e = .matched ↔ confirmed check_96cd3e3aa08c_9 e :=
  matched_iff check_96cd3e3aa08c_9 e
example : tests check_96cd3e3aa08c_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第六条（节选）　工会应当与用人单位建立集体协商制度，
与字限定与同案行为核对
-/
def check_2def0354ec73_6 : Rule :=
  ⟨"工会", false, .withParty, "用人单位", "建立", "集体协商制度"⟩
theorem rule_2def0354ec73_6 (e : Evidence) :
    review check_2def0354ec73_6 e = .matched ↔ confirmed check_2def0354ec73_6 e :=
  matched_iff check_2def0354ec73_6 e
example : tests check_2def0354ec73_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第三十七条（节选）　旅行社组织旅游活动，应当与旅游者订立书面合同并告知旅游者遵守文明旅游行为规范，
与字限定与同案行为核对
-/
def check_0a3696357db0_37 : Rule :=
  ⟨"旅行社组织旅游活动，", false, .withParty, "旅游者", "订立", "书面合同并告知旅游者遵守文明旅游行为规范"⟩
theorem rule_0a3696357db0_37 (e : Evidence) :
    review check_0a3696357db0_37 e = .matched ↔ confirmed check_0a3696357db0_37 e :=
  matched_iff check_0a3696357db0_37 e
example : tests check_0a3696357db0_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十八条（节选）　无线电监测站应当对涉及国家安全、公民人身财产安全和公共利益等重要无线电频率实施保护性监测；
对字限定与同案行为核对
-/
def check_d214ececace4_28 : Rule :=
  ⟨"无线电监测站", false, .regarding, "涉及国家安全、公民人身财产安全和公共利益等重要无线电频率", "实施", "保护性监测"⟩
theorem rule_d214ececace4_28 (e : Evidence) :
    review check_d214ececace4_28 e = .matched ↔ confirmed check_d214ececace4_28 e :=
  matched_iff check_d214ececace4_28 e
example : tests check_d214ececace4_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二十二条（节选）　石化、化工、冶炼等重点行业企业，应当对本企业范围内的初期雨水进行收集处理，
对字限定与同案行为核对
-/
def check_1e405dbf05f4_22 : Rule :=
  ⟨"石化、化工、冶炼等重点行业企业，", false, .regarding, "本企业范围内的初期雨水", "进行", "收集处理"⟩
theorem rule_1e405dbf05f4_22 (e : Evidence) :
    review check_1e405dbf05f4_22 e = .matched ↔ confirmed check_1e405dbf05f4_22 e :=
  matched_iff check_1e405dbf05f4_22 e
example : tests check_1e405dbf05f4_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第三条（节选）　国家机关、企业事业单位、社会团体和其他组织应当将法治宣传教育列入工作计划，
将字限定与同案行为核对
-/
def check_b811b8fb2bad_3 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织", false, .object, "法治宣传教育", "列入", "工作计划"⟩
theorem rule_b811b8fb2bad_3 (e : Evidence) :
    review check_b811b8fb2bad_3 e = .matched ↔ confirmed check_b811b8fb2bad_3 e :=
  matched_iff check_b811b8fb2bad_3 e
example : tests check_b811b8fb2bad_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第十四条（节选）　文化、新闻出版、广播电视行政部门应当将法治宣传教育列入宣传文化事业发展计划，
将字限定与同案行为核对
-/
def check_b811b8fb2bad_14 : Rule :=
  ⟨"文化、新闻出版、广播电视行政部门", false, .object, "法治宣传教育", "列入", "宣传文化事业发展计划"⟩
theorem rule_b811b8fb2bad_14 (e : Evidence) :
    review check_b811b8fb2bad_14 e = .matched ↔ confirmed check_b811b8fb2bad_14 e :=
  matched_iff check_b811b8fb2bad_14 e
example : tests check_b811b8fb2bad_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第二十二条（节选）　国家机关、国有企业事业单位、社会团体应当将学习和遵守法律情况作为其工作人员考核、考察的重要内容。
将字限定与同案行为核对
-/
def check_b811b8fb2bad_22 : Rule :=
  ⟨"国家机关、国有企业事业单位、社会团体", false, .object, "学习和遵守法律情况", "作为", "其工作人员考核、考察的重要内容"⟩
theorem rule_b811b8fb2bad_22 (e : Evidence) :
    review check_b811b8fb2bad_22 e = .matched ↔ confirmed check_b811b8fb2bad_22 e :=
  matched_iff check_b811b8fb2bad_22 e
example : tests check_b811b8fb2bad_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第三十四条（节选）　卫生健康、农牧、住房和城乡建设、市场监督管理等行业主管部门应当对本行业、本领域有关组织和个人落实爱国卫生工作情况进行监督检查，
对字限定与同案行为核对
-/
def check_4cac192cc90b_34 : Rule :=
  ⟨"卫生健康、农牧、住房和城乡建设、市场监督管理等行业主管部门", false, .regarding, "本行业、本领域有关组织和个人落实爱国卫生工作情况", "进行", "监督检查"⟩
theorem rule_4cac192cc90b_34 (e : Evidence) :
    review check_4cac192cc90b_34 e = .matched ↔ confirmed check_4cac192cc90b_34 e :=
  matched_iff check_4cac192cc90b_34 e
example : tests check_4cac192cc90b_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第十七条（节选）　民用建筑的产权人或者管理人，应当为电信业务经营者使用区域内的配套公用电信设施提供平等的接入和使用条件，
为字限定与同案行为核对
-/
def check_4ec95f7c3ceb_17 : Rule :=
  ⟨"民用建筑的产权人或者管理人，", false, .forParty, "电信业务经营者使用区域内的配套公用电信设施", "提供", "平等的接入和使用条件"⟩
theorem rule_4ec95f7c3ceb_17 (e : Evidence) :
    review check_4ec95f7c3ceb_17 e = .matched ↔ confirmed check_4ec95f7c3ceb_17 e :=
  matched_iff check_4ec95f7c3ceb_17 e
example : tests check_4ec95f7c3ceb_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第十五条（节选）　企业应当将社会科学知识作为职工教育培训内容，
将字限定与同案行为核对
-/
def check_2b2d1807d4ea_15 : Rule :=
  ⟨"企业", false, .object, "社会科学知识", "作为", "职工教育培训内容"⟩
theorem rule_2b2d1807d4ea_15 (e : Evidence) :
    review check_2b2d1807d4ea_15 e = .matched ↔ confirmed check_2b2d1807d4ea_15 e :=
  matched_iff check_2b2d1807d4ea_15 e
example : tests check_2b2d1807d4ea_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第十四条（节选）　公路、水路、铁路、航空、城市公共交通等交通运输经营者、管理者，应当在经营场所人员密集区域的显著位置设置禁毒警示标识，
在字限定与同案行为核对
-/
def check_ebdd3694c9a4_14 : Rule :=
  ⟨"公路、水路、铁路、航空、城市公共交通等交通运输经营者、管理者，", false, .setting, "经营场所人员密集区域的显著位置", "设置", "禁毒警示标识"⟩
theorem rule_ebdd3694c9a4_14 (e : Evidence) :
    review check_ebdd3694c9a4_14 e = .matched ↔ confirmed check_ebdd3694c9a4_14 e :=
  matched_iff check_ebdd3694c9a4_14 e
example : tests check_ebdd3694c9a4_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第十五条（节选）　娱乐场所和旅馆、洗浴、酒吧、网吧等场所的经营者、管理者，应当在经营场所显著位置设置禁毒警示标识，
在字限定与同案行为核对
-/
def check_ebdd3694c9a4_15 : Rule :=
  ⟨"娱乐场所和旅馆、洗浴、酒吧、网吧等场所的经营者、管理者，", false, .setting, "经营场所显著位置", "设置", "禁毒警示标识"⟩
theorem rule_ebdd3694c9a4_15 (e : Evidence) :
    review check_ebdd3694c9a4_15 e = .matched ↔ confirmed check_ebdd3694c9a4_15 e :=
  matched_iff check_ebdd3694c9a4_15 e
example : tests check_ebdd3694c9a4_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第九条（节选）　各级人民政府、科学技术协会和有关单位应当对在科普工作中作出突出贡献的组织和个人，
对字限定与同案行为核对
-/
def check_f6e0eb5eba3b_9 : Rule :=
  ⟨"各级人民政府、科学技术协会和有关单位", false, .regarding, "在科普工作中", "作出", "突出贡献的组织和个人"⟩
theorem rule_f6e0eb5eba3b_9 (e : Evidence) :
    review check_f6e0eb5eba3b_9 e = .matched ↔ confirmed check_f6e0eb5eba3b_9 e :=
  matched_iff check_f6e0eb5eba3b_9 e
example : tests check_f6e0eb5eba3b_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第十六条（节选）　有条件的地区可以将心理健康评估纳入居民健康体检项目范围，
将字限定与同案行为核对
-/
def check_b498fa8ea938_16 : Rule :=
  ⟨"有条件的地区", true, .object, "心理健康评估", "纳入", "居民健康体检项目范围"⟩
theorem rule_b498fa8ea938_16 (e : Evidence) :
    review check_b498fa8ea938_16 e = .matched ↔ confirmed check_b498fa8ea938_16 e :=
  matched_iff check_b498fa8ea938_16 e
example : tests check_b498fa8ea938_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第二十八条（节选）　红十字会接受用于人道救助的捐赠物资，依法享受税收优惠，海关、税务、交通运输、铁路、民航、邮政等有关单位应当为其优先办理相关手续。
为字限定与同案行为核对
-/
def check_6d56e5c5938b_28 : Rule :=
  ⟨"红十字会接受用于人道救助的捐赠物资，依法享受税收优惠，海关、税务、交通运输、铁路、民航、邮政等有关单位", false, .forParty, "其优先", "办理", "相关手续"⟩
theorem rule_6d56e5c5938b_28 (e : Evidence) :
    review check_6d56e5c5938b_28 e = .matched ↔ confirmed check_6d56e5c5938b_28 e :=
  matched_iff check_6d56e5c5938b_28 e
example : tests check_6d56e5c5938b_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第四十条（节选）　上级红十字会应当对下级红十字会的捐赠财产使用情况进行检查监督。
对字限定与同案行为核对
-/
def check_6d56e5c5938b_40 : Rule :=
  ⟨"上级红十字会", false, .regarding, "下级红十字会的捐赠财产使用情况", "进行", "检查监督"⟩
theorem rule_6d56e5c5938b_40 (e : Evidence) :
    review check_6d56e5c5938b_40 e = .matched ↔ confirmed check_6d56e5c5938b_40 e :=
  matched_iff check_6d56e5c5938b_40 e
example : tests check_6d56e5c5938b_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第二十一条（节选）　苏木、乡、民族乡、镇人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长，可以向本级人民代表大会提出辞职，
向字限定与同案行为核对
-/
def check_5f6b287f57d4_21 : Rule :=
  ⟨"苏木、乡、民族乡、镇人民代表大会主席、副主席，苏木达、副苏木达，乡长、副乡长，镇长、副镇长，", true, .toward, "本级人民代表大会", "提出", "辞职"⟩
theorem rule_5f6b287f57d4_21 (e : Evidence) :
    review check_5f6b287f57d4_21 e = .matched ↔ confirmed check_5f6b287f57d4_21 e :=
  matched_iff check_5f6b287f57d4_21 e
example : tests check_5f6b287f57d4_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第十二条（节选）　国家机关、社会团体、企业事业组织和基层群众自治组织，可以对本系统、本单位见义勇为人员予以表彰、奖励。
对字限定与同案行为核对
-/
def check_3e34661575be_12 : Rule :=
  ⟨"国家机关、社会团体、企业事业组织和基层群众自治组织，", true, .regarding, "本系统、本单位见义勇为人员", "予以", "表彰、奖励"⟩
theorem rule_3e34661575be_12 (e : Evidence) :
    review check_3e34661575be_12 e = .matched ↔ confirmed check_3e34661575be_12 e :=
  matched_iff check_3e34661575be_12 e
example : tests check_3e34661575be_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第四十条（节选）　旗县级以上人民政府林业草原行政主管部门应当对沙化土地治理责任落实情况进行监督检查。
对字限定与同案行为核对
-/
def check_25760ed43daa_40 : Rule :=
  ⟨"旗县级以上人民政府林业草原行政主管部门", false, .regarding, "沙化土地治理责任落实情况", "进行", "监督检查"⟩
theorem rule_25760ed43daa_40 (e : Evidence) :
    review check_25760ed43daa_40 e = .matched ↔ confirmed check_25760ed43daa_40 e :=
  matched_iff check_25760ed43daa_40 e
example : tests check_25760ed43daa_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第四十一条（节选）　旗县级以上人民代表大会常务委员会听取和审议关于上一年度预算执行和其他财政收支的审计工作报告，必要时，可以对审计工作报告作出决议。
对字限定与同案行为核对
-/
def check_2d1d29bf5950_41 : Rule :=
  ⟨"旗县级以上人民代表大会常务委员会听取和审议关于上一年度预算执行和其他财政收支的审计工作报告，必要时，", true, .regarding, "审计工作报告", "作出", "决议"⟩
theorem rule_2d1d29bf5950_41 (e : Evidence) :
    review check_2d1d29bf5950_41 e = .matched ↔ confirmed check_2d1d29bf5950_41 e :=
  matched_iff check_2d1d29bf5950_41 e
example : tests check_2d1d29bf5950_41 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第三十七条（节选）　各部门应当对所属单位预算绩效管理工作加强监督，
对字限定与同案行为核对
-/
def check_dab818efd14d_37 : Rule :=
  ⟨"各部门", false, .regarding, "所属单位预算绩效管理工作", "加强", "监督"⟩
theorem rule_dab818efd14d_37 (e : Evidence) :
    review check_dab818efd14d_37 e = .matched ↔ confirmed check_dab818efd14d_37 e :=
  matched_iff check_dab818efd14d_37 e
example : tests check_dab818efd14d_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第二十一条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩应当在生产经营场所显著位置公示登记证、备案凭证和从业人员健康证明，
在字限定与同案行为核对
-/
def check_0c1b0e5c5225_21 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩", false, .setting, "生产经营场所显著位置", "公示", "登记证、备案凭证和从业人员健康证明"⟩
theorem rule_0c1b0e5c5225_21 (e : Evidence) :
    review check_0c1b0e5c5225_21 e = .matched ↔ confirmed check_0c1b0e5c5225_21 e :=
  matched_iff check_0c1b0e5c5225_21 e
example : tests check_0c1b0e5c5225_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
