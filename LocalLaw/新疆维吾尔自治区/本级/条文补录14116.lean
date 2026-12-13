import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第六条（节选）　各级人民政府及有关部门应当充分利用各类媒体和其他有效宣传方式，
办理程度核对
-/
def check_45f2a7fda67e_6 : Rule := ⟨"各级人民政府及有关部门", .quality, "充分", "利用各类媒体和其他有效宣传方式"⟩
theorem rule_45f2a7fda67e_6 (e : Evidence) :
    review check_45f2a7fda67e_6 e = .met ↔ fulfilled check_45f2a7fda67e_6 e :=
  met_iff check_45f2a7fda67e_6 e
example : tests check_45f2a7fda67e_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十八条（节选）　建设行政执法人员进行执法监督、检查，应当严格遵守行政处罚法和有关法律、法规，
办理程度核对
-/
def check_3ed6fe051900_38 : Rule := ⟨"建设行政执法人员进行执法监督、检查，", .quality, "严格", "遵守行政处罚法和有关法律、法规"⟩
theorem rule_3ed6fe051900_38 (e : Evidence) :
    review check_3ed6fe051900_38 e = .met ↔ fulfilled check_3ed6fe051900_38 e :=
  met_iff check_3ed6fe051900_38 e
example : tests check_3ed6fe051900_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十五条（节选）　在湿地范围内依法从事旅游、种植、畜牧、水产养殖、航运等利用活动，应当充分考虑湿地资源承载能力，
办理程度核对
-/
def check_a8a0ffc29d56_25 : Rule := ⟨"在湿地范围内依法从事旅游、种植、畜牧、水产养殖、航运等利用活动，", .quality, "充分", "考虑湿地资源承载能力"⟩
theorem rule_a8a0ffc29d56_25 (e : Evidence) :
    review check_a8a0ffc29d56_25 e = .met ↔ fulfilled check_a8a0ffc29d56_25 e :=
  met_iff check_a8a0ffc29d56_25 e
example : tests check_a8a0ffc29d56_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第七条（节选）　统计机构和统计人员应当认真履行统计法律、法规规定的职责，
办理程度核对
-/
def check_411e0661be46_7 : Rule := ⟨"统计机构和统计人员", .quality, "认真", "履行统计法律、法规规定的职责"⟩
theorem rule_411e0661be46_7 (e : Evidence) :
    review check_411e0661be46_7 e = .met ↔ fulfilled check_411e0661be46_7 e :=
  met_iff check_411e0661be46_7 e
example : tests check_411e0661be46_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十八条（节选）　县级以上人民政府应当依法建立健全社会保险、社会救助、社会福利等社会保障制度，
行动合法性核对
-/
def check_5483536fd485_18 : Rule := ⟨"县级以上人民政府", .lawful, "依法", "建立健全社会保险、社会救助、社会福利等社会保障制度"⟩
theorem rule_5483536fd485_18 (e : Evidence) :
    review check_5483536fd485_18 e = .met ↔ fulfilled check_5483536fd485_18 e :=
  met_iff check_5483536fd485_18 e
example : tests check_5483536fd485_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
