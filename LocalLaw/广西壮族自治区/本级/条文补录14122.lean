import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十条（节选）　园区管理机构可以根据发展需要，提出行使自治区级、设区的市级和县级管理权限的目录，依照法定程序报有权机关批准后实施，并向社会公布。
经准许或通过后的事项时序
-/
def check_2448ebc1a6ee_10 : Rule :=
  ⟨"园区管理机构可以根据发展需要，提出行使自治区级、设区的市级和县级管理权限的目录，依照法定程序报有权机关批准后", .positive, "实施，并向社会公布"⟩
theorem rule_2448ebc1a6ee_10 (e : Evidence) :
    review check_2448ebc1a6ee_10 e = .inOrder ↔ e.scope check_2448ebc1a6ee_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2448ebc1a6ee_10.before = .yes ∧ requiredOutcome check_2448ebc1a6ee_10 e = .yes ∧
      e.secondRecorded check_2448ebc1a6ee_10.next = .yes ∧ ∃ i j, e.position check_2448ebc1a6ee_10.before = some i ∧
        e.position check_2448ebc1a6ee_10.next = some j ∧ i < j :=
  order_iff check_2448ebc1a6ee_10 e
example : tests check_2448ebc1a6ee_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十二条（节选）　集中供水工程的勘察、设计、施工、监理,应当符合国家和自治区有关规定,材料和设备应当符合有关质量标准,工程经验收合格后方可正式投入使用。
经准许或通过后的事项时序
-/
def check_a762b80d8c52_12 : Rule :=
  ⟨"集中供水工程的勘察、设计、施工、监理,应当符合国家和自治区有关规定,材料和设备应当符合有关质量标准,工程经验收合格后", .positive, "方可正式投入使用"⟩
theorem rule_a762b80d8c52_12 (e : Evidence) :
    review check_a762b80d8c52_12 e = .inOrder ↔ e.scope check_a762b80d8c52_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a762b80d8c52_12.before = .yes ∧ requiredOutcome check_a762b80d8c52_12 e = .yes ∧
      e.secondRecorded check_a762b80d8c52_12.next = .yes ∧ ∃ i j, e.position check_a762b80d8c52_12.before = some i ∧
        e.position check_a762b80d8c52_12.next = some j ∧ i < j :=
  order_iff check_a762b80d8c52_12 e
example : tests check_a762b80d8c52_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第八条（节选）　设区的市、县级人民政府水行政主管部门应当按照河道管理权限组织编制河道采砂规划，并征求同级国土资源、环境保护、交通运输、旅游发展、海事、规划等有关部门意见，经上一级水行政主管部门同意后报本级人民政府批准实施。
经准许或通过后的事项时序
-/
def check_ef0837f3a3ad_8 : Rule :=
  ⟨"设区的市、县级人民政府水行政主管部门应当按照河道管理权限组织编制河道采砂规划，并征求同级国土资源、环境保护、交通运输、旅游发展、海事、规划等有关部门意见，经上一级水行政主管部门同意后", .positive, "报本级人民政府批准实施"⟩
theorem rule_ef0837f3a3ad_8 (e : Evidence) :
    review check_ef0837f3a3ad_8 e = .inOrder ↔ e.scope check_ef0837f3a3ad_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ef0837f3a3ad_8.before = .yes ∧ requiredOutcome check_ef0837f3a3ad_8 e = .yes ∧
      e.secondRecorded check_ef0837f3a3ad_8.next = .yes ∧ ∃ i j, e.position check_ef0837f3a3ad_8.before = some i ∧
        e.position check_ef0837f3a3ad_8.next = some j ∧ i < j :=
  order_iff check_ef0837f3a3ad_8 e
set_option maxRecDepth 4096 in
example : tests check_ef0837f3a3ad_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十四条（节选）　漓江流域市、县人民政府水行政主管部门会同同级有关部门依据流域水中长期供求规划、流域供水专业规划和当地的实际情况，制定本行政区域的水中长期供求规划，经本级人民政府审查批准后执行。
经准许或通过后的事项时序
-/
def check_7f50d9566151_24 : Rule :=
  ⟨"漓江流域市、县人民政府水行政主管部门会同同级有关部门依据流域水中长期供求规划、流域供水专业规划和当地的实际情况，制定本行政区域的水中长期供求规划，经本级人民政府审查批准后", .positive, "执行"⟩
theorem rule_7f50d9566151_24 (e : Evidence) :
    review check_7f50d9566151_24 e = .inOrder ↔ e.scope check_7f50d9566151_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7f50d9566151_24.before = .yes ∧ requiredOutcome check_7f50d9566151_24 e = .yes ∧
      e.secondRecorded check_7f50d9566151_24.next = .yes ∧ ∃ i j, e.position check_7f50d9566151_24.before = some i ∧
        e.position check_7f50d9566151_24.next = some j ∧ i < j :=
  order_iff check_7f50d9566151_24 e
example : tests check_7f50d9566151_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十七条（节选）　守信激励对象的具体评定办法和标准由县级以上人民政府发展改革部门会同有关部门制定，经本级人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_c7b050c547da_37 : Rule :=
  ⟨"守信激励对象的具体评定办法和标准由县级以上人民政府发展改革部门会同有关部门制定，经本级人民政府批准后", .positive, "公布实施"⟩
theorem rule_c7b050c547da_37 (e : Evidence) :
    review check_c7b050c547da_37 e = .inOrder ↔ e.scope check_c7b050c547da_37.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c7b050c547da_37.before = .yes ∧ requiredOutcome check_c7b050c547da_37 e = .yes ∧
      e.secondRecorded check_c7b050c547da_37.next = .yes ∧ ∃ i j, e.position check_c7b050c547da_37.before = some i ∧
        e.position check_c7b050c547da_37.next = some j ∧ i < j :=
  order_iff check_c7b050c547da_37 e
example : tests check_c7b050c547da_37 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十六条（节选）　道路运输站场布局规划由站场所在地县级以上人民政府交通运输主管部门组织编制，报本级人民政府和上一级人民政府交通运输主管部门批准后实施。
经准许或通过后的事项时序
-/
def check_80f6237fcd7d_26 : Rule :=
  ⟨"道路运输站场布局规划由站场所在地县级以上人民政府交通运输主管部门组织编制，报本级人民政府和上一级人民政府交通运输主管部门批准后", .positive, "实施"⟩
theorem rule_80f6237fcd7d_26 (e : Evidence) :
    review check_80f6237fcd7d_26 e = .inOrder ↔ e.scope check_80f6237fcd7d_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_80f6237fcd7d_26.before = .yes ∧ requiredOutcome check_80f6237fcd7d_26 e = .yes ∧
      e.secondRecorded check_80f6237fcd7d_26.next = .yes ∧ ∃ i j, e.position check_80f6237fcd7d_26.before = some i ∧
        e.position check_80f6237fcd7d_26.next = some j ∧ i < j :=
  order_iff check_80f6237fcd7d_26 e
example : tests check_80f6237fcd7d_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
