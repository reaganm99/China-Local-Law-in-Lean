import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第四十七条（节选）　本条例实施前在本条例第二十五条规定区域内已经种植速生桉树等轮伐期不足十年的用材林以及其他不利于涵养水源的林木的，由市、北之江流域县（区）人民政府林业主管部门会同生态环境、水行政等有关部门在进行综合评估的基础上，提出树种更新改造方案，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_657404751534_47 : Rule := ⟨"本条例实施前在本条例第二十五条规定区域内已经种植速生桉树等轮伐期不足十年的用材林以及其他不利于涵养水源的林木的，由市、北之江流域县（区）人民政府林业主管部门会同生态环境、水行政等有关部门在进行综合评估的基础上，提出树种更新改造方案，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_657404751534_47 (e : Evidence) : review check_657404751534_47 e = .met ↔ inOrder check_657404751534_47 e :=
  ordered_iff check_657404751534_47 e
example : tests check_657404751534_47 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第十二条（节选）　市人民代表大会及其常务委员会通过的地方性法规，须报自治区人民代表大会常务委员会批准后施行。
报批后单项程序核对
-/
def check_7e25c278474b_12 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，须", "报", "自治区人民代表大会常务委员会", .approval, .commence, none⟩
theorem rule_7e25c278474b_12 (e : Evidence) : review check_7e25c278474b_12 e = .met ↔ inOrder check_7e25c278474b_12 e :=
  ordered_iff check_7e25c278474b_12 e
example : tests check_7e25c278474b_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
