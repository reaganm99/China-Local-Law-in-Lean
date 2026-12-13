import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第十五条（节选）　确需修改的，按照审批程序报送批准。
明列依据与办理记录核对
-/
def check_d61771679628_15 : Rule :=
  ⟨"确需修改的，", .record, .process, "按照审批程序", "报送批准"⟩
theorem rule_d61771679628_15 (e : Evidence) :
    review check_d61771679628_15 e = .matched ↔ confirmed check_d61771679628_15 e :=
  matched_iff check_d61771679628_15 e
example : tests check_d61771679628_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第四十条（节选）　市人民政府与娄底市、益阳市人民政府依据国家、省关于流域生态保护补偿有关规定，采取签订协议等方式建立资江流域横向生态保护补偿长效机制，
明列依据与办理记录核对
-/
def check_35b2af2797c6_40 : Rule :=
  ⟨"市人民政府与娄底市、益阳市人民政府", .record, .rule, "依据国家、省关于流域生态保护补偿有关规定", "采取签订协议等方式建立资江流域横向生态保护补偿长效机制"⟩
theorem rule_35b2af2797c6_40 (e : Evidence) :
    review check_35b2af2797c6_40 e = .matched ↔ confirmed check_35b2af2797c6_40 e :=
  matched_iff check_35b2af2797c6_40 e
example : tests check_35b2af2797c6_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
