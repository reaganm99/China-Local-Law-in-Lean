import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十二条（节选）　居民委员会、村民委员会应当协助做好下列工作：（一）登记老年人基本信息，调查老年人服务需求，建立老年人基本信息档案，宣传养老服务政策，提供养老服务信息；（二）运营、管理和维护养老服务设施，保障正常使用需要；（三）定期组织巡访高龄、失能、留守、空巢、独居、重病、计划生育特殊家庭等老年人，协调解决有关养老问题；（四）组织开展互助养老、志愿服务、文化娱乐、体育健身等活动。
逐项履行核对
-/
def check_640fdb30557a_12 : Rule := ⟨.duty, "居民委员会、村民委员会应当协助做好下列工作：", ["登记老年人基本信息，调查老年人服务需求，建立老年人基本信息档案，宣传养老服务政策，提供养老服务信息", "运营、管理和维护养老服务设施，保障正常使用需要", "定期组织巡访高龄、失能、留守、空巢、独居、重病、计划生育特殊家庭等老年人，协调解决有关养老问题", "组织开展互助养老、志愿服务、文化娱乐、体育健身等活动"]⟩
theorem rule_640fdb30557a_12 (e : Evidence) (k : Nat) (s : String) (h : check_640fdb30557a_12.items[k]? = some s) :
    (review check_640fdb30557a_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_640fdb30557a_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_640fdb30557a_12 e k s h, applicable check_640fdb30557a_12 e k s h⟩
example : probes check_640fdb30557a_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第十四条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自主选择参与与其自身状况相适应的志愿服务活动，拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务；（三）获得从事志愿服务的真实、准确、完整信息以及必要的物质条件、安全保障和相关的教育培训；（四）无偿获得志愿服务记录证明；（五）对志愿服务组织的工作进行监督，提出意见和建议；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_bac16612ad55_14 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自主选择参与与其自身状况相适应的志愿服务活动，拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务", "获得从事志愿服务的真实、准确、完整信息以及必要的物质条件、安全保障和相关的教育培训", "无偿获得志愿服务记录证明", "对志愿服务组织的工作进行监督，提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_bac16612ad55_14 (e : Evidence) (k : Nat) (s : String) (h : check_bac16612ad55_14.items[k]? = some s) :
    (review check_bac16612ad55_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bac16612ad55_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_bac16612ad55_14 e k s h, applicable check_bac16612ad55_14 e k s h⟩
example : probes check_bac16612ad55_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第十二条（节选）　设置户外广告设施和招牌应当符合下列要求:（一）符合户外广告设施和招牌设置专项规划、实施方案和技术规范，并符合城市容貌标准；（二）与城乡容貌、周边环境相适应，兼顾昼夜景观；（三）倡导环保绿色，鼓励使用新技术、新工艺、新材料；（四）不得破坏建（构）筑物结构安全和整体效果，不得影响建（构）筑物采光、通风和消防等功能的正常使用；（五）大型户外广告设施应当按照要求设置，并标注许可编号和设置单位。
逐项履行核对
-/
def check_95b86cd61084_12 : Rule := ⟨.duty, "设置户外广告设施和招牌应当符合下列要求:", ["符合户外广告设施和招牌设置专项规划、实施方案和技术规范，并符合城市容貌标准", "与城乡容貌、周边环境相适应，兼顾昼夜景观", "倡导环保绿色，鼓励使用新技术、新工艺、新材料", "不得破坏建（构）筑物结构安全和整体效果，不得影响建（构）筑物采光、通风和消防等功能的正常使用", "大型户外广告设施应当按照要求设置，并标注许可编号和设置单位"]⟩
theorem rule_95b86cd61084_12 (e : Evidence) (k : Nat) (s : String) (h : check_95b86cd61084_12.items[k]? = some s) :
    (review check_95b86cd61084_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_95b86cd61084_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_95b86cd61084_12 e k s h, applicable check_95b86cd61084_12 e k s h⟩
example : probes check_95b86cd61084_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
