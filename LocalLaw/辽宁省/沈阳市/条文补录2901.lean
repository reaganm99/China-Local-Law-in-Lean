import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第二十一条（节选）　市人民代表大会举行会议的时候，主席团、常务委员会、市人民政府、各专门委员会、市人民代表大会代表十人以上联名，可以向市人民代表大会提出地方性法规案。
可选程序对象核对
-/
def check_cbc36c1f145c_21 : Rule := ⟨"市人民代表大会举行会议的时候，主席团、常务委员会、市人民政府、各专门委员会、市人民代表大会代表十人以上联名，", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_cbc36c1f145c_21 (e : Evidence) (c : Claim) :
    review check_cbc36c1f145c_21 e c = .matched ↔ matchesRule check_cbc36c1f145c_21 e c :=
  matches_iff check_cbc36c1f145c_21 e c
example : tests check_cbc36c1f145c_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第三十二条（节选）　主任会议、市人民政府、各专门委员会和常务委员会组成人员五人以上联名，可以向常务委员会提出地方性法规案。
可选程序对象核对
-/
def check_cbc36c1f145c_32 : Rule := ⟨"主任会议、市人民政府、各专门委员会和常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_cbc36c1f145c_32 (e : Evidence) (c : Claim) :
    review check_cbc36c1f145c_32 e c = .matched ↔ matchesRule check_cbc36c1f145c_32 e c :=
  matches_iff check_cbc36c1f145c_32 e c
example : tests check_cbc36c1f145c_32 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第三十一条（节选）　需要办理临时性用水的非居民用户，应当向城市公共供水单位提出申请，
义务接收对象核对
-/
def check_f2d8f4d6441a_31 : Rule := ⟨"需要办理临时性用水的非居民用户，", .obligation, none, "城市公共供水单位", "提出", "申请"⟩
theorem rule_f2d8f4d6441a_31 (e : Evidence) (c : Claim) :
    review check_f2d8f4d6441a_31 e c = .matched ↔ matchesRule check_f2d8f4d6441a_31 e c :=
  matches_iff check_f2d8f4d6441a_31 e c
example : tests check_f2d8f4d6441a_31 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第三十四条（节选）　因履行集体合同发生争议，双方协商解决不成的，任何一方均可以向劳动争议仲裁委员会申请仲裁，
可选程序对象核对
-/
def check_eb56fef7b0da_34 : Rule := ⟨"因履行集体合同发生争议，双方协商解决不成的，任何一方均", .permission, none, "劳动争议仲裁委员会", "申请", "仲裁"⟩
theorem rule_eb56fef7b0da_34 (e : Evidence) (c : Claim) :
    review check_eb56fef7b0da_34 e c = .matched ↔ matchesRule check_eb56fef7b0da_34 e c :=
  matches_iff check_eb56fef7b0da_34 e c
example : tests check_eb56fef7b0da_34 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
