import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第十二条（节选）　网格员依法履行职责的行为受法律保护，任何单位和个人不得阻碍网格员依法开展工作。
直接禁止行为
-/
def check_d6dd2227706e_12 : Rule := ⟨.direct, "网格员依法履行职责的行为受法律保护，任何单位和个人", "", "阻碍网格员依法开展工作"⟩
theorem rule_d6dd2227706e_12 (e : Evidence) :
    review check_d6dd2227706e_12 e = .conflict ↔ conflictFacts check_d6dd2227706e_12 e :=
  conflict_iff check_d6dd2227706e_12 e
example : tests check_d6dd2227706e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第三十六条（节选）　一般保护的历史风貌建筑，不得改变建筑的外部造型、色彩和重要饰面材料。
直接禁止行为
-/
def check_05671ee0ffd9_36 : Rule := ⟨.direct, "一般保护的历史风貌建筑，", "", "改变建筑的外部造型、色彩和重要饰面材料"⟩
theorem rule_05671ee0ffd9_36 (e : Evidence) :
    review check_05671ee0ffd9_36 e = .conflict ↔ conflictFacts check_05671ee0ffd9_36 e :=
  conflict_iff check_05671ee0ffd9_36 e
example : tests check_05671ee0ffd9_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第十九条（节选）　禁止占用城市道路开展棋牌等娱乐活动。
直接禁止行为
-/
def check_e4c724de63d9_19 : Rule := ⟨.direct, "", "", "占用城市道路开展棋牌等娱乐活动"⟩
theorem rule_e4c724de63d9_19 (e : Evidence) :
    review check_e4c724de63d9_19 e = .conflict ↔ conflictFacts check_e4c724de63d9_19 e :=
  conflict_iff check_e4c724de63d9_19 e
example : tests check_e4c724de63d9_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二十条（节选）　商场、商店、餐饮服务业门店等的经营者不得超出门窗、外墙摆卖物品或者进行其他经营活动。
直接禁止行为
-/
def check_e4c724de63d9_20 : Rule := ⟨.direct, "商场、商店、餐饮服务业门店等的经营者", "", "超出门窗、外墙摆卖物品或者进行其他经营活动"⟩
theorem rule_e4c724de63d9_20 (e : Evidence) :
    review check_e4c724de63d9_20 e = .conflict ↔ conflictFacts check_e4c724de63d9_20 e :=
  conflict_iff check_e4c724de63d9_20 e
example : tests check_e4c724de63d9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二十七条（节选）　施工工地外不得堆放物料、机具和废弃物等；
直接禁止行为
-/
def check_e4c724de63d9_27 : Rule := ⟨.direct, "施工工地外", "", "堆放物料、机具和废弃物等"⟩
theorem rule_e4c724de63d9_27 (e : Evidence) :
    review check_e4c724de63d9_27 e = .conflict ↔ conflictFacts check_e4c724de63d9_27 e :=
  conflict_iff check_e4c724de63d9_27 e
example : tests check_e4c724de63d9_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第三十三条（节选）　不得在居民住宅区、学校、医院、机关等噪声敏感建筑物周围产生社会生活噪声污染。
直接禁止行为
-/
def check_e4c724de63d9_33 : Rule := ⟨.direct, "", "", "在居民住宅区、学校、医院、机关等噪声敏感建筑物周围产生社会生活噪声污染"⟩
theorem rule_e4c724de63d9_33 (e : Evidence) :
    review check_e4c724de63d9_33 e = .conflict ↔ conflictFacts check_e4c724de63d9_33 e :=
  conflict_iff check_e4c724de63d9_33 e
example : tests check_e4c724de63d9_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
