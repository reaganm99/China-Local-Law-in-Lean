import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十七条（节选）　全民健身设施管理单位履行下列管理和维护责任：（一）建立全民健身设施管理维护制度和服务规范；（二）公示服务项目、开放时间、收费项目及其收费标准、联系方式等服务基本信息；（三）做好设施安全管理，定期进行检查、保养并及时维修、拆除或者更换；（四）在醒目位置提示全民健身设施的使用方法、注意事项以及安全警示标识；（五）法律、法规规定的其他管理和维护责任。
逐项分工核对
-/
def check_3a8e44e9d056_17 : Rule := ⟨.responsibility, "全民健身设施管理单位履行下列管理和维护责任：", ["建立全民健身设施管理维护制度和服务规范", "公示服务项目、开放时间、收费项目及其收费标准、联系方式等服务基本信息", "做好设施安全管理，定期进行检查、保养并及时维修、拆除或者更换", "在醒目位置提示全民健身设施的使用方法、注意事项以及安全警示标识", "法律、法规规定的其他管理和维护责任"]⟩
theorem rule_3a8e44e9d056_17 (e : Evidence) (k : Nat) (s : String) (h : check_3a8e44e9d056_17.items[k]? = some s) :
    (review check_3a8e44e9d056_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a8e44e9d056_17 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_3a8e44e9d056_17 e k s h, applicable check_3a8e44e9d056_17 e k s h⟩
example : probes check_3a8e44e9d056_17 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第十九条（节选）　市、县（市、区）人民政府以及有关单位可以采取下列措施鼓励家政服务机构在社区设置家政服务网点：（一）引导新建、改造居住小区同步建设或者预留家政服务网点设施、场地；（二）支持依托政府投资建设的城乡社区综合服务设施、场地设立家政服务网点，并可以给予减免租赁费用；（三）服务网点的用水用电用气实行居民价格；（四）其他相关鼓励措施。
逐项权限核对
-/
def check_a77f55251856_19 : Rule := ⟨.option, "市、县（市、区）人民政府以及有关单位可以采取下列措施鼓励家政服务机构在社区设置家政服务网点：", ["引导新建、改造居住小区同步建设或者预留家政服务网点设施、场地", "支持依托政府投资建设的城乡社区综合服务设施、场地设立家政服务网点，并可以给予减免租赁费用", "服务网点的用水用电用气实行居民价格", "其他相关鼓励措施"]⟩
theorem rule_a77f55251856_19 (e : Evidence) (k : Nat) (s : String) (h : check_a77f55251856_19.items[k]? = some s) :
    (review check_a77f55251856_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a77f55251856_19 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_a77f55251856_19 e k s h, applicable check_a77f55251856_19 e k s h⟩
example : probes check_a77f55251856_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文节选
第十六条（节选）　社区综合服务设施可以用于开展下列活动：（一）居民自治活动；（二）办理政务服务事项；（三）龙港市人民政府及其有关部门派驻、联系社区人员的公务活动以及人大代表、政协委员与居民的联系沟通；（四）社区公共服务、公益志愿服务和党群服务；（五）设置城市驿站、共富工坊、家政服务点等惠民利民场所；（六）其他社区服务活动。
逐项权限核对
-/
def check_54ff592ae76a_16 : Rule := ⟨.option, "社区综合服务设施可以用于开展下列活动：", ["居民自治活动", "办理政务服务事项", "龙港市人民政府及其有关部门派驻、联系社区人员的公务活动以及人大代表、政协委员与居民的联系沟通", "社区公共服务、公益志愿服务和党群服务", "设置城市驿站、共富工坊、家政服务点等惠民利民场所", "其他社区服务活动"]⟩
theorem rule_54ff592ae76a_16 (e : Evidence) (k : Nat) (s : String) (h : check_54ff592ae76a_16.items[k]? = some s) :
    (review check_54ff592ae76a_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_54ff592ae76a_16 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_54ff592ae76a_16 e k s h, applicable check_54ff592ae76a_16 e k s h⟩
example : probes check_54ff592ae76a_16 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
