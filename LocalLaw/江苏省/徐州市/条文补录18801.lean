import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第七条（节选）　本市行政区域内实行犬只总量控制，具体数量由市、县（市、区）人民政府结合人口密度、区域环境等因素确定。
事项与原文指定办理方
-/
def check_eec5fca10179_7 : Rule :=
  ⟨"本市行政区域内实行犬只总量控制，具体数量", "由市、县（市、区）人民政府结合人口密度、区域环境等因素确定", .assignment⟩
theorem rule_eec5fca10179_7 (e : Evidence) :
    applyRule check_eec5fca10179_7 e = result check_eec5fca10179_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eec5fca10179_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eec5fca10179_7.response = .yes :=
  triggered_iff check_eec5fca10179_7 e
example : tests check_eec5fca10179_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二十一条（节选）　主要街道、广场，由环境卫生专业单位负责清扫保洁；
事项与原文指定办理方
-/
def check_17f102269b67_21 : Rule :=
  ⟨"主要街道、广场，", "由环境卫生专业单位负责清扫保洁", .assignment⟩
theorem rule_17f102269b67_21 (e : Evidence) :
    applyRule check_17f102269b67_21 e = result check_17f102269b67_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17f102269b67_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17f102269b67_21.response = .yes :=
  triggered_iff check_17f102269b67_21 e
example : tests check_17f102269b67_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四十八条（节选）　本条例规定的园林绿化损坏赔偿费的标准，由市价格主管部门会同市园林绿化等有关部门制定。
事项与原文指定办理方
-/
def check_8d4a2f4ec2d1_48 : Rule :=
  ⟨"本条例规定的园林绿化损坏赔偿费的标准，", "由市价格主管部门会同市园林绿化等有关部门制定", .assignment⟩
theorem rule_8d4a2f4ec2d1_48 (e : Evidence) :
    applyRule check_8d4a2f4ec2d1_48 e = result check_8d4a2f4ec2d1_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d4a2f4ec2d1_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d4a2f4ec2d1_48.response = .yes :=
  triggered_iff check_8d4a2f4ec2d1_48 e
example : tests check_8d4a2f4ec2d1_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第十六条（节选）　因生产、经营需要占用河道堤防的，实行有偿使用，占用补偿收入由水行政主管部门或者堤坝管理机构执收，全额纳入同级财政管理。
事项与原文指定办理方
-/
def check_84b1cc281337_16 : Rule :=
  ⟨"因生产、经营需要占用河道堤防的，实行有偿使用，占用补偿收入", "由水行政主管部门或者堤坝管理机构执收，全额纳入同级财政管理", .assignment⟩
theorem rule_84b1cc281337_16 (e : Evidence) :
    applyRule check_84b1cc281337_16 e = result check_84b1cc281337_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84b1cc281337_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84b1cc281337_16.response = .yes :=
  triggered_iff check_84b1cc281337_16 e
example : tests check_84b1cc281337_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第十八条（节选）　对违反本条例规定的行为，由市、相关县级人民政府及其有关部门按照规定职责，依法查处。
事项与原文指定办理方
-/
def check_7d45c635e10f_18 : Rule :=
  ⟨"对违反本条例规定的行为，", "由市、相关县级人民政府及其有关部门按照规定职责，依法查处", .assignment⟩
theorem rule_7d45c635e10f_18 (e : Evidence) :
    applyRule check_7d45c635e10f_18 e = result check_7d45c635e10f_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d45c635e10f_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d45c635e10f_18.response = .yes :=
  triggered_iff check_7d45c635e10f_18 e
example : tests check_7d45c635e10f_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
