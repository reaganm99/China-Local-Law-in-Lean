import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第五十四条（节选）　县级以上人民政府应当科学统筹城乡学校布局，
办理程度核对
-/
def check_3d4c7a530326_54 : Rule := ⟨"县级以上人民政府", .quality, "科学", "统筹城乡学校布局"⟩
theorem rule_3d4c7a530326_54 (e : Evidence) :
    review check_3d4c7a530326_54 e = .met ↔ fulfilled check_3d4c7a530326_54 e :=
  met_iff check_3d4c7a530326_54 e
example : tests check_3d4c7a530326_54 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第六十一条（节选）　县级以上人民政府应当优先保障用于乡村振兴的财政投入，
行动优先性核对
-/
def check_3d4c7a530326_61 : Rule := ⟨"县级以上人民政府", .priority, "优先", "保障用于乡村振兴的财政投入"⟩
theorem rule_3d4c7a530326_61 (e : Evidence) :
    review check_3d4c7a530326_61 e = .met ↔ fulfilled check_3d4c7a530326_61 e :=
  met_iff check_3d4c7a530326_61 e
example : tests check_3d4c7a530326_61 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十八条（节选）　勘察单位应当按照工程建设强制性标准进行工程地质勘察、测量和水文调查，
行动与明示依据核对
-/
def check_847767d81c15_18 : Rule := ⟨"勘察单位", .reference, "按照工程建设强制性标准", "进行工程地质勘察、测量和水文调查"⟩
theorem rule_847767d81c15_18 (e : Evidence) :
    review check_847767d81c15_18 e = .met ↔ fulfilled check_847767d81c15_18 e :=
  met_iff check_847767d81c15_18 e
example : tests check_847767d81c15_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第十九条（节选）　参加专门委员会的常务委员会组成人员，应当积极参加专门委员会的工作，
办理程度核对
-/
def check_b80d1f16d747_19 : Rule := ⟨"参加专门委员会的常务委员会组成人员，", .quality, "积极", "参加专门委员会的工作"⟩
theorem rule_b80d1f16d747_19 (e : Evidence) :
    review check_b80d1f16d747_19 e = .met ↔ fulfilled check_b80d1f16d747_19 e :=
  met_iff check_b80d1f16d747_19 e
example : tests check_b80d1f16d747_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_8e9648ee3ad4_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_8e9648ee3ad4_5 (e : Evidence) :
    review check_8e9648ee3ad4_5 e = .met ↔ fulfilled check_8e9648ee3ad4_5 e :=
  met_iff check_8e9648ee3ad4_5 e
example : tests check_8e9648ee3ad4_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十七条（节选）　省人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_98c09cfc92aa_27 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_98c09cfc92aa_27 (e : Evidence) :
    review check_98c09cfc92aa_27 e = .met ↔ fulfilled check_98c09cfc92aa_27 e :=
  met_iff check_98c09cfc92aa_27 e
example : tests check_98c09cfc92aa_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第十七条（节选）　人民调解工作室、个人调解工作室、人民调解小组开展人民调解工作，应当统一使用所属人民调解委员会印章。
办理程度核对
-/
def check_b073536c1d8f_17 : Rule := ⟨"人民调解工作室、个人调解工作室、人民调解小组开展人民调解工作，", .quality, "统一", "使用所属人民调解委员会印章"⟩
theorem rule_b073536c1d8f_17 (e : Evidence) :
    review check_b073536c1d8f_17 e = .met ↔ fulfilled check_b073536c1d8f_17 e :=
  met_iff check_b073536c1d8f_17 e
example : tests check_b073536c1d8f_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第三十五条（节选）　政府投资应当按照科学决策、规范管理、注重绩效、公开透明的原则量力而行。
行动与明示依据核对
-/
def check_dfdc5c01499e_35 : Rule := ⟨"政府投资", .reference, "按照科学决策、规范", "管理、注重绩效、公开透明的原则量力而行"⟩
theorem rule_dfdc5c01499e_35 (e : Evidence) :
    review check_dfdc5c01499e_35 e = .met ↔ fulfilled check_dfdc5c01499e_35 e :=
  met_iff check_dfdc5c01499e_35 e
example : tests check_dfdc5c01499e_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第四十六条（节选）　特殊工程和交通、水利、能源等领域重大工程以外的工程建设项目，住房城乡建设、发展改革、自然资源等有关部门应当按照国家有关规定优化工程建设项目审批流程，
行动与明示依据核对
-/
def check_dfdc5c01499e_46 : Rule := ⟨"特殊工程和交通、水利、能源等领域重大工程以外的工程建设项目，住房城乡建设、发展改革、自然资源等有关部门", .reference, "按照国家有关规定", "优化工程建设项目审批流程"⟩
theorem rule_dfdc5c01499e_46 (e : Evidence) :
    review check_dfdc5c01499e_46 e = .met ↔ fulfilled check_dfdc5c01499e_46 e :=
  met_iff check_dfdc5c01499e_46 e
example : tests check_dfdc5c01499e_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第十六条（节选）　信息基础设施建设应当充分利用公共设施产权人已有预埋管道，
办理程度核对
-/
def check_ab2b47c563df_16 : Rule := ⟨"信息基础设施建设", .quality, "充分", "利用公共设施产权人已有预埋管道"⟩
theorem rule_ab2b47c563df_16 (e : Evidence) :
    review check_ab2b47c563df_16 e = .met ↔ fulfilled check_ab2b47c563df_16 e :=
  met_iff check_ab2b47c563df_16 e
example : tests check_ab2b47c563df_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第二十二条（节选）　新建、改建、扩建数据中心、智能计算中心、超算中心等信息基础设施，应当按照规定实施绿色施工，
行动与明示依据核对
-/
def check_ab2b47c563df_22 : Rule := ⟨"新建、改建、扩建数据中心、智能计算中心、超算中心等信息基础设施，", .reference, "按照规定", "实施绿色施工"⟩
theorem rule_ab2b47c563df_22 (e : Evidence) :
    review check_ab2b47c563df_22 e = .met ↔ fulfilled check_ab2b47c563df_22 e :=
  met_iff check_ab2b47c563df_22 e
example : tests check_ab2b47c563df_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第二十六条（节选）　公共图书馆、博物馆、文化馆、美术馆、科技馆、体育场馆等公益性文化单位应当充分利用大数据资源，
办理程度核对
-/
def check_9e8339ab0789_26 : Rule := ⟨"公共图书馆、博物馆、文化馆、美术馆、科技馆、体育场馆等公益性文化单位", .quality, "充分", "利用大数据资源"⟩
theorem rule_9e8339ab0789_26 (e : Evidence) :
    review check_9e8339ab0789_26 e = .met ↔ fulfilled check_9e8339ab0789_26 e :=
  met_iff check_9e8339ab0789_26 e
example : tests check_9e8339ab0789_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十七条（节选）　二级以上技术等级的农村公路（含中型以上桥梁、隧道工程）项目应当依法办理施工许可；
行动合法性核对
-/
def check_fe13ece2359a_47 : Rule := ⟨"二级以上技术等级的农村公路（含中型以上桥梁、隧道工程）项目", .lawful, "依法", "办理施工许可"⟩
theorem rule_fe13ece2359a_47 (e : Evidence) :
    review check_fe13ece2359a_47 e = .met ↔ fulfilled check_fe13ece2359a_47 e :=
  met_iff check_fe13ece2359a_47 e
example : tests check_fe13ece2359a_47 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五十七条（节选）　交通运输主管部门、公路管理机构应当依法履行职责，
行动合法性核对
-/
def check_fe13ece2359a_57 : Rule := ⟨"交通运输主管部门、公路管理机构", .lawful, "依法", "履行职责"⟩
theorem rule_fe13ece2359a_57 (e : Evidence) :
    review check_fe13ece2359a_57 e = .met ↔ fulfilled check_fe13ece2359a_57 e :=
  met_iff check_fe13ece2359a_57 e
example : tests check_fe13ece2359a_57 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十二条（节选）　乡、镇农业机械管理服务站应当逐步完善乡村农业机械社会化服务功能，
办理程度核对
-/
def check_ab3ae86e2ad9_12 : Rule := ⟨"乡、镇农业机械管理服务站", .quality, "逐步", "完善乡村农业机械社会化服务功能"⟩
theorem rule_ab3ae86e2ad9_12 (e : Evidence) :
    review check_ab3ae86e2ad9_12 e = .met ↔ fulfilled check_ab3ae86e2ad9_12 e :=
  met_iff check_ab3ae86e2ad9_12 e
example : tests check_ab3ae86e2ad9_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第三十三条（节选）　供水单位和用水户应当依法签订供用水合同，
行动合法性核对
-/
def check_3d1bfafba0a0_33 : Rule := ⟨"供水单位和用水户", .lawful, "依法", "签订供用水合同"⟩
theorem rule_3d1bfafba0a0_33 (e : Evidence) :
    review check_3d1bfafba0a0_33 e = .met ↔ fulfilled check_3d1bfafba0a0_33 e :=
  met_iff check_3d1bfafba0a0_33 e
example : tests check_3d1bfafba0a0_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第七条（节选）　捐赠人和受赠人应当依法履行捐赠协议。
行动合法性核对
-/
def check_003ff34e21d9_7 : Rule := ⟨"捐赠人和受赠人", .lawful, "依法", "履行捐赠协议"⟩
theorem rule_003ff34e21d9_7 (e : Evidence) :
    review check_003ff34e21d9_7 e = .met ↔ fulfilled check_003ff34e21d9_7 e :=
  met_iff check_003ff34e21d9_7 e
example : tests check_003ff34e21d9_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十五条（节选）　用人单位和华侨应当按照国家和省有关规定缴存、提取和使用住房公积金。
行动与明示依据核对
-/
def check_4e438a91b81e_15 : Rule := ⟨"用人单位和华侨", .reference, "按照国家和省有关规定", "缴存、提取和使用住房公积金"⟩
theorem rule_4e438a91b81e_15 (e : Evidence) :
    review check_4e438a91b81e_15 e = .met ↔ fulfilled check_4e438a91b81e_15 e :=
  met_iff check_4e438a91b81e_15 e
example : tests check_4e438a91b81e_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第四十三条（节选）　规范性文件备案审查工作结束后，有关备案审查资料应当按照要求归档保存。
行动与明示依据核对
-/
def check_934a29169caa_43 : Rule := ⟨"规范性文件备案审查工作结束后，有关备案审查资料", .reference, "按照要求", "归档保存"⟩
theorem rule_934a29169caa_43 (e : Evidence) :
    review check_934a29169caa_43 e = .met ↔ fulfilled check_934a29169caa_43 e :=
  met_iff check_934a29169caa_43 e
example : tests check_934a29169caa_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第十条（节选）　建设产生、贮存、利用、处置固体废物的项目，应当依法进行生态环境影响评价。
行动合法性核对
-/
def check_8be41f09ca4b_10 : Rule := ⟨"建设产生、贮存、利用、处置固体废物的项目，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_8be41f09ca4b_10 (e : Evidence) :
    review check_8be41f09ca4b_10 e = .met ↔ fulfilled check_8be41f09ca4b_10 e :=
  met_iff check_8be41f09ca4b_10 e
example : tests check_8be41f09ca4b_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第二十三条（节选）　依法接受捐赠的单位对捐赠的款物应当严格管理和使用。
办理程度核对
-/
def check_1cba9b5b6430_23 : Rule := ⟨"依法接受捐赠的单位对捐赠的款物", .quality, "严格", "管理和使用"⟩
theorem rule_1cba9b5b6430_23 (e : Evidence) :
    review check_1cba9b5b6430_23 e = .met ↔ fulfilled check_1cba9b5b6430_23 e :=
  met_iff check_1cba9b5b6430_23 e
example : tests check_1cba9b5b6430_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十五条（节选）　有关专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_3f94a88eb82f_55 : Rule := ⟨"有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_3f94a88eb82f_55 (e : Evidence) :
    review check_3f94a88eb82f_55 e = .met ↔ fulfilled check_3f94a88eb82f_55 e :=
  met_iff check_3f94a88eb82f_55 e
example : tests check_3f94a88eb82f_55 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第四条（节选）　城市和镇应当依法制定城市规划和镇规划。
行动合法性核对
-/
def check_92bb440979f4_4 : Rule := ⟨"城市和镇", .lawful, "依法", "制定城市规划和镇规划"⟩
theorem rule_92bb440979f4_4 (e : Evidence) :
    review check_92bb440979f4_4 e = .met ↔ fulfilled check_92bb440979f4_4 e :=
  met_iff check_92bb440979f4_4 e
example : tests check_92bb440979f4_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第三十六条（节选）　建设工程勘察单位、设计单位应当按照城乡规划和规划条件进行勘察、设计。
行动与明示依据核对
-/
def check_92bb440979f4_36 : Rule := ⟨"建设工程勘察单位、设计单位", .reference, "按照城乡规划和规划条件", "进行勘察、设计"⟩
theorem rule_92bb440979f4_36 (e : Evidence) :
    review check_92bb440979f4_36 e = .met ↔ fulfilled check_92bb440979f4_36 e :=
  met_iff check_92bb440979f4_36 e
example : tests check_92bb440979f4_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第四十七条（节选）　客运管理机构监督检查专用车辆，应当按照规定配置统一标志和示警灯。
行动与明示依据核对
-/
def check_92abd2f60118_47 : Rule := ⟨"客运管理机构监督检查专用车辆，", .reference, "按照规定", "配置统一标志和示警灯"⟩
theorem rule_92abd2f60118_47 (e : Evidence) :
    review check_92abd2f60118_47 e = .met ↔ fulfilled check_92abd2f60118_47 e :=
  met_iff check_92abd2f60118_47 e
example : tests check_92abd2f60118_47 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第四十三条（节选）　商品房买受人应当按照国家规定缴存专项维修资金。
行动与明示依据核对
-/
def check_ccc6e08697fc_43 : Rule := ⟨"商品房买受人", .reference, "按照国家规定", "缴存专项维修资金"⟩
theorem rule_ccc6e08697fc_43 (e : Evidence) :
    review check_ccc6e08697fc_43 e = .met ↔ fulfilled check_ccc6e08697fc_43 e :=
  met_iff check_ccc6e08697fc_43 e
example : tests check_ccc6e08697fc_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第二十七条（节选）　瓶装燃气用户应当规范使用气瓶。
办理程度核对
-/
def check_fd9490a6d090_27 : Rule := ⟨"瓶装燃气用户", .quality, "规范", "使用气瓶"⟩
theorem rule_fd9490a6d090_27 (e : Evidence) :
    review check_fd9490a6d090_27 e = .met ↔ fulfilled check_fd9490a6d090_27 e :=
  met_iff check_fd9490a6d090_27 e
example : tests check_fd9490a6d090_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第二十二条（节选）　取用夜郎湖水资源应当依法缴纳水资源费。
行动合法性核对
-/
def check_af61c35e1ea6_22 : Rule := ⟨"取用夜郎湖水资源", .lawful, "依法", "缴纳水资源费"⟩
theorem rule_af61c35e1ea6_22 (e : Evidence) :
    review check_af61c35e1ea6_22 e = .met ↔ fulfilled check_af61c35e1ea6_22 e :=
  met_iff check_af61c35e1ea6_22 e
example : tests check_af61c35e1ea6_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第五十二条（节选）　项目实施用工应当优先安排贫困人口。
行动优先性核对
-/
def check_fbfe4831ebdb_52 : Rule := ⟨"项目实施用工", .priority, "优先", "安排贫困人口"⟩
theorem rule_fbfe4831ebdb_52 (e : Evidence) :
    review check_fbfe4831ebdb_52 e = .met ↔ fulfilled check_fbfe4831ebdb_52 e :=
  met_iff check_fbfe4831ebdb_52 e
example : tests check_fbfe4831ebdb_52 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四十六条（节选）　新建检验机构应当按照三检合一的规范进行建设。
行动与明示依据核对
-/
def check_af8aece8f9ad_46 : Rule := ⟨"新建检验机构", .reference, "按照三检合一的规范", "进行建设"⟩
theorem rule_af8aece8f9ad_46 (e : Evidence) :
    review check_af8aece8f9ad_46 e = .met ↔ fulfilled check_af8aece8f9ad_46 e :=
  met_iff check_af8aece8f9ad_46 e
example : tests check_af8aece8f9ad_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四十七条（节选）　交通运输、生态环境主管部门应当依法加强对机动车、非道路移动机械维修单位的监督管理。
行动合法性核对
-/
def check_af8aece8f9ad_47 : Rule := ⟨"交通运输、生态环境主管部门", .lawful, "依法", "加强对机动车、非道路移动机械维修单位的监督管理"⟩
theorem rule_af8aece8f9ad_47 (e : Evidence) :
    review check_af8aece8f9ad_47 e = .met ↔ fulfilled check_af8aece8f9ad_47 e :=
  met_iff check_af8aece8f9ad_47 e
example : tests check_af8aece8f9ad_47 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十二条（节选）　道路运输、工程施工、园林绿化、清扫保洁、物料堆放等活动，应当按照规定采取防治扬尘污染措施。
行动与明示依据核对
-/
def check_af8aece8f9ad_52 : Rule := ⟨"道路运输、工程施工、园林绿化、清扫保洁、物料堆放等活动，", .reference, "按照规定", "采取防治扬尘污染措施"⟩
theorem rule_af8aece8f9ad_52 (e : Evidence) :
    review check_af8aece8f9ad_52 e = .met ↔ fulfilled check_af8aece8f9ad_52 e :=
  met_iff check_af8aece8f9ad_52 e
example : tests check_af8aece8f9ad_52 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第十六条（节选）　生产技防产品的单位，应当严格执行质量技术监督法律、法规的有关规定，
办理程度核对
-/
def check_5f40d56fd4fe_16 : Rule := ⟨"生产技防产品的单位，", .quality, "严格", "执行质量技术监督法律、法规的有关规定"⟩
theorem rule_5f40d56fd4fe_16 (e : Evidence) :
    review check_5f40d56fd4fe_16 e = .met ↔ fulfilled check_5f40d56fd4fe_16 e :=
  met_iff check_5f40d56fd4fe_16 e
example : tests check_5f40d56fd4fe_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第五十条（节选）　宗教团体、宗教院校、宗教活动场所应当依法办理税务登记。
行动合法性核对
-/
def check_5ca8e990f689_50 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", .lawful, "依法", "办理税务登记"⟩
theorem rule_5ca8e990f689_50 (e : Evidence) :
    review check_5ca8e990f689_50 e = .met ↔ fulfilled check_5ca8e990f689_50 e :=
  met_iff check_5ca8e990f689_50 e
example : tests check_5ca8e990f689_50 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十五条（节选）　代表应当充分发挥来自人民、扎根人民的特点优势，
办理程度核对
-/
def check_e614d2d8eabb_25 : Rule := ⟨"代表", .quality, "充分", "发挥来自人民、扎根人民的特点优势"⟩
theorem rule_e614d2d8eabb_25 (e : Evidence) :
    review check_e614d2d8eabb_25 e = .met ↔ fulfilled check_e614d2d8eabb_25 e :=
  met_iff check_e614d2d8eabb_25 e
example : tests check_e614d2d8eabb_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位对失业归侨、侨眷职工，应当优先安排就业。
行动优先性核对
-/
def check_a0ab15c35129_9 : Rule := ⟨"国家机关、社会团体、企业事业单位对失业归侨、侨眷职工，", .priority, "优先", "安排就业"⟩
theorem rule_a0ab15c35129_9 (e : Evidence) :
    review check_a0ab15c35129_9 e = .met ↔ fulfilled check_a0ab15c35129_9 e :=
  met_iff check_a0ab15c35129_9 e
example : tests check_a0ab15c35129_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第六条（节选）　在民族自治地方开发资源和进行建设，应当充分考虑民族自治地方的利益，
办理程度核对
-/
def check_3c5c2a096c79_6 : Rule := ⟨"在民族自治地方开发资源和进行建设，", .quality, "充分", "考虑民族自治地方的利益"⟩
theorem rule_3c5c2a096c79_6 (e : Evidence) :
    review check_3c5c2a096c79_6 e = .met ↔ fulfilled check_3c5c2a096c79_6 e :=
  met_iff check_3c5c2a096c79_6 e
example : tests check_3c5c2a096c79_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十四条（节选）　用人单位应当严格执行国家规定的工时制度，
办理程度核对
-/
def check_43176c0f8570_24 : Rule := ⟨"用人单位", .quality, "严格", "执行国家规定的工时制度"⟩
theorem rule_43176c0f8570_24 (e : Evidence) :
    review check_43176c0f8570_24 e = .met ↔ fulfilled check_43176c0f8570_24 e :=
  met_iff check_43176c0f8570_24 e
example : tests check_43176c0f8570_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十条（节选）　建设工程勘察、设计、施工的发包、承包、分包以及建设工程服务和监理应当依法签订书面合同。
行动合法性核对
-/
def check_314e16b7b217_50 : Rule := ⟨"建设工程勘察、设计、施工的发包、承包、分包以及建设工程服务和监理", .lawful, "依法", "签订书面合同"⟩
theorem rule_314e16b7b217_50 (e : Evidence) :
    review check_314e16b7b217_50 e = .met ↔ fulfilled check_314e16b7b217_50 e :=
  met_iff check_314e16b7b217_50 e
example : tests check_314e16b7b217_50 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十条（节选）　编制公共服务事项清单应当充分考虑公共服务需求、兼顾公共服务能力,并广泛征求意见。
办理程度核对
-/
def check_8c04426c8c57_10 : Rule := ⟨"编制公共服务事项清单", .quality, "充分", "考虑公共服务需求、兼顾公共服务能力,并广泛征求意见"⟩
theorem rule_8c04426c8c57_10 (e : Evidence) :
    review check_8c04426c8c57_10 e = .met ↔ fulfilled check_8c04426c8c57_10 e :=
  met_iff check_8c04426c8c57_10 e
example : tests check_8c04426c8c57_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十四条（节选）　各级人民政府设立的政务服务大厅应当合理设置服务窗口、咨询引导、自助办理、服务等候、政务公开、投诉受理等功能分区，
办理程度核对
-/
def check_8c04426c8c57_14 : Rule := ⟨"各级人民政府设立的政务服务大厅", .quality, "合理", "设置服务窗口、咨询引导、自助办理、服务等候、政务公开、投诉受理等功能分区"⟩
theorem rule_8c04426c8c57_14 (e : Evidence) :
    review check_8c04426c8c57_14 e = .met ↔ fulfilled check_8c04426c8c57_14 e :=
  met_iff check_8c04426c8c57_14 e
example : tests check_8c04426c8c57_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当积极宣传文明行为和文明行为促进工作，
办理程度核对
-/
def check_0b7bbd2bd614_10 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "宣传文明行为和文明行为促进工作"⟩
theorem rule_0b7bbd2bd614_10 (e : Evidence) :
    review check_0b7bbd2bd614_10 e = .met ↔ fulfilled check_0b7bbd2bd614_10 e :=
  met_iff check_0b7bbd2bd614_10 e
example : tests check_0b7bbd2bd614_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第二十四条（节选）　机场、火车站、汽车站、客运码头等应当规范设置购票区、等候区、出入通道，
办理程度核对
-/
def check_0b7bbd2bd614_24 : Rule := ⟨"机场、火车站、汽车站、客运码头等", .quality, "规范", "设置购票区、等候区、出入通道"⟩
theorem rule_0b7bbd2bd614_24 (e : Evidence) :
    review check_0b7bbd2bd614_24 e = .met ↔ fulfilled check_0b7bbd2bd614_24 e :=
  met_iff check_0b7bbd2bd614_24 e
example : tests check_0b7bbd2bd614_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第二十五条（节选）　编制国土空间规划、环境保护规划以及其他自然资源和文物等人文资源的保护和利用规划，应当充分考虑相关旅游项目、设施的空间布局和建设用地要求。
办理程度核对
-/
def check_c368abf7ef45_25 : Rule := ⟨"编制国土空间规划、环境保护规划以及其他自然资源和文物等人文资源的保护和利用规划，", .quality, "充分", "考虑相关旅游项目、设施的空间布局和建设用地要求"⟩
theorem rule_c368abf7ef45_25 (e : Evidence) :
    review check_c368abf7ef45_25 e = .met ↔ fulfilled check_c368abf7ef45_25 e :=
  met_iff check_c368abf7ef45_25 e
example : tests check_c368abf7ef45_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第四十六条（节选）　旅游景区应当按照国家标准设置区域界限标志、服务设施标志、游览导向标志和安全警示标志，
行动与明示依据核对
-/
def check_c368abf7ef45_46 : Rule := ⟨"旅游景区", .reference, "按照国家标准", "设置区域界限标志、服务设施标志、游览导向标志和安全警示标志"⟩
theorem rule_c368abf7ef45_46 (e : Evidence) :
    review check_c368abf7ef45_46 e = .met ↔ fulfilled check_c368abf7ef45_46 e :=
  met_iff check_c368abf7ef45_46 e
example : tests check_c368abf7ef45_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十五条（节选）　射电望远镜电磁环境安全保障相关部门和单位，应当按照职责加强管理协调、干扰查处、无线电监测，
行动与明示依据核对
-/
def check_930d5c4b7697_15 : Rule := ⟨"射电望远镜电磁环境安全保障相关部门和单位，", .reference, "按照职责", "加强管理协调、干扰查处、无线电监测"⟩
theorem rule_930d5c4b7697_15 (e : Evidence) :
    review check_930d5c4b7697_15 e = .met ↔ fulfilled check_930d5c4b7697_15 e :=
  met_iff check_930d5c4b7697_15 e
example : tests check_930d5c4b7697_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第五条（节选）　父母是家庭教育的直接责任人，应当依法履行家庭教育责任，
行动合法性核对
-/
def check_fa3cc8e38677_5 : Rule := ⟨"父母是家庭教育的直接责任人，", .lawful, "依法", "履行家庭教育责任"⟩
theorem rule_fa3cc8e38677_5 (e : Evidence) :
    review check_fa3cc8e38677_5 e = .met ↔ fulfilled check_fa3cc8e38677_5 e :=
  met_iff check_fa3cc8e38677_5 e
example : tests check_fa3cc8e38677_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十五条（节选）　档案馆提供社会利用的档案，应当逐步实现以复制件代替原件。
办理程度核对
-/
def check_97a7792f7b11_35 : Rule := ⟨"档案馆提供社会利用的档案，", .quality, "逐步", "实现以复制件代替原件"⟩
theorem rule_97a7792f7b11_35 (e : Evidence) :
    review check_97a7792f7b11_35 e = .met ↔ fulfilled check_97a7792f7b11_35 e :=
  met_iff check_97a7792f7b11_35 e
example : tests check_97a7792f7b11_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十八条（节选）　机关、团体、企业事业单位和其他组织应当积极推进电子档案管理信息系统建设，
办理程度核对
-/
def check_97a7792f7b11_38 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .quality, "积极", "推进电子档案管理信息系统建设"⟩
theorem rule_97a7792f7b11_38 (e : Evidence) :
    review check_97a7792f7b11_38 e = .met ↔ fulfilled check_97a7792f7b11_38 e :=
  met_iff check_97a7792f7b11_38 e
example : tests check_97a7792f7b11_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二十条（节选）　森林公园内的居民新建、改建住宅应当依法办理审批手续；
行动合法性核对
-/
def check_3449659e2555_20 : Rule := ⟨"森林公园内的居民新建、改建住宅", .lawful, "依法", "办理审批手续"⟩
theorem rule_3449659e2555_20 (e : Evidence) :
    review check_3449659e2555_20 e = .met ↔ fulfilled check_3449659e2555_20 e :=
  met_iff check_3449659e2555_20 e
example : tests check_3449659e2555_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二十九条（节选）　在森林公园从事经营活动的单位和个人(以下简称经营者)，应当依法办理工商、环保、卫生等相关手续，
行动合法性核对
-/
def check_3449659e2555_29 : Rule := ⟨"在森林公园从事经营活动的单位和个人(以下简称经营者)，", .lawful, "依法", "办理工商、环保、卫生等相关手续"⟩
theorem rule_3449659e2555_29 (e : Evidence) :
    review check_3449659e2555_29 e = .met ↔ fulfilled check_3449659e2555_29 e :=
  met_iff check_3449659e2555_29 e
example : tests check_3449659e2555_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第二十三条（节选）　省、市州人民政府应当逐步建立航空护林防火基地，
办理程度核对
-/
def check_ac5a545a3520_23 : Rule := ⟨"省、市州人民政府", .quality, "逐步", "建立航空护林防火基地"⟩
theorem rule_ac5a545a3520_23 (e : Evidence) :
    review check_ac5a545a3520_23 e = .met ↔ fulfilled check_ac5a545a3520_23 e :=
  met_iff check_ac5a545a3520_23 e
example : tests check_ac5a545a3520_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第五条（节选）　国家机关、社会团体、企业事业单位和村（居）民委员会应当积极推进殡葬改革，
办理程度核对
-/
def check_d2ece5196b79_5 : Rule := ⟨"国家机关、社会团体、企业事业单位和村（居）民委员会", .quality, "积极", "推进殡葬改革"⟩
theorem rule_d2ece5196b79_5 (e : Evidence) :
    review check_d2ece5196b79_5 e = .met ↔ fulfilled check_d2ece5196b79_5 e :=
  met_iff check_d2ece5196b79_5 e
example : tests check_d2ece5196b79_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第十七条（节选）　医疗保健机构对所接生的新生儿应当按照有关规定出具《出生医学证明》。
行动与明示依据核对
-/
def check_2cdefc8ea881_17 : Rule := ⟨"医疗保健机构对所接生的新生儿", .reference, "按照有关规定", "出具《出生医学证明》"⟩
theorem rule_2cdefc8ea881_17 (e : Evidence) :
    review check_2cdefc8ea881_17 e = .met ↔ fulfilled check_2cdefc8ea881_17 e :=
  met_iff check_2cdefc8ea881_17 e
example : tests check_2cdefc8ea881_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第三十八条（节选）　机场所在地县级以上人民政府在制定土地利用总体规划和城乡规划时，应当充分考虑民用航空器噪声对机场周边地区的影响，
办理程度核对
-/
def check_c16980c9bd82_38 : Rule := ⟨"机场所在地县级以上人民政府在制定土地利用总体规划和城乡规划时，", .quality, "充分", "考虑民用航空器噪声对机场周边地区的影响"⟩
theorem rule_c16980c9bd82_38 (e : Evidence) :
    review check_c16980c9bd82_38 e = .met ↔ fulfilled check_c16980c9bd82_38 e :=
  met_iff check_c16980c9bd82_38 e
example : tests check_c16980c9bd82_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十五条（节选）　生态环境、国土资源、水行政等主管部门应当依法加强监督管理和指导。
行动合法性核对
-/
def check_065fd24002b8_35 : Rule := ⟨"生态环境、国土资源、水行政等主管部门", .lawful, "依法", "加强监督管理和指导"⟩
theorem rule_065fd24002b8_35 (e : Evidence) :
    review check_065fd24002b8_35 e = .met ↔ fulfilled check_065fd24002b8_35 e :=
  met_iff check_065fd24002b8_35 e
example : tests check_065fd24002b8_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第五十七条（节选）　船舶应当按照国家规定配置相应的防污设备和器材，
行动与明示依据核对
-/
def check_065fd24002b8_57 : Rule := ⟨"船舶", .reference, "按照国家规定", "配置相应的防污设备和器材"⟩
theorem rule_065fd24002b8_57 (e : Evidence) :
    review check_065fd24002b8_57 e = .met ↔ fulfilled check_065fd24002b8_57 e :=
  met_iff check_065fd24002b8_57 e
example : tests check_065fd24002b8_57 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十五条（节选）　河道砂石开采权，应当按照规定采取招标等公开、公平方式出让。
行动与明示依据核对
-/
def check_e26f067e61cc_35 : Rule := ⟨"河道砂石开采权，", .reference, "按照规定", "采取招标等公开、公平方式出让"⟩
theorem rule_e26f067e61cc_35 (e : Evidence) :
    review check_e26f067e61cc_35 e = .met ↔ fulfilled check_e26f067e61cc_35 e :=
  met_iff check_e26f067e61cc_35 e
example : tests check_e26f067e61cc_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第四条（节选）　国家机关、人民团体、企业事业单位及其他组织应当依法开展法治宣传教育。
行动合法性核对
-/
def check_5b26eb0e5cc7_4 : Rule := ⟨"国家机关、人民团体、企业事业单位及其他组织", .lawful, "依法", "开展法治宣传教育"⟩
theorem rule_5b26eb0e5cc7_4 (e : Evidence) :
    review check_5b26eb0e5cc7_4 e = .met ↔ fulfilled check_5b26eb0e5cc7_4 e :=
  met_iff check_5b26eb0e5cc7_4 e
example : tests check_5b26eb0e5cc7_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第七条（节选）　单位和个人使用国家规划确定用于养殖业的全民所有水域等的，使用者应当依法办理养殖证。
行动合法性核对
-/
def check_b1f26de35566_7 : Rule := ⟨"单位和个人使用国家规划确定用于养殖业的全民所有水域等的，使用者", .lawful, "依法", "办理养殖证"⟩
theorem rule_b1f26de35566_7 (e : Evidence) :
    review check_b1f26de35566_7 e = .met ↔ fulfilled check_b1f26de35566_7 e :=
  met_iff check_b1f26de35566_7 e
example : tests check_b1f26de35566_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第六十七条（节选）　供水、供电、供气、供热、通信、有线电视等单位，应当依法承担物业管理区域内相关管线和设施设备维修、养护责任，
行动合法性核对
-/
def check_6294190bf7d2_67 : Rule := ⟨"供水、供电、供气、供热、通信、有线电视等单位，", .lawful, "依法", "承担物业管理区域内相关管线和设施设备维修、养护责任"⟩
theorem rule_6294190bf7d2_67 (e : Evidence) :
    review check_6294190bf7d2_67 e = .met ↔ fulfilled check_6294190bf7d2_67 e :=
  met_iff check_6294190bf7d2_67 e
example : tests check_6294190bf7d2_67 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四十二条（节选）　对生态环境可能产生重大影响的建设项目，建设单位应当优先考虑自然资源条件、生态环境承载能力和保护措施，
行动优先性核对
-/
def check_7dcdcdea39ef_42 : Rule := ⟨"对生态环境可能产生重大影响的建设项目，建设单位", .priority, "优先", "考虑自然资源条件、生态环境承载能力和保护措施"⟩
theorem rule_7dcdcdea39ef_42 (e : Evidence) :
    review check_7dcdcdea39ef_42 e = .met ↔ fulfilled check_7dcdcdea39ef_42 e :=
  met_iff check_7dcdcdea39ef_42 e
example : tests check_7dcdcdea39ef_42 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第六十六条（节选）　广播、电视、报刊和网络等新闻媒体，应当依法对生态文明建设活动及国家机关履行生态文明建设职责情况进行舆论监督。
行动合法性核对
-/
def check_7dcdcdea39ef_66 : Rule := ⟨"广播、电视、报刊和网络等新闻媒体，", .lawful, "依法", "对生态文明建设活动及国家机关履行生态文明建设职责情况进行舆论监督"⟩
theorem rule_7dcdcdea39ef_66 (e : Evidence) :
    review check_7dcdcdea39ef_66 e = .met ↔ fulfilled check_7dcdcdea39ef_66 e :=
  met_iff check_7dcdcdea39ef_66 e
example : tests check_7dcdcdea39ef_66 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第十条（节选）　各级人民政府及其有关部门、人民法院、人民检察院、人民团体、企业事业单位、行业协会、村（居）民委员会和其他组织应当按照各自职责加强矛盾纠纷预防、排查和化解，
行动与明示依据核对
-/
def check_5c30ecbae853_10 : Rule := ⟨"各级人民政府及其有关部门、人民法院、人民检察院、人民团体、企业事业单位、行业协会、村（居）民委员会和其他组织", .reference, "按照各自职责", "加强矛盾纠纷预防、排查和化解"⟩
theorem rule_5c30ecbae853_10 (e : Evidence) :
    review check_5c30ecbae853_10 e = .met ↔ fulfilled check_5c30ecbae853_10 e :=
  met_iff check_5c30ecbae853_10 e
example : tests check_5c30ecbae853_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十一条（节选）　有关部门应当依法对该单位的法定代表人、主要负责人、实际控制人和其他直接责任人采取相应的联合惩戒措施。
行动合法性核对
-/
def check_12718b360098_31 : Rule := ⟨"有关部门", .lawful, "依法", "对该单位的法定代表人、主要负责人、实际控制人和其他直接责任人采取相应的联合惩戒措施"⟩
theorem rule_12718b360098_31 (e : Evidence) :
    review check_12718b360098_31 e = .met ↔ fulfilled check_12718b360098_31 e :=
  met_iff check_12718b360098_31 e
example : tests check_12718b360098_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十六条（节选）　科普是全社会的共同责任，全体公民、社会各界都应当积极参与和支持。
办理程度核对
-/
def check_6256590e2fc5_16 : Rule := ⟨"科普是全社会的共同责任，全体公民、社会各界都", .quality, "积极", "参与和支持"⟩
theorem rule_6256590e2fc5_16 (e : Evidence) :
    review check_6256590e2fc5_16 e = .met ↔ fulfilled check_6256590e2fc5_16 e :=
  met_iff check_6256590e2fc5_16 e
example : tests check_6256590e2fc5_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第三十条（节选）　居民委员会、村民委员会等基层群众性自治组织应当依法协助乡镇人民政府、街道办事处（社区）开展统计调查工作。
行动合法性核对
-/
def check_5cb2b48239ab_30 : Rule := ⟨"居民委员会、村民委员会等基层群众性自治组织", .lawful, "依法", "协助乡镇人民政府、街道办事处（社区）开展统计调查工作"⟩
theorem rule_5cb2b48239ab_30 (e : Evidence) :
    review check_5cb2b48239ab_30 e = .met ↔ fulfilled check_5cb2b48239ab_30 e :=
  met_iff check_5cb2b48239ab_30 e
example : tests check_5cb2b48239ab_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十二条（节选）　工程造林必须按照工程建设管理要求组织实施。
行动与明示依据核对
-/
def check_e9f8a6ff89a5_12 : Rule := ⟨"工程造林", .reference, "按照工程建设管理要求", "组织实施"⟩
theorem rule_e9f8a6ff89a5_12 (e : Evidence) :
    review check_e9f8a6ff89a5_12 e = .met ↔ fulfilled check_e9f8a6ff89a5_12 e :=
  met_iff check_e9f8a6ff89a5_12 e
example : tests check_e9f8a6ff89a5_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第七条（节选）　新闻媒体应当积极开展职业教育公益宣传，
办理程度核对
-/
def check_9955a6bf07c3_7 : Rule := ⟨"新闻媒体", .quality, "积极", "开展职业教育公益宣传"⟩
theorem rule_9955a6bf07c3_7 (e : Evidence) :
    review check_9955a6bf07c3_7 e = .met ↔ fulfilled check_9955a6bf07c3_7 e :=
  met_iff check_9955a6bf07c3_7 e
example : tests check_9955a6bf07c3_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第十七条（节选）　编制各类规划应当充分考虑自然灾害防治要求，
办理程度核对
-/
def check_46c6e8b741f1_17 : Rule := ⟨"编制各类规划", .quality, "充分", "考虑自然灾害防治要求"⟩
theorem rule_46c6e8b741f1_17 (e : Evidence) :
    review check_46c6e8b741f1_17 e = .met ↔ fulfilled check_46c6e8b741f1_17 e :=
  met_iff check_46c6e8b741f1_17 e
example : tests check_46c6e8b741f1_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十九条（节选）　省人民政府和赤水河流域县级以上人民政府在进行赤水河流域产业布局和产业结构调整时，应当严格落实国家产业结构调整指导目录，
办理程度核对
-/
def check_346715be7abf_19 : Rule := ⟨"省人民政府和赤水河流域县级以上人民政府在进行赤水河流域产业布局和产业结构调整时，", .quality, "严格", "落实国家产业结构调整指导目录"⟩
theorem rule_346715be7abf_19 (e : Evidence) :
    review check_346715be7abf_19 e = .met ↔ fulfilled check_346715be7abf_19 e :=
  met_iff check_346715be7abf_19 e
example : tests check_346715be7abf_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十二条（节选）　流域内的矿产资源开采企业排放的废水、产生的矿渣等，应当按照规定进行处理；
行动与明示依据核对
-/
def check_346715be7abf_42 : Rule := ⟨"流域内的矿产资源开采企业排放的废水、产生的矿渣等，", .reference, "按照规定", "进行处理"⟩
theorem rule_346715be7abf_42 (e : Evidence) :
    review check_346715be7abf_42 e = .met ↔ fulfilled check_346715be7abf_42 e :=
  met_iff check_346715be7abf_42 e
example : tests check_346715be7abf_42 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第三十五条（节选）　机动车驾驶培训教练车应当按照规定进行定期检测和维护，
行动与明示依据核对
-/
def check_af7c70afe5e8_35 : Rule := ⟨"机动车驾驶培训教练车", .reference, "按照规定", "进行定期检测和维护"⟩
theorem rule_af7c70afe5e8_35 (e : Evidence) :
    review check_af7c70afe5e8_35 e = .met ↔ fulfilled check_af7c70afe5e8_35 e :=
  met_iff check_af7c70afe5e8_35 e
example : tests check_af7c70afe5e8_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第六条（节选）　文化和旅游、发展改革、财政、自然资源、生态环境、住房城乡建设、退役军人、交通运输等有关部门以及史志研究、档案等机构，应当按照各自职责做好相关工作。
行动与明示依据核对
-/
def check_19b0f537fac5_6 : Rule := ⟨"文化和旅游、发展改革、财政、自然资源、生态环境、住房城乡建设、退役军人、交通运输等有关部门以及史志研究、档案等机构，", .reference, "按照各自职责", "做好相关工作"⟩
theorem rule_19b0f537fac5_6 (e : Evidence) :
    review check_19b0f537fac5_6 e = .met ↔ fulfilled check_19b0f537fac5_6 e :=
  met_iff check_19b0f537fac5_6 e
example : tests check_19b0f537fac5_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第十八条（节选）　学校、医院等人员密集场所的建设工程，应当按照高于当地房屋建筑的抗震设防要求进行设计和施工，
行动与明示依据核对
-/
def check_b1002372d816_18 : Rule := ⟨"学校、医院等人员密集场所的建设工程，", .reference, "按照高于当地房屋建筑的抗震设防要求", "进行设计和施工"⟩
theorem rule_b1002372d816_18 (e : Evidence) :
    review check_b1002372d816_18 e = .met ↔ fulfilled check_b1002372d816_18 e :=
  met_iff check_b1002372d816_18 e
example : tests check_b1002372d816_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第二十九条（节选）　县级人民政府市场监督管理部门负责食品生产加工小作坊、小餐饮和食品摊贩的监督管理工作，乡镇人民政府、街道办事处、城市管理部门应当按照职责协助市场监督管理部门做好相关工作。
行动与明示依据核对
-/
def check_fe71c29d6ed8_29 : Rule := ⟨"县级人民政府市场监督管理部门负责食品生产加工小作坊、小餐饮和食品摊贩的监督管理工作，乡镇人民政府、街道办事处、城市管理部门", .reference, "按照职责", "协助市场监督管理部门做好相关工作"⟩
theorem rule_fe71c29d6ed8_29 (e : Evidence) :
    review check_fe71c29d6ed8_29 e = .met ↔ fulfilled check_fe71c29d6ed8_29 e :=
  met_iff check_fe71c29d6ed8_29 e
example : tests check_fe71c29d6ed8_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第三十一条（节选）　有关部门对与高新技术产业有关的审批、核准、备案、登记、认定等事项，应当依法办理、简化手续。
行动合法性核对
-/
def check_bb0aaecca007_31 : Rule := ⟨"有关部门对与高新技术产业有关的审批、核准、备案、登记、认定等事项，", .lawful, "依法", "办理、简化手续"⟩
theorem rule_bb0aaecca007_31 (e : Evidence) :
    review check_bb0aaecca007_31 e = .met ↔ fulfilled check_bb0aaecca007_31 e :=
  met_iff check_bb0aaecca007_31 e
example : tests check_bb0aaecca007_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第十五条（节选）　审计机关应当依法加强收费高速公路的审计监督，
行动合法性核对
-/
def check_286b61528f3a_15 : Rule := ⟨"审计机关", .lawful, "依法", "加强收费高速公路的审计监督"⟩
theorem rule_286b61528f3a_15 (e : Evidence) :
    review check_286b61528f3a_15 e = .met ↔ fulfilled check_286b61528f3a_15 e :=
  met_iff check_286b61528f3a_15 e
example : tests check_286b61528f3a_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第二十六条（节选）　黔中水利枢纽工程实行有偿供水，用水单位和个人应当按照规定缴纳水费。
行动与明示依据核对
-/
def check_707974229dac_26 : Rule := ⟨"黔中水利枢纽工程实行有偿供水，用水单位和个人", .reference, "按照规定", "缴纳水费"⟩
theorem rule_707974229dac_26 (e : Evidence) :
    review check_707974229dac_26 e = .met ↔ fulfilled check_707974229dac_26 e :=
  met_iff check_707974229dac_26 e
example : tests check_707974229dac_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
