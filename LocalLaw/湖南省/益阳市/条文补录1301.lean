import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第十五条（节选）　一级保护山体范围内不得进行影响山体地质地貌、自然景观和人文景观等的开发与利用。
直接禁止行为
-/
def check_0aa0c0866e5c_15 : Rule := ⟨.direct, "一级保护山体范围内", "", "进行影响山体地质地貌、自然景观和人文景观等的开发与利用"⟩
theorem rule_0aa0c0866e5c_15 (e : Evidence) :
    review check_0aa0c0866e5c_15 e = .conflict ↔ conflictFacts check_0aa0c0866e5c_15 e :=
  conflict_iff check_0aa0c0866e5c_15 e
example : tests check_0aa0c0866e5c_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第九条（节选）　在安化黑茶文物保护单位的建设控制地带内新建、改建、扩建建筑物、构筑物和其他设施，不得破坏文物保护单位的环境和历史风貌。
直接禁止行为
-/
def check_7b9782f5cf34_9 : Rule := ⟨.direct, "在安化黑茶文物保护单位的建设控制地带内新建、改建、扩建建筑物、构筑物和其他设施，", "", "破坏文物保护单位的环境和历史风貌"⟩
theorem rule_7b9782f5cf34_9 (e : Evidence) :
    review check_7b9782f5cf34_9 e = .conflict ↔ conflictFacts check_7b9782f5cf34_9 e :=
  conflict_iff check_7b9782f5cf34_9 e
example : tests check_7b9782f5cf34_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十七条（节选）　禁止以歪曲、贬损等方式使用安化黑茶非物质文化遗产。
直接禁止行为
-/
def check_7b9782f5cf34_17 : Rule := ⟨.direct, "", "", "以歪曲、贬损等方式使用安化黑茶非物质文化遗产"⟩
theorem rule_7b9782f5cf34_17 (e : Evidence) :
    review check_7b9782f5cf34_17 e = .conflict ↔ conflictFacts check_7b9782f5cf34_17 e :=
  conflict_iff check_7b9782f5cf34_17 e
example : tests check_7b9782f5cf34_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第十三条（节选）　禁养区内禁止畜禽养殖场、养殖小区、畜禽养殖专业户、水产养殖者从事畜禽、水产养殖活动。
直接禁止行为
-/
def check_dde632f7bb66_13 : Rule := ⟨.direct, "禁养区内", "", "畜禽养殖场、养殖小区、畜禽养殖专业户、水产养殖者从事畜禽、水产养殖活动"⟩
theorem rule_dde632f7bb66_13 (e : Evidence) :
    review check_dde632f7bb66_13 e = .conflict ↔ conflictFacts check_dde632f7bb66_13 e :=
  conflict_iff check_dde632f7bb66_13 e
example : tests check_dde632f7bb66_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第十四条（节选）　水产养殖限养区内严禁投肥投饵养殖。
直接禁止行为
-/
def check_dde632f7bb66_14 : Rule := ⟨.direct, "水产养殖限养区内", "", "投肥投饵养殖"⟩
theorem rule_dde632f7bb66_14 (e : Evidence) :
    review check_dde632f7bb66_14 e = .conflict ↔ conflictFacts check_dde632f7bb66_14 e :=
  conflict_iff check_dde632f7bb66_14 e
example : tests check_dde632f7bb66_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第二十条（节选）　水产养殖者在养殖生产过程中不得使用农药进行清塘。
直接禁止行为
-/
def check_dde632f7bb66_20 : Rule := ⟨.direct, "水产养殖者在养殖生产过程中", "", "使用农药进行清塘"⟩
theorem rule_dde632f7bb66_20 (e : Evidence) :
    review check_dde632f7bb66_20 e = .conflict ↔ conflictFacts check_dde632f7bb66_20 e :=
  conflict_iff check_dde632f7bb66_20 e
example : tests check_dde632f7bb66_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第四十三条（节选）　在水产禁养区内不得从事水产养殖活动。
直接禁止行为
-/
def check_dde632f7bb66_43 : Rule := ⟨.direct, "在水产禁养区内", "", "从事水产养殖活动"⟩
theorem rule_dde632f7bb66_43 (e : Evidence) :
    review check_dde632f7bb66_43 e = .conflict ↔ conflictFacts check_dde632f7bb66_43 e :=
  conflict_iff check_dde632f7bb66_43 e
example : tests check_dde632f7bb66_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十九条（节选）　资江干流和主要支流水域上不得经营餐饮业。
直接禁止行为
-/
def check_3903067399c5_19 : Rule := ⟨.direct, "资江干流和主要支流水域上", "", "经营餐饮业"⟩
theorem rule_3903067399c5_19 (e : Evidence) :
    review check_3903067399c5_19 e = .conflict ↔ conflictFacts check_3903067399c5_19 e :=
  conflict_iff check_3903067399c5_19 e
example : tests check_3903067399c5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
