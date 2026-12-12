import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第十二条（节选）　东风堰遗产核心区域禁止开展与灌溉工程和文物保护无关的建设活动。
直接禁止行为
-/
def check_62cc8d957b21_12 : Rule := ⟨.direct, "东风堰遗产核心区域", "", "开展与灌溉工程和文物保护无关的建设活动"⟩
theorem rule_62cc8d957b21_12 (e : Evidence) :
    review check_62cc8d957b21_12 e = .conflict ↔ conflictFacts check_62cc8d957b21_12 e :=
  conflict_iff check_62cc8d957b21_12 e
example : tests check_62cc8d957b21_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第十九条（节选）　绿心范围内禁止将非经营性用房改作经营用途。
直接禁止行为
-/
def check_d878293bde03_19 : Rule := ⟨.direct, "绿心范围内", "", "将非经营性用房改作经营用途"⟩
theorem rule_d878293bde03_19 (e : Evidence) :
    review check_d878293bde03_19 e = .conflict ↔ conflictFacts check_d878293bde03_19 e :=
  conflict_iff check_d878293bde03_19 e
example : tests check_d878293bde03_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三十六条（节选）　物业服务区域内，禁止擅自改变住宅、车库、绿地或者其他附属设施的使用性质；
擅自行为限制
-/
def check_2aaf9b5d74ea_36 : Rule := ⟨.unilateral, "物业服务区域内，", "擅自", "改变住宅、车库、绿地或者其他附属设施的使用性质"⟩
theorem rule_2aaf9b5d74ea_36 (e : Evidence) :
    review check_2aaf9b5d74ea_36 e = .conflict ↔ conflictFacts check_2aaf9b5d74ea_36 e :=
  conflict_iff check_2aaf9b5d74ea_36 e
example : tests check_2aaf9b5d74ea_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第九条（节选）　禁养区内禁止建设养殖场所开展畜禽、水产养殖活动。
直接禁止行为
-/
def check_5e7772b01814_9 : Rule := ⟨.direct, "禁养区内", "", "建设养殖场所开展畜禽、水产养殖活动"⟩
theorem rule_5e7772b01814_9 (e : Evidence) :
    review check_5e7772b01814_9 e = .conflict ↔ conflictFacts check_5e7772b01814_9 e :=
  conflict_iff check_5e7772b01814_9 e
example : tests check_5e7772b01814_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
