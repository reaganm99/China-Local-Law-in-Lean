import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第二条（节选）　本条例适用于三河历史文化名镇的保护和管理，在三河历史文化名镇保护范围内活动的单位和个人，应当遵守本条例。
应为事项正反记录核对
-/
def check_bc246a44de47_2 : Rule :=
  ⟨"本条例适用于三河历史文化名镇的保护和管理，在三河历史文化名镇保护范围内活动的单位和个人，", .duty, "遵守本条例"⟩
theorem rule_bc246a44de47_2 (e : Evidence) :
    (review check_bc246a44de47_2 e = present check_bc246a44de47_2.mode ↔ eligible check_bc246a44de47_2 e ∧
      e.confirms check_bc246a44de47_2.conduct = .yes ∧ e.refutes check_bc246a44de47_2.conduct = .no) ∧
    (review check_bc246a44de47_2 e = absent check_bc246a44de47_2.mode ↔ eligible check_bc246a44de47_2 e ∧
      e.confirms check_bc246a44de47_2.conduct = .no ∧ e.refutes check_bc246a44de47_2.conduct = .yes) ∧
    (review check_bc246a44de47_2 e = .conflict ↔ eligible check_bc246a44de47_2 e ∧
      e.confirms check_bc246a44de47_2.conduct = .yes ∧ e.refutes check_bc246a44de47_2.conduct = .yes) :=
  outcomes check_bc246a44de47_2 e
example : tests check_bc246a44de47_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第二十条（节选）　申请人以书面形式承诺符合审批条件的，审批机关应当直接作出行政审批决定，并依法对申请人履行承诺情况进行监督检查。
应为事项正反记录核对
-/
def check_b99e924cb398_20 : Rule :=
  ⟨"申请人以书面形式承诺符合审批条件的，审批机关", .duty, "直接作出行政审批决定，并依法对申请人履行承诺情况进行监督检查"⟩
theorem rule_b99e924cb398_20 (e : Evidence) :
    (review check_b99e924cb398_20 e = present check_b99e924cb398_20.mode ↔ eligible check_b99e924cb398_20 e ∧
      e.confirms check_b99e924cb398_20.conduct = .yes ∧ e.refutes check_b99e924cb398_20.conduct = .no) ∧
    (review check_b99e924cb398_20 e = absent check_b99e924cb398_20.mode ↔ eligible check_b99e924cb398_20 e ∧
      e.confirms check_b99e924cb398_20.conduct = .no ∧ e.refutes check_b99e924cb398_20.conduct = .yes) ∧
    (review check_b99e924cb398_20 e = .conflict ↔ eligible check_b99e924cb398_20 e ∧
      e.confirms check_b99e924cb398_20.conduct = .yes ∧ e.refutes check_b99e924cb398_20.conduct = .yes) :=
  outcomes check_b99e924cb398_20 e
example : tests check_b99e924cb398_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第十八条（节选）　公共体育场地设施应当用于开展全民健身活动，并免费或者低收费向公众开放。
应为事项正反记录核对
-/
def check_f42f52b7c44c_18 : Rule :=
  ⟨"公共体育场地设施", .duty, "用于开展全民健身活动，并免费或者低收费向公众开放"⟩
theorem rule_f42f52b7c44c_18 (e : Evidence) :
    (review check_f42f52b7c44c_18 e = present check_f42f52b7c44c_18.mode ↔ eligible check_f42f52b7c44c_18 e ∧
      e.confirms check_f42f52b7c44c_18.conduct = .yes ∧ e.refutes check_f42f52b7c44c_18.conduct = .no) ∧
    (review check_f42f52b7c44c_18 e = absent check_f42f52b7c44c_18.mode ↔ eligible check_f42f52b7c44c_18 e ∧
      e.confirms check_f42f52b7c44c_18.conduct = .no ∧ e.refutes check_f42f52b7c44c_18.conduct = .yes) ∧
    (review check_f42f52b7c44c_18 e = .conflict ↔ eligible check_f42f52b7c44c_18 e ∧
      e.confirms check_f42f52b7c44c_18.conduct = .yes ∧ e.refutes check_f42f52b7c44c_18.conduct = .yes) :=
  outcomes check_f42f52b7c44c_18 e
example : tests check_f42f52b7c44c_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十一条（节选）　在噪声敏感建筑物集中区域建设高速公路、城市高架、铁路和城市轨道交通线路等，建设单位应当在可能造成噪声污染的重点路段采取铺设低噪声路面、设置声屏障等措施减少振动、降低噪声，符合有关交通基础设施工程技术规范以及标准。
应为事项正反记录核对
-/
def check_c18dfeedc321_21 : Rule :=
  ⟨"在噪声敏感建筑物集中区域建设高速公路、城市高架、铁路和城市轨道交通线路等，建设单位", .duty, "在可能造成噪声污染的重点路段采取铺设低噪声路面、设置声屏障等措施减少振动、降低噪声，符合有关交通基础设施工程技术规范以及标准"⟩
theorem rule_c18dfeedc321_21 (e : Evidence) :
    (review check_c18dfeedc321_21 e = present check_c18dfeedc321_21.mode ↔ eligible check_c18dfeedc321_21 e ∧
      e.confirms check_c18dfeedc321_21.conduct = .yes ∧ e.refutes check_c18dfeedc321_21.conduct = .no) ∧
    (review check_c18dfeedc321_21 e = absent check_c18dfeedc321_21.mode ↔ eligible check_c18dfeedc321_21 e ∧
      e.confirms check_c18dfeedc321_21.conduct = .no ∧ e.refutes check_c18dfeedc321_21.conduct = .yes) ∧
    (review check_c18dfeedc321_21 e = .conflict ↔ eligible check_c18dfeedc321_21 e ∧
      e.confirms check_c18dfeedc321_21.conduct = .yes ∧ e.refutes check_c18dfeedc321_21.conduct = .yes) :=
  outcomes check_c18dfeedc321_21 e
example : tests check_c18dfeedc321_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第二十四条（节选）　政府投资建设的各类绿化工程，绿化行政主管部门应当跟踪监督工程质量。
应为事项正反记录核对
-/
def check_b01603cd0151_24 : Rule :=
  ⟨"政府投资建设的各类绿化工程，绿化行政主管部门", .duty, "跟踪监督工程质量"⟩
theorem rule_b01603cd0151_24 (e : Evidence) :
    (review check_b01603cd0151_24 e = present check_b01603cd0151_24.mode ↔ eligible check_b01603cd0151_24 e ∧
      e.confirms check_b01603cd0151_24.conduct = .yes ∧ e.refutes check_b01603cd0151_24.conduct = .no) ∧
    (review check_b01603cd0151_24 e = absent check_b01603cd0151_24.mode ↔ eligible check_b01603cd0151_24 e ∧
      e.confirms check_b01603cd0151_24.conduct = .no ∧ e.refutes check_b01603cd0151_24.conduct = .yes) ∧
    (review check_b01603cd0151_24 e = .conflict ↔ eligible check_b01603cd0151_24 e ∧
      e.confirms check_b01603cd0151_24.conduct = .yes ∧ e.refutes check_b01603cd0151_24.conduct = .yes) :=
  outcomes check_b01603cd0151_24 e
example : tests check_b01603cd0151_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第三十二条（节选）　确需移植和砍伐的，应当经绿化行政主管部门批准。
应为事项正反记录核对
-/
def check_b01603cd0151_32 : Rule :=
  ⟨"确需移植和砍伐的，", .duty, "经绿化行政主管部门批准"⟩
theorem rule_b01603cd0151_32 (e : Evidence) :
    (review check_b01603cd0151_32 e = present check_b01603cd0151_32.mode ↔ eligible check_b01603cd0151_32 e ∧
      e.confirms check_b01603cd0151_32.conduct = .yes ∧ e.refutes check_b01603cd0151_32.conduct = .no) ∧
    (review check_b01603cd0151_32 e = absent check_b01603cd0151_32.mode ↔ eligible check_b01603cd0151_32 e ∧
      e.confirms check_b01603cd0151_32.conduct = .no ∧ e.refutes check_b01603cd0151_32.conduct = .yes) ∧
    (review check_b01603cd0151_32 e = .conflict ↔ eligible check_b01603cd0151_32 e ∧
      e.confirms check_b01603cd0151_32.conduct = .yes ∧ e.refutes check_b01603cd0151_32.conduct = .yes) :=
  outcomes check_b01603cd0151_32 e
example : tests check_b01603cd0151_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第四条（节选）　基本农田保护工作应当作为政府领导任期目标责任制的一项内容，并由上一级人民政府监督实施。
应为事项正反记录核对
-/
def check_3f953737490f_4 : Rule :=
  ⟨"基本农田保护工作", .duty, "作为政府领导任期目标责任制的一项内容，并由上一级人民政府监督实施"⟩
theorem rule_3f953737490f_4 (e : Evidence) :
    (review check_3f953737490f_4 e = present check_3f953737490f_4.mode ↔ eligible check_3f953737490f_4 e ∧
      e.confirms check_3f953737490f_4.conduct = .yes ∧ e.refutes check_3f953737490f_4.conduct = .no) ∧
    (review check_3f953737490f_4 e = absent check_3f953737490f_4.mode ↔ eligible check_3f953737490f_4 e ∧
      e.confirms check_3f953737490f_4.conduct = .no ∧ e.refutes check_3f953737490f_4.conduct = .yes) ∧
    (review check_3f953737490f_4 e = .conflict ↔ eligible check_3f953737490f_4 e ∧
      e.confirms check_3f953737490f_4.conduct = .yes ∧ e.refutes check_3f953737490f_4.conduct = .yes) :=
  outcomes check_3f953737490f_4 e
example : tests check_3f953737490f_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第四条（节选）　居家养老服务应当坚持政府主导、保障基本，社会参与、市场运作，家庭尽责、自愿选择，就近便利、普惠多样的原则。
应为事项正反记录核对
-/
def check_de787ca0874e_4 : Rule :=
  ⟨"居家养老服务", .duty, "坚持政府主导、保障基本，社会参与、市场运作，家庭尽责、自愿选择，就近便利、普惠多样的原则"⟩
theorem rule_de787ca0874e_4 (e : Evidence) :
    (review check_de787ca0874e_4 e = present check_de787ca0874e_4.mode ↔ eligible check_de787ca0874e_4 e ∧
      e.confirms check_de787ca0874e_4.conduct = .yes ∧ e.refutes check_de787ca0874e_4.conduct = .no) ∧
    (review check_de787ca0874e_4 e = absent check_de787ca0874e_4.mode ↔ eligible check_de787ca0874e_4 e ∧
      e.confirms check_de787ca0874e_4.conduct = .no ∧ e.refutes check_de787ca0874e_4.conduct = .yes) ∧
    (review check_de787ca0874e_4 e = .conflict ↔ eligible check_de787ca0874e_4 e ∧
      e.confirms check_de787ca0874e_4.conduct = .yes ∧ e.refutes check_de787ca0874e_4.conduct = .yes) :=
  outcomes check_de787ca0874e_4 e
example : tests check_de787ca0874e_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十九条（节选）　新建住宅区配套建设的居家养老服务设施应当同步规划、同步建设、同步验收、同步交付。
应为事项正反记录核对
-/
def check_de787ca0874e_19 : Rule :=
  ⟨"新建住宅区配套建设的居家养老服务设施", .duty, "同步规划、同步建设、同步验收、同步交付"⟩
theorem rule_de787ca0874e_19 (e : Evidence) :
    (review check_de787ca0874e_19 e = present check_de787ca0874e_19.mode ↔ eligible check_de787ca0874e_19 e ∧
      e.confirms check_de787ca0874e_19.conduct = .yes ∧ e.refutes check_de787ca0874e_19.conduct = .no) ∧
    (review check_de787ca0874e_19 e = absent check_de787ca0874e_19.mode ↔ eligible check_de787ca0874e_19 e ∧
      e.confirms check_de787ca0874e_19.conduct = .no ∧ e.refutes check_de787ca0874e_19.conduct = .yes) ∧
    (review check_de787ca0874e_19 e = .conflict ↔ eligible check_de787ca0874e_19 e ∧
      e.confirms check_de787ca0874e_19.conduct = .yes ∧ e.refutes check_de787ca0874e_19.conduct = .yes) :=
  outcomes check_de787ca0874e_19 e
example : tests check_de787ca0874e_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十一条（节选）　政府购买居家养老服务应当重点安排与老年人生活照料、康复护理等密切相关的项目，优先保障经济困难的独居、空巢、失能、高龄等老年人服务需求。
应为事项正反记录核对
-/
def check_de787ca0874e_31 : Rule :=
  ⟨"政府购买居家养老服务", .duty, "重点安排与老年人生活照料、康复护理等密切相关的项目，优先保障经济困难的独居、空巢、失能、高龄等老年人服务需求"⟩
theorem rule_de787ca0874e_31 (e : Evidence) :
    (review check_de787ca0874e_31 e = present check_de787ca0874e_31.mode ↔ eligible check_de787ca0874e_31 e ∧
      e.confirms check_de787ca0874e_31.conduct = .yes ∧ e.refutes check_de787ca0874e_31.conduct = .no) ∧
    (review check_de787ca0874e_31 e = absent check_de787ca0874e_31.mode ↔ eligible check_de787ca0874e_31 e ∧
      e.confirms check_de787ca0874e_31.conduct = .no ∧ e.refutes check_de787ca0874e_31.conduct = .yes) ∧
    (review check_de787ca0874e_31 e = .conflict ↔ eligible check_de787ca0874e_31 e ∧
      e.confirms check_de787ca0874e_31.conduct = .yes ∧ e.refutes check_de787ca0874e_31.conduct = .yes) :=
  outcomes check_de787ca0874e_31 e
example : tests check_de787ca0874e_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十二条（节选）　新区开发、旧城区成片改造，市、区人民政府应当按照学校布局规划配套新建、改建或扩建学校。
应为事项正反记录核对
-/
def check_86919fe9a9e0_12 : Rule :=
  ⟨"新区开发、旧城区成片改造，市、区人民政府", .duty, "按照学校布局规划配套新建、改建或扩建学校"⟩
theorem rule_86919fe9a9e0_12 (e : Evidence) :
    (review check_86919fe9a9e0_12 e = present check_86919fe9a9e0_12.mode ↔ eligible check_86919fe9a9e0_12 e ∧
      e.confirms check_86919fe9a9e0_12.conduct = .yes ∧ e.refutes check_86919fe9a9e0_12.conduct = .no) ∧
    (review check_86919fe9a9e0_12 e = absent check_86919fe9a9e0_12.mode ↔ eligible check_86919fe9a9e0_12 e ∧
      e.confirms check_86919fe9a9e0_12.conduct = .no ∧ e.refutes check_86919fe9a9e0_12.conduct = .yes) ∧
    (review check_86919fe9a9e0_12 e = .conflict ↔ eligible check_86919fe9a9e0_12 e ∧
      e.confirms check_86919fe9a9e0_12.conduct = .yes ∧ e.refutes check_86919fe9a9e0_12.conduct = .yes) :=
  outcomes check_86919fe9a9e0_12 e
example : tests check_86919fe9a9e0_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十六条（节选）　主要道路两侧建筑物封闭阳台、安装晾衣架的，应当符合城市容貌标准。
应为事项正反记录核对
-/
def check_de04d8fbddfd_16 : Rule :=
  ⟨"主要道路两侧建筑物封闭阳台、安装晾衣架的，", .duty, "符合城市容貌标准"⟩
theorem rule_de04d8fbddfd_16 (e : Evidence) :
    (review check_de04d8fbddfd_16 e = present check_de04d8fbddfd_16.mode ↔ eligible check_de04d8fbddfd_16 e ∧
      e.confirms check_de04d8fbddfd_16.conduct = .yes ∧ e.refutes check_de04d8fbddfd_16.conduct = .no) ∧
    (review check_de04d8fbddfd_16 e = absent check_de04d8fbddfd_16.mode ↔ eligible check_de04d8fbddfd_16 e ∧
      e.confirms check_de04d8fbddfd_16.conduct = .no ∧ e.refutes check_de04d8fbddfd_16.conduct = .yes) ∧
    (review check_de04d8fbddfd_16 e = .conflict ↔ eligible check_de04d8fbddfd_16 e ∧
      e.confirms check_de04d8fbddfd_16.conduct = .yes ∧ e.refutes check_de04d8fbddfd_16.conduct = .yes) :=
  outcomes check_de04d8fbddfd_16 e
example : tests check_de04d8fbddfd_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四十一条（节选）　新建、改建和扩建城镇污水集中处理设施应当同步配套建设污泥处置设施。
应为事项正反记录核对
-/
def check_9dc5c5065217_41 : Rule :=
  ⟨"新建、改建和扩建城镇污水集中处理设施", .duty, "同步配套建设污泥处置设施"⟩
theorem rule_9dc5c5065217_41 (e : Evidence) :
    (review check_9dc5c5065217_41 e = present check_9dc5c5065217_41.mode ↔ eligible check_9dc5c5065217_41 e ∧
      e.confirms check_9dc5c5065217_41.conduct = .yes ∧ e.refutes check_9dc5c5065217_41.conduct = .no) ∧
    (review check_9dc5c5065217_41 e = absent check_9dc5c5065217_41.mode ↔ eligible check_9dc5c5065217_41 e ∧
      e.confirms check_9dc5c5065217_41.conduct = .no ∧ e.refutes check_9dc5c5065217_41.conduct = .yes) ∧
    (review check_9dc5c5065217_41 e = .conflict ↔ eligible check_9dc5c5065217_41 e ∧
      e.confirms check_9dc5c5065217_41.conduct = .yes ∧ e.refutes check_9dc5c5065217_41.conduct = .yes) :=
  outcomes check_9dc5c5065217_41 e
example : tests check_9dc5c5065217_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第三条（节选）　科普工作应当坚持政府主导、社会支持、全民参与、开放合作的原则，在全社会形成讲科学、爱科学、学科学、用科学的良好氛围。
应为事项正反记录核对
-/
def check_b98b59b26b32_3 : Rule :=
  ⟨"科普工作", .duty, "坚持政府主导、社会支持、全民参与、开放合作的原则，在全社会形成讲科学、爱科学、学科学、用科学的良好氛围"⟩
theorem rule_b98b59b26b32_3 (e : Evidence) :
    (review check_b98b59b26b32_3 e = present check_b98b59b26b32_3.mode ↔ eligible check_b98b59b26b32_3 e ∧
      e.confirms check_b98b59b26b32_3.conduct = .yes ∧ e.refutes check_b98b59b26b32_3.conduct = .no) ∧
    (review check_b98b59b26b32_3 e = absent check_b98b59b26b32_3.mode ↔ eligible check_b98b59b26b32_3 e ∧
      e.confirms check_b98b59b26b32_3.conduct = .no ∧ e.refutes check_b98b59b26b32_3.conduct = .yes) ∧
    (review check_b98b59b26b32_3 e = .conflict ↔ eligible check_b98b59b26b32_3 e ∧
      e.confirms check_b98b59b26b32_3.conduct = .yes ∧ e.refutes check_b98b59b26b32_3.conduct = .yes) :=
  outcomes check_b98b59b26b32_3 e
example : tests check_b98b59b26b32_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十三条（节选）　科普活动应当面对全体公民，重点做好青少年、老年人、公务员、农民、产业工人的科普工作。
应为事项正反记录核对
-/
def check_b98b59b26b32_13 : Rule :=
  ⟨"科普活动", .duty, "面对全体公民，重点做好青少年、老年人、公务员、农民、产业工人的科普工作"⟩
theorem rule_b98b59b26b32_13 (e : Evidence) :
    (review check_b98b59b26b32_13 e = present check_b98b59b26b32_13.mode ↔ eligible check_b98b59b26b32_13 e ∧
      e.confirms check_b98b59b26b32_13.conduct = .yes ∧ e.refutes check_b98b59b26b32_13.conduct = .no) ∧
    (review check_b98b59b26b32_13 e = absent check_b98b59b26b32_13.mode ↔ eligible check_b98b59b26b32_13 e ∧
      e.confirms check_b98b59b26b32_13.conduct = .no ∧ e.refutes check_b98b59b26b32_13.conduct = .yes) ∧
    (review check_b98b59b26b32_13 e = .conflict ↔ eligible check_b98b59b26b32_13 e ∧
      e.confirms check_b98b59b26b32_13.conduct = .yes ∧ e.refutes check_b98b59b26b32_13.conduct = .yes) :=
  outcomes check_b98b59b26b32_13 e
example : tests check_b98b59b26b32_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第十四条（节选）　财政、税务、工商行政、海关以及其他负责专业性统计的部门和银行、保险、证券等单位，应当向统计行政主管部门无偿提供开展政府统计调查和国民经济核算所需要的资料。
应为事项正反记录核对
-/
def check_5a98621ecafb_14 : Rule :=
  ⟨"财政、税务、工商行政、海关以及其他负责专业性统计的部门和银行、保险、证券等单位，", .duty, "向统计行政主管部门无偿提供开展政府统计调查和国民经济核算所需要的资料"⟩
theorem rule_5a98621ecafb_14 (e : Evidence) :
    (review check_5a98621ecafb_14 e = present check_5a98621ecafb_14.mode ↔ eligible check_5a98621ecafb_14 e ∧
      e.confirms check_5a98621ecafb_14.conduct = .yes ∧ e.refutes check_5a98621ecafb_14.conduct = .no) ∧
    (review check_5a98621ecafb_14 e = absent check_5a98621ecafb_14.mode ↔ eligible check_5a98621ecafb_14 e ∧
      e.confirms check_5a98621ecafb_14.conduct = .no ∧ e.refutes check_5a98621ecafb_14.conduct = .yes) ∧
    (review check_5a98621ecafb_14 e = .conflict ↔ eligible check_5a98621ecafb_14 e ∧
      e.confirms check_5a98621ecafb_14.conduct = .yes ∧ e.refutes check_5a98621ecafb_14.conduct = .yes) :=
  outcomes check_5a98621ecafb_14 e
example : tests check_5a98621ecafb_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
