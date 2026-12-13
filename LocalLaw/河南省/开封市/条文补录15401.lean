import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第二十二条（节选）　中小学校、幼儿园建设资金按照下列渠道筹措:（一）财政拨款；（二）企业事业组织、社会团体、其他社会组织及公民个人的出资、捐资；（三）开发建设单位配建中小学校、幼儿园的建设资金；（四）其他渠道依法筹措的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_07ae270b0e0c_22 : Rule :=
  ⟨"中小学校、幼儿园建设资金按照下列渠道筹措:", .candidate, ["财政拨款", "企业事业组织、社会团体、其他社会组织及公民个人的出资、捐资", "开发建设单位配建中小学校、幼儿园的建设资金", "其他渠道依法筹措的资金"]⟩
theorem rule_07ae270b0e0c_22 (e : Evidence) :
    confirmed check_07ae270b0e0c_22 e = true ↔ e.sameCase = true ∧ e.common check_07ae270b0e0c_22.head = .yes ∧
      (∃ s ∈ check_07ae270b0e0c_22.items, matched check_07ae270b0e0c_22 e s = true) ∧
      (requiresAll check_07ae270b0e0c_22.mode = true → ∀ s ∈ check_07ae270b0e0c_22.items, accounted check_07ae270b0e0c_22 e s = true) :=
  confirmed_iff check_07ae270b0e0c_22 e
set_option maxRecDepth 4096 in
example : tests check_07ae270b0e0c_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第十七条（节选）　公安机关可以采取下列措施满足机动车临时停车需求：（一）在中小学校、幼儿园周边道路确定时段性临时快走停靠区域；（二）在交通客运站点、公共交通枢纽、医院、商业聚集区、公共服务机构等周边道路确定临时快走停靠区域；（三）停车供需矛盾突出的居住区周边道路具备节假日、夜间停车条件的，明确时段性免费道路临时停车区域；（四）结合物流配送需求，合理设置物流配送时段性道路临时停车免费泊位。
连续编号分项核对·列举事项的分项归属
-/
def check_222aa06450e5_17 : Rule :=
  ⟨"公安机关可以采取下列措施满足机动车临时停车需求：", .candidate, ["在中小学校、幼儿园周边道路确定时段性临时快走停靠区域", "在交通客运站点、公共交通枢纽、医院、商业聚集区、公共服务机构等周边道路确定临时快走停靠区域", "停车供需矛盾突出的居住区周边道路具备节假日、夜间停车条件的，明确时段性免费道路临时停车区域", "结合物流配送需求，合理设置物流配送时段性道路临时停车免费泊位"]⟩
theorem rule_222aa06450e5_17 (e : Evidence) :
    confirmed check_222aa06450e5_17 e = true ↔ e.sameCase = true ∧ e.common check_222aa06450e5_17.head = .yes ∧
      (∃ s ∈ check_222aa06450e5_17.items, matched check_222aa06450e5_17 e s = true) ∧
      (requiresAll check_222aa06450e5_17.mode = true → ∀ s ∈ check_222aa06450e5_17.items, accounted check_222aa06450e5_17 e s = true) :=
  confirmed_iff check_222aa06450e5_17 e
set_option maxRecDepth 4096 in
example : tests check_222aa06450e5_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第二十三条（节选）　城市绿化的保护和管理按照下列规定分工负责：（一）政府投资或者政府投资占主导地位的城市绿地，由城市绿化行政主管部门或者其委托的单位负责；（二）铁路、公路、河渠、湖泊用地范围内的绿地，由有关主管部门（单位）负责；（三）单位所属绿地，由本单位负责；（四）居住区内绿地，已实行物业管理的，由业主或者其委托的物业服务企业负责；未实行物业管理的，由其所在地的乡（镇）人民政府或者街道办事处负责；（五）建设工程范围内保留的树木，在建设期间由建设单位负责；（六）古树名木以及古树后续资源，由城市绿化行政主管部门按照实际情况分株制定养护、管理方案，落实养护责任单位、责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_025ff1eca78b_23 : Rule :=
  ⟨"城市绿化的保护和管理按照下列规定分工负责：", .candidate, ["政府投资或者政府投资占主导地位的城市绿地，由城市绿化行政主管部门或者其委托的单位负责", "铁路、公路、河渠、湖泊用地范围内的绿地，由有关主管部门（单位）负责", "单位所属绿地，由本单位负责", "居住区内绿地，已实行物业管理的，由业主或者其委托的物业服务企业负责；未实行物业管理的，由其所在地的乡（镇）人民政府或者街道办事处负责", "建设工程范围内保留的树木，在建设期间由建设单位负责", "古树名木以及古树后续资源，由城市绿化行政主管部门按照实际情况分株制定养护、管理方案，落实养护责任单位、责任人"]⟩
theorem rule_025ff1eca78b_23 (e : Evidence) :
    confirmed check_025ff1eca78b_23 e = true ↔ e.sameCase = true ∧ e.common check_025ff1eca78b_23.head = .yes ∧
      (∃ s ∈ check_025ff1eca78b_23.items, matched check_025ff1eca78b_23 e s = true) ∧
      (requiresAll check_025ff1eca78b_23.mode = true → ∀ s ∈ check_025ff1eca78b_23.items, accounted check_025ff1eca78b_23 e s = true) :=
  confirmed_iff check_025ff1eca78b_23 e
set_option maxRecDepth 4096 in
example : tests check_025ff1eca78b_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第六条（节选）　公民应当积极支持、参与文明行为促进工作，践行下列道德规范：（一）遵守以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德；（二）恪守以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德；（三）弘扬以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德；（四）提升以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
连续编号分项核对·列举事项的分项归属
-/
def check_5f2e532f03ce_6 : Rule :=
  ⟨"公民应当积极支持、参与文明行为促进工作，践行下列道德规范：", .candidate, ["遵守以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德", "恪守以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德", "弘扬以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德", "提升以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"]⟩
theorem rule_5f2e532f03ce_6 (e : Evidence) :
    confirmed check_5f2e532f03ce_6 e = true ↔ e.sameCase = true ∧ e.common check_5f2e532f03ce_6.head = .yes ∧
      (∃ s ∈ check_5f2e532f03ce_6.items, matched check_5f2e532f03ce_6 e s = true) ∧
      (requiresAll check_5f2e532f03ce_6.mode = true → ∀ s ∈ check_5f2e532f03ce_6.items, accounted check_5f2e532f03ce_6 e s = true) :=
  confirmed_iff check_5f2e532f03ce_6 e
set_option maxRecDepth 4096 in
example : tests check_5f2e532f03ce_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第八条（节选）　公民应当维护交通秩序，自觉遵守下列规定：（一）驾驶机动车主动礼让行人，不随意鸣笛，通过积水、积雪、扬尘路段减速慢行；不以手持方式使用电话，不观看视频；不违规占用公交专用车道；（二）驾驶非机动车按照交通信号指示通行，不长时间并道行驶，不追逐嬉戏，不牵引动物，不浏览、操作手机等电子设备；驾乘电动自行车佩戴安全头盔；（三）行人横过机动车道时不翻越交通护栏，不在车行道内停留、嬉闹或者进行其他妨碍交通安全的活动；（四）健步走等健身娱乐活动，不得妨碍道路通行；（五）乘坐公共交通工具时，不得妨碍驾驶人安全驾驶；（六）快递、外卖、环卫、运输等行业的从业人员遵守交通安全规范，不得实施妨碍道路交通安全的行为；（七）文明使用互联网租赁非机动车，不得随意丢弃、故意损坏；（八）规范有序停放车辆，不占用机动车道、非机动车道、应急通道、人行道、盲道、公交站点等禁止停车区域；接送学生的车辆有序停放通行，不长时间停车等待，避免造成学校路段拥堵；（九）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_5f2e532f03ce_8 : Rule :=
  ⟨"公民应当维护交通秩序，自觉遵守下列规定：", .duty, ["驾驶机动车主动礼让行人，不随意鸣笛，通过积水、积雪、扬尘路段减速慢行；不以手持方式使用电话，不观看视频；不违规占用公交专用车道", "驾驶非机动车按照交通信号指示通行，不长时间并道行驶，不追逐嬉戏，不牵引动物，不浏览、操作手机等电子设备；驾乘电动自行车佩戴安全头盔", "行人横过机动车道时不翻越交通护栏，不在车行道内停留、嬉闹或者进行其他妨碍交通安全的活动", "健步走等健身娱乐活动，不得妨碍道路通行", "乘坐公共交通工具时，不得妨碍驾驶人安全驾驶", "快递、外卖、环卫、运输等行业的从业人员遵守交通安全规范，不得实施妨碍道路交通安全的行为", "文明使用互联网租赁非机动车，不得随意丢弃、故意损坏", "规范有序停放车辆，不占用机动车道、非机动车道、应急通道、人行道、盲道、公交站点等禁止停车区域；接送学生的车辆有序停放通行，不长时间停车等待，避免造成学校路段拥堵", "法律、法规的其他规定"]⟩
theorem rule_5f2e532f03ce_8 (e : Evidence) :
    confirmed check_5f2e532f03ce_8 e = true ↔ e.sameCase = true ∧ e.common check_5f2e532f03ce_8.head = .yes ∧
      (∃ s ∈ check_5f2e532f03ce_8.items, matched check_5f2e532f03ce_8 e s = true) ∧
      (requiresAll check_5f2e532f03ce_8.mode = true → ∀ s ∈ check_5f2e532f03ce_8.items, accounted check_5f2e532f03ce_8 e s = true) :=
  confirmed_iff check_5f2e532f03ce_8 e
set_option maxRecDepth 4096 in
example : tests check_5f2e532f03ce_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
