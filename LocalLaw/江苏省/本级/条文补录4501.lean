import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第十六条（节选）　农业农村主管部门会同同级生态环境、自然资源等部门按照保障农产品质量安全的要求，根据农产品品种特性和产地安全调查、监测、评价结果，认为不适宜特定农产品生产的，依照有关法律、法规的规定提出划定特定农产品禁止生产区域的建议，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_65d92ce3a959_16 : Rule := ⟨"农业农村主管部门会同同级生态环境、自然资源等部门按照保障农产品质量安全的要求，根据农产品品种特性和产地安全调查、监测、评价结果，认为不适宜特定农产品生产的，依照有关法律、法规的规定提出划定特定农产品禁止生产区域的建议，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_65d92ce3a959_16 (e : Evidence) : review check_65d92ce3a959_16 e = .met ↔ inOrder check_65d92ce3a959_16 e :=
  ordered_iff check_65d92ce3a959_16 e
example : tests check_65d92ce3a959_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第十三条（节选）　农业农村主管部门应当会同生态环境、自然资源、水利等部门，根据农产品品种特性和产地安全调查、监测、评价结果，依法提出划定、调整特定农产品禁止生产区域的建议，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_712c51b3bf79_13 : Rule := ⟨"农业农村主管部门应当会同生态环境、自然资源、水利等部门，根据农产品品种特性和产地安全调查、监测、评价结果，依法提出划定、调整特定农产品禁止生产区域的建议，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_712c51b3bf79_13 (e : Evidence) : review check_712c51b3bf79_13 e = .met ↔ inOrder check_712c51b3bf79_13 e :=
  ordered_iff check_712c51b3bf79_13 e
example : tests check_712c51b3bf79_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十条（节选）　县级以上地方人民政府自然资源主管部门组织编制本行政区域地质灾害防治规划和年度地质灾害防治方案，报本级人民政府批准后公布实施，
报批后两项程序核对
-/
def check_e47db444bd04_30 : Rule := ⟨"县级以上地方人民政府自然资源主管部门组织编制本行政区域地质灾害防治规划和年度地质灾害防治方案，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_e47db444bd04_30 (e : Evidence) : review check_e47db444bd04_30 e = .met ↔ inOrder check_e47db444bd04_30 e :=
  ordered_iff check_e47db444bd04_30 e
example : tests check_e47db444bd04_30 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十二条（节选）　设区的市、县（市、区）城乡供水主管部门应当依据城乡供水专项规划，按照统一的建设规范和标准，编制城镇供水主干管道和镇村管网等输配水设施建设及其改造的年度计划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_447d787a3cf1_12 : Rule := ⟨"设区的市、县（市、区）城乡供水主管部门应当依据城乡供水专项规划，按照统一的建设规范和标准，编制城镇供水主干管道和镇村管网等输配水设施建设及其改造的年度计划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_447d787a3cf1_12 (e : Evidence) : review check_447d787a3cf1_12 e = .met ↔ inOrder check_447d787a3cf1_12 e :=
  ordered_iff check_447d787a3cf1_12 e
example : tests check_447d787a3cf1_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十二条（节选）　省发展改革、工业和信息化等有关部门会同省生态环境主管部门拟定太湖流域禁止和限制的产业、产品目录，报省人民政府批准后公布实施。
报批后两项程序核对
-/
def check_f5c26ac4078e_12 : Rule := ⟨"省发展改革、工业和信息化等有关部门会同省生态环境主管部门拟定太湖流域禁止和限制的产业、产品目录，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_f5c26ac4078e_12 (e : Evidence) : review check_f5c26ac4078e_12 e = .met ↔ inOrder check_f5c26ac4078e_12 e :=
  ordered_iff check_f5c26ac4078e_12 e
example : tests check_f5c26ac4078e_12 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第二十三条（节选）　招标、拍卖方案由对海域使用申请有审批权的地方人民政府的自然资源行政主管部门制订，并征求有关部门意见，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_4a1e892b9c1c_23 : Rule := ⟨"招标、拍卖方案由对海域使用申请有审批权的地方人民政府的自然资源行政主管部门制订，并征求有关部门意见，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_4a1e892b9c1c_23 (e : Evidence) : review check_4a1e892b9c1c_23 e = .met ↔ inOrder check_4a1e892b9c1c_23 e :=
  ordered_iff check_4a1e892b9c1c_23 e
example : tests check_4a1e892b9c1c_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第十七条（节选）　省自然资源部门会同省发展改革等相关部门，根据国家产业政策和环境保护、生态建设需要，结合产业结构优化升级情况，编制海洋产业发展指导目录，列明鼓励、限制以及淘汰的海洋产业类型，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_0a7fe08d0cdf_17 : Rule := ⟨"省自然资源部门会同省发展改革等相关部门，根据国家产业政策和环境保护、生态建设需要，结合产业结构优化升级情况，编制海洋产业发展指导目录，列明鼓励、限制以及淘汰的海洋产业类型，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_0a7fe08d0cdf_17 (e : Evidence) : review check_0a7fe08d0cdf_17 e = .met ↔ inOrder check_0a7fe08d0cdf_17 e :=
  ordered_iff check_0a7fe08d0cdf_17 e
example : tests check_0a7fe08d0cdf_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
