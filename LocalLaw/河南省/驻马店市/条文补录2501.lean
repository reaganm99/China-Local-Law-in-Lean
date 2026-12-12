import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第十八条（节选）　农村中小学校调整后的富余资产和用地应当优先设立幼儿园。
行动优先性核对
-/
def check_2e9d104412a2_18 : Rule := ⟨"农村中小学校调整后的富余资产和用地", .priority, "优先", "设立幼儿园"⟩
theorem rule_2e9d104412a2_18 (e : Evidence) :
    review check_2e9d104412a2_18 e = .met ↔ fulfilled check_2e9d104412a2_18 e :=
  met_iff check_2e9d104412a2_18 e
example : tests check_2e9d104412a2_18 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第七条（节选）　新闻媒体应当依法开展中小学校幼儿园餐饮安全与营养健康公益宣传，
行动合法性核对
-/
def check_1074fba9df06_7 : Rule := ⟨"新闻媒体", .lawful, "依法", "开展中小学校幼儿园餐饮安全与营养健康公益宣传"⟩
theorem rule_1074fba9df06_7 (e : Evidence) :
    review check_1074fba9df06_7 e = .met ↔ fulfilled check_1074fba9df06_7 e :=
  met_iff check_1074fba9df06_7 e
example : tests check_1074fba9df06_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第二十一条（节选）　新设和延续的矿山企业应当按照绿色矿山建设标准进行建设和运营管理，
行动与明示依据核对
-/
def check_5feb71f4ca71_21 : Rule := ⟨"新设和延续的矿山企业", .reference, "按照绿色矿山建设标准", "进行建设和运营管理"⟩
theorem rule_5feb71f4ca71_21 (e : Evidence) :
    review check_5feb71f4ca71_21 e = .met ↔ fulfilled check_5feb71f4ca71_21 e :=
  met_iff check_5feb71f4ca71_21 e
example : tests check_5feb71f4ca71_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
