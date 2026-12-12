import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第八条（节选）　市和县（市、区）人民政府应当加强对本市涉侨世界文化遗产，
加强工作
-/
def check_145441482432_8 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对本市涉侨世界文化遗产"⟩
theorem rule_145441482432_8 (e : Evidence) :
    review check_145441482432_8 e = .missing ↔ gap check_145441482432_8 e :=
  gap_iff check_145441482432_8 e
example : tests check_145441482432_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第九条（节选）　宣传、文化、侨务等主管部门应当加强华侨华人文化资源发掘与利用，
加强工作
-/
def check_145441482432_9 : Rule := ⟨"宣传、文化、侨务等主管部门", .strengthen, "华侨华人文化资源发掘与利用"⟩
theorem rule_145441482432_9 (e : Evidence) :
    review check_145441482432_9 e = .missing ↔ gap check_145441482432_9 e :=
  gap_iff check_145441482432_9 e
example : tests check_145441482432_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十七条（节选）　县（市、区）人民政府应当组织建立居家社区养老服务指导中心，
组织活动
-/
def check_84d14424f208_17 : Rule := ⟨"县（市、区）人民政府", .organize, "建立居家社区养老服务指导中心"⟩
theorem rule_84d14424f208_17 (e : Evidence) :
    review check_84d14424f208_17 e = .missing ↔ gap check_84d14424f208_17 e :=
  gap_iff check_84d14424f208_17 e
example : tests check_84d14424f208_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第二十七条（节选）　产地范围内农业农村主管部门应当加强对农药、化肥等投入品使用的监督管理；
加强工作
-/
def check_ff05701a1763_27 : Rule := ⟨"产地范围内农业农村主管部门", .strengthen, "对农药、化肥等投入品使用的监督管理"⟩
theorem rule_ff05701a1763_27 (e : Evidence) :
    review check_ff05701a1763_27 e = .missing ↔ gap check_ff05701a1763_27 e :=
  gap_iff check_ff05701a1763_27 e
example : tests check_ff05701a1763_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第二十八条（节选）　产地范围内生态环境、城市管理和综合执法等主管部门应当加强日常监测和巡查，
加强工作
-/
def check_ff05701a1763_28 : Rule := ⟨"产地范围内生态环境、城市管理和综合执法等主管部门", .strengthen, "日常监测和巡查"⟩
theorem rule_ff05701a1763_28 (e : Evidence) :
    review check_ff05701a1763_28 e = .missing ↔ gap check_ff05701a1763_28 e :=
  gap_iff check_ff05701a1763_28 e
example : tests check_ff05701a1763_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十七条（节选）　市人民政府、沿海城市的各级人民政府应当组织气象、水利、自然资源、农业农村、海事等部门制定近海台风应急预案和海上台风应急预案，
组织活动
-/
def check_253c90111840_17 : Rule := ⟨"市人民政府、沿海城市的各级人民政府", .organize, "气象、水利、自然资源、农业农村、海事等部门制定近海台风应急预案和海上台风应急预案"⟩
theorem rule_253c90111840_17 (e : Evidence) :
    review check_253c90111840_17 e = .missing ↔ gap check_253c90111840_17 e :=
  gap_iff check_253c90111840_17 e
example : tests check_253c90111840_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十条（节选）　市、县（市、区）人民政府应当组织气象主管机构和应急管理等部门建立和完善临灾预警信息的呼叫和响应机制，
组织活动
-/
def check_253c90111840_30 : Rule := ⟨"市、县（市、区）人民政府", .organize, "气象主管机构和应急管理等部门建立和完善临灾预警信息的呼叫和响应机制"⟩
theorem rule_253c90111840_30 (e : Evidence) :
    review check_253c90111840_30 e = .missing ↔ gap check_253c90111840_30 e :=
  gap_iff check_253c90111840_30 e
example : tests check_253c90111840_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
