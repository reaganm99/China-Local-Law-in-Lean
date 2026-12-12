import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文节选
第六条（节选）　经营者发行预付卡的，应当在经营场所显著位置公示下列内容：（一）预付卡兑付商品或者服务项目的内容、数量、质量以及兑付标准、兑付方式；（二）赠送权益的使用范围、条件；（三）余额查询方式；（四）预付卡挂失、补办、转让方式；（五）退款渠道、退款规则；（六）预收资金的安全保障措施；（七）安全注意事项和风险提示；（八）争议解决方式。
逐项履行核对
-/
def check_e7de2534f5a9_6 : Rule := ⟨.duty, "经营者发行预付卡的，应当在经营场所显著位置公示下列内容：", ["预付卡兑付商品或者服务项目的内容、数量、质量以及兑付标准、兑付方式", "赠送权益的使用范围、条件", "余额查询方式", "预付卡挂失、补办、转让方式", "退款渠道、退款规则", "预收资金的安全保障措施", "安全注意事项和风险提示", "争议解决方式"]⟩
theorem rule_e7de2534f5a9_6 (e : Evidence) (k : Nat) (s : String) (h : check_e7de2534f5a9_6.items[k]? = some s) :
    (review check_e7de2534f5a9_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e7de2534f5a9_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e7de2534f5a9_6 e k s h, applicable check_e7de2534f5a9_6 e k s h⟩
example : probes check_e7de2534f5a9_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第九条（节选）　公民应当自觉遵守下列生态文明行为规范：（一）保护河湖、湿地、森林等生态系统和水城自然风貌；（二）保护珍稀、濒危的野生动植物；（三）不在禁止时段和区域露天焚烧秸秆、落叶、杂草等产生烟尘污染的物质，减少废气、废水、固体废弃物等各类污染物排放；（四）不向河流、湖泊、水渠等水体倾倒、抛撒垃圾，排放生活污水；（五）自觉参加植树造林、护林防火、养绿护绿等活动；（六）节约粮食、水、电、燃煤、燃油、天然气等资源，鼓励使用节能、节水、废物再生利用产品，践行绿色低碳、简约适度的生活方式，分类投放生活垃圾；（七）野外宿营就餐应当自行清理垃圾，不污染破坏环境；（八）法律、法规规定的其他生态文明行为规范。
逐项履行核对
-/
def check_fe26c23acc48_9 : Rule := ⟨.duty, "公民应当自觉遵守下列生态文明行为规范：", ["保护河湖、湿地、森林等生态系统和水城自然风貌", "保护珍稀、濒危的野生动植物", "不在禁止时段和区域露天焚烧秸秆、落叶、杂草等产生烟尘污染的物质，减少废气、废水、固体废弃物等各类污染物排放", "不向河流、湖泊、水渠等水体倾倒、抛撒垃圾，排放生活污水", "自觉参加植树造林、护林防火、养绿护绿等活动", "节约粮食、水、电、燃煤、燃油、天然气等资源，鼓励使用节能、节水、废物再生利用产品，践行绿色低碳、简约适度的生活方式，分类投放生活垃圾", "野外宿营就餐应当自行清理垃圾，不污染破坏环境", "法律、法规规定的其他生态文明行为规范"]⟩
theorem rule_fe26c23acc48_9 (e : Evidence) (k : Nat) (s : String) (h : check_fe26c23acc48_9.items[k]? = some s) :
    (review check_fe26c23acc48_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fe26c23acc48_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fe26c23acc48_9 e k s h, applicable check_fe26c23acc48_9 e k s h⟩
example : probes check_fe26c23acc48_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第十八条（节选）　公民应当自觉遵守下列乡村文明行为规范：（一）自觉遵守村规民约，倡导移风易俗，树立文明乡风，养成文明健康生活方式；（二）自觉保持房前屋后卫生、整洁；（三）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；（四）不在公路等公共空间打场晒粮；（五）不随意堆放垃圾、粪便、土石、柴草等杂物；（六）法律、法规规定的其他乡村文明行为规范。
逐项履行核对
-/
def check_fe26c23acc48_18 : Rule := ⟨.duty, "公民应当自觉遵守下列乡村文明行为规范：", ["自觉遵守村规民约，倡导移风易俗，树立文明乡风，养成文明健康生活方式", "自觉保持房前屋后卫生、整洁", "圈养家禽家畜，保持圈舍卫生，不影响周边生活环境", "不在公路等公共空间打场晒粮", "不随意堆放垃圾、粪便、土石、柴草等杂物", "法律、法规规定的其他乡村文明行为规范"]⟩
theorem rule_fe26c23acc48_18 (e : Evidence) (k : Nat) (s : String) (h : check_fe26c23acc48_18.items[k]? = some s) :
    (review check_fe26c23acc48_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fe26c23acc48_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fe26c23acc48_18 e k s h, applicable check_fe26c23acc48_18 e k s h⟩
example : probes check_fe26c23acc48_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
