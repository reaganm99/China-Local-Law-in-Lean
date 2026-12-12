import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第二十二条（节选）　文物行政主管部门应当组织从事考古勘探的单位在工程范围内地块进行考古调查、勘探。
组织活动
-/
def check_43395950b01d_22 : Rule := ⟨"文物行政主管部门", .organize, "从事考古勘探的单位在工程范围内地块进行考古调查、勘探"⟩
theorem rule_43395950b01d_22 (e : Evidence) :
    review check_43395950b01d_22 e = .missing ↔ gap check_43395950b01d_22 e :=
  gap_iff check_43395950b01d_22 e
example : tests check_43395950b01d_22 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第七条（节选）　市、县（市）区人民政府和有关部门应当组织开展文旅宣传、普及保护知识、增加公益体验等活动，
组织开展活动
-/
def check_645ab9e87136_7 : Rule := ⟨"市、县（市）区人民政府和有关部门", .organizeConduct, "文旅宣传、普及保护知识、增加公益体验等活动"⟩
theorem rule_645ab9e87136_7 (e : Evidence) :
    review check_645ab9e87136_7 e = .missing ↔ gap check_645ab9e87136_7 e :=
  gap_iff check_645ab9e87136_7 e
example : tests check_645ab9e87136_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十二条（节选）　市、县（市、区）旅游主管部门应当加强旅游业诚信体系建设，
加强工作
-/
def check_a1555adecda5_22 : Rule := ⟨"市、县（市、区）旅游主管部门", .strengthen, "旅游业诚信体系建设"⟩
theorem rule_a1555adecda5_22 (e : Evidence) :
    review check_a1555adecda5_22 e = .missing ↔ gap check_a1555adecda5_22 e :=
  gap_iff check_a1555adecda5_22 e
example : tests check_a1555adecda5_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第九条（节选）　市、县（市、区）人民政府应当实施国家的市场准入负面清单制度，
实施事项
-/
def check_ff4d8589746a_9 : Rule := ⟨"市、县（市、区）人民政府", .implement, "国家的市场准入负面清单制度"⟩
theorem rule_ff4d8589746a_9 (e : Evidence) :
    review check_ff4d8589746a_9 e = .missing ↔ gap check_ff4d8589746a_9 e :=
  gap_iff check_ff4d8589746a_9 e
example : tests check_ff4d8589746a_9 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第十九条（节选）　市、县（市、区）人民政府应当开展民营经济组织管理者的培训工作，
开展活动
-/
def check_ff4d8589746a_19 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "民营经济组织管理者的培训工作"⟩
theorem rule_ff4d8589746a_19 (e : Evidence) :
    review check_ff4d8589746a_19 e = .missing ↔ gap check_ff4d8589746a_19 e :=
  gap_iff check_ff4d8589746a_19 e
example : tests check_ff4d8589746a_19 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第四条（节选）　市、水源所在地的县级人民政府应当加强本行政区域内水源保护工作的统一领导，
加强工作
-/
def check_474d8c5b5e06_4 : Rule := ⟨"市、水源所在地的县级人民政府", .strengthen, "本行政区域内水源保护工作的统一领导"⟩
theorem rule_474d8c5b5e06_4 (e : Evidence) :
    review check_474d8c5b5e06_4 e = .missing ↔ gap check_474d8c5b5e06_4 e :=
  gap_iff check_474d8c5b5e06_4 e
example : tests check_474d8c5b5e06_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
