import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十一条（节选）　县道、乡道两侧自边沟（截水沟、坡脚护坡道）外缘起不少于一米的范围为农村公路用地；自公路用地外缘起县道不少于十米、乡道不少于五米的范围为建筑控制区。
公路用地以外的建筑控制区
-/
-- 真为县道，假为乡道。分别自沟等外缘、公路用地外缘测得两段宽度，整米比较。
def roadWidths_3fc55f51e8dd_21 (county : Bool) (landMetres controlMetres : Nat) : Bool :=
  decide (1 ≤ landMetres ∧ (if county then 10 else 5) ≤ controlMetres)
theorem rule_3fc55f51e8dd_21 : roadWidths_3fc55f51e8dd_21 true 1 10 = true ∧ roadWidths_3fc55f51e8dd_21 true 1 9 = false := by decide
example : roadWidths_3fc55f51e8dd_21 true 1 10 = true := by decide
example : roadWidths_3fc55f51e8dd_21 false 1 5 = true := by decide
example : roadWidths_3fc55f51e8dd_21 true 1 9 = false := by decide
example : roadWidths_3fc55f51e8dd_21 false 2 4 = false := by decide
example : roadWidths_3fc55f51e8dd_21 true 0 10 = false := by decide

end LocalLaw.Supplement
