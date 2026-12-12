import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十三条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_8c9aadab148a_43 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_8c9aadab148a_43 (e : Evidence) :
    review check_8c9aadab148a_43 e = .unmet ↔ deficient check_8c9aadab148a_43 e :=
  gap_iff check_8c9aadab148a_43 e
example : tests check_8c9aadab148a_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第四十九条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_7984eee300de_49 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_7984eee300de_49 (e : Evidence) :
    review check_7984eee300de_49 e = .unmet ↔ deficient check_7984eee300de_49 e :=
  gap_iff check_7984eee300de_49 e
example : tests check_7984eee300de_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十四条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_7984eee300de_54 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_7984eee300de_54 (e : Evidence) :
    review check_7984eee300de_54 e = .unmet ↔ deficient check_7984eee300de_54 e :=
  gap_iff check_7984eee300de_54 e
example : tests check_7984eee300de_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第八条（节选）　温泉康养产业发展规划应当包括发展目标、产业导向、重点领域、扶持政策等内容，
明确事项核对
-/
def check_f3026c79a05e_8 : Rule := ⟨"温泉康养产业发展规划", .specify, none, "包括", "发展目标、产业导向、重点领域、扶持政策等内容", []⟩
theorem rule_f3026c79a05e_8 (e : Evidence) :
    review check_f3026c79a05e_8 e = .unmet ↔ deficient check_f3026c79a05e_8 e :=
  gap_iff check_f3026c79a05e_8 e
example : tests check_f3026c79a05e_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第八条（节选）　市、县（市、区）人民政府卫生健康主管部门编制的医疗卫生机构设置规划应当包含社区医疗卫生机构的设置，
明确事项核对
-/
def check_84180c84804b_8 : Rule := ⟨"市、县（市、区）人民政府卫生健康主管部门编制的医疗卫生机构设置规划", .specify, none, "包含", "社区医疗卫生机构的设置", []⟩
theorem rule_84180c84804b_8 (e : Evidence) :
    review check_84180c84804b_8 e = .unmet ↔ deficient check_84180c84804b_8 e :=
  gap_iff check_84180c84804b_8 e
example : tests check_84180c84804b_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第十条（节选）　湿地公园保护规划应当明确保护的目标任务、总体布局、保护重点和保护措施等内容。
明确事项核对
-/
def check_f2c6e0804ee0_10 : Rule := ⟨"湿地公园保护规划", .specify, none, "明确", "保护的目标任务、总体布局、保护重点和保护措施等内容", []⟩
theorem rule_f2c6e0804ee0_10 (e : Evidence) :
    review check_f2c6e0804ee0_10 e = .unmet ↔ deficient check_f2c6e0804ee0_10 e :=
  gap_iff check_f2c6e0804ee0_10 e
example : tests check_f2c6e0804ee0_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
