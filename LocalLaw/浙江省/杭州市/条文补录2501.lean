import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第十条（节选）　利用财政资金实施公共工程，建设单位应当切实加强专利管理，
办理程度核对
-/
def check_515045575a24_10 : Rule := ⟨"利用财政资金实施公共工程，建设单位", .quality, "切实", "加强专利管理"⟩
theorem rule_515045575a24_10 (e : Evidence) :
    review check_515045575a24_10 e = .met ↔ fulfilled check_515045575a24_10 e :=
  met_iff check_515045575a24_10 e
example : tests check_515045575a24_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第九条（节选）　乡镇人民政府应当按照规定组织编制村庄规划，
行动与明示依据核对
-/
def check_b5495c42a799_9 : Rule := ⟨"乡镇人民政府", .reference, "按照规定", "组织编制村庄规划"⟩
theorem rule_b5495c42a799_9 (e : Evidence) :
    review check_b5495c42a799_9 e = .met ↔ fulfilled check_b5495c42a799_9 e :=
  met_iff check_b5495c42a799_9 e
example : tests check_b5495c42a799_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第二十二条（节选）　通村道路、村内主干道应当按照相关规范设置交通标志。
行动与明示依据核对
-/
def check_b5495c42a799_22 : Rule := ⟨"通村道路、村内主干道", .reference, "按照相关规范", "设置交通标志"⟩
theorem rule_b5495c42a799_22 (e : Evidence) :
    review check_b5495c42a799_22 e = .met ↔ fulfilled check_b5495c42a799_22 e :=
  met_iff check_b5495c42a799_22 e
example : tests check_b5495c42a799_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第三十六条（节选）　市和区、县（市）人民政府及其有关部门应当依法开展控制吸烟工作，
行动合法性核对
-/
def check_f7979d994ea1_36 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", .lawful, "依法", "开展控制吸烟工作"⟩
theorem rule_f7979d994ea1_36 (e : Evidence) :
    review check_f7979d994ea1_36 e = .met ↔ fulfilled check_f7979d994ea1_36 e :=
  met_iff check_f7979d994ea1_36 e
example : tests check_f7979d994ea1_36 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第四十五条（节选）　公共汽车客运经营者应当严格执行价格主管部门制定的营运收费标准。
办理程度核对
-/
def check_817154cf3755_45 : Rule := ⟨"公共汽车客运经营者", .quality, "严格", "执行价格主管部门制定的营运收费标准"⟩
theorem rule_817154cf3755_45 (e : Evidence) :
    review check_817154cf3755_45 e = .met ↔ fulfilled check_817154cf3755_45 e :=
  met_iff check_817154cf3755_45 e
example : tests check_817154cf3755_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第七条（节选）　农村公路应当规范设置路长公示牌，
办理程度核对
-/
def check_70255d153d62_7 : Rule := ⟨"农村公路", .quality, "规范", "设置路长公示牌"⟩
theorem rule_70255d153d62_7 (e : Evidence) :
    review check_70255d153d62_7 e = .met ↔ fulfilled check_70255d153d62_7 e :=
  met_iff check_70255d153d62_7 e
example : tests check_70255d153d62_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十六条（节选）　农村公路建设应当按照公路工程技术标准设置附属设施。
行动与明示依据核对
-/
def check_70255d153d62_16 : Rule := ⟨"农村公路建设", .reference, "按照公路工程技术标准", "设置附属设施"⟩
theorem rule_70255d153d62_16 (e : Evidence) :
    review check_70255d153d62_16 e = .met ↔ fulfilled check_70255d153d62_16 e :=
  met_iff check_70255d153d62_16 e
example : tests check_70255d153d62_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第七条（节选）　名城保护主管部门和其他相关部门在历史文化名城保护工作中应当积极运用数字化等新技术、新方法，
办理程度核对
-/
def check_f480ea87c881_7 : Rule := ⟨"名城保护主管部门和其他相关部门在历史文化名城保护工作中", .quality, "积极", "运用数字化等新技术、新方法"⟩
theorem rule_f480ea87c881_7 (e : Evidence) :
    review check_f480ea87c881_7 e = .met ↔ fulfilled check_f480ea87c881_7 e :=
  met_iff check_f480ea87c881_7 e
example : tests check_f480ea87c881_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第二十一条（节选）　区、县（市）名城保护主管部门应当根据历史建筑保护图则的要求编制历史建筑保护利用导则。
行动与明示依据核对
-/
def check_f480ea87c881_21 : Rule := ⟨"区、县（市）名城保护主管部门", .reference, "根据历史建筑保护图则的要求", "编制历史建筑保护利用导则"⟩
theorem rule_f480ea87c881_21 (e : Evidence) :
    review check_f480ea87c881_21 e = .met ↔ fulfilled check_f480ea87c881_21 e :=
  met_iff check_f480ea87c881_21 e
example : tests check_f480ea87c881_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十二条（节选）　市和区、县（市）人民政府应当依法保护杭州西湖文化景观、中国大运河（杭州段）、良渚古城遗址等世界文化遗产，
行动合法性核对
-/
def check_b7fbb9fe4361_42 : Rule := ⟨"市和区、县（市）人民政府", .lawful, "依法", "保护杭州西湖文化景观、中国大运河（杭州段）、良渚古城遗址等世界文化遗产"⟩
theorem rule_b7fbb9fe4361_42 (e : Evidence) :
    review check_b7fbb9fe4361_42 e = .met ↔ fulfilled check_b7fbb9fe4361_42 e :=
  met_iff check_b7fbb9fe4361_42 e
example : tests check_b7fbb9fe4361_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第二十四条（节选）　管线产权单位应当按照城市地下管线修缮年度计划实施修缮。
行动与明示依据核对
-/
def check_1173fc86e5ae_24 : Rule := ⟨"管线产权单位", .reference, "按照城市地下管线修缮年度计划", "实施修缮"⟩
theorem rule_1173fc86e5ae_24 (e : Evidence) :
    review check_1173fc86e5ae_24 e = .met ↔ fulfilled check_1173fc86e5ae_24 e :=
  met_iff check_1173fc86e5ae_24 e
example : tests check_1173fc86e5ae_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第四条（节选）　生产经营单位是本单位安全生产的责任主体，应当依法加强安全生产管理，
行动合法性核对
-/
def check_818fff0eb814_4 : Rule := ⟨"生产经营单位是本单位安全生产的责任主体，", .lawful, "依法", "加强安全生产管理"⟩
theorem rule_818fff0eb814_4 (e : Evidence) :
    review check_818fff0eb814_4 e = .met ↔ fulfilled check_818fff0eb814_4 e :=
  met_iff check_818fff0eb814_4 e
example : tests check_818fff0eb814_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第十三条（节选）　生产经营单位的工会应当依法组织从业人员开展安全生产管理和技术创新活动，
行动合法性核对
-/
def check_818fff0eb814_13 : Rule := ⟨"生产经营单位的工会", .lawful, "依法", "组织从业人员开展安全生产管理和技术创新活动"⟩
theorem rule_818fff0eb814_13 (e : Evidence) :
    review check_818fff0eb814_13 e = .met ↔ fulfilled check_818fff0eb814_13 e :=
  met_iff check_818fff0eb814_13 e
example : tests check_818fff0eb814_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第四十四条（节选）　市和区、县（市）人民政府对完成指令性运输任务成绩突出的客运出租汽车经营者和因拾金不昧、救死扶伤、见义勇为等表现突出的客运出租汽车驾驶员，应当依法予以表彰、奖励。
行动合法性核对
-/
def check_4aceeae286f2_44 : Rule := ⟨"市和区、县（市）人民政府对完成指令性运输任务成绩突出的客运出租汽车经营者和因拾金不昧、救死扶伤、见义勇为等表现突出的客运出租汽车驾驶员，", .lawful, "依法", "予以表彰、奖励"⟩
theorem rule_4aceeae286f2_44 (e : Evidence) :
    review check_4aceeae286f2_44 e = .met ↔ fulfilled check_4aceeae286f2_44 e :=
  met_iff check_4aceeae286f2_44 e
example : tests check_4aceeae286f2_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第十九条（节选）　开发建设单位应当依法承担配套设施移交后的保修责任。
行动合法性核对
-/
def check_19a52761a995_19 : Rule := ⟨"开发建设单位", .lawful, "依法", "承担配套设施移交后的保修责任"⟩
theorem rule_19a52761a995_19 (e : Evidence) :
    review check_19a52761a995_19 e = .met ↔ fulfilled check_19a52761a995_19 e :=
  met_iff check_19a52761a995_19 e
example : tests check_19a52761a995_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第十七条（节选）　区、县（市）人民政府和乡（镇）人民政府、街道办事处应当按照要求建设居家养老服务中心，
行动与明示依据核对
-/
def check_c8036594617d_17 : Rule := ⟨"区、县（市）人民政府和乡（镇）人民政府、街道办事处", .reference, "按照要求", "建设居家养老服务中心"⟩
theorem rule_c8036594617d_17 (e : Evidence) :
    review check_c8036594617d_17 e = .met ↔ fulfilled check_c8036594617d_17 e :=
  met_iff check_c8036594617d_17 e
example : tests check_c8036594617d_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三十条（节选）　车辆、船只和飞行器通过桥涵，应当严格遵守限载、限高、限宽、限速的规定。
办理程度核对
-/
def check_8afb9d0ad596_30 : Rule := ⟨"车辆、船只和飞行器通过桥涵，", .quality, "严格", "遵守限载、限高、限宽、限速的规定"⟩
theorem rule_8afb9d0ad596_30 (e : Evidence) :
    review check_8afb9d0ad596_30 e = .met ↔ fulfilled check_8afb9d0ad596_30 e :=
  met_iff check_8afb9d0ad596_30 e
example : tests check_8afb9d0ad596_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三十七条（节选）　城市污水处理厂应当按照设计要求进行污水处理，
行动与明示依据核对
-/
def check_8afb9d0ad596_37 : Rule := ⟨"城市污水处理厂", .reference, "按照设计要求", "进行污水处理"⟩
theorem rule_8afb9d0ad596_37 (e : Evidence) :
    review check_8afb9d0ad596_37 e = .met ↔ fulfilled check_8afb9d0ad596_37 e :=
  met_iff check_8afb9d0ad596_37 e
example : tests check_8afb9d0ad596_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第四十三条（节选）　新建、改建城市道路项目应当按照规定设置城市功能照明设施。
行动与明示依据核对
-/
def check_8afb9d0ad596_43 : Rule := ⟨"新建、改建城市道路项目", .reference, "按照规定", "设置城市功能照明设施"⟩
theorem rule_8afb9d0ad596_43 (e : Evidence) :
    review check_8afb9d0ad596_43 e = .met ↔ fulfilled check_8afb9d0ad596_43 e :=
  met_iff check_8afb9d0ad596_43 e
example : tests check_8afb9d0ad596_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第三十八条（节选）　建设工程施工单位和中转场地、利用处置场所的经营单位应当按照规定使用视频监控、号牌识别、车货称重等技术检测监控设备，
行动与明示依据核对
-/
def check_e93747391600_38 : Rule := ⟨"建设工程施工单位和中转场地、利用处置场所的经营单位", .reference, "按照规定", "使用视频监控、号牌识别、车货称重等技术检测监控设备"⟩
theorem rule_e93747391600_38 (e : Evidence) :
    review check_e93747391600_38 e = .met ↔ fulfilled check_e93747391600_38 e :=
  met_iff check_e93747391600_38 e
example : tests check_e93747391600_38 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第八条（节选）　建设单位编制工程概算，应当根据工程特点、规模和技术要求确定建设工程安全防护、文明施工措施所需费用，
行动与明示依据核对
-/
def check_9068ab1e158f_8 : Rule := ⟨"建设单位编制工程概算，", .reference, "根据工程特点、规模和技术要求", "确定建设工程安全防护、文明施工措施所需费用"⟩
theorem rule_9068ab1e158f_8 (e : Evidence) :
    review check_9068ab1e158f_8 e = .met ↔ fulfilled check_9068ab1e158f_8 e :=
  met_iff check_9068ab1e158f_8 e
example : tests check_9068ab1e158f_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第十八条（节选）　大型户外广告设施应当按照许可的地点、具体位置、形式、规格、结构图、效果图等要求进行设置，
行动与明示依据核对
-/
def check_614877fca674_18 : Rule := ⟨"大型户外广告设施", .reference, "按照许可的地点、具体位置、形式、规格、结构图、效果图等要求", "进行设置"⟩
theorem rule_614877fca674_18 (e : Evidence) :
    review check_614877fca674_18 e = .met ↔ fulfilled check_614877fca674_18 e :=
  met_iff check_614877fca674_18 e
example : tests check_614877fca674_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第二十九条（节选）　区、县（市）人民政府应当优先将成片危险房屋改造纳入旧城区改建等城乡建设项目。
行动优先性核对
-/
def check_f55caa1537d5_29 : Rule := ⟨"区、县（市）人民政府", .priority, "优先", "将成片危险房屋改造纳入旧城区改建等城乡建设项目"⟩
theorem rule_f55caa1537d5_29 (e : Evidence) :
    review check_f55caa1537d5_29 e = .met ↔ fulfilled check_f55caa1537d5_29 e :=
  met_iff check_f55caa1537d5_29 e
example : tests check_f55caa1537d5_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二十一条（节选）　制定政府投资年度计划时应当优先保障续建项目的资金需求。
行动优先性核对
-/
def check_97a4c46834ed_21 : Rule := ⟨"制定政府投资年度计划时", .priority, "优先", "保障续建项目的资金需求"⟩
theorem rule_97a4c46834ed_21 (e : Evidence) :
    review check_97a4c46834ed_21 e = .met ↔ fulfilled check_97a4c46834ed_21 e :=
  met_iff check_97a4c46834ed_21 e
example : tests check_97a4c46834ed_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第四十二条（节选）　对政府投资项目审批和建设过程中违法行为的投诉和举报，市发展和改革部门和依法对政府投资项目负有监督管理职责的其他有关部门应当依法受理和调查处理。
行动合法性核对
-/
def check_97a4c46834ed_42 : Rule := ⟨"对政府投资项目审批和建设过程中违法行为的投诉和举报，市发展和改革部门和依法对政府投资项目负有监督管理职责的其他有关部门", .lawful, "依法", "受理和调查处理"⟩
theorem rule_97a4c46834ed_42 (e : Evidence) :
    review check_97a4c46834ed_42 e = .met ↔ fulfilled check_97a4c46834ed_42 e :=
  met_iff check_97a4c46834ed_42 e
example : tests check_97a4c46834ed_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第五条（节选）　公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_6f77528500ac_5 : Rule := ⟨"公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_6f77528500ac_5 (e : Evidence) :
    review check_6f77528500ac_5 e = .met ↔ fulfilled check_6f77528500ac_5 e :=
  met_iff check_6f77528500ac_5 e
example : tests check_6f77528500ac_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三十二条（节选）　报纸、广播、电视、网络等公共媒体应当积极宣传社会文明建设，
办理程度核对
-/
def check_6f77528500ac_32 : Rule := ⟨"报纸、广播、电视、网络等公共媒体", .quality, "积极", "宣传社会文明建设"⟩
theorem rule_6f77528500ac_32 (e : Evidence) :
    review check_6f77528500ac_32 e = .met ↔ fulfilled check_6f77528500ac_32 e :=
  met_iff check_6f77528500ac_32 e
example : tests check_6f77528500ac_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十四条（节选）　在高等级公路、城市道路上应当依法设置主要旅游区（点）、旅游车站（旅游集散中心）、旅游码头的指路标志，
行动合法性核对
-/
def check_03816d55ea45_24 : Rule := ⟨"在高等级公路、城市道路上", .lawful, "依法", "设置主要旅游区（点）、旅游车站（旅游集散中心）、旅游码头的指路标志"⟩
theorem rule_03816d55ea45_24 (e : Evidence) :
    review check_03816d55ea45_24 e = .met ↔ fulfilled check_03816d55ea45_24 e :=
  met_iff check_03816d55ea45_24 e
example : tests check_03816d55ea45_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第三十一条（节选）　市和区、县（市）人民政府应当依法组织编制和实施旅游发展规划和旅游专项规划。
行动合法性核对
-/
def check_03816d55ea45_31 : Rule := ⟨"市和区、县（市）人民政府", .lawful, "依法", "组织编制和实施旅游发展规划和旅游专项规划"⟩
theorem rule_03816d55ea45_31 (e : Evidence) :
    review check_03816d55ea45_31 e = .met ↔ fulfilled check_03816d55ea45_31 e :=
  met_iff check_03816d55ea45_31 e
example : tests check_03816d55ea45_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第十二条（节选）　编制城、镇修建性详细规划，应当按照新建民用建筑节能要求确定民用建筑的布局、形状、朝向、采光和自然通风，
行动与明示依据核对
-/
def check_847d4b1e5572_12 : Rule := ⟨"编制城、镇修建性详细规划，", .reference, "按照新建民用建筑节能要求", "确定民用建筑的布局、形状、朝向、采光和自然通风"⟩
theorem rule_847d4b1e5572_12 (e : Evidence) :
    review check_847d4b1e5572_12 e = .met ↔ fulfilled check_847d4b1e5572_12 e :=
  met_iff check_847d4b1e5572_12 e
example : tests check_847d4b1e5572_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第八条（节选）　市和区、县（市）人民政府应当合理安排与港口相配套的航道、铁路、公路、给排水、供电、通信等设施。
办理程度核对
-/
def check_c5fc6d525c75_8 : Rule := ⟨"市和区、县（市）人民政府", .quality, "合理", "安排与港口相配套的航道、铁路、公路、给排水、供电、通信等设施"⟩
theorem rule_c5fc6d525c75_8 (e : Evidence) :
    review check_c5fc6d525c75_8 e = .met ↔ fulfilled check_c5fc6d525c75_8 e :=
  met_iff check_c5fc6d525c75_8 e
example : tests check_c5fc6d525c75_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第十二条（节选）　发展和改革主管部门应当依法建立和完善终端销售价格与气源价格的联动机制，
行动合法性核对
-/
def check_3538b5e4481e_12 : Rule := ⟨"发展和改革主管部门", .lawful, "依法", "建立和完善终端销售价格与气源价格的联动机制"⟩
theorem rule_3538b5e4481e_12 (e : Evidence) :
    review check_3538b5e4481e_12 e = .met ↔ fulfilled check_3538b5e4481e_12 e :=
  met_iff check_3538b5e4481e_12 e
example : tests check_3538b5e4481e_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第五条（节选）　开展物业管理活动，应当依法保护业主、非业主使用人的隐私和个人信息。
行动合法性核对
-/
def check_2b7f3803d975_5 : Rule := ⟨"开展物业管理活动，", .lawful, "依法", "保护业主、非业主使用人的隐私和个人信息"⟩
theorem rule_2b7f3803d975_5 (e : Evidence) :
    review check_2b7f3803d975_5 e = .met ↔ fulfilled check_2b7f3803d975_5 e :=
  met_iff check_2b7f3803d975_5 e
example : tests check_2b7f3803d975_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十七条（节选）　市和区、县（市）人民政府应当按照生态化、低碳化、数智化等要求开展未来社区建设，
行动与明示依据核对
-/
def check_f0b4232fc984_57 : Rule := ⟨"市和区、县（市）人民政府", .reference, "按照生态化、低碳化、数智化等要求", "开展未来社区建设"⟩
theorem rule_f0b4232fc984_57 (e : Evidence) :
    review check_f0b4232fc984_57 e = .met ↔ fulfilled check_f0b4232fc984_57 e :=
  met_iff check_f0b4232fc984_57 e
example : tests check_f0b4232fc984_57 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第八十六条（节选）　市和区、县（市）人民政府应当全面实施河长制、林长制、田长制，
办理程度核对
-/
def check_f0b4232fc984_86 : Rule := ⟨"市和区、县（市）人民政府", .quality, "全面", "实施河长制、林长制、田长制"⟩
theorem rule_f0b4232fc984_86 (e : Evidence) :
    review check_f0b4232fc984_86 e = .met ↔ fulfilled check_f0b4232fc984_86 e :=
  met_iff check_f0b4232fc984_86 e
example : tests check_f0b4232fc984_86 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二十一条（节选）　各类商品的生产者和销售者应当严格执行国家、省和本市对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_29d522835563_21 : Rule := ⟨"各类商品的生产者和销售者", .quality, "严格", "执行国家、省和本市对限制产品过度包装的标准和要求"⟩
theorem rule_29d522835563_21 (e : Evidence) :
    review check_29d522835563_21 e = .met ↔ fulfilled check_29d522835563_21 e :=
  met_iff check_29d522835563_21 e
example : tests check_29d522835563_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第十五条（节选）　已建成生活污水、垃圾集中处理设施的区域，任何单位和个人排放、倾倒的生活污水、垃圾，应当按照规定实行集中处理，
行动与明示依据核对
-/
def check_12a0eb08ee46_15 : Rule := ⟨"已建成生活污水、垃圾集中处理设施的区域，任何单位和个人排放、倾倒的生活污水、垃圾，", .reference, "按照规定", "实行集中处理"⟩
theorem rule_12a0eb08ee46_15 (e : Evidence) :
    review check_12a0eb08ee46_15 e = .met ↔ fulfilled check_12a0eb08ee46_15 e :=
  met_iff check_12a0eb08ee46_15 e
example : tests check_12a0eb08ee46_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第二十七条（节选）　车站、轨道交通站、行人过街设施、机场、客运码头等公众聚集场所的电梯，电梯使用单位应当优先委托电梯制造单位实施维护保养，
行动优先性核对
-/
def check_def53be66664_27 : Rule := ⟨"车站、轨道交通站、行人过街设施、机场、客运码头等公众聚集场所的电梯，电梯使用单位", .priority, "优先", "委托电梯制造单位实施维护保养"⟩
theorem rule_def53be66664_27 (e : Evidence) :
    review check_def53be66664_27 e = .met ↔ fulfilled check_def53be66664_27 e :=
  met_iff check_def53be66664_27 e
example : tests check_def53be66664_27 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第十一条（节选）　本市各级人民政府及其部门、人民法院、人民检察院应当按照职责分工开展矛盾纠纷源头治理工作，
行动与明示依据核对
-/
def check_903ecd00d8eb_11 : Rule := ⟨"本市各级人民政府及其部门、人民法院、人民检察院", .reference, "按照职责分工", "开展矛盾纠纷源头治理工作"⟩
theorem rule_903ecd00d8eb_11 (e : Evidence) :
    review check_903ecd00d8eb_11 e = .met ↔ fulfilled check_903ecd00d8eb_11 e :=
  met_iff check_903ecd00d8eb_11 e
example : tests check_903ecd00d8eb_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十五条（节选）　市和区、县（市）人民政府应当充分发挥各级科协和各类科学技术社会团体在培养科学技术人员中的作用。
办理程度核对
-/
def check_36a13ff6c870_25 : Rule := ⟨"市和区、县（市）人民政府", .quality, "充分", "发挥各级科协和各类科学技术社会团体在培养科学技术人员中的作用"⟩
theorem rule_36a13ff6c870_25 (e : Evidence) :
    review check_36a13ff6c870_25 e = .met ↔ fulfilled check_36a13ff6c870_25 e :=
  met_iff check_36a13ff6c870_25 e
example : tests check_36a13ff6c870_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第十条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_5a09125f22fb_10 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_5a09125f22fb_10 (e : Evidence) :
    review check_5a09125f22fb_10 e = .met ↔ fulfilled check_5a09125f22fb_10 e :=
  met_iff check_5a09125f22fb_10 e
example : tests check_5a09125f22fb_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第十四条（节选）　千岛湖配水供水工程应当依法选用无污染、经久耐用，
行动合法性核对
-/
def check_85b8c9d86de7_14 : Rule := ⟨"千岛湖配水供水工程", .lawful, "依法", "选用无污染、经久耐用"⟩
theorem rule_85b8c9d86de7_14 (e : Evidence) :
    review check_85b8c9d86de7_14 e = .met ↔ fulfilled check_85b8c9d86de7_14 e :=
  met_iff check_85b8c9d86de7_14 e
example : tests check_85b8c9d86de7_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第三十二条（节选）　市人民政府、余杭区人民政府和良渚古城遗址保护管理机构应当充分发挥良渚论坛等平台在推动全球文明对话和中华文明展示中的引领示范作用，
办理程度核对
-/
def check_89cebb83f849_32 : Rule := ⟨"市人民政府、余杭区人民政府和良渚古城遗址保护管理机构", .quality, "充分", "发挥良渚论坛等平台在推动全球文明对话和中华文明展示中的引领示范作用"⟩
theorem rule_89cebb83f849_32 (e : Evidence) :
    review check_89cebb83f849_32 e = .met ↔ fulfilled check_89cebb83f849_32 e :=
  met_iff check_89cebb83f849_32 e
example : tests check_89cebb83f849_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第十五条（节选）　度假区管委会应当依法采取必要措施，
行动合法性核对
-/
def check_88206e577cde_15 : Rule := ⟨"度假区管委会", .lawful, "依法", "采取必要措施"⟩
theorem rule_88206e577cde_15 (e : Evidence) :
    review check_88206e577cde_15 e = .met ↔ fulfilled check_88206e577cde_15 e :=
  met_iff check_88206e577cde_15 e
example : tests check_88206e577cde_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第十五条（节选）　街道居民议事会成员应当积极参加专项议事活动，
办理程度核对
-/
def check_5cd558f4c739_15 : Rule := ⟨"街道居民议事会成员", .quality, "积极", "参加专项议事活动"⟩
theorem rule_5cd558f4c739_15 (e : Evidence) :
    review check_5cd558f4c739_15 e = .met ↔ fulfilled check_5cd558f4c739_15 e :=
  met_iff check_5cd558f4c739_15 e
example : tests check_5cd558f4c739_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十九条（节选）　市和区、县（市）人民政府应当逐步建立跨境电子商务产品售后服务和维权体系，
办理程度核对
-/
def check_1397956036ca_39 : Rule := ⟨"市和区、县（市）人民政府", .quality, "逐步", "建立跨境电子商务产品售后服务和维权体系"⟩
theorem rule_1397956036ca_39 (e : Evidence) :
    review check_1397956036ca_39 e = .met ↔ fulfilled check_1397956036ca_39 e :=
  met_iff check_1397956036ca_39 e
example : tests check_1397956036ca_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第六条（节选）　政府投资建设项目应当优先使用节能环保型和新能源、清洁能源非道路移动机械。
行动优先性核对
-/
def check_3e7d1a287ad5_6 : Rule := ⟨"政府投资建设项目", .priority, "优先", "使用节能环保型和新能源、清洁能源非道路移动机械"⟩
theorem rule_3e7d1a287ad5_6 (e : Evidence) :
    review check_3e7d1a287ad5_6 e = .met ↔ fulfilled check_3e7d1a287ad5_6 e :=
  met_iff check_3e7d1a287ad5_6 e
example : tests check_3e7d1a287ad5_6 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第十一条（节选）　乡镇人民政府、街道办事处、居民委员会（社区）、村民委员会以及企业事业单位的人民调解组织，应当依法履行调解职能，
行动合法性核对
-/
def check_2b9df8162897_11 : Rule := ⟨"乡镇人民政府、街道办事处、居民委员会（社区）、村民委员会以及企业事业单位的人民调解组织，", .lawful, "依法", "履行调解职能"⟩
theorem rule_2b9df8162897_11 (e : Evidence) :
    review check_2b9df8162897_11 e = .met ↔ fulfilled check_2b9df8162897_11 e :=
  met_iff check_2b9df8162897_11 e
example : tests check_2b9df8162897_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第十六条（节选）　人民法院审理涉及家庭暴力的离婚案件，对受害人依法请求损害赔偿的，应当依法予以支持。
行动合法性核对
-/
def check_2b9df8162897_16 : Rule := ⟨"人民法院审理涉及家庭暴力的离婚案件，对受害人依法请求损害赔偿的，", .lawful, "依法", "予以支持"⟩
theorem rule_2b9df8162897_16 (e : Evidence) :
    review check_2b9df8162897_16 e = .met ↔ fulfilled check_2b9df8162897_16 e :=
  met_iff check_2b9df8162897_16 e
example : tests check_2b9df8162897_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第十九条（节选）　风景区管委会应当积极开展西湖文化景观世界突出普遍价值的诠释、展示与传播工作，
办理程度核对
-/
def check_e0a9b96423fb_19 : Rule := ⟨"风景区管委会", .quality, "积极", "开展西湖文化景观世界突出普遍价值的诠释、展示与传播工作"⟩
theorem rule_e0a9b96423fb_19 (e : Evidence) :
    review check_e0a9b96423fb_19 e = .met ↔ fulfilled check_e0a9b96423fb_19 e :=
  met_iff check_e0a9b96423fb_19 e
example : tests check_e0a9b96423fb_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第二十八条（节选）　在风景区内依托风景名胜资源从事经营活动的单位和个人，应当依法缴纳风景区维护管理费。
行动合法性核对
-/
def check_c7039608f55f_28 : Rule := ⟨"在风景区内依托风景名胜资源从事经营活动的单位和个人，", .lawful, "依法", "缴纳风景区维护管理费"⟩
theorem rule_c7039608f55f_28 (e : Evidence) :
    review check_c7039608f55f_28 e = .met ↔ fulfilled check_c7039608f55f_28 e :=
  met_iff check_c7039608f55f_28 e
example : tests check_c7039608f55f_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十条（节选）　风景区管委会应当科学管理风景名胜资源，
办理程度核对
-/
def check_c7039608f55f_40 : Rule := ⟨"风景区管委会", .quality, "科学", "管理风景名胜资源"⟩
theorem rule_c7039608f55f_40 (e : Evidence) :
    review check_c7039608f55f_40 e = .met ↔ fulfilled check_c7039608f55f_40 e :=
  met_iff check_c7039608f55f_40 e
example : tests check_c7039608f55f_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十一条（节选）　风景区管委会应当科学确定各景区、景点的环境容量、游览接待容量和游览线路，
办理程度核对
-/
def check_c7039608f55f_41 : Rule := ⟨"风景区管委会", .quality, "科学", "确定各景区、景点的环境容量、游览接待容量和游览线路"⟩
theorem rule_c7039608f55f_41 (e : Evidence) :
    review check_c7039608f55f_41 e = .met ↔ fulfilled check_c7039608f55f_41 e :=
  met_iff check_c7039608f55f_41 e
example : tests check_c7039608f55f_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
