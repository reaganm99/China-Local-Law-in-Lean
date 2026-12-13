import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第四十三条（节选）　未成立城市管理行政执法部门的区(市)县，由有关行政管理部门实施。
事项与原文指定办理方
-/
def check_150ddaea0c1c_43 : Rule :=
  ⟨"未成立城市管理行政执法部门的区(市)县，", "由有关行政管理部门实施", .assignment⟩
theorem rule_150ddaea0c1c_43 (e : Evidence) :
    applyRule check_150ddaea0c1c_43 e = result check_150ddaea0c1c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_150ddaea0c1c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_150ddaea0c1c_43.response = .yes :=
  triggered_iff check_150ddaea0c1c_43 e
example : tests check_150ddaea0c1c_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第十六条（节选）　犬只个体信息识别的具体办法由市人民政府公安机关另行制定。
事项与原文指定办理方
-/
def check_ee8c05b55d4d_16 : Rule :=
  ⟨"犬只个体信息识别的具体办法", "由市人民政府公安机关另行制定", .assignment⟩
theorem rule_ee8c05b55d4d_16 (e : Evidence) :
    applyRule check_ee8c05b55d4d_16 e = result check_ee8c05b55d4d_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee8c05b55d4d_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee8c05b55d4d_16.response = .yes :=
  triggered_iff check_ee8c05b55d4d_16 e
example : tests check_ee8c05b55d4d_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十一条（节选）　地铁、轻轨车站出入口边沿以外和有轨电车开放式车站区域的畅通及秩序维护工作由公安、城市管理、交通运输等部门负责。
事项与原文指定办理方
-/
def check_41d7b33bcc53_31 : Rule :=
  ⟨"地铁、轻轨车站出入口边沿以外和有轨电车开放式车站区域的畅通及秩序维护工作", "由公安、城市管理、交通运输等部门负责", .assignment⟩
theorem rule_41d7b33bcc53_31 (e : Evidence) :
    applyRule check_41d7b33bcc53_31 e = result check_41d7b33bcc53_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41d7b33bcc53_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41d7b33bcc53_31.response = .yes :=
  triggered_iff check_41d7b33bcc53_31 e
example : tests check_41d7b33bcc53_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第十三条（节选）　城市管理、住建、交通运输、公安、规划和自然资源、公园城市、经信、水务、生态环境等部门在各自职责范围内对扬尘污染防治实施监督管理，具体办法由市人民政府另行制定。
事项与原文指定办理方
-/
def check_e5d34c41c2db_13 : Rule :=
  ⟨"城市管理、住建、交通运输、公安、规划和自然资源、公园城市、经信、水务、生态环境等部门在各自职责范围内对扬尘污染防治实施监督管理，具体办法", "由市人民政府另行制定", .assignment⟩
theorem rule_e5d34c41c2db_13 (e : Evidence) :
    applyRule check_e5d34c41c2db_13 e = result check_e5d34c41c2db_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5d34c41c2db_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5d34c41c2db_13.response = .yes :=
  triggered_iff check_e5d34c41c2db_13 e
example : tests check_e5d34c41c2db_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第九条（节选）　本市锦江区、青羊区、金牛区、武侯区、成华区行政区域内以及其他区伸入G4201绕城高速公路外侧五百米生态保护带以内的地区，根据道路交通情况实行摩托车限制通行，具体限制办法由市人民政府制定并公布。
事项与原文指定办理方
-/
def check_e4e65d7c4a9f_9 : Rule :=
  ⟨"本市锦江区、青羊区、金牛区、武侯区、成华区行政区域内以及其他区伸入G4201绕城高速公路外侧五百米生态保护带以内的地区，根据道路交通情况实行摩托车限制通行，具体限制办法", "由市人民政府制定并公布", .assignment⟩
theorem rule_e4e65d7c4a9f_9 (e : Evidence) :
    applyRule check_e4e65d7c4a9f_9 e = result check_e4e65d7c4a9f_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4e65d7c4a9f_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4e65d7c4a9f_9.response = .yes :=
  triggered_iff check_e4e65d7c4a9f_9 e
example : tests check_e4e65d7c4a9f_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第四条（节选）　本市社会急救医疗按照统筹规划、整合资源、合理配置、提高效能的原则，由市卫生健康主管部门统一组织、管理、实施。
事项与原文指定办理方
-/
def check_584a32c36a02_4 : Rule :=
  ⟨"本市社会急救医疗按照统筹规划、整合资源、合理配置、提高效能的原则，", "由市卫生健康主管部门统一组织、管理、实施", .assignment⟩
theorem rule_584a32c36a02_4 (e : Evidence) :
    applyRule check_584a32c36a02_4 e = result check_584a32c36a02_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_584a32c36a02_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_584a32c36a02_4.response = .yes :=
  triggered_iff check_584a32c36a02_4 e
example : tests check_584a32c36a02_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
