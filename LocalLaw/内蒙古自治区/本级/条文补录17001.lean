import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第二十条（节选）　因市政施工建设等公共利益需要，确需调整公共区域技防系统的，建设单位应当事先通知技防系统所在地公安机关。
同一主体整组行为的履行义务
-/
def check_6747831494dc_20 : Rule :=
  ⟨"因市政施工建设等公共利益需要，确需调整公共区域技防系统的", "建设单位", "", "事先通知技防系统所在地公安机关", .duty⟩
theorem rule_6747831494dc_20 (e : Evidence) :
    review check_6747831494dc_20 e = outcome check_6747831494dc_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6747831494dc_20.context = .yes ∧ e.party check_6747831494dc_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6747831494dc_20.action = .yes ∧ qualification check_6747831494dc_20 e = .yes :=
  review_iff check_6747831494dc_20 e
example : tests check_6747831494dc_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第三十六条（节选）　卫生健康、生态环境、城市管理、交通运输等部门应当协同配合，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_36263f3e8730_36 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、城市管理、交通运输等部门", "", "协同配合，依法履行应急处置职责", .duty⟩
theorem rule_36263f3e8730_36 (e : Evidence) :
    review check_36263f3e8730_36 e = outcome check_36263f3e8730_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_36263f3e8730_36.context = .yes ∧ e.party check_36263f3e8730_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36263f3e8730_36.action = .yes ∧ qualification check_36263f3e8730_36 e = .yes :=
  review_iff check_36263f3e8730_36 e
example : tests check_36263f3e8730_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第三十六条（节选）　卫生健康、民政等部门应当与残疾人联合会加强确诊缺陷未成年人信息共享，提升未成年人致残性疾病发现、诊断、干预、康复能力，并给予其家庭必要的家庭教育指导和帮助。
同一主体整组行为的履行义务
-/
def check_96cd3e3aa08c_36 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、民政等部门", "", "与残疾人联合会加强确诊缺陷未成年人信息共享，提升未成年人致残性疾病发现、诊断、干预、康复能力，并给予其家庭必要的家庭教育指导和帮助", .duty⟩
theorem rule_96cd3e3aa08c_36 (e : Evidence) :
    review check_96cd3e3aa08c_36 e = outcome check_96cd3e3aa08c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_36.context = .yes ∧ e.party check_96cd3e3aa08c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_36.action = .yes ∧ qualification check_96cd3e3aa08c_36 e = .yes :=
  review_iff check_96cd3e3aa08c_36 e
example : tests check_96cd3e3aa08c_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第十一条（节选）　旗县级以上人民政府征兵办公室应当采取部门派驻、合署办公等方式适时调整充实工作人员，配备专用办公场所和设备，加强征兵业务培训，推进征兵办公室规范运行；
同一主体整组行为的履行义务
-/
def check_d6f02c8458f9_11 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级以上人民政府征兵办公室", "", "采取部门派驻、合署办公等方式适时调整充实工作人员，配备专用办公场所和设备，加强征兵业务培训，推进征兵办公室规范运行", .duty⟩
theorem rule_d6f02c8458f9_11 (e : Evidence) :
    review check_d6f02c8458f9_11 e = outcome check_d6f02c8458f9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6f02c8458f9_11.context = .yes ∧ e.party check_d6f02c8458f9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6f02c8458f9_11.action = .yes ∧ qualification check_d6f02c8458f9_11 e = .yes :=
  review_iff check_d6f02c8458f9_11 e
example : tests check_d6f02c8458f9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第二十七条（节选）　通信、铁路、交通、民用航空等有关部门应当保证突发性气象灾害应急处置的通信畅通和救灾物资的及时运送。
同一主体整组行为的履行义务
-/
def check_4fe28eddcb00_27 : Rule :=
  ⟨"本条适用范围与共同条件", "通信、铁路、交通、民用航空等有关部门", "", "保证突发性气象灾害应急处置的通信畅通和救灾物资的及时运送", .duty⟩
theorem rule_4fe28eddcb00_27 (e : Evidence) :
    review check_4fe28eddcb00_27 e = outcome check_4fe28eddcb00_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fe28eddcb00_27.context = .yes ∧ e.party check_4fe28eddcb00_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fe28eddcb00_27.action = .yes ∧ qualification check_4fe28eddcb00_27 e = .yes :=
  review_iff check_4fe28eddcb00_27 e
example : tests check_4fe28eddcb00_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第五条（节选）　旗县级以上人民政府禁毒委员会成员单位应当将禁毒工作列入本单位整体工作规划和年度计划，并定期向本级禁毒委员会报告禁毒工作情况。
同一主体整组行为的履行义务
-/
def check_ebdd3694c9a4_5 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级以上人民政府禁毒委员会成员单位", "", "将禁毒工作列入本单位整体工作规划和年度计划，并定期向本级禁毒委员会报告禁毒工作情况", .duty⟩
theorem rule_ebdd3694c9a4_5 (e : Evidence) :
    review check_ebdd3694c9a4_5 e = outcome check_ebdd3694c9a4_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_5.context = .yes ∧ e.party check_ebdd3694c9a4_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_5.action = .yes ∧ qualification check_ebdd3694c9a4_5 e = .yes :=
  review_iff check_ebdd3694c9a4_5 e
example : tests check_ebdd3694c9a4_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第七条（节选）　旗县级以上人民政府财政、民政、教育、文化和旅游、市场监督管理、人力资源和社会保障等部门，应当按照各自职责，做好禁毒相关工作。
同一主体整组行为的履行义务
-/
def check_ebdd3694c9a4_7 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级以上人民政府财政、民政、教育、文化和旅游、市场监督管理、人力资源和社会保障等部门", "", "按照各自职责，做好禁毒相关工作", .duty⟩
theorem rule_ebdd3694c9a4_7 (e : Evidence) :
    review check_ebdd3694c9a4_7 e = outcome check_ebdd3694c9a4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_7.context = .yes ∧ e.party check_ebdd3694c9a4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_7.action = .yes ∧ qualification check_ebdd3694c9a4_7 e = .yes :=
  review_iff check_ebdd3694c9a4_7 e
example : tests check_ebdd3694c9a4_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第九条（节选）　各级人民政府和有关部门应当按照国家和自治区有关规定对举报人予以保护，对举报有功人员以及在禁毒工作中有突出贡献的组织和个人,给予表彰和奖励。
同一主体整组行为的履行义务
-/
def check_ebdd3694c9a4_9 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和有关部门", "", "按照国家和自治区有关规定对举报人予以保护，对举报有功人员以及在禁毒工作中有突出贡献的组织和个人,给予表彰和奖励", .duty⟩
theorem rule_ebdd3694c9a4_9 (e : Evidence) :
    review check_ebdd3694c9a4_9 e = outcome check_ebdd3694c9a4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_9.context = .yes ∧ e.party check_ebdd3694c9a4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_9.action = .yes ∧ qualification check_ebdd3694c9a4_9 e = .yes :=
  review_iff check_ebdd3694c9a4_9 e
example : tests check_ebdd3694c9a4_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第三十八条（节选）　自治区人民政府公安机关、司法行政部门应当做好强制隔离戒毒人员的信息对接和出所人员的管控衔接工作。
同一主体整组行为的履行义务
-/
def check_ebdd3694c9a4_38 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府公安机关、司法行政部门", "", "做好强制隔离戒毒人员的信息对接和出所人员的管控衔接工作", .duty⟩
theorem rule_ebdd3694c9a4_38 (e : Evidence) :
    review check_ebdd3694c9a4_38 e = outcome check_ebdd3694c9a4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_38.context = .yes ∧ e.party check_ebdd3694c9a4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_38.action = .yes ∧ qualification check_ebdd3694c9a4_38 e = .yes :=
  review_iff check_ebdd3694c9a4_38 e
example : tests check_ebdd3694c9a4_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第十二条（节选）　普通货物运输经营者不得承运夹带危险物品的货物。
同一主体整组行为的禁止行为
-/
def check_71cb0ec0684f_12 : Rule :=
  ⟨"本条适用范围与共同条件", "普通货物运输经营者", "", "承运夹带危险物品的货物", .ban⟩
theorem rule_71cb0ec0684f_12 (e : Evidence) :
    review check_71cb0ec0684f_12 e = outcome check_71cb0ec0684f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_71cb0ec0684f_12.context = .yes ∧ e.party check_71cb0ec0684f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71cb0ec0684f_12.action = .yes ∧ qualification check_71cb0ec0684f_12 e = .yes :=
  review_iff check_71cb0ec0684f_12 e
example : tests check_71cb0ec0684f_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
