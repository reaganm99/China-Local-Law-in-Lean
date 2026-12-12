import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_e51e5c80cafb_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_e51e5c80cafb_4 (e : Evidence) :
    review check_e51e5c80cafb_4 e = .missing ↔ gap check_e51e5c80cafb_4 e :=
  gap_iff check_e51e5c80cafb_4 e
example : tests check_e51e5c80cafb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_4ea739918036_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_4ea739918036_4 (e : Evidence) :
    review check_4ea739918036_4 e = .missing ↔ gap check_4ea739918036_4 e :=
  gap_iff check_4ea739918036_4 e
example : tests check_4ea739918036_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对建筑垃圾管理工作的领导，
加强工作
-/
def check_896600d8b3fc_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对建筑垃圾管理工作的领导"⟩
theorem rule_896600d8b3fc_5 (e : Evidence) :
    review check_896600d8b3fc_5 e = .missing ↔ gap check_896600d8b3fc_5 e :=
  gap_iff check_896600d8b3fc_5 e
example : tests check_896600d8b3fc_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对机动车停车管理工作的领导，
加强工作
-/
def check_834900aadf97_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对机动车停车管理工作的领导"⟩
theorem rule_834900aadf97_5 (e : Evidence) :
    review check_834900aadf97_5 e = .missing ↔ gap check_834900aadf97_5 e :=
  gap_iff check_834900aadf97_5 e
example : tests check_834900aadf97_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第十七条（节选）　市、区人民政府应当组织生态环境、农业农村、水行政等有关部门实施湿地生态保护与修复、河道洲滩保护、水土保持、水害治理、水生野生动植物和水产种质资源保护等流域生态修复措施，
组织活动
-/
def check_dd01acd33b9b_17 : Rule := ⟨"市、区人民政府", .organize, "生态环境、农业农村、水行政等有关部门实施湿地生态保护与修复、河道洲滩保护、水土保持、水害治理、水生野生动植物和水产种质资源保护等流域生态修复措施"⟩
theorem rule_dd01acd33b9b_17 (e : Evidence) :
    review check_dd01acd33b9b_17 e = .missing ↔ gap check_dd01acd33b9b_17 e :=
  gap_iff check_dd01acd33b9b_17 e
example : tests check_dd01acd33b9b_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第十八条（节选）　市、区人民政府应当加强生态公益林保护管理，
加强工作
-/
def check_dd01acd33b9b_18 : Rule := ⟨"市、区人民政府", .strengthen, "生态公益林保护管理"⟩
theorem rule_dd01acd33b9b_18 (e : Evidence) :
    review check_dd01acd33b9b_18 e = .missing ↔ gap check_dd01acd33b9b_18 e :=
  gap_iff check_dd01acd33b9b_18 e
example : tests check_dd01acd33b9b_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第二十五条（节选）　市、区人民政府应当组织编制防城江流域内城镇污水处理设施以及配套管网建设规划，
组织活动
-/
def check_dd01acd33b9b_25 : Rule := ⟨"市、区人民政府", .organize, "编制防城江流域内城镇污水处理设施以及配套管网建设规划"⟩
theorem rule_dd01acd33b9b_25 (e : Evidence) :
    review check_dd01acd33b9b_25 e = .missing ↔ gap check_dd01acd33b9b_25 e :=
  gap_iff check_dd01acd33b9b_25 e
example : tests check_dd01acd33b9b_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
