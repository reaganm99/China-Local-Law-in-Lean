import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第十六条（节选）　在实行城市化管理的区域外，混凝土搅拌站、水泥厂、石灰窑、石料场、砖瓦厂、粉磨站、粮食烘干点以及煤场等企业事业单位和其他生产经营者应当根据扬尘污染防治技术要求，采取抑尘、降尘防治措施，
明列依据与办理记录核对
-/
def check_85a8039595e2_16 : Rule :=
  ⟨"在实行城市化管理的区域外，混凝土搅拌站、水泥厂、石灰窑、石料场、砖瓦厂、粉磨站、粮食烘干点以及煤场等企业事业单位和其他生产经营者", .duty, .requirement, "根据扬尘污染防治技术要求", "采取抑尘、降尘防治措施"⟩
theorem rule_85a8039595e2_16 (e : Evidence) :
    review check_85a8039595e2_16 e = .matched ↔ confirmed check_85a8039595e2_16 e :=
  matched_iff check_85a8039595e2_16 e
example : tests check_85a8039595e2_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第十一条（节选）　非物质文化遗产保护机构根据保护工作需要，收集蒙古族音乐类非物质文化遗产影像、录音和文本等资料和实物，
实际情况和需要核对
-/
def check_66e3dd7090ab_11 : Rule :=
  ⟨"非物质文化遗产保护机构", .record, .need, "根据保护工作需要", "收集蒙古族音乐类非物质文化遗产影像、录音和文本等资料和实物"⟩
theorem rule_66e3dd7090ab_11 (e : Evidence) :
    review check_66e3dd7090ab_11 e = .matched ↔ confirmed check_66e3dd7090ab_11 e :=
  matched_iff check_66e3dd7090ab_11 e
example : tests check_66e3dd7090ab_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
