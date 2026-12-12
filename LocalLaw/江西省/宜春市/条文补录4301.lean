import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第三十九条（节选）　物业服务人在物业服务活动中享有下列权利：（一）根据法律、法规规定和物业服务合同约定管理物业；（二）依照物业服务合同约定收取物业费；（三）劝阻、采取合理措施制止损害物业、妨碍物业管理区域秩序和其他损害业主利益的行为；（四）法律、法规规定和物业服务合同约定以及业主大会授予的其他权利。
逐项权利核对
-/
def check_a7d2d527fada_39 : Rule := ⟨.right, "物业服务人在物业服务活动中享有下列权利：", ["根据法律、法规规定和物业服务合同约定管理物业", "依照物业服务合同约定收取物业费", "劝阻、采取合理措施制止损害物业、妨碍物业管理区域秩序和其他损害业主利益的行为", "法律、法规规定和物业服务合同约定以及业主大会授予的其他权利"]⟩
theorem rule_a7d2d527fada_39 (e : Evidence) (k : Nat) (s : String) (h : check_a7d2d527fada_39.items[k]? = some s) :
    (review check_a7d2d527fada_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a7d2d527fada_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a7d2d527fada_39 e k s h, applicable check_a7d2d527fada_39 e k s h⟩
example : probes check_a7d2d527fada_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第十二条（节选）　禁止下列影响交通出行的不文明行为：（一）驾驶或者乘坐机动车时，向外抛洒物品；（二）驾驶车辆时以手持方式使用电话、浏览电子设备，不按照规定载人载物；（三）驾驶和乘坐机动车不系安全带，驾驶和乘坐摩托车不戴安全头盔；（四）驾驶机动车不规范使用灯光和喇叭、随意变道、抢道、追逐、飙车，行经人行横道不礼让行人；（五）驾驶非机动车闯红灯、逆行、乱穿马路、穿插等候车辆；（六）车辆不按照规定停放以及压占两个以上停车泊位；（七）利用车辆占用公共停车泊位从事经营活动；（八）乘车人干扰客运车辆驾驶人正常驾驶；（九）行人不按照交通信号通行，不走人行横道或者过街设施，翻越交通护栏；（十）在车行道内嘻闹、乞讨、兜售物品、散发宣传品;（十一）不避让执行紧急任务的警车、消防车、救护车、工程救险车等优先通行车辆；（十二）法律、法规禁止的其他影响交通出行的行为。
逐项禁令核对
-/
def check_380079c54302_12 : Rule := ⟨.prohibition, "禁止下列影响交通出行的不文明行为：", ["驾驶或者乘坐机动车时，向外抛洒物品", "驾驶车辆时以手持方式使用电话、浏览电子设备，不按照规定载人载物", "驾驶和乘坐机动车不系安全带，驾驶和乘坐摩托车不戴安全头盔", "驾驶机动车不规范使用灯光和喇叭、随意变道、抢道、追逐、飙车，行经人行横道不礼让行人", "驾驶非机动车闯红灯、逆行、乱穿马路、穿插等候车辆", "车辆不按照规定停放以及压占两个以上停车泊位", "利用车辆占用公共停车泊位从事经营活动", "乘车人干扰客运车辆驾驶人正常驾驶", "行人不按照交通信号通行，不走人行横道或者过街设施，翻越交通护栏", "在车行道内嘻闹、乞讨、兜售物品、散发宣传品", "不避让执行紧急任务的警车、消防车、救护车、工程救险车等优先通行车辆", "法律、法规禁止的其他影响交通出行的行为"]⟩
theorem rule_380079c54302_12 (e : Evidence) (k : Nat) (s : String) (h : check_380079c54302_12.items[k]? = some s) :
    (review check_380079c54302_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_380079c54302_12 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_380079c54302_12 e k s h, applicable check_380079c54302_12 e k s h⟩
example : probes check_380079c54302_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
