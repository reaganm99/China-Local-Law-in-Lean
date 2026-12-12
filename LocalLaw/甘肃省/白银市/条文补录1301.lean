import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第十五条（节选）　严格管理区内不得饲养、繁殖、经营烈性犬、大型犬只。
直接禁止行为
-/
def check_c6cc90aee13c_15 : Rule := ⟨.direct, "严格管理区内", "", "饲养、繁殖、经营烈性犬、大型犬只"⟩
theorem rule_c6cc90aee13c_15 (e : Evidence) :
    review check_c6cc90aee13c_15 e = .conflict ↔ conflictFacts check_c6cc90aee13c_15 e :=
  conflict_iff check_c6cc90aee13c_15 e
example : tests check_c6cc90aee13c_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第二十六条（节选）　重大节日或者举办大型活动期间，养犬人不得携犬进入临时划定区域。
直接禁止行为
-/
def check_c6cc90aee13c_26 : Rule := ⟨.direct, "重大节日或者举办大型活动期间，养犬人", "", "携犬进入临时划定区域"⟩
theorem rule_c6cc90aee13c_26 (e : Evidence) :
    review check_c6cc90aee13c_26 e = .conflict ↔ conflictFacts check_c6cc90aee13c_26 e :=
  conflict_iff check_c6cc90aee13c_26 e
example : tests check_c6cc90aee13c_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第三十五条（节选）　禁止自行掩埋、丢弃、售卖死亡犬只。
直接禁止行为
-/
def check_c6cc90aee13c_35 : Rule := ⟨.direct, "", "", "自行掩埋、丢弃、售卖死亡犬只"⟩
theorem rule_c6cc90aee13c_35 (e : Evidence) :
    review check_c6cc90aee13c_35 e = .conflict ↔ conflictFacts check_c6cc90aee13c_35 e :=
  conflict_iff check_c6cc90aee13c_35 e
example : tests check_c6cc90aee13c_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第十条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧农作物秸秆。
直接禁止行为
-/
def check_16ae6e7e3757_10 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧农作物秸秆"⟩
theorem rule_16ae6e7e3757_10 (e : Evidence) :
    review check_16ae6e7e3757_10 e = .conflict ↔ conflictFacts check_16ae6e7e3757_10 e :=
  conflict_iff check_16ae6e7e3757_10 e
example : tests check_16ae6e7e3757_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第十八条（节选）　禁止在祖厉河流域禁采区和禁采期进行河道采砂活动。
直接禁止行为
-/
def check_0dfddc58cb18_18 : Rule := ⟨.direct, "", "", "在祖厉河流域禁采区和禁采期进行河道采砂活动"⟩
theorem rule_0dfddc58cb18_18 (e : Evidence) :
    review check_0dfddc58cb18_18 e = .conflict ↔ conflictFacts check_0dfddc58cb18_18 e :=
  conflict_iff check_0dfddc58cb18_18 e
example : tests check_0dfddc58cb18_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第十九条（节选）　不得擅自在河道管理范围内堆放砂石料。
擅自行为限制
-/
def check_0dfddc58cb18_19 : Rule := ⟨.unilateral, "", "擅自", "在河道管理范围内堆放砂石料"⟩
theorem rule_0dfddc58cb18_19 (e : Evidence) :
    review check_0dfddc58cb18_19 e = .conflict ↔ conflictFacts check_0dfddc58cb18_19 e :=
  conflict_iff check_0dfddc58cb18_19 e
example : tests check_0dfddc58cb18_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
