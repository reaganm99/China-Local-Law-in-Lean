import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第二十四条（节选）　违反本条例规定，私自转让取水权的单位或者个人，由水行政主管部门依法给予处罚。
事项与原文指定办理方
-/
def check_d37420083469_24 : Rule :=
  ⟨"违反本条例规定，私自转让取水权的单位或者个人，", "由水行政主管部门依法给予处罚", .assignment⟩
theorem rule_d37420083469_24 (e : Evidence) :
    applyRule check_d37420083469_24 e = result check_d37420083469_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d37420083469_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d37420083469_24.response = .yes :=
  triggered_iff check_d37420083469_24 e
example : tests check_d37420083469_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
原文节选
第四条（节选）　街道工作委员会负责人，由区（市）人民代表大会常务委员会会议任免。
事项与原文指定办理方
-/
def check_88cca4dc22a5_4 : Rule :=
  ⟨"街道工作委员会负责人，", "由区（市）人民代表大会常务委员会会议任免", .assignment⟩
theorem rule_88cca4dc22a5_4 (e : Evidence) :
    applyRule check_88cca4dc22a5_4 e = result check_88cca4dc22a5_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88cca4dc22a5_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88cca4dc22a5_4.response = .yes :=
  triggered_iff check_88cca4dc22a5_4 e
example : tests check_88cca4dc22a5_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第三十一条（节选）　热费由供热单位向热用户收取；
事项与原文指定办理方
-/
def check_0d7fe684ef23_31 : Rule :=
  ⟨"热费", "由供热单位向热用户收取", .assignment⟩
theorem rule_0d7fe684ef23_31 (e : Evidence) :
    applyRule check_0d7fe684ef23_31 e = result check_0d7fe684ef23_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d7fe684ef23_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d7fe684ef23_31.response = .yes :=
  triggered_iff check_0d7fe684ef23_31 e
example : tests check_0d7fe684ef23_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四十六条（节选）　在城市规划区内，未取得建设用地规划许可证或者违反建设用地规划许可证规定占用的土地，由市、县（市）人民政府责令退回，限期恢复原地形地貌；
事项与原文指定办理方
-/
def check_177735afc76c_46 : Rule :=
  ⟨"在城市规划区内，未取得建设用地规划许可证或者违反建设用地规划许可证规定占用的土地，", "由市、县（市）人民政府责令退回，限期恢复原地形地貌", .assignment⟩
theorem rule_177735afc76c_46 (e : Evidence) :
    applyRule check_177735afc76c_46 e = result check_177735afc76c_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_177735afc76c_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_177735afc76c_46.response = .yes :=
  triggered_iff check_177735afc76c_46 e
example : tests check_177735afc76c_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十三条（节选）　侵害人无力承担的部分,由民政部门解决。
事项与原文指定办理方
-/
def check_86a89776543f_13 : Rule :=
  ⟨"侵害人无力承担的部分,", "由民政部门解决", .assignment⟩
theorem rule_86a89776543f_13 (e : Evidence) :
    applyRule check_86a89776543f_13 e = result check_86a89776543f_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86a89776543f_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86a89776543f_13.response = .yes :=
  triggered_iff check_86a89776543f_13 e
example : tests check_86a89776543f_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第十七条（节选）　在校大学生服义务兵役期间，其家庭优待金由批准入伍地的县级人民政府按当地城镇义务兵家庭优待金标准予以发放。
事项与原文指定办理方
-/
def check_7eeae4dcf4f9_17 : Rule :=
  ⟨"在校大学生服义务兵役期间，其家庭优待金", "由批准入伍地的县级人民政府按当地城镇义务兵家庭优待金标准予以发放", .assignment⟩
theorem rule_7eeae4dcf4f9_17 (e : Evidence) :
    applyRule check_7eeae4dcf4f9_17 e = result check_7eeae4dcf4f9_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7eeae4dcf4f9_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7eeae4dcf4f9_17.response = .yes :=
  triggered_iff check_7eeae4dcf4f9_17 e
example : tests check_7eeae4dcf4f9_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第二十五条（节选）　违反本条例规定，私自转让取水权的单位或者个人，由水行政主管部门依法给予处罚。
事项与原文指定办理方
-/
def check_5289593fbb88_25 : Rule :=
  ⟨"违反本条例规定，私自转让取水权的单位或者个人，", "由水行政主管部门依法给予处罚", .assignment⟩
theorem rule_5289593fbb88_25 (e : Evidence) :
    applyRule check_5289593fbb88_25 e = result check_5289593fbb88_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5289593fbb88_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5289593fbb88_25.response = .yes :=
  triggered_iff check_5289593fbb88_25 e
example : tests check_5289593fbb88_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第三十六条（节选）　扑救森林火灾发生的费用，由县（市、区）人民政府根据国家有关规定协调支付，市人民政府根据火灾损失情况给予适当补助。
事项与原文指定办理方
-/
def check_79e935a19015_36 : Rule :=
  ⟨"扑救森林火灾发生的费用，", "由县（市、区）人民政府根据国家有关规定协调支付，市人民政府根据火灾损失情况给予适当补助", .assignment⟩
theorem rule_79e935a19015_36 (e : Evidence) :
    applyRule check_79e935a19015_36 e = result check_79e935a19015_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_79e935a19015_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_79e935a19015_36.response = .yes :=
  triggered_iff check_79e935a19015_36 e
example : tests check_79e935a19015_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第二十三条（节选）　艾滋病病人由市卫生计生行政部门指定的医疗机构进行治疗。
事项与原文指定办理方
-/
def check_dad72953b103_23 : Rule :=
  ⟨"艾滋病病人", "由市卫生计生行政部门指定的医疗机构进行治疗", .assignment⟩
theorem rule_dad72953b103_23 (e : Evidence) :
    applyRule check_dad72953b103_23 e = result check_dad72953b103_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dad72953b103_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dad72953b103_23.response = .yes :=
  triggered_iff check_dad72953b103_23 e
example : tests check_dad72953b103_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五十三条（节选）　公安机关交通管理部门因处理交通违法以及交通事故需要扣留车辆的，所产生的费用由市、县（市、区）人民政府财政保障。
事项与原文指定办理方
-/
def check_58a46af76686_53 : Rule :=
  ⟨"公安机关交通管理部门因处理交通违法以及交通事故需要扣留车辆的，所产生的费用", "由市、县（市、区）人民政府财政保障", .assignment⟩
theorem rule_58a46af76686_53 (e : Evidence) :
    applyRule check_58a46af76686_53 e = result check_58a46af76686_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58a46af76686_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58a46af76686_53.response = .yes :=
  triggered_iff check_58a46af76686_53 e
example : tests check_58a46af76686_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
