import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_689b32c685c6_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_689b32c685c6_4 (e : Evidence) :
    review check_689b32c685c6_4 e = .conflict ↔ conflictFacts check_689b32c685c6_4 e :=
  conflict_iff check_689b32c685c6_4 e
example : tests check_689b32c685c6_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第二十二条（节选）　禁止在品清湖生态环境保护范围内从事畜禽养殖。
直接禁止行为
-/
def check_413127287423_22 : Rule := ⟨.direct, "", "", "在品清湖生态环境保护范围内从事畜禽养殖"⟩
theorem rule_413127287423_22 (e : Evidence) :
    review check_413127287423_22 e = .conflict ↔ conflictFacts check_413127287423_22 e :=
  conflict_iff check_413127287423_22 e
example : tests check_413127287423_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第二十一条（节选）　禁止在城市道路和公共场所的护栏、路牌、电杆、路灯杆、树木、绿篱、外墙等设施上吊挂、设置、晾晒有碍市容的物品。
直接禁止行为
-/
def check_54e14f82404f_21 : Rule := ⟨.direct, "", "", "在城市道路和公共场所的护栏、路牌、电杆、路灯杆、树木、绿篱、外墙等设施上吊挂、设置、晾晒有碍市容的物品"⟩
theorem rule_54e14f82404f_21 (e : Evidence) :
    review check_54e14f82404f_21 e = .conflict ↔ conflictFacts check_54e14f82404f_21 e :=
  conflict_iff check_54e14f82404f_21 e
example : tests check_54e14f82404f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第二十二条（节选）　城市道路两侧及其他公共场所周围商场、门店的经营者不得超出经营场所的门、窗、外墙经营。
直接禁止行为
-/
def check_54e14f82404f_22 : Rule := ⟨.direct, "城市道路两侧及其他公共场所周围商场、门店的经营者", "", "超出经营场所的门、窗、外墙经营"⟩
theorem rule_54e14f82404f_22 (e : Evidence) :
    review check_54e14f82404f_22 e = .conflict ↔ conflictFacts check_54e14f82404f_22 e :=
  conflict_iff check_54e14f82404f_22 e
example : tests check_54e14f82404f_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第二十条（节选）　施工现场铺贴各类瓷砖、石板材等装饰块件的，禁止采用干式方法进行切割。
直接禁止行为
-/
def check_6f3808e8ec6e_20 : Rule := ⟨.direct, "施工现场铺贴各类瓷砖、石板材等装饰块件的，", "", "采用干式方法进行切割"⟩
theorem rule_6f3808e8ec6e_20 (e : Evidence) :
    review check_6f3808e8ec6e_20 e = .conflict ↔ conflictFacts check_6f3808e8ec6e_20 e :=
  conflict_iff check_6f3808e8ec6e_20 e
example : tests check_6f3808e8ec6e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第三条（节选）　禁止任何单位和个人用任何手段侵占或者破坏海砂资源。
直接禁止行为
-/
def check_6e496d53be81_3 : Rule := ⟨.direct, "", "", "任何单位和个人用任何手段侵占或者破坏海砂资源"⟩
theorem rule_6e496d53be81_3 (e : Evidence) :
    review check_6e496d53be81_3 e = .conflict ↔ conflictFacts check_6e496d53be81_3 e :=
  conflict_iff check_6e496d53be81_3 e
example : tests check_6e496d53be81_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第十条（节选）　禁止任何单位和个人开采海岸带范围内的海砂资源。
直接禁止行为
-/
def check_6e496d53be81_10 : Rule := ⟨.direct, "", "", "任何单位和个人开采海岸带范围内的海砂资源"⟩
theorem rule_6e496d53be81_10 (e : Evidence) :
    review check_6e496d53be81_10 e = .conflict ↔ conflictFacts check_6e496d53be81_10 e :=
  conflict_iff check_6e496d53be81_10 e
example : tests check_6e496d53be81_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第十六条（节选）　禁止在台风等恶劣天气期间从事海砂开采活动。
直接禁止行为
-/
def check_6e496d53be81_16 : Rule := ⟨.direct, "", "", "在台风等恶劣天气期间从事海砂开采活动"⟩
theorem rule_6e496d53be81_16 (e : Evidence) :
    review check_6e496d53be81_16 e = .conflict ↔ conflictFacts check_6e496d53be81_16 e :=
  conflict_iff check_6e496d53be81_16 e
example : tests check_6e496d53be81_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第十七条（节选）　新建架空电力线路不得跨越储存易燃、易爆物品仓库的区域；
直接禁止行为
-/
def check_0a0db946e73b_17 : Rule := ⟨.direct, "新建架空电力线路", "", "跨越储存易燃、易爆物品仓库的区域"⟩
theorem rule_0a0db946e73b_17 (e : Evidence) :
    review check_0a0db946e73b_17 e = .conflict ↔ conflictFacts check_0a0db946e73b_17 e :=
  conflict_iff check_0a0db946e73b_17 e
example : tests check_0a0db946e73b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第二十六条（节选）　禁止以歪曲、贬损、丑化等不当方式利用红色资源。
直接禁止行为
-/
def check_af3e5da15d36_26 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化等不当方式利用红色资源"⟩
theorem rule_af3e5da15d36_26 (e : Evidence) :
    review check_af3e5da15d36_26 e = .conflict ↔ conflictFacts check_af3e5da15d36_26 e :=
  conflict_iff check_af3e5da15d36_26 e
example : tests check_af3e5da15d36_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
