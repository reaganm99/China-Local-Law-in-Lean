import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第十八条（节选）　在饮用水水源准保护区内禁止下列活动：（一）新建、扩建对水体污染严重的建设项目；（二）改建增加排污量的建设项目；（三）向水体排放污染物超过国家或者地方规定的水污染物排放标准，或者超过重点水污染物排放总量控制指标；（四）法律、法规规定的其他污染饮用水水体的行为。
清单禁止适用
-/
def check_a55d12502045_18 : Rule := ⟨.prohibition, "在饮用水水源准保护区内禁止下列活动：", ["新建、扩建对水体污染严重的建设项目", "改建增加排污量的建设项目", "向水体排放污染物超过国家或者地方规定的水污染物排放标准，或者超过重点水污染物排放总量控制指标", "法律、法规规定的其他污染饮用水水体的行为"]⟩
theorem rule_a55d12502045_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_a55d12502045_18.items[k]? = some s) (a : eligible e s) :
    review check_a55d12502045_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a55d12502045_18 e k s h a
example : tests check_a55d12502045_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第二十条（节选）　在饮用水水源一级保护区内除本条例第十八条、第十九条规定的禁止活动外，还禁止下列活动：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）从事网箱养殖、旅游、游泳、垂钓等；（三）法律、法规规定的其他可能污染饮用水水体的行为。
清单禁止适用
-/
def check_a55d12502045_20 : Rule := ⟨.prohibition, "在饮用水水源一级保护区内除本条例第十八条、第十九条规定的禁止活动外，还禁止下列活动：", ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "从事网箱养殖、旅游、游泳、垂钓等", "法律、法规规定的其他可能污染饮用水水体的行为"]⟩
theorem rule_a55d12502045_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_a55d12502045_20.items[k]? = some s) (a : eligible e s) :
    review check_a55d12502045_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a55d12502045_20 e k s h a
example : tests check_a55d12502045_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
