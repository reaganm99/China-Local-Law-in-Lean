import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十二条（节选）　其他人民调解委员会委员由有关单位、社会团体或者其他组织推选产生。
事项与原文指定办理方
-/
def check_ccf5c4647fde_12 : Rule :=
  ⟨"其他人民调解委员会委员", "由有关单位、社会团体或者其他组织推选产生", .assignment⟩
theorem rule_ccf5c4647fde_12 (e : Evidence) :
    applyRule check_ccf5c4647fde_12 e = result check_ccf5c4647fde_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ccf5c4647fde_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ccf5c4647fde_12.response = .yes :=
  triggered_iff check_ccf5c4647fde_12 e
example : tests check_ccf5c4647fde_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十九条（节选）　企业工会及其工作人员不按照本条例规定履行职责，由县级以上地方工会责令限期改正。
事项与原文指定办理方
-/
def check_aa984d44aca1_39 : Rule :=
  ⟨"企业工会及其工作人员不按照本条例规定履行职责，", "由县级以上地方工会责令限期改正", .assignment⟩
theorem rule_aa984d44aca1_39 (e : Evidence) :
    applyRule check_aa984d44aca1_39 e = result check_aa984d44aca1_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa984d44aca1_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa984d44aca1_39.response = .yes :=
  triggered_iff check_aa984d44aca1_39 e
example : tests check_aa984d44aca1_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第十三条（节选）　辅警依法履行职责的行为受法律保护，其行为后果由所在公安机关承担法律责任。
事项与原文指定办理方
-/
def check_d35b3c504bec_13 : Rule :=
  ⟨"辅警依法履行职责的行为受法律保护，其行为后果", "由所在公安机关承担法律责任", .assignment⟩
theorem rule_d35b3c504bec_13 (e : Evidence) :
    applyRule check_d35b3c504bec_13 e = result check_d35b3c504bec_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d35b3c504bec_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d35b3c504bec_13.response = .yes :=
  triggered_iff check_d35b3c504bec_13 e
example : tests check_d35b3c504bec_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十八条（节选）　具体补偿办法由自治区人民政府农业农村主管部门会同财政部门制定。
事项与原文指定办理方
-/
def check_4a2c796ccf81_28 : Rule :=
  ⟨"具体补偿办法", "由自治区人民政府农业农村主管部门会同财政部门制定", .assignment⟩
theorem rule_4a2c796ccf81_28 (e : Evidence) :
    applyRule check_4a2c796ccf81_28 e = result check_4a2c796ccf81_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a2c796ccf81_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a2c796ccf81_28.response = .yes :=
  triggered_iff check_4a2c796ccf81_28 e
example : tests check_4a2c796ccf81_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第六十五条（节选）　本条例规定的行政处罚，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工依法决定。
事项与原文指定办理方
-/
def check_8f7023be3ad0_65 : Rule :=
  ⟨"本条例规定的行政处罚，", "由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工依法决定", .assignment⟩
theorem rule_8f7023be3ad0_65 (e : Evidence) :
    applyRule check_8f7023be3ad0_65 e = result check_8f7023be3ad0_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f7023be3ad0_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f7023be3ad0_65.response = .yes :=
  triggered_iff check_8f7023be3ad0_65 e
example : tests check_8f7023be3ad0_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第四十条（节选）　本条例规定的责令停业整顿，降低资质等级和吊销资质证书、资格证书的行政处罚，由颁发资质证书、资格证书的机关决定；
事项与原文指定办理方
-/
def check_6ee58cbdb214_40 : Rule :=
  ⟨"本条例规定的责令停业整顿，降低资质等级和吊销资质证书、资格证书的行政处罚，", "由颁发资质证书、资格证书的机关决定", .assignment⟩
theorem rule_6ee58cbdb214_40 (e : Evidence) :
    applyRule check_6ee58cbdb214_40 e = result check_6ee58cbdb214_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ee58cbdb214_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ee58cbdb214_40.response = .yes :=
  triggered_iff check_6ee58cbdb214_40 e
example : tests check_6ee58cbdb214_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十八条（节选）　送检人数由县级人民政府征兵办公室根据上级赋予的征兵任务和本地预定征集对象体质情况确定。
事项与原文指定办理方
-/
def check_2e6d9f9fe35d_18 : Rule :=
  ⟨"送检人数", "由县级人民政府征兵办公室根据上级赋予的征兵任务和本地预定征集对象体质情况确定", .assignment⟩
theorem rule_2e6d9f9fe35d_18 (e : Evidence) :
    applyRule check_2e6d9f9fe35d_18 e = result check_2e6d9f9fe35d_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e6d9f9fe35d_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e6d9f9fe35d_18.response = .yes :=
  triggered_iff check_2e6d9f9fe35d_18 e
example : tests check_2e6d9f9fe35d_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十六条（节选）　交接新兵采取兵役机关送兵、新兵自行报到以及部队派人领兵、接兵等方式进行，具体由自治区人民政府征兵办公室与补兵部队依据有关规定协商确定。
事项与原文指定办理方
-/
def check_2e6d9f9fe35d_26 : Rule :=
  ⟨"交接新兵采取兵役机关送兵、新兵自行报到以及部队派人领兵、接兵等方式进行，具体", "由自治区人民政府征兵办公室与补兵部队依据有关规定协商确定", .assignment⟩
theorem rule_2e6d9f9fe35d_26 (e : Evidence) :
    applyRule check_2e6d9f9fe35d_26 e = result check_2e6d9f9fe35d_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e6d9f9fe35d_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e6d9f9fe35d_26.response = .yes :=
  triggered_iff check_2e6d9f9fe35d_26 e
example : tests check_2e6d9f9fe35d_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第十四条（节选）　对诉讼事项的法律援助，由申请人向办案机关所在地的法律援助机构提出申请；
事项与原文指定办理方
-/
def check_35eb53f3edd1_14 : Rule :=
  ⟨"对诉讼事项的法律援助，", "由申请人向办案机关所在地的法律援助机构提出申请", .assignment⟩
theorem rule_35eb53f3edd1_14 (e : Evidence) :
    applyRule check_35eb53f3edd1_14 e = result check_35eb53f3edd1_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35eb53f3edd1_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35eb53f3edd1_14.response = .yes :=
  triggered_iff check_35eb53f3edd1_14 e
example : tests check_35eb53f3edd1_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十九条（节选）　违反本条例规定，旅店、洗浴、餐饮、娱乐场所未建立内部责任制和巡查制度，由公安机关责令改正，并给予警告；
事项与原文指定办理方
-/
def check_031f7a523a6c_49 : Rule :=
  ⟨"违反本条例规定，旅店、洗浴、餐饮、娱乐场所未建立内部责任制和巡查制度，", "由公安机关责令改正，并给予警告", .assignment⟩
theorem rule_031f7a523a6c_49 (e : Evidence) :
    applyRule check_031f7a523a6c_49 e = result check_031f7a523a6c_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_031f7a523a6c_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_031f7a523a6c_49.response = .yes :=
  triggered_iff check_031f7a523a6c_49 e
example : tests check_031f7a523a6c_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
