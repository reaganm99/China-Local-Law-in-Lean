import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第七条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_e7a6107746f6_7 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_e7a6107746f6_7 (e : Evidence) (c : Claim) :
    review check_e7a6107746f6_7 e c = .matched ↔ matchesRule check_e7a6107746f6_7 e c :=
  matches_iff check_e7a6107746f6_7 e c
example : tests check_e7a6107746f6_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第十七条（节选）　配套绿化工程因季节原因不能同步交付使用的，应当向城市绿化行政主管部门说明情况，
义务接收对象核对
-/
def check_cf94f0279985_17 : Rule := ⟨"配套绿化工程因季节原因不能同步交付使用的，", .obligation, none, "城市绿化行政主管部门", "说明", "情况"⟩
theorem rule_cf94f0279985_17 (e : Evidence) (c : Claim) :
    review check_cf94f0279985_17 e c = .matched ↔ matchesRule check_cf94f0279985_17 e c :=
  matches_iff check_cf94f0279985_17 e c
example : tests check_cf94f0279985_17 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
