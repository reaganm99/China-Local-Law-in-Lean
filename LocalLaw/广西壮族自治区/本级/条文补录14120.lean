import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十九条（节选）　生产经营单位的安全生产管理机构和安全生产管理人员应当依法履行职责，
行动合法性核对
-/
def check_5a84430c13b4_19 : Rule := ⟨"生产经营单位的安全生产管理机构和安全生产管理人员", .lawful, "依法", "履行职责"⟩
theorem rule_5a84430c13b4_19 (e : Evidence) :
    review check_5a84430c13b4_19 e = .met ↔ fulfilled check_5a84430c13b4_19 e :=
  met_iff check_5a84430c13b4_19 e
example : tests check_5a84430c13b4_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十三条（节选）　巴马盘阳河流域产业发展，应当充分考虑本地区生态环境承载能力，
办理程度核对
-/
def check_43f787d9297f_53 : Rule := ⟨"巴马盘阳河流域产业发展，", .quality, "充分", "考虑本地区生态环境承载能力"⟩
theorem rule_43f787d9297f_53 (e : Evidence) :
    review check_43f787d9297f_53 e = .met ↔ fulfilled check_43f787d9297f_53 e :=
  met_iff check_43f787d9297f_53 e
example : tests check_43f787d9297f_53 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三条（节选）　港口建设与发展应当依法保护和合理利用港口资源，
行动合法性核对
-/
def check_e68db408a5d3_3 : Rule := ⟨"港口建设与发展", .lawful, "依法", "保护和合理利用港口资源"⟩
theorem rule_e68db408a5d3_3 (e : Evidence) :
    review check_e68db408a5d3_3 e = .met ↔ fulfilled check_e68db408a5d3_3 e :=
  met_iff check_e68db408a5d3_3 e
example : tests check_e68db408a5d3_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
