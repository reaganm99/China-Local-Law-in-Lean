import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第十三条（节选）　医疗保健机构对孕妇进行产前检查，发现或者怀疑胎儿异常，或者有其他需要进行产前诊断的，应当进行产前诊断。
明确要求的前件与履行记录
-/
def check_f3c812443516_13 : Rule :=
  ⟨"医疗保健机构对孕妇进行产前检查，发现或者怀疑胎儿异常，或者有其他需要进行产前诊断的，", .condition, "应当进行产前诊断"⟩
theorem rule_f3c812443516_13 (e : Evidence) :
    review check_f3c812443516_13 e = .supports ↔ e.scope check_f3c812443516_13.lead = .yes ∧
      e.subject check_f3c812443516_13.lead = .yes ∧ frameMatches check_f3c812443516_13 e = .yes ∧ e.excepted = .no ∧
      found check_f3c812443516_13 e true = true ∧ found check_f3c812443516_13 e false = false :=
  support_iff check_f3c812443516_13 e
example : tests check_f3c812443516_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十二条（节选）　在林区依法开办工矿企业、设立旅游区、新建开发区或者建设易燃易爆、影响森林防火安全的工程设施的，应当营造生物防火林带或者开设防火隔离带，设置森林防火设施，并将森林防火设施与该建设项目同步规划、同步设计、同步施工、同步验收。
明确要求的前件与履行记录
-/
def check_e9152350f818_32 : Rule :=
  ⟨"在林区依法开办工矿企业、设立旅游区、新建开发区或者建设易燃易爆、影响森林防火安全的工程设施的，", .condition, "应当营造生物防火林带或者开设防火隔离带，设置森林防火设施，并将森林防火设施与该建设项目同步规划、同步设计、同步施工、同步验收"⟩
theorem rule_e9152350f818_32 (e : Evidence) :
    review check_e9152350f818_32 e = .supports ↔ e.scope check_e9152350f818_32.lead = .yes ∧
      e.subject check_e9152350f818_32.lead = .yes ∧ frameMatches check_e9152350f818_32 e = .yes ∧ e.excepted = .no ∧
      found check_e9152350f818_32 e true = true ∧ found check_e9152350f818_32 e false = false :=
  support_iff check_e9152350f818_32 e
example : tests check_e9152350f818_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第三十二条（节选）　通过互感器窃电的，计算窃电量时还应当乘以相应的互感器倍率计算；
明确要求的前件与履行记录
-/
def check_b939f600d908_32 : Rule :=
  ⟨"通过互感器窃电的，计算窃电量时还", .condition, "应当乘以相应的互感器倍率计算"⟩
theorem rule_b939f600d908_32 (e : Evidence) :
    review check_b939f600d908_32 e = .supports ↔ e.scope check_b939f600d908_32.lead = .yes ∧
      e.subject check_b939f600d908_32.lead = .yes ∧ frameMatches check_b939f600d908_32 e = .yes ∧ e.excepted = .no ∧
      found check_b939f600d908_32 e true = true ∧ found check_b939f600d908_32 e false = false :=
  support_iff check_b939f600d908_32 e
example : tests check_b939f600d908_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第十一条（节选）　执业助理医师应当在执业医师现场或者远程指导下开展院前医疗急救服务。
明确要求的主语或事项与履行记录
-/
def check_8e86b1c274aa_11 : Rule :=
  ⟨"执业助理医师", .subject, "应当在执业医师现场或者远程指导下开展院前医疗急救服务"⟩
theorem rule_8e86b1c274aa_11 (e : Evidence) :
    review check_8e86b1c274aa_11 e = .supports ↔ e.scope check_8e86b1c274aa_11.lead = .yes ∧
      e.subject check_8e86b1c274aa_11.lead = .yes ∧ frameMatches check_8e86b1c274aa_11 e = .yes ∧ e.excepted = .no ∧
      found check_8e86b1c274aa_11 e true = true ∧ found check_8e86b1c274aa_11 e false = false :=
  support_iff check_8e86b1c274aa_11 e
example : tests check_8e86b1c274aa_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第十三条（节选）　院前医疗急救机构的急救人员应当及时接听调度指令电话，服从指挥调度，并在规定时间内出车；
明确要求的主语或事项与履行记录
-/
def check_8e86b1c274aa_13 : Rule :=
  ⟨"院前医疗急救机构的急救人员", .subject, "应当及时接听调度指令电话，服从指挥调度，并在规定时间内出车"⟩
theorem rule_8e86b1c274aa_13 (e : Evidence) :
    review check_8e86b1c274aa_13 e = .supports ↔ e.scope check_8e86b1c274aa_13.lead = .yes ∧
      e.subject check_8e86b1c274aa_13.lead = .yes ∧ frameMatches check_8e86b1c274aa_13 e = .yes ∧ e.excepted = .no ∧
      found check_8e86b1c274aa_13 e true = true ∧ found check_8e86b1c274aa_13 e false = false :=
  support_iff check_8e86b1c274aa_13 e
example : tests check_8e86b1c274aa_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第十七条（节选）　院前医疗急救救护车在途中遇到车辆故障、交通拥堵等情况，预计不能按时到达急救现场或者院内医疗急救机构的，应当立即向指挥调度机构报告，并向急救呼叫人员说明情况。
明确要求的前件与履行记录
-/
def check_8e86b1c274aa_17 : Rule :=
  ⟨"院前医疗急救救护车在途中遇到车辆故障、交通拥堵等情况，预计不能按时到达急救现场或者院内医疗急救机构的，", .condition, "应当立即向指挥调度机构报告，并向急救呼叫人员说明情况"⟩
theorem rule_8e86b1c274aa_17 (e : Evidence) :
    review check_8e86b1c274aa_17 e = .supports ↔ e.scope check_8e86b1c274aa_17.lead = .yes ∧
      e.subject check_8e86b1c274aa_17.lead = .yes ∧ frameMatches check_8e86b1c274aa_17 e = .yes ∧ e.excepted = .no ∧
      found check_8e86b1c274aa_17 e true = true ∧ found check_8e86b1c274aa_17 e false = false :=
  support_iff check_8e86b1c274aa_17 e
example : tests check_8e86b1c274aa_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第十九条（节选）　在有突发事件或者其他公共安全应急、重大活动保障需要的情形下，全省院前医疗急救机构、院内医疗急救机构、非急救医疗转运机构及其他社会医疗救援力量应当接受政府的统一指挥调度，参与院前医疗急救服务相关工作。
明确要求的主语或事项与履行记录
-/
def check_8e86b1c274aa_19 : Rule :=
  ⟨"在有突发事件或者其他公共安全应急、重大活动保障需要的情形下，全省院前医疗急救机构、院内医疗急救机构、非急救医疗转运机构及其他社会医疗救援力量", .subject, "应当接受政府的统一指挥调度，参与院前医疗急救服务相关工作"⟩
theorem rule_8e86b1c274aa_19 (e : Evidence) :
    review check_8e86b1c274aa_19 e = .supports ↔ e.scope check_8e86b1c274aa_19.lead = .yes ∧
      e.subject check_8e86b1c274aa_19.lead = .yes ∧ frameMatches check_8e86b1c274aa_19 e = .yes ∧ e.excepted = .no ∧
      found check_8e86b1c274aa_19 e true = true ∧ found check_8e86b1c274aa_19 e false = false :=
  support_iff check_8e86b1c274aa_19 e
example : tests check_8e86b1c274aa_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
