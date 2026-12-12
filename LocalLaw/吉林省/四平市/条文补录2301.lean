import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第六条（节选）　司法机关、行政执法机关、行政复议机关、仲裁机构等应当公平公正办案，防止因案件办理不公引发新的矛盾纠纷，并对一定时期内重点领域、重点类型案件进行分析研判，
并列行为核对
-/
def check_61c55e089472_6 : Rule := ⟨"司法机关、行政执法机关、行政复议机关、仲裁机构等", "公平公正办案，防止因案件办理不公引发新的矛盾纠纷", .none, "对一定时期内重点领域、重点类型案件进行分析研判"⟩
theorem rule_61c55e089472_6 (e : Evidence) :
    review check_61c55e089472_6 e = .met ↔ fulfilled check_61c55e089472_6 e :=
  met_iff check_61c55e089472_6 e
example : tests check_61c55e089472_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第八条（节选）　市、县（市）区应当明确黑土地保护工作任务和工作时限，主动接受省人民政府黑土地保护责任落实情况考核，并加强考核评价结果运用，
并列行为核对
-/
def check_fb7463be5e37_8 : Rule := ⟨"市、县（市）区", "明确黑土地保护工作任务和工作时限，主动接受省人民政府黑土地保护责任落实情况考核", .none, "加强考核评价结果运用"⟩
theorem rule_fb7463be5e37_8 (e : Evidence) :
    review check_fb7463be5e37_8 e = .met ↔ fulfilled check_fb7463be5e37_8 e :=
  met_iff check_fb7463be5e37_8 e
example : tests check_fb7463be5e37_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
