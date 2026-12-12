import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第十一条（节选）　公民应当遵守下列社区公共文明行为规范：（一）不违反规定搭建建（构）筑物和进行住宅室内装饰装修；（二）不从建（构）筑物内向外抛掷物品；（三）不侵占或者损坏公共场地、共用部位、共用设施设备，不在楼道等公共空间堆放杂物；（四）不违反规定饲养家禽家畜、种植蔬菜等农作物；（五）按照规定投放、清运废旧大家电、废旧家具等大件垃圾和装修垃圾，分类投放生活垃圾；（六）不违反规定布设电动车充电装置；（七）控制家庭室内活动噪声，避免干扰他人正常生活；（八）移风易俗，文明节庆、文明婚丧嫁娶、文明祭扫，不参与封建迷信活动；（九）法律、法规规定的其他社区公共文明行为规范。
逐项履行核对
-/
def check_1ad5a704dfeb_11 : Rule := ⟨.duty, "公民应当遵守下列社区公共文明行为规范：", ["不违反规定搭建建（构）筑物和进行住宅室内装饰装修", "不从建（构）筑物内向外抛掷物品", "不侵占或者损坏公共场地、共用部位、共用设施设备，不在楼道等公共空间堆放杂物", "不违反规定饲养家禽家畜、种植蔬菜等农作物", "按照规定投放、清运废旧大家电、废旧家具等大件垃圾和装修垃圾，分类投放生活垃圾", "不违反规定布设电动车充电装置", "控制家庭室内活动噪声，避免干扰他人正常生活", "移风易俗，文明节庆、文明婚丧嫁娶、文明祭扫，不参与封建迷信活动", "法律、法规规定的其他社区公共文明行为规范"]⟩
theorem rule_1ad5a704dfeb_11 (e : Evidence) (k : Nat) (s : String) (h : check_1ad5a704dfeb_11.items[k]? = some s) :
    (review check_1ad5a704dfeb_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1ad5a704dfeb_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1ad5a704dfeb_11 e k s h, applicable check_1ad5a704dfeb_11 e k s h⟩
example : probes check_1ad5a704dfeb_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第十二条（节选）　公民应当遵守下列生态文明行为规范：（一）节约资源，使用节能、节水、节材和有利于保护环境的产品以及再生利用、再制造产品；（二）绿色出行，优先选择步行、骑车或者乘坐公共交通工具；（三）爱护山水林田湖草生态系统，不向河流、水库、湖泊等水体倾倒垃圾、排放污水，不在野外违章用火，不违反规定在露天焚烧秸秆、落叶等产生烟尘污染的物质；（四）爱护花草树木，不践踏草坪，不随意修剪树木，不在树木上牵线拉绳晾晒物品；（五）保护野生动物，不非法猎捕、买卖野生动物及其制品，不滥食野生动物；（六）法律、法规规定的其他生态文明行为规范。
逐项履行核对
-/
def check_1ad5a704dfeb_12 : Rule := ⟨.duty, "公民应当遵守下列生态文明行为规范：", ["节约资源，使用节能、节水、节材和有利于保护环境的产品以及再生利用、再制造产品", "绿色出行，优先选择步行、骑车或者乘坐公共交通工具", "爱护山水林田湖草生态系统，不向河流、水库、湖泊等水体倾倒垃圾、排放污水，不在野外违章用火，不违反规定在露天焚烧秸秆、落叶等产生烟尘污染的物质", "爱护花草树木，不践踏草坪，不随意修剪树木，不在树木上牵线拉绳晾晒物品", "保护野生动物，不非法猎捕、买卖野生动物及其制品，不滥食野生动物", "法律、法规规定的其他生态文明行为规范"]⟩
theorem rule_1ad5a704dfeb_12 (e : Evidence) (k : Nat) (s : String) (h : check_1ad5a704dfeb_12.items[k]? = some s) :
    (review check_1ad5a704dfeb_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1ad5a704dfeb_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1ad5a704dfeb_12 e k s h, applicable check_1ad5a704dfeb_12 e k s h⟩
example : probes check_1ad5a704dfeb_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第十六条（节选）　贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料堆场应当遵守下列扬尘污染防治规定：（一）物料贮存应当密闭，不能密闭的，设置不低于堆放高度的封闭围挡，并加以覆盖；（二）装卸时采取密闭、喷淋、洒水等抑尘措施；（三）划分场内堆放区域与道路的界限，堆场的场坪、路面采取铺装、硬化等防尘措施；（四）堆场出口应当硬化，并按照规定设置车辆冲洗设施，车辆经冲洗干净方可驶出，出入口处道路应当及时清扫和冲洗。
逐项履行核对
-/
def check_51ba0741494a_16 : Rule := ⟨.duty, "贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料堆场应当遵守下列扬尘污染防治规定：", ["物料贮存应当密闭，不能密闭的，设置不低于堆放高度的封闭围挡，并加以覆盖", "装卸时采取密闭、喷淋、洒水等抑尘措施", "划分场内堆放区域与道路的界限，堆场的场坪、路面采取铺装、硬化等防尘措施", "堆场出口应当硬化，并按照规定设置车辆冲洗设施，车辆经冲洗干净方可驶出，出入口处道路应当及时清扫和冲洗"]⟩
theorem rule_51ba0741494a_16 (e : Evidence) (k : Nat) (s : String) (h : check_51ba0741494a_16.items[k]? = some s) :
    (review check_51ba0741494a_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_51ba0741494a_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_51ba0741494a_16 e k s h, applicable check_51ba0741494a_16 e k s h⟩
example : probes check_51ba0741494a_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
