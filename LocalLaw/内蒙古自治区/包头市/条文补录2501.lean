import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十七条（节选）　市人民代表大会有关专门委员会、法制委员会应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_3cb1c0258161_17 : Rule := ⟨"市人民代表大会有关专门委员会、法制委员会", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_3cb1c0258161_17 (e : Evidence) :
    review check_3cb1c0258161_17 e = .met ↔ fulfilled check_3cb1c0258161_17 e :=
  met_iff check_3cb1c0258161_17 e
example : tests check_3cb1c0258161_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十九条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_d46332588422_29 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_d46332588422_29 (e : Evidence) :
    review check_d46332588422_29 e = .met ↔ fulfilled check_d46332588422_29 e :=
  met_iff check_d46332588422_29 e
example : tests check_d46332588422_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第八条（节选）　市、旗县区人民政府及其有关部门应当全面执行国家市场准入负面清单制度。
办理程度核对
-/
def check_bdab6769688f_8 : Rule := ⟨"市、旗县区人民政府及其有关部门", .quality, "全面", "执行国家市场准入负面清单制度"⟩
theorem rule_bdab6769688f_8 (e : Evidence) :
    review check_bdab6769688f_8 e = .met ↔ fulfilled check_bdab6769688f_8 e :=
  met_iff check_bdab6769688f_8 e
example : tests check_bdab6769688f_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十一条（节选）　市、旗县区人民政府及其有关部门应当按照职能职责提供人才引进、落户、交流、评价、培训、择业指导、教育咨询等便利化专业服务，
行动与明示依据核对
-/
def check_bdab6769688f_11 : Rule := ⟨"市、旗县区人民政府及其有关部门", .reference, "按照职能职责", "提供人才引进、落户、交流、评价、培训、择业指导、教育咨询等便利化专业服务"⟩
theorem rule_bdab6769688f_11 (e : Evidence) :
    review check_bdab6769688f_11 e = .met ↔ fulfilled check_bdab6769688f_11 e :=
  met_iff check_bdab6769688f_11 e
example : tests check_bdab6769688f_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第三十四条（节选）　行政审批中介服务机构应当依法提供服务，
行动合法性核对
-/
def check_bdab6769688f_34 : Rule := ⟨"行政审批中介服务机构", .lawful, "依法", "提供服务"⟩
theorem rule_bdab6769688f_34 (e : Evidence) :
    review check_bdab6769688f_34 e = .met ↔ fulfilled check_bdab6769688f_34 e :=
  met_iff check_bdab6769688f_34 e
example : tests check_bdab6769688f_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第三十七条（节选）　建立政企沟通机制，应当充分尊重市场主体意愿，
办理程度核对
-/
def check_bdab6769688f_37 : Rule := ⟨"建立政企沟通机制，", .quality, "充分", "尊重市场主体意愿"⟩
theorem rule_bdab6769688f_37 (e : Evidence) :
    review check_bdab6769688f_37 e = .met ↔ fulfilled check_bdab6769688f_37 e :=
  met_iff check_bdab6769688f_37 e
example : tests check_bdab6769688f_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第十一条（节选）　新建建筑、既有建筑供热设施改造的施工单位应当依法承担供热系统的保修责任。
行动合法性核对
-/
def check_62d4cfe243e5_11 : Rule := ⟨"新建建筑、既有建筑供热设施改造的施工单位", .lawful, "依法", "承担供热系统的保修责任"⟩
theorem rule_62d4cfe243e5_11 (e : Evidence) :
    review check_62d4cfe243e5_11 e = .met ↔ fulfilled check_62d4cfe243e5_11 e :=
  met_iff check_62d4cfe243e5_11 e
example : tests check_62d4cfe243e5_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第十五条（节选）　工业生产、城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等，应当优先使用再生水。
行动优先性核对
-/
def check_17accc1d7e15_15 : Rule := ⟨"工业生产、城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等，", .priority, "优先", "使用再生水"⟩
theorem rule_17accc1d7e15_15 (e : Evidence) :
    review check_17accc1d7e15_15 e = .met ↔ fulfilled check_17accc1d7e15_15 e :=
  met_iff check_17accc1d7e15_15 e
example : tests check_17accc1d7e15_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十四条（节选）　进入湿地保护区内的单位和人员，必须严格遵守湿地保护区的各项管理制度，
办理程度核对
-/
def check_f60b14a063bb_14 : Rule := ⟨"进入湿地保护区内的单位和人员，", .quality, "严格", "遵守湿地保护区的各项管理制度"⟩
theorem rule_f60b14a063bb_14 (e : Evidence) :
    review check_f60b14a063bb_14 e = .met ↔ fulfilled check_f60b14a063bb_14 e :=
  met_iff check_f60b14a063bb_14 e
example : tests check_f60b14a063bb_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第四十九条（节选）　市、旗县区人民政府城市更新主管部门应当严格审查项目实施方案，
办理程度核对
-/
def check_ece0151f5db6_49 : Rule := ⟨"市、旗县区人民政府城市更新主管部门", .quality, "严格", "审查项目实施方案"⟩
theorem rule_ece0151f5db6_49 (e : Evidence) :
    review check_ece0151f5db6_49 e = .met ↔ fulfilled check_ece0151f5db6_49 e :=
  met_iff check_ece0151f5db6_49 e
example : tests check_ece0151f5db6_49 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第五条（节选）　市、区人民政府应当科学组织城市绿化，
办理程度核对
-/
def check_fb6ea4ccd338_5 : Rule := ⟨"市、区人民政府", .quality, "科学", "组织城市绿化"⟩
theorem rule_fb6ea4ccd338_5 (e : Evidence) :
    review check_fb6ea4ccd338_5 e = .met ↔ fulfilled check_fb6ea4ccd338_5 e :=
  met_iff check_fb6ea4ccd338_5 e
example : tests check_fb6ea4ccd338_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第六十一条（节选）　城市照明设施的启闭应当逐步纳入数字化信息管理系统。
办理程度核对
-/
def check_2adbdcce9b70_61 : Rule := ⟨"城市照明设施的启闭", .quality, "逐步", "纳入数字化信息管理系统"⟩
theorem rule_2adbdcce9b70_61 (e : Evidence) :
    review check_2adbdcce9b70_61 e = .met ↔ fulfilled check_2adbdcce9b70_61 e :=
  met_iff check_2adbdcce9b70_61 e
example : tests check_2adbdcce9b70_61 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三十六条（节选）　报刊、广播、电视、网络媒体、社会媒介应当积极开展志愿服务公益宣传，
办理程度核对
-/
def check_194f17f0e88d_36 : Rule := ⟨"报刊、广播、电视、网络媒体、社会媒介", .quality, "积极", "开展志愿服务公益宣传"⟩
theorem rule_194f17f0e88d_36 (e : Evidence) :
    review check_194f17f0e88d_36 e = .met ↔ fulfilled check_194f17f0e88d_36 e :=
  met_iff check_194f17f0e88d_36 e
example : tests check_194f17f0e88d_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第十一条（节选）　市和旗县区应当逐步设立残疾人康复中心，
办理程度核对
-/
def check_b020486b7c59_11 : Rule := ⟨"市和旗县区", .quality, "逐步", "设立残疾人康复中心"⟩
theorem rule_b020486b7c59_11 (e : Evidence) :
    review check_b020486b7c59_11 e = .met ↔ fulfilled check_b020486b7c59_11 e :=
  met_iff check_b020486b7c59_11 e
example : tests check_b020486b7c59_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第二十七条（节选）　市和旗县区人民政府应当逐步推进已建成设施的改造，
办理程度核对
-/
def check_b020486b7c59_27 : Rule := ⟨"市和旗县区人民政府", .quality, "逐步", "推进已建成设施的改造"⟩
theorem rule_b020486b7c59_27 (e : Evidence) :
    review check_b020486b7c59_27 e = .met ↔ fulfilled check_b020486b7c59_27 e :=
  met_iff check_b020486b7c59_27 e
example : tests check_b020486b7c59_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第九条（节选）　在非超采区取用地下水，应当优先满足居民生活用水。
行动优先性核对
-/
def check_58721e56d333_9 : Rule := ⟨"在非超采区取用地下水，", .priority, "优先", "满足居民生活用水"⟩
theorem rule_58721e56d333_9 (e : Evidence) :
    review check_58721e56d333_9 e = .met ↔ fulfilled check_58721e56d333_9 e :=
  met_iff check_58721e56d333_9 e
example : tests check_58721e56d333_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第十三条（节选）　修改湿地保护规划，应当按照规划编制程序履行相关手续。
行动与明示依据核对
-/
def check_3a11f916d54c_13 : Rule := ⟨"修改湿地保护规划，", .reference, "按照规划编制程序", "履行相关手续"⟩
theorem rule_3a11f916d54c_13 (e : Evidence) :
    review check_3a11f916d54c_13 e = .met ↔ fulfilled check_3a11f916d54c_13 e :=
  met_iff check_3a11f916d54c_13 e
example : tests check_3a11f916d54c_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第十九条（节选）　因湿地保护退耕、退牧、搬迁等使湿地资源所有者、使用者合法权益遭受损失的，旗县区人民政府应当依法给予补偿，
行动合法性核对
-/
def check_3a11f916d54c_19 : Rule := ⟨"因湿地保护退耕、退牧、搬迁等使湿地资源所有者、使用者合法权益遭受损失的，旗县区人民政府", .lawful, "依法", "给予补偿"⟩
theorem rule_3a11f916d54c_19 (e : Evidence) :
    review check_3a11f916d54c_19 e = .met ↔ fulfilled check_3a11f916d54c_19 e :=
  met_iff check_3a11f916d54c_19 e
example : tests check_3a11f916d54c_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第十一条（节选）　卫生健康、生态环境、体育、气象、地震、文化旅游广电等部门应当充分利用其资源和设施，
办理程度核对
-/
def check_db1eac3e8e24_11 : Rule := ⟨"卫生健康、生态环境、体育、气象、地震、文化旅游广电等部门", .quality, "充分", "利用其资源和设施"⟩
theorem rule_db1eac3e8e24_11 (e : Evidence) :
    review check_db1eac3e8e24_11 e = .met ↔ fulfilled check_db1eac3e8e24_11 e :=
  met_iff check_db1eac3e8e24_11 e
example : tests check_db1eac3e8e24_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第十六条（节选）　用人单位应当按照国家有关规定保障赡养人探亲休假的权利。
行动与明示依据核对
-/
def check_a54a85d9a01c_16 : Rule := ⟨"用人单位", .reference, "按照国家有关规定", "保障赡养人探亲休假的权利"⟩
theorem rule_a54a85d9a01c_16 (e : Evidence) :
    review check_a54a85d9a01c_16 e = .met ↔ fulfilled check_a54a85d9a01c_16 e :=
  met_iff check_a54a85d9a01c_16 e
example : tests check_a54a85d9a01c_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第二十九条（节选）　政府投资兴办的养老机构，应当优先保障经济困难的鳏寡孤独、失能、半失能、高龄等老年人的服务需求。
行动优先性核对
-/
def check_a54a85d9a01c_29 : Rule := ⟨"政府投资兴办的养老机构，", .priority, "优先", "保障经济困难的鳏寡孤独、失能、半失能、高龄等老年人的服务需求"⟩
theorem rule_a54a85d9a01c_29 (e : Evidence) :
    review check_a54a85d9a01c_29 e = .met ↔ fulfilled check_a54a85d9a01c_29 e :=
  met_iff check_a54a85d9a01c_29 e
example : tests check_a54a85d9a01c_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第七条（节选）　苏木乡镇人民政府、街道办事处应当依法做好本辖区内的饮用水水源保护工作。
行动合法性核对
-/
def check_bf934df222ff_7 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .lawful, "依法", "做好本辖区内的饮用水水源保护工作"⟩
theorem rule_bf934df222ff_7 (e : Evidence) :
    review check_bf934df222ff_7 e = .met ↔ fulfilled check_bf934df222ff_7 e :=
  met_iff check_bf934df222ff_7 e
example : tests check_bf934df222ff_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十二条（节选）　市人民政府生态环境、水行政、卫生健康等有关部门应当严格执行饮用水水源水质监测的国家技术规范和标准，
办理程度核对
-/
def check_bf934df222ff_22 : Rule := ⟨"市人民政府生态环境、水行政、卫生健康等有关部门", .quality, "严格", "执行饮用水水源水质监测的国家技术规范和标准"⟩
theorem rule_bf934df222ff_22 (e : Evidence) :
    review check_bf934df222ff_22 e = .met ↔ fulfilled check_bf934df222ff_22 e :=
  met_iff check_bf934df222ff_22 e
example : tests check_bf934df222ff_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
