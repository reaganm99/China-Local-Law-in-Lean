import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第五十五条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参考资料。
并列行为核对
-/
def check_6d9f1df4566d_55 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参考资料"⟩
theorem rule_6d9f1df4566d_55 (e : Evidence) :
    review check_6d9f1df4566d_55 e = .met ↔ fulfilled check_6d9f1df4566d_55 e :=
  met_iff check_6d9f1df4566d_55 e
example : tests check_6d9f1df4566d_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二十七条（节选）　常务委员会举行会议，应当在会议举行七日前，将开会日期、建议议程通知常务委员会组成人员，并组织常务委员会组成人员围绕建议议程进行调查研究，
并列行为核对
-/
def check_1e6d29cf4ee6_27 : Rule := ⟨"常务委员会举行会议，", "在会议举行七日前，将开会日期、建议议程通知常务委员会组成人员", .none, "组织常务委员会组成人员围绕建议议程进行调查研究"⟩
theorem rule_1e6d29cf4ee6_27 (e : Evidence) :
    review check_1e6d29cf4ee6_27 e = .met ↔ fulfilled check_1e6d29cf4ee6_27 e :=
  met_iff check_1e6d29cf4ee6_27 e
example : tests check_1e6d29cf4ee6_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第二十条（节选）　业主对公示内容有异议的，筹备组应当研究处理并在首次业主大会会议召开前作出答复。
并列行为核对
-/
def check_09efb66b2d87_20 : Rule := ⟨"业主对公示内容有异议的，筹备组", "研究处理", .none, "在首次业主大会会议召开前作出答复"⟩
theorem rule_09efb66b2d87_20 (e : Evidence) :
    review check_09efb66b2d87_20 e = .met ↔ fulfilled check_09efb66b2d87_20 e :=
  met_iff check_09efb66b2d87_20 e
example : tests check_09efb66b2d87_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第十四条（节选）　博物馆应当依法设立、变更、终止，并依法办理登记和备案。
并列依据核对
-/
def check_088866b86a31_14 : Rule := ⟨"博物馆", "依法设立、变更、终止", .legalBasis "依法", "办理登记和备案"⟩
theorem rule_088866b86a31_14 (e : Evidence) :
    review check_088866b86a31_14 e = .met ↔ fulfilled check_088866b86a31_14 e :=
  met_iff check_088866b86a31_14 e
example : tests check_088866b86a31_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五十六条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告并附具征求意见的情况。
并列行为核对
-/
def check_24cb41f81f3e_56 : Rule := ⟨"组织编制机关", "向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具征求意见的情况"⟩
theorem rule_24cb41f81f3e_56 (e : Evidence) :
    review check_24cb41f81f3e_56 e = .met ↔ fulfilled check_24cb41f81f3e_56 e :=
  met_iff check_24cb41f81f3e_56 e
example : tests check_24cb41f81f3e_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第六十六条（节选）　市、旗县人民政府应当建立违法建设举报奖励制度并向社会公布违法建设举报电话。
并列公开核对
-/
def check_24cb41f81f3e_66 : Rule := ⟨"市、旗县人民政府", "建立违法建设举报奖励制度", .audience "向社会", "公布违法建设举报电话"⟩
theorem rule_24cb41f81f3e_66 (e : Evidence) :
    review check_24cb41f81f3e_66 e = .met ↔ fulfilled check_24cb41f81f3e_66 e :=
  met_iff check_24cb41f81f3e_66 e
example : tests check_24cb41f81f3e_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第十条（节选）　供水工程应当符合供水专项规划和年度建设计划，履行基本建设程序，并严格执行国家、自治区及有关行业技术标准和规范。
并列行为核对
-/
def check_b3d531296679_10 : Rule := ⟨"供水工程", "符合供水专项规划和年度建设计划，履行基本建设程序", .none, "严格执行国家、自治区及有关行业技术标准和规范"⟩
theorem rule_b3d531296679_10 (e : Evidence) :
    review check_b3d531296679_10 e = .met ↔ fulfilled check_b3d531296679_10 e :=
  met_iff check_b3d531296679_10 e
example : tests check_b3d531296679_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第十六条（节选）　因特殊情况确需连接的，应当经供水企业同意，并在管道连接处采取必要的防护措施。
并列行为核对
-/
def check_b3d531296679_16 : Rule := ⟨"因特殊情况确需连接的，", "经供水企业同意", .none, "在管道连接处采取必要的防护措施"⟩
theorem rule_b3d531296679_16 (e : Evidence) :
    review check_b3d531296679_16 e = .met ↔ fulfilled check_b3d531296679_16 e :=
  met_iff check_b3d531296679_16 e
example : tests check_b3d531296679_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第三十二条（节选）　供热单位向热用户收取热费时，应当直接向最终用户收取，并在热用户较为集中的地点设立收费点，
并列行为核对
-/
def check_56ef24c27cfe_32 : Rule := ⟨"供热单位向热用户收取热费时，", "直接向最终用户收取", .none, "在热用户较为集中的地点设立收费点"⟩
theorem rule_56ef24c27cfe_32 (e : Evidence) :
    review check_56ef24c27cfe_32 e = .met ↔ fulfilled check_56ef24c27cfe_32 e :=
  met_iff check_56ef24c27cfe_32 e
example : tests check_56ef24c27cfe_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三十五条（节选）　敷设通讯电缆、光缆、输电、燃气、热力、供水排水管道，设置围栏、广告牌等城市各类建设施工项目影响城市绿地及其设施的，建设单位应当在施工前会同城市绿化主管部门确定保护措施，并严格按照保护措施施工。
并列行为核对
-/
def check_e4c762e9c138_35 : Rule := ⟨"敷设通讯电缆、光缆、输电、燃气、热力、供水排水管道，设置围栏、广告牌等城市各类建设施工项目影响城市绿地及其设施的，建设单位", "在施工前会同城市绿化主管部门确定保护措施", .none, "严格按照保护措施施工"⟩
theorem rule_e4c762e9c138_35 (e : Evidence) :
    review check_e4c762e9c138_35 e = .met ↔ fulfilled check_e4c762e9c138_35 e :=
  met_iff check_e4c762e9c138_35 e
example : tests check_e4c762e9c138_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十六条（节选）　规划道路红线与建筑物外缘之间的开放式场地，其产权单位应当按照城市道路设施的标准进行养护和管理，并接受市市政设施管理部门的监督管理。
并列行为核对
-/
def check_096d2dc21377_16 : Rule := ⟨"规划道路红线与建筑物外缘之间的开放式场地，其产权单位", "按照城市道路设施的标准进行养护和管理", .none, "接受市市政设施管理部门的监督管理"⟩
theorem rule_096d2dc21377_16 (e : Evidence) :
    review check_096d2dc21377_16 e = .met ↔ fulfilled check_096d2dc21377_16 e :=
  met_iff check_096d2dc21377_16 e
example : tests check_096d2dc21377_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第二十八条（节选）　在已建成的城市道路设施上增设、迁移交通设施、管线等各种公共设施，应当经市市政设施管理部门批准，并在城市道路扩建、改建、维修时无条件及时拆除、迁移。
并列行为核对
-/
def check_096d2dc21377_28 : Rule := ⟨"在已建成的城市道路设施上增设、迁移交通设施、管线等各种公共设施，", "经市市政设施管理部门批准", .none, "在城市道路扩建、改建、维修时无条件及时拆除、迁移"⟩
theorem rule_096d2dc21377_28 (e : Evidence) :
    review check_096d2dc21377_28 e = .met ↔ fulfilled check_096d2dc21377_28 e :=
  met_iff check_096d2dc21377_28 e
example : tests check_096d2dc21377_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第二十二条（节选）　在本市使用的非道路移动机械应当按照国家、自治区有关规定编码，并登记基本信息、污染控制技术信息、排放检验信息等。
并列行为核对
-/
def check_27e40f54ab2c_22 : Rule := ⟨"在本市使用的非道路移动机械", "按照国家、自治区有关规定编码", .none, "登记基本信息、污染控制技术信息、排放检验信息等"⟩
theorem rule_27e40f54ab2c_22 (e : Evidence) :
    review check_27e40f54ab2c_22 e = .met ↔ fulfilled check_27e40f54ab2c_22 e :=
  met_iff check_27e40f54ab2c_22 e
example : tests check_27e40f54ab2c_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第二十八条（节选）　公共服务机构、公共场所和公共交通工具应当为残疾人提供语音和文字提示、手语、盲文等信息交流服务，并提供优先服务和辅助性服务。
并列行为核对
-/
def check_b0f34160bb11_28 : Rule := ⟨"公共服务机构、公共场所和公共交通工具", "为残疾人提供语音和文字提示、手语、盲文等信息交流服务", .none, "提供优先服务和辅助性服务"⟩
theorem rule_b0f34160bb11_28 (e : Evidence) :
    review check_b0f34160bb11_28 e = .met ↔ fulfilled check_b0f34160bb11_28 e :=
  met_iff check_b0f34160bb11_28 e
example : tests check_b0f34160bb11_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第十二条（节选）　旗县区人民政府应当划定封山禁牧范围并向社会公告，
并列公开核对
-/
def check_15edd20c3e19_12 : Rule := ⟨"旗县区人民政府", "划定封山禁牧范围", .audience "向社会", "公告"⟩
theorem rule_15edd20c3e19_12 (e : Evidence) :
    review check_15edd20c3e19_12 e = .met ↔ fulfilled check_15edd20c3e19_12 e :=
  met_iff check_15edd20c3e19_12 e
example : tests check_15edd20c3e19_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第十四条（节选）　地下水取用水总量和水位应当符合控制指标要求，并符合地下水管理单元取用水总量和水位控制指标要求；
并列行为核对
-/
def check_254c8a2a0995_14 : Rule := ⟨"地下水取用水总量和水位", "符合控制指标要求", .none, "符合地下水管理单元取用水总量和水位控制指标要求"⟩
theorem rule_254c8a2a0995_14 (e : Evidence) :
    review check_254c8a2a0995_14 e = .met ↔ fulfilled check_254c8a2a0995_14 e :=
  met_iff check_254c8a2a0995_14 e
example : tests check_254c8a2a0995_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第十二条（节选）　在湿地范围内依法从事旅游、种植、畜牧、水产养殖等利用活动，应当充分考虑湿地资源承载能力，严格遵循水禽迁徙和湿地植物生长规律，避免改变湿地的自然状况和野生动物栖息环境，并采取措施减轻对湿地生态功能的不利影响。
并列行为核对
-/
def check_73999f8dd6fe_12 : Rule := ⟨"在湿地范围内依法从事旅游、种植、畜牧、水产养殖等利用活动，", "充分考虑湿地资源承载能力，严格遵循水禽迁徙和湿地植物生长规律，避免改变湿地的自然状况和野生动物栖息环境", .none, "采取措施减轻对湿地生态功能的不利影响"⟩
theorem rule_73999f8dd6fe_12 (e : Evidence) :
    review check_73999f8dd6fe_12 e = .met ↔ fulfilled check_73999f8dd6fe_12 e :=
  met_iff check_73999f8dd6fe_12 e
example : tests check_73999f8dd6fe_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第十六条（节选）　从事燃气经营的企业，应当依法取得燃气经营许可证，并在许可的范围内从事燃气经营活动。
并列行为核对
-/
def check_88d370355f8e_16 : Rule := ⟨"从事燃气经营的企业，", "依法取得燃气经营许可证", .none, "在许可的范围内从事燃气经营活动"⟩
theorem rule_88d370355f8e_16 (e : Evidence) :
    review check_88d370355f8e_16 e = .met ↔ fulfilled check_88d370355f8e_16 e :=
  met_iff check_88d370355f8e_16 e
example : tests check_88d370355f8e_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第十一条（节选）　广播、电视、报刊、网络等各类媒体应当开展社会治理公益宣传，并对社会治理做好舆论宣传引导。
并列行为核对
-/
def check_926fa9078f70_11 : Rule := ⟨"广播、电视、报刊、网络等各类媒体", "开展社会治理公益宣传", .none, "对社会治理做好舆论宣传引导"⟩
theorem rule_926fa9078f70_11 (e : Evidence) :
    review check_926fa9078f70_11 e = .met ↔ fulfilled check_926fa9078f70_11 e :=
  met_iff check_926fa9078f70_11 e
example : tests check_926fa9078f70_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十五条（节选）　市科学技术行政部门应当根据本市科学技术发展状况，每年确定财政性科学技术资金支持的重点领域，并向社会公布，
并列公开核对
-/
def check_adc4bb2b4d44_25 : Rule := ⟨"市科学技术行政部门", "根据本市科学技术发展状况，每年确定财政性科学技术资金支持的重点领域", .audience "向社会", "公布"⟩
theorem rule_adc4bb2b4d44_25 (e : Evidence) :
    review check_adc4bb2b4d44_25 e = .met ↔ fulfilled check_adc4bb2b4d44_25 e :=
  met_iff check_adc4bb2b4d44_25 e
example : tests check_adc4bb2b4d44_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十七条（节选）　在制定农业节水灌溉规划时，应当征求同级发展改革、自然资源、林业和草原等主管部门的意见，报本级人民政府审核，并报上一级人民政府主管部门批准。
并列行为核对
-/
def check_f1a076bad943_27 : Rule := ⟨"在制定农业节水灌溉规划时，", "征求同级发展改革、自然资源、林业和草原等主管部门的意见，报本级人民政府审核", .none, "报上一级人民政府主管部门批准"⟩
theorem rule_f1a076bad943_27 (e : Evidence) :
    review check_f1a076bad943_27 e = .met ↔ fulfilled check_f1a076bad943_27 e :=
  met_iff check_f1a076bad943_27 e
example : tests check_f1a076bad943_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十八条（节选）　市、旗县区人民政府水行政、农牧主管部门应当依据批准的农业节水灌溉规划，会同有关部门和地区制定农业节水灌溉年度实施计划，报本级人民政府批准，并报上一级人民政府主管部门备案。
并列行为核对
-/
def check_f1a076bad943_28 : Rule := ⟨"市、旗县区人民政府水行政、农牧主管部门", "依据批准的农业节水灌溉规划，会同有关部门和地区制定农业节水灌溉年度实施计划，报本级人民政府批准", .none, "报上一级人民政府主管部门备案"⟩
theorem rule_f1a076bad943_28 (e : Evidence) :
    review check_f1a076bad943_28 e = .met ↔ fulfilled check_f1a076bad943_28 e :=
  met_iff check_f1a076bad943_28 e
example : tests check_f1a076bad943_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十条（节选）　市、区人民政府工作部门应当主动参与和支持基层治理工作，为街道办事处依法履职、赋能增效创造条件，开展工作提供支持，并按照各自职责，
并列行为核对
-/
def check_f0d140b1bfe4_40 : Rule := ⟨"市、区人民政府工作部门", "主动参与和支持基层治理工作，为街道办事处依法履职、赋能增效创造条件，开展工作提供支持", .none, "按照各自职责"⟩
theorem rule_f0d140b1bfe4_40 (e : Evidence) :
    review check_f0d140b1bfe4_40 e = .met ↔ fulfilled check_f0d140b1bfe4_40 e :=
  met_iff check_f0d140b1bfe4_40 e
example : tests check_f0d140b1bfe4_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
