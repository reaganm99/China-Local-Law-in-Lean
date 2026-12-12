import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第二十五条（节选）　专门委员会组织的视察、检查、调查活动，市政府、市人民法院及市人民检察院相关的职能部门，应当认真对待，积极配合，回答并提供真实情况。
并列行为核对
-/
def check_64dc60b689b6_25 : Rule := ⟨"专门委员会组织的视察、检查、调查活动，市政府、市人民法院及市人民检察院相关的职能部门，", "认真对待，积极配合，回答", .none, "提供真实情况"⟩
theorem rule_64dc60b689b6_25 (e : Evidence) :
    review check_64dc60b689b6_25 e = .met ↔ fulfilled check_64dc60b689b6_25 e :=
  met_iff check_64dc60b689b6_25 e
example : tests check_64dc60b689b6_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第三十三条（节选）　价格主管部门在确定和调整热价标准时，应当开展价格、成本调查、专家论证、公平竞争审查、社会风险评估，并听取热用户、供热经营企业和市供热主管部门等有关方面的意见，
并列行为核对
-/
def check_2e87e7ba3a0c_33 : Rule := ⟨"价格主管部门在确定和调整热价标准时，", "开展价格、成本调查、专家论证、公平竞争审查、社会风险评估", .none, "听取热用户、供热经营企业和市供热主管部门等有关方面的意见"⟩
theorem rule_2e87e7ba3a0c_33 (e : Evidence) :
    review check_2e87e7ba3a0c_33 e = .met ↔ fulfilled check_2e87e7ba3a0c_33 e :=
  met_iff check_2e87e7ba3a0c_33 e
example : tests check_2e87e7ba3a0c_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第十一条（节选）　确需进行封闭的庭院，应当建设通透性围栏，并在围栏内外进行绿化建设。
并列行为核对
-/
def check_64316005f936_11 : Rule := ⟨"确需进行封闭的庭院，", "建设通透性围栏", .none, "在围栏内外进行绿化建设"⟩
theorem rule_64316005f936_11 (e : Evidence) :
    review check_64316005f936_11 e = .met ↔ fulfilled check_64316005f936_11 e :=
  met_iff check_64316005f936_11 e
example : tests check_64316005f936_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第五十三条（节选）　旅行社应当租用具有车辆（船舶）营运许可证的车（船），并对驾驶和乘务人员进行安全和服务质量教育。
并列行为核对
-/
def check_ef06595ad1cd_53 : Rule := ⟨"旅行社", "租用具有车辆（船舶）营运许可证的车（船）", .none, "对驾驶和乘务人员进行安全和服务质量教育"⟩
theorem rule_ef06595ad1cd_53 (e : Evidence) :
    review check_ef06595ad1cd_53 e = .met ↔ fulfilled check_ef06595ad1cd_53 e :=
  met_iff check_ef06595ad1cd_53 e
example : tests check_ef06595ad1cd_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第八条（节选）　市、县级人民政府应当设立综合档案馆，负责收集、保管、整理本行政区域内的各种门类、载体的档案，建立档案信息资源管理数据库和档案信息查询平台，并依法向社会提供服务。
并列依据核对
-/
def check_b19f1ba95a1e_8 : Rule := ⟨"市、县级人民政府", "设立综合档案馆，负责收集、保管、整理本行政区域内的各种门类、载体的档案，建立档案信息资源管理数据库和档案信息查询平台", .legalBasis "依法", "向社会提供服务"⟩
theorem rule_b19f1ba95a1e_8 (e : Evidence) :
    review check_b19f1ba95a1e_8 e = .met ↔ fulfilled check_b19f1ba95a1e_8 e :=
  met_iff check_b19f1ba95a1e_8 e
example : tests check_b19f1ba95a1e_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第十七条（节选）　市、县级党政机关获得上级奖励的证书、奖牌、奖杯、锦旗，外国各类组织赠送的重要纪念品等实物，应当拍照归档，并将目录及时报送本级综合档案馆。
并列行为核对
-/
def check_b19f1ba95a1e_17 : Rule := ⟨"市、县级党政机关获得上级奖励的证书、奖牌、奖杯、锦旗，外国各类组织赠送的重要纪念品等实物，", "拍照归档", .none, "将目录及时报送本级综合档案馆"⟩
theorem rule_b19f1ba95a1e_17 (e : Evidence) :
    review check_b19f1ba95a1e_17 e = .met ↔ fulfilled check_b19f1ba95a1e_17 e :=
  met_iff check_b19f1ba95a1e_17 e
example : tests check_b19f1ba95a1e_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二十九条（节选）　市、县（市）区政府教育督导部门应当依法对民办学校实行督导，每年度定期组织对民办学校的办学水平、教育教学质量进行评估，并且将结果向社会公布。
并列行为核对
-/
def check_a3f4c0a03ef0_29 : Rule := ⟨"市、县（市）区政府教育督导部门", "依法对民办学校实行督导，每年度定期组织对民办学校的办学水平、教育教学质量进行评估", .none, "将结果向社会公布"⟩
theorem rule_a3f4c0a03ef0_29 (e : Evidence) :
    review check_a3f4c0a03ef0_29 e = .met ↔ fulfilled check_a3f4c0a03ef0_29 e :=
  met_iff check_a3f4c0a03ef0_29 e
example : tests check_a3f4c0a03ef0_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十九条（节选）　市、县（市）、区人民政府应当依法组织开展河道确权及划界工作，划定河道管理范围和保护范围，并向社会公布。
并列公开核对
-/
def check_1730cf77969b_19 : Rule := ⟨"市、县（市）、区人民政府", "依法组织开展河道确权及划界工作，划定河道管理范围和保护范围", .audience "向社会", "公布"⟩
theorem rule_1730cf77969b_19 (e : Evidence) :
    review check_1730cf77969b_19 e = .met ↔ fulfilled check_1730cf77969b_19 e :=
  met_iff check_1730cf77969b_19 e
example : tests check_1730cf77969b_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第十一条（节选）　取得烟草专卖零售许可证的单位和个人必须在烟草专卖零售许可证注明的地点经营，并将烟草专卖零售许可证摆放在其经营场所内的指定位置。
并列行为核对
-/
def check_6625d9a90b9b_11 : Rule := ⟨"取得烟草专卖零售许可证的单位和个人", "在烟草专卖零售许可证注明的地点经营", .none, "将烟草专卖零售许可证摆放在其经营场所内的指定位置"⟩
theorem rule_6625d9a90b9b_11 (e : Evidence) :
    review check_6625d9a90b9b_11 e = .met ↔ fulfilled check_6625d9a90b9b_11 e :=
  met_iff check_6625d9a90b9b_11 e
example : tests check_6625d9a90b9b_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第三十二条（节选）　被监督考核单位应当配合监督考核工作，按照要求提供相关资料，并对存在的问题及时整改。
并列行为核对
-/
def check_331f7a43daa4_32 : Rule := ⟨"被监督考核单位", "配合监督考核工作，按照要求提供相关资料", .none, "对存在的问题及时整改"⟩
theorem rule_331f7a43daa4_32 (e : Evidence) :
    review check_331f7a43daa4_32 e = .met ↔ fulfilled check_331f7a43daa4_32 e :=
  met_iff check_331f7a43daa4_32 e
example : tests check_331f7a43daa4_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十一条（节选）　实施自行管理的，业主、业主委员会应当在街道办事处（乡镇人民政府）的组织、监督、指导下，制定自行管理规约，并报街道办事处（乡镇人民政府）备案。
并列行为核对
-/
def check_eb7a7c354e0f_51 : Rule := ⟨"实施自行管理的，业主、业主委员会", "在街道办事处（乡镇人民政府）的组织、监督、指导下，制定自行管理规约", .none, "报街道办事处（乡镇人民政府）备案"⟩
theorem rule_eb7a7c354e0f_51 (e : Evidence) :
    review check_eb7a7c354e0f_51 e = .met ↔ fulfilled check_eb7a7c354e0f_51 e :=
  met_iff check_eb7a7c354e0f_51 e
example : tests check_eb7a7c354e0f_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十三条（节选）　市、县（市）物业行政主管部门应当委托所在地一家商业银行，作为辖区内物业专项维修资金的专户管理银行，并在专户管理银行开立物业专项维修资金专户。
并列行为核对
-/
def check_eb7a7c354e0f_73 : Rule := ⟨"市、县（市）物业行政主管部门", "委托所在地一家商业银行，作为辖区内物业专项维修资金的专户管理银行", .none, "在专户管理银行开立物业专项维修资金专户"⟩
theorem rule_eb7a7c354e0f_73 (e : Evidence) :
    review check_eb7a7c354e0f_73 e = .met ↔ fulfilled check_eb7a7c354e0f_73 e :=
  met_iff check_eb7a7c354e0f_73 e
example : tests check_eb7a7c354e0f_73 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第六条（节选）　电梯安装、改造、修理、销售、使用单位及其主要负责人应当对其安装、改造、修理、销售、使用的电梯安全负责，依法建立并落实电梯安全责任制度。
并列行为核对
-/
def check_757531087719_6 : Rule := ⟨"电梯安装、改造、修理、销售、使用单位及其主要负责人", "对其安装、改造、修理、销售、使用的电梯安全负责，依法建立", .none, "落实电梯安全责任制度"⟩
theorem rule_757531087719_6 (e : Evidence) :
    review check_757531087719_6 e = .met ↔ fulfilled check_757531087719_6 e :=
  met_iff check_757531087719_6 e
example : tests check_757531087719_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第十一条（节选）　电梯制造单位委托其他单位进行电梯安装、改造、修理的，应当对其安装、改造、修理进行安全指导和监控，并按照安全技术规范的要求进行校验和调试，
并列行为核对
-/
def check_757531087719_11 : Rule := ⟨"电梯制造单位委托其他单位进行电梯安装、改造、修理的，", "对其安装、改造、修理进行安全指导和监控", .none, "按照安全技术规范的要求进行校验和调试"⟩
theorem rule_757531087719_11 (e : Evidence) :
    review check_757531087719_11 e = .met ↔ fulfilled check_757531087719_11 e :=
  met_iff check_757531087719_11 e
example : tests check_757531087719_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第二十五条（节选）　电梯检验、检测人员实施电梯检验、检测作业，应当按照规定的记录格式和填写要求，如实、规范记录检验、检测情况，并对检验、检测过程进行全程音像记录。
并列行为核对
-/
def check_757531087719_25 : Rule := ⟨"电梯检验、检测人员实施电梯检验、检测作业，", "按照规定的记录格式和填写要求，如实、规范记录检验、检测情况", .none, "对检验、检测过程进行全程音像记录"⟩
theorem rule_757531087719_25 (e : Evidence) :
    review check_757531087719_25 e = .met ↔ fulfilled check_757531087719_25 e :=
  met_iff check_757531087719_25 e
example : tests check_757531087719_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第三十条（节选）　市、县（市、区）人民政府及其市场监督管理部门应当依法组织制定电梯事故应急预案，并纳入相应的应急处置与救援体系，
并列行为核对
-/
def check_757531087719_30 : Rule := ⟨"市、县（市、区）人民政府及其市场监督管理部门", "依法组织制定电梯事故应急预案", .none, "纳入相应的应急处置与救援体系"⟩
theorem rule_757531087719_30 (e : Evidence) :
    review check_757531087719_30 e = .met ↔ fulfilled check_757531087719_30 e :=
  met_iff check_757531087719_30 e
example : tests check_757531087719_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第六条（节选）　市、县级人民政府及其科学技术行政主管部门应当引导和扶持企业成为科学技术创新的主体，鼓励企业根据市场需要和行业特点，在科学技术投入、技术改造、新产品开发、人才培养、提高职工素质和技术标准、质量指标等方面制订具体规划并组织实施，
并列行为核对
-/
def check_86bf61c1e355_6 : Rule := ⟨"市、县级人民政府及其科学技术行政主管部门", "引导和扶持企业成为科学技术创新的主体，鼓励企业根据市场需要和行业特点，在科学技术投入、技术改造、新产品开发、人才培养、提高职工素质和技术标准、质量指标等方面制订具体规划", .none, "组织实施"⟩
theorem rule_86bf61c1e355_6 (e : Evidence) :
    review check_86bf61c1e355_6 e = .met ↔ fulfilled check_86bf61c1e355_6 e :=
  met_iff check_86bf61c1e355_6 e
example : tests check_86bf61c1e355_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第十一条（节选）　采取承包、租赁、股份制等方式经营与防洪有关水利工程的，经营者必须服从水行政主管部门的统一管理和防汛调度，保证工程的安全运行和防汛、排水等原设计功能，并将防洪责任纳入合同。
并列行为核对
-/
def check_79a6d7b4b86b_11 : Rule := ⟨"采取承包、租赁、股份制等方式经营与防洪有关水利工程的，经营者", "服从水行政主管部门的统一管理和防汛调度，保证工程的安全运行和防汛、排水等原设计功能", .none, "将防洪责任纳入合同"⟩
theorem rule_79a6d7b4b86b_11 (e : Evidence) :
    review check_79a6d7b4b86b_11 e = .met ↔ fulfilled check_79a6d7b4b86b_11 e :=
  met_iff check_79a6d7b4b86b_11 e
example : tests check_79a6d7b4b86b_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
