import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第八条（节选）　规划建设的居民住宅区服务人口未达到3000人的，由县（市）自然资源主管部门根据幼儿园布局专项规划，测算配建幼儿园数量、规模和当年当地幼儿园生均建设成本等相关数据，报同级人民政府批准，在合理服务半径范围内，整合周边小区资源，结合开发建设时序，统筹规划就近选址配建幼儿园。
分句明示条件·完整前件与指定办理分支
-/
def check_25a9e8f2d5c8_8 : Rule :=
  ⟨"规划建设的居民住宅区服务人口未达到3000人的", "由县（市）自然资源主管部门根据幼儿园布局专项规划，测算配建幼儿园数量、规模和当年当地幼儿园生均建设成本等相关数据，报同级人民政府批准，在合理服务半径范围内，整合周边小区资源，结合开发建设时序，统筹规划就近选址配建幼儿园", .assignment⟩
theorem rule_25a9e8f2d5c8_8 (e : Evidence) :
    applyRule check_25a9e8f2d5c8_8 e = result check_25a9e8f2d5c8_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25a9e8f2d5c8_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25a9e8f2d5c8_8.response = .yes :=
  triggered_iff check_25a9e8f2d5c8_8 e
example : tests check_25a9e8f2d5c8_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第二十二条（节选）　校外托管机构违反本条例第十五条第一款、第三款规定的，由人力资源和社会保障、市场监督管理等部门按照职责分工依法予以查处；
分句明示条件·完整前件与指定办理分支
-/
def check_058ec2872ee9_22 : Rule :=
  ⟨"校外托管机构违反本条例第十五条第一款、第三款规定的", "由人力资源和社会保障、市场监督管理等部门按照职责分工依法予以查处", .assignment⟩
theorem rule_058ec2872ee9_22 (e : Evidence) :
    applyRule check_058ec2872ee9_22 e = result check_058ec2872ee9_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_058ec2872ee9_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_058ec2872ee9_22.response = .yes :=
  triggered_iff check_058ec2872ee9_22 e
example : tests check_058ec2872ee9_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第十四条（节选）　列入自治州人民代表大会会议议程的单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该单行条例、地方性法规案的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_e6983cc7edef_14 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的单行条例、地方性法规案，在交付表决前，提案人要求撤回的", "应当说明理由，经主席团同意，并向大会报告，对该单行条例、地方性法规案的审议即行终止", .duty⟩
theorem rule_e6983cc7edef_14 (e : Evidence) :
    applyRule check_e6983cc7edef_14 e = result check_e6983cc7edef_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6983cc7edef_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6983cc7edef_14.response = .yes :=
  triggered_iff check_e6983cc7edef_14 e
example : tests check_e6983cc7edef_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
