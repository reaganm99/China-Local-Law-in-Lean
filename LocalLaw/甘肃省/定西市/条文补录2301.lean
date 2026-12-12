import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第十一条（节选）　在汪氏家族墓地保护范围和建设控制地带内发现文物，应当保护现场，并立即报告漳县文物行政主管部门。
并列时效核对
-/
def check_cc4364dfccc8_11 : Rule := ⟨"在汪氏家族墓地保护范围和建设控制地带内发现文物，", "保护现场", .timing "立即", "报告漳县文物行政主管部门"⟩
theorem rule_cc4364dfccc8_11 (e : Evidence) :
    review check_cc4364dfccc8_11 e = .met ↔ fulfilled check_cc4364dfccc8_11 e :=
  met_iff check_cc4364dfccc8_11 e
example : tests check_cc4364dfccc8_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第十五条（节选）　漳县应急管理、气象、自然资源、水务等部门应当将汪氏家族墓地作为气象灾害、地质灾害防护重点，实施气象、地质灾害险情动态监测，预防暴雨、洪水、山体滑坡、泥石流等可能危及汪氏家族墓地安全的气象、地质灾害并采取治理措施。
并列行为核对
-/
def check_cc4364dfccc8_15 : Rule := ⟨"漳县应急管理、气象、自然资源、水务等部门", "将汪氏家族墓地作为气象灾害、地质灾害防护重点，实施气象、地质灾害险情动态监测，预防暴雨、洪水、山体滑坡、泥石流等可能危及汪氏家族墓地安全的气象、地质灾害", .none, "采取治理措施"⟩
theorem rule_cc4364dfccc8_15 (e : Evidence) :
    review check_cc4364dfccc8_15 e = .met ↔ fulfilled check_cc4364dfccc8_15 e :=
  met_iff check_cc4364dfccc8_15 e
example : tests check_cc4364dfccc8_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第十四条（节选）　供热期开始前，供热经营企业应当对供热设施充水试压，并确定试压时间，
并列行为核对
-/
def check_f61ebcd47d51_14 : Rule := ⟨"供热期开始前，供热经营企业", "对供热设施充水试压", .none, "确定试压时间"⟩
theorem rule_f61ebcd47d51_14 (e : Evidence) :
    review check_f61ebcd47d51_14 e = .met ↔ fulfilled check_f61ebcd47d51_14 e :=
  met_iff check_f61ebcd47d51_14 e
example : tests check_f61ebcd47d51_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
