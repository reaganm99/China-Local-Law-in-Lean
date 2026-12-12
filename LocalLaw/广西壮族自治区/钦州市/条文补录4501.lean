import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第三十七条（节选）　具体名单由市住房和城乡建设主管部门会同文化广电体育旅游主管部门根据建设年代、建筑风貌、建筑材料等要素确定，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_c2d1111a3d47_37 : Rule := ⟨"具体名单由市住房和城乡建设主管部门会同文化广电体育旅游主管部门根据建设年代、建筑风貌、建筑材料等要素确定，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_c2d1111a3d47_37 (e : Evidence) : review check_c2d1111a3d47_37 e = .met ↔ inOrder check_c2d1111a3d47_37 e :=
  ordered_iff check_c2d1111a3d47_37 e
example : tests check_c2d1111a3d47_37 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
