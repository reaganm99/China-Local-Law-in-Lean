import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第四十四条（节选）　违反本条例规定，有下列情形之一的，由公安机关依照相关法律法规予以处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_85417078c8b3_44 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的", "由公安机关依照相关法律法规予以处罚", .assignment⟩
theorem rule_85417078c8b3_44 (e : Evidence) :
    applyRule check_85417078c8b3_44 e = result check_85417078c8b3_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85417078c8b3_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85417078c8b3_44.response = .yes :=
  triggered_iff check_85417078c8b3_44 e
example : tests check_85417078c8b3_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第九条（节选）　代管房屋代管期满，代管人可提请人民法院发出公告寻找权利人，公告期满后无人提出所有权主张的，由登记机关按照人民法院的裁定予以登记。
按条内指引核对完整前件与指定办理分支
-/
def check_20d1ccc376ad_9 : Rule :=
  ⟨"代管房屋代管期满，代管人可提请人民法院发出公告寻找权利人，公告期满后无人提出所有权主张的", "由登记机关按照人民法院的裁定予以登记", .assignment⟩
theorem rule_20d1ccc376ad_9 (e : Evidence) :
    applyRule check_20d1ccc376ad_9 e = result check_20d1ccc376ad_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20d1ccc376ad_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20d1ccc376ad_9.response = .yes :=
  triggered_iff check_20d1ccc376ad_9 e
example : tests check_20d1ccc376ad_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十五条（节选）　造成损失的，由市、自治县人民政府责令越权审批部门赔偿损失，并由越权审批部门追究直接责任者的经济、行政责任，构成犯罪的，由司法机关依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_2665932de1b0_55 : Rule :=
  ⟨"造成损失的，由市、自治县人民政府责令越权审批部门赔偿损失，并由越权审批部门追究直接责任者的经济、行政责任，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_2665932de1b0_55 (e : Evidence) :
    applyRule check_2665932de1b0_55 e = result check_2665932de1b0_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2665932de1b0_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2665932de1b0_55.response = .yes :=
  triggered_iff check_2665932de1b0_55 e
example : tests check_2665932de1b0_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第二十七条（节选）　违反本条例规定，有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_fd4160b97f50_27 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .assignment⟩
theorem rule_fd4160b97f50_27 (e : Evidence) :
    applyRule check_fd4160b97f50_27 e = result check_fd4160b97f50_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd4160b97f50_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd4160b97f50_27.response = .yes :=
  triggered_iff check_fd4160b97f50_27 e
example : tests check_fd4160b97f50_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
