import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第二十一条（节选）　在海水淡化水源保护区严禁下列行为：（一）向水源保护区排放污水、倾倒垃圾或者其他污染物；（二）设置排污口；（三）新建、改建、扩建与供水设施和保护水源无关的建设项目；（四）进行网箱养殖；（五）从事旅游、游泳、潜水、垂钓等其他可能污染水体的活动；（六）法律法规禁止的其他行为。
清单禁止适用
-/
def check_625b6affa2c4_21 : Rule := ⟨.prohibition, "在海水淡化水源保护区严禁下列行为：", ["向水源保护区排放污水、倾倒垃圾或者其他污染物", "设置排污口", "新建、改建、扩建与供水设施和保护水源无关的建设项目", "进行网箱养殖", "从事旅游、游泳、潜水、垂钓等其他可能污染水体的活动", "法律法规禁止的其他行为"]⟩
theorem rule_625b6affa2c4_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_625b6affa2c4_21.items[k]? = some s) (a : eligible e s) :
    review check_625b6affa2c4_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_625b6affa2c4_21 e k s h a
example : tests check_625b6affa2c4_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
