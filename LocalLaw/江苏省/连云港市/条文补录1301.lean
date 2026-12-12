import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第二十二条（节选）　使用人不得在不符合使用管理规则规定的商品上使用东海水晶证明商标。
直接禁止行为
-/
def check_8bf48785989b_22 : Rule := ⟨.direct, "使用人", "", "在不符合使用管理规则规定的商品上使用东海水晶证明商标"⟩
theorem rule_8bf48785989b_22 (e : Evidence) :
    review check_8bf48785989b_22 e = .conflict ↔ conflictFacts check_8bf48785989b_22 e :=
  conflict_iff check_8bf48785989b_22 e
example : tests check_8bf48785989b_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第四条（节选）　养犬人的合法权益依法受到保护，养犬不得损害社会公共利益和他人合法权益。
直接禁止行为
-/
def check_16c8fa65eeb1_4 : Rule := ⟨.direct, "养犬人的合法权益依法受到保护，养犬", "", "损害社会公共利益和他人合法权益"⟩
theorem rule_16c8fa65eeb1_4 (e : Evidence) :
    review check_16c8fa65eeb1_4 e = .conflict ↔ conflictFacts check_16c8fa65eeb1_4 e :=
  conflict_iff check_16c8fa65eeb1_4 e
example : tests check_16c8fa65eeb1_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第三十五条（节选）　禁止利用养老机构的场地、建筑物、设施开展与养老服务无关的活动。
直接禁止行为
-/
def check_fa42ff21b7f9_35 : Rule := ⟨.direct, "", "", "利用养老机构的场地、建筑物、设施开展与养老服务无关的活动"⟩
theorem rule_fa42ff21b7f9_35 (e : Evidence) :
    review check_fa42ff21b7f9_35 e = .conflict ↔ conflictFacts check_fa42ff21b7f9_35 e :=
  conflict_iff check_fa42ff21b7f9_35 e
example : tests check_fa42ff21b7f9_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第三十三条（节选）　生活垃圾、建筑垃圾、园林绿化垃圾实施分类管理，任何单位和个人不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧。
直接禁止行为
-/
def check_0159163edfa0_33 : Rule := ⟨.direct, "生活垃圾、建筑垃圾、园林绿化垃圾实施分类管理，任何单位和个人", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧"⟩
theorem rule_0159163edfa0_33 (e : Evidence) :
    review check_0159163edfa0_33 e = .conflict ↔ conflictFacts check_0159163edfa0_33 e :=
  conflict_iff check_0159163edfa0_33 e
example : tests check_0159163edfa0_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第三十八条（节选）　本地旅行社、导游以及导游工作室等不得为外地旅行社组织的不合理低价旅游购物团队提供地接服务。
直接禁止行为
-/
def check_1f5b34e1be37_38 : Rule := ⟨.direct, "本地旅行社、导游以及导游工作室等", "", "为外地旅行社组织的不合理低价旅游购物团队提供地接服务"⟩
theorem rule_1f5b34e1be37_38 (e : Evidence) :
    review check_1f5b34e1be37_38 e = .conflict ↔ conflictFacts check_1f5b34e1be37_38 e :=
  conflict_iff check_1f5b34e1be37_38 e
example : tests check_1f5b34e1be37_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三条（节选）　残疾人的公民权利和人格尊严受法律保护，任何组织和个人不得歧视、侮辱、侵害、虐待、遗弃残疾人。
直接禁止行为
-/
def check_7040f54ed273_3 : Rule := ⟨.direct, "残疾人的公民权利和人格尊严受法律保护，任何组织和个人", "", "歧视、侮辱、侵害、虐待、遗弃残疾人"⟩
theorem rule_7040f54ed273_3 (e : Evidence) :
    review check_7040f54ed273_3 e = .conflict ↔ conflictFacts check_7040f54ed273_3 e :=
  conflict_iff check_7040f54ed273_3 e
example : tests check_7040f54ed273_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十六条（节选）　不动产的使用不得损害滨海湿地的生态功能和野生动植物的生存环境。
直接禁止行为
-/
def check_d34e704fd617_36 : Rule := ⟨.direct, "不动产的使用", "", "损害滨海湿地的生态功能和野生动植物的生存环境"⟩
theorem rule_d34e704fd617_36 (e : Evidence) :
    review check_d34e704fd617_36 e = .conflict ↔ conflictFacts check_d34e704fd617_36 e :=
  conflict_iff check_d34e704fd617_36 e
example : tests check_d34e704fd617_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第十七条（节选）　禁止非法组织他人出卖血液。
直接禁止行为
-/
def check_2a7c3c549887_17 : Rule := ⟨.direct, "", "", "非法组织他人出卖血液"⟩
theorem rule_2a7c3c549887_17 (e : Evidence) :
    review check_2a7c3c549887_17 e = .conflict ↔ conflictFacts check_2a7c3c549887_17 e :=
  conflict_iff check_2a7c3c549887_17 e
example : tests check_2a7c3c549887_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第十二条（节选）　禁止将报废电梯的零部件用于电梯的制造、安装、改造、修理和维护保养。
直接禁止行为
-/
def check_27f5de6fba15_12 : Rule := ⟨.direct, "", "", "将报废电梯的零部件用于电梯的制造、安装、改造、修理和维护保养"⟩
theorem rule_27f5de6fba15_12 (e : Evidence) :
    review check_27f5de6fba15_12 e = .conflict ↔ conflictFacts check_27f5de6fba15_12 e :=
  conflict_iff check_27f5de6fba15_12 e
example : tests check_27f5de6fba15_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
