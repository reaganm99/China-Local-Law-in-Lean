import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第十条（节选）　重点管理区内个人养犬每户限养一只，不得饲养烈性犬只、禁养的大型犬只。
直接禁止行为
-/
def check_703164445cdc_10 : Rule := ⟨.direct, "重点管理区内个人养犬每户限养一只，", "", "饲养烈性犬只、禁养的大型犬只"⟩
theorem rule_703164445cdc_10 (e : Evidence) :
    review check_703164445cdc_10 e = .conflict ↔ conflictFacts check_703164445cdc_10 e :=
  conflict_iff check_703164445cdc_10 e
example : tests check_703164445cdc_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第十七条（节选）　禁止冒用、伪造、变造、买卖犬只免疫证明、养犬登记证和犬牌。
直接禁止行为
-/
def check_703164445cdc_17 : Rule := ⟨.direct, "", "", "冒用、伪造、变造、买卖犬只免疫证明、养犬登记证和犬牌"⟩
theorem rule_703164445cdc_17 (e : Evidence) :
    review check_703164445cdc_17 e = .conflict ↔ conflictFacts check_703164445cdc_17 e :=
  conflict_iff check_703164445cdc_17 e
example : tests check_703164445cdc_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第二十一条（节选）　城市二次供水设施的运行维护费用计入城市供水价格，不得重复收取城市二次供水设施运行维护费用。
直接禁止行为
-/
def check_8bd34c755d81_21 : Rule := ⟨.direct, "城市二次供水设施的运行维护费用计入城市供水价格，", "", "重复收取城市二次供水设施运行维护费用"⟩
theorem rule_8bd34c755d81_21 (e : Evidence) :
    review check_8bd34c755d81_21 e = .conflict ↔ conflictFacts check_8bd34c755d81_21 e :=
  conflict_iff check_8bd34c755d81_21 e
example : tests check_8bd34c755d81_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第十九条（节选）　城市街道两侧和其他城市公共空间周边的经营者不得超出门、窗进行店外经营、作业或者展示商品；
直接禁止行为
-/
def check_d944cdefc289_19 : Rule := ⟨.direct, "城市街道两侧和其他城市公共空间周边的经营者", "", "超出门、窗进行店外经营、作业或者展示商品"⟩
theorem rule_d944cdefc289_19 (e : Evidence) :
    review check_d944cdefc289_19 e = .conflict ↔ conflictFacts check_d944cdefc289_19 e :=
  conflict_iff check_d944cdefc289_19 e
example : tests check_d944cdefc289_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第四十条（节选）　单位和个人不得擅自减免城市生活垃圾处理费。
擅自行为限制
-/
def check_d944cdefc289_40 : Rule := ⟨.unilateral, "单位和个人", "擅自", "减免城市生活垃圾处理费"⟩
theorem rule_d944cdefc289_40 (e : Evidence) :
    review check_d944cdefc289_40 e = .conflict ↔ conflictFacts check_d944cdefc289_40 e :=
  conflict_iff check_d944cdefc289_40 e
example : tests check_d944cdefc289_40 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第八条（节选）　本市行政区域内禁止制造、销售违反法律法规或者违背公序良俗的祭祀用品。
直接禁止行为
-/
def check_9d5192c0df9d_8 : Rule := ⟨.direct, "本市行政区域内", "", "制造、销售违反法律法规或者违背公序良俗的祭祀用品"⟩
theorem rule_9d5192c0df9d_8 (e : Evidence) :
    review check_9d5192c0df9d_8 e = .conflict ↔ conflictFacts check_9d5192c0df9d_8 e :=
  conflict_iff check_9d5192c0df9d_8 e
example : tests check_9d5192c0df9d_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第十六条（节选）　禁止任何单位和个人露天筛分、焙烧煤矸石。
直接禁止行为
-/
def check_4ebd1e790f6a_16 : Rule := ⟨.direct, "", "", "任何单位和个人露天筛分、焙烧煤矸石"⟩
theorem rule_4ebd1e790f6a_16 (e : Evidence) :
    review check_4ebd1e790f6a_16 e = .conflict ↔ conflictFacts check_4ebd1e790f6a_16 e :=
  conflict_iff check_4ebd1e790f6a_16 e
example : tests check_4ebd1e790f6a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第八条（节选）　其他组织和个人不得以任何形式向社会发布。
直接禁止行为
-/
def check_b8e60fc5a8aa_8 : Rule := ⟨.direct, "其他组织和个人", "", "以任何形式向社会发布"⟩
theorem rule_b8e60fc5a8aa_8 (e : Evidence) :
    review check_b8e60fc5a8aa_8 e = .conflict ↔ conflictFacts check_b8e60fc5a8aa_8 e :=
  conflict_iff check_b8e60fc5a8aa_8 e
example : tests check_b8e60fc5a8aa_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
