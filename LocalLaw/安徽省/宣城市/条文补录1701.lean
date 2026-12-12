import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强交通、环保等基础设施和公共服务设施建设，
加强工作
-/
def check_ceaa559ef4f6_10 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "交通、环保等基础设施和公共服务设施建设"⟩
theorem rule_ceaa559ef4f6_10 (e : Evidence) :
    review check_ceaa559ef4f6_10 e = .missing ↔ gap check_ceaa559ef4f6_10 e :=
  gap_iff check_ceaa559ef4f6_10 e
example : tests check_ceaa559ef4f6_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第五条（节选）　市、县（市、区）人民政府及其有关部门应当加强电梯安全知识和有关法律法规的宣传，
加强工作
-/
def check_4bb4480c8135_5 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "电梯安全知识和有关法律法规的宣传"⟩
theorem rule_4bb4480c8135_5 (e : Evidence) :
    review check_4bb4480c8135_5 e = .missing ↔ gap check_4bb4480c8135_5 e :=
  gap_iff check_4bb4480c8135_5 e
example : tests check_4bb4480c8135_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
