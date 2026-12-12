import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第十二条（节选）　禁止饲养、繁殖、经营烈性犬和大型犬。
直接禁止行为
-/
def check_057c25c95265_12 : Rule := ⟨.direct, "", "", "饲养、繁殖、经营烈性犬和大型犬"⟩
theorem rule_057c25c95265_12 (e : Evidence) :
    review check_057c25c95265_12 e = .conflict ↔ conflictFacts check_057c25c95265_12 e :=
  conflict_iff check_057c25c95265_12 e
example : tests check_057c25c95265_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第二十七条（节选）　不得虐待、遗弃饲养的犬只；
直接禁止行为
-/
def check_057c25c95265_27 : Rule := ⟨.direct, "", "", "虐待、遗弃饲养的犬只"⟩
theorem rule_057c25c95265_27 (e : Evidence) :
    review check_057c25c95265_27 e = .conflict ↔ conflictFacts check_057c25c95265_27 e :=
  conflict_iff check_057c25c95265_27 e
example : tests check_057c25c95265_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第三十五条（节选）　禁止在居民住宅小区、写字楼、商住楼内或者占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只销售、美容、训练、展览、表演等经营活动。
直接禁止行为
-/
def check_057c25c95265_35 : Rule := ⟨.direct, "", "", "在居民住宅小区、写字楼、商住楼内或者占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只销售、美容、训练、展览、表演等经营活动"⟩
theorem rule_057c25c95265_35 (e : Evidence) :
    review check_057c25c95265_35 e = .conflict ↔ conflictFacts check_057c25c95265_35 e :=
  conflict_iff check_057c25c95265_35 e
example : tests check_057c25c95265_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第三十八条（节选）　收容的犬只不得用于经营活动。
直接禁止行为
-/
def check_057c25c95265_38 : Rule := ⟨.direct, "收容的犬只", "", "用于经营活动"⟩
theorem rule_057c25c95265_38 (e : Evidence) :
    review check_057c25c95265_38 e = .conflict ↔ conflictFacts check_057c25c95265_38 e :=
  conflict_iff check_057c25c95265_38 e
example : tests check_057c25c95265_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十三条（节选）　在城市集中供热管网覆盖区域内，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_6b3f4aedbbce_13 : Rule := ⟨.direct, "在城市集中供热管网覆盖区域内，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_6b3f4aedbbce_13 (e : Evidence) :
    review check_6b3f4aedbbce_13 e = .conflict ↔ conflictFacts check_6b3f4aedbbce_13 e :=
  conflict_iff check_6b3f4aedbbce_13 e
example : tests check_6b3f4aedbbce_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第十一条（节选）　禁止新增农业水土开发项目。
直接禁止行为
-/
def check_e74a124d20f1_11 : Rule := ⟨.direct, "", "", "新增农业水土开发项目"⟩
theorem rule_e74a124d20f1_11 (e : Evidence) :
    review check_e74a124d20f1_11 e = .conflict ↔ conflictFacts check_e74a124d20f1_11 e :=
  conflict_iff check_e74a124d20f1_11 e
example : tests check_e74a124d20f1_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
