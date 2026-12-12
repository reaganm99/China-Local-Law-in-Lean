import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第七条（节选）　户外广告设置专项规划由市城市管理部门会同市规划、房管、交通运输等部门依法编制，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_4cf09c1a358b_7 : Rule := ⟨"户外广告设置专项规划由市城市管理部门会同市规划、房管、交通运输等部门依法编制，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_4cf09c1a358b_7 (e : Evidence) : review check_4cf09c1a358b_7 e = .met ↔ inOrder check_4cf09c1a358b_7 e :=
  ordered_iff check_4cf09c1a358b_7 e
example : tests check_4cf09c1a358b_7 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
