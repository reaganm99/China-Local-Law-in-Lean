import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第六条（节选）　一级保护区内应当遵守下列规定：（一）禁止设置排污口；（二）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目。
清单义务适用
-/
def check_5058bfab234b_6 : Rule := ⟨.duty, "一级保护区内应当遵守下列规定：", ["禁止设置排污口", "禁止新建、改建、扩建与供水设施和保护水源无关的建设项目"]⟩
theorem rule_5058bfab234b_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_5058bfab234b_6.items[k]? = some s) (a : eligible e s) :
    review check_5058bfab234b_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5058bfab234b_6 e k s h a
example : tests check_5058bfab234b_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第七条（节选）　二级保护区内应当遵守下列规定：（一）禁止设置排污口；（二）禁止新建、改建、扩建排放污染物的建设项目。
清单义务适用
-/
def check_5058bfab234b_7 : Rule := ⟨.duty, "二级保护区内应当遵守下列规定：", ["禁止设置排污口", "禁止新建、改建、扩建排放污染物的建设项目"]⟩
theorem rule_5058bfab234b_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_5058bfab234b_7.items[k]? = some s) (a : eligible e s) :
    review check_5058bfab234b_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5058bfab234b_7 e k s h a
example : tests check_5058bfab234b_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
