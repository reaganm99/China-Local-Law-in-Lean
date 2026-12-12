import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第四十八条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_ddab9aed31ca_48 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_ddab9aed31ca_48 (e : Evidence) :
    review check_ddab9aed31ca_48 e = .met ↔ fulfilled check_ddab9aed31ca_48 e :=
  met_iff check_ddab9aed31ca_48 e
example : tests check_ddab9aed31ca_48 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第十三条（节选）　举行大型户外活动的单位应当按照规定设置垃圾收集容器和临时公共厕所。
行动与明示依据核对
-/
def check_58291c31fa99_13 : Rule := ⟨"举行大型户外活动的单位", .reference, "按照规定", "设置垃圾收集容器和临时公共厕所"⟩
theorem rule_58291c31fa99_13 (e : Evidence) :
    review check_58291c31fa99_13 e = .met ↔ fulfilled check_58291c31fa99_13 e :=
  met_iff check_58291c31fa99_13 e
example : tests check_58291c31fa99_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第二十一条（节选）　环境卫生责任人应当按照要求履行职责。
行动与明示依据核对
-/
def check_58291c31fa99_21 : Rule := ⟨"环境卫生责任人", .reference, "按照要求", "履行职责"⟩
theorem rule_58291c31fa99_21 (e : Evidence) :
    review check_58291c31fa99_21 e = .met ↔ fulfilled check_58291c31fa99_21 e :=
  met_iff check_58291c31fa99_21 e
example : tests check_58291c31fa99_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当依法提出饮用水水源保护区划定方案，
行动合法性核对
-/
def check_4454751c6179_46 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "提出饮用水水源保护区划定方案"⟩
theorem rule_4454751c6179_46 (e : Evidence) :
    review check_4454751c6179_46 e = .met ↔ fulfilled check_4454751c6179_46 e :=
  met_iff check_4454751c6179_46 e
example : tests check_4454751c6179_46 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十四条（节选）　气象灾害预警信号有效期间，不同类别的重点单位应当按照国家和本省规定的标准规范、防御指南，
行动与明示依据核对
-/
def check_bfac67d6177d_14 : Rule := ⟨"气象灾害预警信号有效期间，不同类别的重点单位", .reference, "按照国家和本省规定的标准", "规范、防御指南"⟩
theorem rule_bfac67d6177d_14 (e : Evidence) :
    review check_bfac67d6177d_14 e = .met ↔ fulfilled check_bfac67d6177d_14 e :=
  met_iff check_bfac67d6177d_14 e
example : tests check_bfac67d6177d_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
