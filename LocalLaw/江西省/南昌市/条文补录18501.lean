import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第二十六条（节选）　公园经营管理单位管理人员应当佩戴服务证上岗，热情服务，文明管理，发现公园内有违反本条例行为的，应当劝阻、制止，直至报告有关行政主管部门。
按条内指引核对完整前件与应办分支
-/
def check_448c2ac7e967_26 : Rule :=
  ⟨"公园经营管理单位管理人员应当佩戴服务证上岗，热情服务，文明管理，发现公园内有违反本条例行为的", "应当劝阻、制止，直至报告有关行政主管部门", .duty⟩
theorem rule_448c2ac7e967_26 (e : Evidence) :
    applyRule check_448c2ac7e967_26 e = result check_448c2ac7e967_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_448c2ac7e967_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_448c2ac7e967_26.response = .yes :=
  triggered_iff check_448c2ac7e967_26 e
example : tests check_448c2ac7e967_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十七条（节选）　县城乡规划主管部门作出的规划许可违反城乡规划法律、法规、规章的，市城乡规划主管部门有权责令其撤销或者直接撤销该规划许可，建设单位或者个人的合法权益受到损害的，作出规划许可的县城乡规划主管部门应当依法给予赔偿。
按条内指引核对完整前件与应办分支
-/
def check_452da1ed019b_37 : Rule :=
  ⟨"县城乡规划主管部门作出的规划许可违反城乡规划法律、法规、规章的，市城乡规划主管部门有权责令其撤销或者直接撤销该规划许可，建设单位或者个人的合法权益受到损害的", "作出规划许可的县城乡规划主管部门应当依法给予赔偿", .duty⟩
theorem rule_452da1ed019b_37 (e : Evidence) :
    applyRule check_452da1ed019b_37 e = result check_452da1ed019b_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_452da1ed019b_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_452da1ed019b_37.response = .yes :=
  triggered_iff check_452da1ed019b_37 e
example : tests check_452da1ed019b_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四十五条（节选）　市交通运输主管部门或者客运管理机构违反本条例规定，有下列行为之一的，由其所在单位或者上级主管机关依法追究直接责任人或者负责人的责任；
按条内指引核对完整前件与指定办理分支
-/
def check_0f9b0e745a36_45 : Rule :=
  ⟨"市交通运输主管部门或者客运管理机构违反本条例规定，有下列行为之一的", "由其所在单位或者上级主管机关依法追究直接责任人或者负责人的责任", .assignment⟩
theorem rule_0f9b0e745a36_45 (e : Evidence) :
    applyRule check_0f9b0e745a36_45 e = result check_0f9b0e745a36_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f9b0e745a36_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f9b0e745a36_45.response = .yes :=
  triggered_iff check_0f9b0e745a36_45 e
example : tests check_0f9b0e745a36_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第二十六条（节选）　违反本条例第八条第三款规定，娱乐场所经营单位的法定代表人或者主要负责人和从业人员，为赌博、卖淫、嫖娼、吸毒等违法犯罪行为提供便利条件的，或者为违法犯罪行为人通风报信的，或者发现违法犯罪行为未按照规定报告的，按照《中华人民共和国治安管理处罚法》、国务院《娱乐场所管理条例》的相关规定处罚。
按条内指引核对完整前件与适用依据分支
-/
def check_5a1376be7a81_26 : Rule :=
  ⟨"违反本条例第八条第三款规定，娱乐场所经营单位的法定代表人或者主要负责人和从业人员，为赌博、卖淫、嫖娼、吸毒等违法犯罪行为提供便利条件的，或者为违法犯罪行为人通风报信的，或者发现违法犯罪行为未按照规定报告的", "按照《中华人民共和国治安管理处罚法》、国务院《娱乐场所管理条例》的相关规定处罚", .referral⟩
theorem rule_5a1376be7a81_26 (e : Evidence) :
    applyRule check_5a1376be7a81_26 e = result check_5a1376be7a81_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a1376be7a81_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a1376be7a81_26.response = .yes :=
  triggered_iff check_5a1376be7a81_26 e
example : tests check_5a1376be7a81_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第十九条（节选）　调整岗位或者离岗1年以上重新上岗的，以及生产经营单位采用新工艺、新技术、新材料或者使用新设备的，安全生产教育和培训时间不得少于4学时。
按条内指引核对完整前件与禁止分支
-/
def check_4731334622b0_19 : Rule :=
  ⟨"调整岗位或者离岗1年以上重新上岗的，以及生产经营单位采用新工艺、新技术、新材料或者使用新设备的", "安全生产教育和培训时间不得少于4学时", .ban⟩
theorem rule_4731334622b0_19 (e : Evidence) :
    applyRule check_4731334622b0_19 e = result check_4731334622b0_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4731334622b0_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4731334622b0_19.response = .yes :=
  triggered_iff check_4731334622b0_19 e
example : tests check_4731334622b0_19 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第二十八条（节选）　用人单位及有关人员有下列行为之一的，县级以上人民政府或者有关行政管理部门应当依法处理；
按条内指引核对完整前件与应办分支
-/
def check_e02a24ca1f51_28 : Rule :=
  ⟨"用人单位及有关人员有下列行为之一的", "县级以上人民政府或者有关行政管理部门应当依法处理", .duty⟩
theorem rule_e02a24ca1f51_28 (e : Evidence) :
    applyRule check_e02a24ca1f51_28 e = result check_e02a24ca1f51_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e02a24ca1f51_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e02a24ca1f51_28.response = .yes :=
  triggered_iff check_e02a24ca1f51_28 e
example : tests check_e02a24ca1f51_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第二十三条（节选）　驾驶电动自行车上道路行驶，应当在非机动车道内行驶，没有非机动车道的，应当靠车行道右侧行驶。
按条内指引核对完整前件与应办分支
-/
def check_fc47150c1b83_23 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，应当在非机动车道内行驶，没有非机动车道的", "应当靠车行道右侧行驶", .duty⟩
theorem rule_fc47150c1b83_23 (e : Evidence) :
    applyRule check_fc47150c1b83_23 e = result check_fc47150c1b83_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc47150c1b83_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc47150c1b83_23.response = .yes :=
  triggered_iff check_fc47150c1b83_23 e
example : tests check_fc47150c1b83_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
