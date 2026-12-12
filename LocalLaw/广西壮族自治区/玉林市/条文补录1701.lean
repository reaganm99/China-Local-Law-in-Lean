import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十一条（节选）　市、县、乡镇人民政府及其有关职能部门应当加强九洲江流域水质保护的宣传教育，
加强工作
-/
def check_5958eb69a7e1_11 : Rule := ⟨"市、县、乡镇人民政府及其有关职能部门", .strengthen, "九洲江流域水质保护的宣传教育"⟩
theorem rule_5958eb69a7e1_11 (e : Evidence) :
    review check_5958eb69a7e1_11 e = .missing ↔ gap check_5958eb69a7e1_11 e :=
  gap_iff check_5958eb69a7e1_11 e
example : tests check_5958eb69a7e1_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第四条（节选）　市、县（市、区）人民政府及其有关部门应当加强用地、用林要素保障力度，
加强工作
-/
def check_5098b20a3cfb_4 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "用地、用林要素保障力度"⟩
theorem rule_5098b20a3cfb_4 (e : Evidence) :
    review check_5098b20a3cfb_4 e = .missing ↔ gap check_5098b20a3cfb_4 e :=
  gap_iff check_5098b20a3cfb_4 e
example : tests check_5098b20a3cfb_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当加强诚信政府、诚信社会体系建设，
加强工作
-/
def check_5098b20a3cfb_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "诚信政府、诚信社会体系建设"⟩
theorem rule_5098b20a3cfb_16 (e : Evidence) :
    review check_5098b20a3cfb_16 e = .missing ↔ gap check_5098b20a3cfb_16 e :=
  gap_iff check_5098b20a3cfb_16 e
example : tests check_5098b20a3cfb_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织生态环境、水利、农业农村、自然资源等主管部门建立南流江流域水环境保护信息共享机制。
组织活动
-/
def check_1a77aa2fed82_11 : Rule := ⟨"市、县（市、区）人民政府", .organize, "生态环境、水利、农业农村、自然资源等主管部门建立南流江流域水环境保护信息共享机制"⟩
theorem rule_1a77aa2fed82_11 (e : Evidence) :
    review check_1a77aa2fed82_11 e = .missing ↔ gap check_1a77aa2fed82_11 e :=
  gap_iff check_1a77aa2fed82_11 e
example : tests check_1a77aa2fed82_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对文化和旅游融合发展工作的组织领导，
加强工作
-/
def check_7fd1e2458ee1_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对文化和旅游融合发展工作的组织领导"⟩
theorem rule_7fd1e2458ee1_4 (e : Evidence) :
    review check_7fd1e2458ee1_4 e = .missing ↔ gap check_7fd1e2458ee1_4 e :=
  gap_iff check_7fd1e2458ee1_4 e
example : tests check_7fd1e2458ee1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强对历史名人资源的系统性挖掘、整理与利用，
加强工作
-/
def check_7fd1e2458ee1_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对历史名人资源的系统性挖掘、整理与利用"⟩
theorem rule_7fd1e2458ee1_14 (e : Evidence) :
    review check_7fd1e2458ee1_14 e = .missing ↔ gap check_7fd1e2458ee1_14 e :=
  gap_iff check_7fd1e2458ee1_14 e
example : tests check_7fd1e2458ee1_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第八条（节选）　市人民代表大会及其常务委员会应当加强立法工作的组织协调，
加强工作
-/
def check_ff8c0b74d175_8 : Rule := ⟨"市人民代表大会及其常务委员会", .strengthen, "立法工作的组织协调"⟩
theorem rule_ff8c0b74d175_8 (e : Evidence) :
    review check_ff8c0b74d175_8 e = .missing ↔ gap check_ff8c0b74d175_8 e :=
  gap_iff check_ff8c0b74d175_8 e
example : tests check_ff8c0b74d175_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第二十六条（节选）　绩效管理工作机构、绩效管理考评单位应当加强对绩效责任单位整改情况的跟踪督促，
加强工作
-/
def check_9e157b928472_26 : Rule := ⟨"绩效管理工作机构、绩效管理考评单位", .strengthen, "对绩效责任单位整改情况的跟踪督促"⟩
theorem rule_9e157b928472_26 (e : Evidence) :
    review check_9e157b928472_26 e = .missing ↔ gap check_9e157b928472_26 e :=
  gap_iff check_9e157b928472_26 e
example : tests check_9e157b928472_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第十八条（节选）　市水行政主管部门应当组织编制苏烟水库用水调配方案，
组织活动
-/
def check_f9cf6eaa915d_18 : Rule := ⟨"市水行政主管部门", .organize, "编制苏烟水库用水调配方案"⟩
theorem rule_f9cf6eaa915d_18 (e : Evidence) :
    review check_f9cf6eaa915d_18 e = .missing ↔ gap check_f9cf6eaa915d_18 e :=
  gap_iff check_f9cf6eaa915d_18 e
example : tests check_f9cf6eaa915d_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
