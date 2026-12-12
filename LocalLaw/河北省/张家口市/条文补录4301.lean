import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第十九条（节选）　张家口堡保护范围内任何单位和个人不得擅自进行下列活动：（一）损坏、迁移、拆除张家口堡保护名录建筑；（二）在保护名录建筑上刻划、涂污；（三）改变传统院落、民居格局；（四）改造、拆除张家口堡保护名录以外建筑；（五）拓宽、截弯、取直街巷或道路；（六）屋顶使用彩钢或反光材料、堆放物品等影响传统风貌；（七）损坏或者迁移、砍伐古树名木。
逐项禁令核对
-/
def check_31bb5a12b321_19 : Rule := ⟨.prohibition, "张家口堡保护范围内任何单位和个人不得擅自进行下列活动：", ["损坏、迁移、拆除张家口堡保护名录建筑", "在保护名录建筑上刻划、涂污", "改变传统院落、民居格局", "改造、拆除张家口堡保护名录以外建筑", "拓宽、截弯、取直街巷或道路", "屋顶使用彩钢或反光材料、堆放物品等影响传统风貌", "损坏或者迁移、砍伐古树名木"]⟩
theorem rule_31bb5a12b321_19 (e : Evidence) (k : Nat) (s : String) (h : check_31bb5a12b321_19.items[k]? = some s) :
    (review check_31bb5a12b321_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_31bb5a12b321_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_31bb5a12b321_19 e k s h, applicable check_31bb5a12b321_19 e k s h⟩
example : probes check_31bb5a12b321_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十二条（节选）　在爱护公共环境卫生方面，公民应当自觉遵守下列规范：（一）不随意张贴、涂写、刻画，不乱发广告、传单；（二）分类投放垃圾，不乱扔纸屑、烟蒂、包装袋等废弃物；（三）文明如厕，讲究卫生，不随地吐痰、便溺；（四）文明祭祀，不随意焚烧、抛撒、放置丧葬祭奠物品；（五）不在禁止的区域内露天烧烤，不露天焚烧秸秆、落叶、垃圾等物质；（六）不在禁止吸烟场所吸烟，在非禁止吸烟场所吸烟时合理避开他人；（七）发生突发公共卫生事件时做好个人防护，配合落实公共卫生相关管理措施；（八）其他维护公共环境卫生的文明行为规范。
逐项履行核对
-/
def check_29ecb65061d1_12 : Rule := ⟨.duty, "在爱护公共环境卫生方面，公民应当自觉遵守下列规范：", ["不随意张贴、涂写、刻画，不乱发广告、传单", "分类投放垃圾，不乱扔纸屑、烟蒂、包装袋等废弃物", "文明如厕，讲究卫生，不随地吐痰、便溺", "文明祭祀，不随意焚烧、抛撒、放置丧葬祭奠物品", "不在禁止的区域内露天烧烤，不露天焚烧秸秆、落叶、垃圾等物质", "不在禁止吸烟场所吸烟，在非禁止吸烟场所吸烟时合理避开他人", "发生突发公共卫生事件时做好个人防护，配合落实公共卫生相关管理措施", "其他维护公共环境卫生的文明行为规范"]⟩
theorem rule_29ecb65061d1_12 (e : Evidence) (k : Nat) (s : String) (h : check_29ecb65061d1_12.items[k]? = some s) :
    (review check_29ecb65061d1_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_29ecb65061d1_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_29ecb65061d1_12 e k s h, applicable check_29ecb65061d1_12 e k s h⟩
example : probes check_29ecb65061d1_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十三条（节选）　在文明出行方面，公民应当自觉遵守下列规范：（一）驾驶机动车时要遵守法律法规和文明规范，做到依法驾驶、安全驾驶、文明驾驶；（二）乘坐公共交通工具时，依次排队、先下后上，不拥挤、争抢座位，主动为需要帮助的乘客让座，不干扰驾驶人安全驾驶；（三）驾驶电动自行车行驶，按照规定悬挂号牌，佩戴头盔，靠右行驶，不闯红灯、不逆行；（四）行人在人行道内行走，没有人行道的靠右侧路边行走，不闯红灯，不乱穿马路，不翻越、倚坐道路隔离设施；（五）快递、外卖等物流配送从业人员严格遵守交通安全规范，不得实施妨碍道路交通安全的行为；（六）其他文明出行行为规范。
逐项履行核对
-/
def check_29ecb65061d1_13 : Rule := ⟨.duty, "在文明出行方面，公民应当自觉遵守下列规范：", ["驾驶机动车时要遵守法律法规和文明规范，做到依法驾驶、安全驾驶、文明驾驶", "乘坐公共交通工具时，依次排队、先下后上，不拥挤、争抢座位，主动为需要帮助的乘客让座，不干扰驾驶人安全驾驶", "驾驶电动自行车行驶，按照规定悬挂号牌，佩戴头盔，靠右行驶，不闯红灯、不逆行", "行人在人行道内行走，没有人行道的靠右侧路边行走，不闯红灯，不乱穿马路，不翻越、倚坐道路隔离设施", "快递、外卖等物流配送从业人员严格遵守交通安全规范，不得实施妨碍道路交通安全的行为", "其他文明出行行为规范"]⟩
theorem rule_29ecb65061d1_13 (e : Evidence) (k : Nat) (s : String) (h : check_29ecb65061d1_13.items[k]? = some s) :
    (review check_29ecb65061d1_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_29ecb65061d1_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_29ecb65061d1_13 e k s h, applicable check_29ecb65061d1_13 e k s h⟩
example : probes check_29ecb65061d1_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十四条（节选）　在家庭文明建设方面，公民应当自觉遵守下列规范：（一）家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务；（二）尊敬长辈，关心照料老年人，给予老年人精神慰藉；（三）未成年人的父母或者其他监护人教育和约束未成年人遵守法律法规和文明行为规范；（四）其他家庭文明行为规范。
逐项履行核对
-/
def check_29ecb65061d1_14 : Rule := ⟨.duty, "在家庭文明建设方面，公民应当自觉遵守下列规范：", ["家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务", "尊敬长辈，关心照料老年人，给予老年人精神慰藉", "未成年人的父母或者其他监护人教育和约束未成年人遵守法律法规和文明行为规范", "其他家庭文明行为规范"]⟩
theorem rule_29ecb65061d1_14 (e : Evidence) (k : Nat) (s : String) (h : check_29ecb65061d1_14.items[k]? = some s) :
    (review check_29ecb65061d1_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_29ecb65061d1_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_29ecb65061d1_14 e k s h, applicable check_29ecb65061d1_14 e k s h⟩
example : probes check_29ecb65061d1_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
