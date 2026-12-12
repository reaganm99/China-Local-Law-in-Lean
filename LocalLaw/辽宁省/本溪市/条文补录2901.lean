import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第八条（节选）　市人大常委会工作机构认为有必要提请讨论、决定的重大事项，可以向市人大常委会主任会议提出建议，
可选程序对象核对
-/
def check_e38eebb4a9e8_8 : Rule := ⟨"市人大常委会工作机构认为有必要提请讨论、决定的重大事项，", .permission, none, "市人大常委会主任会议", "提出", "建议"⟩
theorem rule_e38eebb4a9e8_8 (e : Evidence) (c : Claim) :
    review check_e38eebb4a9e8_8 e c = .matched ↔ matchesRule check_e38eebb4a9e8_8 e c :=
  matches_iff check_e38eebb4a9e8_8 e c
example : tests check_e38eebb4a9e8_8 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第六条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_d80fd827f5dc_6 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_d80fd827f5dc_6 (e : Evidence) (c : Claim) :
    review check_d80fd827f5dc_6 e c = .matched ↔ matchesRule check_d80fd827f5dc_6 e c :=
  matches_iff check_d80fd827f5dc_6 e c
example : tests check_d80fd827f5dc_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第十二条（节选）　工程投资额在三十万元以上或建筑面积在三百平方米以上的公共建筑，室内装饰装修工程开工前，装修人应当向市房产行政主管部门申请办理施工许可证。
义务接收对象核对
-/
def check_41179af19f2f_12 : Rule := ⟨"工程投资额在三十万元以上或建筑面积在三百平方米以上的公共建筑，室内装饰装修工程开工前，装修人", .obligation, none, "市房产行政主管部门", "申请", "办理施工许可证"⟩
theorem rule_41179af19f2f_12 (e : Evidence) (c : Claim) :
    review check_41179af19f2f_12 e c = .matched ↔ matchesRule check_41179af19f2f_12 e c :=
  matches_iff check_41179af19f2f_12 e c
example : tests check_41179af19f2f_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第二十二条（节选）　确需采伐的，应当向环城森林公园管理机构提出申请，
义务接收对象核对
-/
def check_98ce71ba8d75_22 : Rule := ⟨"确需采伐的，", .obligation, none, "环城森林公园管理机构", "提出", "申请"⟩
theorem rule_98ce71ba8d75_22 (e : Evidence) (c : Claim) :
    review check_98ce71ba8d75_22 e c = .matched ↔ matchesRule check_98ce71ba8d75_22 e c :=
  matches_iff check_98ce71ba8d75_22 e c
example : tests check_98ce71ba8d75_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第二十四条（节选）　在环城森林公园景区内从事商、饮、旅游、服务业等经营活动的，应当向环城森林公园管理机构提出申请，
义务接收对象核对
-/
def check_98ce71ba8d75_24 : Rule := ⟨"在环城森林公园景区内从事商、饮、旅游、服务业等经营活动的，", .obligation, none, "环城森林公园管理机构", "提出", "申请"⟩
theorem rule_98ce71ba8d75_24 (e : Evidence) (c : Claim) :
    review check_98ce71ba8d75_24 e c = .matched ↔ matchesRule check_98ce71ba8d75_24 e c :=
  matches_iff check_98ce71ba8d75_24 e c
example : tests check_98ce71ba8d75_24 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
