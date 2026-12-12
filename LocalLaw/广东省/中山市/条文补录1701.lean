import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第六条（节选）　市、镇人民政府应当加强计划用水和节约用水管理，
加强工作
-/
def check_16538e860a12_6 : Rule := ⟨"市、镇人民政府", .strengthen, "计划用水和节约用水管理"⟩
theorem rule_16538e860a12_6 (e : Evidence) :
    review check_16538e860a12_6 e = .missing ↔ gap check_16538e860a12_6 e :=
  gap_iff check_16538e860a12_6 e
example : tests check_16538e860a12_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第八条（节选）　市、镇人民政府及有关部门应当加强水环境保护的宣传和普及工作，
加强工作
-/
def check_a0789d8a85d8_8 : Rule := ⟨"市、镇人民政府及有关部门", .strengthen, "水环境保护的宣传和普及工作"⟩
theorem rule_a0789d8a85d8_8 (e : Evidence) :
    review check_a0789d8a85d8_8 e = .missing ↔ gap check_a0789d8a85d8_8 e :=
  gap_iff check_a0789d8a85d8_8 e
example : tests check_a0789d8a85d8_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
