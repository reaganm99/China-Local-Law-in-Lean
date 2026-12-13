import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第二十三条（节选）　新能源项目应当依照法律和国务院的规定取得行政许可或者报送备案。
明列依据与办理记录核对
-/
def check_4799a4c8793f_23 : Rule :=
  ⟨"新能源项目", .duty, .rule, "依照法律和国务院的规定", "取得行政许可或者报送备案"⟩
theorem rule_4799a4c8793f_23 (e : Evidence) :
    review check_4799a4c8793f_23 e = .matched ↔ confirmed check_4799a4c8793f_23 e :=
  matched_iff check_4799a4c8793f_23 e
example : tests check_4799a4c8793f_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第十条（节选）　物业服务企业应当按照要求服从政府统一指挥，
明列依据与办理记录核对
-/
def check_834934156f6d_10 : Rule :=
  ⟨"物业服务企业", .duty, .requirement, "按照要求", "服从政府统一指挥"⟩
theorem rule_834934156f6d_10 (e : Evidence) :
    review check_834934156f6d_10 e = .matched ↔ confirmed check_834934156f6d_10 e :=
  matched_iff check_834934156f6d_10 e
example : tests check_834934156f6d_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第十三条（节选）　根据湿地公园生态容量和生态平衡的需要，对湿地公园重要区域实行定期封闭轮休。
实际情况和需要核对
-/
def check_09a088c37066_13 : Rule :=
  ⟨"", .record, .need, "根据湿地公园生态容量和生态平衡的需要", "对湿地公园重要区域实行定期封闭轮休"⟩
theorem rule_09a088c37066_13 (e : Evidence) :
    review check_09a088c37066_13 e = .matched ↔ confirmed check_09a088c37066_13 e :=
  matched_iff check_09a088c37066_13 e
example : tests check_09a088c37066_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
