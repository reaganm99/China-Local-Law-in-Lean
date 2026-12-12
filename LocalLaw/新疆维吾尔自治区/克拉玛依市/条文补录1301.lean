import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第二十四条（节选）　禁止在住宅小区、商住楼内或占用道路、桥梁等公共场所从事犬只销售、养殖、训练、展览、表演等活动。
直接禁止行为
-/
def check_04aa9fbc68e8_24 : Rule := ⟨.direct, "", "", "在住宅小区、商住楼内或占用道路、桥梁等公共场所从事犬只销售、养殖、训练、展览、表演等活动"⟩
theorem rule_04aa9fbc68e8_24 (e : Evidence) :
    review check_04aa9fbc68e8_24 e = .conflict ↔ conflictFacts check_04aa9fbc68e8_24 e :=
  conflict_iff check_04aa9fbc68e8_24 e
example : tests check_04aa9fbc68e8_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第十一条（节选）　禁止在居民小区地下室安装新能源汽车充电桩。
直接禁止行为
-/
def check_d722b24661b9_11 : Rule := ⟨.direct, "", "", "在居民小区地下室安装新能源汽车充电桩"⟩
theorem rule_d722b24661b9_11 (e : Evidence) :
    review check_d722b24661b9_11 e = .conflict ↔ conflictFacts check_d722b24661b9_11 e :=
  conflict_iff check_d722b24661b9_11 e
example : tests check_d722b24661b9_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第十六条（节选）　城市建成区、工业园区内实行集中供热的，禁止新建、改建、扩建燃煤供热锅炉；
直接禁止行为
-/
def check_d3d6930a6fa9_16 : Rule := ⟨.direct, "城市建成区、工业园区内实行集中供热的，", "", "新建、改建、扩建燃煤供热锅炉"⟩
theorem rule_d3d6930a6fa9_16 (e : Evidence) :
    review check_d3d6930a6fa9_16 e = .conflict ↔ conflictFacts check_d3d6930a6fa9_16 e :=
  conflict_iff check_d3d6930a6fa9_16 e
example : tests check_d3d6930a6fa9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第二十五条（节选）　餐饮服务业经营者烧烤食品不得使用散煤作为燃料。
直接禁止行为
-/
def check_d3d6930a6fa9_25 : Rule := ⟨.direct, "餐饮服务业经营者烧烤食品", "", "使用散煤作为燃料"⟩
theorem rule_d3d6930a6fa9_25 (e : Evidence) :
    review check_d3d6930a6fa9_25 e = .conflict ↔ conflictFacts check_d3d6930a6fa9_25 e :=
  conflict_iff check_d3d6930a6fa9_25 e
example : tests check_d3d6930a6fa9_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第二十六条（节选）　任何公民、法人和其他组织不得擅自迁移或者拆除不可移动的石油工业遗产。
擅自行为限制
-/
def check_14f25fe57614_26 : Rule := ⟨.unilateral, "任何公民、法人和其他组织", "擅自", "迁移或者拆除不可移动的石油工业遗产"⟩
theorem rule_14f25fe57614_26 (e : Evidence) :
    review check_14f25fe57614_26 e = .conflict ↔ conflictFacts check_14f25fe57614_26 e :=
  conflict_iff check_14f25fe57614_26 e
example : tests check_14f25fe57614_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
