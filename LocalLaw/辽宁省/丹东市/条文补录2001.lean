import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十九条（节选）　市、县（市、区）人民政府应当向具有本市户籍的老年人提供下列养老服务：（一）为特困人员中的老年人和城乡低保、低保边缘户家庭中的老年人参加居民基本医疗保险提供个人缴费补贴；（二）为特困人员中的老年人和城乡低保、低保边缘户家庭中的老年人购买意外伤害保险；（三）为六十五周岁以上老年人提供每年一次的免费常规体检；（四）国家、省和市规定的其他养老服务。
清单义务适用
-/
def check_76b65bc62918_19 : Rule := ⟨.duty, "市、县（市、区）人民政府应当向具有本市户籍的老年人提供下列养老服务：", ["为特困人员中的老年人和城乡低保、低保边缘户家庭中的老年人参加居民基本医疗保险提供个人缴费补贴", "为特困人员中的老年人和城乡低保、低保边缘户家庭中的老年人购买意外伤害保险", "为六十五周岁以上老年人提供每年一次的免费常规体检", "国家、省和市规定的其他养老服务"]⟩
theorem rule_76b65bc62918_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_76b65bc62918_19.items[k]? = some s) (a : eligible e s) :
    review check_76b65bc62918_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_76b65bc62918_19 e k s h a
example : tests check_76b65bc62918_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第十条（节选）　在维护社区和谐方面，应当遵守下列文明行为规范：（一）不占用公共空间、公共设施；（二）饲养宠物采取必要的安全、卫生措施，不遗弃宠物。
清单义务适用
-/
def check_2de90f02b8fc_10 : Rule := ⟨.duty, "在维护社区和谐方面，应当遵守下列文明行为规范：", ["不占用公共空间、公共设施", "饲养宠物采取必要的安全、卫生措施，不遗弃宠物"]⟩
theorem rule_2de90f02b8fc_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_2de90f02b8fc_10.items[k]? = some s) (a : eligible e s) :
    review check_2de90f02b8fc_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2de90f02b8fc_10 e k s h a
example : tests check_2de90f02b8fc_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第十一条（节选）　在维护交通安全秩序方面，应当遵守下列文明行为规范：（一）按照道路标志、标线、交通信号灯指示通行；（二）在出入口和拥堵缓行路段互相礼让、有序通行；（三）机动车应当规范使用车灯、喇叭，不抢行，不向车外抛掷、抛洒物品，礼让行人，避让应急车辆；（四）非机动车应当在非机动车道内行驶。
清单义务适用
-/
def check_2de90f02b8fc_11 : Rule := ⟨.duty, "在维护交通安全秩序方面，应当遵守下列文明行为规范：", ["按照道路标志、标线、交通信号灯指示通行", "在出入口和拥堵缓行路段互相礼让、有序通行", "机动车应当规范使用车灯、喇叭，不抢行，不向车外抛掷、抛洒物品，礼让行人，避让应急车辆", "非机动车应当在非机动车道内行驶"]⟩
theorem rule_2de90f02b8fc_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_2de90f02b8fc_11.items[k]? = some s) (a : eligible e s) :
    review check_2de90f02b8fc_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2de90f02b8fc_11 e k s h a
example : tests check_2de90f02b8fc_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
