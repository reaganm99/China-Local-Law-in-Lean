import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十六条（节选）　会计师事务所、资产评估机构、税务师事务所、代理记账机构等机构（以下统称中介机构）及其从业人员，应当依法履行审计鉴证、资产评估、税收服务、会计服务等职责，
行动合法性核对
-/
def check_4f7a9ca15ba2_16 : Rule := ⟨"会计师事务所、资产评估机构、税务师事务所、代理记账机构等机构（以下统称中介机构）及其从业人员，", .lawful, "依法", "履行审计鉴证、资产评估、税收服务、会计服务等职责"⟩
theorem rule_4f7a9ca15ba2_16 (e : Evidence) :
    review check_4f7a9ca15ba2_16 e = .met ↔ fulfilled check_4f7a9ca15ba2_16 e :=
  met_iff check_4f7a9ca15ba2_16 e
example : tests check_4f7a9ca15ba2_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第二十七条（节选）　地方各级人民政府、有关部门编制国土空间规划和相关规划，应当充分考虑广播电视发射台（站）、雷达等电磁辐射设施产生的电磁辐射对周围环境的影响，
办理程度核对
-/
def check_b2882868ba6d_27 : Rule := ⟨"地方各级人民政府、有关部门编制国土空间规划和相关规划，", .quality, "充分", "考虑广播电视发射台（站）、雷达等电磁辐射设施产生的电磁辐射对周围环境的影响"⟩
theorem rule_b2882868ba6d_27 (e : Evidence) :
    review check_b2882868ba6d_27 e = .met ↔ fulfilled check_b2882868ba6d_27 e :=
  met_iff check_b2882868ba6d_27 e
example : tests check_b2882868ba6d_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
