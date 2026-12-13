import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第三十四条（节选）　暂停供热的用户供热设施运行基础费按照《辽宁省城市供热条例》相关规定执行。
明列依据与办理记录核对
-/
def check_d01c37a854c2_34 : Rule :=
  ⟨"暂停供热的用户供热设施运行基础费", .record, .rule, "按照《辽宁省城市供热条例》相关规定", "执行"⟩
theorem rule_d01c37a854c2_34 (e : Evidence) :
    review check_d01c37a854c2_34 e = .matched ↔ confirmed check_d01c37a854c2_34 e :=
  matched_iff check_d01c37a854c2_34 e
example : tests check_d01c37a854c2_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第十条（节选）　分管安全生产的负责人、其他负责人和安全生产管理人员按照各自职责，对安全生产工作负相应的管理责任。
明列依据与办理记录核对
-/
def check_65ffe5cd980a_10 : Rule :=
  ⟨"分管安全生产的负责人、其他负责人和安全生产管理人员", .record, .division, "按照各自职责", "对安全生产工作负相应的管理责任"⟩
theorem rule_65ffe5cd980a_10 (e : Evidence) :
    review check_65ffe5cd980a_10 e = .matched ↔ confirmed check_65ffe5cd980a_10 e :=
  matched_iff check_65ffe5cd980a_10 e
example : tests check_65ffe5cd980a_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第十四条（节选）　从事微利项目的，在正常贷款期限内由财政部门按规定予以贴息。
明列依据与办理记录核对
-/
def check_95bc22e31300_14 : Rule :=
  ⟨"从事微利项目的，在正常贷款期限内由财政部门", .record, .rule, "按规定", "予以贴息"⟩
theorem rule_95bc22e31300_14 (e : Evidence) :
    review check_95bc22e31300_14 e = .matched ↔ confirmed check_95bc22e31300_14 e :=
  matched_iff check_95bc22e31300_14 e
example : tests check_95bc22e31300_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第六条（节选）　物业管理区域由自治县、区物业行政主管部门按规定进行划分。
明列依据与办理记录核对
-/
def check_aebbb4524b01_6 : Rule :=
  ⟨"物业管理区域由自治县、区物业行政主管部门", .record, .rule, "按规定", "进行划分"⟩
theorem rule_aebbb4524b01_6 (e : Evidence) :
    review check_aebbb4524b01_6 e = .matched ↔ confirmed check_aebbb4524b01_6 e :=
  matched_iff check_aebbb4524b01_6 e
example : tests check_aebbb4524b01_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
