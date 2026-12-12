import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第十九条（节选）　建设工程施工现场应当按照规定设置硬质围挡、施工标志牌和警示标志；
行动与明示依据核对
-/
def check_37343e54f7f2_19 : Rule := ⟨"建设工程施工现场", .reference, "按照规定", "设置硬质围挡、施工标志牌和警示标志"⟩
theorem rule_37343e54f7f2_19 (e : Evidence) :
    review check_37343e54f7f2_19 e = .met ↔ fulfilled check_37343e54f7f2_19 e :=
  met_iff check_37343e54f7f2_19 e
example : tests check_37343e54f7f2_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十一条（节选）　排水规划范围内的公共排水设施建设项目以及需要与公共排水设施相连接的新建、改建、扩建工程，自然资源和规划部门在依法核发建设用地规划许可证时，应当按照管理权限征求排水主管部门和水利部门的意见。
行动与明示依据核对
-/
def check_667813961dc9_11 : Rule := ⟨"排水规划范围内的公共排水设施建设项目以及需要与公共排水设施相连接的新建、改建、扩建工程，自然资源和规划部门在依法核发建设用地规划许可证时，", .reference, "按照管理权限", "征求排水主管部门和水利部门的意见"⟩
theorem rule_667813961dc9_11 (e : Evidence) :
    review check_667813961dc9_11 e = .met ↔ fulfilled check_667813961dc9_11 e :=
  met_iff check_667813961dc9_11 e
example : tests check_667813961dc9_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第二十二条（节选）　取得河道采砂许可证的采砂人应当依法缴纳矿业权出让收益。
行动合法性核对
-/
def check_2438e3e147ed_22 : Rule := ⟨"取得河道采砂许可证的采砂人", .lawful, "依法", "缴纳矿业权出让收益"⟩
theorem rule_2438e3e147ed_22 (e : Evidence) :
    review check_2438e3e147ed_22 e = .met ↔ fulfilled check_2438e3e147ed_22 e :=
  met_iff check_2438e3e147ed_22 e
example : tests check_2438e3e147ed_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
