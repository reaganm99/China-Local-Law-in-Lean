import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第二十条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_0e16491dc8bb_20 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_0e16491dc8bb_20 (e : Evidence) (c : Claim) :
    review check_0e16491dc8bb_20 e c = .matched ↔ matchesRule check_0e16491dc8bb_20 e c :=
  matches_iff check_0e16491dc8bb_20 e c
example : tests check_0e16491dc8bb_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三十一条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_0e16491dc8bb_31 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_0e16491dc8bb_31 (e : Evidence) (c : Claim) :
    review check_0e16491dc8bb_31 e c = .matched ↔ matchesRule check_0e16491dc8bb_31 e c :=
  matches_iff check_0e16491dc8bb_31 e c
example : tests check_0e16491dc8bb_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第四十七条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及区县人民代表大会常务委员会，可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_0e16491dc8bb_47 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及区县人民代表大会常务委员会，", .permission, some "书面", "市人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_0e16491dc8bb_47 (e : Evidence) (c : Claim) :
    review check_0e16491dc8bb_47 e c = .matched ↔ matchesRule check_0e16491dc8bb_47 e c :=
  matches_iff check_0e16491dc8bb_47 e c
example : tests check_0e16491dc8bb_47 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十二条（节选）　热用户认为室温不达标的，可以向供热单位提出温度检测要求，
可选程序对象核对
-/
def check_6b3f4aedbbce_22 : Rule := ⟨"热用户认为室温不达标的，", .permission, none, "供热单位", "提出", "温度检测要求"⟩
theorem rule_6b3f4aedbbce_22 (e : Evidence) (c : Claim) :
    review check_6b3f4aedbbce_22 e c = .matched ↔ matchesRule check_6b3f4aedbbce_22 e c :=
  matches_iff check_6b3f4aedbbce_22 e c
example : tests check_6b3f4aedbbce_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
