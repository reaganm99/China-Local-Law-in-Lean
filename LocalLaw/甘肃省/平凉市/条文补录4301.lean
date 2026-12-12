import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第十三条（节选）　城市管理综合执法部门履行下列职责:（一）查处养犬影响城市市容环境卫生的行为；（二）管理犬只留检所；（三）及时捕捉流浪犬只并投送留检所;（四）捕杀患有狂犬病的犬只，对犬只尸体实施无害化处理;（五）查处违法占道、不按划定区域交易犬只行为;（六）法律法规规定的其他职责。
逐项分工核对
-/
def check_30107d6f4044_13 : Rule := ⟨.responsibility, "城市管理综合执法部门履行下列职责:", ["查处养犬影响城市市容环境卫生的行为", "管理犬只留检所", "及时捕捉流浪犬只并投送留检所", "捕杀患有狂犬病的犬只，对犬只尸体实施无害化处理", "查处违法占道、不按划定区域交易犬只行为", "法律法规规定的其他职责"]⟩
theorem rule_30107d6f4044_13 (e : Evidence) (k : Nat) (s : String) (h : check_30107d6f4044_13.items[k]? = some s) :
    (review check_30107d6f4044_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_30107d6f4044_13 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_30107d6f4044_13 e k s h, applicable check_30107d6f4044_13 e k s h⟩
example : probes check_30107d6f4044_13 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第十五条（节选）　市场监督管理部门履行下列职责:（一）负责对涉犬经营单位办理注册登记；（二）对犬类经营单位的经营活动进行监督管理；（三）对涉犬经营单位违反市场监督管理法规的经营行为进行查处;（四）法律法规规定的其他职责。
逐项分工核对
-/
def check_30107d6f4044_15 : Rule := ⟨.responsibility, "市场监督管理部门履行下列职责:", ["负责对涉犬经营单位办理注册登记", "对犬类经营单位的经营活动进行监督管理", "对涉犬经营单位违反市场监督管理法规的经营行为进行查处", "法律法规规定的其他职责"]⟩
theorem rule_30107d6f4044_15 (e : Evidence) (k : Nat) (s : String) (h : check_30107d6f4044_15.items[k]? = some s) :
    (review check_30107d6f4044_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_30107d6f4044_15 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_30107d6f4044_15 e k s h, applicable check_30107d6f4044_15 e k s h⟩
example : probes check_30107d6f4044_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第二十条（节选）　个人办理养犬登记时应当提供下列材料:（一）养犬人的身份证;（二）房产证明或者房屋租赁证明;（三）犬只的狂犬病免疫证明和电子标识植入证明；（四）犬只的来源、犬名、犬龄、品种、性别、主要体貌特征等信息。
逐项履行核对
-/
def check_30107d6f4044_20 : Rule := ⟨.duty, "个人办理养犬登记时应当提供下列材料:", ["养犬人的身份证", "房产证明或者房屋租赁证明", "犬只的狂犬病免疫证明和电子标识植入证明", "犬只的来源、犬名、犬龄、品种、性别、主要体貌特征等信息"]⟩
theorem rule_30107d6f4044_20 (e : Evidence) (k : Nat) (s : String) (h : check_30107d6f4044_20.items[k]? = some s) :
    (review check_30107d6f4044_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_30107d6f4044_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_30107d6f4044_20 e k s h, applicable check_30107d6f4044_20 e k s h⟩
example : probes check_30107d6f4044_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第二十一条（节选）　单位办理养犬登记时应当提供下列材料:（一）单位主体资格证明，法定代表人或者负责人的身份证明;（二）犬只管理人员的身份证明;（三）独立场所及犬笼、犬舍、围墙等封闭圈养设施的证明;（四）犬只狂犬病免疫证明和电子标识植入证明;（五）犬只的来源、犬名、犬龄、品种、性别、主要体貌特征等信息；（六）犬只饲养管理制度。
逐项履行核对
-/
def check_30107d6f4044_21 : Rule := ⟨.duty, "单位办理养犬登记时应当提供下列材料:", ["单位主体资格证明，法定代表人或者负责人的身份证明", "犬只管理人员的身份证明", "独立场所及犬笼、犬舍、围墙等封闭圈养设施的证明", "犬只狂犬病免疫证明和电子标识植入证明", "犬只的来源、犬名、犬龄、品种、性别、主要体貌特征等信息", "犬只饲养管理制度"]⟩
theorem rule_30107d6f4044_21 (e : Evidence) (k : Nat) (s : String) (h : check_30107d6f4044_21.items[k]? = some s) :
    (review check_30107d6f4044_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_30107d6f4044_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_30107d6f4044_21 e k s h, applicable check_30107d6f4044_21 e k s h⟩
example : probes check_30107d6f4044_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第二十八条（节选）　业主大会决定解聘或自动退出的物业服务人，应当在解聘、退出三十日内，在居（村）民委员会、业主委员会的监督下，与被选聘的物业服务人履行下列交接义务：（一）移交物业管理档案，包括物业承接查验资料和物业服务档案；（二）移交物业管理共有部位、共用设施设备、物业管理用房等资产和相关资料；（三）结清预收、代收和预付、代付的有关费用，移交相关账册、票据；（四）法律、法规规定和物业服务合同约定的其他事项。
逐项履行核对
-/
def check_a9ee6ca36ba4_28 : Rule := ⟨.duty, "业主大会决定解聘或自动退出的物业服务人，应当在解聘、退出三十日内，在居（村）民委员会、业主委员会的监督下，与被选聘的物业服务人履行下列交接义务：", ["移交物业管理档案，包括物业承接查验资料和物业服务档案", "移交物业管理共有部位、共用设施设备、物业管理用房等资产和相关资料", "结清预收、代收和预付、代付的有关费用，移交相关账册、票据", "法律、法规规定和物业服务合同约定的其他事项"]⟩
theorem rule_a9ee6ca36ba4_28 (e : Evidence) (k : Nat) (s : String) (h : check_a9ee6ca36ba4_28.items[k]? = some s) :
    (review check_a9ee6ca36ba4_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a9ee6ca36ba4_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a9ee6ca36ba4_28 e k s h, applicable check_a9ee6ca36ba4_28 e k s h⟩
example : probes check_a9ee6ca36ba4_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
