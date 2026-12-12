import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第十四条（节选）　不得超范围、超剂量使用农业投入品。
直接禁止行为
-/
def check_44f21b9e8bee_14 : Rule := ⟨.direct, "", "", "超范围、超剂量使用农业投入品"⟩
theorem rule_44f21b9e8bee_14 (e : Evidence) :
    review check_44f21b9e8bee_14 e = .conflict ↔ conflictFacts check_44f21b9e8bee_14 e :=
  conflict_iff check_44f21b9e8bee_14 e
example : tests check_44f21b9e8bee_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第二十三条（节选）　融合发展项目、活动和措施，均不得损害乐陵金丝小枣枣树资源、生态环境及其承载的文化价值。
直接禁止行为
-/
def check_44f21b9e8bee_23 : Rule := ⟨.direct, "融合发展项目、活动和措施，均", "", "损害乐陵金丝小枣枣树资源、生态环境及其承载的文化价值"⟩
theorem rule_44f21b9e8bee_23 (e : Evidence) :
    review check_44f21b9e8bee_23 e = .conflict ↔ conflictFacts check_44f21b9e8bee_23 e :=
  conflict_iff check_44f21b9e8bee_23 e
example : tests check_44f21b9e8bee_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第十二条（节选）　重点管理区内禁止饲养烈性犬和大型犬。
直接禁止行为
-/
def check_8d0b85326c95_12 : Rule := ⟨.direct, "重点管理区内", "", "饲养烈性犬和大型犬"⟩
theorem rule_8d0b85326c95_12 (e : Evidence) :
    review check_8d0b85326c95_12 e = .conflict ↔ conflictFacts check_8d0b85326c95_12 e :=
  conflict_iff check_8d0b85326c95_12 e
example : tests check_8d0b85326c95_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第三十条（节选）　禁止在重点管理区内从事犬只经营性养殖和禁养犬只的销售活动。
直接禁止行为
-/
def check_8d0b85326c95_30 : Rule := ⟨.direct, "", "", "在重点管理区内从事犬只经营性养殖和禁养犬只的销售活动"⟩
theorem rule_8d0b85326c95_30 (e : Evidence) :
    review check_8d0b85326c95_30 e = .conflict ↔ conflictFacts check_8d0b85326c95_30 e :=
  conflict_iff check_8d0b85326c95_30 e
example : tests check_8d0b85326c95_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第三十四条（节选）　鼓励涉犬行业协会、合法动物保护组织等社会团体依法收留、领养、救助犬只，但不得用于经营活动。
直接禁止行为
-/
def check_8d0b85326c95_34 : Rule := ⟨.direct, "鼓励涉犬行业协会、合法动物保护组织等社会团体依法收留、领养、救助犬只，但", "", "用于经营活动"⟩
theorem rule_8d0b85326c95_34 (e : Evidence) :
    review check_8d0b85326c95_34 e = .conflict ↔ conflictFacts check_8d0b85326c95_34 e :=
  conflict_iff check_8d0b85326c95_34 e
example : tests check_8d0b85326c95_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第三十二条（节选）　禁止擅自将自建设施供水管网系统与城乡公共供水管网系统连接；
擅自行为限制
-/
def check_85f4f6db0340_32 : Rule := ⟨.unilateral, "", "擅自", "将自建设施供水管网系统与城乡公共供水管网系统连接"⟩
theorem rule_85f4f6db0340_32 (e : Evidence) :
    review check_85f4f6db0340_32 e = .conflict ↔ conflictFacts check_85f4f6db0340_32 e :=
  conflict_iff check_85f4f6db0340_32 e
example : tests check_85f4f6db0340_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第十八条（节选）　在文物保护单位的建设控制地带内，禁止建设、经营易燃、易爆、有腐蚀、有污染的工程和项目；
直接禁止行为
-/
def check_493a620375db_18 : Rule := ⟨.direct, "在文物保护单位的建设控制地带内，", "", "建设、经营易燃、易爆、有腐蚀、有污染的工程和项目"⟩
theorem rule_493a620375db_18 (e : Evidence) :
    review check_493a620375db_18 e = .conflict ↔ conflictFacts check_493a620375db_18 e :=
  conflict_iff check_493a620375db_18 e
example : tests check_493a620375db_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
