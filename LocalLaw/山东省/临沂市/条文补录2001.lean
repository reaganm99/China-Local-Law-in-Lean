import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三十五条（节选）　道路保洁应当遵守下列防尘规定：（一）城市主要道路推广使用高压清洗车、无尘机扫等机械化清扫冲刷方式；（二）国、省道和农村主要道路应当逐步实施无尘机扫、洒水降尘；（三）采用人工方式清扫道路的，应当采取有效的抑尘措施。
清单义务适用
-/
def check_e9af02c37e22_35 : Rule := ⟨.duty, "道路保洁应当遵守下列防尘规定：", ["城市主要道路推广使用高压清洗车、无尘机扫等机械化清扫冲刷方式", "国、省道和农村主要道路应当逐步实施无尘机扫、洒水降尘", "采用人工方式清扫道路的，应当采取有效的抑尘措施"]⟩
theorem rule_e9af02c37e22_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_e9af02c37e22_35.items[k]? = some s) (a : eligible e s) :
    review check_e9af02c37e22_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e9af02c37e22_35 e k s h a
example : tests check_e9af02c37e22_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
