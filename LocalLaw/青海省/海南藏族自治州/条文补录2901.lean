import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第十八条（节选）　供热期内，热用户认为室内温度不达标的，可以向供热单位反映。
可选程序对象核对
-/
def check_9c863a61df97_18 : Rule := ⟨"供热期内，热用户认为室内温度不达标的，", .permission, none, "供热单位", "反映", ""⟩
theorem rule_9c863a61df97_18 (e : Evidence) (c : Claim) :
    review check_9c863a61df97_18 e c = .matched ↔ matchesRule check_9c863a61df97_18 e c :=
  matches_iff check_9c863a61df97_18 e c
example : tests check_9c863a61df97_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
