import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第十五条（节选）　市、县级人民政府住房和城乡建设部门应当会同有关部门，针对受特殊地质、特殊类型等因素约束不能落实海绵城市建设要求的建设项目，拟定海绵城市建设豁免清单，报本级人民政府批准后公布。
报批后单项程序核对
-/
def check_437c84a13893_15 : Rule := ⟨"市、县级人民政府住房和城乡建设部门应当会同有关部门，针对受特殊地质、特殊类型等因素约束不能落实海绵城市建设要求的建设项目，拟定海绵城市建设豁免清单，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_437c84a13893_15 (e : Evidence) : review check_437c84a13893_15 e = .met ↔ inOrder check_437c84a13893_15 e :=
  ordered_iff check_437c84a13893_15 e
example : tests check_437c84a13893_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
