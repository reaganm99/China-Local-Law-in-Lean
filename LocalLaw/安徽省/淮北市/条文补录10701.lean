import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十八条（节选）　市、县（区）人民政府和有关部门应当根据不同领域特点和风险等级采取差异化分类监管措施。
主语或事项与履行记录
-/
def check_10063d1d9c6d_28 : Rule :=
  ⟨"市、县（区）人民政府和有关部门", .subject, "应当根据不同领域特点和风险等级采取差异化分类监管措施"⟩
theorem rule_10063d1d9c6d_28 (e : Evidence) :
    review check_10063d1d9c6d_28 e = .supports ↔ e.scope check_10063d1d9c6d_28.lead = .yes ∧
      e.subject check_10063d1d9c6d_28.lead = .yes ∧ frameMatches check_10063d1d9c6d_28 e = .yes ∧ e.excepted = .no ∧
      found check_10063d1d9c6d_28 e true = true ∧ found check_10063d1d9c6d_28 e false = false :=
  support_iff check_10063d1d9c6d_28 e
example : tests check_10063d1d9c6d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第三十二条（节选）　物业管理区域内规划的车位（库）应当首先满足业主、物业使用人的需要。
主语或事项与履行记录
-/
def check_edf1389b5a53_32 : Rule :=
  ⟨"物业管理区域内规划的车位（库）", .subject, "应当首先满足业主、物业使用人的需要"⟩
theorem rule_edf1389b5a53_32 (e : Evidence) :
    review check_edf1389b5a53_32 e = .supports ↔ e.scope check_edf1389b5a53_32.lead = .yes ∧
      e.subject check_edf1389b5a53_32.lead = .yes ∧ frameMatches check_edf1389b5a53_32 e = .yes ∧ e.excepted = .no ∧
      found check_edf1389b5a53_32 e true = true ∧ found check_edf1389b5a53_32 e false = false :=
  support_iff check_edf1389b5a53_32 e
example : tests check_edf1389b5a53_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第十七条（节选）　村庄规划应当从农村实际出发，保护耕地、节约用地，方便群众生活、改善农村环境，尊重村民意愿，体现地方特色，优先安排必需的基础设施和公共服务设施建设。
主语或事项与履行记录
-/
def check_8f1c9dab5d9a_17 : Rule :=
  ⟨"村庄规划", .subject, "应当从农村实际出发，保护耕地、节约用地，方便群众生活、改善农村环境，尊重村民意愿，体现地方特色，优先安排必需的基础设施和公共服务设施建设"⟩
theorem rule_8f1c9dab5d9a_17 (e : Evidence) :
    review check_8f1c9dab5d9a_17 e = .supports ↔ e.scope check_8f1c9dab5d9a_17.lead = .yes ∧
      e.subject check_8f1c9dab5d9a_17.lead = .yes ∧ frameMatches check_8f1c9dab5d9a_17 e = .yes ∧ e.excepted = .no ∧
      found check_8f1c9dab5d9a_17 e true = true ∧ found check_8f1c9dab5d9a_17 e false = false :=
  support_iff check_8f1c9dab5d9a_17 e
example : tests check_8f1c9dab5d9a_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第十二条（节选）　新建、改建住宅阳台（平台）的应当单独设置污水管道，并纳入统一的污水收集系统。
主语或事项与履行记录
-/
def check_2a9b5e9f7e0f_12 : Rule :=
  ⟨"新建、改建住宅阳台（平台）的", .subject, "应当单独设置污水管道，并纳入统一的污水收集系统"⟩
theorem rule_2a9b5e9f7e0f_12 (e : Evidence) :
    review check_2a9b5e9f7e0f_12 e = .supports ↔ e.scope check_2a9b5e9f7e0f_12.lead = .yes ∧
      e.subject check_2a9b5e9f7e0f_12.lead = .yes ∧ frameMatches check_2a9b5e9f7e0f_12 e = .yes ∧ e.excepted = .no ∧
      found check_2a9b5e9f7e0f_12 e true = true ∧ found check_2a9b5e9f7e0f_12 e false = false :=
  support_iff check_2a9b5e9f7e0f_12 e
example : tests check_2a9b5e9f7e0f_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第十二条（节选）　市、县（区）人民政府有关部门以及镇人民政府、街道办事处应当整合资源，简化程序，制定优惠措施，引导和支持将具备条件的闲置场地、场所和设施等改造为养老服务设施。
主语或事项与履行记录
-/
def check_3ac151d1dd43_12 : Rule :=
  ⟨"市、县（区）人民政府有关部门以及镇人民政府、街道办事处", .subject, "应当整合资源，简化程序，制定优惠措施，引导和支持将具备条件的闲置场地、场所和设施等改造为养老服务设施"⟩
theorem rule_3ac151d1dd43_12 (e : Evidence) :
    review check_3ac151d1dd43_12 e = .supports ↔ e.scope check_3ac151d1dd43_12.lead = .yes ∧
      e.subject check_3ac151d1dd43_12.lead = .yes ∧ frameMatches check_3ac151d1dd43_12 e = .yes ∧ e.excepted = .no ∧
      found check_3ac151d1dd43_12 e true = true ∧ found check_3ac151d1dd43_12 e false = false :=
  support_iff check_3ac151d1dd43_12 e
example : tests check_3ac151d1dd43_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十五条（节选）　淮海战役不可移动文物、历史建筑、烈士纪念设施的旧址、遗址或者场所，应当依法划定保护范围、建设控制地带，向社会公布，并采取相应的保护措施。
主语或事项与履行记录
-/
def check_d47625cdd606_15 : Rule :=
  ⟨"淮海战役不可移动文物、历史建筑、烈士纪念设施的旧址、遗址或者场所，", .subject, "应当依法划定保护范围、建设控制地带，向社会公布，并采取相应的保护措施"⟩
theorem rule_d47625cdd606_15 (e : Evidence) :
    review check_d47625cdd606_15 e = .supports ↔ e.scope check_d47625cdd606_15.lead = .yes ∧
      e.subject check_d47625cdd606_15.lead = .yes ∧ frameMatches check_d47625cdd606_15 e = .yes ∧ e.excepted = .no ∧
      found check_d47625cdd606_15 e true = true ∧ found check_d47625cdd606_15 e false = false :=
  support_iff check_d47625cdd606_15 e
example : tests check_d47625cdd606_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十三条（节选）　市、县（区）宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高校等机构，以及淮海战役红色资源相关管理单位应当联合建立淮海战役红色资源理论研究专家库，汇聚专业力量，深化理论研究，构建学术交流体系，为挖掘淮海战役红色资源的历史价值和时代内涵提供坚实的理论支撑。
主语或事项与履行记录
-/
def check_d47625cdd606_23 : Rule :=
  ⟨"市、县（区）宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高校等机构，以及淮海战役红色资源相关管理单位", .subject, "应当联合建立淮海战役红色资源理论研究专家库，汇聚专业力量，深化理论研究，构建学术交流体系，为挖掘淮海战役红色资源的历史价值和时代内涵提供坚实的理论支撑"⟩
theorem rule_d47625cdd606_23 (e : Evidence) :
    review check_d47625cdd606_23 e = .supports ↔ e.scope check_d47625cdd606_23.lead = .yes ∧
      e.subject check_d47625cdd606_23.lead = .yes ∧ frameMatches check_d47625cdd606_23 e = .yes ∧ e.excepted = .no ∧
      found check_d47625cdd606_23 e true = true ∧ found check_d47625cdd606_23 e false = false :=
  support_iff check_d47625cdd606_23 e
example : tests check_d47625cdd606_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
