import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第五条（节选）　市、区人民政府应当加强对大型活动安全工作的领导，
加强工作
-/
def check_c0a529df17ad_5 : Rule := ⟨"市、区人民政府", .strengthen, "对大型活动安全工作的领导"⟩
theorem rule_c0a529df17ad_5 (e : Evidence) :
    review check_c0a529df17ad_5 e = .missing ↔ gap check_c0a529df17ad_5 e :=
  gap_iff check_c0a529df17ad_5 e
example : tests check_c0a529df17ad_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第二十四条（节选）　市、区人民政府应当加强对本级政府各部门、单位和下级政府执行政府非税收入管理法律、法规、规章的监督，
加强工作
-/
def check_020f70037f84_24 : Rule := ⟨"市、区人民政府", .strengthen, "对本级政府各部门、单位和下级政府执行政府非税收入管理法律、法规、规章的监督"⟩
theorem rule_020f70037f84_24 (e : Evidence) :
    review check_020f70037f84_24 e = .missing ↔ gap check_020f70037f84_24 e :=
  gap_iff check_020f70037f84_24 e
example : tests check_020f70037f84_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第五条（节选）　市、区人民政府应当加强档案信息化建设，
加强工作
-/
def check_fe9a5c343e04_5 : Rule := ⟨"市、区人民政府", .strengthen, "档案信息化建设"⟩
theorem rule_fe9a5c343e04_5 (e : Evidence) :
    review check_fe9a5c343e04_5 e = .missing ↔ gap check_fe9a5c343e04_5 e :=
  gap_iff check_fe9a5c343e04_5 e
example : tests check_fe9a5c343e04_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
