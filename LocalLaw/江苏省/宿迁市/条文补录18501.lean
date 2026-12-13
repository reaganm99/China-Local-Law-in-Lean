import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十五条（节选）　因本条例第十四条规定的情形变更城市绿线的，市、县规划行政主管部门应当在变更方案提出前，会同同级绿化行政主管部门组织论证会或者听证会对绿线变更的必要性和可行性进行评估，并征求公众意见。
按条内指引核对完整前件与应办分支
-/
def check_bd5ad874cf01_15 : Rule :=
  ⟨"因本条例第十四条规定的情形变更城市绿线的", "市、县规划行政主管部门应当在变更方案提出前，会同同级绿化行政主管部门组织论证会或者听证会对绿线变更的必要性和可行性进行评估，并征求公众意见", .duty⟩
theorem rule_bd5ad874cf01_15 (e : Evidence) :
    applyRule check_bd5ad874cf01_15 e = result check_bd5ad874cf01_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd5ad874cf01_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd5ad874cf01_15.response = .yes :=
  triggered_iff check_bd5ad874cf01_15 e
example : tests check_bd5ad874cf01_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第五十五条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理行政执法部门行使的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_bd5ad874cf01_55 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理行政执法部门行使的", "从其规定", .referral⟩
theorem rule_bd5ad874cf01_55 (e : Evidence) :
    applyRule check_bd5ad874cf01_55 e = result check_bd5ad874cf01_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd5ad874cf01_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd5ad874cf01_55.response = .yes :=
  triggered_iff check_bd5ad874cf01_55 e
example : tests check_bd5ad874cf01_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第三十七条（节选）　违反本条例规定，施工单位、建设单位、贮存堆放易产生扬尘物料的场所和预拌混凝土及砂浆生产企业未采取扬尘防治措施，受到罚款处罚，被责令改正的，依法作出处罚决定的主管部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并及时采取措施制止违法行为。
按条内指引核对完整前件与可选分支
-/
def check_b1c05b6a9296_37 : Rule :=
  ⟨"违反本条例规定，施工单位、建设单位、贮存堆放易产生扬尘物料的场所和预拌混凝土及砂浆生产企业未采取扬尘防治措施，受到罚款处罚，被责令改正的，依法作出处罚决定的主管部门应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的", "可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并及时采取措施制止违法行为", .option⟩
theorem rule_b1c05b6a9296_37 (e : Evidence) :
    applyRule check_b1c05b6a9296_37 e = result check_b1c05b6a9296_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1c05b6a9296_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1c05b6a9296_37.response = .yes :=
  triggered_iff check_b1c05b6a9296_37 e
example : tests check_b1c05b6a9296_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
