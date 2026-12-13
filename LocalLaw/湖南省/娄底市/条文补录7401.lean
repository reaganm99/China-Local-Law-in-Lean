import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十九条（节选）　市、资江流域县（市）人民政府林业主管部门应当根据资江流域生态环境功能需要，以新化龙湾国家湿地公园为重点组织开展生态湿地保护与修复，
实际情况和需要核对
-/
def check_38abec50d712_29 : Rule :=
  ⟨"市、资江流域县（市）人民政府林业主管部门", .duty, .need, "根据资江流域生态环境功能需要", "以新化龙湾国家湿地公园为重点组织开展生态湿地保护与修复"⟩
theorem rule_38abec50d712_29 (e : Evidence) :
    review check_38abec50d712_29 e = .matched ↔ confirmed check_38abec50d712_29 e :=
  matched_iff check_38abec50d712_29 e
example : tests check_38abec50d712_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第四十二条（节选）　市人民政府与邵阳市、益阳市人民政府依据国家、省关于流域生态保护补偿有关规定，采取签订协议等方式建立资江流域横向生态保护补偿长效机制，
明列依据与办理记录核对
-/
def check_38abec50d712_42 : Rule :=
  ⟨"市人民政府与邵阳市、益阳市人民政府", .record, .rule, "依据国家、省关于流域生态保护补偿有关规定", "采取签订协议等方式建立资江流域横向生态保护补偿长效机制"⟩
theorem rule_38abec50d712_42 (e : Evidence) :
    review check_38abec50d712_42 e = .matched ↔ confirmed check_38abec50d712_42 e :=
  matched_iff check_38abec50d712_42 e
example : tests check_38abec50d712_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
