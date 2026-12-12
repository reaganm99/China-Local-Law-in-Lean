import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第三十四条（节选）　县级以上人民政府水行政主管部门调蓄径流和分配水量，应当依据流域规划和水中长期供求规划，以流域为单元制订水量分配方案和旱情紧急情况下的水量调度预案，报本级人民政府批准后执行。
报批后单项程序核对
-/
def check_7196138b4e4e_34 : Rule := ⟨"县级以上人民政府水行政主管部门调蓄径流和分配水量，应当依据流域规划和水中长期供求规划，以流域为单元制订水量分配方案和旱情紧急情况下的水量调度预案，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_7196138b4e4e_34 (e : Evidence) : review check_7196138b4e4e_34 e = .met ↔ inOrder check_7196138b4e4e_34 e :=
  ordered_iff check_7196138b4e4e_34 e
example : tests check_7196138b4e4e_34 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第五十九条（节选）　本条例实施前在饮用水水源保护区内已经种植轮伐期不足十年用材林的，由设区的市、县级人民政府林业行政主管部门会同环境保护、水行政等有关部门在进行社会稳定风险评估的基础上，提出树种更新改造方案，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_7196138b4e4e_59 : Rule := ⟨"本条例实施前在饮用水水源保护区内已经种植轮伐期不足十年用材林的，由设区的市、县级人民政府林业行政主管部门会同环境保护、水行政等有关部门在进行社会稳定风险评估的基础上，提出树种更新改造方案，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_7196138b4e4e_59 (e : Evidence) : review check_7196138b4e4e_59 e = .met ↔ inOrder check_7196138b4e4e_59 e :=
  ordered_iff check_7196138b4e4e_59 e
example : tests check_7196138b4e4e_59 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
