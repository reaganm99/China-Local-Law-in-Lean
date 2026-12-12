import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第四十八条（节选）　县级以上人民政府及其城乡规划主管部门应当开展城乡规划督察、巡查工作，
开展活动
-/
def check_0ad143170747_48 : Rule := ⟨"县级以上人民政府及其城乡规划主管部门", .conduct, "城乡规划督察、巡查工作"⟩
theorem rule_0ad143170747_48 (e : Evidence) :
    review check_0ad143170747_48 e = .missing ↔ gap check_0ad143170747_48 e :=
  gap_iff check_0ad143170747_48 e
example : tests check_0ad143170747_48 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第四条（节选）　市、县人民政府应当加强对城市公园管理工作的领导，
加强工作
-/
def check_59fb2faa2dd2_4 : Rule := ⟨"市、县人民政府", .strengthen, "对城市公园管理工作的领导"⟩
theorem rule_59fb2faa2dd2_4 (e : Evidence) :
    review check_59fb2faa2dd2_4 e = .missing ↔ gap check_59fb2faa2dd2_4 e :=
  gap_iff check_59fb2faa2dd2_4 e
example : tests check_59fb2faa2dd2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第三十三条（节选）　市、县（区）人民政府应当加强城市公园、绿地建设，
加强工作
-/
def check_1dd3474418d0_33 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市公园、绿地建设"⟩
theorem rule_1dd3474418d0_33 (e : Evidence) :
    review check_1dd3474418d0_33 e = .missing ↔ gap check_1dd3474418d0_33 e :=
  gap_iff check_1dd3474418d0_33 e
example : tests check_1dd3474418d0_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第七条（节选）　市、县（区）供水主管部门应当开展节约用水宣传教育，
开展活动
-/
def check_ce05725505c1_7 : Rule := ⟨"市、县（区）供水主管部门", .conduct, "节约用水宣传教育"⟩
theorem rule_ce05725505c1_7 (e : Evidence) :
    review check_ce05725505c1_7 e = .missing ↔ gap check_ce05725505c1_7 e :=
  gap_iff check_ce05725505c1_7 e
example : tests check_ce05725505c1_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第三十三条（节选）　物业服务人应当加强对装饰装修活动的巡查和监督。
加强工作
-/
def check_b6f896f333dd_33 : Rule := ⟨"物业服务人", .strengthen, "对装饰装修活动的巡查和监督"⟩
theorem rule_b6f896f333dd_33 (e : Evidence) :
    review check_b6f896f333dd_33 e = .missing ↔ gap check_b6f896f333dd_33 e :=
  gap_iff check_b6f896f333dd_33 e
example : tests check_b6f896f333dd_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第四条（节选）　市、雅鲁藏布江流域县（区）人民政府应当加强对雅鲁藏布江生态保护工作的领导，
加强工作
-/
def check_9b3688ca4533_4 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .strengthen, "对雅鲁藏布江生态保护工作的领导"⟩
theorem rule_9b3688ca4533_4 (e : Evidence) :
    review check_9b3688ca4533_4 e = .missing ↔ gap check_9b3688ca4533_4 e :=
  gap_iff check_9b3688ca4533_4 e
example : tests check_9b3688ca4533_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十五条（节选）　市、雅鲁藏布江流域县（区）人民政府及其有关部门应当加强地下水监测、开采管理和涵养，
加强工作
-/
def check_9b3688ca4533_15 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府及其有关部门", .strengthen, "地下水监测、开采管理和涵养"⟩
theorem rule_9b3688ca4533_15 (e : Evidence) :
    review check_9b3688ca4533_15 e = .missing ↔ gap check_9b3688ca4533_15 e :=
  gap_iff check_9b3688ca4533_15 e
example : tests check_9b3688ca4533_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第十七条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织生态环境等有关部门按照饮用水源地达标建设和保护要求，
组织活动
-/
def check_9b3688ca4533_17 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .organize, "生态环境等有关部门按照饮用水源地达标建设和保护要求"⟩
theorem rule_9b3688ca4533_17 (e : Evidence) :
    review check_9b3688ca4533_17 e = .missing ↔ gap check_9b3688ca4533_17 e :=
  gap_iff check_9b3688ca4533_17 e
example : tests check_9b3688ca4533_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十三条（节选）　市、雅鲁藏布江流域县（区）人民政府及其有关部门应当加强水域岸线管理保护，
加强工作
-/
def check_9b3688ca4533_23 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府及其有关部门", .strengthen, "水域岸线管理保护"⟩
theorem rule_9b3688ca4533_23 (e : Evidence) :
    review check_9b3688ca4533_23 e = .missing ↔ gap check_9b3688ca4533_23 e :=
  gap_iff check_9b3688ca4533_23 e
example : tests check_9b3688ca4533_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十六条（节选）　市、雅鲁藏布江流域县（区）人民政府应当加强雅鲁藏布江流域湖泊、湿地、冰川、雪山等保护工作。
加强工作
-/
def check_9b3688ca4533_26 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .strengthen, "雅鲁藏布江流域湖泊、湿地、冰川、雪山等保护工作"⟩
theorem rule_9b3688ca4533_26 (e : Evidence) :
    review check_9b3688ca4533_26 e = .missing ↔ gap check_9b3688ca4533_26 e :=
  gap_iff check_9b3688ca4533_26 e
example : tests check_9b3688ca4533_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十九条（节选）　市、雅鲁藏布江流域县（区）人民政府应当开展冰川、雪山、冰湖和冰缘区动态监测，
开展活动
-/
def check_9b3688ca4533_29 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .conduct, "冰川、雪山、冰湖和冰缘区动态监测"⟩
theorem rule_9b3688ca4533_29 (e : Evidence) :
    review check_9b3688ca4533_29 e = .missing ↔ gap check_9b3688ca4533_29 e :=
  gap_iff check_9b3688ca4533_29 e
example : tests check_9b3688ca4533_29 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
