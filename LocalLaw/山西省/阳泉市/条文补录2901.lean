import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第十二条（节选）　农村自建房屋竣工后，建房人应当向乡（镇）人民政府提出竣工验收申请。
义务接收对象核对
-/
def check_853157b2be41_12 : Rule := ⟨"农村自建房屋竣工后，建房人", .obligation, none, "乡（镇）人民政府", "提出", "竣工验收申请"⟩
theorem rule_853157b2be41_12 (e : Evidence) (c : Claim) :
    review check_853157b2be41_12 e c = .matched ↔ matchesRule check_853157b2be41_12 e c :=
  matches_iff check_853157b2be41_12 e c
example : tests check_853157b2be41_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第三十三条（节选）　常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，可以向常务委员会提出法规案。
可选程序对象核对
-/
def check_88a1a68cbcbc_33 : Rule := ⟨"常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_88a1a68cbcbc_33 (e : Evidence) (c : Claim) :
    review check_88a1a68cbcbc_33 e c = .matched ↔ matchesRule check_88a1a68cbcbc_33 e c :=
  matches_iff check_88a1a68cbcbc_33 e c
example : tests check_88a1a68cbcbc_33 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十七条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（区）人民代表大会常务委员会，可以向常务委员会提出法规解释要求。
可选程序对象核对
-/
def check_88a1a68cbcbc_57 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（区）人民代表大会常务委员会，", .permission, none, "常务委员会", "提出", "法规解释要求"⟩
theorem rule_88a1a68cbcbc_57 (e : Evidence) (c : Claim) :
    review check_88a1a68cbcbc_57 e c = .matched ↔ matchesRule check_88a1a68cbcbc_57 e c :=
  matches_iff check_88a1a68cbcbc_57 e c
example : tests check_88a1a68cbcbc_57 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
