import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第四条（节选）　市、县（区）人民政府应当加强对优化涉企服务工作的组织领导，
加强工作
-/
def check_d43d648e1cc1_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对优化涉企服务工作的组织领导"⟩
theorem rule_d43d648e1cc1_4 (e : Evidence) :
    review check_d43d648e1cc1_4 e = .missing ↔ gap check_d43d648e1cc1_4 e :=
  gap_iff check_d43d648e1cc1_4 e
example : tests check_d43d648e1cc1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第四条（节选）　市、县级人民政府应当加强对城乡污水处理工作的领导，
加强工作
-/
def check_fde7b61664bb_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对城乡污水处理工作的领导"⟩
theorem rule_fde7b61664bb_4 (e : Evidence) :
    review check_fde7b61664bb_4 e = .missing ↔ gap check_fde7b61664bb_4 e :=
  gap_iff check_fde7b61664bb_4 e
example : tests check_fde7b61664bb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十三条（节选）　市、县级人民政府应当加强城市饮用水水源保护区上游沿河、沿库的城镇污水集中处理设施及配套管网规划和建设，
加强工作
-/
def check_c5f5dd99b720_23 : Rule := ⟨"市、县级人民政府", .strengthen, "城市饮用水水源保护区上游沿河、沿库的城镇污水集中处理设施及配套管网规划和建设"⟩
theorem rule_c5f5dd99b720_23 (e : Evidence) :
    review check_c5f5dd99b720_23 e = .missing ↔ gap check_c5f5dd99b720_23 e :=
  gap_iff check_c5f5dd99b720_23 e
example : tests check_c5f5dd99b720_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十八条（节选）　市、县级文物保护管理机构应当加强同有关科研单位和学术机构的交流与合作，
加强工作
-/
def check_05d6aa0fa83f_38 : Rule := ⟨"市、县级文物保护管理机构", .strengthen, "同有关科研单位和学术机构的交流与合作"⟩
theorem rule_05d6aa0fa83f_38 (e : Evidence) :
    review check_05d6aa0fa83f_38 e = .missing ↔ gap check_05d6aa0fa83f_38 e :=
  gap_iff check_05d6aa0fa83f_38 e
example : tests check_05d6aa0fa83f_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
