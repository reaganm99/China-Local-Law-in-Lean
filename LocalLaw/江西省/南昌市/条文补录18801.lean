import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第六十条（节选）　违反本条例受到行政处罚的企业，由有关部门依法列入经营异常名录或者严重违法企业名单，并在政府采购、工程招投标、国有土地出让、授予荣誉称号等方面依法予以限制或者禁入。
事项与原文指定办理方
-/
def check_ee196aaff2f9_60 : Rule :=
  ⟨"违反本条例受到行政处罚的企业，", "由有关部门依法列入经营异常名录或者严重违法企业名单，并在政府采购、工程招投标、国有土地出让、授予荣誉称号等方面依法予以限制或者禁入", .assignment⟩
theorem rule_ee196aaff2f9_60 (e : Evidence) :
    applyRule check_ee196aaff2f9_60 e = result check_ee196aaff2f9_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee196aaff2f9_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee196aaff2f9_60.response = .yes :=
  triggered_iff check_ee196aaff2f9_60 e
example : tests check_ee196aaff2f9_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会在会议通过后的15日内向省人民代表大会常务委员会提出报请批准的报告，并且附送有关说明以及参阅资料。
事项与原文指定办理方
-/
def check_3147a4f1ca12_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", "由市人民代表大会常务委员会在会议通过后的15日内向省人民代表大会常务委员会提出报请批准的报告，并且附送有关说明以及参阅资料", .assignment⟩
theorem rule_3147a4f1ca12_49 (e : Evidence) :
    applyRule check_3147a4f1ca12_49 e = result check_3147a4f1ca12_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3147a4f1ca12_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3147a4f1ca12_49.response = .yes :=
  triggered_iff check_3147a4f1ca12_49 e
example : tests check_3147a4f1ca12_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第八条（节选）　在人民广场、中山路、胜利路举行集会、游行、示威的，须向市公安局申请，由市公安局向市人民政府报告后作出决定。
事项与原文指定办理方
-/
def check_372f3d8903c5_8 : Rule :=
  ⟨"在人民广场、中山路、胜利路举行集会、游行、示威的，须向市公安局申请，", "由市公安局向市人民政府报告后作出决定", .assignment⟩
theorem rule_372f3d8903c5_8 (e : Evidence) :
    applyRule check_372f3d8903c5_8 e = result check_372f3d8903c5_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_372f3d8903c5_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_372f3d8903c5_8.response = .yes :=
  triggered_iff check_372f3d8903c5_8 e
example : tests check_372f3d8903c5_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第四十二条（节选）　违反本条例第十三条至第十六条规定的行为，由有关行政执法部门按照《中华人民共和国治安管理处罚法》《中华人民共和国大气污染防治法》《中华人民共和国水污染防治法》《中华人民共和国道路交通安全法》、国务院《城市市容和环境卫生管理条例》和其他有关法律、法规的规定予以处罚。
事项与原文指定办理方
-/
def check_ba6bf778f9ca_42 : Rule :=
  ⟨"违反本条例第十三条至第十六条规定的行为，", "由有关行政执法部门按照《中华人民共和国治安管理处罚法》《中华人民共和国大气污染防治法》《中华人民共和国水污染防治法》《中华人民共和国道路交通安全法》、国务院《城市市容和环境卫生管理条例》和其他有关法律、法规的规定予以处罚", .assignment⟩
theorem rule_ba6bf778f9ca_42 (e : Evidence) :
    applyRule check_ba6bf778f9ca_42 e = result check_ba6bf778f9ca_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba6bf778f9ca_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba6bf778f9ca_42.response = .yes :=
  triggered_iff check_ba6bf778f9ca_42 e
example : tests check_ba6bf778f9ca_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二十二条（节选）　森林公园的治安管理工作，由所在地林业公安机构负责。
事项与原文指定办理方
-/
def check_edc15a268f3c_22 : Rule :=
  ⟨"森林公园的治安管理工作，", "由所在地林业公安机构负责", .assignment⟩
theorem rule_edc15a268f3c_22 (e : Evidence) :
    applyRule check_edc15a268f3c_22 e = result check_edc15a268f3c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edc15a268f3c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edc15a268f3c_22.response = .yes :=
  triggered_iff check_edc15a268f3c_22 e
example : tests check_edc15a268f3c_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第八条（节选）　安全控制区域范围由市国家安全机关根据有关规定在进行国家安全评估的基础上，会同市城乡规划等主管部门划定，并报市人民政府批准。
事项与原文指定办理方
-/
def check_34ea27415a29_8 : Rule :=
  ⟨"安全控制区域范围", "由市国家安全机关根据有关规定在进行国家安全评估的基础上，会同市城乡规划等主管部门划定，并报市人民政府批准", .assignment⟩
theorem rule_34ea27415a29_8 (e : Evidence) :
    applyRule check_34ea27415a29_8 e = result check_34ea27415a29_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34ea27415a29_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34ea27415a29_8.response = .yes :=
  triggered_iff check_34ea27415a29_8 e
example : tests check_34ea27415a29_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十条（节选）　违反本条例第九条和第十一条规定，生产或者销售不符合强制性国家标准和拼装、改装、加装的电动自行车，由市场监督管理部门依照《中华人民共和国产品质量法》《中华人民共和国认证认可条例》等有关法律、法规予以处罚。
事项与原文指定办理方
-/
def check_fc47150c1b83_40 : Rule :=
  ⟨"违反本条例第九条和第十一条规定，生产或者销售不符合强制性国家标准和拼装、改装、加装的电动自行车，", "由市场监督管理部门依照《中华人民共和国产品质量法》《中华人民共和国认证认可条例》等有关法律、法规予以处罚", .assignment⟩
theorem rule_fc47150c1b83_40 (e : Evidence) :
    applyRule check_fc47150c1b83_40 e = result check_fc47150c1b83_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc47150c1b83_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc47150c1b83_40.response = .yes :=
  triggered_iff check_fc47150c1b83_40 e
example : tests check_fc47150c1b83_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
