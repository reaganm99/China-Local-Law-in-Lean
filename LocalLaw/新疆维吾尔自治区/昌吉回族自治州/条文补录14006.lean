import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第十三条（节选）　确需修改的，应当依法报请原批准机关批准。
完整前件与应办分支
-/
def check_a4761baa7bf7_13 : Rule :=
  ⟨"确需修改的", "应当依法报请原批准机关批准", .duty⟩
theorem rule_a4761baa7bf7_13 (e : Evidence) :
    applyRule check_a4761baa7bf7_13 e = result check_a4761baa7bf7_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4761baa7bf7_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4761baa7bf7_13.response = .yes :=
  triggered_iff check_a4761baa7bf7_13 e
example : tests check_a4761baa7bf7_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第十六条（节选）　已有地下水取水工程未安装计量设施的，应当按照规定的期限安装。
完整前件与应办分支
-/
def check_775e4a0c3ed5_16 : Rule :=
  ⟨"已有地下水取水工程未安装计量设施的", "应当按照规定的期限安装", .duty⟩
theorem rule_775e4a0c3ed5_16 (e : Evidence) :
    applyRule check_775e4a0c3ed5_16 e = result check_775e4a0c3ed5_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_775e4a0c3ed5_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_775e4a0c3ed5_16.response = .yes :=
  triggered_iff check_775e4a0c3ed5_16 e
example : tests check_775e4a0c3ed5_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第九条（节选）　单位或者个人设置夜景照明、户外广告、招牌、标志标牌、橱窗等设施的，应当符合国家和自治区城市容貌标准并保持完好。
完整前件与应办分支
-/
def check_9c2b5acbd204_9 : Rule :=
  ⟨"单位或者个人设置夜景照明、户外广告、招牌、标志标牌、橱窗等设施的", "应当符合国家和自治区城市容貌标准并保持完好", .duty⟩
theorem rule_9c2b5acbd204_9 (e : Evidence) :
    applyRule check_9c2b5acbd204_9 e = result check_9c2b5acbd204_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c2b5acbd204_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c2b5acbd204_9.response = .yes :=
  triggered_iff check_9c2b5acbd204_9 e
example : tests check_9c2b5acbd204_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十四条（节选）　施工单位维护道路、管线，栽培修剪树木、花卉，或者维修、更换路灯、电线杆等其他公共设施的，应当及时清除施工作业产生的废弃物，并对施工作业现场恢复原状。
完整前件与应办分支
-/
def check_9c2b5acbd204_24 : Rule :=
  ⟨"施工单位维护道路、管线，栽培修剪树木、花卉，或者维修、更换路灯、电线杆等其他公共设施的", "应当及时清除施工作业产生的废弃物，并对施工作业现场恢复原状", .duty⟩
theorem rule_9c2b5acbd204_24 (e : Evidence) :
    applyRule check_9c2b5acbd204_24 e = result check_9c2b5acbd204_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c2b5acbd204_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c2b5acbd204_24.response = .yes :=
  triggered_iff check_9c2b5acbd204_24 e
example : tests check_9c2b5acbd204_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十一条（节选）　在农村从事车辆清洗、维修等经营活动的，应当具备符合规范要求的经营场所和污水、污泥、废油处理设施，保持周围环境卫生整洁。
完整前件与应办分支
-/
def check_9c2b5acbd204_31 : Rule :=
  ⟨"在农村从事车辆清洗、维修等经营活动的", "应当具备符合规范要求的经营场所和污水、污泥、废油处理设施，保持周围环境卫生整洁", .duty⟩
theorem rule_9c2b5acbd204_31 (e : Evidence) :
    applyRule check_9c2b5acbd204_31 e = result check_9c2b5acbd204_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c2b5acbd204_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c2b5acbd204_31.response = .yes :=
  triggered_iff check_9c2b5acbd204_31 e
example : tests check_9c2b5acbd204_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十三条（节选）　拒绝签收整改通知书或者不按照要求整改的，燃气经营企业可以按照供用气合同约定执行。
完整前件与可选分支
-/
def check_2604c7f7ecb3_13 : Rule :=
  ⟨"拒绝签收整改通知书或者不按照要求整改的", "燃气经营企业可以按照供用气合同约定执行", .option⟩
theorem rule_2604c7f7ecb3_13 (e : Evidence) :
    applyRule check_2604c7f7ecb3_13 e = result check_2604c7f7ecb3_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2604c7f7ecb3_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2604c7f7ecb3_13.response = .yes :=
  triggered_iff check_2604c7f7ecb3_13 e
example : tests check_2604c7f7ecb3_13 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第二十二条（节选）　州、县（市）平安建设组织协调机构负责对下级人民政府，同级有关部门、单位平安建设目标管理责任制的落实情况进行监督、检查与考核，发现问题的，应当按照规定采取通报、约谈、督办等形式，督促被监督检查单位限期整改。
完整前件与应办分支
-/
def check_81200a7c2e1b_22 : Rule :=
  ⟨"州、县（市）平安建设组织协调机构负责对下级人民政府，同级有关部门、单位平安建设目标管理责任制的落实情况进行监督、检查与考核，发现问题的", "应当按照规定采取通报、约谈、督办等形式，督促被监督检查单位限期整改", .duty⟩
theorem rule_81200a7c2e1b_22 (e : Evidence) :
    applyRule check_81200a7c2e1b_22 e = result check_81200a7c2e1b_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81200a7c2e1b_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81200a7c2e1b_22.response = .yes :=
  triggered_iff check_81200a7c2e1b_22 e
example : tests check_81200a7c2e1b_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十九条（节选）　在景区内进行大型演出、影视拍摄或者从事勘察、探测等活动的，应当经景区管委会审核同意，并提交环境影响评价批复文件及生态保护方案。
完整前件与应办分支
-/
def check_aa508585ef3c_19 : Rule :=
  ⟨"在景区内进行大型演出、影视拍摄或者从事勘察、探测等活动的", "应当经景区管委会审核同意，并提交环境影响评价批复文件及生态保护方案", .duty⟩
theorem rule_aa508585ef3c_19 (e : Evidence) :
    applyRule check_aa508585ef3c_19 e = result check_aa508585ef3c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa508585ef3c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa508585ef3c_19.response = .yes :=
  triggered_iff check_aa508585ef3c_19 e
example : tests check_aa508585ef3c_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
