import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强优化营商环境工作的组织领导，
加强工作
-/
def check_04431e27f7f3_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "优化营商环境工作的组织领导"⟩
theorem rule_04431e27f7f3_4 (e : Evidence) :
    review check_04431e27f7f3_4 e = .missing ↔ gap check_04431e27f7f3_4 e :=
  gap_iff check_04431e27f7f3_4 e
example : tests check_04431e27f7f3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门应当加强优化营商环境的法律、法规、规章和政策措施的宣传，
加强工作
-/
def check_04431e27f7f3_7 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "优化营商环境的法律、法规、规章和政策措施的宣传"⟩
theorem rule_04431e27f7f3_7 (e : Evidence) :
    review check_04431e27f7f3_7 e = .missing ↔ gap check_04431e27f7f3_7 e :=
  gap_iff check_04431e27f7f3_7 e
example : tests check_04431e27f7f3_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加强对科技创新工作的组织协调，
加强工作
-/
def check_04431e27f7f3_17 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对科技创新工作的组织协调"⟩
theorem rule_04431e27f7f3_17 (e : Evidence) :
    review check_04431e27f7f3_17 e = .missing ↔ gap check_04431e27f7f3_17 e :=
  gap_iff check_04431e27f7f3_17 e
example : tests check_04431e27f7f3_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第三十三条（节选）　司法行政部门应当加强公共法律服务体系建设，
加强工作
-/
def check_04431e27f7f3_33 : Rule := ⟨"司法行政部门", .strengthen, "公共法律服务体系建设"⟩
theorem rule_04431e27f7f3_33 (e : Evidence) :
    review check_04431e27f7f3_33 e = .missing ↔ gap check_04431e27f7f3_33 e :=
  gap_iff check_04431e27f7f3_33 e
example : tests check_04431e27f7f3_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
