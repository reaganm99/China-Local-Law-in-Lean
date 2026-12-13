import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十六条（节选）　市、雅鲁藏布江流域县（区）人民政府对雅鲁藏布江干流和重要支流源头实行严格保护，依照有关规定建立国家公园、自然保护区、自然公园等自然保护地，
明列依据与办理记录核对
-/
def check_9b3688ca4533_16 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府对雅鲁藏布江干流和重要支流源头实行严格保护，", .record, .rule, "依照有关规定", "建立国家公园、自然保护区、自然公园等自然保护地"⟩
theorem rule_9b3688ca4533_16 (e : Evidence) :
    review check_9b3688ca4533_16 e = .matched ↔ confirmed check_9b3688ca4533_16 e :=
  matched_iff check_9b3688ca4533_16 e
example : tests check_9b3688ca4533_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四十七条（节选）　市人民政府与拉萨市、山南市、林芝市人民政府依据国家、自治区关于流域生态保护补偿有关规定，采取签订协议等方式建立生态保护补偿长效机制，
明列依据与办理记录核对
-/
def check_9b3688ca4533_47 : Rule :=
  ⟨"市人民政府与拉萨市、山南市、林芝市人民政府", .record, .rule, "依据国家、自治区关于流域生态保护补偿有关规定", "采取签订协议等方式建立生态保护补偿长效机制"⟩
theorem rule_9b3688ca4533_47 (e : Evidence) :
    review check_9b3688ca4533_47 e = .matched ↔ confirmed check_9b3688ca4533_47 e :=
  matched_iff check_9b3688ca4533_47 e
example : tests check_9b3688ca4533_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
