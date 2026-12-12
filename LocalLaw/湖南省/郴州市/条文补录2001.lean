import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第十条（节选）　房屋安全责任人应当安全使用房屋，对房屋安全承担下列责任：（一）按照设计用途、建筑物使用性质以及房屋权属证明记载的房屋用途使用房屋；（二）检查房屋，及时消除房屋安全隐患；（三）装饰装修、改造和维修加固房屋时，不得降低房屋的抗震等级和结构安全等级，不得影响房屋共有部分、毗邻房屋的安全；（四）防治白蚁；（五）采取其他必要措施保障房屋及其附属设施设备的安全。
清单义务适用
-/
def check_f75dcba1fc6f_10 : Rule := ⟨.duty, "房屋安全责任人应当安全使用房屋，对房屋安全承担下列责任：", ["按照设计用途、建筑物使用性质以及房屋权属证明记载的房屋用途使用房屋", "检查房屋，及时消除房屋安全隐患", "装饰装修、改造和维修加固房屋时，不得降低房屋的抗震等级和结构安全等级，不得影响房屋共有部分、毗邻房屋的安全", "防治白蚁", "采取其他必要措施保障房屋及其附属设施设备的安全"]⟩
theorem rule_f75dcba1fc6f_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_f75dcba1fc6f_10.items[k]? = some s) (a : eligible e s) :
    review check_f75dcba1fc6f_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f75dcba1fc6f_10 e k s h a
example : tests check_f75dcba1fc6f_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第十二条（节选）　既有建筑幕墙所有权人为既有建筑幕墙安全责任人，既有建筑幕墙安全责任人应当承担下列安全责任：（一）按照国家有关标准和《建筑幕墙使用维护说明书》进行常规维护和检修；（二）按照规定进行安全性鉴定与大修；（三）制订突发事件处置预案；（四）建立相关维护、检修及安全性鉴定档案。
清单义务适用
-/
def check_f75dcba1fc6f_12 : Rule := ⟨.duty, "既有建筑幕墙所有权人为既有建筑幕墙安全责任人，既有建筑幕墙安全责任人应当承担下列安全责任：", ["按照国家有关标准和《建筑幕墙使用维护说明书》进行常规维护和检修", "按照规定进行安全性鉴定与大修", "制订突发事件处置预案", "建立相关维护、检修及安全性鉴定档案"]⟩
theorem rule_f75dcba1fc6f_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_f75dcba1fc6f_12.items[k]? = some s) (a : eligible e s) :
    review check_f75dcba1fc6f_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f75dcba1fc6f_12 e k s h a
example : tests check_f75dcba1fc6f_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十五条（节选）　市、县（市、区）人民政府以及相关行政主管部门组织实施房屋安全应急抢险时，可以采取下列应急处置措施：（一）查阅房屋相关档案资料、进入房屋；（二）切断电力、可燃气体和液体的输送；（三）划定警示区，实行临时交通管理措施；（四）借用或者征用邻近建筑物和有关设施设备；（五）拆除或者破损毗邻的建筑物、构筑物；（六）依法可以采取的其他措施。
清单许可适用
-/
def check_f75dcba1fc6f_35 : Rule := ⟨.option, "市、县（市、区）人民政府以及相关行政主管部门组织实施房屋安全应急抢险时，可以采取下列应急处置措施：", ["查阅房屋相关档案资料、进入房屋", "切断电力、可燃气体和液体的输送", "划定警示区，实行临时交通管理措施", "借用或者征用邻近建筑物和有关设施设备", "拆除或者破损毗邻的建筑物、构筑物", "依法可以采取的其他措施"]⟩
theorem rule_f75dcba1fc6f_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_f75dcba1fc6f_35.items[k]? = some s) (a : eligible e s) :
    review check_f75dcba1fc6f_35 e (k+1) = resolve .option (e.acted s) :=
  applicable check_f75dcba1fc6f_35 e k s h a
example : tests check_f75dcba1fc6f_35 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
