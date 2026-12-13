import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第三十三条（节选）　强制农业劳动者应用农业技术或者未经试验、示范，盲目推广农业技术，造成经济损失的，由责任者赔偿经济损失，并由其主管部门给予行政处分；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f2cfa542b52f_33 : Rule :=
  ⟨"强制农业劳动者应用农业技术或者未经试验、示范，盲目推广农业技术，造成经济损失的", "由责任者赔偿经济损失，并由其主管部门给予行政处分", .assignment⟩
theorem rule_f2cfa542b52f_33 (e : Evidence) :
    applyRule check_f2cfa542b52f_33 e = result check_f2cfa542b52f_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f2cfa542b52f_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f2cfa542b52f_33.response = .yes :=
  triggered_iff check_f2cfa542b52f_33 e
example : tests check_f2cfa542b52f_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第三十五条（节选）　拒付或拖欠九十日以上的，由市节约用水管理部门申请人民法院强制收缴。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fcab172d4a99_35 : Rule :=
  ⟨"拒付或拖欠九十日以上的", "由市节约用水管理部门申请人民法院强制收缴", .assignment⟩
theorem rule_fcab172d4a99_35 (e : Evidence) :
    applyRule check_fcab172d4a99_35 e = result check_fcab172d4a99_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fcab172d4a99_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fcab172d4a99_35.response = .yes :=
  triggered_iff check_fcab172d4a99_35 e
example : tests check_fcab172d4a99_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十七条（节选）　情节严重的，由县（市）区教育主管部门责令停止招生、停止办学，对直接负责的主管人员和其他直接责任人员依法给予处分，并对幼儿园处二千元以上五千元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d9106782bc39_47 : Rule :=
  ⟨"情节严重的", "由县（市）区教育主管部门责令停止招生、停止办学，对直接负责的主管人员和其他直接责任人员依法给予处分，并对幼儿园处二千元以上五千元以下罚款", .assignment⟩
theorem rule_d9106782bc39_47 (e : Evidence) :
    applyRule check_d9106782bc39_47 e = result check_d9106782bc39_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d9106782bc39_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d9106782bc39_47.response = .yes :=
  triggered_iff check_d9106782bc39_47 e
example : tests check_d9106782bc39_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第七十七条（节选）　当事人依照《中华人民共和国物权法》第二十八条至第三十条规定享有房地产权利但未及时申请登记，导致登记机构仍依房屋登记簿记载的内容办理登记，造成其损害的，由当事人承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d00e61dcbfa1_77 : Rule :=
  ⟨"当事人依照《中华人民共和国物权法》第二十八条至第三十条规定享有房地产权利但未及时申请登记，导致登记机构仍依房屋登记簿记载的内容办理登记，造成其损害的", "由当事人承担", .assignment⟩
theorem rule_d00e61dcbfa1_77 (e : Evidence) :
    applyRule check_d00e61dcbfa1_77 e = result check_d00e61dcbfa1_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d00e61dcbfa1_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d00e61dcbfa1_77.response = .yes :=
  triggered_iff check_d00e61dcbfa1_77 e
example : tests check_d00e61dcbfa1_77 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四十七条（节选）　构成违反治安管理行为的，由公安机关依法给予行政处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_496f77c7568f_47 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予行政处罚", .assignment⟩
theorem rule_496f77c7568f_47 (e : Evidence) :
    applyRule check_496f77c7568f_47 e = result check_496f77c7568f_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_496f77c7568f_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_496f77c7568f_47.response = .yes :=
  triggered_iff check_496f77c7568f_47 e
example : tests check_496f77c7568f_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十七条（节选）　没有条件开垦或者开垦的耕地不符合要求的，必须按照省有关规定缴纳耕地开垦费，专款用于开垦新的耕地。
条件或办理时点对应的完整前件与应办分支
-/
def check_ed6aa9107147_17 : Rule :=
  ⟨"没有条件开垦或者开垦的耕地不符合要求的", "必须按照省有关规定缴纳耕地开垦费，专款用于开垦新的耕地", .duty⟩
theorem rule_ed6aa9107147_17 (e : Evidence) :
    applyRule check_ed6aa9107147_17 e = result check_ed6aa9107147_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6aa9107147_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6aa9107147_17.response = .yes :=
  triggered_iff check_ed6aa9107147_17 e
example : tests check_ed6aa9107147_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第四十三条（节选）　违反本条例规定，非院前医疗急救机构设置“120”电话号码或者其他任何形式的院前医疗急救呼叫电话的，由卫生健康主管部门通知通信管理部门予以处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ce4d30c74586_43 : Rule :=
  ⟨"违反本条例规定，非院前医疗急救机构设置“120”电话号码或者其他任何形式的院前医疗急救呼叫电话的", "由卫生健康主管部门通知通信管理部门予以处理", .assignment⟩
theorem rule_ce4d30c74586_43 (e : Evidence) :
    applyRule check_ce4d30c74586_43 e = result check_ce4d30c74586_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce4d30c74586_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce4d30c74586_43.response = .yes :=
  triggered_iff check_ce4d30c74586_43 e
example : tests check_ce4d30c74586_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
