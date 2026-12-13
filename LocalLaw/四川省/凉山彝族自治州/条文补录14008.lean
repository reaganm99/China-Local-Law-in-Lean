import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二十五条（节选）　制定与市场主体生产经营活动密切相关的地方性法规、政府规章以及其他规范性文件，应当充分听取市场主体、行业协会商会的意见，按照规定遵循公众参与、专家论证、风险评估、公平竞争审查、合法性审查、集体讨论决定等程序，并为市场主体留出必要的适应调整期。
主语或事项与履行记录
-/
def check_d25c599932f0_25 : Rule :=
  ⟨"制定与市场主体生产经营活动密切相关的地方性法规、政府规章以及其他规范性文件，", .subject, "应当充分听取市场主体、行业协会商会的意见，按照规定遵循公众参与、专家论证、风险评估、公平竞争审查、合法性审查、集体讨论决定等程序，并为市场主体留出必要的适应调整期"⟩
theorem rule_d25c599932f0_25 (e : Evidence) :
    review check_d25c599932f0_25 e = .supports ↔ e.scope check_d25c599932f0_25.lead = .yes ∧
      e.subject check_d25c599932f0_25.lead = .yes ∧ frameMatches check_d25c599932f0_25 e = .yes ∧ e.excepted = .no ∧
      found check_d25c599932f0_25 e true = true ∧ found check_d25c599932f0_25 e false = false :=
  support_iff check_d25c599932f0_25 e
example : tests check_d25c599932f0_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第十七条（节选）　同一街区建（构）筑物临街面设置的遮雨（阳）篷，应当做到风格协调、保持整洁。
主语或事项与履行记录
-/
def check_5fbb5c80a713_17 : Rule :=
  ⟨"同一街区建（构）筑物临街面设置的遮雨（阳）篷，", .subject, "应当做到风格协调、保持整洁"⟩
theorem rule_5fbb5c80a713_17 (e : Evidence) :
    review check_5fbb5c80a713_17 e = .supports ↔ e.scope check_5fbb5c80a713_17.lead = .yes ∧
      e.subject check_5fbb5c80a713_17.lead = .yes ∧ frameMatches check_5fbb5c80a713_17 e = .yes ∧ e.excepted = .no ∧
      found check_5fbb5c80a713_17 e true = true ∧ found check_5fbb5c80a713_17 e false = false :=
  support_iff check_5fbb5c80a713_17 e
example : tests check_5fbb5c80a713_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十五条（节选）　住房城乡建设或者其他城市市容和环境卫生主管部门应当对上述行为进行劝导、制止。
主语或事项与履行记录
-/
def check_5fbb5c80a713_25 : Rule :=
  ⟨"住房城乡建设或者其他城市市容和环境卫生主管部门", .subject, "应当对上述行为进行劝导、制止"⟩
theorem rule_5fbb5c80a713_25 (e : Evidence) :
    review check_5fbb5c80a713_25 e = .supports ↔ e.scope check_5fbb5c80a713_25.lead = .yes ∧
      e.subject check_5fbb5c80a713_25.lead = .yes ∧ frameMatches check_5fbb5c80a713_25 e = .yes ∧ e.excepted = .no ∧
      found check_5fbb5c80a713_25 e true = true ∧ found check_5fbb5c80a713_25 e false = false :=
  support_iff check_5fbb5c80a713_25 e
example : tests check_5fbb5c80a713_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三条（节选）　安宁河流域保护和高质量发展，应当坚持生态优先、绿色发展、节约集约，统筹协调、科学规划、系统治理，严守耕地红线，保障粮食安全的原则。
主语或事项与履行记录
-/
def check_25d18bb74d44_3 : Rule :=
  ⟨"安宁河流域保护和高质量发展，", .subject, "应当坚持生态优先、绿色发展、节约集约，统筹协调、科学规划、系统治理，严守耕地红线，保障粮食安全的原则"⟩
theorem rule_25d18bb74d44_3 (e : Evidence) :
    review check_25d18bb74d44_3 e = .supports ↔ e.scope check_25d18bb74d44_3.lead = .yes ∧
      e.subject check_25d18bb74d44_3.lead = .yes ∧ frameMatches check_25d18bb74d44_3 e = .yes ∧ e.excepted = .no ∧
      found check_25d18bb74d44_3 e true = true ∧ found check_25d18bb74d44_3 e false = false :=
  support_iff check_25d18bb74d44_3 e
example : tests check_25d18bb74d44_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
