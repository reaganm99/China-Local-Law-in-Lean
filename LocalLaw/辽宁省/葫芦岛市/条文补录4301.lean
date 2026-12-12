import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第十四条（节选）　公民应当维护公共环境卫生，遵守下列行为规范：（一）维护公共场所和公共设施干净、整洁；（二）爱护城市园林绿地；（三）保持公共厕所卫生，文明如厕；（四）不在城市道路、居民区和其他公共场所焚烧、抛撒丧葬祭奠物品；（五）个体工商户、露天市场个体经营者和便民网点经营者应保持经营场所（摊位、网点）周边清洁；（六）其他维护公共环境卫生的文明行为规范。
逐项履行核对
-/
def check_23b6aaa64ac6_14 : Rule := ⟨.duty, "公民应当维护公共环境卫生，遵守下列行为规范：", ["维护公共场所和公共设施干净、整洁", "爱护城市园林绿地", "保持公共厕所卫生，文明如厕", "不在城市道路、居民区和其他公共场所焚烧、抛撒丧葬祭奠物品", "个体工商户、露天市场个体经营者和便民网点经营者应保持经营场所（摊位、网点）周边清洁", "其他维护公共环境卫生的文明行为规范"]⟩
theorem rule_23b6aaa64ac6_14 (e : Evidence) (k : Nat) (s : String) (h : check_23b6aaa64ac6_14.items[k]? = some s) :
    (review check_23b6aaa64ac6_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23b6aaa64ac6_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_23b6aaa64ac6_14 e k s h, applicable check_23b6aaa64ac6_14 e k s h⟩
example : probes check_23b6aaa64ac6_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第十五条（节选）　公民应当保护生态环境，遵守下列行为规范：（一）保护海洋、湿地、森林等生态系统，维护生态安全；（二）保护珍稀、濒危的野生动植物，不非法买卖、食用野生动物；（三）保护海洋资源，不买卖、食用非法捕捞的渔获物；（四）自觉参加植树造林、护林防火、养绿护绿等活动；（五）禁止向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律、法规规定的其他地点倾倒、堆放、贮存、排放、处置固体废物和其他污染物；（六）其他保护生态环境的文明行为规范。
逐项履行核对
-/
def check_23b6aaa64ac6_15 : Rule := ⟨.duty, "公民应当保护生态环境，遵守下列行为规范：", ["保护海洋、湿地、森林等生态系统，维护生态安全", "保护珍稀、濒危的野生动植物，不非法买卖、食用野生动物", "保护海洋资源，不买卖、食用非法捕捞的渔获物", "自觉参加植树造林、护林防火、养绿护绿等活动", "禁止向江河湖泊、运河、渠道、水库及其最高水位线以下的滩地和岸坡以及法律、法规规定的其他地点倾倒、堆放、贮存、排放、处置固体废物和其他污染物", "其他保护生态环境的文明行为规范"]⟩
theorem rule_23b6aaa64ac6_15 (e : Evidence) (k : Nat) (s : String) (h : check_23b6aaa64ac6_15.items[k]? = some s) :
    (review check_23b6aaa64ac6_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23b6aaa64ac6_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_23b6aaa64ac6_15 e k s h, applicable check_23b6aaa64ac6_15 e k s h⟩
example : probes check_23b6aaa64ac6_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第十七条（节选）　公民应当文明出行，遵守下列行为规范：（一）乘坐公共交通工具遵守乘车秩序，维护驾驶人员安全驾驶，主动为有需要的乘客让座；（二）驾驶机动车按照规定使用灯光、喇叭，不违反规定变道、穿插、超车；（三）驾驶机动车通过积水路段时减速慢行；（四）驾驶机动车行经人行横道时礼让行人，行人在合理时间内通过；（五）驾驶、乘坐机动车时，不向车外抛撒物品；（六）驾驶非机动车按照交通信号指示通行，不违反规定占用机动车道、人行道行驶，不逆向行驶、超速行驶；（七）驾驶机动车和非机动车时，不以手持方式使用通讯工具；（八）按照规定停放机动车和非机动车，不在车行道、人行道、盲道和其他妨碍交通的地点任意停放；（九）行人按照交通信号指示通行，不闯红灯、乱穿马路、翻越交通护栏、过马路时看手机；（十）其他文明出行的行为规范。
逐项履行核对
-/
def check_23b6aaa64ac6_17 : Rule := ⟨.duty, "公民应当文明出行，遵守下列行为规范：", ["乘坐公共交通工具遵守乘车秩序，维护驾驶人员安全驾驶，主动为有需要的乘客让座", "驾驶机动车按照规定使用灯光、喇叭，不违反规定变道、穿插、超车", "驾驶机动车通过积水路段时减速慢行", "驾驶机动车行经人行横道时礼让行人，行人在合理时间内通过", "驾驶、乘坐机动车时，不向车外抛撒物品", "驾驶非机动车按照交通信号指示通行，不违反规定占用机动车道、人行道行驶，不逆向行驶、超速行驶", "驾驶机动车和非机动车时，不以手持方式使用通讯工具", "按照规定停放机动车和非机动车，不在车行道、人行道、盲道和其他妨碍交通的地点任意停放", "行人按照交通信号指示通行，不闯红灯、乱穿马路、翻越交通护栏、过马路时看手机", "其他文明出行的行为规范"]⟩
theorem rule_23b6aaa64ac6_17 (e : Evidence) (k : Nat) (s : String) (h : check_23b6aaa64ac6_17.items[k]? = some s) :
    (review check_23b6aaa64ac6_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23b6aaa64ac6_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_23b6aaa64ac6_17 e k s h, applicable check_23b6aaa64ac6_17 e k s h⟩
example : probes check_23b6aaa64ac6_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第十八条（节选）　公民应当文明饲养宠物，遵守下列行为规范：（一）饲养宠物不干扰他人正常生活，不危及他人人身安全；（二）不在城市市区内饲养烈性犬、大型犬；（三）携犬出户应当挂犬牌、束犬链，主动避让他人；（四）及时清理所携宠物在户外产生的粪便；（五）不虐待、遗弃宠物；（六）其他文明饲养宠物的行为规范。
逐项履行核对
-/
def check_23b6aaa64ac6_18 : Rule := ⟨.duty, "公民应当文明饲养宠物，遵守下列行为规范：", ["饲养宠物不干扰他人正常生活，不危及他人人身安全", "不在城市市区内饲养烈性犬、大型犬", "携犬出户应当挂犬牌、束犬链，主动避让他人", "及时清理所携宠物在户外产生的粪便", "不虐待、遗弃宠物", "其他文明饲养宠物的行为规范"]⟩
theorem rule_23b6aaa64ac6_18 (e : Evidence) (k : Nat) (s : String) (h : check_23b6aaa64ac6_18.items[k]? = some s) :
    (review check_23b6aaa64ac6_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23b6aaa64ac6_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_23b6aaa64ac6_18 e k s h, applicable check_23b6aaa64ac6_18 e k s h⟩
example : probes check_23b6aaa64ac6_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
