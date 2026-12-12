import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十三条（节选）　在主要街道和重点区域建（构）筑物的屋顶、门窗、阳台、平台、观景台、外走廊等处不得堆放、吊挂、晾晒有碍市容的物品；
直接禁止行为
-/
def check_8af785fc3947_13 : Rule := ⟨.direct, "在主要街道和重点区域建（构）筑物的屋顶、门窗、阳台、平台、观景台、外走廊等处", "", "堆放、吊挂、晾晒有碍市容的物品"⟩
theorem rule_8af785fc3947_13 (e : Evidence) :
    review check_8af785fc3947_13 e = .conflict ↔ conflictFacts check_8af785fc3947_13 e :=
  conflict_iff check_8af785fc3947_13 e
example : tests check_8af785fc3947_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十四条（节选）　在城市道路两侧以及其他城市公共场地不得擅自搭建建（构）筑物、堆放物料、拉挂条幅、种植农作物等。
擅自行为限制
-/
def check_8af785fc3947_14 : Rule := ⟨.unilateral, "在城市道路两侧以及其他城市公共场地", "擅自", "搭建建（构）筑物、堆放物料、拉挂条幅、种植农作物等"⟩
theorem rule_8af785fc3947_14 (e : Evidence) :
    review check_8af785fc3947_14 e = .conflict ↔ conflictFacts check_8af785fc3947_14 e :=
  conflict_iff check_8af785fc3947_14 e
example : tests check_8af785fc3947_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第三十一条（节选）　在医疗区、文教科研区、机关或者居民住宅区为主的噪声敏感建筑物集中区域内，禁止在夜间和午间进行产生噪声污染的建筑施工作业。
直接禁止行为
-/
def check_8af785fc3947_31 : Rule := ⟨.direct, "在医疗区、文教科研区、机关或者居民住宅区为主的噪声敏感建筑物集中区域内，", "", "在夜间和午间进行产生噪声污染的建筑施工作业"⟩
theorem rule_8af785fc3947_31 (e : Evidence) :
    review check_8af785fc3947_31 e = .conflict ↔ conflictFacts check_8af785fc3947_31 e :=
  conflict_iff check_8af785fc3947_31 e
example : tests check_8af785fc3947_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第十五条（节选）　禁止在山口岩水库内游泳、垂钓。
直接禁止行为
-/
def check_14375d131758_15 : Rule := ⟨.direct, "", "", "在山口岩水库内游泳、垂钓"⟩
theorem rule_14375d131758_15 (e : Evidence) :
    review check_14375d131758_15 e = .conflict ↔ conflictFacts check_14375d131758_15 e :=
  conflict_iff check_14375d131758_15 e
example : tests check_14375d131758_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第十二条（节选）　禁止伪造、变造或者使用伪造、变造的号牌、临时通行标志。
直接禁止行为
-/
def check_4128eb28702e_12 : Rule := ⟨.direct, "", "", "伪造、变造或者使用伪造、变造的号牌、临时通行标志"⟩
theorem rule_4128eb28702e_12 (e : Evidence) :
    review check_4128eb28702e_12 e = .conflict ↔ conflictFacts check_4128eb28702e_12 e :=
  conflict_iff check_4128eb28702e_12 e
example : tests check_4128eb28702e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第十五条（节选）　禁止生产、销售、安装、使用不合格或者国家明令淘汰的雷电防护产品。
直接禁止行为
-/
def check_b44bc086ec0b_15 : Rule := ⟨.direct, "", "", "生产、销售、安装、使用不合格或者国家明令淘汰的雷电防护产品"⟩
theorem rule_b44bc086ec0b_15 (e : Evidence) :
    review check_b44bc086ec0b_15 e = .conflict ↔ conflictFacts check_b44bc086ec0b_15 e :=
  conflict_iff check_b44bc086ec0b_15 e
example : tests check_b44bc086ec0b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
