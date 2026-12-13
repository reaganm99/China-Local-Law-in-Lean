import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会通过的地方性法规，应当按省人民代表大会常务委员会的规定及时报请批准。
主语或事项与履行记录
-/
def check_4aa6790e2e10_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规，", .subject, "应当按省人民代表大会常务委员会的规定及时报请批准"⟩
theorem rule_4aa6790e2e10_48 (e : Evidence) :
    review check_4aa6790e2e10_48 e = .supports ↔ e.scope check_4aa6790e2e10_48.lead = .yes ∧
      e.subject check_4aa6790e2e10_48.lead = .yes ∧ frameMatches check_4aa6790e2e10_48 e = .yes ∧ e.excepted = .no ∧
      found check_4aa6790e2e10_48 e true = true ∧ found check_4aa6790e2e10_48 e false = false :=
  support_iff check_4aa6790e2e10_48 e
example : tests check_4aa6790e2e10_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第二十六条（节选）　对于历史文化名城的利用，应当在保护的同时兼顾经济发展。
主语或事项与履行记录
-/
def check_645ab9e87136_26 : Rule :=
  ⟨"对于历史文化名城的利用，", .subject, "应当在保护的同时兼顾经济发展"⟩
theorem rule_645ab9e87136_26 (e : Evidence) :
    review check_645ab9e87136_26 e = .supports ↔ e.scope check_645ab9e87136_26.lead = .yes ∧
      e.subject check_645ab9e87136_26.lead = .yes ∧ frameMatches check_645ab9e87136_26 e = .yes ∧ e.excepted = .no ∧
      found check_645ab9e87136_26 e true = true ∧ found check_645ab9e87136_26 e false = false :=
  support_iff check_645ab9e87136_26 e
example : tests check_645ab9e87136_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第三十九条（节选）　使用公共厕所，应当自觉保持清洁，爱护设施。
主语或事项与履行记录
-/
def check_3e34c64940f9_39 : Rule :=
  ⟨"使用公共厕所，", .subject, "应当自觉保持清洁，爱护设施"⟩
theorem rule_3e34c64940f9_39 (e : Evidence) :
    review check_3e34c64940f9_39 e = .supports ↔ e.scope check_3e34c64940f9_39.lead = .yes ∧
      e.subject check_3e34c64940f9_39.lead = .yes ∧ frameMatches check_3e34c64940f9_39 e = .yes ∧ e.excepted = .no ∧
      found check_3e34c64940f9_39 e true = true ∧ found check_3e34c64940f9_39 e false = false :=
  support_iff check_3e34c64940f9_39 e
example : tests check_3e34c64940f9_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第二十七条（节选）　报纸、广播、电视、网络等公共媒体应当积极传播文明行为先进事例，刊播公益广告，曝光不文明行为，营造全社会鼓励和促进文明行为的氛围。
主语或事项与履行记录
-/
def check_94b247d91894_27 : Rule :=
  ⟨"报纸、广播、电视、网络等公共媒体", .subject, "应当积极传播文明行为先进事例，刊播公益广告，曝光不文明行为，营造全社会鼓励和促进文明行为的氛围"⟩
theorem rule_94b247d91894_27 (e : Evidence) :
    review check_94b247d91894_27 e = .supports ↔ e.scope check_94b247d91894_27.lead = .yes ∧
      e.subject check_94b247d91894_27.lead = .yes ∧ frameMatches check_94b247d91894_27 e = .yes ∧ e.excepted = .no ∧
      found check_94b247d91894_27 e true = true ∧ found check_94b247d91894_27 e false = false :=
  support_iff check_94b247d91894_27 e
example : tests check_94b247d91894_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第二十一条（节选）　产生生活垃圾的单位和个人作为投放责任主体，应当将生活垃圾在指定时间分类投放到相应的垃圾收集容器。
主语或事项与履行记录
-/
def check_83e6d764a761_21 : Rule :=
  ⟨"产生生活垃圾的单位和个人作为投放责任主体，", .subject, "应当将生活垃圾在指定时间分类投放到相应的垃圾收集容器"⟩
theorem rule_83e6d764a761_21 (e : Evidence) :
    review check_83e6d764a761_21 e = .supports ↔ e.scope check_83e6d764a761_21.lead = .yes ∧
      e.subject check_83e6d764a761_21.lead = .yes ∧ frameMatches check_83e6d764a761_21 e = .yes ∧ e.excepted = .no ∧
      found check_83e6d764a761_21 e true = true ∧ found check_83e6d764a761_21 e false = false :=
  support_iff check_83e6d764a761_21 e
example : tests check_83e6d764a761_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
