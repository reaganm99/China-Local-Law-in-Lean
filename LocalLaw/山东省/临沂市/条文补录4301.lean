import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第二十五条（节选）　居民委员会、村民委员会应当协助做好下列居家养老服务工作：（一）登记老年人基本信息，了解老年人服务需求；（二）提供居家养老服务资源信息，收集居民、村民对居家养老服务的意见、建议；（三）定期巡访高龄、独居、空巢、农村留守、计划生育特殊家庭的老年人，做好巡访记录；（四）协助建立老年人互助组织、居家养老志愿服务组织；（五）教育和引导居民、村民依法履行赡养和扶养义务；（六）法律、法规规定的其他居家养老服务工作。
逐项履行核对
-/
def check_dfa819ccc36d_25 : Rule := ⟨.duty, "居民委员会、村民委员会应当协助做好下列居家养老服务工作：", ["登记老年人基本信息，了解老年人服务需求", "提供居家养老服务资源信息，收集居民、村民对居家养老服务的意见、建议", "定期巡访高龄、独居、空巢、农村留守、计划生育特殊家庭的老年人，做好巡访记录", "协助建立老年人互助组织、居家养老志愿服务组织", "教育和引导居民、村民依法履行赡养和扶养义务", "法律、法规规定的其他居家养老服务工作"]⟩
theorem rule_dfa819ccc36d_25 (e : Evidence) (k : Nat) (s : String) (h : check_dfa819ccc36d_25.items[k]? = some s) :
    (review check_dfa819ccc36d_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dfa819ccc36d_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_dfa819ccc36d_25 e k s h, applicable check_dfa819ccc36d_25 e k s h⟩
example : probes check_dfa819ccc36d_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文节选
第六条（节选）　经营者发行预付卡的，应当在经营场所显著位置公示下列内容：（一）注册信息，经营场所自有或者租赁、租期情况；（二）兑付商品或者服务项目的内容、数量、质量以及兑付标准、兑付方式；（三）赠送权益的使用范围、条件；（四）查询消费记录、余额的方式；（五）挂失、补办、转让方式；（六）退款渠道、退款规则；（七）预收资金的安全保障措施；（八）争议解决方式。
逐项履行核对
-/
def check_dc396c7c52fb_6 : Rule := ⟨.duty, "经营者发行预付卡的，应当在经营场所显著位置公示下列内容：", ["注册信息，经营场所自有或者租赁、租期情况", "兑付商品或者服务项目的内容、数量、质量以及兑付标准、兑付方式", "赠送权益的使用范围、条件", "查询消费记录、余额的方式", "挂失、补办、转让方式", "退款渠道、退款规则", "预收资金的安全保障措施", "争议解决方式"]⟩
theorem rule_dc396c7c52fb_6 (e : Evidence) (k : Nat) (s : String) (h : check_dc396c7c52fb_6.items[k]? = some s) :
    (review check_dc396c7c52fb_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dc396c7c52fb_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_dc396c7c52fb_6 e k s h, applicable check_dc396c7c52fb_6 e k s h⟩
example : probes check_dc396c7c52fb_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第三十二条（节选）　供电企业不得实施下列损害用户合法权益的行为：（一）无正当理由拒绝供电或者擅自中断、中止供电；（二）不执行国家规定的电价，擅自设立收费项目或者变更收费标准；（三）不按照规定序位限电；（四）擅自增设供电条件或者变相增加用户负担；（五）为用户受电工程指定设计单位、施工单位和设备材料供应单位；（六）其他损害用户合法权益的行为。
逐项禁令核对
-/
def check_a47a0798b4f2_32 : Rule := ⟨.prohibition, "供电企业不得实施下列损害用户合法权益的行为：", ["无正当理由拒绝供电或者擅自中断、中止供电", "不执行国家规定的电价，擅自设立收费项目或者变更收费标准", "不按照规定序位限电", "擅自增设供电条件或者变相增加用户负担", "为用户受电工程指定设计单位、施工单位和设备材料供应单位", "其他损害用户合法权益的行为"]⟩
theorem rule_a47a0798b4f2_32 (e : Evidence) (k : Nat) (s : String) (h : check_a47a0798b4f2_32.items[k]? = some s) :
    (review check_a47a0798b4f2_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a47a0798b4f2_32 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a47a0798b4f2_32 e k s h, applicable check_a47a0798b4f2_32 e k s h⟩
example : probes check_a47a0798b4f2_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
