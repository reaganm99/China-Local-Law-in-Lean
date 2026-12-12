import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第七条（节选）　申请设立定点屠宰厂（场），应当向区（县）畜牧兽医行政主管部门提交书面申请和有关技术资料。
义务接收对象核对
-/
def check_6c90f1998add_7 : Rule := ⟨"申请设立定点屠宰厂（场），", .obligation, none, "区（县）畜牧兽医行政主管部门", "提交", "书面申请和有关技术资料"⟩
theorem rule_6c90f1998add_7 (e : Evidence) (c : Claim) :
    review check_6c90f1998add_7 e c = .matched ↔ matchesRule check_6c90f1998add_7 e c :=
  matches_iff check_6c90f1998add_7 e c
example : tests check_6c90f1998add_7 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三十五条（节选）　经调解组织调解达成的调解协议，当事人可以依法向人民法院申请司法确认，
可选程序对象核对
-/
def check_20d9fd2edc59_35 : Rule := ⟨"经调解组织调解达成的调解协议，当事人", .permission, some "依法", "人民法院", "申请", "司法确认"⟩
theorem rule_20d9fd2edc59_35 (e : Evidence) (c : Claim) :
    review check_20d9fd2edc59_35 e c = .matched ↔ matchesRule check_20d9fd2edc59_35 e c :=
  matches_iff check_20d9fd2edc59_35 e c
example : tests check_20d9fd2edc59_35 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
