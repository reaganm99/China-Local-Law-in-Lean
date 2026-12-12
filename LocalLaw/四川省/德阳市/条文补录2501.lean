import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第八条（节选）　德阳市人民政府应当按照规定设置地理界标、警示标志、河（湖）长制公示牌、宣传牌等标识标牌；
行动与明示依据核对
-/
def check_423f8109b586_8 : Rule := ⟨"德阳市人民政府", .reference, "按照规定", "设置地理界标、警示标志、河（湖）长制公示牌、宣传牌等标识标牌"⟩
theorem rule_423f8109b586_8 (e : Evidence) :
    review check_423f8109b586_8 e = .met ↔ fulfilled check_423f8109b586_8 e :=
  met_iff check_423f8109b586_8 e
example : tests check_423f8109b586_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十条（节选）　城市新建区域应当全面落实海绵城市建设理念，
办理程度核对
-/
def check_6807aac419f3_10 : Rule := ⟨"城市新建区域", .quality, "全面", "落实海绵城市建设理念"⟩
theorem rule_6807aac419f3_10 (e : Evidence) :
    review check_6807aac419f3_10 e = .met ↔ fulfilled check_6807aac419f3_10 e :=
  met_iff check_6807aac419f3_10 e
example : tests check_6807aac419f3_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
