import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第十条（节选）　获得发明专利权和建立专利管理制度，应当作为评审、认定下列事项的依据：（一）推荐或者授予反映企事业单位创新能力的荣誉称号；（二）认定各类技术中心；（三）政府财政资金扶持的专利科技研发项目；（四）评审涉及专利项目的科技奖励。
按项核对办理要求
-/
def check_d30c9db2523d_10 : Rule :=
  ⟨"获得发明专利权和建立专利管理制度，应当作为评审、认定下列事项的依据：", .duty, ["推荐或者授予反映企事业单位创新能力的荣誉称号", "认定各类技术中心", "政府财政资金扶持的专利科技研发项目", "评审涉及专利项目的科技奖励"]⟩
theorem rule_d30c9db2523d_10 (i : Nat) (e : Evidence) :
    review check_d30c9db2523d_10 i e = positive check_d30c9db2523d_10.mode ↔
    e.scope check_d30c9db2523d_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d30c9db2523d_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d30c9db2523d_10 i e
example : tests check_d30c9db2523d_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第五十一条（节选）　本市地方性法规在报请批准中需要修改的，按照下列规定处理：（一）对法规需要进行一般性修改的，由主任会议研究；（二）对法规需要进行原则性或者重大修改的，由常务委员会会议审议。
按项核对办理规定
-/
def check_9a18f0e06cd7_51 : Rule :=
  ⟨"本市地方性法规在报请批准中需要修改的，按照下列规定处理：", .standard, ["对法规需要进行一般性修改的，由主任会议研究", "对法规需要进行原则性或者重大修改的，由常务委员会会议审议"]⟩
theorem rule_9a18f0e06cd7_51 (i : Nat) (e : Evidence) :
    review check_9a18f0e06cd7_51 i e = positive check_9a18f0e06cd7_51.mode ↔
    e.scope check_9a18f0e06cd7_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a18f0e06cd7_51 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9a18f0e06cd7_51 i e
example : tests check_9a18f0e06cd7_51 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第十七条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_89354d4785b3_17 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_89354d4785b3_17 (i : Nat) (e : Evidence) :
    review check_89354d4785b3_17 i e = positive check_89354d4785b3_17.mode ↔
    e.scope check_89354d4785b3_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89354d4785b3_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_89354d4785b3_17 i e
example : tests check_89354d4785b3_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二十七条（节选）　住宅专项维修资金划转业主大会管理前，申请人按照下列程序申请使用：（一）组织编制使用方案，并经业主依法表决同意；（二）向县（市、区）住房和城乡建设主管部门申请列支住宅专项维修资金首付款；（三）按照使用方案组织实施维修、更新和改造工程；（四）工程竣工验收合格后，通知县（市、区）住房和城乡建设主管部门列支住宅专项维修资金余款。
按项核对办理规定
-/
def check_a7b399073dfb_27 : Rule :=
  ⟨"住宅专项维修资金划转业主大会管理前，申请人按照下列程序申请使用：", .standard, ["组织编制使用方案，并经业主依法表决同意", "向县（市、区）住房和城乡建设主管部门申请列支住宅专项维修资金首付款", "按照使用方案组织实施维修、更新和改造工程", "工程竣工验收合格后，通知县（市、区）住房和城乡建设主管部门列支住宅专项维修资金余款"]⟩
theorem rule_a7b399073dfb_27 (i : Nat) (e : Evidence) :
    review check_a7b399073dfb_27 i e = positive check_a7b399073dfb_27.mode ↔
    e.scope check_a7b399073dfb_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7b399073dfb_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7b399073dfb_27 i e
example : tests check_a7b399073dfb_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二十八条（节选）　住宅专项维修资金划转业主大会管理后，申请人按照下列程序申请使用：（一）组织编制使用方案，并经业主依法表决同意；（二）按照使用方案组织实施维修、更新和改造工程；（三）向业主委员会申请列支；（四）业主委员会审核同意，并报县（市、区）住房和城乡建设主管部门备案。
按项核对办理规定
-/
def check_a7b399073dfb_28 : Rule :=
  ⟨"住宅专项维修资金划转业主大会管理后，申请人按照下列程序申请使用：", .standard, ["组织编制使用方案，并经业主依法表决同意", "按照使用方案组织实施维修、更新和改造工程", "向业主委员会申请列支", "业主委员会审核同意，并报县（市、区）住房和城乡建设主管部门备案"]⟩
theorem rule_a7b399073dfb_28 (i : Nat) (e : Evidence) :
    review check_a7b399073dfb_28 i e = positive check_a7b399073dfb_28.mode ↔
    e.scope check_a7b399073dfb_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7b399073dfb_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7b399073dfb_28 i e
example : tests check_a7b399073dfb_28 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第五条（节选）　市、县（市、区）人民政府应当将下列事项纳入全域治水工作：（一）防洪、排涝、供水、生态补水工程建设；（二）饮用水水源地保护管理和备用饮用水水源地建设；（三）黑臭水体整治；（四）城镇污水处理设施建设和改造；（五）农村生活污水治理、养殖污染治理；（六）水资源配置工程建设和节水措施推广；（七）水文化传承弘扬；（八）与治水相关的产业转型升级工作；（九）其他治水工作。
按项核对办理要求
-/
def check_7b43cc60864e_5 : Rule :=
  ⟨"市、县（市、区）人民政府应当将下列事项纳入全域治水工作：", .duty, ["防洪、排涝、供水、生态补水工程建设", "饮用水水源地保护管理和备用饮用水水源地建设", "黑臭水体整治", "城镇污水处理设施建设和改造", "农村生活污水治理、养殖污染治理", "水资源配置工程建设和节水措施推广", "水文化传承弘扬", "与治水相关的产业转型升级工作", "其他治水工作"]⟩
theorem rule_7b43cc60864e_5 (i : Nat) (e : Evidence) :
    review check_7b43cc60864e_5 i e = positive check_7b43cc60864e_5.mode ↔
    e.scope check_7b43cc60864e_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7b43cc60864e_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7b43cc60864e_5 i e
example : tests check_7b43cc60864e_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十条（节选）　禁止在河道、湖泊管理范围内从事以下阻碍行洪的活动：（一）种植阻碍行洪的林木以及高秆作物；（二）围湖造地或者未经批准围垦河道；（三）弃置、堆放阻碍行洪的物体；（四）修建阻碍行洪的建筑物、构筑物；（五）法律法规规定的其他活动。
按项核对明列禁止
-/
def check_7b43cc60864e_20 : Rule :=
  ⟨"禁止在河道、湖泊管理范围内从事以下阻碍行洪的活动：", .ban, ["种植阻碍行洪的林木以及高秆作物", "围湖造地或者未经批准围垦河道", "弃置、堆放阻碍行洪的物体", "修建阻碍行洪的建筑物、构筑物", "法律法规规定的其他活动"]⟩
theorem rule_7b43cc60864e_20 (i : Nat) (e : Evidence) :
    review check_7b43cc60864e_20 i e = positive check_7b43cc60864e_20.mode ↔
    e.scope check_7b43cc60864e_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7b43cc60864e_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7b43cc60864e_20 i e
example : tests check_7b43cc60864e_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第十一条（节选）　古树按照下列规定实行分级保护：（一）树龄在五百年以上的树木为一级古树，实行一级保护；（二）树龄在三百年以上不满五百年的树木为二级古树，实行二级保护；（三）树龄在一百年以上不满三百年的树木为三级古树，实行三级保护。
按项核对办理规定
-/
def check_b3096f3b2d62_11 : Rule :=
  ⟨"古树按照下列规定实行分级保护：", .standard, ["树龄在五百年以上的树木为一级古树，实行一级保护", "树龄在三百年以上不满五百年的树木为二级古树，实行二级保护", "树龄在一百年以上不满三百年的树木为三级古树，实行三级保护"]⟩
theorem rule_b3096f3b2d62_11 (i : Nat) (e : Evidence) :
    review check_b3096f3b2d62_11 i e = positive check_b3096f3b2d62_11.mode ↔
    e.scope check_b3096f3b2d62_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3096f3b2d62_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3096f3b2d62_11 i e
example : tests check_b3096f3b2d62_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第二十一条（节选）　县（市、区）古树名木主管部门应当按照下列规定，定期组织专业技术人员对古树名木生长和养护情况进行巡查：（一）实行一级保护的古树、名木，每三个月至少巡查一次；（二）实行二级保护的古树，每六个月至少巡查一次；（三）实行三级保护的古树，每年至少巡查一次。
按项核对办理要求
-/
def check_b3096f3b2d62_21 : Rule :=
  ⟨"县（市、区）古树名木主管部门应当按照下列规定，定期组织专业技术人员对古树名木生长和养护情况进行巡查：", .duty, ["实行一级保护的古树、名木，每三个月至少巡查一次", "实行二级保护的古树，每六个月至少巡查一次", "实行三级保护的古树，每年至少巡查一次"]⟩
theorem rule_b3096f3b2d62_21 (i : Nat) (e : Evidence) :
    review check_b3096f3b2d62_21 i e = positive check_b3096f3b2d62_21.mode ↔
    e.scope check_b3096f3b2d62_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3096f3b2d62_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3096f3b2d62_21 i e
example : tests check_b3096f3b2d62_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第二十六条（节选）　移植古树名木，养护责任人或者建设单位应当向所在地古树名木主管部门提出申请，并制定古树名木移植保护方案，方案包括以下内容：（一）申请移植古树名木的树种、树龄、保护级别等基本情况；（二）申请移植古树名木的理由；（三）古树名木移出地与移入地基本情况比较；（四）移植过程中古树名木保护措施；（五）专家论证意见和移植后古树名木的养护措施；（六）其他需要说明的内容。
按项核对办理要求
-/
def check_b3096f3b2d62_26 : Rule :=
  ⟨"移植古树名木，养护责任人或者建设单位应当向所在地古树名木主管部门提出申请，并制定古树名木移植保护方案，方案包括以下内容：", .duty, ["申请移植古树名木的树种、树龄、保护级别等基本情况", "申请移植古树名木的理由", "古树名木移出地与移入地基本情况比较", "移植过程中古树名木保护措施", "专家论证意见和移植后古树名木的养护措施", "其他需要说明的内容"]⟩
theorem rule_b3096f3b2d62_26 (i : Nat) (e : Evidence) :
    review check_b3096f3b2d62_26 i e = positive check_b3096f3b2d62_26.mode ↔
    e.scope check_b3096f3b2d62_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3096f3b2d62_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3096f3b2d62_26 i e
example : tests check_b3096f3b2d62_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第十一条（节选）　总体规划按下列规定编制和审批：（一）市城市总体规划由市人民政府组织编制，经省人民政府审查同意后报国务院审批；（二）县级市的城市总体规划由县级市人民政府组织编制，经福州市人民政府审查同意后，报省人民政府审批；（三）县人民政府所在地镇的总体规划由县人民政府组织编制，报市人民政府审批；（四）县（市）人民政府所在地镇以外的其他镇的总体规划由镇人民政府组织编制，经县（市）城乡规划主管部门审查后，报县（市）人民政府审批。
按项核对办理规定
-/
def check_563a7d952d40_11 : Rule :=
  ⟨"总体规划按下列规定编制和审批：", .standard, ["市城市总体规划由市人民政府组织编制，经省人民政府审查同意后报国务院审批", "县级市的城市总体规划由县级市人民政府组织编制，经福州市人民政府审查同意后，报省人民政府审批", "县人民政府所在地镇的总体规划由县人民政府组织编制，报市人民政府审批", "县（市）人民政府所在地镇以外的其他镇的总体规划由镇人民政府组织编制，经县（市）城乡规划主管部门审查后，报县（市）人民政府审批"]⟩
theorem rule_563a7d952d40_11 (i : Nat) (e : Evidence) :
    review check_563a7d952d40_11 i e = positive check_563a7d952d40_11.mode ↔
    e.scope check_563a7d952d40_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_563a7d952d40_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_563a7d952d40_11 i e
example : tests check_563a7d952d40_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第二十一条（节选）　城市排水设施管护责任，按照下列规定划分：（一）城市公共排水设施，由排水设施行政主管部门负责；（二）自建排水设施，由产权人负责；（三）住宅小区内的排水设施，由产权人或其委托的单位负责；（四）集贸市场内的排水设施，由主办单位负责；（五）接入城市公共排水管网的出户管及其附属设施，由产权人负责。
按项核对办理规定
-/
def check_148c18c0bd02_21 : Rule :=
  ⟨"城市排水设施管护责任，按照下列规定划分：", .standard, ["城市公共排水设施，由排水设施行政主管部门负责", "自建排水设施，由产权人负责", "住宅小区内的排水设施，由产权人或其委托的单位负责", "集贸市场内的排水设施，由主办单位负责", "接入城市公共排水管网的出户管及其附属设施，由产权人负责"]⟩
theorem rule_148c18c0bd02_21 (i : Nat) (e : Evidence) :
    review check_148c18c0bd02_21 i e = positive check_148c18c0bd02_21.mode ↔
    e.scope check_148c18c0bd02_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_148c18c0bd02_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_148c18c0bd02_21 i e
example : tests check_148c18c0bd02_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第二十四条（节选）　鼓励和支持公民、法人和其他组织通过下列方式参与寿山石雕刻技艺保护：（一）开展寿山石雕刻技艺研究和创新工作；（二）出版寿山石雕相关文献资料；（三）参加寿山石雕艺术品评介、鉴赏和收藏活动；（四）参与国内外相关比赛、展销等经济文化交流活动；（五）设立传承、展示场所，开展传习和展示活动。
按项核对政策支持
-/
def check_23bec4089733_24 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过下列方式参与寿山石雕刻技艺保护：", .support, ["开展寿山石雕刻技艺研究和创新工作", "出版寿山石雕相关文献资料", "参加寿山石雕艺术品评介、鉴赏和收藏活动", "参与国内外相关比赛、展销等经济文化交流活动", "设立传承、展示场所，开展传习和展示活动"]⟩
theorem rule_23bec4089733_24 (i : Nat) (e : Evidence) :
    review check_23bec4089733_24 i e = positive check_23bec4089733_24.mode ↔
    e.scope check_23bec4089733_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23bec4089733_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23bec4089733_24 i e
example : tests check_23bec4089733_24 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第十四条（节选）　城市管道燃气设施的产权按以下规定划分：(一)居民用户的燃气表以内(不含燃气表)的供气设施，归居民用户所有；(二)单位用户的专用支管和专用支管以内的设施，归单位用户所有；(三)其它燃气设施的产权，归经营企业所有。
按项核对办理规定
-/
def check_101afdfa5aa6_14 : Rule :=
  ⟨"城市管道燃气设施的产权按以下规定划分：", .standard, ["居民用户的燃气表以内(不含燃气表)的供气设施，归居民用户所有", "单位用户的专用支管和专用支管以内的设施，归单位用户所有", "其它燃气设施的产权，归经营企业所有"]⟩
theorem rule_101afdfa5aa6_14 (i : Nat) (e : Evidence) :
    review check_101afdfa5aa6_14 i e = positive check_101afdfa5aa6_14.mode ↔
    e.scope check_101afdfa5aa6_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_101afdfa5aa6_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_101afdfa5aa6_14 i e
example : tests check_101afdfa5aa6_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第八条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会委员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业共有部分使用情况享有知情权和监督权；（九）监督专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_e2cc5eec283e_8 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .right, ["按照物业服务合同的约定，接受物业服务企业提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会委员，并享有被选举权", "监督业主委员会的工作", "监督物业服务企业履行物业服务合同", "对物业共有部分使用情况享有知情权和监督权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_e2cc5eec283e_8 (i : Nat) (e : Evidence) :
    review check_e2cc5eec283e_8 i e = positive check_e2cc5eec283e_8.mode ↔
    e.scope check_e2cc5eec283e_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2cc5eec283e_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2cc5eec283e_8 i e
example : tests check_e2cc5eec283e_8 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十三条（节选）　私营企业的股东或合伙人，不得有下列侵犯企业合法权益的行为：(一)不按股东协议、公司章程或者合伙协议规定缴交各自应交的出资额；(二)股东以实物、工业产权、非专利技术、土地使用权作价出资时，未转移财产权，虚假出资；(三)在企业登记注册成立后抽逃出资；(四)未经股东会或者其他合伙人同意向外转让出资；(五)其他侵犯企业合法权益的行为。
按项核对明列禁止
-/
def check_25865606be1a_23 : Rule :=
  ⟨"私营企业的股东或合伙人，不得有下列侵犯企业合法权益的行为：", .ban, ["不按股东协议、公司章程或者合伙协议规定缴交各自应交的出资额", "股东以实物、工业产权、非专利技术、土地使用权作价出资时，未转移财产权，虚假出资", "在企业登记注册成立后抽逃出资", "未经股东会或者其他合伙人同意向外转让出资", "其他侵犯企业合法权益的行为"]⟩
theorem rule_25865606be1a_23 (i : Nat) (e : Evidence) :
    review check_25865606be1a_23 i e = positive check_25865606be1a_23.mode ↔
    e.scope check_25865606be1a_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25865606be1a_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25865606be1a_23 i e
example : tests check_25865606be1a_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十四条（节选）　私营企业的董事、监事、聘用的管理人员和职工不得有下列侵犯企业合法权益的行为：(一)利用职务上的便利，索取或收受财物；(二)利用职务或工作上的便利，侵占企业财物；(三)利用职务上的便利，挪用企业资金归个人使用或者借贷给他人；(四)将企业资金以任何个人的名义开立帐户存储；(五)擅自以企业资产为任何个人的债务提供担保；(六)擅自自营或为他人经营与其所任职企业同类的营业或者从事损害本企业利益的活动；(七)泄露企业尚未公开的技术、生产工艺流程、经营策略等商业秘密；(八)损毁企业设备、工具、设施等财物；(九)其他侵犯企业合法权益的行为。
按项核对明列禁止
-/
def check_25865606be1a_24 : Rule :=
  ⟨"私营企业的董事、监事、聘用的管理人员和职工不得有下列侵犯企业合法权益的行为：", .ban, ["利用职务上的便利，索取或收受财物", "利用职务或工作上的便利，侵占企业财物", "利用职务上的便利，挪用企业资金归个人使用或者借贷给他人", "将企业资金以任何个人的名义开立帐户存储", "擅自以企业资产为任何个人的债务提供担保", "擅自自营或为他人经营与其所任职企业同类的营业或者从事损害本企业利益的活动", "泄露企业尚未公开的技术、生产工艺流程、经营策略等商业秘密", "损毁企业设备、工具、设施等财物", "其他侵犯企业合法权益的行为"]⟩
theorem rule_25865606be1a_24 (i : Nat) (e : Evidence) :
    review check_25865606be1a_24 i e = positive check_25865606be1a_24.mode ↔
    e.scope check_25865606be1a_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25865606be1a_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25865606be1a_24 i e
example : tests check_25865606be1a_24 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第十六条（节选）　市和有关县（市、区）人民政府应当采取下列措施宣传脱胎漆器技艺，扩大脱胎漆器知名度：（一）结合文化艺术节、传统节庆和民间习俗活动等，宣传脱胎漆器技艺；（二）利用公园、景区、特色街区、机场、火车站和公益广告牌等公共场所和公共设施，展示脱胎漆器特色技艺和产品；（三）通过报刊、广播、电视、网络等开展脱胎漆器技艺的宣传活动，普及脱胎漆器技艺知识。
按项核对办理要求
-/
def check_2ad1c08051fc_16 : Rule :=
  ⟨"市和有关县（市、区）人民政府应当采取下列措施宣传脱胎漆器技艺，扩大脱胎漆器知名度：", .duty, ["结合文化艺术节、传统节庆和民间习俗活动等，宣传脱胎漆器技艺", "利用公园、景区、特色街区、机场、火车站和公益广告牌等公共场所和公共设施，展示脱胎漆器特色技艺和产品", "通过报刊、广播、电视、网络等开展脱胎漆器技艺的宣传活动，普及脱胎漆器技艺知识"]⟩
theorem rule_2ad1c08051fc_16 (i : Nat) (e : Evidence) :
    review check_2ad1c08051fc_16 i e = positive check_2ad1c08051fc_16.mode ↔
    e.scope check_2ad1c08051fc_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ad1c08051fc_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ad1c08051fc_16 i e
example : tests check_2ad1c08051fc_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第二十二条（节选）　鼓励和支持公民、法人和其他组织通过下列方式参与脱胎漆器技艺传承和传播：（一）成立研究机构，开展脱胎漆器技艺研究和创新活动；（二）出版脱胎漆器技艺相关文献资料；（三）参与国内外文化艺术相关比赛、展销等经济文化交流活动；（四）设立展示和传承场所，举办宣传和展示活动。
按项核对政策支持
-/
def check_2ad1c08051fc_22 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过下列方式参与脱胎漆器技艺传承和传播：", .support, ["成立研究机构，开展脱胎漆器技艺研究和创新活动", "出版脱胎漆器技艺相关文献资料", "参与国内外文化艺术相关比赛、展销等经济文化交流活动", "设立展示和传承场所，举办宣传和展示活动"]⟩
theorem rule_2ad1c08051fc_22 (i : Nat) (e : Evidence) :
    review check_2ad1c08051fc_22 i e = positive check_2ad1c08051fc_22.mode ↔
    e.scope check_2ad1c08051fc_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ad1c08051fc_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ad1c08051fc_22 i e
example : tests check_2ad1c08051fc_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十三条（节选）　建设单位必须向市蔬菜行政主管部门、城市规划部门和土地管理部门报送下列资料：(一)新建的蔬菜基地基本情况登记表，包括地块名称、四至范围、面积、基础设施建设情况等；(二)新建的蔬菜基地现状图。
按项核对办理要求
-/
def check_32a5609c54be_13 : Rule :=
  ⟨"建设单位必须向市蔬菜行政主管部门、城市规划部门和土地管理部门报送下列资料：", .duty, ["新建的蔬菜基地基本情况登记表，包括地块名称、四至范围、面积、基础设施建设情况等", "新建的蔬菜基地现状图"]⟩
theorem rule_32a5609c54be_13 (i : Nat) (e : Evidence) :
    review check_32a5609c54be_13 i e = positive check_32a5609c54be_13.mode ↔
    e.scope check_32a5609c54be_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32a5609c54be_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32a5609c54be_13 i e
example : tests check_32a5609c54be_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第二十一条（节选）　鼓励和支持公民、法人和其他组织通过下列方式参与软木画技艺传承和传播：（一）成立研究机构，开展软木画技艺研究和创新活动；（二）出版软木画技艺相关专著、著作等文献资料；（三）参与国内外文化艺术相关比赛、展销等经济文化交流活动；（四）设立展示和传承场所，举办展示活动。
按项核对政策支持
-/
def check_458bcebead27_21 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过下列方式参与软木画技艺传承和传播：", .support, ["成立研究机构，开展软木画技艺研究和创新活动", "出版软木画技艺相关专著、著作等文献资料", "参与国内外文化艺术相关比赛、展销等经济文化交流活动", "设立展示和传承场所，举办展示活动"]⟩
theorem rule_458bcebead27_21 (i : Nat) (e : Evidence) :
    review check_458bcebead27_21 i e = positive check_458bcebead27_21.mode ↔
    e.scope check_458bcebead27_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_458bcebead27_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_458bcebead27_21 i e
example : tests check_458bcebead27_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第十七条（节选）　单位和个人应当按照各自责任，采取下列措施清除四害及其孳生场所：(一)保持室内外环境整洁，清除易孳生四害的积水、有机废物等；(二)对厕所、下水道、电缆(讯)沟、垃圾和污物收集容器、存(积)水处等易于孳生聚集四害的场所，采取密闭、冲洗、消杀、平整、疏通等措施；(三)对化粪池加盖密封，定期清掏，采取无害化处理措施；(四)按照国家有关规定需设置防蝇防鼠设施的单位、场所，应当按照国家标准，设置防蝇、防鼠设施；(五)餐饮、食品加工销售、仓储、农贸生鲜市场、超市等除四害重点单位、场所，应当有完善的除四害制度，有专人负责消杀四害，采取堵洞抹缝等有效措施，使四害密度达到国家规定的控制标准；(六)屠宰场、养殖场、饲养场应当采取环境综合治理措施，及时清理禽畜粪便、有机废料，经常冲洗场所，消杀四害；(七)其他清除四害及其孳生场所的有效措施。
按项核对办理要求
-/
def check_d4bce5fd1a53_17 : Rule :=
  ⟨"单位和个人应当按照各自责任，采取下列措施清除四害及其孳生场所：", .duty, ["保持室内外环境整洁，清除易孳生四害的积水、有机废物等", "对厕所、下水道、电缆(讯)沟、垃圾和污物收集容器、存(积)水处等易于孳生聚集四害的场所，采取密闭、冲洗、消杀、平整、疏通等措施", "对化粪池加盖密封，定期清掏，采取无害化处理措施", "按照国家有关规定需设置防蝇防鼠设施的单位、场所，应当按照国家标准，设置防蝇、防鼠设施", "餐饮、食品加工销售、仓储、农贸生鲜市场、超市等除四害重点单位、场所，应当有完善的除四害制度，有专人负责消杀四害，采取堵洞抹缝等有效措施，使四害密度达到国家规定的控制标准", "屠宰场、养殖场、饲养场应当采取环境综合治理措施，及时清理禽畜粪便、有机废料，经常冲洗场所，消杀四害", "其他清除四害及其孳生场所的有效措施"]⟩
theorem rule_d4bce5fd1a53_17 (i : Nat) (e : Evidence) :
    review check_d4bce5fd1a53_17 i e = positive check_d4bce5fd1a53_17.mode ↔
    e.scope check_d4bce5fd1a53_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4bce5fd1a53_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4bce5fd1a53_17 i e
example : tests check_d4bce5fd1a53_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十九条（节选）　鼓励和支持公民、法人和其他组织通过下列方式参与非物质文化遗产的保护利用：（一）设立研究机构和传习场所，开展非物质文化遗产文献、典籍、资料的整理、翻译、出版活动，或者开展以弘扬优秀非物质文化遗产为目的的文化艺术创作；（二）提供非物质文化遗产保护资金、志愿服务；（三）收藏、展示、捐赠非物质文化遗产原始资料和实物。
按项核对政策支持
-/
def check_f3a21e21da68_19 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过下列方式参与非物质文化遗产的保护利用：", .support, ["设立研究机构和传习场所，开展非物质文化遗产文献、典籍、资料的整理、翻译、出版活动，或者开展以弘扬优秀非物质文化遗产为目的的文化艺术创作", "提供非物质文化遗产保护资金、志愿服务", "收藏、展示、捐赠非物质文化遗产原始资料和实物"]⟩
theorem rule_f3a21e21da68_19 (i : Nat) (e : Evidence) :
    review check_f3a21e21da68_19 i e = positive check_f3a21e21da68_19.mode ↔
    e.scope check_f3a21e21da68_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3a21e21da68_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3a21e21da68_19 i e
example : tests check_f3a21e21da68_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第十四条（节选）　窃电量按照下列方法确定：(一)在供电企业的供电设施上擅自接线或者绕越供电企业用电计量装置用电的，按照用电设备额定容量乘以实际窃电时间计算确定。(二)以故意损坏供电企业用电计量装置方式窃电的，按照用户接入电源的用电设备容量乘以实际窃电时间计算确定。(三)以其他方式窃电的，按照计费电能表额定电流值(对供电企业装有限流器的，按限流器整定电流值)所对应的容量乘以实际窃电时间计算确定。
按项核对办理规定
-/
def check_3bb53ac0bd19_14 : Rule :=
  ⟨"窃电量按照下列方法确定：", .standard, ["在供电企业的供电设施上擅自接线或者绕越供电企业用电计量装置用电的，按照用电设备额定容量乘以实际窃电时间计算确定", "以故意损坏供电企业用电计量装置方式窃电的，按照用户接入电源的用电设备容量乘以实际窃电时间计算确定", "以其他方式窃电的，按照计费电能表额定电流值(对供电企业装有限流器的，按限流器整定电流值)所对应的容量乘以实际窃电时间计算确定"]⟩
theorem rule_3bb53ac0bd19_14 (i : Nat) (e : Evidence) :
    review check_3bb53ac0bd19_14 i e = positive check_3bb53ac0bd19_14.mode ↔
    e.scope check_3bb53ac0bd19_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bb53ac0bd19_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bb53ac0bd19_14 i e
example : tests check_3bb53ac0bd19_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第十五条（节选）　用户接入电源的用电设备容量无法确定并且用电计量装置受到破坏的，窃电量按照下列方法确定：(一)按照同类产品正常用电的单耗与产品产量相乘计算用电量，加上其他辅助用电量后与抄见电量对比的差额计算确定。(二)在总表内部窃电的，窃电量以各分表电量之和减去抄见电量的差额计算确定。(三)按照历史上正常月份用电量与窃电后抄见电量的差额，并且根据实际用电变化计算确定。
按项核对办理规定
-/
def check_3bb53ac0bd19_15 : Rule :=
  ⟨"用户接入电源的用电设备容量无法确定并且用电计量装置受到破坏的，窃电量按照下列方法确定：", .standard, ["按照同类产品正常用电的单耗与产品产量相乘计算用电量，加上其他辅助用电量后与抄见电量对比的差额计算确定", "在总表内部窃电的，窃电量以各分表电量之和减去抄见电量的差额计算确定", "按照历史上正常月份用电量与窃电后抄见电量的差额，并且根据实际用电变化计算确定"]⟩
theorem rule_3bb53ac0bd19_15 (i : Nat) (e : Evidence) :
    review check_3bb53ac0bd19_15 i e = positive check_3bb53ac0bd19_15.mode ↔
    e.scope check_3bb53ac0bd19_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bb53ac0bd19_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bb53ac0bd19_15 i e
example : tests check_3bb53ac0bd19_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
