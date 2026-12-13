import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十三条（节选）　行业组织、企业事业组织自办的中等职业学校，由举办单位自行管理；
事项与原文指定办理方
-/
def check_a89cd1c9031c_13 : Rule :=
  ⟨"行业组织、企业事业组织自办的中等职业学校，", "由举办单位自行管理", .assignment⟩
theorem rule_a89cd1c9031c_13 (e : Evidence) :
    applyRule check_a89cd1c9031c_13 e = result check_a89cd1c9031c_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a89cd1c9031c_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a89cd1c9031c_13.response = .yes :=
  triggered_iff check_a89cd1c9031c_13 e
example : tests check_a89cd1c9031c_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三十九条（节选）　有关部门违反本条例有关规定，不履行相应职责和义务，由市或县（市）人民政府对直接负责的主管人员和其他直接责任人员给予批评或行政处分。
事项与原文指定办理方
-/
def check_a89cd1c9031c_39 : Rule :=
  ⟨"有关部门违反本条例有关规定，不履行相应职责和义务，", "由市或县（市）人民政府对直接负责的主管人员和其他直接责任人员给予批评或行政处分", .assignment⟩
theorem rule_a89cd1c9031c_39 (e : Evidence) :
    applyRule check_a89cd1c9031c_39 e = result check_a89cd1c9031c_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a89cd1c9031c_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a89cd1c9031c_39.response = .yes :=
  triggered_iff check_a89cd1c9031c_39 e
example : tests check_a89cd1c9031c_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第二十七条（节选）　农业机械作业事故由农业机械管理部门依照国家有关规定处理；
事项与原文指定办理方
-/
def check_4c123555cc00_27 : Rule :=
  ⟨"农业机械作业事故", "由农业机械管理部门依照国家有关规定处理", .assignment⟩
theorem rule_4c123555cc00_27 (e : Evidence) :
    applyRule check_4c123555cc00_27 e = result check_4c123555cc00_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c123555cc00_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c123555cc00_27.response = .yes :=
  triggered_iff check_4c123555cc00_27 e
example : tests check_4c123555cc00_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第四十七条（节选）　经省人民政府批准，城乡规划、住房和城乡建设、城市绿化等法律、法规规定的行政处罚权划归市、区县（市）综合行政执法部门行使的，本条例规定的行政处罚权及相关监督检查权，由同级综合行政执法部门行使。
事项与原文指定办理方
-/
def check_ff74d3ef57ae_47 : Rule :=
  ⟨"经省人民政府批准，城乡规划、住房和城乡建设、城市绿化等法律、法规规定的行政处罚权划归市、区县（市）综合行政执法部门行使的，本条例规定的行政处罚权及相关监督检查权，", "由同级综合行政执法部门行使", .assignment⟩
theorem rule_ff74d3ef57ae_47 (e : Evidence) :
    applyRule check_ff74d3ef57ae_47 e = result check_ff74d3ef57ae_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff74d3ef57ae_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff74d3ef57ae_47.response = .yes :=
  triggered_iff check_ff74d3ef57ae_47 e
example : tests check_ff74d3ef57ae_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第五十三条（节选）　本条例规定的评估和房屋重置价、搬迁费、临时安置费、停产停业损失补偿费的确定以及货币补偿奖励和购房补助、公摊面积补助、签约腾退奖励的具体办法，由市人民政府另行制定并公布。
事项与原文指定办理方
-/
def check_1c9aab94460e_53 : Rule :=
  ⟨"本条例规定的评估和房屋重置价、搬迁费、临时安置费、停产停业损失补偿费的确定以及货币补偿奖励和购房补助、公摊面积补助、签约腾退奖励的具体办法，", "由市人民政府另行制定并公布", .assignment⟩
theorem rule_1c9aab94460e_53 (e : Evidence) :
    applyRule check_1c9aab94460e_53 e = result check_1c9aab94460e_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c9aab94460e_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c9aab94460e_53.response = .yes :=
  triggered_iff check_1c9aab94460e_53 e
example : tests check_1c9aab94460e_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第四十条（节选）　档案损失的赔偿额度，由市或者区县（市）档案行政管理部门组织有关专家评估确定。
事项与原文指定办理方
-/
def check_3cae32e0732e_40 : Rule :=
  ⟨"档案损失的赔偿额度，", "由市或者区县（市）档案行政管理部门组织有关专家评估确定", .assignment⟩
theorem rule_3cae32e0732e_40 (e : Evidence) :
    applyRule check_3cae32e0732e_40 e = result check_3cae32e0732e_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cae32e0732e_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cae32e0732e_40.response = .yes :=
  triggered_iff check_3cae32e0732e_40 e
example : tests check_3cae32e0732e_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第二十八条（节选）　企业以税后利润在本地投资办学的，与其投资额对应的企业所得税地方所得部分，由同级财政列收列支予以返还，全额用于办学。
事项与原文指定办理方
-/
def check_3ee3c60b51c1_28 : Rule :=
  ⟨"企业以税后利润在本地投资办学的，与其投资额对应的企业所得税地方所得部分，", "由同级财政列收列支予以返还，全额用于办学", .assignment⟩
theorem rule_3ee3c60b51c1_28 (e : Evidence) :
    applyRule check_3ee3c60b51c1_28 e = result check_3ee3c60b51c1_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ee3c60b51c1_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ee3c60b51c1_28.response = .yes :=
  triggered_iff check_3ee3c60b51c1_28 e
example : tests check_3ee3c60b51c1_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第二十八条（节选）　对直接负责的主管人员和其他直接责任人员由有关部门给予批评或者依法给予处分。
事项与原文指定办理方
-/
def check_ad434c1bc0a2_28 : Rule :=
  ⟨"对直接负责的主管人员和其他直接责任人员", "由有关部门给予批评或者依法给予处分", .assignment⟩
theorem rule_ad434c1bc0a2_28 (e : Evidence) :
    applyRule check_ad434c1bc0a2_28 e = result check_ad434c1bc0a2_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad434c1bc0a2_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad434c1bc0a2_28.response = .yes :=
  triggered_iff check_ad434c1bc0a2_28 e
example : tests check_ad434c1bc0a2_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第十八条（节选）　未实行物业管理的居住区，由所在地的村（居）民委员会为管理责任人；
事项与原文指定办理方
-/
def check_1532cc55f251_18 : Rule :=
  ⟨"未实行物业管理的居住区，", "由所在地的村（居）民委员会为管理责任人", .assignment⟩
theorem rule_1532cc55f251_18 (e : Evidence) :
    applyRule check_1532cc55f251_18 e = result check_1532cc55f251_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1532cc55f251_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1532cc55f251_18.response = .yes :=
  triggered_iff check_1532cc55f251_18 e
example : tests check_1532cc55f251_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十八条（节选）　新区与慈溪市财政分成比例，由新区管委会和慈溪市人民政府协商确定。
事项与原文指定办理方
-/
def check_434b2668630b_18 : Rule :=
  ⟨"新区与慈溪市财政分成比例，", "由新区管委会和慈溪市人民政府协商确定", .assignment⟩
theorem rule_434b2668630b_18 (e : Evidence) :
    applyRule check_434b2668630b_18 e = result check_434b2668630b_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_434b2668630b_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_434b2668630b_18.response = .yes :=
  triggered_iff check_434b2668630b_18 e
example : tests check_434b2668630b_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
