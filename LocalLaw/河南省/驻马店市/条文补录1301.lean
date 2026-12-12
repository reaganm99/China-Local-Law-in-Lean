import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十七条（节选）　禁止选择性检查、重复检查、频繁检查等影响企业正常生产经营活动的行为。
直接禁止行为
-/
def check_d031c4f9c2b2_27 : Rule := ⟨.direct, "", "", "选择性检查、重复检查、频繁检查等影响企业正常生产经营活动的行为"⟩
theorem rule_d031c4f9c2b2_27 (e : Evidence) :
    review check_d031c4f9c2b2_27 e = .conflict ↔ conflictFacts check_d031c4f9c2b2_27 e :=
  conflict_iff check_d031c4f9c2b2_27 e
example : tests check_d031c4f9c2b2_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第三十三条（节选）　对城市公共供水企业暂未直抄到户的终端用户，任何单位或者个人不得在水费中加收其他费用。
直接禁止行为
-/
def check_065526bfbc6a_33 : Rule := ⟨.direct, "对城市公共供水企业暂未直抄到户的终端用户，任何单位或者个人", "", "在水费中加收其他费用"⟩
theorem rule_065526bfbc6a_33 (e : Evidence) :
    review check_065526bfbc6a_33 e = .conflict ↔ conflictFacts check_065526bfbc6a_33 e :=
  conflict_iff check_065526bfbc6a_33 e
example : tests check_065526bfbc6a_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二十条（节选）　禁止占用城市道路两侧的公共区域从事经营性车辆维修、清洗。
直接禁止行为
-/
def check_6e0584873b33_20 : Rule := ⟨.direct, "", "", "占用城市道路两侧的公共区域从事经营性车辆维修、清洗"⟩
theorem rule_6e0584873b33_20 (e : Evidence) :
    review check_6e0584873b33_20 e = .conflict ↔ conflictFacts check_6e0584873b33_20 e :=
  conflict_iff check_6e0584873b33_20 e
example : tests check_6e0584873b33_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二十四条（节选）　禁止在主要街道和重点区域从事乞讨、卖艺、棋牌娱乐等影响市容的活动。
直接禁止行为
-/
def check_6e0584873b33_24 : Rule := ⟨.direct, "", "", "在主要街道和重点区域从事乞讨、卖艺、棋牌娱乐等影响市容的活动"⟩
theorem rule_6e0584873b33_24 (e : Evidence) :
    review check_6e0584873b33_24 e = .conflict ↔ conflictFacts check_6e0584873b33_24 e :=
  conflict_iff check_6e0584873b33_24 e
example : tests check_6e0584873b33_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第三十条（节选）　居民装饰、装修房屋产生的建筑垃圾和废弃家具、家用电器等大件垃圾，不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧。
擅自行为限制
-/
def check_6e0584873b33_30 : Rule := ⟨.unilateral, "居民装饰、装修房屋产生的建筑垃圾和废弃家具、家用电器等大件垃圾，", "擅自", "倾倒、堆放、丢弃、抛撒、遗撒、焚烧"⟩
theorem rule_6e0584873b33_30 (e : Evidence) :
    review check_6e0584873b33_30 e = .conflict ↔ conflictFacts check_6e0584873b33_30 e :=
  conflict_iff check_6e0584873b33_30 e
example : tests check_6e0584873b33_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第三十一条（节选）　禁止将厨余垃圾排入下水道或者混入其他生活垃圾投放。
直接禁止行为
-/
def check_6e0584873b33_31 : Rule := ⟨.direct, "", "", "将厨余垃圾排入下水道或者混入其他生活垃圾投放"⟩
theorem rule_6e0584873b33_31 (e : Evidence) :
    review check_6e0584873b33_31 e = .conflict ↔ conflictFacts check_6e0584873b33_31 e :=
  conflict_iff check_6e0584873b33_31 e
example : tests check_6e0584873b33_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第四十二条（节选）　禁止暴力执法。
直接禁止行为
-/
def check_6e0584873b33_42 : Rule := ⟨.direct, "", "", "暴力执法"⟩
theorem rule_6e0584873b33_42 (e : Evidence) :
    review check_6e0584873b33_42 e = .conflict ↔ conflictFacts check_6e0584873b33_42 e :=
  conflict_iff check_6e0584873b33_42 e
example : tests check_6e0584873b33_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第三十一条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆。
直接禁止行为
-/
def check_814908832c88_31 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省以上人民政府划定的其他区域和规定的时段露天焚烧秸秆"⟩
theorem rule_814908832c88_31 (e : Evidence) :
    review check_814908832c88_31 e = .conflict ↔ conflictFacts check_814908832c88_31 e :=
  conflict_iff check_814908832c88_31 e
example : tests check_814908832c88_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第二十条（节选）　禁止将国家明令淘汰、不合格或者报废的零部件用于电梯安装、改造、修理、维护保养。
直接禁止行为
-/
def check_a070b3695fb3_20 : Rule := ⟨.direct, "", "", "将国家明令淘汰、不合格或者报废的零部件用于电梯安装、改造、修理、维护保养"⟩
theorem rule_a070b3695fb3_20 (e : Evidence) :
    review check_a070b3695fb3_20 e = .conflict ↔ conflictFacts check_a070b3695fb3_20 e :=
  conflict_iff check_a070b3695fb3_20 e
example : tests check_a070b3695fb3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第十二条（节选）　距水库兴利水位线300米以内陆域不得从事餐饮、住宿等经营活动。
直接禁止行为
-/
def check_21aab0de83b8_12 : Rule := ⟨.direct, "距水库兴利水位线300米以内陆域", "", "从事餐饮、住宿等经营活动"⟩
theorem rule_21aab0de83b8_12 (e : Evidence) :
    review check_21aab0de83b8_12 e = .conflict ↔ conflictFacts check_21aab0de83b8_12 e :=
  conflict_iff check_21aab0de83b8_12 e
example : tests check_21aab0de83b8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
