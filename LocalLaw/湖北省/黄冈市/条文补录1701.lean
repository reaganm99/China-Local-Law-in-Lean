import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对住宅小区物业服务和管理工作的领导，
加强工作
-/
def check_f1658a0f6288_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对住宅小区物业服务和管理工作的领导"⟩
theorem rule_f1658a0f6288_4 (e : Evidence) :
    review check_f1658a0f6288_4 e = .missing ↔ gap check_f1658a0f6288_4 e :=
  gap_iff check_f1658a0f6288_4 e
example : tests check_f1658a0f6288_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强对古树名木保护工作的组织领导，
加强工作
-/
def check_0a9fe1ffa936_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对古树名木保护工作的组织领导"⟩
theorem rule_0a9fe1ffa936_6 (e : Evidence) :
    review check_0a9fe1ffa936_6 e = .missing ↔ gap check_0a9fe1ffa936_6 e :=
  gap_iff check_0a9fe1ffa936_6 e
example : tests check_0a9fe1ffa936_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第十六条（节选）　市、县（市）人民政府应当加强城市公共交通智能化建设，
加强工作
-/
def check_828faf43a59b_16 : Rule := ⟨"市、县（市）人民政府", .strengthen, "城市公共交通智能化建设"⟩
theorem rule_828faf43a59b_16 (e : Evidence) :
    review check_828faf43a59b_16 e = .missing ↔ gap check_828faf43a59b_16 e :=
  gap_iff check_828faf43a59b_16 e
example : tests check_828faf43a59b_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第二十一条（节选）　涉库的县、乡（镇）人民政府应当加强农村生活污水无害化处理设施建设，
加强工作
-/
def check_4d5783b3d225_21 : Rule := ⟨"涉库的县、乡（镇）人民政府", .strengthen, "农村生活污水无害化处理设施建设"⟩
theorem rule_4d5783b3d225_21 (e : Evidence) :
    review check_4d5783b3d225_21 e = .missing ↔ gap check_4d5783b3d225_21 e :=
  gap_iff check_4d5783b3d225_21 e
example : tests check_4d5783b3d225_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
