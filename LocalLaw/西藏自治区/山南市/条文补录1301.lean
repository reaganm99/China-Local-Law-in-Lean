import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二十三条（节选）　任何单位和个人不得擅自占用城市绿化用地；
擅自行为限制
-/
def check_45e070625b82_23 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "占用城市绿化用地"⟩
theorem rule_45e070625b82_23 (e : Evidence) :
    review check_45e070625b82_23 e = .conflict ↔ conflictFacts check_45e070625b82_23 e :=
  conflict_iff check_45e070625b82_23 e
example : tests check_45e070625b82_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第三十四条（节选）　任何单位和个人，不得扰乱、阻碍砂石料矿山地质环境保护与治理恢复工作；
直接禁止行为
-/
def check_ad216f7c397d_34 : Rule := ⟨.direct, "任何单位和个人，", "", "扰乱、阻碍砂石料矿山地质环境保护与治理恢复工作"⟩
theorem rule_ad216f7c397d_34 (e : Evidence) :
    review check_ad216f7c397d_34 e = .conflict ↔ conflictFacts check_ad216f7c397d_34 e :=
  conflict_iff check_ad216f7c397d_34 e
example : tests check_ad216f7c397d_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第二十四条（节选）　在不可移动红色文化资源的保护范围内进行工程建设，不得破坏红色文化资源的历史风貌；
直接禁止行为
-/
def check_5b6f965d9a34_24 : Rule := ⟨.direct, "在不可移动红色文化资源的保护范围内进行工程建设，", "", "破坏红色文化资源的历史风貌"⟩
theorem rule_5b6f965d9a34_24 (e : Evidence) :
    review check_5b6f965d9a34_24 e = .conflict ↔ conflictFacts check_5b6f965d9a34_24 e :=
  conflict_iff check_5b6f965d9a34_24 e
example : tests check_5b6f965d9a34_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第十八条（节选）　在羊卓雍错保护范围内，禁止新建排污口。
直接禁止行为
-/
def check_0a781e34c219_18 : Rule := ⟨.direct, "在羊卓雍错保护范围内，", "", "新建排污口"⟩
theorem rule_0a781e34c219_18 (e : Evidence) :
    review check_0a781e34c219_18 e = .conflict ↔ conflictFacts check_0a781e34c219_18 e :=
  conflict_iff check_0a781e34c219_18 e
example : tests check_0a781e34c219_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十一条（节选）　禁止在禁渔区、禁渔期进行捕捞。
直接禁止行为
-/
def check_c45053ce1cc2_21 : Rule := ⟨.direct, "", "", "在禁渔区、禁渔期进行捕捞"⟩
theorem rule_c45053ce1cc2_21 (e : Evidence) :
    review check_c45053ce1cc2_21 e = .conflict ↔ conflictFacts check_c45053ce1cc2_21 e :=
  conflict_iff check_c45053ce1cc2_21 e
example : tests check_c45053ce1cc2_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十三条（节选）　禁止在水土流失严重、生态脆弱的区域开展基础设施建设、矿产资源开发等可能造成水土流失的生产建设活动。
直接禁止行为
-/
def check_c45053ce1cc2_23 : Rule := ⟨.direct, "", "", "在水土流失严重、生态脆弱的区域开展基础设施建设、矿产资源开发等可能造成水土流失的生产建设活动"⟩
theorem rule_c45053ce1cc2_23 (e : Evidence) :
    review check_c45053ce1cc2_23 e = .conflict ↔ conflictFacts check_c45053ce1cc2_23 e :=
  conflict_iff check_c45053ce1cc2_23 e
example : tests check_c45053ce1cc2_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十四条（节选）　禁止在流域河湖管理范围内倾倒、填埋、堆放、弃置、处理、贮存固体废物。
直接禁止行为
-/
def check_c45053ce1cc2_34 : Rule := ⟨.direct, "", "", "在流域河湖管理范围内倾倒、填埋、堆放、弃置、处理、贮存固体废物"⟩
theorem rule_c45053ce1cc2_34 (e : Evidence) :
    review check_c45053ce1cc2_34 e = .conflict ↔ conflictFacts check_c45053ce1cc2_34 e :=
  conflict_iff check_c45053ce1cc2_34 e
example : tests check_c45053ce1cc2_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
