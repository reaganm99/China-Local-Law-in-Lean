import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十条（节选）　乡村康养产业应当科学、合理利用山水生态、历史文化和民俗风情资源，并与医养有机融合，促进乡村旅游优势互补。
主语或事项与履行记录
-/
def check_3a90b009dca9_20 : Rule :=
  ⟨"乡村康养产业", .subject, "应当科学、合理利用山水生态、历史文化和民俗风情资源，并与医养有机融合，促进乡村旅游优势互补"⟩
theorem rule_3a90b009dca9_20 (e : Evidence) :
    review check_3a90b009dca9_20 e = .supports ↔ e.scope check_3a90b009dca9_20.lead = .yes ∧
      e.subject check_3a90b009dca9_20.lead = .yes ∧ frameMatches check_3a90b009dca9_20 e = .yes ∧ e.excepted = .no ∧
      found check_3a90b009dca9_20 e true = true ∧ found check_3a90b009dca9_20 e false = false :=
  support_iff check_3a90b009dca9_20 e
example : tests check_3a90b009dca9_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第十五条（节选）　起草法规草案，应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法规的衔接等问题进行调查研究，通过召开座谈会、论证会、听证会、协商会或者向社会公开地方性法规草案等形式征求各方面意见。
主语或事项与履行记录
-/
def check_76f97ed2bf2d_15 : Rule :=
  ⟨"起草法规草案，", .subject, "应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法规的衔接等问题进行调查研究，通过召开座谈会、论证会、听证会、协商会或者向社会公开地方性法规草案等形式征求各方面意见"⟩
theorem rule_76f97ed2bf2d_15 (e : Evidence) :
    review check_76f97ed2bf2d_15 e = .supports ↔ e.scope check_76f97ed2bf2d_15.lead = .yes ∧
      e.subject check_76f97ed2bf2d_15.lead = .yes ∧ frameMatches check_76f97ed2bf2d_15 e = .yes ∧ e.excepted = .no ∧
      found check_76f97ed2bf2d_15 e true = true ∧ found check_76f97ed2bf2d_15 e false = false :=
  support_iff check_76f97ed2bf2d_15 e
example : tests check_76f97ed2bf2d_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第二十五条（节选）　热用户应当按供用热合同约定及时缴纳热费。
主语或事项与履行记录
-/
def check_8bd86154a2e1_25 : Rule :=
  ⟨"热用户", .subject, "应当按供用热合同约定及时缴纳热费"⟩
theorem rule_8bd86154a2e1_25 (e : Evidence) :
    review check_8bd86154a2e1_25 e = .supports ↔ e.scope check_8bd86154a2e1_25.lead = .yes ∧
      e.subject check_8bd86154a2e1_25.lead = .yes ∧ frameMatches check_8bd86154a2e1_25 e = .yes ∧ e.excepted = .no ∧
      found check_8bd86154a2e1_25 e true = true ∧ found check_8bd86154a2e1_25 e false = false :=
  support_iff check_8bd86154a2e1_25 e
example : tests check_8bd86154a2e1_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第二十六条（节选）　市、县（市、区）市容和环境卫生行政主管部门以及有关部门工作人员，应当依法履行职责，严格规范、文明执法。
主语或事项与履行记录
-/
def check_08bf0beaa2b4_26 : Rule :=
  ⟨"市、县（市、区）市容和环境卫生行政主管部门以及有关部门工作人员，", .subject, "应当依法履行职责，严格规范、文明执法"⟩
theorem rule_08bf0beaa2b4_26 (e : Evidence) :
    review check_08bf0beaa2b4_26 e = .supports ↔ e.scope check_08bf0beaa2b4_26.lead = .yes ∧
      e.subject check_08bf0beaa2b4_26.lead = .yes ∧ frameMatches check_08bf0beaa2b4_26 e = .yes ∧ e.excepted = .no ∧
      found check_08bf0beaa2b4_26 e true = true ∧ found check_08bf0beaa2b4_26 e false = false :=
  support_iff check_08bf0beaa2b4_26 e
example : tests check_08bf0beaa2b4_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第三十条（节选）　报纸、广播、电视、网络等媒体应当宣传文明行为促进工作，传播文明行为，曝光不文明现象，刊播公益广告，宣传先进典型，发挥榜样示范引导作用，营造全社会鼓励和促进文明行为的氛围。
主语或事项与履行记录
-/
def check_f63ef00251ed_30 : Rule :=
  ⟨"报纸、广播、电视、网络等媒体", .subject, "应当宣传文明行为促进工作，传播文明行为，曝光不文明现象，刊播公益广告，宣传先进典型，发挥榜样示范引导作用，营造全社会鼓励和促进文明行为的氛围"⟩
theorem rule_f63ef00251ed_30 (e : Evidence) :
    review check_f63ef00251ed_30 e = .supports ↔ e.scope check_f63ef00251ed_30.lead = .yes ∧
      e.subject check_f63ef00251ed_30.lead = .yes ∧ frameMatches check_f63ef00251ed_30 e = .yes ∧ e.excepted = .no ∧
      found check_f63ef00251ed_30 e true = true ∧ found check_f63ef00251ed_30 e false = false :=
  support_iff check_f63ef00251ed_30 e
example : tests check_f63ef00251ed_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第十八条（节选）　鼓励乡（镇）人民政府因地制宜选择生活垃圾收运模式,应当根据需要建设垃圾中转站。
主语或事项与履行记录
-/
def check_463ffca66613_18 : Rule :=
  ⟨"鼓励乡（镇）人民政府因地制宜选择生活垃圾收运模式,", .subject, "应当根据需要建设垃圾中转站"⟩
theorem rule_463ffca66613_18 (e : Evidence) :
    review check_463ffca66613_18 e = .supports ↔ e.scope check_463ffca66613_18.lead = .yes ∧
      e.subject check_463ffca66613_18.lead = .yes ∧ frameMatches check_463ffca66613_18 e = .yes ∧ e.excepted = .no ∧
      found check_463ffca66613_18 e true = true ∧ found check_463ffca66613_18 e false = false :=
  support_iff check_463ffca66613_18 e
example : tests check_463ffca66613_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第九条（节选）　市、县（市、区）人民政府或爱卫会应当集中组织开展爱国卫生活动，宣传爱国卫生知识。
主语或事项与履行记录
-/
def check_aab4eb1745e5_9 : Rule :=
  ⟨"市、县（市、区）人民政府或爱卫会", .subject, "应当集中组织开展爱国卫生活动，宣传爱国卫生知识"⟩
theorem rule_aab4eb1745e5_9 (e : Evidence) :
    review check_aab4eb1745e5_9 e = .supports ↔ e.scope check_aab4eb1745e5_9.lead = .yes ∧
      e.subject check_aab4eb1745e5_9.lead = .yes ∧ frameMatches check_aab4eb1745e5_9 e = .yes ∧ e.excepted = .no ∧
      found check_aab4eb1745e5_9 e true = true ∧ found check_aab4eb1745e5_9 e false = false :=
  support_iff check_aab4eb1745e5_9 e
example : tests check_aab4eb1745e5_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
