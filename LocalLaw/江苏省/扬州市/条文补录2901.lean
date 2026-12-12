import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第四十一条（节选）　市场主体认为行政规范性文件与法律、法规、规章相抵触的，可以向备案审查工作机构提出书面审查建议，
可选程序对象核对
-/
def check_e58a39aaac9d_41 : Rule := ⟨"市场主体认为行政规范性文件与法律、法规、规章相抵触的，", .permission, none, "备案审查工作机构", "提出", "书面审查建议"⟩
theorem rule_e58a39aaac9d_41 (e : Evidence) (c : Claim) :
    review check_e58a39aaac9d_41 e c = .matched ↔ matchesRule check_e58a39aaac9d_41 e c :=
  matches_iff check_e58a39aaac9d_41 e c
example : tests check_e58a39aaac9d_41 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第二十三条（节选）　市人民代表大会主席团（以下简称主席团）可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_3416fc61315e_23 : Rule := ⟨"市人民代表大会主席团（以下简称主席团）", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_3416fc61315e_23 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_23 e c = .matched ↔ matchesRule check_3416fc61315e_23 e c :=
  matches_iff check_3416fc61315e_23 e c
example : tests check_3416fc61315e_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第六十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县（市、区）人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_3416fc61315e_62 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县（市、区）人民代表大会常务委员会，", .permission, none, "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_3416fc61315e_62 (e : Evidence) (c : Claim) :
    review check_3416fc61315e_62 e c = .matched ↔ matchesRule check_3416fc61315e_62 e c :=
  matches_iff check_3416fc61315e_62 e c
example : tests check_3416fc61315e_62 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
