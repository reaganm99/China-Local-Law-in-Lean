import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十七条（节选）　城乡规划主管部门在监督检查时、城市管理行政执法部门在监督检查和查处违反城乡规划管理的行为时，发现国家机关工作人员依法应当给予行政处分的，应当向其任免机关或者监察机关提出处分建议。
按条内指引核对完整前件与应办分支
-/
def check_e171b07aa5df_87 : Rule :=
  ⟨"城乡规划主管部门在监督检查时、城市管理行政执法部门在监督检查和查处违反城乡规划管理的行为时，发现国家机关工作人员依法应当给予行政处分的", "应当向其任免机关或者监察机关提出处分建议", .duty⟩
theorem rule_e171b07aa5df_87 (e : Evidence) :
    applyRule check_e171b07aa5df_87 e = result check_e171b07aa5df_87.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e171b07aa5df_87.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e171b07aa5df_87.response = .yes :=
  triggered_iff check_e171b07aa5df_87 e
example : tests check_e171b07aa5df_87 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第四十六条（节选）　违反本条例规定，应当由设置人自行拆除而逾期不拆除的，由综合行政执法部门依法申请人民法院强制执行；
按条内指引核对完整前件与指定办理分支
-/
def check_3dd15d4afca7_46 : Rule :=
  ⟨"违反本条例规定，应当由设置人自行拆除而逾期不拆除的", "由综合行政执法部门依法申请人民法院强制执行", .assignment⟩
theorem rule_3dd15d4afca7_46 (e : Evidence) :
    applyRule check_3dd15d4afca7_46 e = result check_3dd15d4afca7_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3dd15d4afca7_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3dd15d4afca7_46.response = .yes :=
  triggered_iff check_3dd15d4afca7_46 e
example : tests check_3dd15d4afca7_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十六条（节选）　符合本条例第八条规定应当优先应用钢结构的建设项目，项目建设主体未应用钢结构建筑的，应当在规划、用地、招投标、设计审图、施工管理等环节予以引导。
按条内指引核对完整前件与应办分支
-/
def check_f3f9f3acdb3d_16 : Rule :=
  ⟨"符合本条例第八条规定应当优先应用钢结构的建设项目，项目建设主体未应用钢结构建筑的", "应当在规划、用地、招投标、设计审图、施工管理等环节予以引导", .duty⟩
theorem rule_f3f9f3acdb3d_16 (e : Evidence) :
    applyRule check_f3f9f3acdb3d_16 e = result check_f3f9f3acdb3d_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3f9f3acdb3d_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3f9f3acdb3d_16.response = .yes :=
  triggered_iff check_f3f9f3acdb3d_16 e
example : tests check_f3f9f3acdb3d_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第四十五条（节选）　违反本条例规定，有下列行为之一的，由公安机关依照有关法律、法规的规定予以处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_cbf5d8cc7190_45 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由公安机关依照有关法律、法规的规定予以处罚", .assignment⟩
theorem rule_cbf5d8cc7190_45 (e : Evidence) :
    applyRule check_cbf5d8cc7190_45 e = result check_cbf5d8cc7190_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cbf5d8cc7190_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cbf5d8cc7190_45.response = .yes :=
  triggered_iff check_cbf5d8cc7190_45 e
example : tests check_cbf5d8cc7190_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
