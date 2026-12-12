import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十八条（节选）　建设单位自取得建设用地使用权之日起6个月内，工程建设项目不能开工建设的，应当按城市绿化行政主管部门要求对建设用地进行临时绿化。
行动与明示依据核对
-/
def check_aa8f62a46f6d_18 : Rule := ⟨"建设单位自取得建设用地使用权之日起6个月内，工程建设项目不能开工建设的，", .reference, "按城市绿化行政主管部门要求", "对建设用地进行临时绿化"⟩
theorem rule_aa8f62a46f6d_18 (e : Evidence) :
    review check_aa8f62a46f6d_18 e = .met ↔ fulfilled check_aa8f62a46f6d_18 e :=
  met_iff check_aa8f62a46f6d_18 e
example : tests check_aa8f62a46f6d_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文节选
第五条（节选）　市、县级人民政府应当积极采取措施，
办理程度核对
-/
def check_c1b8c3268ce2_5 : Rule := ⟨"市、县级人民政府", .quality, "积极", "采取措施"⟩
theorem rule_c1b8c3268ce2_5 (e : Evidence) :
    review check_c1b8c3268ce2_5 e = .met ↔ fulfilled check_c1b8c3268ce2_5 e :=
  met_iff check_c1b8c3268ce2_5 e
example : tests check_c1b8c3268ce2_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
