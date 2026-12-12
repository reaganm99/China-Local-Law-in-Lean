import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第六条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_031b63057dbd_6 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_031b63057dbd_6 (e : Evidence) (c : Claim) :
    review check_031b63057dbd_6 e c = .matched ↔ matchesRule check_031b63057dbd_6 e c :=
  matches_iff check_031b63057dbd_6 e c
example : tests check_031b63057dbd_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第十八条（节选）　常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_031b63057dbd_18 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_031b63057dbd_18 (e : Evidence) (c : Claim) :
    review check_031b63057dbd_18 e c = .matched ↔ matchesRule check_031b63057dbd_18 e c :=
  matches_iff check_031b63057dbd_18 e c
example : tests check_031b63057dbd_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第十二条（节选）　个人养护古树名木确有困难的,可以向所在区（市）古树名木管理部门申请专项补助。
可选程序对象核对
-/
def check_1a04b8594d5d_12 : Rule := ⟨"个人养护古树名木确有困难的,", .permission, none, "所在区（市）古树名木管理部门", "申请", "专项补助"⟩
theorem rule_1a04b8594d5d_12 (e : Evidence) (c : Claim) :
    review check_1a04b8594d5d_12 e c = .matched ↔ matchesRule check_1a04b8594d5d_12 e c :=
  matches_iff check_1a04b8594d5d_12 e c
example : tests check_1a04b8594d5d_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第三十三条（节选）　村庄规划区内的建设工程，应当向镇人民政府申请验线。
义务接收对象核对
-/
def check_01de1bcc0d36_33 : Rule := ⟨"村庄规划区内的建设工程，", .obligation, none, "镇人民政府", "申请", "验线"⟩
theorem rule_01de1bcc0d36_33 (e : Evidence) (c : Claim) :
    review check_01de1bcc0d36_33 e c = .matched ↔ matchesRule check_01de1bcc0d36_33 e c :=
  matches_iff check_01de1bcc0d36_33 e c
example : tests check_01de1bcc0d36_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第四十七条（节选）　纳入综合管廊的地下管线，其管理维护单位应当向综合管廊运营管理单位支付管廊使用费。
义务接收对象核对
-/
def check_73108cbece54_47 : Rule := ⟨"纳入综合管廊的地下管线，其管理维护单位", .obligation, none, "综合管廊运营管理单位", "支付", "管廊使用费"⟩
theorem rule_73108cbece54_47 (e : Evidence) (c : Claim) :
    review check_73108cbece54_47 e c = .matched ↔ matchesRule check_73108cbece54_47 e c :=
  matches_iff check_73108cbece54_47 e c
example : tests check_73108cbece54_47 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第十八条（节选）　从事工业、建筑、餐饮、医疗等活动并向排水设施排放污水的企业事业单位、个体工商户（以下简称排水户），应当向行政审批部门申请领取污水排入排水管网许可证。
义务接收对象核对
-/
def check_4b3429cc2146_18 : Rule := ⟨"从事工业、建筑、餐饮、医疗等活动并向排水设施排放污水的企业事业单位、个体工商户（以下简称排水户），", .obligation, none, "行政审批部门", "申请", "领取污水排入排水管网许可证"⟩
theorem rule_4b3429cc2146_18 (e : Evidence) (c : Claim) :
    review check_4b3429cc2146_18 e c = .matched ↔ matchesRule check_4b3429cc2146_18 e c :=
  matches_iff check_4b3429cc2146_18 e c
example : tests check_4b3429cc2146_18 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第十三条（节选）　各级妇女联合会及工会女职工委员会，可以向国家机关、社会团体、企业事业单位和其他组织推荐女干部，
可选程序对象核对
-/
def check_aecad8dee743_13 : Rule := ⟨"各级妇女联合会及工会女职工委员会，", .permission, none, "国家机关、社会团体、企业事业单位和其他组织", "推荐", "女干部"⟩
theorem rule_aecad8dee743_13 (e : Evidence) (c : Claim) :
    review check_aecad8dee743_13 e c = .matched ↔ matchesRule check_aecad8dee743_13 e c :=
  matches_iff check_aecad8dee743_13 e c
example : tests check_aecad8dee743_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
