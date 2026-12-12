import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第六条（节选）　单位和个人有权对损害城镇绿化及其设施的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_1f22c159645e_6 : Rule := ⟨.right, none, some "单位和个人", "对损害城镇绿化及其设施的行为进行劝阻、投诉和举报"⟩
theorem rule_1f22c159645e_6 (x : Request) :
    basis check_1f22c159645e_6 x = .entitled ↔ established check_1f22c159645e_6 x :=
  basis_iff check_1f22c159645e_6 x
example : tests check_1f22c159645e_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十五条（节选）　市、县（区）人民政府可以建立政府主导、政策扶持、社会参与、开发式治理、市场化运作的采石场修复模式。
主体许可行为
-/
def check_5c8d379578ef_15 : Rule := ⟨.may, none, some "市、县（区）人民政府", "建立政府主导、政策扶持、社会参与、开发式治理、市场化运作的采石场修复模式"⟩
theorem rule_5c8d379578ef_15 (x : Request) :
    basis check_5c8d379578ef_15 x = .allowed ↔ established check_5c8d379578ef_15 x :=
  basis_iff check_5c8d379578ef_15 x
example : tests check_5c8d379578ef_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
