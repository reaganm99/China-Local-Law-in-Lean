import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处可以根据需要，招募志愿者或者委托社区工作者、物业服务人员作为引导员，
明列依据与可选行为核对
-/
def check_9dc24a9dc065_21 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .option, .need, "根据需要", "招募志愿者或者委托社区工作者、物业服务人员作为引导员"⟩
theorem rule_9dc24a9dc065_21 (e : Evidence) :
    review check_9dc24a9dc065_21 e = .matched ↔ confirmed check_9dc24a9dc065_21 e :=
  matched_iff check_9dc24a9dc065_21 e
example : tests check_9dc24a9dc065_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
