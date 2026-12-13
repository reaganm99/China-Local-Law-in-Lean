import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十四条（节选）　国家机关、公共场馆、等所属建筑物和构筑物，以及路灯、道路指示牌等设施，在符合安全、环保、景观技术要求且不影响正常使用的情况下，应当开放用于通信管道、通信线路和通信基站等信息基础设施建设共享。
明确要求的主语或事项与履行记录
-/
def check_92b08fe211a7_14 : Rule :=
  ⟨"国家机关、公共场馆、等所属建筑物和构筑物，以及路灯、道路指示牌等设施，在符合安全、环保、景观技术要求且不影响正常使用的情况下，", .subject, "应当开放用于通信管道、通信线路和通信基站等信息基础设施建设共享"⟩
theorem rule_92b08fe211a7_14 (e : Evidence) :
    review check_92b08fe211a7_14 e = .supports ↔ e.scope check_92b08fe211a7_14.lead = .yes ∧
      e.subject check_92b08fe211a7_14.lead = .yes ∧ frameMatches check_92b08fe211a7_14 e = .yes ∧ e.excepted = .no ∧
      found check_92b08fe211a7_14 e true = true ∧ found check_92b08fe211a7_14 e false = false :=
  support_iff check_92b08fe211a7_14 e
example : tests check_92b08fe211a7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十一条（节选）　市、县（市、区）人民政府农业农村主管部门应当采取措施，指导农业生产者科学、合理地施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用，防止造成水污染。
明确要求的主语或事项与履行记录
-/
def check_7a952116babf_21 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门", .subject, "应当采取措施，指导农业生产者科学、合理地施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用，防止造成水污染"⟩
theorem rule_7a952116babf_21 (e : Evidence) :
    review check_7a952116babf_21 e = .supports ↔ e.scope check_7a952116babf_21.lead = .yes ∧
      e.subject check_7a952116babf_21.lead = .yes ∧ frameMatches check_7a952116babf_21 e = .yes ∧ e.excepted = .no ∧
      found check_7a952116babf_21 e true = true ∧ found check_7a952116babf_21 e false = false :=
  support_iff check_7a952116babf_21 e
example : tests check_7a952116babf_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第三条（节选）　院前医疗急救服务是政府主办的公益性事业，应当遵循以人民为中心、生命至上的理念，坚持政府主导、社会参与、统筹规划、属地管理、资源共享、安全高效的原则。
明确要求的主语或事项与履行记录
-/
def check_ce036b029e1f_3 : Rule :=
  ⟨"院前医疗急救服务是政府主办的公益性事业，", .subject, "应当遵循以人民为中心、生命至上的理念，坚持政府主导、社会参与、统筹规划、属地管理、资源共享、安全高效的原则"⟩
theorem rule_ce036b029e1f_3 (e : Evidence) :
    review check_ce036b029e1f_3 e = .supports ↔ e.scope check_ce036b029e1f_3.lead = .yes ∧
      e.subject check_ce036b029e1f_3.lead = .yes ∧ frameMatches check_ce036b029e1f_3 e = .yes ∧ e.excepted = .no ∧
      found check_ce036b029e1f_3 e true = true ∧ found check_ce036b029e1f_3 e false = false :=
  support_iff check_ce036b029e1f_3 e
example : tests check_ce036b029e1f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第九条（节选）　急救网络医院及其设置的急救站（点）应当服从银川市紧急救援中心的统一指挥调度，及时完成院前医疗急救相关工作。
明确要求的主语或事项与履行记录
-/
def check_ce036b029e1f_9 : Rule :=
  ⟨"急救网络医院及其设置的急救站（点）", .subject, "应当服从银川市紧急救援中心的统一指挥调度，及时完成院前医疗急救相关工作"⟩
theorem rule_ce036b029e1f_9 (e : Evidence) :
    review check_ce036b029e1f_9 e = .supports ↔ e.scope check_ce036b029e1f_9.lead = .yes ∧
      e.subject check_ce036b029e1f_9.lead = .yes ∧ frameMatches check_ce036b029e1f_9 e = .yes ∧ e.excepted = .no ∧
      found check_ce036b029e1f_9 e true = true ∧ found check_ce036b029e1f_9 e false = false :=
  support_iff check_ce036b029e1f_9 e
example : tests check_ce036b029e1f_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第十四条（节选）　院前医疗急救指挥调度平台应当与公安、消防、交通运输等主管部门建立信息共享和急救联动机制。
明确要求的主语或事项与履行记录
-/
def check_ce036b029e1f_14 : Rule :=
  ⟨"院前医疗急救指挥调度平台", .subject, "应当与公安、消防、交通运输等主管部门建立信息共享和急救联动机制"⟩
theorem rule_ce036b029e1f_14 (e : Evidence) :
    review check_ce036b029e1f_14 e = .supports ↔ e.scope check_ce036b029e1f_14.lead = .yes ∧
      e.subject check_ce036b029e1f_14.lead = .yes ∧ frameMatches check_ce036b029e1f_14 e = .yes ∧ e.excepted = .no ∧
      found check_ce036b029e1f_14 e true = true ∧ found check_ce036b029e1f_14 e false = false :=
  support_iff check_ce036b029e1f_14 e
example : tests check_ce036b029e1f_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第十八条（节选）　患者或者其监护人、近亲属应当将患者的主要症状和既往病史等情况如实告知院前医疗急救人员，并协助做好患者搬运等医疗急救相关工作。
明确要求的主语或事项与履行记录
-/
def check_ce036b029e1f_18 : Rule :=
  ⟨"患者或者其监护人、近亲属", .subject, "应当将患者的主要症状和既往病史等情况如实告知院前医疗急救人员，并协助做好患者搬运等医疗急救相关工作"⟩
theorem rule_ce036b029e1f_18 (e : Evidence) :
    review check_ce036b029e1f_18 e = .supports ↔ e.scope check_ce036b029e1f_18.lead = .yes ∧
      e.subject check_ce036b029e1f_18.lead = .yes ∧ frameMatches check_ce036b029e1f_18 e = .yes ∧ e.excepted = .no ∧
      found check_ce036b029e1f_18 e true = true ∧ found check_ce036b029e1f_18 e false = false :=
  support_iff check_ce036b029e1f_18 e
example : tests check_ce036b029e1f_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二十一条（节选）　患者或者其监护人、近亲属应当按照收费标准支付院前医疗急救费用；
明确要求的主语或事项与履行记录
-/
def check_ce036b029e1f_21 : Rule :=
  ⟨"患者或者其监护人、近亲属", .subject, "应当按照收费标准支付院前医疗急救费用"⟩
theorem rule_ce036b029e1f_21 (e : Evidence) :
    review check_ce036b029e1f_21 e = .supports ↔ e.scope check_ce036b029e1f_21.lead = .yes ∧
      e.subject check_ce036b029e1f_21.lead = .yes ∧ frameMatches check_ce036b029e1f_21 e = .yes ∧ e.excepted = .no ∧
      found check_ce036b029e1f_21 e true = true ∧ found check_ce036b029e1f_21 e false = false :=
  support_iff check_ce036b029e1f_21 e
example : tests check_ce036b029e1f_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二十三条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，银川市紧急救援中心、急救网络医院及其设置的急救站（点）应当接受市、县（市、区）人民政府指挥调度，做好突发事件的紧急医疗救援工作。
明确要求的办理场合与履行记录
-/
def check_ce036b029e1f_23 : Rule :=
  ⟨"发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，银川市紧急救援中心、急救网络医院及其设置的急救站（点）", .event, "应当接受市、县（市、区）人民政府指挥调度，做好突发事件的紧急医疗救援工作"⟩
theorem rule_ce036b029e1f_23 (e : Evidence) :
    review check_ce036b029e1f_23 e = .supports ↔ e.scope check_ce036b029e1f_23.lead = .yes ∧
      e.subject check_ce036b029e1f_23.lead = .yes ∧ frameMatches check_ce036b029e1f_23 e = .yes ∧ e.excepted = .no ∧
      found check_ce036b029e1f_23 e true = true ∧ found check_ce036b029e1f_23 e false = false :=
  support_iff check_ce036b029e1f_23 e
example : tests check_ce036b029e1f_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
