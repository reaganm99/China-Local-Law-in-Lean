import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第九条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_6d9f1df4566d_9 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_6d9f1df4566d_9 (e : Evidence) :
    review check_6d9f1df4566d_9 e = .met ↔ fulfilled check_6d9f1df4566d_9 e :=
  met_iff check_6d9f1df4566d_9 e
example : tests check_6d9f1df4566d_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第六条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_c55ad1cb84af_6 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_c55ad1cb84af_6 (e : Evidence) :
    review check_c55ad1cb84af_6 e = .met ↔ fulfilled check_c55ad1cb84af_6 e :=
  met_iff check_c55ad1cb84af_6 e
example : tests check_c55ad1cb84af_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第三十四条（节选）　物业服务收费应当根据物业实际情况和市场行情、物业服务内容和服务标准进行调整。
行动与明示依据核对
-/
def check_09efb66b2d87_34 : Rule := ⟨"物业服务收费", .reference, "根据物业实际情况和市场行情、物业服务内容和服务标准", "进行调整"⟩
theorem rule_09efb66b2d87_34 (e : Evidence) :
    review check_09efb66b2d87_34 e = .met ↔ fulfilled check_09efb66b2d87_34 e :=
  met_iff check_09efb66b2d87_34 e
example : tests check_09efb66b2d87_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第三十五条（节选）　物业服务人应当按照物业服务合同约定的服务内容和标准制定物业服务方案，
行动与明示依据核对
-/
def check_09efb66b2d87_35 : Rule := ⟨"物业服务人", .reference, "按照物业服务合同约定的服务内容和标准", "制定物业服务方案"⟩
theorem rule_09efb66b2d87_35 (e : Evidence) :
    review check_09efb66b2d87_35 e = .met ↔ fulfilled check_09efb66b2d87_35 e :=
  met_iff check_09efb66b2d87_35 e
example : tests check_09efb66b2d87_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第十六条（节选）　各级绿化委员会及各单位应当积极开展义务植树宣传教育工作，
办理程度核对
-/
def check_8b889ea7ac66_16 : Rule := ⟨"各级绿化委员会及各单位", .quality, "积极", "开展义务植树宣传教育工作"⟩
theorem rule_8b889ea7ac66_16 (e : Evidence) :
    review check_8b889ea7ac66_16 e = .met ↔ fulfilled check_8b889ea7ac66_16 e :=
  met_iff check_8b889ea7ac66_16 e
example : tests check_8b889ea7ac66_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第十五条（节选）　博物馆应当依法建立健全法人治理结构。
行动合法性核对
-/
def check_088866b86a31_15 : Rule := ⟨"博物馆", .lawful, "依法", "建立健全法人治理结构"⟩
theorem rule_088866b86a31_15 (e : Evidence) :
    review check_088866b86a31_15 e = .met ↔ fulfilled check_088866b86a31_15 e :=
  met_iff check_088866b86a31_15 e
example : tests check_088866b86a31_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十六条（节选）　博物馆应当依法建立志愿服务机制，
行动合法性核对
-/
def check_088866b86a31_26 : Rule := ⟨"博物馆", .lawful, "依法", "建立志愿服务机制"⟩
theorem rule_088866b86a31_26 (e : Evidence) :
    review check_088866b86a31_26 e = .met ↔ fulfilled check_088866b86a31_26 e :=
  met_iff check_088866b86a31_26 e
example : tests check_088866b86a31_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第五条（节选）　市、旗县区人民政府开展古树名木保护管理工作所需经费，应当按照财政事权和支出责任划分原则列入本级预算。
行动与明示依据核对
-/
def check_0f193815e908_5 : Rule := ⟨"市、旗县区人民政府开展古树名木保护管理工作所需经费，", .reference, "按照财政事权和支出责任划分原则", "列入本级预算"⟩
theorem rule_0f193815e908_5 (e : Evidence) :
    review check_0f193815e908_5 e = .met ↔ fulfilled check_0f193815e908_5 e :=
  met_iff check_0f193815e908_5 e
example : tests check_0f193815e908_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第二十三条（节选）　中心城区建设，应当按照优化城市功能结构、增加公共绿地、广场和停车场、改善人居环境、保护城市传统风貌、提升城市形象的要求进行统一规划，
行动与明示依据核对
-/
def check_24cb41f81f3e_23 : Rule := ⟨"中心城区建设，", .reference, "按照优化城市功能结构、增加公共绿地、广场和停车场、改善人居环境、保护城市传统风貌、提升城市形象的要求", "进行统一规划"⟩
theorem rule_24cb41f81f3e_23 (e : Evidence) :
    review check_24cb41f81f3e_23 e = .met ↔ fulfilled check_24cb41f81f3e_23 e :=
  met_iff check_24cb41f81f3e_23 e
example : tests check_24cb41f81f3e_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第十二条（节选）　居民住宅供水设施，应当按照一户一表、水表出户、计量到户的要求进行设计和建设。
行动与明示依据核对
-/
def check_b3d531296679_12 : Rule := ⟨"居民住宅供水设施，", .reference, "按照一户一表、水表出户、计量到户的要求", "进行设计和建设"⟩
theorem rule_b3d531296679_12 (e : Evidence) :
    review check_b3d531296679_12 e = .met ↔ fulfilled check_b3d531296679_12 e :=
  met_iff check_b3d531296679_12 e
example : tests check_b3d531296679_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第三十七条（节选）　取用地表水和地下水的单位、个人，应当依法缴纳水资源税。
行动合法性核对
-/
def check_b3d531296679_37 : Rule := ⟨"取用地表水和地下水的单位、个人，", .lawful, "依法", "缴纳水资源税"⟩
theorem rule_b3d531296679_37 (e : Evidence) :
    review check_b3d531296679_37 e = .met ↔ fulfilled check_b3d531296679_37 e :=
  met_iff check_b3d531296679_37 e
example : tests check_b3d531296679_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十二条（节选）　城市供热逐步实现智能化管理，稳步推行按用热量计量收费制度，既有建筑应当逐步实施建筑节能和系统节能改造，
办理程度核对
-/
def check_56ef24c27cfe_12 : Rule := ⟨"城市供热逐步实现智能化管理，稳步推行按用热量计量收费制度，既有建筑", .quality, "逐步", "实施建筑节能和系统节能改造"⟩
theorem rule_56ef24c27cfe_12 (e : Evidence) :
    review check_56ef24c27cfe_12 e = .met ↔ fulfilled check_56ef24c27cfe_12 e :=
  met_iff check_56ef24c27cfe_12 e
example : tests check_56ef24c27cfe_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十一条（节选）　在城市规划区内使用自来水、自备井的单位和个人，以及建设施工临时排水的，应当按国家、自治区及本市有关规定缴纳污水处理费。
行动与明示依据核对
-/
def check_8b736f9ce5ff_21 : Rule := ⟨"在城市规划区内使用自来水、自备井的单位和个人，以及建设施工临时排水的，", .reference, "按国家、自治区及本市有关规定", "缴纳污水处理费"⟩
theorem rule_8b736f9ce5ff_21 (e : Evidence) :
    review check_8b736f9ce5ff_21 e = .met ↔ fulfilled check_8b736f9ce5ff_21 e :=
  met_iff check_8b736f9ce5ff_21 e
example : tests check_8b736f9ce5ff_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第十六条（节选）　市、旗县区人民政府和开发区管理机构应当科学制定、实施规划，
办理程度核对
-/
def check_27e40f54ab2c_16 : Rule := ⟨"市、旗县区人民政府和开发区管理机构", .quality, "科学", "制定、实施规划"⟩
theorem rule_27e40f54ab2c_16 (e : Evidence) :
    review check_27e40f54ab2c_16 e = .met ↔ fulfilled check_27e40f54ab2c_16 e :=
  met_iff check_27e40f54ab2c_16 e
example : tests check_27e40f54ab2c_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第十九条（节选）　土默特左旗、新城区、回民区、赛罕区人民政府应当依法做好大青山前坡生态保护区域内山体滑坡、泥石流等地质灾害防治工作，
行动合法性核对
-/
def check_ccca55c5d98f_19 : Rule := ⟨"土默特左旗、新城区、回民区、赛罕区人民政府", .lawful, "依法", "做好大青山前坡生态保护区域内山体滑坡、泥石流等地质灾害防治工作"⟩
theorem rule_ccca55c5d98f_19 (e : Evidence) :
    review check_ccca55c5d98f_19 e = .met ↔ fulfilled check_ccca55c5d98f_19 e :=
  met_iff check_ccca55c5d98f_19 e
example : tests check_ccca55c5d98f_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第二十六条（节选）　大黑河郊野公园生态保护区域内的经营者应当按照规定履行环境卫生责任，
行动与明示依据核对
-/
def check_e2fa5d33bf04_26 : Rule := ⟨"大黑河郊野公园生态保护区域内的经营者", .reference, "按照规定", "履行环境卫生责任"⟩
theorem rule_e2fa5d33bf04_26 (e : Evidence) :
    review check_e2fa5d33bf04_26 e = .met ↔ fulfilled check_e2fa5d33bf04_26 e :=
  met_iff check_e2fa5d33bf04_26 e
example : tests check_e2fa5d33bf04_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十九条（节选）　投标人应当按照招标文件的要求编制投标文件，
行动与明示依据核对
-/
def check_ec59706402f5_19 : Rule := ⟨"投标人", .reference, "按照招标文件的要求", "编制投标文件"⟩
theorem rule_ec59706402f5_19 (e : Evidence) :
    review check_ec59706402f5_19 e = .met ↔ fulfilled check_ec59706402f5_19 e :=
  met_iff check_ec59706402f5_19 e
example : tests check_ec59706402f5_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当充分发挥网格化管理作用，
办理程度核对
-/
def check_31938b23826a_27 : Rule := ⟨"乡镇人民政府、街道办事处", .quality, "充分", "发挥网格化管理作用"⟩
theorem rule_31938b23826a_27 (e : Evidence) :
    review check_31938b23826a_27 e = .met ↔ fulfilled check_31938b23826a_27 e :=
  met_iff check_31938b23826a_27 e
example : tests check_31938b23826a_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第六条（节选）　企业事业单位、社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_693b3424b1c4_6 : Rule := ⟨"企业事业单位、社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_693b3424b1c4_6 (e : Evidence) :
    review check_693b3424b1c4_6 e = .met ↔ fulfilled check_693b3424b1c4_6 e :=
  met_iff check_693b3424b1c4_6 e
example : tests check_693b3424b1c4_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第十一条（节选）　村庄、集镇建设应当充分利用原有宅基地、空闲地和荒地，
办理程度核对
-/
def check_5da3b8f500b4_11 : Rule := ⟨"村庄、集镇建设", .quality, "充分", "利用原有宅基地、空闲地和荒地"⟩
theorem rule_5da3b8f500b4_11 (e : Evidence) :
    review check_5da3b8f500b4_11 e = .met ↔ fulfilled check_5da3b8f500b4_11 e :=
  met_iff check_5da3b8f500b4_11 e
example : tests check_5da3b8f500b4_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第二十三条（节选）　生产、销售殡葬用品以及提供殡葬服务的机构和个人应当依法办理市场主体登记。
行动合法性核对
-/
def check_8804e5c6d0ff_23 : Rule := ⟨"生产、销售殡葬用品以及提供殡葬服务的机构和个人", .lawful, "依法", "办理市场主体登记"⟩
theorem rule_8804e5c6d0ff_23 (e : Evidence) :
    review check_8804e5c6d0ff_23 e = .met ↔ fulfilled check_8804e5c6d0ff_23 e :=
  met_iff check_8804e5c6d0ff_23 e
example : tests check_8804e5c6d0ff_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第二十七条（节选）　殡葬服务机构应当严格执行法律、法规和有关政策，
办理程度核对
-/
def check_8804e5c6d0ff_27 : Rule := ⟨"殡葬服务机构", .quality, "严格", "执行法律、法规和有关政策"⟩
theorem rule_8804e5c6d0ff_27 (e : Evidence) :
    review check_8804e5c6d0ff_27 e = .met ↔ fulfilled check_8804e5c6d0ff_27 e :=
  met_iff check_8804e5c6d0ff_27 e
example : tests check_8804e5c6d0ff_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第四十四条（节选）　城市管理、市场监督管理等部门应当严格规范公墓广告，
办理程度核对
-/
def check_8804e5c6d0ff_44 : Rule := ⟨"城市管理、市场监督管理等部门", .quality, "严格", "规范公墓广告"⟩
theorem rule_8804e5c6d0ff_44 (e : Evidence) :
    review check_8804e5c6d0ff_44 e = .met ↔ fulfilled check_8804e5c6d0ff_44 e :=
  met_iff check_8804e5c6d0ff_44 e
example : tests check_8804e5c6d0ff_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第十二条（节选）　水资源配置利用应当优先使用非常规水、合理利用地表水、严格控制开采地下水。
行动优先性核对
-/
def check_254c8a2a0995_12 : Rule := ⟨"水资源配置利用", .priority, "优先", "使用非常规水、合理利用地表水、严格控制开采地下水"⟩
theorem rule_254c8a2a0995_12 (e : Evidence) :
    review check_254c8a2a0995_12 e = .met ↔ fulfilled check_254c8a2a0995_12 e :=
  met_iff check_254c8a2a0995_12 e
example : tests check_254c8a2a0995_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第十七条（节选）　造成污染和破坏的，应当限期采取补救措施，
行动时效性核对
-/
def check_254c8a2a0995_17 : Rule := ⟨"造成污染和破坏的，", .timing, "限期", "采取补救措施"⟩
theorem rule_254c8a2a0995_17 (e : Evidence) :
    review check_254c8a2a0995_17 e = .met ↔ fulfilled check_254c8a2a0995_17 e :=
  met_iff check_254c8a2a0995_17 e
example : tests check_254c8a2a0995_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第二十九条（节选）　园林绿化应当优先使用符合标准要求的再生水，
行动优先性核对
-/
def check_254c8a2a0995_29 : Rule := ⟨"园林绿化", .priority, "优先", "使用符合标准要求的再生水"⟩
theorem rule_254c8a2a0995_29 (e : Evidence) :
    review check_254c8a2a0995_29 e = .met ↔ fulfilled check_254c8a2a0995_29 e :=
  met_iff check_254c8a2a0995_29 e
example : tests check_254c8a2a0995_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十五条（节选）　非居民用水人应当根据用水计划制定节水目标和节水措施，
行动与明示依据核对
-/
def check_f1a076bad943_15 : Rule := ⟨"非居民用水人", .reference, "根据用水计划", "制定节水目标和节水措施"⟩
theorem rule_f1a076bad943_15 (e : Evidence) :
    review check_f1a076bad943_15 e = .met ↔ fulfilled check_f1a076bad943_15 e :=
  met_iff check_f1a076bad943_15 e
example : tests check_f1a076bad943_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第十五条（节选）　街道办事处应当积极推进审批服务便民化。
办理程度核对
-/
def check_f0d140b1bfe4_15 : Rule := ⟨"街道办事处", .quality, "积极", "推进审批服务便民化"⟩
theorem rule_f0d140b1bfe4_15 (e : Evidence) :
    review check_f0d140b1bfe4_15 e = .met ↔ fulfilled check_f0d140b1bfe4_15 e :=
  met_iff check_f0d140b1bfe4_15 e
example : tests check_f0d140b1bfe4_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第五条（节选）　长城所在地旗县区人民政府应当根据属地管理原则承担长城保护主体责任，
行动与明示依据核对
-/
def check_c3a324e72b22_5 : Rule := ⟨"长城所在地旗县区人民政府", .reference, "根据属地管理原则", "承担长城保护主体责任"⟩
theorem rule_c3a324e72b22_5 (e : Evidence) :
    review check_c3a324e72b22_5 e = .met ↔ fulfilled check_c3a324e72b22_5 e :=
  met_iff check_c3a324e72b22_5 e
example : tests check_c3a324e72b22_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十二条（节选）　开发区的规划建设应当严格遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等环境保护规定，
办理程度核对
-/
def check_0cf026b22bab_22 : Rule := ⟨"开发区的规划建设", .quality, "严格", "遵守生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等环境保护规定"⟩
theorem rule_0cf026b22bab_22 (e : Evidence) :
    review check_0cf026b22bab_22 e = .met ↔ fulfilled check_0cf026b22bab_22 e :=
  met_iff check_0cf026b22bab_22 e
example : tests check_0cf026b22bab_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
