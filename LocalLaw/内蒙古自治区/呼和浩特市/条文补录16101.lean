import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第七十三条（节选）　城乡规划主管部门作出责令停止建设或者限期拆除决定后，当事人不停止建设或者逾期不拆除的，由市人民政府责成有关部门或者区人民政府查封施工现场或者强制拆除；
分句明示条件·完整前件与指定办理分支
-/
def check_24cb41f81f3e_73 : Rule :=
  ⟨"城乡规划主管部门作出责令停止建设或者限期拆除决定后，当事人不停止建设或者逾期不拆除的", "由市人民政府责成有关部门或者区人民政府查封施工现场或者强制拆除", .assignment⟩
theorem rule_24cb41f81f3e_73 (e : Evidence) :
    applyRule check_24cb41f81f3e_73 e = result check_24cb41f81f3e_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_24cb41f81f3e_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_24cb41f81f3e_73.response = .yes :=
  triggered_iff check_24cb41f81f3e_73 e
example : tests check_24cb41f81f3e_73 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可依法申请复议，或者向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_5da3b8f500b4_40 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议，或者向人民法院提起诉讼", .option⟩
theorem rule_5da3b8f500b4_40 (e : Evidence) :
    applyRule check_5da3b8f500b4_40 e = result check_5da3b8f500b4_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5da3b8f500b4_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5da3b8f500b4_40.response = .yes :=
  triggered_iff check_5da3b8f500b4_40 e
example : tests check_5da3b8f500b4_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第十九条（节选）　利用停放在医疗卫生机构、殡仪馆的无名（主）遗体进行教学、科研的，由公安机关、民政部门共同办理手续。
分句明示条件·完整前件与指定办理分支
-/
def check_8804e5c6d0ff_19 : Rule :=
  ⟨"利用停放在医疗卫生机构、殡仪馆的无名（主）遗体进行教学、科研的", "由公安机关、民政部门共同办理手续", .assignment⟩
theorem rule_8804e5c6d0ff_19 (e : Evidence) :
    applyRule check_8804e5c6d0ff_19 e = result check_8804e5c6d0ff_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8804e5c6d0ff_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8804e5c6d0ff_19.response = .yes :=
  triggered_iff check_8804e5c6d0ff_19 e
example : tests check_8804e5c6d0ff_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第二十七条（节选）　建设、勘察、设计、施工、监理、工程质量检测、施工图审查、运营维护等单位，违反本条例规定的，依照有关规定将违法行为记入行业信用监管系统。
分句明示条件·完整前件与适用依据分支
-/
def check_ca3361116b48_27 : Rule :=
  ⟨"建设、勘察、设计、施工、监理、工程质量检测、施工图审查、运营维护等单位，违反本条例规定的", "依照有关规定将违法行为记入行业信用监管系统", .referral⟩
theorem rule_ca3361116b48_27 (e : Evidence) :
    applyRule check_ca3361116b48_27 e = result check_ca3361116b48_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca3361116b48_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca3361116b48_27.response = .yes :=
  triggered_iff check_ca3361116b48_27 e
example : tests check_ca3361116b48_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
