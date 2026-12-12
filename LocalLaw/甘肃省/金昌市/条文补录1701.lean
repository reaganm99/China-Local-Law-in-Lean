import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第四条（节选）　市、县（区）人民政府应当加强对乡村清洁工作的组织领导，
加强工作
-/
def check_5a0cacbf064b_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对乡村清洁工作的组织领导"⟩
theorem rule_5a0cacbf064b_4 (e : Evidence) :
    review check_5a0cacbf064b_4 e = .missing ↔ gap check_5a0cacbf064b_4 e :=
  gap_iff check_5a0cacbf064b_4 e
example : tests check_5a0cacbf064b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二十五条（节选）　市、县（区）人民政府农业农村、市场监管、商务等有关主管部门应当加强对果蔬生产基地、农贸市场、菜市场、超市等场所的管理，
加强工作
-/
def check_640436e9e365_25 : Rule := ⟨"市、县（区）人民政府农业农村、市场监管、商务等有关主管部门", .strengthen, "对果蔬生产基地、农贸市场、菜市场、超市等场所的管理"⟩
theorem rule_640436e9e365_25 (e : Evidence) :
    review check_640436e9e365_25 e = .missing ↔ gap check_640436e9e365_25 e :=
  gap_iff check_640436e9e365_25 e
example : tests check_640436e9e365_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
