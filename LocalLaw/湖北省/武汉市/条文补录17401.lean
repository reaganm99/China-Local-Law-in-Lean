import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第六十五条（节选）　擅自从事公共交通和客运出租汽车营运服务的，使用摩托车、电动自行车、残疾人专用车从事载客营运的，由交通运输、公安机关交通管理部门在各自职责范围内按照《武汉市城市公共客运交通管理条例》、《武汉市客运出租汽车管理条例》、《武汉市实施〈中华人民共和国道路交通安全法〉办法》的规定予以查处。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3af3303b7a9b_65 : Rule :=
  ⟨"擅自从事公共交通和客运出租汽车营运服务的，使用摩托车、电动自行车、残疾人专用车从事载客营运的", "由交通运输、公安机关交通管理部门在各自职责范围内按照《武汉市城市公共客运交通管理条例》、《武汉市客运出租汽车管理条例》、《武汉市实施〈中华人民共和国道路交通安全法〉办法》的规定予以查处", .assignment⟩
theorem rule_3af3303b7a9b_65 (e : Evidence) :
    applyRule check_3af3303b7a9b_65 e = result check_3af3303b7a9b_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3af3303b7a9b_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3af3303b7a9b_65.response = .yes :=
  triggered_iff check_3af3303b7a9b_65 e
example : tests check_3af3303b7a9b_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第三十五条（节选）　逾期不改正的，可以责令该宗教团体、宗教活动场所撤换直接负责的主管人员。
条件或办理时点对应的完整前件与可选分支
-/
def check_95f689ff31a6_35 : Rule :=
  ⟨"逾期不改正的", "可以责令该宗教团体、宗教活动场所撤换直接负责的主管人员", .option⟩
theorem rule_95f689ff31a6_35 (e : Evidence) :
    applyRule check_95f689ff31a6_35 e = result check_95f689ff31a6_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95f689ff31a6_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95f689ff31a6_35.response = .yes :=
  triggered_iff check_95f689ff31a6_35 e
example : tests check_95f689ff31a6_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第三十四条（节选）　智能网联汽车发生车辆故障或者其他影响道路交通安全的情况时，驾驶人、随车安全员或者远程安全员应当采取开启危险警示灯、降低车速、行驶至不妨碍交通的地方停放等措施，降低车辆运行风险，或者配合公安机关交通管理部门对车辆进行应急处置。
条件或办理时点对应的完整前件与应办分支
-/
def check_b436d893e56e_34 : Rule :=
  ⟨"智能网联汽车发生车辆故障或者其他影响道路交通安全的情况时", "驾驶人、随车安全员或者远程安全员应当采取开启危险警示灯、降低车速、行驶至不妨碍交通的地方停放等措施，降低车辆运行风险，或者配合公安机关交通管理部门对车辆进行应急处置", .duty⟩
theorem rule_b436d893e56e_34 (e : Evidence) :
    applyRule check_b436d893e56e_34 e = result check_b436d893e56e_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b436d893e56e_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b436d893e56e_34.response = .yes :=
  triggered_iff check_b436d893e56e_34 e
example : tests check_b436d893e56e_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第四十九条（节选）　违反本条例第十七条规定，城市公共交通、公路运输、物流、邮政、快递等经营单位未按照规定在其经营场所的显著位置设立禁毒警示标志的，由公安机关责令限期改正，给予警告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_88dc54c14d2b_49 : Rule :=
  ⟨"违反本条例第十七条规定，城市公共交通、公路运输、物流、邮政、快递等经营单位未按照规定在其经营场所的显著位置设立禁毒警示标志的", "由公安机关责令限期改正，给予警告", .assignment⟩
theorem rule_88dc54c14d2b_49 (e : Evidence) :
    applyRule check_88dc54c14d2b_49 e = result check_88dc54c14d2b_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88dc54c14d2b_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88dc54c14d2b_49.response = .yes :=
  triggered_iff check_88dc54c14d2b_49 e
example : tests check_88dc54c14d2b_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三十五条（节选）　擅自安装标志灯具和警灯、警报器假冒救护车使用的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》等法律、法规的有关规定予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_be3d90d59304_35 : Rule :=
  ⟨"擅自安装标志灯具和警灯、警报器假冒救护车使用的", "由公安机关交通管理部门依照《中华人民共和国道路交通安全法》等法律、法规的有关规定予以处罚", .assignment⟩
theorem rule_be3d90d59304_35 (e : Evidence) :
    applyRule check_be3d90d59304_35 e = result check_be3d90d59304_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_be3d90d59304_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_be3d90d59304_35.response = .yes :=
  triggered_iff check_be3d90d59304_35 e
example : tests check_be3d90d59304_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
