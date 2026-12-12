import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第四条（节选）　市、县级人民政府应当加强对城镇绿化工作的领导，
加强工作
-/
def check_861b96fa9ff0_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对城镇绿化工作的领导"⟩
theorem rule_861b96fa9ff0_4 (e : Evidence) :
    review check_861b96fa9ff0_4 e = .missing ↔ gap check_861b96fa9ff0_4 e :=
  gap_iff check_861b96fa9ff0_4 e
example : tests check_861b96fa9ff0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第三十二条（节选）　市、县级人民政府应当组织城镇绿化建设管理、林业、自然资源、农业农村等有关部门开展城镇山体生态修复工作，
组织活动
-/
def check_861b96fa9ff0_32 : Rule := ⟨"市、县级人民政府", .organize, "城镇绿化建设管理、林业、自然资源、农业农村等有关部门开展城镇山体生态修复工作"⟩
theorem rule_861b96fa9ff0_32 (e : Evidence) :
    review check_861b96fa9ff0_32 e = .missing ↔ gap check_861b96fa9ff0_32 e :=
  gap_iff check_861b96fa9ff0_32 e
example : tests check_861b96fa9ff0_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第三十三条（节选）　市、县级人民政府应当组织林业、水利、自然资源、城镇绿化建设管理、农业农村等有关部门开展江河岸线景观生态修复工作，
组织活动
-/
def check_861b96fa9ff0_33 : Rule := ⟨"市、县级人民政府", .organize, "林业、水利、自然资源、城镇绿化建设管理、农业农村等有关部门开展江河岸线景观生态修复工作"⟩
theorem rule_861b96fa9ff0_33 (e : Evidence) :
    review check_861b96fa9ff0_33 e = .missing ↔ gap check_861b96fa9ff0_33 e :=
  gap_iff check_861b96fa9ff0_33 e
example : tests check_861b96fa9ff0_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第二十八条（节选）　翠屏区人民政府应当加强李庄段长江水域、岸线保护和开发利用管理，
加强工作
-/
def check_d25f127fa427_28 : Rule := ⟨"翠屏区人民政府", .strengthen, "李庄段长江水域、岸线保护和开发利用管理"⟩
theorem rule_d25f127fa427_28 (e : Evidence) :
    review check_d25f127fa427_28 e = .missing ↔ gap check_d25f127fa427_28 e :=
  gap_iff check_d25f127fa427_28 e
example : tests check_d25f127fa427_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第六条（节选）　机关、企业事业单位、社会团体和其他组织应当加强对本单位人员电动自行车安全教育和管理。
加强工作
-/
def check_9c7c73fd3ca0_6 : Rule := ⟨"机关、企业事业单位、社会团体和其他组织", .strengthen, "对本单位人员电动自行车安全教育和管理"⟩
theorem rule_9c7c73fd3ca0_6 (e : Evidence) :
    review check_9c7c73fd3ca0_6 e = .missing ↔ gap check_9c7c73fd3ca0_6 e :=
  gap_iff check_9c7c73fd3ca0_6 e
example : tests check_9c7c73fd3ca0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
