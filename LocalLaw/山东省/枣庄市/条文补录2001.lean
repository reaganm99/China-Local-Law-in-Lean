import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第十条（节选）　山体保护专项规划应当包括以下内容：（一）山体保护名录以及保护级别；（二）山体保护范围以及界限；（三）法定图则；（四）修复治理；（五）分类保护措施；（六）其他有关事项。
清单义务适用
-/
def check_0970d1bafc92_10 : Rule := ⟨.duty, "山体保护专项规划应当包括以下内容：", ["山体保护名录以及保护级别", "山体保护范围以及界限", "法定图则", "修复治理", "分类保护措施", "其他有关事项"]⟩
theorem rule_0970d1bafc92_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_0970d1bafc92_10.items[k]? = some s) (a : eligible e s) :
    review check_0970d1bafc92_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0970d1bafc92_10 e k s h a
example : tests check_0970d1bafc92_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
