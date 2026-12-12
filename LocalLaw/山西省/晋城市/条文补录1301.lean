import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第二十二条（节选）　公共交通线路经营权不得转让、出租或者变相转让、出租。
直接禁止行为
-/
def check_efc1c5e5ae5d_22 : Rule := ⟨.direct, "公共交通线路经营权", "", "转让、出租或者变相转让、出租"⟩
theorem rule_efc1c5e5ae5d_22 (e : Evidence) :
    review check_efc1c5e5ae5d_22 e = .conflict ↔ conflictFacts check_efc1c5e5ae5d_22 e :=
  conflict_iff check_efc1c5e5ae5d_22 e
example : tests check_efc1c5e5ae5d_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第八条（节选）　在城市饮用水水源保护区内，禁止一切污染水源水质的活动。
直接禁止行为
-/
def check_5800c291cb21_8 : Rule := ⟨.direct, "在城市饮用水水源保护区内，", "", "一切污染水源水质的活动"⟩
theorem rule_5800c291cb21_8 (e : Evidence) :
    review check_5800c291cb21_8 e = .conflict ↔ conflictFacts check_5800c291cb21_8 e :=
  conflict_iff check_5800c291cb21_8 e
example : tests check_5800c291cb21_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第十七条（节选）　任何单位和个人未经批准，不得改装、迁移或者拆除城市公共供水设施。
须事先取得批准
-/
def check_5800c291cb21_17 : Rule := ⟨.prior .approval, "任何单位和个人未经批准，", "未经批准", "改装、迁移或者拆除城市公共供水设施"⟩
theorem rule_5800c291cb21_17 (e : Evidence) :
    review check_5800c291cb21_17 e = .conflict ↔ conflictFacts check_5800c291cb21_17 e :=
  conflict_iff check_5800c291cb21_17 e
example : tests check_5800c291cb21_17 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第十三条（节选）　代征的城市公共绿化用地不得挪作他用。
直接禁止行为
-/
def check_2d6f0502d85c_13 : Rule := ⟨.direct, "代征的城市公共绿化用地", "", "挪作他用"⟩
theorem rule_2d6f0502d85c_13 (e : Evidence) :
    review check_2d6f0502d85c_13 e = .conflict ↔ conflictFacts check_2d6f0502d85c_13 e :=
  conflict_iff check_2d6f0502d85c_13 e
example : tests check_2d6f0502d85c_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第二十八条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_4a6dbf91c731_28 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_4a6dbf91c731_28 (e : Evidence) :
    review check_4a6dbf91c731_28 e = .conflict ↔ conflictFacts check_4a6dbf91c731_28 e :=
  conflict_iff check_4a6dbf91c731_28 e
example : tests check_4a6dbf91c731_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十三条（节选）　商场、集贸市场、超市等商品销售场所推广使用菜篮子、布袋子，不得提供不可降解的塑料购物袋。
直接禁止行为
-/
def check_f9da8cd4ec11_23 : Rule := ⟨.direct, "商场、集贸市场、超市等商品销售场所推广使用菜篮子、布袋子，", "", "提供不可降解的塑料购物袋"⟩
theorem rule_f9da8cd4ec11_23 (e : Evidence) :
    review check_f9da8cd4ec11_23 e = .conflict ↔ conflictFacts check_f9da8cd4ec11_23 e :=
  conflict_iff check_f9da8cd4ec11_23 e
example : tests check_f9da8cd4ec11_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十七条（节选）　餐饮服务、集体供餐等单位不得主动提供一次性筷子、调羹、刀叉等餐具。
直接禁止行为
-/
def check_f9da8cd4ec11_27 : Rule := ⟨.direct, "餐饮服务、集体供餐等单位", "", "主动提供一次性筷子、调羹、刀叉等餐具"⟩
theorem rule_f9da8cd4ec11_27 (e : Evidence) :
    review check_f9da8cd4ec11_27 e = .conflict ↔ conflictFacts check_f9da8cd4ec11_27 e :=
  conflict_iff check_f9da8cd4ec11_27 e
example : tests check_f9da8cd4ec11_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第十二条（节选）　任何人不得随意丢弃废旧蓄电池或者以旧充新进行销售。
直接禁止行为
-/
def check_148d9875ddd9_12 : Rule := ⟨.direct, "任何人", "", "随意丢弃废旧蓄电池或者以旧充新进行销售"⟩
theorem rule_148d9875ddd9_12 (e : Evidence) :
    review check_148d9875ddd9_12 e = .conflict ↔ conflictFacts check_148d9875ddd9_12 e :=
  conflict_iff check_148d9875ddd9_12 e
example : tests check_148d9875ddd9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第二十条（节选）　任何单位或者个人不得伪造、变造或者使用伪造、变造的号牌、行驶证；
直接禁止行为
-/
def check_148d9875ddd9_20 : Rule := ⟨.direct, "任何单位或者个人", "", "伪造、变造或者使用伪造、变造的号牌、行驶证"⟩
theorem rule_148d9875ddd9_20 (e : Evidence) :
    review check_148d9875ddd9_20 e = .conflict ↔ conflictFacts check_148d9875ddd9_20 e :=
  conflict_iff check_148d9875ddd9_20 e
example : tests check_148d9875ddd9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十三条（节选）　禁止电动车在居民住宅楼的楼梯间、楼道等疏散通道、安全出口、消防车通道及其两侧影响通行的区域停放。
直接禁止行为
-/
def check_148d9875ddd9_33 : Rule := ⟨.direct, "", "", "电动车在居民住宅楼的楼梯间、楼道等疏散通道、安全出口、消防车通道及其两侧影响通行的区域停放"⟩
theorem rule_148d9875ddd9_33 (e : Evidence) :
    review check_148d9875ddd9_33 e = .conflict ↔ conflictFacts check_148d9875ddd9_33 e :=
  conflict_iff check_148d9875ddd9_33 e
example : tests check_148d9875ddd9_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
