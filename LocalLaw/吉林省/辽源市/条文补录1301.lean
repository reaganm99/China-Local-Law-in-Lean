import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第九条（节选）　禁止饲养烈性犬只和大型犬只。
直接禁止行为
-/
def check_3d12b3eb342e_9 : Rule := ⟨.direct, "", "", "饲养烈性犬只和大型犬只"⟩
theorem rule_3d12b3eb342e_9 (e : Evidence) :
    review check_3d12b3eb342e_9 e = .conflict ↔ conflictFacts check_3d12b3eb342e_9 e :=
  conflict_iff check_3d12b3eb342e_9 e
example : tests check_3d12b3eb342e_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第三十条（节选）　犬只尸体应进行无害化处理，任何个人或单位不得随意丢弃。
直接禁止行为
-/
def check_3d12b3eb342e_30 : Rule := ⟨.direct, "犬只尸体应进行无害化处理，任何个人或单位", "", "随意丢弃"⟩
theorem rule_3d12b3eb342e_30 (e : Evidence) :
    review check_3d12b3eb342e_30 e = .conflict ↔ conflictFacts check_3d12b3eb342e_30 e :=
  conflict_iff check_3d12b3eb342e_30 e
example : tests check_3d12b3eb342e_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第十条（节选）　供热工程的建设用地及空间，任何单位和个人不得擅自占用或改变用途。
擅自行为限制
-/
def check_8899824e13c3_10 : Rule := ⟨.unilateral, "供热工程的建设用地及空间，任何单位和个人", "擅自", "占用或改变用途"⟩
theorem rule_8899824e13c3_10 (e : Evidence) :
    review check_8899824e13c3_10 e = .conflict ↔ conflictFacts check_8899824e13c3_10 e :=
  conflict_iff check_8899824e13c3_10 e
example : tests check_8899824e13c3_10 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第二十三条（节选）　在一级保护区内禁止新建、改建、扩建住宅房屋。
直接禁止行为
-/
def check_84ac870ae1df_23 : Rule := ⟨.direct, "在一级保护区内", "", "新建、改建、扩建住宅房屋"⟩
theorem rule_84ac870ae1df_23 (e : Evidence) :
    review check_84ac870ae1df_23 e = .conflict ↔ conflictFacts check_84ac870ae1df_23 e :=
  conflict_iff check_84ac870ae1df_23 e
example : tests check_84ac870ae1df_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第二十九条（节选）　不得在采收、存储、加工环节中使用危害柞蚕产品质量的方法和措施。
直接禁止行为
-/
def check_70e8aa592c56_29 : Rule := ⟨.direct, "", "", "在采收、存储、加工环节中使用危害柞蚕产品质量的方法和措施"⟩
theorem rule_70e8aa592c56_29 (e : Evidence) :
    review check_70e8aa592c56_29 e = .conflict ↔ conflictFacts check_70e8aa592c56_29 e :=
  conflict_iff check_70e8aa592c56_29 e
example : tests check_70e8aa592c56_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第三十一条（节选）　禁止在柞蚕产品生产经营中掺杂掺假、以假充真、以次充好或者以不合格产品冒充合格产品。
直接禁止行为
-/
def check_70e8aa592c56_31 : Rule := ⟨.direct, "", "", "在柞蚕产品生产经营中掺杂掺假、以假充真、以次充好或者以不合格产品冒充合格产品"⟩
theorem rule_70e8aa592c56_31 (e : Evidence) :
    review check_70e8aa592c56_31 e = .conflict ↔ conflictFacts check_70e8aa592c56_31 e :=
  conflict_iff check_70e8aa592c56_31 e
example : tests check_70e8aa592c56_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第十三条（节选）　河道管理相邻区内不得弃置、掩埋动物尸体；
直接禁止行为
-/
def check_5e7102f40bf4_13 : Rule := ⟨.direct, "河道管理相邻区内", "", "弃置、掩埋动物尸体"⟩
theorem rule_5e7102f40bf4_13 (e : Evidence) :
    review check_5e7102f40bf4_13 e = .conflict ↔ conflictFacts check_5e7102f40bf4_13 e :=
  conflict_iff check_5e7102f40bf4_13 e
example : tests check_5e7102f40bf4_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第十条（节选）　禁养区内不得违法新建、扩建畜禽养殖场、养殖小区。
直接禁止行为
-/
def check_a357b84ef0d0_10 : Rule := ⟨.direct, "禁养区内", "", "违法新建、扩建畜禽养殖场、养殖小区"⟩
theorem rule_a357b84ef0d0_10 (e : Evidence) :
    review check_a357b84ef0d0_10 e = .conflict ↔ conflictFacts check_a357b84ef0d0_10 e :=
  conflict_iff check_a357b84ef0d0_10 e
example : tests check_a357b84ef0d0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
