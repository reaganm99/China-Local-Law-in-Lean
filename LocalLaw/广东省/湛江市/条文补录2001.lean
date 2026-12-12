import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第十五条（节选）　生活垃圾分类投放管理责任人应当承担下列管理职责：（一）建立生活垃圾分类日常管理制度；（二）根据生活垃圾产生量和分类方法，按照分类标准和分类标志设置责任区内生活垃圾分类收集站点和收集容器，并保持生活垃圾分类收集容器正常使用，劝阻不按照分类规定投放生活垃圾，或者混合收集、运输已分类的生活垃圾的行为；（三）在责任区内开展生活垃圾分类知识宣传，指导、监督、检查生活垃圾分类行为；（四）将生活垃圾分类后交由具有相关资质或者符合相关规定条件的单位收集、运输、处理。
清单义务适用
-/
def check_2c29fa8beeac_15 : Rule := ⟨.duty, "生活垃圾分类投放管理责任人应当承担下列管理职责：", ["建立生活垃圾分类日常管理制度", "根据生活垃圾产生量和分类方法，按照分类标准和分类标志设置责任区内生活垃圾分类收集站点和收集容器，并保持生活垃圾分类收集容器正常使用，劝阻不按照分类规定投放生活垃圾，或者混合收集、运输已分类的生活垃圾的行为", "在责任区内开展生活垃圾分类知识宣传，指导、监督、检查生活垃圾分类行为", "将生活垃圾分类后交由具有相关资质或者符合相关规定条件的单位收集、运输、处理"]⟩
theorem rule_2c29fa8beeac_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_2c29fa8beeac_15.items[k]? = some s) (a : eligible e s) :
    review check_2c29fa8beeac_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2c29fa8beeac_15 e k s h a
example : tests check_2c29fa8beeac_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第十九条（节选）　鹤地水库饮用水水源二级保护区内禁止下列活动：（一）新建、改建、扩建排放污染物的建设项目；（二）驾驶与保护水源无关的机动船舶；（三）种植速生桉树；（四）围库筑塘、造田、筑坝；（五）网箱养殖；（六）在鱼塘使用动物尸体、内脏、粪便等可能污染水体的饲料进行水产养殖；（七）采矿、采石、采砂；（八）其他可能污染饮用水水体的活动。
清单禁止适用
-/
def check_ee0619a55864_19 : Rule := ⟨.prohibition, "鹤地水库饮用水水源二级保护区内禁止下列活动：", ["新建、改建、扩建排放污染物的建设项目", "驾驶与保护水源无关的机动船舶", "种植速生桉树", "围库筑塘、造田、筑坝", "网箱养殖", "在鱼塘使用动物尸体、内脏、粪便等可能污染水体的饲料进行水产养殖", "采矿、采石、采砂", "其他可能污染饮用水水体的活动"]⟩
theorem rule_ee0619a55864_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_ee0619a55864_19.items[k]? = some s) (a : eligible e s) :
    review check_ee0619a55864_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_ee0619a55864_19 e k s h a
example : tests check_ee0619a55864_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
