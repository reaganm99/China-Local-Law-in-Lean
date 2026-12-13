import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第十八条（节选）　公共汽车站点由交通运输主管部门按照相关规定，遵循方便公众识别、同站同名原则命名。
明列依据与办理记录核对
-/
def check_f610e5a9c0ba_18 : Rule :=
  ⟨"公共汽车站点由交通运输主管部门", .record, .rule, "按照相关规定", "遵循方便公众识别、同站同名原则命名"⟩
theorem rule_f610e5a9c0ba_18 (e : Evidence) :
    review check_f610e5a9c0ba_18 e = .matched ↔ confirmed check_f610e5a9c0ba_18 e :=
  matched_iff check_f610e5a9c0ba_18 e
example : tests check_f610e5a9c0ba_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十三条（节选）　历史文化街区、历史文化名镇、历史文化名村和中国传统村落保护规划的主要内容按照有关规定确定。
明列依据与办理记录核对
-/
def check_b939f66f4944_23 : Rule :=
  ⟨"历史文化街区、历史文化名镇、历史文化名村和中国传统村落保护规划的主要内容", .record, .rule, "按照有关规定", "确定"⟩
theorem rule_b939f66f4944_23 (e : Evidence) :
    review check_b939f66f4944_23 e = .matched ↔ confirmed check_b939f66f4944_23 e :=
  matched_iff check_b939f66f4944_23 e
example : tests check_b939f66f4944_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
