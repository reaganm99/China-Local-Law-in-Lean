import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第十六条（节选）　饮用水水源水域沿岸两侧纵深各50米的农用地，禁止施用农药、化肥和除草剂。
直接禁止行为
-/
def check_14f6752e9731_16 : Rule := ⟨.direct, "饮用水水源水域沿岸两侧纵深各50米的农用地，", "", "施用农药、化肥和除草剂"⟩
theorem rule_14f6752e9731_16 (e : Evidence) :
    review check_14f6752e9731_16 e = .conflict ↔ conflictFacts check_14f6752e9731_16 e :=
  conflict_iff check_14f6752e9731_16 e
example : tests check_14f6752e9731_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文节选
第六条（节选）　禁止饲养列入禁养犬名录的犬只。
直接禁止行为
-/
def check_f3eb0da1cca9_6 : Rule := ⟨.direct, "", "", "饲养列入禁养犬名录的犬只"⟩
theorem rule_f3eb0da1cca9_6 (e : Evidence) :
    review check_f3eb0da1cca9_6 e = .conflict ↔ conflictFacts check_f3eb0da1cca9_6 e :=
  conflict_iff check_f3eb0da1cca9_6 e
example : tests check_f3eb0da1cca9_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第十一条（节选）　城市新区的开发和旧城区的改建，不得在通风廊道上新建高层建筑群及其他影响大气扩散条件的项目。
直接禁止行为
-/
def check_63f46cd41419_11 : Rule := ⟨.direct, "城市新区的开发和旧城区的改建，", "", "在通风廊道上新建高层建筑群及其他影响大气扩散条件的项目"⟩
theorem rule_63f46cd41419_11 (e : Evidence) :
    review check_63f46cd41419_11 e = .conflict ↔ conflictFacts check_63f46cd41419_11 e :=
  conflict_iff check_63f46cd41419_11 e
example : tests check_63f46cd41419_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第二十九条（节选）　禁止任何单位和个人通过下水管道、地沟排放油烟。
直接禁止行为
-/
def check_63f46cd41419_29 : Rule := ⟨.direct, "", "", "任何单位和个人通过下水管道、地沟排放油烟"⟩
theorem rule_63f46cd41419_29 (e : Evidence) :
    review check_63f46cd41419_29 e = .conflict ↔ conflictFacts check_63f46cd41419_29 e :=
  conflict_iff check_63f46cd41419_29 e
example : tests check_63f46cd41419_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第三十一条（节选）　禁止露天焚烧沥青、油毡、橡胶、塑料、皮革、电子废弃物、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_63f46cd41419_31 : Rule := ⟨.direct, "", "", "露天焚烧沥青、油毡、橡胶、塑料、皮革、电子废弃物、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_63f46cd41419_31 (e : Evidence) :
    review check_63f46cd41419_31 e = .conflict ↔ conflictFacts check_63f46cd41419_31 e :=
  conflict_iff check_63f46cd41419_31 e
example : tests check_63f46cd41419_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第十三条（节选）　餐饮服务提供者和餐饮配送服务提供者不得无偿或者变相无偿向消费者提供列入国家限制一次性消费品名录的用品。
直接禁止行为
-/
def check_cbaa54626751_13 : Rule := ⟨.direct, "餐饮服务提供者和餐饮配送服务提供者", "", "无偿或者变相无偿向消费者提供列入国家限制一次性消费品名录的用品"⟩
theorem rule_cbaa54626751_13 (e : Evidence) :
    review check_cbaa54626751_13 e = .conflict ↔ conflictFacts check_cbaa54626751_13 e :=
  conflict_iff check_cbaa54626751_13 e
example : tests check_cbaa54626751_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二十五条（节选）　禁止将餐厨垃圾及其加工物用于食品生产加工；
直接禁止行为
-/
def check_cbaa54626751_25 : Rule := ⟨.direct, "", "", "将餐厨垃圾及其加工物用于食品生产加工"⟩
theorem rule_cbaa54626751_25 (e : Evidence) :
    review check_cbaa54626751_25 e = .conflict ↔ conflictFacts check_cbaa54626751_25 e :=
  conflict_iff check_cbaa54626751_25 e
example : tests check_cbaa54626751_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
