import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第八条（节选）　禁止单位饲养犬只。
直接禁止行为
-/
def check_95e45d76a4ab_8 : Rule := ⟨.direct, "", "", "单位饲养犬只"⟩
theorem rule_95e45d76a4ab_8 (e : Evidence) :
    review check_95e45d76a4ab_8 e = .conflict ↔ conflictFacts check_95e45d76a4ab_8 e :=
  conflict_iff check_95e45d76a4ab_8 e
example : tests check_95e45d76a4ab_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第十五条（节选）　禁止擅自改变用水性质。
擅自行为限制
-/
def check_7c72b167ed04_15 : Rule := ⟨.unilateral, "", "擅自", "改变用水性质"⟩
theorem rule_7c72b167ed04_15 (e : Evidence) :
    review check_7c72b167ed04_15 e = .conflict ↔ conflictFacts check_7c72b167ed04_15 e :=
  conflict_iff check_7c72b167ed04_15 e
example : tests check_7c72b167ed04_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第十八条（节选）　禁止转供城市公共供水。
直接禁止行为
-/
def check_7c72b167ed04_18 : Rule := ⟨.direct, "", "", "转供城市公共供水"⟩
theorem rule_7c72b167ed04_18 (e : Evidence) :
    review check_7c72b167ed04_18 e = .conflict ↔ conflictFacts check_7c72b167ed04_18 e :=
  conflict_iff check_7c72b167ed04_18 e
example : tests check_7c72b167ed04_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第十三条（节选）　禁止在主要街道两侧建筑物的阳台外、窗外、屋顶设置或者堆放有碍市容的物品。
直接禁止行为
-/
def check_d2c355d8f302_13 : Rule := ⟨.direct, "", "", "在主要街道两侧建筑物的阳台外、窗外、屋顶设置或者堆放有碍市容的物品"⟩
theorem rule_d2c355d8f302_13 (e : Evidence) :
    review check_d2c355d8f302_13 e = .conflict ↔ conflictFacts check_d2c355d8f302_13 e :=
  conflict_iff check_d2c355d8f302_13 e
example : tests check_d2c355d8f302_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第六条（节选）　不得利用公益广告变相设计、制作、发布商业信息。
直接禁止行为
-/
def check_966d6c2c0b57_6 : Rule := ⟨.direct, "", "", "利用公益广告变相设计、制作、发布商业信息"⟩
theorem rule_966d6c2c0b57_6 (e : Evidence) :
    review check_966d6c2c0b57_6 e = .conflict ↔ conflictFacts check_966d6c2c0b57_6 e :=
  conflict_iff check_966d6c2c0b57_6 e
example : tests check_966d6c2c0b57_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第十四条（节选）　任何人不得贩卖、收购无产权单位证明的市政设施物资。
直接禁止行为
-/
def check_d42ab9f75bbe_14 : Rule := ⟨.direct, "任何人", "", "贩卖、收购无产权单位证明的市政设施物资"⟩
theorem rule_d42ab9f75bbe_14 (e : Evidence) :
    review check_d42ab9f75bbe_14 e = .conflict ↔ conflictFacts check_d42ab9f75bbe_14 e :=
  conflict_iff check_d42ab9f75bbe_14 e
example : tests check_d42ab9f75bbe_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第十三条（节选）　禁止刻划、涂污、攀爬、损坏纪念塑像、纪念塔、护碑亭等纪念设施。
直接禁止行为
-/
def check_a37af1cb31b6_13 : Rule := ⟨.direct, "", "", "刻划、涂污、攀爬、损坏纪念塑像、纪念塔、护碑亭等纪念设施"⟩
theorem rule_a37af1cb31b6_13 (e : Evidence) :
    review check_a37af1cb31b6_13 e = .conflict ↔ conflictFacts check_a37af1cb31b6_13 e :=
  conflict_iff check_a37af1cb31b6_13 e
example : tests check_a37af1cb31b6_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二十五条（节选）　在雨水、污水分流地区，不得将污水排入雨水管网。
直接禁止行为
-/
def check_d69535dbb2d1_25 : Rule := ⟨.direct, "在雨水、污水分流地区，", "", "将污水排入雨水管网"⟩
theorem rule_d69535dbb2d1_25 (e : Evidence) :
    review check_d69535dbb2d1_25 e = .conflict ↔ conflictFacts check_d69535dbb2d1_25 e :=
  conflict_iff check_d69535dbb2d1_25 e
example : tests check_d69535dbb2d1_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十一条（节选）　禁止引进、新建、扩建等不符合产业政策、不符合环境准入条件以及列入产业准入负面清单的产业、企业和项目。
直接禁止行为
-/
def check_5aec7c0eed10_11 : Rule := ⟨.direct, "", "", "引进、新建、扩建等不符合产业政策、不符合环境准入条件以及列入产业准入负面清单的产业、企业和项目"⟩
theorem rule_5aec7c0eed10_11 (e : Evidence) :
    review check_5aec7c0eed10_11 e = .conflict ↔ conflictFacts check_5aec7c0eed10_11 e :=
  conflict_iff check_5aec7c0eed10_11 e
example : tests check_5aec7c0eed10_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第十五条（节选）　禁止刻划、涂污、攀爬、损坏纪念碑、生铁铸像和室外展墙等设施。
直接禁止行为
-/
def check_97fb5d52596e_15 : Rule := ⟨.direct, "", "", "刻划、涂污、攀爬、损坏纪念碑、生铁铸像和室外展墙等设施"⟩
theorem rule_97fb5d52596e_15 (e : Evidence) :
    review check_97fb5d52596e_15 e = .conflict ↔ conflictFacts check_97fb5d52596e_15 e :=
  conflict_iff check_97fb5d52596e_15 e
example : tests check_97fb5d52596e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第十六条（节选）　禁止歪曲、丑化、亵渎、否定中国共产党领导矿工进行抗日斗争英勇事迹和精神。
直接禁止行为
-/
def check_97fb5d52596e_16 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、否定中国共产党领导矿工进行抗日斗争英勇事迹和精神"⟩
theorem rule_97fb5d52596e_16 (e : Evidence) :
    review check_97fb5d52596e_16 e = .conflict ↔ conflictFacts check_97fb5d52596e_16 e :=
  conflict_iff check_97fb5d52596e_16 e
example : tests check_97fb5d52596e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
