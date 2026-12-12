import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第九条（节选）　市、旗（市、区）人民政府自然资源主管部门会同城镇绿化主管部门，根据城镇详细规划和城镇绿地系统规划确定各类绿地范围的控制线（以下称绿线），报本级人民政府批准后向社会公布，
报批后单项程序核对
-/
def check_716b915a4f5e_9 : Rule := ⟨"市、旗（市、区）人民政府自然资源主管部门会同城镇绿化主管部门，根据城镇详细规划和城镇绿地系统规划确定各类绿地范围的控制线（以下称绿线），", "报", "本级人民政府", .approval, .publicNotice, none⟩
theorem rule_716b915a4f5e_9 (e : Evidence) : review check_716b915a4f5e_9 e = .met ↔ inOrder check_716b915a4f5e_9 e :=
  ordered_iff check_716b915a4f5e_9 e
example : tests check_716b915a4f5e_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
