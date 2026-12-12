import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第十二条（节选）　建立健全服务中断的预警机制，不得违法拒绝或者中断服务。
直接禁止行为
-/
def check_61756dabb70e_12 : Rule := ⟨.direct, "建立健全服务中断的预警机制，", "", "违法拒绝或者中断服务"⟩
theorem rule_61756dabb70e_12 (e : Evidence) :
    review check_61756dabb70e_12 e = .conflict ↔ conflictFacts check_61756dabb70e_12 e :=
  conflict_iff check_61756dabb70e_12 e
example : tests check_61756dabb70e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第十一条（节选）　重点管理区内，禁止个人饲养烈性犬、大型犬。
直接禁止行为
-/
def check_97f30cab418c_11 : Rule := ⟨.direct, "重点管理区内，", "", "个人饲养烈性犬、大型犬"⟩
theorem rule_97f30cab418c_11 (e : Evidence) :
    review check_97f30cab418c_11 e = .conflict ↔ conflictFacts check_97f30cab418c_11 e :=
  conflict_iff check_97f30cab418c_11 e
example : tests check_97f30cab418c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第二十九条（节选）　鼓励相关行业协会、动物保护组织等社会组织收留、领养无主犬只，但收留、领养的犬只不得用于经营。
直接禁止行为
-/
def check_97f30cab418c_29 : Rule := ⟨.direct, "鼓励相关行业协会、动物保护组织等社会组织收留、领养无主犬只，但收留、领养的犬只", "", "用于经营"⟩
theorem rule_97f30cab418c_29 (e : Evidence) :
    review check_97f30cab418c_29 e = .conflict ↔ conflictFacts check_97f30cab418c_29 e :=
  conflict_iff check_97f30cab418c_29 e
example : tests check_97f30cab418c_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第三十二条（节选）　禁止在重点管理区内从事犬类经营性养殖活动。
直接禁止行为
-/
def check_97f30cab418c_32 : Rule := ⟨.direct, "", "", "在重点管理区内从事犬类经营性养殖活动"⟩
theorem rule_97f30cab418c_32 (e : Evidence) :
    review check_97f30cab418c_32 e = .conflict ↔ conflictFacts check_97f30cab418c_32 e :=
  conflict_iff check_97f30cab418c_32 e
example : tests check_97f30cab418c_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第二十一条（节选）　城乡一体供水、区域规模供水管网覆盖区域内，不得擅自新建公共供水工程。
擅自行为限制
-/
def check_6ff258f3d1be_21 : Rule := ⟨.unilateral, "城乡一体供水、区域规模供水管网覆盖区域内，", "擅自", "新建公共供水工程"⟩
theorem rule_6ff258f3d1be_21 (e : Evidence) :
    review check_6ff258f3d1be_21 e = .conflict ↔ conflictFacts check_6ff258f3d1be_21 e :=
  conflict_iff check_6ff258f3d1be_21 e
example : tests check_6ff258f3d1be_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第十条（节选）　严格控制新增宅基地占用农用地特别是耕地，禁止占用永久基本农田。
直接禁止行为
-/
def check_ae117bee136b_10 : Rule := ⟨.direct, "严格控制新增宅基地占用农用地特别是耕地，", "", "占用永久基本农田"⟩
theorem rule_ae117bee136b_10 (e : Evidence) :
    review check_ae117bee136b_10 e = .conflict ↔ conflictFacts check_ae117bee136b_10 e :=
  conflict_iff check_ae117bee136b_10 e
example : tests check_ae117bee136b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第二十条（节选）　禁止擅自堵塞、占压、拆卸、移动、挖掘或者破坏城市公共排水设施。
擅自行为限制
-/
def check_9ddf1a8e5ec8_20 : Rule := ⟨.unilateral, "", "擅自", "堵塞、占压、拆卸、移动、挖掘或者破坏城市公共排水设施"⟩
theorem rule_9ddf1a8e5ec8_20 (e : Evidence) :
    review check_9ddf1a8e5ec8_20 e = .conflict ↔ conflictFacts check_9ddf1a8e5ec8_20 e :=
  conflict_iff check_9ddf1a8e5ec8_20 e
example : tests check_9ddf1a8e5ec8_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第九条（节选）　禁止随意抛撒、倾倒、堆放、焚烧、填埋旅游垃圾。
直接禁止行为
-/
def check_258bd5866c6b_9 : Rule := ⟨.direct, "", "", "随意抛撒、倾倒、堆放、焚烧、填埋旅游垃圾"⟩
theorem rule_258bd5866c6b_9 (e : Evidence) :
    review check_258bd5866c6b_9 e = .conflict ↔ conflictFacts check_258bd5866c6b_9 e :=
  conflict_iff check_258bd5866c6b_9 e
example : tests check_258bd5866c6b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第十一条（节选）　禁止将疫木调出疫区。
直接禁止行为
-/
def check_18ad8f5e61a1_11 : Rule := ⟨.direct, "", "", "将疫木调出疫区"⟩
theorem rule_18ad8f5e61a1_11 (e : Evidence) :
    review check_18ad8f5e61a1_11 e = .conflict ↔ conflictFacts check_18ad8f5e61a1_11 e :=
  conflict_iff check_18ad8f5e61a1_11 e
example : tests check_18ad8f5e61a1_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第三条（节选）　禁止任何组织或者个人用任何方式侵占或者破坏河道砂石资源。
直接禁止行为
-/
def check_5d04df693b27_3 : Rule := ⟨.direct, "", "", "任何组织或者个人用任何方式侵占或者破坏河道砂石资源"⟩
theorem rule_5d04df693b27_3 (e : Evidence) :
    review check_5d04df693b27_3 e = .conflict ↔ conflictFacts check_5d04df693b27_3 e :=
  conflict_iff check_5d04df693b27_3 e
example : tests check_5d04df693b27_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第十四条（节选）　禁止在禁采区或者禁采期从事采砂活动。
直接禁止行为
-/
def check_5d04df693b27_14 : Rule := ⟨.direct, "", "", "在禁采区或者禁采期从事采砂活动"⟩
theorem rule_5d04df693b27_14 (e : Evidence) :
    review check_5d04df693b27_14 e = .conflict ↔ conflictFacts check_5d04df693b27_14 e :=
  conflict_iff check_5d04df693b27_14 e
example : tests check_5d04df693b27_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第二十二条（节选）　禁止伪造、变造、涂改河道采砂许可证。
直接禁止行为
-/
def check_5d04df693b27_22 : Rule := ⟨.direct, "", "", "伪造、变造、涂改河道采砂许可证"⟩
theorem rule_5d04df693b27_22 (e : Evidence) :
    review check_5d04df693b27_22 e = .conflict ↔ conflictFacts check_5d04df693b27_22 e :=
  conflict_iff check_5d04df693b27_22 e
example : tests check_5d04df693b27_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第十八条（节选）　禁止向未成年人销售烟草制品。
直接禁止行为
-/
def check_1d40e6196a55_18 : Rule := ⟨.direct, "", "", "向未成年人销售烟草制品"⟩
theorem rule_1d40e6196a55_18 (e : Evidence) :
    review check_1d40e6196a55_18 e = .conflict ↔ conflictFacts check_1d40e6196a55_18 e :=
  conflict_iff check_1d40e6196a55_18 e
example : tests check_1d40e6196a55_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
