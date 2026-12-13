import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十二条（节选）　在铸牢中华民族共同体意识基础上，县人民政府应当引导、鼓励单位和个人开展下列活动：（一）挖掘茶马古道文化、地方特色文化等历史文化和民俗文化资源；（二）传承剑川木雕、白族布扎、土陶、古建修缮等传统手工技艺，支持非物质文化遗产代表性传承人开展传承、传播活动；
列举前两项分别核对
-/
def check_5fc6dee5a2ec_22 : Rule :=
  ⟨"在铸牢中华民族共同体意识基础上，县人民政府应当引导、鼓励单位和个人开展下列活动", .must, "挖掘茶马古道文化、地方特色文化等历史文化和民俗文化资源", "传承剑川木雕、白族布扎、土陶、古建修缮等传统手工技艺，支持非物质文化遗产代表性传承人开展传承、传播活动"⟩
theorem rule_5fc6dee5a2ec_22 (e : Evidence) (i : Position) :
    review check_5fc6dee5a2ec_22 e i = .fulfilled ↔
    e.applies check_5fc6dee5a2ec_22 i (words check_5fc6dee5a2ec_22 i) = .yes ∧
    e.fact check_5fc6dee5a2ec_22 i (words check_5fc6dee5a2ec_22 i) = .yes :=
  positive_iff check_5fc6dee5a2ec_22 e i
example : tests check_5fc6dee5a2ec_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第十六条（节选）　代表性传承人，应当符合下列条件：（一）熟练掌握其传承的非物质文化遗产代表性项目知识和核心技艺；（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
列举前两项分别核对
-/
def check_c2540e3171f2_16 : Rule :=
  ⟨"代表性传承人，应当符合下列条件", .must, "熟练掌握其传承的非物质文化遗产代表性项目知识和核心技艺", "在特定领域内具有代表性，并在一定区域内具有较大影响"⟩
theorem rule_c2540e3171f2_16 (e : Evidence) (i : Position) :
    review check_c2540e3171f2_16 e i = .fulfilled ↔
    e.applies check_c2540e3171f2_16 i (words check_c2540e3171f2_16 i) = .yes ∧
    e.fact check_c2540e3171f2_16 i (words check_c2540e3171f2_16 i) = .yes :=
  positive_iff check_c2540e3171f2_16 e i
example : tests check_c2540e3171f2_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
