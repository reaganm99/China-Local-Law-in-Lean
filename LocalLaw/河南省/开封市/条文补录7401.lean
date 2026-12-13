import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第四十一条（节选）　在开封古城保护范围内从事经营的单位和个人，应当按照开封古城产业政策和布局规划，在指定地点和范围内从事经营活动。
明列依据与办理记录核对
-/
def check_fdace2a45291_41 : Rule :=
  ⟨"在开封古城保护范围内从事经营的单位和个人，", .duty, .plan, "按照开封古城产业政策和布局规划", "在指定地点和范围内从事经营活动"⟩
theorem rule_fdace2a45291_41 (e : Evidence) :
    review check_fdace2a45291_41 e = .matched ↔ confirmed check_fdace2a45291_41 e :=
  matched_iff check_fdace2a45291_41 e
example : tests check_fdace2a45291_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第三十二条（节选）　市、县（区）人民政府教育督导机构应当依照有关法律法规规定，对实施本条例的有关情况进行专项督导，
明列依据与办理记录核对
-/
def check_07ae270b0e0c_32 : Rule :=
  ⟨"市、县（区）人民政府教育督导机构", .duty, .rule, "依照有关法律法规规定", "对实施本条例的有关情况进行专项督导"⟩
theorem rule_07ae270b0e0c_32 (e : Evidence) :
    review check_07ae270b0e0c_32 e = .matched ↔ confirmed check_07ae270b0e0c_32 e :=
  matched_iff check_07ae270b0e0c_32 e
example : tests check_07ae270b0e0c_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第十三条（节选）　居民住宅供水设施按照一户一表、水表出户、计量到户、集中设置的要求设计、建设或者改造，
明列依据与办理记录核对
-/
def check_d585e90fe0a9_13 : Rule :=
  ⟨"居民住宅供水设施", .record, .requirement, "按照一户一表、水表出户、计量到户、集中设置的要求", "设计、建设或者改造"⟩
theorem rule_d585e90fe0a9_13 (e : Evidence) :
    review check_d585e90fe0a9_13 e = .matched ↔ confirmed check_d585e90fe0a9_13 e :=
  matched_iff check_d585e90fe0a9_13 e
example : tests check_d585e90fe0a9_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第十四条（节选）　住宅小区居民二次供水设施的更新改造具备使用住宅专项维修资金条件的，按照住宅专项维修资金的相关规定执行。
明列依据与办理记录核对
-/
def check_d585e90fe0a9_14 : Rule :=
  ⟨"住宅小区居民二次供水设施的更新改造具备使用住宅专项维修资金条件的，", .record, .rule, "按照住宅专项维修资金的相关规定", "执行"⟩
theorem rule_d585e90fe0a9_14 (e : Evidence) :
    review check_d585e90fe0a9_14 e = .matched ↔ confirmed check_d585e90fe0a9_14 e :=
  matched_iff check_d585e90fe0a9_14 e
example : tests check_d585e90fe0a9_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第五条（节选）　各河湖长制成员单位，按照职责分工，协同推进河湖长制各项工作。
明列依据与办理记录核对
-/
def check_f8defeea56dd_5 : Rule :=
  ⟨"各河湖长制成员单位，", .record, .division, "按照职责分工", "协同推进河湖长制各项工作"⟩
theorem rule_f8defeea56dd_5 (e : Evidence) :
    review check_f8defeea56dd_5 e = .matched ↔ confirmed check_f8defeea56dd_5 e :=
  matched_iff check_f8defeea56dd_5 e
example : tests check_f8defeea56dd_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
