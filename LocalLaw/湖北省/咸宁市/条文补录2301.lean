import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十一条（节选）　编制立法规划和立法计划，应当深入开展调查研究，认真研究人民代表大会代表议案和建议，征求市人民政府、市监察委员会、市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会和有关机关、团体、组织的立法建议，并向社会公开征集立法建议。
并列公开核对
-/
def check_e2c60e2ae236_11 : Rule := ⟨"编制立法规划和立法计划，", "深入开展调查研究，认真研究人民代表大会代表议案和建议，征求市人民政府、市监察委员会、市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会和有关机关、团体、组织的立法建议", .audience "向社会", "公开征集立法建议"⟩
theorem rule_e2c60e2ae236_11 (e : Evidence) :
    review check_e2c60e2ae236_11 e = .met ↔ fulfilled check_e2c60e2ae236_11 e :=
  met_iff check_e2c60e2ae236_11 e
example : tests check_e2c60e2ae236_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十五条（节选）　法规案未能按时提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_e2c60e2ae236_15 : Rule := ⟨"法规案未能按时提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_e2c60e2ae236_15 (e : Evidence) :
    review check_e2c60e2ae236_15 e = .met ↔ fulfilled check_e2c60e2ae236_15 e :=
  met_iff check_e2c60e2ae236_15 e
example : tests check_e2c60e2ae236_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第五十四条（节选）　提案人提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_e2c60e2ae236_54 : Rule := ⟨"提案人提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_e2c60e2ae236_54 (e : Evidence) :
    review check_e2c60e2ae236_54 e = .met ↔ fulfilled check_e2c60e2ae236_54 e :=
  met_iff check_e2c60e2ae236_54 e
example : tests check_e2c60e2ae236_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第五十九条（节选）　法规通过后，有关法规实施机关应当起草法规实施工作方案，明确责任主体、工作任务、完成时限等内容，并征求法制委员会、有关专门委员会、常务委员会工作机构和有关部门、单位的意见，
并列行为核对
-/
def check_e2c60e2ae236_59 : Rule := ⟨"法规通过后，有关法规实施机关", "起草法规实施工作方案，明确责任主体、工作任务、完成时限等内容", .none, "征求法制委员会、有关专门委员会、常务委员会工作机构和有关部门、单位的意见"⟩
theorem rule_e2c60e2ae236_59 (e : Evidence) :
    review check_e2c60e2ae236_59 e = .met ↔ fulfilled check_e2c60e2ae236_59 e :=
  met_iff check_e2c60e2ae236_59 e
example : tests check_e2c60e2ae236_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第十三条（节选）　探矿权人应当在勘查许可证核定的范围内开展地热资源勘探活动，接受市、县（市、区）人民政府国土资源行政主管部门的监督、检查，并提交勘探报告。
并列行为核对
-/
def check_78057e6cea68_13 : Rule := ⟨"探矿权人", "在勘查许可证核定的范围内开展地热资源勘探活动，接受市、县（市、区）人民政府国土资源行政主管部门的监督、检查", .none, "提交勘探报告"⟩
theorem rule_78057e6cea68_13 (e : Evidence) :
    review check_78057e6cea68_13 e = .met ↔ fulfilled check_78057e6cea68_13 e :=
  met_iff check_78057e6cea68_13 e
example : tests check_78057e6cea68_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第十八条（节选）　新建、改建与开采地热资源有关的工程，应当经市、县（市、区）人民政府国土资源行政主管部门同意，并依法报城乡规划、住房和城乡建设等相关部门批准。
并列依据核对
-/
def check_78057e6cea68_18 : Rule := ⟨"新建、改建与开采地热资源有关的工程，", "经市、县（市、区）人民政府国土资源行政主管部门同意", .legalBasis "依法", "报城乡规划、住房和城乡建设等相关部门批准"⟩
theorem rule_78057e6cea68_18 (e : Evidence) :
    review check_78057e6cea68_18 e = .met ↔ fulfilled check_78057e6cea68_18 e :=
  met_iff check_78057e6cea68_18 e
example : tests check_78057e6cea68_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十二条（节选）　开发利用地热资源应当按照国家技术标准安装计量设施，并保证计量设施正常运行。
并列行为核对
-/
def check_78057e6cea68_22 : Rule := ⟨"开发利用地热资源", "按照国家技术标准安装计量设施", .none, "保证计量设施正常运行"⟩
theorem rule_78057e6cea68_22 (e : Evidence) :
    review check_78057e6cea68_22 e = .met ↔ fulfilled check_78057e6cea68_22 e :=
  met_iff check_78057e6cea68_22 e
example : tests check_78057e6cea68_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第四十六条（节选）　市、县（市、区）精神文明建设指导机构的办事机构应当会同同级人民政府有关部门，建立健全文明行为促进工作记录制度，对受到表彰奖励的文明行为和受到行政处罚的不文明行为进行记录，并依法纳入社会信用信息服务平台。
并列依据核对
-/
def check_fadb820f5d6d_46 : Rule := ⟨"市、县（市、区）精神文明建设指导机构的办事机构", "会同同级人民政府有关部门，建立健全文明行为促进工作记录制度，对受到表彰奖励的文明行为和受到行政处罚的不文明行为进行记录", .legalBasis "依法", "纳入社会信用信息服务平台"⟩
theorem rule_fadb820f5d6d_46 (e : Evidence) :
    review check_fadb820f5d6d_46 e = .met ↔ fulfilled check_fadb820f5d6d_46 e :=
  met_iff check_fadb820f5d6d_46 e
example : tests check_fadb820f5d6d_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第十八条（节选）　加装电梯工程竣工验收合格后，实施主体应当按照规定报县（市、区）人民政府城乡建设等部门备案，并向城建档案管理机构移交相关建设工程档案。
并列行为核对
-/
def check_d9457914818a_18 : Rule := ⟨"加装电梯工程竣工验收合格后，实施主体", "按照规定报县（市、区）人民政府城乡建设等部门备案", .none, "向城建档案管理机构移交相关建设工程档案"⟩
theorem rule_d9457914818a_18 (e : Evidence) :
    review check_d9457914818a_18 e = .met ↔ fulfilled check_d9457914818a_18 e :=
  met_iff check_d9457914818a_18 e
example : tests check_d9457914818a_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第二十四条（节选）　市人民政府住房主管部门应当提供既有住宅加装电梯相关协议示范文本，制定加装电梯费用分摊、初步审查等指导意见，编制加装电梯工作指南和工程技术导则，并向社会公布。
并列公开核对
-/
def check_d9457914818a_24 : Rule := ⟨"市人民政府住房主管部门", "提供既有住宅加装电梯相关协议示范文本，制定加装电梯费用分摊、初步审查等指导意见，编制加装电梯工作指南和工程技术导则", .audience "向社会", "公布"⟩
theorem rule_d9457914818a_24 (e : Evidence) :
    review check_d9457914818a_24 e = .met ↔ fulfilled check_d9457914818a_24 e :=
  met_iff check_d9457914818a_24 e
example : tests check_d9457914818a_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当对符合条件的既有住宅加装电梯给予财政补贴，并将财政补贴资金纳入本级财政预算。
并列行为核对
-/
def check_d9457914818a_25 : Rule := ⟨"市、县（市、区）人民政府", "对符合条件的既有住宅加装电梯给予财政补贴", .none, "将财政补贴资金纳入本级财政预算"⟩
theorem rule_d9457914818a_25 (e : Evidence) :
    review check_d9457914818a_25 e = .met ↔ fulfilled check_d9457914818a_25 e :=
  met_iff check_d9457914818a_25 e
example : tests check_d9457914818a_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
