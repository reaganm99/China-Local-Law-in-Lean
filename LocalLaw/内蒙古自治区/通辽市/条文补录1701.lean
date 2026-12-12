import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第四条（节选）　市、旗县级人民政府应当加强住宅小区公共休闲场地用电安全管理工作统筹领导，
加强工作
-/
def check_e446fce4b36b_4 : Rule := ⟨"市、旗县级人民政府", .strengthen, "住宅小区公共休闲场地用电安全管理工作统筹领导"⟩
theorem rule_e446fce4b36b_4 (e : Evidence) :
    review check_e446fce4b36b_4 e = .missing ↔ gap check_e446fce4b36b_4 e :=
  gap_iff check_e446fce4b36b_4 e
example : tests check_e446fce4b36b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第七条（节选）　市、旗县级人民政府应当实施行政领导防沙治沙任期目标责任考核奖惩制度，
实施事项
-/
def check_9fc27101db85_7 : Rule := ⟨"市、旗县级人民政府", .implement, "行政领导防沙治沙任期目标责任考核奖惩制度"⟩
theorem rule_9fc27101db85_7 (e : Evidence) :
    review check_9fc27101db85_7 e = .missing ↔ gap check_9fc27101db85_7 e :=
  gap_iff check_9fc27101db85_7 e
example : tests check_9fc27101db85_7 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第五条（节选）　市、旗两级人民政府应当加强对保护区工作的领导，
加强工作
-/
def check_8b0ce4593f62_5 : Rule := ⟨"市、旗两级人民政府", .strengthen, "对保护区工作的领导"⟩
theorem rule_8b0ce4593f62_5 (e : Evidence) :
    review check_8b0ce4593f62_5 e = .missing ↔ gap check_8b0ce4593f62_5 e :=
  gap_iff check_8b0ce4593f62_5 e
example : tests check_8b0ce4593f62_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第七条（节选）　市、旗县级人民政府农牧主管部门应当加强肉牛改良服务队伍建设，
加强工作
-/
def check_0c2dd2b2e6f6_7 : Rule := ⟨"市、旗县级人民政府农牧主管部门", .strengthen, "肉牛改良服务队伍建设"⟩
theorem rule_0c2dd2b2e6f6_7 (e : Evidence) :
    review check_0c2dd2b2e6f6_7 e = .missing ↔ gap check_0c2dd2b2e6f6_7 e :=
  gap_iff check_0c2dd2b2e6f6_7 e
example : tests check_0c2dd2b2e6f6_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
