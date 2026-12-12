import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当严格执行全国统一的市场准入负面清单制度，
办理程度核对
-/
def check_6712f5221ae7_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .quality, "严格", "执行全国统一的市场准入负面清单制度"⟩
theorem rule_6712f5221ae7_6 (e : Evidence) :
    review check_6712f5221ae7_6 e = .met ↔ fulfilled check_6712f5221ae7_6 e :=
  met_iff check_6712f5221ae7_6 e
example : tests check_6712f5221ae7_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第三十七条（节选）　市、县（市、区）人民政府人力资源和社会保障部门应当依法保障破产企业职工的合法权益，
行动合法性核对
-/
def check_6712f5221ae7_37 : Rule := ⟨"市、县（市、区）人民政府人力资源和社会保障部门", .lawful, "依法", "保障破产企业职工的合法权益"⟩
theorem rule_6712f5221ae7_37 (e : Evidence) :
    review check_6712f5221ae7_37 e = .met ↔ fulfilled check_6712f5221ae7_37 e :=
  met_iff check_6712f5221ae7_37 e
example : tests check_6712f5221ae7_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第二十二条（节选）　助餐服务应当优先保障高龄、失能、独居、空巢、重残等老年人的需要。
行动优先性核对
-/
def check_f491f052fffd_22 : Rule := ⟨"助餐服务", .priority, "优先", "保障高龄、失能、独居、空巢、重残等老年人的需要"⟩
theorem rule_f491f052fffd_22 (e : Evidence) :
    review check_f491f052fffd_22 e = .met ↔ fulfilled check_f491f052fffd_22 e :=
  met_iff check_f491f052fffd_22 e
example : tests check_f491f052fffd_22 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十条（节选）　本市新建区域应当全面落实海绵城市建设指标要求和内容；
办理程度核对
-/
def check_05738ec084b0_10 : Rule := ⟨"本市新建区域", .quality, "全面", "落实海绵城市建设指标要求和内容"⟩
theorem rule_05738ec084b0_10 (e : Evidence) :
    review check_05738ec084b0_10 e = .met ↔ fulfilled check_05738ec084b0_10 e :=
  met_iff check_05738ec084b0_10 e
example : tests check_05738ec084b0_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第三十一条（节选）　船用燃气加气站应当严格遵守安全管理规范。
办理程度核对
-/
def check_bffdb70d1a41_31 : Rule := ⟨"船用燃气加气站", .quality, "严格", "遵守安全管理规范"⟩
theorem rule_bffdb70d1a41_31 (e : Evidence) :
    review check_bffdb70d1a41_31 e = .met ↔ fulfilled check_bffdb70d1a41_31 e :=
  met_iff check_bffdb70d1a41_31 e
example : tests check_bffdb70d1a41_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
