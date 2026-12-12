import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第七条（节选）　县（市、区）、乡镇人民政府应当建立乡村清洁监督举报制度，设立并公布举报信箱、投诉电话和其他联系方式，
并列行为核对
-/
def check_72bb4eca39cd_7 : Rule := ⟨"县（市、区）、乡镇人民政府", "建立乡村清洁监督举报制度，设立", .none, "公布举报信箱、投诉电话和其他联系方式"⟩
theorem rule_72bb4eca39cd_7 (e : Evidence) :
    review check_72bb4eca39cd_7 e = .met ↔ fulfilled check_72bb4eca39cd_7 e :=
  met_iff check_72bb4eca39cd_7 e
example : tests check_72bb4eca39cd_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第十五条（节选）　设区的市、县级人民政府应当根据自治区人民政府核定的重点水污染物排放总量控制指标，组织制定并实施本行政区域的重点水污染物排放总量控制实施方案，
并列行为核对
-/
def check_3d2ad24e5d8b_15 : Rule := ⟨"设区的市、县级人民政府", "根据自治区人民政府核定的重点水污染物排放总量控制指标，组织制定", .none, "实施本行政区域的重点水污染物排放总量控制实施方案"⟩
theorem rule_3d2ad24e5d8b_15 (e : Evidence) :
    review check_3d2ad24e5d8b_15 e = .met ↔ fulfilled check_3d2ad24e5d8b_15 e :=
  met_iff check_3d2ad24e5d8b_15 e
example : tests check_3d2ad24e5d8b_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第三十四条（节选）　高速公路服务区、机场等相对封闭区域未接入城镇污水管网的，应当建设相应的污水处理设施，并保证污水处理设施正常运行，
并列行为核对
-/
def check_3d2ad24e5d8b_34 : Rule := ⟨"高速公路服务区、机场等相对封闭区域未接入城镇污水管网的，", "建设相应的污水处理设施", .none, "保证污水处理设施正常运行"⟩
theorem rule_3d2ad24e5d8b_34 (e : Evidence) :
    review check_3d2ad24e5d8b_34 e = .met ↔ fulfilled check_3d2ad24e5d8b_34 e :=
  met_iff check_3d2ad24e5d8b_34 e
example : tests check_3d2ad24e5d8b_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第三十八条（节选）　工业集聚区应当配套建设相应的污水集中处理设施，安装自动监测设备，与生态环境主管部门的监控平台联网，并保证监测设备正常运行。
并列行为核对
-/
def check_3d2ad24e5d8b_38 : Rule := ⟨"工业集聚区", "配套建设相应的污水集中处理设施，安装自动监测设备，与生态环境主管部门的监控平台联网", .none, "保证监测设备正常运行"⟩
theorem rule_3d2ad24e5d8b_38 (e : Evidence) :
    review check_3d2ad24e5d8b_38 e = .met ↔ fulfilled check_3d2ad24e5d8b_38 e :=
  met_iff check_3d2ad24e5d8b_38 e
example : tests check_3d2ad24e5d8b_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第四十七条（节选）　各级人民政府应当统筹规划建设农村环境基础设施并保障其正常运行，
并列行为核对
-/
def check_3d2ad24e5d8b_47 : Rule := ⟨"各级人民政府", "统筹规划建设农村环境基础设施", .none, "保障其正常运行"⟩
theorem rule_3d2ad24e5d8b_47 (e : Evidence) :
    review check_3d2ad24e5d8b_47 e = .met ↔ fulfilled check_3d2ad24e5d8b_47 e :=
  met_iff check_3d2ad24e5d8b_47 e
example : tests check_3d2ad24e5d8b_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第十一条（节选）　生态文明建设规划和实施方案应当根据国民经济和社会发展规划、国土空间规划编制，并落实上级生态文明建设规划要求。
并列行为核对
-/
def check_d8d4949f1a9a_11 : Rule := ⟨"生态文明建设规划和实施方案", "根据国民经济和社会发展规划、国土空间规划编制", .none, "落实上级生态文明建设规划要求"⟩
theorem rule_d8d4949f1a9a_11 (e : Evidence) :
    review check_d8d4949f1a9a_11 e = .met ↔ fulfilled check_d8d4949f1a9a_11 e :=
  met_iff check_d8d4949f1a9a_11 e
example : tests check_d8d4949f1a9a_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_0c4bde179be1_44 : Rule := ⟨"列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_0c4bde179be1_44 (e : Evidence) :
    review check_0c4bde179be1_44 e = .met ↔ fulfilled check_0c4bde179be1_44 e :=
  met_iff check_0c4bde179be1_44 e
example : tests check_0c4bde179be1_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第十九条（节选）　设区的市、县级人民政府根据饮用水水源开采年限、水质状况以及供水变化等具体情况，确需对饮用水水源保护区进行调整的，应当按照饮用水水源地确定和保护区划定的程序进行，并报有批准权的人民政府批准后公布。
并列行为核对
-/
def check_7196138b4e4e_19 : Rule := ⟨"设区的市、县级人民政府根据饮用水水源开采年限、水质状况以及供水变化等具体情况，确需对饮用水水源保护区进行调整的，", "按照饮用水水源地确定和保护区划定的程序进行", .none, "报有批准权的人民政府批准后公布"⟩
theorem rule_7196138b4e4e_19 (e : Evidence) :
    review check_7196138b4e4e_19 e = .met ↔ fulfilled check_7196138b4e4e_19 e :=
  met_iff check_7196138b4e4e_19 e
example : tests check_7196138b4e4e_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
