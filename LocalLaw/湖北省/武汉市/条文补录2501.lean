import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十九条（节选）　受委托银行应当严格履行与公积金管理中心签订的委托合同，
办理程度核对
-/
def check_e181b4e11718_29 : Rule := ⟨"受委托银行", .quality, "严格", "履行与公积金管理中心签订的委托合同"⟩
theorem rule_e181b4e11718_29 (e : Evidence) :
    review check_e181b4e11718_29 e = .met ↔ fulfilled check_e181b4e11718_29 e :=
  met_iff check_e181b4e11718_29 e
example : tests check_e181b4e11718_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十六条（节选）　开发和提供数据，应当依法保障数据安全、保护用户信息。
行动合法性核对
-/
def check_c217686a9158_16 : Rule := ⟨"开发和提供数据，", .lawful, "依法", "保障数据安全、保护用户信息"⟩
theorem rule_c217686a9158_16 (e : Evidence) :
    review check_c217686a9158_16 e = .met ↔ fulfilled check_c217686a9158_16 e :=
  met_iff check_c217686a9158_16 e
example : tests check_c217686a9158_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十五条（节选）　因公共利益需要，依照法定权限和程序征收、征用企业财产的，应当依法给予补偿。
行动合法性核对
-/
def check_eea03cf3f952_15 : Rule := ⟨"因公共利益需要，依照法定权限和程序征收、征用企业财产的，", .lawful, "依法", "给予补偿"⟩
theorem rule_eea03cf3f952_15 (e : Evidence) :
    review check_eea03cf3f952_15 e = .met ↔ fulfilled check_eea03cf3f952_15 e :=
  met_iff check_eea03cf3f952_15 e
example : tests check_eea03cf3f952_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十九条（节选）　市、区人民政府及其有关部门制定、修改市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等与企业生产经营活动密切相关的政策措施，应当依法进行公平竞争审查。
行动合法性核对
-/
def check_eea03cf3f952_19 : Rule := ⟨"市、区人民政府及其有关部门制定、修改市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等与企业生产经营活动密切相关的政策措施，", .lawful, "依法", "进行公平竞争审查"⟩
theorem rule_eea03cf3f952_19 (e : Evidence) :
    review check_eea03cf3f952_19 e = .met ↔ fulfilled check_eea03cf3f952_19 e :=
  met_iff check_eea03cf3f952_19 e
example : tests check_eea03cf3f952_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第十五条（节选）　个人转租住房达到规定数量的，应当依法办理市场主体登记，
行动合法性核对
-/
def check_6d3113ccfabc_15 : Rule := ⟨"个人转租住房达到规定数量的，", .lawful, "依法", "办理市场主体登记"⟩
theorem rule_6d3113ccfabc_15 (e : Evidence) :
    review check_6d3113ccfabc_15 e = .met ↔ fulfilled check_6d3113ccfabc_15 e :=
  met_iff check_6d3113ccfabc_15 e
example : tests check_6d3113ccfabc_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十七条（节选）　用人单位应当按照国家和省有关规定保障赡养人、扶养人探亲休假的权利。
行动与明示依据核对
-/
def check_44df46b30abd_17 : Rule := ⟨"用人单位", .reference, "按照国家和省有关规定", "保障赡养人、扶养人探亲休假的权利"⟩
theorem rule_44df46b30abd_17 (e : Evidence) :
    review check_44df46b30abd_17 e = .met ↔ fulfilled check_44df46b30abd_17 e :=
  met_iff check_44df46b30abd_17 e
example : tests check_44df46b30abd_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第六十一条（节选）　市人民政府应当按照国家有关规定推动建立长期护理保险制度，
行动与明示依据核对
-/
def check_44df46b30abd_61 : Rule := ⟨"市人民政府", .reference, "按照国家有关规定", "推动建立长期护理保险制度"⟩
theorem rule_44df46b30abd_61 (e : Evidence) :
    review check_44df46b30abd_61 e = .met ↔ fulfilled check_44df46b30abd_61 e :=
  met_iff check_44df46b30abd_61 e
example : tests check_44df46b30abd_61 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二十六条（节选）　经市人民政府确定保护改造的历史文化风貌街区，对保护改造范围内国有土地上的房屋实施征收的，应当依法予以补偿。
行动合法性核对
-/
def check_a8199ea501d2_26 : Rule := ⟨"经市人民政府确定保护改造的历史文化风貌街区，对保护改造范围内国有土地上的房屋实施征收的，", .lawful, "依法", "予以补偿"⟩
theorem rule_a8199ea501d2_26 (e : Evidence) :
    review check_a8199ea501d2_26 e = .met ↔ fulfilled check_a8199ea501d2_26 e :=
  met_iff check_a8199ea501d2_26 e
example : tests check_a8199ea501d2_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十八条（节选）　编制城乡规划，应当依法确定规划的强制性内容。
行动合法性核对
-/
def check_052e8e0f0cf3_18 : Rule := ⟨"编制城乡规划，", .lawful, "依法", "确定规划的强制性内容"⟩
theorem rule_052e8e0f0cf3_18 (e : Evidence) :
    review check_052e8e0f0cf3_18 e = .met ↔ fulfilled check_052e8e0f0cf3_18 e :=
  met_iff check_052e8e0f0cf3_18 e
example : tests check_052e8e0f0cf3_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第三十四条（节选）　危旧房集中、基础设施配套缺乏、安全隐患突出的旧城片区，应当优先纳入旧城区改造范围。
行动优先性核对
-/
def check_052e8e0f0cf3_34 : Rule := ⟨"危旧房集中、基础设施配套缺乏、安全隐患突出的旧城片区，", .priority, "优先", "纳入旧城区改造范围"⟩
theorem rule_052e8e0f0cf3_34 (e : Evidence) :
    review check_052e8e0f0cf3_34 e = .met ↔ fulfilled check_052e8e0f0cf3_34 e :=
  met_iff check_052e8e0f0cf3_34 e
example : tests check_052e8e0f0cf3_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第九条（节选）　公园建设应当充分利用原有地形、地貌、水体、植被和历史文化遗址等自然、人文条件，
办理程度核对
-/
def check_2312fd1bb6b7_9 : Rule := ⟨"公园建设", .quality, "充分", "利用原有地形、地貌、水体、植被和历史文化遗址等自然、人文条件"⟩
theorem rule_2312fd1bb6b7_9 (e : Evidence) :
    review check_2312fd1bb6b7_9 e = .met ↔ fulfilled check_2312fd1bb6b7_9 e :=
  met_iff check_2312fd1bb6b7_9 e
example : tests check_2312fd1bb6b7_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十条（节选）　实施主体应当依法办理城市更新项目的立项、用地、规划、建设等手续。
行动合法性核对
-/
def check_88e8154fb0b1_20 : Rule := ⟨"实施主体", .lawful, "依法", "办理城市更新项目的立项、用地、规划、建设等手续"⟩
theorem rule_88e8154fb0b1_20 (e : Evidence) :
    review check_88e8154fb0b1_20 e = .met ↔ fulfilled check_88e8154fb0b1_20 e :=
  met_iff check_88e8154fb0b1_20 e
example : tests check_88e8154fb0b1_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十六条（节选）　实施老旧小区更新改造，应当充分考虑居民意愿，
办理程度核对
-/
def check_88e8154fb0b1_26 : Rule := ⟨"实施老旧小区更新改造，", .quality, "充分", "考虑居民意愿"⟩
theorem rule_88e8154fb0b1_26 (e : Evidence) :
    review check_88e8154fb0b1_26 e = .met ↔ fulfilled check_88e8154fb0b1_26 e :=
  met_iff check_88e8154fb0b1_26 e
example : tests check_88e8154fb0b1_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第二十八条（节选）　非居民用水户应当按照规定使用和维护节约用水设施，
行动与明示依据核对
-/
def check_6282b8a740fe_28 : Rule := ⟨"非居民用水户", .reference, "按照规定", "使用和维护节约用水设施"⟩
theorem rule_6282b8a740fe_28 (e : Evidence) :
    review check_6282b8a740fe_28 e = .met ↔ fulfilled check_6282b8a740fe_28 e :=
  met_iff check_6282b8a740fe_28 e
example : tests check_6282b8a740fe_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十二条（节选）　编制基本生态控制线范围内的乡规划、村庄规划，应当优先保护乡村生态环境，
行动优先性核对
-/
def check_2d0221cc7fc0_22 : Rule := ⟨"编制基本生态控制线范围内的乡规划、村庄规划，", .priority, "优先", "保护乡村生态环境"⟩
theorem rule_2d0221cc7fc0_22 (e : Evidence) :
    review check_2d0221cc7fc0_22 e = .met ↔ fulfilled check_2d0221cc7fc0_22 e :=
  met_iff check_2d0221cc7fc0_22 e
example : tests check_2d0221cc7fc0_22 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十八条（节选）　基本生态控制线范围内确需建设的项目，应当依法进行环境影响评价，
行动合法性核对
-/
def check_2d0221cc7fc0_28 : Rule := ⟨"基本生态控制线范围内确需建设的项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_2d0221cc7fc0_28 (e : Evidence) :
    review check_2d0221cc7fc0_28 e = .met ↔ fulfilled check_2d0221cc7fc0_28 e :=
  met_iff check_2d0221cc7fc0_28 e
example : tests check_2d0221cc7fc0_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和新闻媒体等应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_a15f76180be2_6 : Rule := ⟨"国家机关、人民团体、企业事业单位、基层群众性自治组织和新闻媒体等", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_a15f76180be2_6 (e : Evidence) :
    review check_a15f76180be2_6 e = .met ↔ fulfilled check_a15f76180be2_6 e :=
  met_iff check_a15f76180be2_6 e
example : tests check_a15f76180be2_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第三十二条（节选）　宗教团体、宗教活动场所应当依法建立健全内部财务、会计制度。
行动合法性核对
-/
def check_95f689ff31a6_32 : Rule := ⟨"宗教团体、宗教活动场所", .lawful, "依法", "建立健全内部财务、会计制度"⟩
theorem rule_95f689ff31a6_32 (e : Evidence) :
    review check_95f689ff31a6_32 e = .met ↔ fulfilled check_95f689ff31a6_32 e :=
  met_iff check_95f689ff31a6_32 e
example : tests check_95f689ff31a6_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十六条（节选）　市、区人民政府应当积极创造条件，
办理程度核对
-/
def check_088f7da97324_36 : Rule := ⟨"市、区人民政府", .quality, "积极", "创造条件"⟩
theorem rule_088f7da97324_36 (e : Evidence) :
    review check_088f7da97324_36 e = .met ↔ fulfilled check_088f7da97324_36 e :=
  met_iff check_088f7da97324_36 e
example : tests check_088f7da97324_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第三十九条（节选）　应当按照资源化、减量化、无害化的原则对废弃物进行处理，
行动与明示依据核对
-/
def check_9ac0f760eb03_39 : Rule := ⟨"", .reference, "按照资源化、减量化、无害化的原则", "对废弃物进行处理"⟩
theorem rule_9ac0f760eb03_39 (e : Evidence) :
    review check_9ac0f760eb03_39 e = .met ↔ fulfilled check_9ac0f760eb03_39 e :=
  met_iff check_9ac0f760eb03_39 e
example : tests check_9ac0f760eb03_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第三十九条（节选）　市、区人民政府及其有关部门在组织编制涉及府澴河流域相关规划时，应当严格落实国家、省有关规划和管控要求，
办理程度核对
-/
def check_adeab8e113c9_39 : Rule := ⟨"市、区人民政府及其有关部门在组织编制涉及府澴河流域相关规划时，", .quality, "严格", "落实国家、省有关规划和管控要求"⟩
theorem rule_adeab8e113c9_39 (e : Evidence) :
    review check_adeab8e113c9_39 e = .met ↔ fulfilled check_adeab8e113c9_39 e :=
  met_iff check_adeab8e113c9_39 e
example : tests check_adeab8e113c9_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第十九条（节选）　在施工过程中，建筑节能材料、产品、设备的更换，应当按照等效的原则进行更换。
行动与明示依据核对
-/
def check_72b048b017f6_19 : Rule := ⟨"在施工过程中，建筑节能材料、产品、设备的更换，", .reference, "按照等效的原则", "进行更换"⟩
theorem rule_72b048b017f6_19 (e : Evidence) :
    review check_72b048b017f6_19 e = .met ↔ fulfilled check_72b048b017f6_19 e :=
  met_iff check_72b048b017f6_19 e
example : tests check_72b048b017f6_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第二十五条（节选）　在开展志愿服务活动时，志愿服务组织和志愿者应当规范使用志愿服务标识。
办理程度核对
-/
def check_365b5dc7a592_25 : Rule := ⟨"在开展志愿服务活动时，志愿服务组织和志愿者", .quality, "规范", "使用志愿服务标识"⟩
theorem rule_365b5dc7a592_25 (e : Evidence) :
    review check_365b5dc7a592_25 e = .met ↔ fulfilled check_365b5dc7a592_25 e :=
  met_iff check_365b5dc7a592_25 e
example : tests check_365b5dc7a592_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第八条（节选）　技术交易应当统一使用由税务部门监制的专用发票。
办理程度核对
-/
def check_95c40482375e_8 : Rule := ⟨"技术交易", .quality, "统一", "使用由税务部门监制的专用发票"⟩
theorem rule_95c40482375e_8 (e : Evidence) :
    review check_95c40482375e_8 e = .met ↔ fulfilled check_95c40482375e_8 e :=
  met_iff check_95c40482375e_8 e
example : tests check_95c40482375e_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第二十四条（节选）　实施加处滞纳金超过三十日，经催告违法建设当事人仍不缴纳的，应当依法申请人民法院强制执行。
行动合法性核对
-/
def check_382b34c31b66_24 : Rule := ⟨"实施加处滞纳金超过三十日，经催告违法建设当事人仍不缴纳的，", .lawful, "依法", "申请人民法院强制执行"⟩
theorem rule_382b34c31b66_24 (e : Evidence) :
    review check_382b34c31b66_24 e = .met ↔ fulfilled check_382b34c31b66_24 e :=
  met_iff check_382b34c31b66_24 e
example : tests check_382b34c31b66_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第三十三条（节选）　执法机关在查处违法建设过程中侵犯当事人合法权益，造成损害的，应当依法予以赔偿。
行动合法性核对
-/
def check_382b34c31b66_33 : Rule := ⟨"执法机关在查处违法建设过程中侵犯当事人合法权益，造成损害的，", .lawful, "依法", "予以赔偿"⟩
theorem rule_382b34c31b66_33 (e : Evidence) :
    review check_382b34c31b66_33 e = .met ↔ fulfilled check_382b34c31b66_33 e :=
  met_iff check_382b34c31b66_33 e
example : tests check_382b34c31b66_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第十五条（节选）　编制市旅游发展规划，应当充分利用武汉城市圈、全省旅游资源和长江中游城市群旅游资源等综合优势，
办理程度核对
-/
def check_8ae7d6606ffe_15 : Rule := ⟨"编制市旅游发展规划，", .quality, "充分", "利用武汉城市圈、全省旅游资源和长江中游城市群旅游资源等综合优势"⟩
theorem rule_8ae7d6606ffe_15 (e : Evidence) :
    review check_8ae7d6606ffe_15 e = .met ↔ fulfilled check_8ae7d6606ffe_15 e :=
  met_iff check_8ae7d6606ffe_15 e
example : tests check_8ae7d6606ffe_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十二条（节选）　智能网联汽车相关企业因特定应用场景需要，申请在现有公共基础设施上搭建智能网联交通相关设备的，相关部门应当依法予以支持。
行动合法性核对
-/
def check_b436d893e56e_22 : Rule := ⟨"智能网联汽车相关企业因特定应用场景需要，申请在现有公共基础设施上搭建智能网联交通相关设备的，相关部门", .lawful, "依法", "予以支持"⟩
theorem rule_b436d893e56e_22 (e : Evidence) :
    review check_b436d893e56e_22 e = .met ↔ fulfilled check_b436d893e56e_22 e :=
  met_iff check_b436d893e56e_22 e
example : tests check_b436d893e56e_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十五条（节选）　使用智能网联汽车从事城市公共汽（电）车客运、出租汽车客运、道路普通货物运输、道路旅客运输、汽车租赁等商业化运营活动的经营者，应当依法办理市场主体注册登记，
行动合法性核对
-/
def check_b436d893e56e_25 : Rule := ⟨"使用智能网联汽车从事城市公共汽（电）车客运、出租汽车客运、道路普通货物运输、道路旅客运输、汽车租赁等商业化运营活动的经营者，", .lawful, "依法", "办理市场主体注册登记"⟩
theorem rule_b436d893e56e_25 (e : Evidence) :
    review check_b436d893e56e_25 e = .met ↔ fulfilled check_b436d893e56e_25 e :=
  met_iff check_b436d893e56e_25 e
example : tests check_b436d893e56e_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十二条（节选）　编制城乡规划、实施与气候条件密切相关的重点工程项目，应当按照国家强制性评估的要求进行气候可行性论证。
行动与明示依据核对
-/
def check_319b0441d5e1_22 : Rule := ⟨"编制城乡规划、实施与气候条件密切相关的重点工程项目，", .reference, "按照国家强制性评估的要求", "进行气候可行性论证"⟩
theorem rule_319b0441d5e1_22 (e : Evidence) :
    review check_319b0441d5e1_22 e = .met ↔ fulfilled check_319b0441d5e1_22 e :=
  met_iff check_319b0441d5e1_22 e
example : tests check_319b0441d5e1_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第十一条（节选）　市、区人民政府应当妥善保护利用古戏台、古建筑等汉剧演出场所、设施，
办理程度核对
-/
def check_2113465f2545_11 : Rule := ⟨"市、区人民政府", .quality, "妥善", "保护利用古戏台、古建筑等汉剧演出场所、设施"⟩
theorem rule_2113465f2545_11 (e : Evidence) :
    review check_2113465f2545_11 e = .met ↔ fulfilled check_2113465f2545_11 e :=
  met_iff check_2113465f2545_11 e
example : tests check_2113465f2545_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三十七条（节选）　使用财政资金的测绘项目，应当充分利用已有的测绘成果，
办理程度核对
-/
def check_b34aa2023799_37 : Rule := ⟨"使用财政资金的测绘项目，", .quality, "充分", "利用已有的测绘成果"⟩
theorem rule_b34aa2023799_37 (e : Evidence) :
    review check_b34aa2023799_37 e = .met ↔ fulfilled check_b34aa2023799_37 e :=
  met_iff check_b34aa2023799_37 e
example : tests check_b34aa2023799_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第十条（节选）　燃气工程建设单位应当依法对燃气工程建设项目的勘察、设计、施工、监理及工程建设的设备材料采购进行招标。
行动合法性核对
-/
def check_6d4f35d209c5_10 : Rule := ⟨"燃气工程建设单位", .lawful, "依法", "对燃气工程建设项目的勘察、设计、施工、监理及工程建设的设备材料采购进行招标"⟩
theorem rule_6d4f35d209c5_10 (e : Evidence) :
    review check_6d4f35d209c5_10 e = .met ↔ fulfilled check_6d4f35d209c5_10 e :=
  met_iff check_6d4f35d209c5_10 e
example : tests check_6d4f35d209c5_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十条（节选）　报刊、广播、电视以及网络新媒体应当积极开展爱国卫生公益宣传，
办理程度核对
-/
def check_bdb807bda002_30 : Rule := ⟨"报刊、广播、电视以及网络新媒体", .quality, "积极", "开展爱国卫生公益宣传"⟩
theorem rule_bdb807bda002_30 (e : Evidence) :
    review check_bdb807bda002_30 e = .met ↔ fulfilled check_bdb807bda002_30 e :=
  met_iff check_bdb807bda002_30 e
example : tests check_bdb807bda002_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第七条（节选）　市、区红十字会应当依法参与、推动献血工作，
行动合法性核对
-/
def check_6e3473c9354e_7 : Rule := ⟨"市、区红十字会", .lawful, "依法", "参与、推动献血工作"⟩
theorem rule_6e3473c9354e_7 (e : Evidence) :
    review check_6e3473c9354e_7 e = .met ↔ fulfilled check_6e3473c9354e_7 e :=
  met_iff check_6e3473c9354e_7 e
example : tests check_6e3473c9354e_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第三十八条（节选）　戒毒场所应当依法保障戒毒人员的合法权益，
行动合法性核对
-/
def check_88dc54c14d2b_38 : Rule := ⟨"戒毒场所", .lawful, "依法", "保障戒毒人员的合法权益"⟩
theorem rule_88dc54c14d2b_38 (e : Evidence) :
    review check_88dc54c14d2b_38 e = .met ↔ fulfilled check_88dc54c14d2b_38 e :=
  met_iff check_88dc54c14d2b_38 e
example : tests check_88dc54c14d2b_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第七条（节选）　市、区科学技术主管部门、有关部门及科学技术协会等社会团体，应当积极开展科学技术普及工作，
办理程度核对
-/
def check_7255433f243b_7 : Rule := ⟨"市、区科学技术主管部门、有关部门及科学技术协会等社会团体，", .quality, "积极", "开展科学技术普及工作"⟩
theorem rule_7255433f243b_7 (e : Evidence) :
    review check_7255433f243b_7 e = .met ↔ fulfilled check_7255433f243b_7 e :=
  met_iff check_7255433f243b_7 e
example : tests check_7255433f243b_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第六条（节选）　民政、人力资源、园林、农业农村、文化、旅游、卫生健康、体育等部门，应当按照各自职责做好终身学习促进工作。
行动与明示依据核对
-/
def check_f4d256f462ea_6 : Rule := ⟨"民政、人力资源、园林、农业农村、文化、旅游、卫生健康、体育等部门，", .reference, "按照各自职责", "做好终身学习促进工作"⟩
theorem rule_f4d256f462ea_6 (e : Evidence) :
    review check_f4d256f462ea_6 e = .met ↔ fulfilled check_f4d256f462ea_6 e :=
  met_iff check_f4d256f462ea_6 e
example : tests check_f4d256f462ea_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、社会科学界联合会、文学艺术界联合会、科学技术协会等应当按照各自职责组织开展终身学习促进工作，
行动与明示依据核对
-/
def check_f4d256f462ea_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、社会科学界联合会、文学艺术界联合会、科学技术协会等", .reference, "按照各自职责", "组织开展终身学习促进工作"⟩
theorem rule_f4d256f462ea_7 (e : Evidence) :
    review check_f4d256f462ea_7 e = .met ↔ fulfilled check_f4d256f462ea_7 e :=
  met_iff check_f4d256f462ea_7 e
example : tests check_f4d256f462ea_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十八条（节选）　街道办事处应当依法组织和指导辖区内的业主成立业主大会、选举业主委员会，
行动合法性核对
-/
def check_c6903295ebfb_18 : Rule := ⟨"街道办事处", .lawful, "依法", "组织和指导辖区内的业主成立业主大会、选举业主委员会"⟩
theorem rule_c6903295ebfb_18 (e : Evidence) :
    review check_c6903295ebfb_18 e = .met ↔ fulfilled check_c6903295ebfb_18 e :=
  met_iff check_c6903295ebfb_18 e
example : tests check_c6903295ebfb_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十六条（节选）　对符合农村危房改造条件的见义勇为人员家庭，应当优先给予安排。
行动优先性核对
-/
def check_1de8a7f27c28_26 : Rule := ⟨"对符合农村危房改造条件的见义勇为人员家庭，", .priority, "优先", "给予安排"⟩
theorem rule_1de8a7f27c28_26 (e : Evidence) :
    review check_1de8a7f27c28_26 e = .met ↔ fulfilled check_1de8a7f27c28_26 e :=
  met_iff check_1de8a7f27c28_26 e
example : tests check_1de8a7f27c28_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第五十二条（节选）　接到报告的部门应当依法予以处理。
行动合法性核对
-/
def check_172e9ad8f38b_52 : Rule := ⟨"接到报告的部门", .lawful, "依法", "予以处理"⟩
theorem rule_172e9ad8f38b_52 (e : Evidence) :
    review check_172e9ad8f38b_52 e = .met ↔ fulfilled check_172e9ad8f38b_52 e :=
  met_iff check_172e9ad8f38b_52 e
example : tests check_172e9ad8f38b_52 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十四条（节选）　经依法批准建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，应当按照水行政主管部门审批的位置、界限和有关保护河道、堤防的技术规范进行施工。
行动与明示依据核对
-/
def check_2c2158b685c1_14 : Rule := ⟨"经依法批准建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，", .reference, "按照水行政主管部门审批的位置、界限和有关保护河道、堤防的技术规范", "进行施工"⟩
theorem rule_2c2158b685c1_14 (e : Evidence) :
    review check_2c2158b685c1_14 e = .met ↔ fulfilled check_2c2158b685c1_14 e :=
  met_iff check_2c2158b685c1_14 e
example : tests check_2c2158b685c1_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十九条（节选）　水行政主管部门进行河道、湖泊整治和审查、审批工作，应当严格执行城市防洪规划、防洪标准和其他技术要求。
办理程度核对
-/
def check_2c2158b685c1_19 : Rule := ⟨"水行政主管部门进行河道、湖泊整治和审查、审批工作，", .quality, "严格", "执行城市防洪规划、防洪标准和其他技术要求"⟩
theorem rule_2c2158b685c1_19 (e : Evidence) :
    review check_2c2158b685c1_19 e = .met ↔ fulfilled check_2c2158b685c1_19 e :=
  met_iff check_2c2158b685c1_19 e
example : tests check_2c2158b685c1_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第三十一条（节选）　市人民政府应当严格执行市人大常委会批准的市本级预算调整方案，
办理程度核对
-/
def check_335eeeeaddca_31 : Rule := ⟨"市人民政府", .quality, "严格", "执行市人大常委会批准的市本级预算调整方案"⟩
theorem rule_335eeeeaddca_31 (e : Evidence) :
    review check_335eeeeaddca_31 e = .met ↔ fulfilled check_335eeeeaddca_31 e :=
  met_iff check_335eeeeaddca_31 e
example : tests check_335eeeeaddca_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十三条（节选）　市、区人民政府及其有关部门应当依法办理台湾同胞投资事宜，
行动合法性核对
-/
def check_22888001b60e_23 : Rule := ⟨"市、区人民政府及其有关部门", .lawful, "依法", "办理台湾同胞投资事宜"⟩
theorem rule_22888001b60e_23 (e : Evidence) :
    review check_22888001b60e_23 e = .met ↔ fulfilled check_22888001b60e_23 e :=
  met_iff check_22888001b60e_23 e
example : tests check_22888001b60e_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第二十二条（节选）　开发区内的企业、事业单位，必须严格执行《中华人民共和国环境保护法》及有关法规，
办理程度核对
-/
def check_159c8e3f5e67_22 : Rule := ⟨"开发区内的企业、事业单位，", .quality, "严格", "执行《中华人民共和国环境保护法》及有关法规"⟩
theorem rule_159c8e3f5e67_22 (e : Evidence) :
    review check_159c8e3f5e67_22 e = .met ↔ fulfilled check_159c8e3f5e67_22 e :=
  met_iff check_159c8e3f5e67_22 e
example : tests check_159c8e3f5e67_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
