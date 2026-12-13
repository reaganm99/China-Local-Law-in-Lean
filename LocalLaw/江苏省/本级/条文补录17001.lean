import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第五十一条（节选）　工业和信息化、公安、交通运输、农业农村、市场监督管理等部门应当按照职责，对车辆生产、销售、改装、维修企业和货运车辆、拖拉机实施监督检查，依法查处生产、销售不符合国家安全技术标准、行业标准车辆和非法改装、拼装车辆等违法行为。
同一主体整组行为的履行义务
-/
def check_e1ae4f51926f_51 : Rule :=
  ⟨"本条适用范围与共同条件", "工业和信息化、公安、交通运输、农业农村、市场监督管理等部门", "", "按照职责，对车辆生产、销售、改装、维修企业和货运车辆、拖拉机实施监督检查，依法查处生产、销售不符合国家安全技术标准、行业标准车辆和非法改装、拼装车辆等违法行为", .duty⟩
theorem rule_e1ae4f51926f_51 (e : Evidence) :
    review check_e1ae4f51926f_51 e = outcome check_e1ae4f51926f_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1ae4f51926f_51.context = .yes ∧ e.party check_e1ae4f51926f_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1ae4f51926f_51.action = .yes ∧ qualification check_e1ae4f51926f_51 e = .yes :=
  review_iff check_e1ae4f51926f_51 e
example : tests check_e1ae4f51926f_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第五十条（节选）　省人民政府可以采取措施，限制单壳油船、单壳化学品船在本省行政区域内的长江干线、京杭运河、长江三角洲高等级航道网航行、停泊和作业。
同一主体整组行为的选择办理
-/
def check_68c7c935e7ba_50 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "采取措施，限制单壳油船、单壳化学品船在本省行政区域内的长江干线、京杭运河、长江三角洲高等级航道网航行、停泊和作业", .choice⟩
theorem rule_68c7c935e7ba_50 (e : Evidence) :
    review check_68c7c935e7ba_50 e = outcome check_68c7c935e7ba_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_68c7c935e7ba_50.context = .yes ∧ e.party check_68c7c935e7ba_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68c7c935e7ba_50.action = .yes ∧ qualification check_68c7c935e7ba_50 e = .yes :=
  review_iff check_68c7c935e7ba_50 e
example : tests check_68c7c935e7ba_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第三十一条（节选）　船舶发生海难事故，造成或者可能造成海洋环境重大污染的，海事管理机构应当依法采取强制清理、打捞或者拖航等应急处置措施，避免或者减少污染损害。
同一主体整组行为的履行义务
-/
def check_aed9ba28e3b9_31 : Rule :=
  ⟨"船舶发生海难事故，造成或者可能造成海洋环境重大污染的", "海事管理机构", "", "依法采取强制清理、打捞或者拖航等应急处置措施，避免或者减少污染损害", .duty⟩
theorem rule_aed9ba28e3b9_31 (e : Evidence) :
    review check_aed9ba28e3b9_31 e = outcome check_aed9ba28e3b9_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_aed9ba28e3b9_31.context = .yes ∧ e.party check_aed9ba28e3b9_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aed9ba28e3b9_31.action = .yes ∧ qualification check_aed9ba28e3b9_31 e = .yes :=
  review_iff check_aed9ba28e3b9_31 e
example : tests check_aed9ba28e3b9_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第十六条（节选）　特种设备检验、检测机构应当在核准的范围、项目内，按照安全技术规范开展检验、检测工作。
同一主体整组行为的履行义务
-/
def check_0f7841316b79_16 : Rule :=
  ⟨"本条适用范围与共同条件", "特种设备检验、检测机构", "", "在核准的范围、项目内，按照安全技术规范开展检验、检测工作", .duty⟩
theorem rule_0f7841316b79_16 (e : Evidence) :
    review check_0f7841316b79_16 e = outcome check_0f7841316b79_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f7841316b79_16.context = .yes ∧ e.party check_0f7841316b79_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f7841316b79_16.action = .yes ∧ qualification check_0f7841316b79_16 e = .yes :=
  review_iff check_0f7841316b79_16 e
example : tests check_0f7841316b79_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第三十六条（节选）　变更后的城市街道办事处、乡镇人民政府应当按照有关规定，与社区戒毒人员签订新的社区戒毒协议，继续执行社区戒毒。
同一主体整组行为的履行义务
-/
def check_e3534dd3b7ce_36 : Rule :=
  ⟨"本条适用范围与共同条件", "变更后的城市街道办事处、乡镇人民政府", "", "按照有关规定，与社区戒毒人员签订新的社区戒毒协议，继续执行社区戒毒", .duty⟩
theorem rule_e3534dd3b7ce_36 (e : Evidence) :
    review check_e3534dd3b7ce_36 e = outcome check_e3534dd3b7ce_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3534dd3b7ce_36.context = .yes ∧ e.party check_e3534dd3b7ce_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3534dd3b7ce_36.action = .yes ∧ qualification check_e3534dd3b7ce_36 e = .yes :=
  review_iff check_e3534dd3b7ce_36 e
example : tests check_e3534dd3b7ce_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第十九条（节选）　司法行政、公安等部门应当按照规定组织对服刑人员，被依法拘留、逮捕、强制隔离戒毒的人员，社区矫正对象等进行心理矫治帮扶，开展精神卫生知识宣传，关注其心理健康状况，必要时提供心理咨询和心理辅导。
同一主体整组行为的履行义务
-/
def check_ac36e71ba5c1_19 : Rule :=
  ⟨"本条适用范围与共同条件", "司法行政、公安等部门", "", "按照规定组织对服刑人员，被依法拘留、逮捕、强制隔离戒毒的人员，社区矫正对象等进行心理矫治帮扶，开展精神卫生知识宣传，关注其心理健康状况，必要时提供心理咨询和心理辅导", .duty⟩
theorem rule_ac36e71ba5c1_19 (e : Evidence) :
    review check_ac36e71ba5c1_19 e = outcome check_ac36e71ba5c1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac36e71ba5c1_19.context = .yes ∧ e.party check_ac36e71ba5c1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac36e71ba5c1_19.action = .yes ∧ qualification check_ac36e71ba5c1_19 e = .yes :=
  review_iff check_ac36e71ba5c1_19 e
example : tests check_ac36e71ba5c1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第十六条（节选）　生产、销售、使用、贮存放射源的单位和其他生产经营者，应当建立健全安全保卫制度、措施，设置安全保卫机构或者配备专职安全保卫人员，按照国家和省有关规定配备安全防范设施，落实安全保卫责任制，加强对放射源的安全保卫。
同一主体整组行为的履行义务
-/
def check_b2882868ba6d_16 : Rule :=
  ⟨"本条适用范围与共同条件", "生产、销售、使用、贮存放射源的单位和其他生产经营者", "", "建立健全安全保卫制度、措施，设置安全保卫机构或者配备专职安全保卫人员，按照国家和省有关规定配备安全防范设施，落实安全保卫责任制，加强对放射源的安全保卫", .duty⟩
theorem rule_b2882868ba6d_16 (e : Evidence) :
    review check_b2882868ba6d_16 e = outcome check_b2882868ba6d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_16.context = .yes ∧ e.party check_b2882868ba6d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_16.action = .yes ∧ qualification check_b2882868ba6d_16 e = .yes :=
  review_iff check_b2882868ba6d_16 e
example : tests check_b2882868ba6d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十七条（节选）　人工繁育国家重点保护野生动物的单位和个人，应当依法申领人工繁育许可证。
同一主体整组行为的履行义务
-/
def check_cb938474e9d3_27 : Rule :=
  ⟨"本条适用范围与共同条件", "人工繁育国家重点保护野生动物的单位和个人", "", "依法申领人工繁育许可证", .duty⟩
theorem rule_cb938474e9d3_27 (e : Evidence) :
    review check_cb938474e9d3_27 e = outcome check_cb938474e9d3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb938474e9d3_27.context = .yes ∧ e.party check_cb938474e9d3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb938474e9d3_27.action = .yes ∧ qualification check_cb938474e9d3_27 e = .yes :=
  review_iff check_cb938474e9d3_27 e
example : tests check_cb938474e9d3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第四条（节选）　设区的市、县（市）人民政府应当按照省卫生健康部门制定、公布的急救站（点）设置和配置标准，建设急救站（点）。
同一主体整组行为的履行义务
-/
def check_5104edbc44a2_4 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县（市）人民政府", "", "按照省卫生健康部门制定、公布的急救站（点）设置和配置标准，建设急救站（点）", .duty⟩
theorem rule_5104edbc44a2_4 (e : Evidence) :
    review check_5104edbc44a2_4 e = outcome check_5104edbc44a2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5104edbc44a2_4.context = .yes ∧ e.party check_5104edbc44a2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5104edbc44a2_4.action = .yes ∧ qualification check_5104edbc44a2_4 e = .yes :=
  review_iff check_5104edbc44a2_4 e
example : tests check_5104edbc44a2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第十条（节选）　急救中心应当在收到完整呼叫信息后一分钟内向急救站（点）的待命救护车发出调度指令，并根据实际情况，对患者或者现场其他人员给予必要的远程急救指导。
同一主体整组行为的履行义务
-/
def check_5104edbc44a2_10 : Rule :=
  ⟨"本条适用范围与共同条件", "急救中心", "", "在收到完整呼叫信息后一分钟内向急救站（点）的待命救护车发出调度指令，并根据实际情况，对患者或者现场其他人员给予必要的远程急救指导", .duty⟩
theorem rule_5104edbc44a2_10 (e : Evidence) :
    review check_5104edbc44a2_10 e = outcome check_5104edbc44a2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5104edbc44a2_10.context = .yes ∧ e.party check_5104edbc44a2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5104edbc44a2_10.action = .yes ∧ qualification check_5104edbc44a2_10 e = .yes :=
  review_iff check_5104edbc44a2_10 e
example : tests check_5104edbc44a2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
