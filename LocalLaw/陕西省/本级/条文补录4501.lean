import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十一条（节选）　县级人民政府编制的县域规划，应当对本行政区域内的村庄的总体格局做出安排，报设区的市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_8cf4d2f42fa4_11 : Rule := ⟨"县级人民政府编制的县域规划，应当对本行政区域内的村庄的总体格局做出安排，", "报", "设区的市人民政府", .approval, .publish, some .implement⟩
theorem rule_8cf4d2f42fa4_11 (e : Evidence) : review check_8cf4d2f42fa4_11 e = .met ↔ inOrder check_8cf4d2f42fa4_11 e :=
  ordered_iff check_8cf4d2f42fa4_11 e
example : tests check_8cf4d2f42fa4_11 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十二条（节选）　乡规划在县级建设行政主管部门指导下，由乡人民政府依据县域规划组织编制，提交乡人民代表大会审议，报县级人民政府批准后公布实施，
报批后两项程序核对
-/
def check_8cf4d2f42fa4_12 : Rule := ⟨"乡规划在县级建设行政主管部门指导下，由乡人民政府依据县域规划组织编制，提交乡人民代表大会审议，", "报", "县级人民政府", .approval, .publish, some .implement⟩
theorem rule_8cf4d2f42fa4_12 (e : Evidence) : review check_8cf4d2f42fa4_12 e = .met ↔ inOrder check_8cf4d2f42fa4_12 e :=
  ordered_iff check_8cf4d2f42fa4_12 e
example : tests check_8cf4d2f42fa4_12 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十三条（节选）　村庄规划在县级建设行政主管部门的指导下，由乡（镇）人民政府组织编制，并应当有村民代表参与，经村民会议或者村民代表会议讨论同意，报县级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_8cf4d2f42fa4_13 : Rule := ⟨"村庄规划在县级建设行政主管部门的指导下，由乡（镇）人民政府组织编制，并应当有村民代表参与，经村民会议或者村民代表会议讨论同意，", "报", "县级人民政府", .approval, .publish, some .implement⟩
theorem rule_8cf4d2f42fa4_13 (e : Evidence) : review check_8cf4d2f42fa4_13 e = .met ↔ inOrder check_8cf4d2f42fa4_13 e :=
  ordered_iff check_8cf4d2f42fa4_13 e
example : tests check_8cf4d2f42fa4_13 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第九条（节选）　市、县（区）市容环境卫生行政主管部门应当会同有关部门，根据城市总体规划、国家规定的城市容貌标准和城市环境卫生标准，结合本地实际，编制市容环境卫生专业规划和年度建设计划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_2e08932e9c88_9 : Rule := ⟨"市、县（区）市容环境卫生行政主管部门应当会同有关部门，根据城市总体规划、国家规定的城市容貌标准和城市环境卫生标准，结合本地实际，编制市容环境卫生专业规划和年度建设计划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_2e08932e9c88_9 (e : Evidence) : review check_2e08932e9c88_9 e = .met ↔ inOrder check_2e08932e9c88_9 e :=
  ordered_iff check_2e08932e9c88_9 e
example : tests check_2e08932e9c88_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十四条（节选）　基本养老保险基金预算由社会保险经办机构编制草案，劳动行政部门审核，财政部门复核，报同级人民政府批准后执行。
报批后单项程序核对
-/
def check_2445d4f8a228_34 : Rule := ⟨"基本养老保险基金预算由社会保险经办机构编制草案，劳动行政部门审核，财政部门复核，", "报", "同级人民政府", .approval, .execute, none⟩
theorem rule_2445d4f8a228_34 (e : Evidence) : review check_2445d4f8a228_34 e = .met ↔ inOrder check_2445d4f8a228_34 e :=
  ordered_iff check_2445d4f8a228_34 e
example : tests check_2445d4f8a228_34 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十三条（节选）　省生态环境主管部门会同省发展改革主管部门，根据生态环境质量状况和生态环境容量，划定影响大气环境的产业、行业禁止布局区域和限制布局区域，明确范围、项目种类及时限要求，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_580eaeaf8397_23 : Rule := ⟨"省生态环境主管部门会同省发展改革主管部门，根据生态环境质量状况和生态环境容量，划定影响大气环境的产业、行业禁止布局区域和限制布局区域，明确范围、项目种类及时限要求，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_580eaeaf8397_23 (e : Evidence) : review check_580eaeaf8397_23 e = .met ↔ inOrder check_580eaeaf8397_23 e :=
  ordered_iff check_580eaeaf8397_23 e
example : tests check_580eaeaf8397_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十七条（节选）　跨设区的市水量分配方案和旱情紧急情况下的水量调度预案，由省水行政主管部门会同有关设区的市人民政府制定，报省人民政府批准后执行；
报批后单项程序核对
-/
def check_c8ac1cd755d4_27 : Rule := ⟨"跨设区的市水量分配方案和旱情紧急情况下的水量调度预案，由省水行政主管部门会同有关设区的市人民政府制定，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_c8ac1cd755d4_27 (e : Evidence) : review check_c8ac1cd755d4_27 e = .met ↔ inOrder check_c8ac1cd755d4_27 e :=
  ordered_iff check_c8ac1cd755d4_27 e
example : tests check_c8ac1cd755d4_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第十五条（节选）　高新技术产业开发区、示范区、经济技术开发区以及其他各类工业（产业）园区（以下统称产业园区）的管理机构负责编制产业园区循环经济发展规划，报主管的人民政府批准后组织实施。
报批后单项程序核对
-/
def check_3d8e0b707c23_15 : Rule := ⟨"高新技术产业开发区、示范区、经济技术开发区以及其他各类工业（产业）园区（以下统称产业园区）的管理机构负责编制产业园区循环经济发展规划，", "报", "主管的人民政府", .approval, .organize, none⟩
theorem rule_3d8e0b707c23_15 (e : Evidence) : review check_3d8e0b707c23_15 e = .met ↔ inOrder check_3d8e0b707c23_15 e :=
  ordered_iff check_3d8e0b707c23_15 e
example : tests check_3d8e0b707c23_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十五条（节选）　县级以上地震工作主管部门，根据上级地震监测台网规划，制定本级地震监测台网规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_0e4ea36d8450_15 : Rule := ⟨"县级以上地震工作主管部门，根据上级地震监测台网规划，制定本级地震监测台网规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_0e4ea36d8450_15 (e : Evidence) : review check_0e4ea36d8450_15 e = .met ↔ inOrder check_0e4ea36d8450_15 e :=
  ordered_iff check_0e4ea36d8450_15 e
example : tests check_0e4ea36d8450_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第八条（节选）　省发展和改革行政部门商省科学技术、工业和信息化以及有关部门拟订本省优先发展的高新技术产业化重点领域指南，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_28b65dc24aef_8 : Rule := ⟨"省发展和改革行政部门商省科学技术、工业和信息化以及有关部门拟订本省优先发展的高新技术产业化重点领域指南，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_28b65dc24aef_8 (e : Evidence) : review check_28b65dc24aef_8 e = .met ↔ inOrder check_28b65dc24aef_8 e :=
  ordered_iff check_28b65dc24aef_8 e
example : tests check_28b65dc24aef_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十九条（节选）　高新技术产业发展项目认定的条件以及具体程序，由省发展和改革部门商省科学技术、工业和信息化部门后拟订，报省人民政府批准后公布实施。
报批后两项程序核对
-/
def check_28b65dc24aef_19 : Rule := ⟨"高新技术产业发展项目认定的条件以及具体程序，由省发展和改革部门商省科学技术、工业和信息化部门后拟订，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_28b65dc24aef_19 (e : Evidence) : review check_28b65dc24aef_19 e = .met ↔ inOrder check_28b65dc24aef_19 e :=
  ordered_iff check_28b65dc24aef_19 e
example : tests check_28b65dc24aef_19 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
