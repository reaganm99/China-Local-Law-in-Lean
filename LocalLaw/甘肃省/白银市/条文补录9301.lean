import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第十一条（节选）　诉求承办执行以下规定：（一）权责明确、管辖清晰的诉求，由有权处理的市、县（区）人民政府有关部门，乡镇人民政府、街道办事处，人民团体或者提供公共服务的企业事业单位等受理承办；（二）涉及两个或者两个以上机关、单位职责权限的诉求，由平台确定一个承办单位牵头办理，有关单位配合办理，或者分别确定承办单位办理；（三）情况复杂的诉求，由平台召集相关单位召开联席会议，明确具体承办单位。
按项核对办理规定
-/
def check_6a8630801f77_11 : Rule :=
  ⟨"诉求承办执行以下规定：", .standard, ["权责明确、管辖清晰的诉求，由有权处理的市、县（区）人民政府有关部门，乡镇人民政府、街道办事处，人民团体或者提供公共服务的企业事业单位等受理承办", "涉及两个或者两个以上机关、单位职责权限的诉求，由平台确定一个承办单位牵头办理，有关单位配合办理，或者分别确定承办单位办理", "情况复杂的诉求，由平台召集相关单位召开联席会议，明确具体承办单位"]⟩
theorem rule_6a8630801f77_11 (i : Nat) (e : Evidence) :
    review check_6a8630801f77_11 i e = positive check_6a8630801f77_11.mode ↔
    e.scope check_6a8630801f77_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a8630801f77_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6a8630801f77_11 i e
example : tests check_6a8630801f77_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第二十二条（节选）　平台可以采取以下方式对诉求办理活动进行督办：（一）通过平台系统进行催办；（二）要求承办单位限期书面反馈办理情况或者结果；（三）组织承办单位以会议的形式协商解决；（四）要求承办单位进行现场办理。
按项核对可选方式
-/
def check_6a8630801f77_22 : Rule :=
  ⟨"平台可以采取以下方式对诉求办理活动进行督办：", .option, ["通过平台系统进行催办", "要求承办单位限期书面反馈办理情况或者结果", "组织承办单位以会议的形式协商解决", "要求承办单位进行现场办理"]⟩
theorem rule_6a8630801f77_22 (i : Nat) (e : Evidence) :
    review check_6a8630801f77_22 i e = positive check_6a8630801f77_22.mode ↔
    e.scope check_6a8630801f77_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a8630801f77_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6a8630801f77_22 i e
example : tests check_6a8630801f77_22 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第二十五条（节选）　平台可以邀请人大代表、政协委员对下列诉求办理活动进行重点监督：（一）诉求反映领域集中、社会关注度高的；（二）群众满意率低、造成不良社会影响的；（三）屡次整改落实不力、反复治理未取得明显成效的；（四）其他需要监督的诉求办理活动。
按项核对可选方式
-/
def check_6a8630801f77_25 : Rule :=
  ⟨"平台可以邀请人大代表、政协委员对下列诉求办理活动进行重点监督：", .option, ["诉求反映领域集中、社会关注度高的", "群众满意率低、造成不良社会影响的", "屡次整改落实不力、反复治理未取得明显成效的", "其他需要监督的诉求办理活动"]⟩
theorem rule_6a8630801f77_25 (i : Nat) (e : Evidence) :
    review check_6a8630801f77_25 i e = positive check_6a8630801f77_25.mode ↔
    e.scope check_6a8630801f77_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a8630801f77_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6a8630801f77_25 i e
example : tests check_6a8630801f77_25 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
