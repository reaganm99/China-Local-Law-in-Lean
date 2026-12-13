import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第四十六条（节选）　国家和省、市对公租房、保障性租赁住房以及以标准租金租赁的国有直管公有住房的安全管理另有规定的，按照其规定执行。
完整前件与适用依据分支
-/
def check_51ede8742c23_46 : Rule :=
  ⟨"国家和省、市对公租房、保障性租赁住房以及以标准租金租赁的国有直管公有住房的安全管理另有规定的", "按照其规定执行", .referral⟩
theorem rule_51ede8742c23_46 (e : Evidence) :
    applyRule check_51ede8742c23_46 e = result check_51ede8742c23_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_51ede8742c23_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_51ede8742c23_46.response = .yes :=
  triggered_iff check_51ede8742c23_46 e
example : tests check_51ede8742c23_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第二十六条（节选）　网格服务管理人员违反本条例第十五条第三款规定的，由有权机关依照相关规定予以处理。
完整前件与指定办理分支
-/
def check_17b46ae77474_26 : Rule :=
  ⟨"网格服务管理人员违反本条例第十五条第三款规定的", "由有权机关依照相关规定予以处理", .assignment⟩
theorem rule_17b46ae77474_26 (e : Evidence) :
    applyRule check_17b46ae77474_26 e = result check_17b46ae77474_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17b46ae77474_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17b46ae77474_26.response = .yes :=
  triggered_iff check_17b46ae77474_26 e
example : tests check_17b46ae77474_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第十七条（节选）　法律、法规和国家、省对城市绿地建设工程的建设单位另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_ff74d3ef57ae_17 : Rule :=
  ⟨"法律、法规和国家、省对城市绿地建设工程的建设单位另有规定的", "从其规定", .referral⟩
theorem rule_ff74d3ef57ae_17 (e : Evidence) :
    applyRule check_ff74d3ef57ae_17 e = result check_ff74d3ef57ae_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff74d3ef57ae_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff74d3ef57ae_17.response = .yes :=
  triggered_iff check_ff74d3ef57ae_17 e
example : tests check_ff74d3ef57ae_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第十四条（节选）　公共管理机构在履行法定职责、提供公共服务过程中，发现相关信用主体存在公共信用信息目录范围内的违法违约等行为的，应当依据本条例第十五条规定进行认定后，作为失信信息记入其信用档案。
完整前件与应办分支
-/
def check_ad1ef6f1b9bd_14 : Rule :=
  ⟨"公共管理机构在履行法定职责、提供公共服务过程中，发现相关信用主体存在公共信用信息目录范围内的违法违约等行为的", "应当依据本条例第十五条规定进行认定后，作为失信信息记入其信用档案", .duty⟩
theorem rule_ad1ef6f1b9bd_14 (e : Evidence) :
    applyRule check_ad1ef6f1b9bd_14 e = result check_ad1ef6f1b9bd_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad1ef6f1b9bd_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad1ef6f1b9bd_14.response = .yes :=
  triggered_iff check_ad1ef6f1b9bd_14 e
example : tests check_ad1ef6f1b9bd_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第三条（节选）　非物质文化遗产组成部分的实物和场所属于文物的，适用文物保护有关法律、法规的规定。
完整前件与适用依据分支
-/
def check_518174251823_3 : Rule :=
  ⟨"非物质文化遗产组成部分的实物和场所属于文物的", "适用文物保护有关法律、法规的规定", .referral⟩
theorem rule_518174251823_3 (e : Evidence) :
    applyRule check_518174251823_3 e = result check_518174251823_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_518174251823_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_518174251823_3.response = .yes :=
  triggered_iff check_518174251823_3 e
example : tests check_518174251823_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
