import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第四十九条（节选）　单位或者个人骗取专利资助、奖励的，由实施资助、奖励的行政机关采取下列方式处理：（一）追回资助的资金，撤销授予的奖励；（二）五年内不再受理其提出的专利资助、专利奖励申请；（三）向社会公示骗取专利资助、奖励的不良信用信息。
连续编号分项核对·列举事项的分项归属
-/
def check_f5980266d9bc_49 : Rule :=
  ⟨"单位或者个人骗取专利资助、奖励的，由实施资助、奖励的行政机关采取下列方式处理：", .candidate, ["追回资助的资金，撤销授予的奖励", "五年内不再受理其提出的专利资助、专利奖励申请", "向社会公示骗取专利资助、奖励的不良信用信息"]⟩
theorem rule_f5980266d9bc_49 (e : Evidence) :
    confirmed check_f5980266d9bc_49 e = true ↔ e.sameCase = true ∧ e.common check_f5980266d9bc_49.head = .yes ∧
      (∃ s ∈ check_f5980266d9bc_49.items, matched check_f5980266d9bc_49 e s = true) ∧
      (requiresAll check_f5980266d9bc_49.mode = true → ∀ s ∈ check_f5980266d9bc_49.items, accounted check_f5980266d9bc_49 e s = true) :=
  confirmed_iff check_f5980266d9bc_49 e
set_option maxRecDepth 4096 in
example : tests check_f5980266d9bc_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第四条（节选）　省人民代表大会就下列事项制定法规：（一）法律规定由省人民代表大会制定法规的事项；（二）本行政区域特别重大的事项；（三）涉及省人民代表大会职权及其工作规则的事项；（四）省人民代表大会认为应当由其制定法规的事项；（五）省人民代表大会常务委员会认为需要提请省人民代表大会制定法规的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f6f074ff7291_4 : Rule :=
  ⟨"省人民代表大会就下列事项制定法规：", .candidate, ["法律规定由省人民代表大会制定法规的事项", "本行政区域特别重大的事项", "涉及省人民代表大会职权及其工作规则的事项", "省人民代表大会认为应当由其制定法规的事项", "省人民代表大会常务委员会认为需要提请省人民代表大会制定法规的事项"]⟩
theorem rule_f6f074ff7291_4 (e : Evidence) :
    confirmed check_f6f074ff7291_4 e = true ↔ e.sameCase = true ∧ e.common check_f6f074ff7291_4.head = .yes ∧
      (∃ s ∈ check_f6f074ff7291_4.items, matched check_f6f074ff7291_4 e s = true) ∧
      (requiresAll check_f6f074ff7291_4.mode = true → ∀ s ∈ check_f6f074ff7291_4.items, accounted check_f6f074ff7291_4 e s = true) :=
  confirmed_iff check_f6f074ff7291_4 e
set_option maxRecDepth 4096 in
example : tests check_f6f074ff7291_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五条（节选）　省人民代表大会常务委员会就下列事项制定法规：（一）为执行法律、行政法规的规定，需要根据本行政区域的实际情况作具体规定的事项；（二）属于地方性事务需要制定法规的事项；（三）《中华人民共和国立法法》规定的属于国家专属立法事项以外，尚未制定法律或者行政法规，需要制定法规的事项；（四）法律规定由省人民代表大会常务委员会制定法规的事项；（五）省人民代表大会决定由常务委员会制定法规的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f6f074ff7291_5 : Rule :=
  ⟨"省人民代表大会常务委员会就下列事项制定法规：", .candidate, ["为执行法律、行政法规的规定，需要根据本行政区域的实际情况作具体规定的事项", "属于地方性事务需要制定法规的事项", "《中华人民共和国立法法》规定的属于国家专属立法事项以外，尚未制定法律或者行政法规，需要制定法规的事项", "法律规定由省人民代表大会常务委员会制定法规的事项", "省人民代表大会决定由常务委员会制定法规的事项"]⟩
theorem rule_f6f074ff7291_5 (e : Evidence) :
    confirmed check_f6f074ff7291_5 e = true ↔ e.sameCase = true ∧ e.common check_f6f074ff7291_5.head = .yes ∧
      (∃ s ∈ check_f6f074ff7291_5.items, matched check_f6f074ff7291_5 e s = true) ∧
      (requiresAll check_f6f074ff7291_5.mode = true → ∀ s ∈ check_f6f074ff7291_5.items, accounted check_f6f074ff7291_5 e s = true) :=
  confirmed_iff check_f6f074ff7291_5 e
set_option maxRecDepth 4096 in
example : tests check_f6f074ff7291_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第二十四条（节选）　下列事项由《安徽日报》等新闻媒体向社会公布：（一）听取和审议专项工作报告年度计划;（二）专项工作报告和审议意见书;（三）审议意见研究处理和整改情况或者执行决议、决定情况的报告;（四）满意度测评结果；（五）再次测评结果不满意时常委会的处理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_00c214b84e8b_24 : Rule :=
  ⟨"下列事项由《安徽日报》等新闻媒体向社会公布：", .candidate, ["听取和审议专项工作报告年度计划", "专项工作报告和审议意见书", "审议意见研究处理和整改情况或者执行决议、决定情况的报告", "满意度测评结果", "再次测评结果不满意时常委会的处理情况"]⟩
theorem rule_00c214b84e8b_24 (e : Evidence) :
    confirmed check_00c214b84e8b_24 e = true ↔ e.sameCase = true ∧ e.common check_00c214b84e8b_24.head = .yes ∧
      (∃ s ∈ check_00c214b84e8b_24.items, matched check_00c214b84e8b_24 e s = true) ∧
      (requiresAll check_00c214b84e8b_24.mode = true → ∀ s ∈ check_00c214b84e8b_24.items, accounted check_00c214b84e8b_24 e s = true) :=
  confirmed_iff check_00c214b84e8b_24 e
set_option maxRecDepth 4096 in
example : tests check_00c214b84e8b_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第十条（节选）　法规草案起草和审议、修改过程中，涉及下列重大利益调整事项的，应当进行论证咨询，广泛听取有关方面的意见和建议：（一）涉及自然人、法人和非法人组织间权利义务关系重大调整的；（二）涉及社会公众普遍关注的热点难点问题和经济社会发展遇到的突出矛盾的；（三）涉及有不同利益诉求群体之间的重大利益调整的；（四）涉及减损公民、法人和非法人组织权利或者增加其义务，对社会公众有重要影响的；（五）涉及设定行政处罚、行政许可、行政强制的；（六）需要进行专题论证咨询的其他重大利益调整事项。
连续编号分项核对·列举事项的分项归属
-/
def check_b4219dd11694_10 : Rule :=
  ⟨"法规草案起草和审议、修改过程中，涉及下列重大利益调整事项的，应当进行论证咨询，广泛听取有关方面的意见和建议：", .candidate, ["涉及自然人、法人和非法人组织间权利义务关系重大调整的", "涉及社会公众普遍关注的热点难点问题和经济社会发展遇到的突出矛盾的", "涉及有不同利益诉求群体之间的重大利益调整的", "涉及减损公民、法人和非法人组织权利或者增加其义务，对社会公众有重要影响的", "涉及设定行政处罚、行政许可、行政强制的", "需要进行专题论证咨询的其他重大利益调整事项"]⟩
theorem rule_b4219dd11694_10 (e : Evidence) :
    confirmed check_b4219dd11694_10 e = true ↔ e.sameCase = true ∧ e.common check_b4219dd11694_10.head = .yes ∧
      (∃ s ∈ check_b4219dd11694_10.items, matched check_b4219dd11694_10 e s = true) ∧
      (requiresAll check_b4219dd11694_10.mode = true → ∀ s ∈ check_b4219dd11694_10.items, accounted check_b4219dd11694_10 e s = true) :=
  confirmed_iff check_b4219dd11694_10 e
set_option maxRecDepth 4096 in
example : tests check_b4219dd11694_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第四条（节选）　下列重大事项由省人大常委会讨论、决定：（一）实施宪法、法律、法规、全国人民代表大会及其常务委员会和省人民代表大会决议、决定的重大措施；（二）国民经济和社会发展五年规划调整方案，国民经济和社会发展计划调整方案；（三）省级预算调整方案、决算；（四）主体功能区规划、区域发展总体规划、新型城镇化规划实施的重大措施；（五）省人民政府履行出资人职责、加强国有资产监督管理的重大措施；（六）城镇建设、重大民生工程、重大建设项目；（七）经济建设和社会发展、涉及群众切身利益的重大改革举措；（八）加强民主法治建设、创新社会治理体系、提高社会治理能力建设、维护社会稳定的重大措施；（九）实施基本国策和发展战略的重大措施；（十）省人民政府依法行政、建设法治政府的有关重大事项；（十一）省高级人民法院、省人民检察院依法行使审判权、检察权的有关重大事项;（十二）组织特定问题调查委员会；（十三）设区的市、县（市、区）人民代表大会代表名额、常务委员会组成人员名额的确定等；（十四）与国外建立省级友好关系；（十五）授予地方的荣誉称号；（十六）撤销下一级人民代表大会及其常务委员会不适当的决议、决定；（十七）撤销省人民政府不适当的决定、命令；（十八）撤销省高级人民法院、省人民检察院不适当的执行司法解释的规范性文件；（十九）省人民政府、省高级人民法院、省人民检察院提请决定的其他重大事项；（二十）省人民代表大会交由省人大常委会讨论、决定的重大事项；（二十一）省人大常委会认为应当作出决议、决定的其他重大事项；（二十二）法律、法规规定的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_5e3c62c7c5ba_4 : Rule :=
  ⟨"下列重大事项由省人大常委会讨论、决定：", .candidate, ["实施宪法、法律、法规、全国人民代表大会及其常务委员会和省人民代表大会决议、决定的重大措施", "国民经济和社会发展五年规划调整方案，国民经济和社会发展计划调整方案", "省级预算调整方案、决算", "主体功能区规划、区域发展总体规划、新型城镇化规划实施的重大措施", "省人民政府履行出资人职责、加强国有资产监督管理的重大措施", "城镇建设、重大民生工程、重大建设项目", "经济建设和社会发展、涉及群众切身利益的重大改革举措", "加强民主法治建设、创新社会治理体系、提高社会治理能力建设、维护社会稳定的重大措施", "实施基本国策和发展战略的重大措施", "省人民政府依法行政、建设法治政府的有关重大事项", "省高级人民法院、省人民检察院依法行使审判权、检察权的有关重大事项", "组织特定问题调查委员会", "设区的市、县（市、区）人民代表大会代表名额、常务委员会组成人员名额的确定等", "与国外建立省级友好关系", "授予地方的荣誉称号", "撤销下一级人民代表大会及其常务委员会不适当的决议、决定", "撤销省人民政府不适当的决定、命令", "撤销省高级人民法院、省人民检察院不适当的执行司法解释的规范性文件", "省人民政府、省高级人民法院、省人民检察院提请决定的其他重大事项", "省人民代表大会交由省人大常委会讨论、决定的重大事项", "省人大常委会认为应当作出决议、决定的其他重大事项", "法律、法规规定的其他重大事项"]⟩
theorem rule_5e3c62c7c5ba_4 (e : Evidence) :
    confirmed check_5e3c62c7c5ba_4 e = true ↔ e.sameCase = true ∧ e.common check_5e3c62c7c5ba_4.head = .yes ∧
      (∃ s ∈ check_5e3c62c7c5ba_4.items, matched check_5e3c62c7c5ba_4 e s = true) ∧
      (requiresAll check_5e3c62c7c5ba_4.mode = true → ∀ s ∈ check_5e3c62c7c5ba_4.items, accounted check_5e3c62c7c5ba_4 e s = true) :=
  confirmed_iff check_5e3c62c7c5ba_4 e
set_option maxRecDepth 4096 in
example : tests check_5e3c62c7c5ba_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十九条（节选）　省人民政府、省高级人民法院、省人民检察院违反本规定，有下列情形之一的，省人大常委会可以采取询问、质询、特定问题调查、备案审查等方式依法进行监督：（一）应当向省人大常委会报告的重大事项不报告的；（二）应当由省人大常委会决定的事项而自行作出决定的；（三）对省人大常委会作出的决议、决定不执行的；（四）在决议、决定规定的期限内未向省人大常委会报告执行情况的。
连续编号分项核对·择一事由的触发
-/
def check_5e3c62c7c5ba_19 : Rule :=
  ⟨"省人民政府、省高级人民法院、省人民检察院违反本规定，有下列情形之一的，省人大常委会可以采取询问、质询、特定问题调查、备案审查等方式依法进行监督：", .reason, ["应当向省人大常委会报告的重大事项不报告的", "应当由省人大常委会决定的事项而自行作出决定的", "对省人大常委会作出的决议、决定不执行的", "在决议、决定规定的期限内未向省人大常委会报告执行情况的"]⟩
theorem rule_5e3c62c7c5ba_19 (e : Evidence) :
    confirmed check_5e3c62c7c5ba_19 e = true ↔ e.sameCase = true ∧ e.common check_5e3c62c7c5ba_19.head = .yes ∧
      (∃ s ∈ check_5e3c62c7c5ba_19.items, matched check_5e3c62c7c5ba_19 e s = true) ∧
      (requiresAll check_5e3c62c7c5ba_19.mode = true → ∀ s ∈ check_5e3c62c7c5ba_19.items, accounted check_5e3c62c7c5ba_19 e s = true) :=
  confirmed_iff check_5e3c62c7c5ba_19 e
set_option maxRecDepth 4096 in
example : tests check_5e3c62c7c5ba_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十八条（节选）　人民调解委员会不得受理和调解下列纠纷：（一）法律、法规规定由专门机关处理的；（二）人民法院、公安机关或者其他机关已经依法处理的。
连续编号分项核对·列举禁令的行为命中
-/
def check_d4b4f63cb8ab_18 : Rule :=
  ⟨"人民调解委员会不得受理和调解下列纠纷：", .prohibited, ["法律、法规规定由专门机关处理的", "人民法院、公安机关或者其他机关已经依法处理的"]⟩
theorem rule_d4b4f63cb8ab_18 (e : Evidence) :
    confirmed check_d4b4f63cb8ab_18 e = true ↔ e.sameCase = true ∧ e.common check_d4b4f63cb8ab_18.head = .yes ∧
      (∃ s ∈ check_d4b4f63cb8ab_18.items, matched check_d4b4f63cb8ab_18 e s = true) ∧
      (requiresAll check_d4b4f63cb8ab_18.mode = true → ∀ s ∈ check_d4b4f63cb8ab_18.items, accounted check_d4b4f63cb8ab_18 e s = true) :=
  confirmed_iff check_d4b4f63cb8ab_18 e
set_option maxRecDepth 4096 in
example : tests check_d4b4f63cb8ab_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十六条（节选）　职工代表大会行使下列企业民主管理职权：（一）听取企业关于发展规划、年度生产经营管理、劳动合同和集体合同签订履行、企业安全生产、企业缴纳社会保险费和住房公积金等报告，提出意见和建议；（二）审议有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者企业改革等重大事项方案，提出意见和建议；（三）审议通过集体合同草案和专项集体合同草案；（四）选举或者罢免公司制企业中的职工董事、职工监事，选举依法进入破产程序企业的债权人委员会中的职工代表；（五）审查监督企业执行劳动、社会保险法律法规，履行集体合同和劳动合同，劳动争议处理，实行企业事务公开，执行职工代表大会决议和办理职工代表大会提案情况；（六）法律法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_a57eea822575_16 : Rule :=
  ⟨"职工代表大会行使下列企业民主管理职权：", .candidate, ["听取企业关于发展规划、年度生产经营管理、劳动合同和集体合同签订履行、企业安全生产、企业缴纳社会保险费和住房公积金等报告，提出意见和建议", "审议有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者企业改革等重大事项方案，提出意见和建议", "审议通过集体合同草案和专项集体合同草案", "选举或者罢免公司制企业中的职工董事、职工监事，选举依法进入破产程序企业的债权人委员会中的职工代表", "审查监督企业执行劳动、社会保险法律法规，履行集体合同和劳动合同，劳动争议处理，实行企业事务公开，执行职工代表大会决议和办理职工代表大会提案情况", "法律法规规定的其他职权"]⟩
theorem rule_a57eea822575_16 (e : Evidence) :
    confirmed check_a57eea822575_16 e = true ↔ e.sameCase = true ∧ e.common check_a57eea822575_16.head = .yes ∧
      (∃ s ∈ check_a57eea822575_16.items, matched check_a57eea822575_16 e s = true) ∧
      (requiresAll check_a57eea822575_16.mode = true → ∀ s ∈ check_a57eea822575_16.items, accounted check_a57eea822575_16 e s = true) :=
  confirmed_iff check_a57eea822575_16 e
set_option maxRecDepth 4096 in
example : tests check_a57eea822575_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第十五条（节选）　各级人民政府和有关部门应当按照下列规定推动减轻市场主体生产经营负担：（一）落实政府性基金、涉企行政事业性收费、涉企保证金、实行政府定价和政府指导价的经营服务性收费目录清单制度，依法依规控制新设涉企收费；（二）规范行政处罚行为，落实行政处罚定期评估制度；（三）规范市政公用服务价外收费，依法查处价格违法违规行为，对实行政府定价、政府指导价的市政公用服务和收费项目实行清单管理；（四）健全金融机构收费监管长效机制，规范金融服务收费，鼓励对小微企业合理优惠、减免账户管理服务收费，降低证券、基金、担保等服务收费；（五）规范行业协会商会收费管理；（六）强化口岸、货场、专用线等收费监管，推动降低物流服务收费。
连续编号分项核对·列举事项的分项归属
-/
def check_7582db11e014_15 : Rule :=
  ⟨"各级人民政府和有关部门应当按照下列规定推动减轻市场主体生产经营负担：", .candidate, ["落实政府性基金、涉企行政事业性收费、涉企保证金、实行政府定价和政府指导价的经营服务性收费目录清单制度，依法依规控制新设涉企收费", "规范行政处罚行为，落实行政处罚定期评估制度", "规范市政公用服务价外收费，依法查处价格违法违规行为，对实行政府定价、政府指导价的市政公用服务和收费项目实行清单管理", "健全金融机构收费监管长效机制，规范金融服务收费，鼓励对小微企业合理优惠、减免账户管理服务收费，降低证券、基金、担保等服务收费", "规范行业协会商会收费管理", "强化口岸、货场、专用线等收费监管，推动降低物流服务收费"]⟩
theorem rule_7582db11e014_15 (e : Evidence) :
    confirmed check_7582db11e014_15 e = true ↔ e.sameCase = true ∧ e.common check_7582db11e014_15.head = .yes ∧
      (∃ s ∈ check_7582db11e014_15.items, matched check_7582db11e014_15 e s = true) ∧
      (requiresAll check_7582db11e014_15.mode = true → ∀ s ∈ check_7582db11e014_15.items, accounted check_7582db11e014_15 e s = true) :=
  confirmed_iff check_7582db11e014_15 e
set_option maxRecDepth 4096 in
example : tests check_7582db11e014_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第七条（节选）　各级人民政府应当通过政府采购、研究开发资助、示范推广等方式，重点支持下列科技成果转化项目的实施：（一）能够推进采用先进技术、工艺和装备，改进、限制使用或者淘汰落后技术、工艺和装备，显著提高产业技术水平、经济效益的；（二）能够形成促进经济社会健康发展的新产业、新产品、新业态的；（三）能够合理开发和利用资源、提高资源利用效率、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的；（四）能够改善民生和提高公共健康水平的；（五）能够显著提高国家安全能力和公共安全水平的；（六）能够促进现代农业或者农村经济发展、农村生态环境改善的；（七）能够促进区域协调发展的；（八）能够显著提高信息化、智能化水平和核心技术创新能力的。
连续编号分项核对·列举事项的分项归属
-/
def check_b856d81d772a_7 : Rule :=
  ⟨"各级人民政府应当通过政府采购、研究开发资助、示范推广等方式，重点支持下列科技成果转化项目的实施：", .candidate, ["能够推进采用先进技术、工艺和装备，改进、限制使用或者淘汰落后技术、工艺和装备，显著提高产业技术水平、经济效益的", "能够形成促进经济社会健康发展的新产业、新产品、新业态的", "能够合理开发和利用资源、提高资源利用效率、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的", "能够改善民生和提高公共健康水平的", "能够显著提高国家安全能力和公共安全水平的", "能够促进现代农业或者农村经济发展、农村生态环境改善的", "能够促进区域协调发展的", "能够显著提高信息化、智能化水平和核心技术创新能力的"]⟩
theorem rule_b856d81d772a_7 (e : Evidence) :
    confirmed check_b856d81d772a_7 e = true ↔ e.sameCase = true ∧ e.common check_b856d81d772a_7.head = .yes ∧
      (∃ s ∈ check_b856d81d772a_7.items, matched check_b856d81d772a_7 e s = true) ∧
      (requiresAll check_b856d81d772a_7.mode = true → ∀ s ∈ check_b856d81d772a_7.items, accounted check_b856d81d772a_7 e s = true) :=
  confirmed_iff check_b856d81d772a_7 e
set_option maxRecDepth 4096 in
example : tests check_b856d81d772a_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十二条（节选）　台湾同胞投资者投资应当符合国家和本省的产业政策和投资导向，投资下列行业的，依照国家和省有关规定享受优惠：（一）电子信息、节能环保、新能源汽车和新能源产业；（二）生物、新材料、高端装备制造产业；（三）现代服务业；（四）文化产业；（五）现代农业；（六）养老服务等社会事业；（七）本省鼓励的其他行业。
连续编号分项核对·列举事项的分项归属
-/
def check_e4eaec802e44_12 : Rule :=
  ⟨"台湾同胞投资者投资应当符合国家和本省的产业政策和投资导向，投资下列行业的，依照国家和省有关规定享受优惠：", .candidate, ["电子信息、节能环保、新能源汽车和新能源产业", "生物、新材料、高端装备制造产业", "现代服务业", "文化产业", "现代农业", "养老服务等社会事业", "本省鼓励的其他行业"]⟩
theorem rule_e4eaec802e44_12 (e : Evidence) :
    confirmed check_e4eaec802e44_12 e = true ↔ e.sameCase = true ∧ e.common check_e4eaec802e44_12.head = .yes ∧
      (∃ s ∈ check_e4eaec802e44_12.items, matched check_e4eaec802e44_12 e s = true) ∧
      (requiresAll check_e4eaec802e44_12.mode = true → ∀ s ∈ check_e4eaec802e44_12.items, accounted check_e4eaec802e44_12 e s = true) :=
  confirmed_iff check_e4eaec802e44_12 e
set_option maxRecDepth 4096 in
example : tests check_e4eaec802e44_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第十三条（节选）　辅警享有下列权利：（一）获得履职必要的工作条件和安全保护；（二）依法获得劳动报酬，享受福利和社会保险待遇；（三）参加业务技能培训；（四）对公安机关工作提出意见和建议；（五）依法对侵害自身合法权益的行为提出申诉、控告；（六）依法解除劳动合同；（七）法律法规规定和劳动合同约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_ef64308d471f_13 : Rule :=
  ⟨"辅警享有下列权利：", .candidate, ["获得履职必要的工作条件和安全保护", "依法获得劳动报酬，享受福利和社会保险待遇", "参加业务技能培训", "对公安机关工作提出意见和建议", "依法对侵害自身合法权益的行为提出申诉、控告", "依法解除劳动合同", "法律法规规定和劳动合同约定的其他权利"]⟩
theorem rule_ef64308d471f_13 (e : Evidence) :
    confirmed check_ef64308d471f_13 e = true ↔ e.sameCase = true ∧ e.common check_ef64308d471f_13.head = .yes ∧
      (∃ s ∈ check_ef64308d471f_13.items, matched check_ef64308d471f_13 e s = true) ∧
      (requiresAll check_ef64308d471f_13.mode = true → ∀ s ∈ check_ef64308d471f_13.items, accounted check_ef64308d471f_13 e s = true) :=
  confirmed_iff check_ef64308d471f_13 e
set_option maxRecDepth 4096 in
example : tests check_ef64308d471f_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十四条（节选）　符合下列条件的债权文书，公证机构可以应债权人的申请，依法赋予强制执行效力：（一）以给付货币、物品或者有价证券为内容；（二）债权债务关系明确，债权人和债务人对债权文书有关给付内容无疑义；（三）债权文书中载明债务人不履行义务或者不完全履行义务时，债务人愿意接受依法强制执行的承诺。
连续编号分项核对·列举事项的分项归属
-/
def check_76c26e2caae5_14 : Rule :=
  ⟨"符合下列条件的债权文书，公证机构可以应债权人的申请，依法赋予强制执行效力：", .candidate, ["以给付货币、物品或者有价证券为内容", "债权债务关系明确，债权人和债务人对债权文书有关给付内容无疑义", "债权文书中载明债务人不履行义务或者不完全履行义务时，债务人愿意接受依法强制执行的承诺"]⟩
theorem rule_76c26e2caae5_14 (e : Evidence) :
    confirmed check_76c26e2caae5_14 e = true ↔ e.sameCase = true ∧ e.common check_76c26e2caae5_14.head = .yes ∧
      (∃ s ∈ check_76c26e2caae5_14.items, matched check_76c26e2caae5_14 e s = true) ∧
      (requiresAll check_76c26e2caae5_14.mode = true → ∀ s ∈ check_76c26e2caae5_14.items, accounted check_76c26e2caae5_14 e s = true) :=
  confirmed_iff check_76c26e2caae5_14 e
set_option maxRecDepth 4096 in
example : tests check_76c26e2caae5_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十五条（节选）　公证机构赋予强制执行效力的债权文书的范围包括：（一）银行业金融机构运营中所签署的融资合同，包括授信合同，委托贷款合同、信托贷款合同等贷款合同，票据承兑协议等票据融资合同，融资租赁合同，保付代理合同，开立信用证合同，信用卡融资合同等；债务重组合同；担保合同、保函；（二）借款合同、借用合同、无财产担保的租赁合同；（三）赊欠货物的债权文书；（四）各种借据、欠单；（五）还款（物）协议、还款承诺；（六）以给付赡养费、扶养费、抚育费、学费、赔（补）偿金为内容的协议；（七）符合赋予强制执行效力条件的其他债权文书。
连续编号分项核对·列举事项的分项归属
-/
def check_76c26e2caae5_15 : Rule :=
  ⟨"公证机构赋予强制执行效力的债权文书的范围包括：", .candidate, ["银行业金融机构运营中所签署的融资合同，包括授信合同，委托贷款合同、信托贷款合同等贷款合同，票据承兑协议等票据融资合同，融资租赁合同，保付代理合同，开立信用证合同，信用卡融资合同等；债务重组合同；担保合同、保函", "借款合同、借用合同、无财产担保的租赁合同", "赊欠货物的债权文书", "各种借据、欠单", "还款（物）协议、还款承诺", "以给付赡养费、扶养费、抚育费、学费、赔（补）偿金为内容的协议", "符合赋予强制执行效力条件的其他债权文书"]⟩
theorem rule_76c26e2caae5_15 (e : Evidence) :
    confirmed check_76c26e2caae5_15 e = true ↔ e.sameCase = true ∧ e.common check_76c26e2caae5_15.head = .yes ∧
      (∃ s ∈ check_76c26e2caae5_15.items, matched check_76c26e2caae5_15 e s = true) ∧
      (requiresAll check_76c26e2caae5_15.mode = true → ∀ s ∈ check_76c26e2caae5_15.items, accounted check_76c26e2caae5_15 e s = true) :=
  confirmed_iff check_76c26e2caae5_15 e
set_option maxRecDepth 4096 in
example : tests check_76c26e2caae5_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第七条（节选）　下列单位应当设立独立的内部审计机构：（一）国有、国有资本占控股或者主导地位的金融机构；（二）大中型国有企业和国有资本占控股或者主导地位的企业；（三）上市公司；（四）法律、行政法规规定的其他应当设立内部审计机构的单位。
连续编号分项核对·列举事项的分项归属
-/
def check_403083af73ea_7 : Rule :=
  ⟨"下列单位应当设立独立的内部审计机构：", .candidate, ["国有、国有资本占控股或者主导地位的金融机构", "大中型国有企业和国有资本占控股或者主导地位的企业", "上市公司", "法律、行政法规规定的其他应当设立内部审计机构的单位"]⟩
theorem rule_403083af73ea_7 (e : Evidence) :
    confirmed check_403083af73ea_7 e = true ↔ e.sameCase = true ∧ e.common check_403083af73ea_7.head = .yes ∧
      (∃ s ∈ check_403083af73ea_7.items, matched check_403083af73ea_7 e s = true) ∧
      (requiresAll check_403083af73ea_7.mode = true → ∀ s ∈ check_403083af73ea_7.items, accounted check_403083af73ea_7 e s = true) :=
  confirmed_iff check_403083af73ea_7 e
set_option maxRecDepth 4096 in
example : tests check_403083af73ea_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第八条（节选）　县级以上人民政府农业农村主管部门应当在下列区域设置农产品产地安全监测点：（一）工矿企业周边的农产品生产区；（二）城市郊区农产品生产区；（三）本行政区域内重要农产品生产区；（四）其他需要监测的农产品生产区域。
连续编号分项核对·列举事项的分项归属
-/
def check_a962fe5dc407_8 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门应当在下列区域设置农产品产地安全监测点：", .candidate, ["工矿企业周边的农产品生产区", "城市郊区农产品生产区", "本行政区域内重要农产品生产区", "其他需要监测的农产品生产区域"]⟩
theorem rule_a962fe5dc407_8 (e : Evidence) :
    confirmed check_a962fe5dc407_8 e = true ↔ e.sameCase = true ∧ e.common check_a962fe5dc407_8.head = .yes ∧
      (∃ s ∈ check_a962fe5dc407_8.items, matched check_a962fe5dc407_8 e s = true) ∧
      (requiresAll check_a962fe5dc407_8.mode = true → ∀ s ∈ check_a962fe5dc407_8.items, accounted check_a962fe5dc407_8 e s = true) :=
  confirmed_iff check_a962fe5dc407_8 e
set_option maxRecDepth 4096 in
example : tests check_a962fe5dc407_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三十四条（节选）　进行下列施工活动，涉及县道、乡道的，建设单位应当经县级农村公路管理机构许可：（一）因修建铁路、机场、供电、水利、通信等建设工程需要占用、挖掘农村公路、公路用地或者使农村公路改线；（二）跨越、穿越农村公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施；（三）在公路用地范围内架设、埋设管道、电缆等设施；（四）利用农村公路桥梁、公路隧道、涵洞铺设电缆等设施；（五）利用跨越农村公路的设施悬挂非公路标志；（六）在农村公路上增设或者改造平面交叉道口；（七）在农村公路建筑控制区内埋设管道、电缆等设施。
连续编号分项核对·列举事项的分项归属
-/
def check_77511b143c63_34 : Rule :=
  ⟨"进行下列施工活动，涉及县道、乡道的，建设单位应当经县级农村公路管理机构许可：", .candidate, ["因修建铁路、机场、供电、水利、通信等建设工程需要占用、挖掘农村公路、公路用地或者使农村公路改线", "跨越、穿越农村公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施", "在公路用地范围内架设、埋设管道、电缆等设施", "利用农村公路桥梁、公路隧道、涵洞铺设电缆等设施", "利用跨越农村公路的设施悬挂非公路标志", "在农村公路上增设或者改造平面交叉道口", "在农村公路建筑控制区内埋设管道、电缆等设施"]⟩
theorem rule_77511b143c63_34 (e : Evidence) :
    confirmed check_77511b143c63_34 e = true ↔ e.sameCase = true ∧ e.common check_77511b143c63_34.head = .yes ∧
      (∃ s ∈ check_77511b143c63_34.items, matched check_77511b143c63_34 e s = true) ∧
      (requiresAll check_77511b143c63_34.mode = true → ∀ s ∈ check_77511b143c63_34.items, accounted check_77511b143c63_34 e s = true) :=
  confirmed_iff check_77511b143c63_34 e
set_option maxRecDepth 4096 in
example : tests check_77511b143c63_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第十三条（节选）　各级农村能源管理机构应当组织推广下列农村能源技术：（一）沼气及其综合利用技术；（二）太阳能热利用和发电技术；（三）用于种植、养殖等方面的地热利用技术；（四）风能利用技术；（五）单机容量10千瓦以下的微水能发电技术；（六）生物质气化、固化、炭化技术；（七）农村生产、生活节能技术；（八）其他先进适用的农村能源新技术。
连续编号分项核对·列举事项的分项归属
-/
def check_4d620c48defe_13 : Rule :=
  ⟨"各级农村能源管理机构应当组织推广下列农村能源技术：", .candidate, ["沼气及其综合利用技术", "太阳能热利用和发电技术", "用于种植、养殖等方面的地热利用技术", "风能利用技术", "单机容量10千瓦以下的微水能发电技术", "生物质气化、固化、炭化技术", "农村生产、生活节能技术", "其他先进适用的农村能源新技术"]⟩
theorem rule_4d620c48defe_13 (e : Evidence) :
    confirmed check_4d620c48defe_13 e = true ↔ e.sameCase = true ∧ e.common check_4d620c48defe_13.head = .yes ∧
      (∃ s ∈ check_4d620c48defe_13.items, matched check_4d620c48defe_13 e s = true) ∧
      (requiresAll check_4d620c48defe_13.mode = true → ∀ s ∈ check_4d620c48defe_13.items, accounted check_4d620c48defe_13 e s = true) :=
  confirmed_iff check_4d620c48defe_13 e
set_option maxRecDepth 4096 in
example : tests check_4d620c48defe_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十七条（节选）　兴建下列农村能源利用工程，其技术方案须经县以上农村能源管理机构审核：（一）单池容积300立方米以上的沼气工程；（二）日供气量500立方米以上的秸秆气化工程；（三）集热面积100平方米以上的太阳能供热系统；（四）10千瓦以上的太阳能光电站或者风力发电站。
连续编号分项核对·列举事项的分项归属
-/
def check_4d620c48defe_27 : Rule :=
  ⟨"兴建下列农村能源利用工程，其技术方案须经县以上农村能源管理机构审核：", .candidate, ["单池容积300立方米以上的沼气工程", "日供气量500立方米以上的秸秆气化工程", "集热面积100平方米以上的太阳能供热系统", "10千瓦以上的太阳能光电站或者风力发电站"]⟩
theorem rule_4d620c48defe_27 (e : Evidence) :
    confirmed check_4d620c48defe_27 e = true ↔ e.sameCase = true ∧ e.common check_4d620c48defe_27.head = .yes ∧
      (∃ s ∈ check_4d620c48defe_27.items, matched check_4d620c48defe_27 e s = true) ∧
      (requiresAll check_4d620c48defe_27.mode = true → ∀ s ∈ check_4d620c48defe_27.items, accounted check_4d620c48defe_27 e s = true) :=
  confirmed_iff check_4d620c48defe_27 e
set_option maxRecDepth 4096 in
example : tests check_4d620c48defe_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第五条（节选）　下列情况不应当作为人大代表建议、批评和意见提出：（一）涉及解决人大代表本人及其亲属问题的；（二）代转人民群众来信的；（三）属于学术探讨、产品推介的；（四）没有具体内容的；（五）其他不应当作为人大代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_ae8044a84025_5 : Rule :=
  ⟨"下列情况不应当作为人大代表建议、批评和意见提出：", .candidate, ["涉及解决人大代表本人及其亲属问题的", "代转人民群众来信的", "属于学术探讨、产品推介的", "没有具体内容的", "其他不应当作为人大代表建议、批评和意见的"]⟩
theorem rule_ae8044a84025_5 (e : Evidence) :
    confirmed check_ae8044a84025_5 e = true ↔ e.sameCase = true ∧ e.common check_ae8044a84025_5.head = .yes ∧
      (∃ s ∈ check_ae8044a84025_5.items, matched check_ae8044a84025_5 e s = true) ∧
      (requiresAll check_ae8044a84025_5.mode = true → ∀ s ∈ check_ae8044a84025_5.items, accounted check_ae8044a84025_5 e s = true) :=
  confirmed_iff check_ae8044a84025_5 e
set_option maxRecDepth 4096 in
example : tests check_ae8044a84025_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第七条（节选）　捐赠人捐赠的财产用于下列公益事业：（一）救助灾害、救济贫困、扶助残疾人等困难的社会群体和个人的活动；（二）教育、科学、文化、卫生、体育事业；（三）环境保护、社会公共设施建设；（四）促进社会发展和进步的其他公益事业。
连续编号分项核对·列举事项的分项归属
-/
def check_0cd88a91fe5b_7 : Rule :=
  ⟨"捐赠人捐赠的财产用于下列公益事业：", .candidate, ["救助灾害、救济贫困、扶助残疾人等困难的社会群体和个人的活动", "教育、科学、文化、卫生、体育事业", "环境保护、社会公共设施建设", "促进社会发展和进步的其他公益事业"]⟩
theorem rule_0cd88a91fe5b_7 (e : Evidence) :
    confirmed check_0cd88a91fe5b_7 e = true ↔ e.sameCase = true ∧ e.common check_0cd88a91fe5b_7.head = .yes ∧
      (∃ s ∈ check_0cd88a91fe5b_7.items, matched check_0cd88a91fe5b_7 e s = true) ∧
      (requiresAll check_0cd88a91fe5b_7.mode = true → ∀ s ∈ check_0cd88a91fe5b_7.items, accounted check_0cd88a91fe5b_7 e s = true) :=
  confirmed_iff check_0cd88a91fe5b_7 e
set_option maxRecDepth 4096 in
example : tests check_0cd88a91fe5b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第九条（节选）　经营者不得采用下列手段，对商品质量作引人误解的虚假表示：（一）伪造、冒用或者使用已被取消的认证标志或者名优标志等质量标志；（二）伪造、冒用或者使用已被取消的质量检验合格证明、许可证、专利号或者监制单位名称；（三）伪造或者冒用企业名称、地址，伪造或者冒用商品产地；（四）虚假表示商品规格、等级、制作成份及其名称和含量；（五）伪造或者模糊标注生产日期、安全使用期或者失效日期等。
连续编号分项核对·列举禁令的行为命中
-/
def check_9dac0ab1fb2e_9 : Rule :=
  ⟨"经营者不得采用下列手段，对商品质量作引人误解的虚假表示：", .prohibited, ["伪造、冒用或者使用已被取消的认证标志或者名优标志等质量标志", "伪造、冒用或者使用已被取消的质量检验合格证明、许可证、专利号或者监制单位名称", "伪造或者冒用企业名称、地址，伪造或者冒用商品产地", "虚假表示商品规格、等级、制作成份及其名称和含量", "伪造或者模糊标注生产日期、安全使用期或者失效日期等"]⟩
theorem rule_9dac0ab1fb2e_9 (e : Evidence) :
    confirmed check_9dac0ab1fb2e_9 e = true ↔ e.sameCase = true ∧ e.common check_9dac0ab1fb2e_9.head = .yes ∧
      (∃ s ∈ check_9dac0ab1fb2e_9.items, matched check_9dac0ab1fb2e_9 e s = true) ∧
      (requiresAll check_9dac0ab1fb2e_9.mode = true → ∀ s ∈ check_9dac0ab1fb2e_9.items, accounted check_9dac0ab1fb2e_9 e s = true) :=
  confirmed_iff check_9dac0ab1fb2e_9 e
set_option maxRecDepth 4096 in
example : tests check_9dac0ab1fb2e_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十九条（节选）　公用企业或者其他依法具有独占地位的经营者，不得采取下列手段，以排挤其他经营者的公平竞争：（一）限定消费者购买和使用其提供的或者其指定的经营者提供的商品；（二）强制消费者购买其提供的或者其指定的经营者提供的不必要的商品及配件；（三）以检验商品质量、性能为由，阻碍消费者购买、使用其他经营者提供的符合技术标准要求的其他商品；（四）对不接受其不合理条件的消费者，拒绝、中断或者减少应由其供应的相关商品，或者滥收费用；（五）擅自改变国家确定的收费标准，损害消费者或者竞争对手的利益；（六）排挤竞争对手的其他不正当手段。
连续编号分项核对·列举禁令的行为命中
-/
def check_9dac0ab1fb2e_19 : Rule :=
  ⟨"公用企业或者其他依法具有独占地位的经营者，不得采取下列手段，以排挤其他经营者的公平竞争：", .prohibited, ["限定消费者购买和使用其提供的或者其指定的经营者提供的商品", "强制消费者购买其提供的或者其指定的经营者提供的不必要的商品及配件", "以检验商品质量、性能为由，阻碍消费者购买、使用其他经营者提供的符合技术标准要求的其他商品", "对不接受其不合理条件的消费者，拒绝、中断或者减少应由其供应的相关商品，或者滥收费用", "擅自改变国家确定的收费标准，损害消费者或者竞争对手的利益", "排挤竞争对手的其他不正当手段"]⟩
theorem rule_9dac0ab1fb2e_19 (e : Evidence) :
    confirmed check_9dac0ab1fb2e_19 e = true ↔ e.sameCase = true ∧ e.common check_9dac0ab1fb2e_19.head = .yes ∧
      (∃ s ∈ check_9dac0ab1fb2e_19.items, matched check_9dac0ab1fb2e_19 e s = true) ∧
      (requiresAll check_9dac0ab1fb2e_19.mode = true → ∀ s ∈ check_9dac0ab1fb2e_19.items, accounted check_9dac0ab1fb2e_19 e s = true) :=
  confirmed_iff check_9dac0ab1fb2e_19 e
set_option maxRecDepth 4096 in
example : tests check_9dac0ab1fb2e_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第十一条（节选）　常务委员会监察和司法工作机构具体处理下列申诉、控告和检举等涉法涉诉问题：（一）公民、法人和其他组织向常务委员会有关工作机构提出的涉法涉诉问题；（二）常务委员会组织的视察、执法检查、专题调查研究等工作中发现的涉法涉诉问题；（三）本级人民代表大会代表提出的涉法涉诉问题。
连续编号分项核对·列举事项的分项归属
-/
def check_2610cae826b7_11 : Rule :=
  ⟨"常务委员会监察和司法工作机构具体处理下列申诉、控告和检举等涉法涉诉问题：", .candidate, ["公民、法人和其他组织向常务委员会有关工作机构提出的涉法涉诉问题", "常务委员会组织的视察、执法检查、专题调查研究等工作中发现的涉法涉诉问题", "本级人民代表大会代表提出的涉法涉诉问题"]⟩
theorem rule_2610cae826b7_11 (e : Evidence) :
    confirmed check_2610cae826b7_11 e = true ↔ e.sameCase = true ∧ e.common check_2610cae826b7_11.head = .yes ∧
      (∃ s ∈ check_2610cae826b7_11.items, matched check_2610cae826b7_11 e s = true) ∧
      (requiresAll check_2610cae826b7_11.mode = true → ∀ s ∈ check_2610cae826b7_11.items, accounted check_2610cae826b7_11 e s = true) :=
  confirmed_iff check_2610cae826b7_11 e
set_option maxRecDepth 4096 in
example : tests check_2610cae826b7_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三十七条（节选）　制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，备案审查工作机构、相关专门委员会或者常务委员会工作机构依法提出下列建议、议案，由常务委员会主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_b59bc37483d7_37 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，备案审查工作机构、相关专门委员会或者常务委员会工作机构依法提出下列建议、议案，由常务委员会主任会议决定提请常务委员会会议审议：", .candidate, ["确认有关规范性文件违反法律法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销"]⟩
theorem rule_b59bc37483d7_37 (e : Evidence) :
    confirmed check_b59bc37483d7_37 e = true ↔ e.sameCase = true ∧ e.common check_b59bc37483d7_37.head = .yes ∧
      (∃ s ∈ check_b59bc37483d7_37.items, matched check_b59bc37483d7_37 e s = true) ∧
      (requiresAll check_b59bc37483d7_37.mode = true → ∀ s ∈ check_b59bc37483d7_37.items, accounted check_b59bc37483d7_37 e s = true) :=
  confirmed_iff check_b59bc37483d7_37 e
set_option maxRecDepth 4096 in
example : tests check_b59bc37483d7_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第九条（节选）　商会根据需要，向会员提供下列服务：（一）宣传法律法规、行业动态、税收金融和产业政策等；（二）指导会员提高经营管理水平；（三）搭建公共服务平台，为会员提供融资、信息、法律、技术、人才等服务，助推企业创新发展；（四）开展会员培训，提供咨询服务；（五）组织会员参加各种展销会、交易会等经贸活动，依法开展国内外经济技术合作交流；（六）法律法规及商会章程规定的其他服务职能。
连续编号分项核对·列举事项的分项归属
-/
def check_9a2f85d84462_9 : Rule :=
  ⟨"商会根据需要，向会员提供下列服务：", .candidate, ["宣传法律法规、行业动态、税收金融和产业政策等", "指导会员提高经营管理水平", "搭建公共服务平台，为会员提供融资、信息、法律、技术、人才等服务，助推企业创新发展", "开展会员培训，提供咨询服务", "组织会员参加各种展销会、交易会等经贸活动，依法开展国内外经济技术合作交流", "法律法规及商会章程规定的其他服务职能"]⟩
theorem rule_9a2f85d84462_9 (e : Evidence) :
    confirmed check_9a2f85d84462_9 e = true ↔ e.sameCase = true ∧ e.common check_9a2f85d84462_9.head = .yes ∧
      (∃ s ∈ check_9a2f85d84462_9.items, matched check_9a2f85d84462_9 e s = true) ∧
      (requiresAll check_9a2f85d84462_9.mode = true → ∀ s ∈ check_9a2f85d84462_9.items, accounted check_9a2f85d84462_9 e s = true) :=
  confirmed_iff check_9a2f85d84462_9 e
set_option maxRecDepth 4096 in
example : tests check_9a2f85d84462_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十二条（节选）　全民所有制单位和城市集体所有制单位占用农民集体所有的土地进行非农业建设的，按下列规定确定权属：（一）一九六六年五月十六日以前占用的，其所有权属于国家，使用权属于用地单位；（二）一九六六年五月十六日至一九八二年五月十三日期间占用，经县级以上人民政府批准，或双方已签订用地协议的，或已通过调换土地、安置劳力、物资支援、经济资助等形式作了补偿的，其土地所有权属于国家，使用权属于用地单位。
连续编号分项核对·列举事项的分项归属
-/
def check_a790cf29f769_12 : Rule :=
  ⟨"全民所有制单位和城市集体所有制单位占用农民集体所有的土地进行非农业建设的，按下列规定确定权属：", .candidate, ["一九六六年五月十六日以前占用的，其所有权属于国家，使用权属于用地单位", "一九六六年五月十六日至一九八二年五月十三日期间占用，经县级以上人民政府批准，或双方已签订用地协议的，或已通过调换土地、安置劳力、物资支援、经济资助等形式作了补偿的，其土地所有权属于国家，使用权属于用地单位"]⟩
theorem rule_a790cf29f769_12 (e : Evidence) :
    confirmed check_a790cf29f769_12 e = true ↔ e.sameCase = true ∧ e.common check_a790cf29f769_12.head = .yes ∧
      (∃ s ∈ check_a790cf29f769_12.items, matched check_a790cf29f769_12 e s = true) ∧
      (requiresAll check_a790cf29f769_12.mode = true → ∀ s ∈ check_a790cf29f769_12.items, accounted check_a790cf29f769_12 e s = true) :=
  confirmed_iff check_a790cf29f769_12 e
set_option maxRecDepth 4096 in
example : tests check_a790cf29f769_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十九条（节选）　单位之间发生的土地权属争议，按下列规定确定处理机关：（一）争议土地在县（市、区）行政区域内的由其所在县（市、区）人民政府处理；（二）争议土地跨行政区域的，由其共同的上一级人民政府处理；（三）省外或省属以上单位（含省属单位）与其他单位发生争议的，由争议土地所在地的县级人民政府提出处理意见，报设区的市人民政府与省自然资源部门协商一致后裁定；协商不一致的，报省人民政府裁定。
连续编号分项核对·列举事项的分项归属
-/
def check_a790cf29f769_29 : Rule :=
  ⟨"单位之间发生的土地权属争议，按下列规定确定处理机关：", .candidate, ["争议土地在县（市、区）行政区域内的由其所在县（市、区）人民政府处理", "争议土地跨行政区域的，由其共同的上一级人民政府处理", "省外或省属以上单位（含省属单位）与其他单位发生争议的，由争议土地所在地的县级人民政府提出处理意见，报设区的市人民政府与省自然资源部门协商一致后裁定；协商不一致的，报省人民政府裁定"]⟩
theorem rule_a790cf29f769_29 (e : Evidence) :
    confirmed check_a790cf29f769_29 e = true ↔ e.sameCase = true ∧ e.common check_a790cf29f769_29.head = .yes ∧
      (∃ s ∈ check_a790cf29f769_29.items, matched check_a790cf29f769_29 e s = true) ∧
      (requiresAll check_a790cf29f769_29.mode = true → ∀ s ∈ check_a790cf29f769_29.items, accounted check_a790cf29f769_29 e s = true) :=
  confirmed_iff check_a790cf29f769_29 e
set_option maxRecDepth 4096 in
example : tests check_a790cf29f769_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第九条（节选）　省人民政府自然资源主管部门管辖下列案件：（一）设区的市人民政府及其自然资源主管部门非法批准农用地转用、征收、使用土地，违法违规办理规划许可的土地违法案件；（二）跨设区的市行政区域的土地违法案件；（三）自然资源部、省人民政府要求其管辖的土地违法案件；（四）其他在全省范围内有重大影响的土地违法案件。
连续编号分项核对·列举事项的分项归属
-/
def check_6cdff15f2dab_9 : Rule :=
  ⟨"省人民政府自然资源主管部门管辖下列案件：", .candidate, ["设区的市人民政府及其自然资源主管部门非法批准农用地转用、征收、使用土地，违法违规办理规划许可的土地违法案件", "跨设区的市行政区域的土地违法案件", "自然资源部、省人民政府要求其管辖的土地违法案件", "其他在全省范围内有重大影响的土地违法案件"]⟩
theorem rule_6cdff15f2dab_9 (e : Evidence) :
    confirmed check_6cdff15f2dab_9 e = true ↔ e.sameCase = true ∧ e.common check_6cdff15f2dab_9.head = .yes ∧
      (∃ s ∈ check_6cdff15f2dab_9.items, matched check_6cdff15f2dab_9 e s = true) ∧
      (requiresAll check_6cdff15f2dab_9.mode = true → ∀ s ∈ check_6cdff15f2dab_9.items, accounted check_6cdff15f2dab_9 e s = true) :=
  confirmed_iff check_6cdff15f2dab_9 e
set_option maxRecDepth 4096 in
example : tests check_6cdff15f2dab_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第十条（节选）　设区的市人民政府自然资源主管部门管辖下列案件：（一）县级人民政府及其自然资源主管部门非法批准农用地转用、征收、使用土地，违法违规办理规划许可的土地违法案件；（二）设区的市市辖区内单位和个人违反土地管理、国土空间规划法律、法规的案件；（三）跨县级行政区域的土地违法案件；（四）其他在本行政区域内有重大影响的土地违法案件。
连续编号分项核对·列举事项的分项归属
-/
def check_6cdff15f2dab_10 : Rule :=
  ⟨"设区的市人民政府自然资源主管部门管辖下列案件：", .candidate, ["县级人民政府及其自然资源主管部门非法批准农用地转用、征收、使用土地，违法违规办理规划许可的土地违法案件", "设区的市市辖区内单位和个人违反土地管理、国土空间规划法律、法规的案件", "跨县级行政区域的土地违法案件", "其他在本行政区域内有重大影响的土地违法案件"]⟩
theorem rule_6cdff15f2dab_10 (e : Evidence) :
    confirmed check_6cdff15f2dab_10 e = true ↔ e.sameCase = true ∧ e.common check_6cdff15f2dab_10.head = .yes ∧
      (∃ s ∈ check_6cdff15f2dab_10.items, matched check_6cdff15f2dab_10 e s = true) ∧
      (requiresAll check_6cdff15f2dab_10.mode = true → ∀ s ∈ check_6cdff15f2dab_10.items, accounted check_6cdff15f2dab_10 e s = true) :=
  confirmed_iff check_6cdff15f2dab_10 e
set_option maxRecDepth 4096 in
example : tests check_6cdff15f2dab_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第四十一条（节选）　国务院金融管理部门驻皖机构、地方金融监督管理部门对涉嫌非法金融活动依法开展调查处置的，县级以上人民政府根据需要组织、协调有关部门采取下列监督检查措施：（一）登记主管机关加强对相关组织名称、经营范围和股东等登记事项的监督检查；（二）市场监督管理、网信等部门加强对相关组织和个人广告宣传、金融信息服务等事项的监督检查；（三）通信管理部门加强对相关组织和个人网站、移动应用程序等事项的监督检查；（四）税务部门加强对相关组织和个人纳税事项的监督检查；（五）有关行业主管部门、监督管理部门加强对相关组织和个人从业行为的监督检查。
连续编号分项核对·列举事项的分项归属
-/
def check_1397b993d278_41 : Rule :=
  ⟨"国务院金融管理部门驻皖机构、地方金融监督管理部门对涉嫌非法金融活动依法开展调查处置的，县级以上人民政府根据需要组织、协调有关部门采取下列监督检查措施：", .candidate, ["登记主管机关加强对相关组织名称、经营范围和股东等登记事项的监督检查", "市场监督管理、网信等部门加强对相关组织和个人广告宣传、金融信息服务等事项的监督检查", "通信管理部门加强对相关组织和个人网站、移动应用程序等事项的监督检查", "税务部门加强对相关组织和个人纳税事项的监督检查", "有关行业主管部门、监督管理部门加强对相关组织和个人从业行为的监督检查"]⟩
theorem rule_1397b993d278_41 (e : Evidence) :
    confirmed check_1397b993d278_41 e = true ↔ e.sameCase = true ∧ e.common check_1397b993d278_41.head = .yes ∧
      (∃ s ∈ check_1397b993d278_41.items, matched check_1397b993d278_41 e s = true) ∧
      (requiresAll check_1397b993d278_41.mode = true → ∀ s ∈ check_1397b993d278_41.items, accounted check_1397b993d278_41 e s = true) :=
  confirmed_iff check_1397b993d278_41 e
set_option maxRecDepth 4096 in
example : tests check_1397b993d278_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十一条（节选）　城市环境卫生的清扫保洁，按照下列规定分工负责：（一）城市街道、广场、桥梁和公共水域，由城市人民政府市容环境卫生行政主管部门或者街道办事处负责；（二）居住区，实施物业管理的，由物业管理单位负责；未实施物业管理的，由街道办事处或者原产权单位负责；（三）机场、车站、码头、停车场、公园、旅游景点、文化体育娱乐场所等公共场所和所属公共绿地，由管理者或者经营者负责；（四）集贸市场和各类专业市场，由产权单位或者经营者负责；（五）各类摊点、售货亭、电话亭等，由经营者负责；（六）建筑工地由施工单位负责；（七）城市港口客货码头作业范围内的水面，由港口客货码头经营者责成作业者负责；（八）穿越城市的铁路、公路及其沿线，由城市人民政府市容环境卫生行政主管部门、产权单位或者经营者负责；（九）机关、团体、部队、企事业单位的内部区域以及城市人民政府市容环境卫生行政主管部门划分的卫生责任区由责任单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_1c86b9f9bc44_21 : Rule :=
  ⟨"城市环境卫生的清扫保洁，按照下列规定分工负责：", .candidate, ["城市街道、广场、桥梁和公共水域，由城市人民政府市容环境卫生行政主管部门或者街道办事处负责", "居住区，实施物业管理的，由物业管理单位负责；未实施物业管理的，由街道办事处或者原产权单位负责", "机场、车站、码头、停车场、公园、旅游景点、文化体育娱乐场所等公共场所和所属公共绿地，由管理者或者经营者负责", "集贸市场和各类专业市场，由产权单位或者经营者负责", "各类摊点、售货亭、电话亭等，由经营者负责", "建筑工地由施工单位负责", "城市港口客货码头作业范围内的水面，由港口客货码头经营者责成作业者负责", "穿越城市的铁路、公路及其沿线，由城市人民政府市容环境卫生行政主管部门、产权单位或者经营者负责", "机关、团体、部队、企事业单位的内部区域以及城市人民政府市容环境卫生行政主管部门划分的卫生责任区由责任单位负责"]⟩
theorem rule_1c86b9f9bc44_21 (e : Evidence) :
    confirmed check_1c86b9f9bc44_21 e = true ↔ e.sameCase = true ∧ e.common check_1c86b9f9bc44_21.head = .yes ∧
      (∃ s ∈ check_1c86b9f9bc44_21.items, matched check_1c86b9f9bc44_21 e s = true) ∧
      (requiresAll check_1c86b9f9bc44_21.mode = true → ∀ s ∈ check_1c86b9f9bc44_21.items, accounted check_1c86b9f9bc44_21 e s = true) :=
  confirmed_iff check_1c86b9f9bc44_21 e
set_option maxRecDepth 4096 in
example : tests check_1c86b9f9bc44_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第二十一条（节选）　下列房地产不得设定抵押：（一）权属有争议或未领取房地产权证书的房地产；（二）学校、幼儿园、医院等以公益为目的的事业单位、社会团体的教育设施、医疗卫生设施和其他社会公益设施；（三）列入文物保护的建筑物和有重要纪念意义的其他建筑物；（四）已依法公告列入拆迁范围的房地产；（五）以划拨方式取得的尚未建有地上房屋及其他附属物的土地使用权；（六）被依法查封、扣押、监管或以其他形式限制的房地产；（七）依法不得抵押的其他房地产。
连续编号分项核对·列举禁令的行为命中
-/
def check_3134aba95732_21 : Rule :=
  ⟨"下列房地产不得设定抵押：", .prohibited, ["权属有争议或未领取房地产权证书的房地产", "学校、幼儿园、医院等以公益为目的的事业单位、社会团体的教育设施、医疗卫生设施和其他社会公益设施", "列入文物保护的建筑物和有重要纪念意义的其他建筑物", "已依法公告列入拆迁范围的房地产", "以划拨方式取得的尚未建有地上房屋及其他附属物的土地使用权", "被依法查封、扣押、监管或以其他形式限制的房地产", "依法不得抵押的其他房地产"]⟩
theorem rule_3134aba95732_21 (e : Evidence) :
    confirmed check_3134aba95732_21 e = true ↔ e.sameCase = true ∧ e.common check_3134aba95732_21.head = .yes ∧
      (∃ s ∈ check_3134aba95732_21.items, matched check_3134aba95732_21 e s = true) ∧
      (requiresAll check_3134aba95732_21.mode = true → ∀ s ∈ check_3134aba95732_21.items, accounted check_3134aba95732_21 e s = true) :=
  confirmed_iff check_3134aba95732_21 e
set_option maxRecDepth 4096 in
example : tests check_3134aba95732_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三十条（节选）　下列房屋不得出租：（一）未依法登记领取权属证书的；（二）共有房屋未经其他共有人同意的；（三）经鉴定属于危险房屋的；（四）已抵押的房屋未经抵押权人同意的；（五）法律、法规规定禁止出租的。
连续编号分项核对·列举禁令的行为命中
-/
def check_3134aba95732_30 : Rule :=
  ⟨"下列房屋不得出租：", .prohibited, ["未依法登记领取权属证书的", "共有房屋未经其他共有人同意的", "经鉴定属于危险房屋的", "已抵押的房屋未经抵押权人同意的", "法律、法规规定禁止出租的"]⟩
theorem rule_3134aba95732_30 (e : Evidence) :
    confirmed check_3134aba95732_30 e = true ↔ e.sameCase = true ∧ e.common check_3134aba95732_30.head = .yes ∧
      (∃ s ∈ check_3134aba95732_30.items, matched check_3134aba95732_30 e s = true) ∧
      (requiresAll check_3134aba95732_30.mode = true → ∀ s ∈ check_3134aba95732_30.items, accounted check_3134aba95732_30 e s = true) :=
  confirmed_iff check_3134aba95732_30 e
set_option maxRecDepth 4096 in
example : tests check_3134aba95732_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第四十一条（节选）　县级以上人民政府教育督导机构对下列义务教育实施情况进行督导：（一）执行国家教育方针政策，实施义务教育法律、法规和规章；（二）义务教育经费的投入、管理和使用；（三）义务教育学校师资队伍建设；（四）实施素质教育和促进义务教育均衡发展；（五）教育教学质量和学校办学水平；（六）其他需要依法督导的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_32660792da83_41 : Rule :=
  ⟨"县级以上人民政府教育督导机构对下列义务教育实施情况进行督导：", .candidate, ["执行国家教育方针政策，实施义务教育法律、法规和规章", "义务教育经费的投入、管理和使用", "义务教育学校师资队伍建设", "实施素质教育和促进义务教育均衡发展", "教育教学质量和学校办学水平", "其他需要依法督导的事项"]⟩
theorem rule_32660792da83_41 (e : Evidence) :
    confirmed check_32660792da83_41 e = true ↔ e.sameCase = true ∧ e.common check_32660792da83_41.head = .yes ∧
      (∃ s ∈ check_32660792da83_41.items, matched check_32660792da83_41 e s = true) ∧
      (requiresAll check_32660792da83_41.mode = true → ∀ s ∈ check_32660792da83_41.items, accounted check_32660792da83_41 e s = true) :=
  confirmed_iff check_32660792da83_41 e
set_option maxRecDepth 4096 in
example : tests check_32660792da83_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第十条（节选）　统一组织家庭承包时，原户口在本村的下列人员，依法享有农村土地承包经营权：（一）解放军、武警部队的现役义务兵和符合国家有关规定的士官；（二）高等院校、中等专业学校在校学生；（三）正在服刑的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_f13257741bc5_10 : Rule :=
  ⟨"统一组织家庭承包时，原户口在本村的下列人员，依法享有农村土地承包经营权：", .candidate, ["解放军、武警部队的现役义务兵和符合国家有关规定的士官", "高等院校、中等专业学校在校学生", "正在服刑的人员"]⟩
theorem rule_f13257741bc5_10 (e : Evidence) :
    confirmed check_f13257741bc5_10 e = true ↔ e.sameCase = true ∧ e.common check_f13257741bc5_10.head = .yes ∧
      (∃ s ∈ check_f13257741bc5_10.items, matched check_f13257741bc5_10 e s = true) ∧
      (requiresAll check_f13257741bc5_10.mode = true → ∀ s ∈ check_f13257741bc5_10.items, accounted check_f13257741bc5_10 e s = true) :=
  confirmed_iff check_f13257741bc5_10 e
set_option maxRecDepth 4096 in
example : tests check_f13257741bc5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第二十七条（节选）　公安机关应当采取下列措施协助人民法院执行人身安全保护令：（一）在二十四小时内核实身份信息；（二）监督被申请人遵守人身安全保护令；（三）发现被申请人违反人身安全保护令或者接到被申请人违反人身安全保护令的报案后，及时出警处置，并向人民法院通报被申请人违反人身安全保护令的情况。
连续编号分项核对·逐项要求的履行记录
-/
def check_d3fa09ece13e_27 : Rule :=
  ⟨"公安机关应当采取下列措施协助人民法院执行人身安全保护令：", .duty, ["在二十四小时内核实身份信息", "监督被申请人遵守人身安全保护令", "发现被申请人违反人身安全保护令或者接到被申请人违反人身安全保护令的报案后，及时出警处置，并向人民法院通报被申请人违反人身安全保护令的情况"]⟩
theorem rule_d3fa09ece13e_27 (e : Evidence) :
    confirmed check_d3fa09ece13e_27 e = true ↔ e.sameCase = true ∧ e.common check_d3fa09ece13e_27.head = .yes ∧
      (∃ s ∈ check_d3fa09ece13e_27.items, matched check_d3fa09ece13e_27 e s = true) ∧
      (requiresAll check_d3fa09ece13e_27.mode = true → ∀ s ∈ check_d3fa09ece13e_27.items, accounted check_d3fa09ece13e_27 e s = true) :=
  confirmed_iff check_d3fa09ece13e_27 e
set_option maxRecDepth 4096 in
example : tests check_d3fa09ece13e_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十条（节选）　下列情形，应当以普通话为基本用语：（一）广播电台、电视台的播音、主持、采访等；（二）电影、电视剧用语；（三）运动会、博览会、演唱会、庆典活动等的解说；（四）展览馆、博物馆、纪念馆、科技馆等的讲解；（五）面向公众服务的导游、播音、话务等。
连续编号分项核对·列举事项的分项归属
-/
def check_b5b9dd7015e2_10 : Rule :=
  ⟨"下列情形，应当以普通话为基本用语：", .candidate, ["广播电台、电视台的播音、主持、采访等", "电影、电视剧用语", "运动会、博览会、演唱会、庆典活动等的解说", "展览馆、博物馆、纪念馆、科技馆等的讲解", "面向公众服务的导游、播音、话务等"]⟩
theorem rule_b5b9dd7015e2_10 (e : Evidence) :
    confirmed check_b5b9dd7015e2_10 e = true ↔ e.sameCase = true ∧ e.common check_b5b9dd7015e2_10.head = .yes ∧
      (∃ s ∈ check_b5b9dd7015e2_10.items, matched check_b5b9dd7015e2_10 e s = true) ∧
      (requiresAll check_b5b9dd7015e2_10.mode = true → ∀ s ∈ check_b5b9dd7015e2_10.items, accounted check_b5b9dd7015e2_10 e s = true) :=
  confirmed_iff check_b5b9dd7015e2_10 e
set_option maxRecDepth 4096 in
example : tests check_b5b9dd7015e2_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十四条（节选）　下列人员的普通话水平应当分别达到以下等级标准：（一）国家机关工作人员为三级甲等以上；（二）学校及其他教育机构中的教师为二级乙等以上，其中语文、对外汉语教学教师、幼儿园教师为二级甲等以上，普通话语音教师和播音、主持、影视剧表演等专业教师为一级乙等以上；行政管理、教学辅助人员为三级甲等以上；（三）播音员、节目主持人和影视话剧演员为一级乙等以上，其中省级广播电台、电视台的播音员和节目主持人为一级甲等；（四）公共服务行业的播音、解说、话务、导游等特定岗位人员为二级乙等以上；（五）高等院校和中等职业学校的毕业生为二级乙等以上。
连续编号分项核对·列举事项的分项归属
-/
def check_b5b9dd7015e2_14 : Rule :=
  ⟨"下列人员的普通话水平应当分别达到以下等级标准：", .candidate, ["国家机关工作人员为三级甲等以上", "学校及其他教育机构中的教师为二级乙等以上，其中语文、对外汉语教学教师、幼儿园教师为二级甲等以上，普通话语音教师和播音、主持、影视剧表演等专业教师为一级乙等以上；行政管理、教学辅助人员为三级甲等以上", "播音员、节目主持人和影视话剧演员为一级乙等以上，其中省级广播电台、电视台的播音员和节目主持人为一级甲等", "公共服务行业的播音、解说、话务、导游等特定岗位人员为二级乙等以上", "高等院校和中等职业学校的毕业生为二级乙等以上"]⟩
theorem rule_b5b9dd7015e2_14 (e : Evidence) :
    confirmed check_b5b9dd7015e2_14 e = true ↔ e.sameCase = true ∧ e.common check_b5b9dd7015e2_14.head = .yes ∧
      (∃ s ∈ check_b5b9dd7015e2_14.items, matched check_b5b9dd7015e2_14 e s = true) ∧
      (requiresAll check_b5b9dd7015e2_14.mode = true → ∀ s ∈ check_b5b9dd7015e2_14.items, accounted check_b5b9dd7015e2_14 e s = true) :=
  confirmed_iff check_b5b9dd7015e2_14 e
set_option maxRecDepth 4096 in
example : tests check_b5b9dd7015e2_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十四条（节选）　省人民政府授权的机构对设区的市、县（市）人民政府下列土地利用和土地管理情况进行督察：（一）耕地保护情况；（二）土地节约集约利用情况；（三）国土空间规划编制和实施情况；（四）国家和省有关土地管理重大决策落实情况；（五）土地管理法律、法规执行情况；（六）其他土地利用和土地管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_9f8569187095_64 : Rule :=
  ⟨"省人民政府授权的机构对设区的市、县（市）人民政府下列土地利用和土地管理情况进行督察：", .candidate, ["耕地保护情况", "土地节约集约利用情况", "国土空间规划编制和实施情况", "国家和省有关土地管理重大决策落实情况", "土地管理法律、法规执行情况", "其他土地利用和土地管理情况"]⟩
theorem rule_9f8569187095_64 (e : Evidence) :
    confirmed check_9f8569187095_64 e = true ↔ e.sameCase = true ∧ e.common check_9f8569187095_64.head = .yes ∧
      (∃ s ∈ check_9f8569187095_64.items, matched check_9f8569187095_64 e s = true) ∧
      (requiresAll check_9f8569187095_64.mode = true → ∀ s ∈ check_9f8569187095_64.items, accounted check_9f8569187095_64 e s = true) :=
  confirmed_iff check_9f8569187095_64 e
set_option maxRecDepth 4096 in
example : tests check_9f8569187095_64 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第十八条（节选）　下列人员或者企业可以按照国家和省规定申请小额担保贷款，并享受财政贴息：（一）从事个体经营自筹资金不足的登记失业人员；（二）当年新招用的登记失业人员达到规定比例，并与其签订一年以上期限劳动合同的劳动密集型小企业；（三）符合规定条件的其他人员或者企业。
连续编号分项核对·列举事项的分项归属
-/
def check_f70dffa541a2_18 : Rule :=
  ⟨"下列人员或者企业可以按照国家和省规定申请小额担保贷款，并享受财政贴息：", .candidate, ["从事个体经营自筹资金不足的登记失业人员", "当年新招用的登记失业人员达到规定比例，并与其签订一年以上期限劳动合同的劳动密集型小企业", "符合规定条件的其他人员或者企业"]⟩
theorem rule_f70dffa541a2_18 (e : Evidence) :
    confirmed check_f70dffa541a2_18 e = true ↔ e.sameCase = true ∧ e.common check_f70dffa541a2_18.head = .yes ∧
      (∃ s ∈ check_f70dffa541a2_18.items, matched check_f70dffa541a2_18 e s = true) ∧
      (requiresAll check_f70dffa541a2_18.mode = true → ∀ s ∈ check_f70dffa541a2_18.items, accounted check_f70dffa541a2_18 e s = true) :=
  confirmed_iff check_f70dffa541a2_18 e
set_option maxRecDepth 4096 in
example : tests check_f70dffa541a2_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第六条（节选）　依法必须招标的项目，有下列情形之一的，可以不进行招标：（一）涉及国家安全、国家秘密、抢险救灾或者属于利用扶贫资金实行以工代赈、需要使用农民工等特殊情况的；（二）建设项目的勘察、设计，采用特定专利或者专有技术的，或者其建筑艺术造型有特殊要求，并经项目主管部门批准的；（三）法律、法规、规章规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_a387c888d0f2_6 : Rule :=
  ⟨"依法必须招标的项目，有下列情形之一的，可以不进行招标：", .reason, ["涉及国家安全、国家秘密、抢险救灾或者属于利用扶贫资金实行以工代赈、需要使用农民工等特殊情况的", "建设项目的勘察、设计，采用特定专利或者专有技术的，或者其建筑艺术造型有特殊要求，并经项目主管部门批准的", "法律、法规、规章规定的其他情形"]⟩
theorem rule_a387c888d0f2_6 (e : Evidence) :
    confirmed check_a387c888d0f2_6 e = true ↔ e.sameCase = true ∧ e.common check_a387c888d0f2_6.head = .yes ∧
      (∃ s ∈ check_a387c888d0f2_6.items, matched check_a387c888d0f2_6 e s = true) ∧
      (requiresAll check_a387c888d0f2_6.mode = true → ∀ s ∈ check_a387c888d0f2_6.items, accounted check_a387c888d0f2_6 e s = true) :=
  confirmed_iff check_a387c888d0f2_6 e
set_option maxRecDepth 4096 in
example : tests check_a387c888d0f2_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第九条（节选）　下列区域应当划定为水土流失重点预防区：（一）大别山区、皖南山区和长江、淮河、巢湖的水源涵养区；（二）自然保护区、风景名胜区、森林公园、饮用水水源保护区；（三）梯田集中分布区；（四）水土流失潜在危险较大的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_7613982e552a_9 : Rule :=
  ⟨"下列区域应当划定为水土流失重点预防区：", .candidate, ["大别山区、皖南山区和长江、淮河、巢湖的水源涵养区", "自然保护区、风景名胜区、森林公园、饮用水水源保护区", "梯田集中分布区", "水土流失潜在危险较大的其他区域"]⟩
theorem rule_7613982e552a_9 (e : Evidence) :
    confirmed check_7613982e552a_9 e = true ↔ e.sameCase = true ∧ e.common check_7613982e552a_9.head = .yes ∧
      (∃ s ∈ check_7613982e552a_9.items, matched check_7613982e552a_9 e s = true) ∧
      (requiresAll check_7613982e552a_9.mode = true → ∀ s ∈ check_7613982e552a_9.items, accounted check_7613982e552a_9 e s = true) :=
  confirmed_iff check_7613982e552a_9 e
set_option maxRecDepth 4096 in
example : tests check_7613982e552a_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第十条（节选）　下列区域应当划定为水土流失重点治理区：（一）崩塌、滑坡危险区和泥石流易发区；（二）荒山、荒坡和坡耕地分布集中的区域；（三）废弃矿山（场）、采石宕口；（四）大型基础设施工程建设迹地；（五）水土流失轻度以上的山区、丘陵区、平原沙土区等区域。
连续编号分项核对·列举事项的分项归属
-/
def check_7613982e552a_10 : Rule :=
  ⟨"下列区域应当划定为水土流失重点治理区：", .candidate, ["崩塌、滑坡危险区和泥石流易发区", "荒山、荒坡和坡耕地分布集中的区域", "废弃矿山（场）、采石宕口", "大型基础设施工程建设迹地", "水土流失轻度以上的山区、丘陵区、平原沙土区等区域"]⟩
theorem rule_7613982e552a_10 (e : Evidence) :
    confirmed check_7613982e552a_10 e = true ↔ e.sameCase = true ∧ e.common check_7613982e552a_10.head = .yes ∧
      (∃ s ∈ check_7613982e552a_10.items, matched check_7613982e552a_10 e s = true) ∧
      (requiresAll check_7613982e552a_10.mode = true → ∀ s ∈ check_7613982e552a_10.items, accounted check_7613982e552a_10 e s = true) :=
  confirmed_iff check_7613982e552a_10 e
set_option maxRecDepth 4096 in
example : tests check_7613982e552a_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第二十二条（节选）　烟草专卖行政主管部门查处违反烟草专卖法律、法规的案件时，可以行使下列职权：（一）询问违法案件的当事人、嫌疑人和证人；（二）查阅、复制与违法活动有关的合同、发票、帐册、单据、记录、文件、业务函电和其他资料；（三）自行或者会同有关行政主管部门，在机场、车站、码头、商品交易市场和烟草专卖品存放地依法进行烟草专卖检查；（四）根据已经取得的违法嫌疑证据或者举报，自行或者会同有关行政主管部门，依法对非法运输烟草专卖品的车辆或者船舶进行检查；（五）处理有关涉案物品时，对可能灭失或者以后难以取得证据的，可以先行登记保存；（六）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_88171c16cdfe_22 : Rule :=
  ⟨"烟草专卖行政主管部门查处违反烟草专卖法律、法规的案件时，可以行使下列职权：", .candidate, ["询问违法案件的当事人、嫌疑人和证人", "查阅、复制与违法活动有关的合同、发票、帐册、单据、记录、文件、业务函电和其他资料", "自行或者会同有关行政主管部门，在机场、车站、码头、商品交易市场和烟草专卖品存放地依法进行烟草专卖检查", "根据已经取得的违法嫌疑证据或者举报，自行或者会同有关行政主管部门，依法对非法运输烟草专卖品的车辆或者船舶进行检查", "处理有关涉案物品时，对可能灭失或者以后难以取得证据的，可以先行登记保存", "法律、法规规定的其他职权"]⟩
theorem rule_88171c16cdfe_22 (e : Evidence) :
    confirmed check_88171c16cdfe_22 e = true ↔ e.sameCase = true ∧ e.common check_88171c16cdfe_22.head = .yes ∧
      (∃ s ∈ check_88171c16cdfe_22.items, matched check_88171c16cdfe_22 e s = true) ∧
      (requiresAll check_88171c16cdfe_22.mode = true → ∀ s ∈ check_88171c16cdfe_22.items, accounted check_88171c16cdfe_22 e s = true) :=
  confirmed_iff check_88171c16cdfe_22 e
set_option maxRecDepth 4096 in
example : tests check_88171c16cdfe_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十九条（节选）　事故调查组的职责：（一）查明事故发生的过程、原因、伤亡和经济损失情况；（二）确定事故的性质和责任者；（三）提出对事故责任者的处理建议和提出防范措施建议；（四）写出事故调查报告。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_f641ea2e23fc_39 : Rule :=
  ⟨"事故调查组的职责：", .role, ["查明事故发生的过程、原因、伤亡和经济损失情况", "确定事故的性质和责任者", "提出对事故责任者的处理建议和提出防范措施建议", "写出事故调查报告"]⟩
theorem rule_f641ea2e23fc_39 (e : Evidence) :
    confirmed check_f641ea2e23fc_39 e = true ↔ e.sameCase = true ∧ e.common check_f641ea2e23fc_39.head = .yes ∧
      (∃ s ∈ check_f641ea2e23fc_39.items, matched check_f641ea2e23fc_39 e s = true) ∧
      (requiresAll check_f641ea2e23fc_39.mode = true → ∀ s ∈ check_f641ea2e23fc_39.items, accounted check_f641ea2e23fc_39 e s = true) :=
  confirmed_iff check_f641ea2e23fc_39 e
set_option maxRecDepth 4096 in
example : tests check_f641ea2e23fc_39 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第二十条（节选）　承储政府粮食储备的企业或者其他组织应当按照下列规定加强对承储粮食的数量、质量、储存安全管理：（一）建立健全内部管理制度，落实安全生产责任和消防安全责任；（二）全过程记录承储粮食收购、销售、轮换、动用等信息，实现对承储粮食信息的实时采集、处理、传输、共享，确保可查询、可追溯；（三）执行储备粮食质量安全检验监测制度；（四）实施粮食安全风险事项报告制度；（五）实行专仓储存、专人保管、专账记载，不得虚报、瞒报政府粮食储备数量、质量、品种，保证账实相符、账账相符、储存安全。
连续编号分项核对·列举事项的分项归属
-/
def check_6af9ac4b316a_20 : Rule :=
  ⟨"承储政府粮食储备的企业或者其他组织应当按照下列规定加强对承储粮食的数量、质量、储存安全管理：", .candidate, ["建立健全内部管理制度，落实安全生产责任和消防安全责任", "全过程记录承储粮食收购、销售、轮换、动用等信息，实现对承储粮食信息的实时采集、处理、传输、共享，确保可查询、可追溯", "执行储备粮食质量安全检验监测制度", "实施粮食安全风险事项报告制度", "实行专仓储存、专人保管、专账记载，不得虚报、瞒报政府粮食储备数量、质量、品种，保证账实相符、账账相符、储存安全"]⟩
theorem rule_6af9ac4b316a_20 (e : Evidence) :
    confirmed check_6af9ac4b316a_20 e = true ↔ e.sameCase = true ∧ e.common check_6af9ac4b316a_20.head = .yes ∧
      (∃ s ∈ check_6af9ac4b316a_20.items, matched check_6af9ac4b316a_20 e s = true) ∧
      (requiresAll check_6af9ac4b316a_20.mode = true → ∀ s ∈ check_6af9ac4b316a_20.items, accounted check_6af9ac4b316a_20 e s = true) :=
  confirmed_iff check_6af9ac4b316a_20 e
set_option maxRecDepth 4096 in
example : tests check_6af9ac4b316a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十四条（节选）　审计机关对下列社会公益性资金和其他专项资金的财务收支进行审计监督：（一）养老、医疗、工伤、失业、生育等社会保险基金；（二）救济、救灾、扶贫等社会救济资金；（三）发展社会福利事业的社会福利资金；（四）住房公积金、廉租住房资金、房屋专项维修资金；（五）政府部门管理的和有关组织受政府委托管理的社会捐赠资金、彩票公益金及其他社会公益性资金；（六）国有土地收益资金；（七）国际组织和外国政府援助资金、贷款；（八）农业、环境保护、教育、科学技术、文化、卫生、计划生育、体育等财政专项资金；（九）法律、法规规定应当接受审计监督的其他专项资金。
连续编号分项核对·列举事项的分项归属
-/
def check_21f3867fc71d_24 : Rule :=
  ⟨"审计机关对下列社会公益性资金和其他专项资金的财务收支进行审计监督：", .candidate, ["养老、医疗、工伤、失业、生育等社会保险基金", "救济、救灾、扶贫等社会救济资金", "发展社会福利事业的社会福利资金", "住房公积金、廉租住房资金、房屋专项维修资金", "政府部门管理的和有关组织受政府委托管理的社会捐赠资金、彩票公益金及其他社会公益性资金", "国有土地收益资金", "国际组织和外国政府援助资金、贷款", "农业、环境保护、教育、科学技术、文化、卫生、计划生育、体育等财政专项资金", "法律、法规规定应当接受审计监督的其他专项资金"]⟩
theorem rule_21f3867fc71d_24 (e : Evidence) :
    confirmed check_21f3867fc71d_24 e = true ↔ e.sameCase = true ∧ e.common check_21f3867fc71d_24.head = .yes ∧
      (∃ s ∈ check_21f3867fc71d_24.items, matched check_21f3867fc71d_24 e s = true) ∧
      (requiresAll check_21f3867fc71d_24.mode = true → ∀ s ∈ check_21f3867fc71d_24.items, accounted check_21f3867fc71d_24 e s = true) :=
  confirmed_iff check_21f3867fc71d_24 e
set_option maxRecDepth 4096 in
example : tests check_21f3867fc71d_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第五条（节选）　编制建设工程造价，依据下列规范、指标、定额、价格信息进行：（一）工程量清单计价规范；（二）投资估算指标、设计概算定额、施工图预算定额、工程费用定额、工期定额；（三）人工、材料、设备、施工机械台班等市场价格信息；（四）企业定额；（五）国家和省规定的其他依据。
连续编号分项核对·列举事项的分项归属
-/
def check_49976b2cb930_5 : Rule :=
  ⟨"编制建设工程造价，依据下列规范、指标、定额、价格信息进行：", .candidate, ["工程量清单计价规范", "投资估算指标、设计概算定额、施工图预算定额、工程费用定额、工期定额", "人工、材料、设备、施工机械台班等市场价格信息", "企业定额", "国家和省规定的其他依据"]⟩
theorem rule_49976b2cb930_5 (e : Evidence) :
    confirmed check_49976b2cb930_5 e = true ↔ e.sameCase = true ∧ e.common check_49976b2cb930_5.head = .yes ∧
      (∃ s ∈ check_49976b2cb930_5.items, matched check_49976b2cb930_5 e s = true) ∧
      (requiresAll check_49976b2cb930_5.mode = true → ∀ s ∈ check_49976b2cb930_5.items, accounted check_49976b2cb930_5 e s = true) :=
  confirmed_iff check_49976b2cb930_5 e
set_option maxRecDepth 4096 in
example : tests check_49976b2cb930_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第五条（节选）　县级以上人民政府征兵办公室，负责组织实施本行政区域的征兵工作，承担本级征兵工作领导小组以下日常工作：（一）宣传、实施有关征兵工作的法律、法规和政策；（二）制定本行政区域征兵的具体计划、工作安排、任务分配、保障方案和保证新兵质量的措施；（三）掌握兵役登记和征兵工作进展情况；（四）组织实施体格检查、政治考核、审定新兵、交接运输和接收退回新兵工作；（五）协助部队管理接（领）兵人员；（六）开展征兵工作总结和统计工作；（七）接待和处理征兵中的来信来访；（八）其他有关事宜。
连续编号分项核对·列举事项的分项归属
-/
def check_57076d6f3e8a_5 : Rule :=
  ⟨"县级以上人民政府征兵办公室，负责组织实施本行政区域的征兵工作，承担本级征兵工作领导小组以下日常工作：", .candidate, ["宣传、实施有关征兵工作的法律、法规和政策", "制定本行政区域征兵的具体计划、工作安排、任务分配、保障方案和保证新兵质量的措施", "掌握兵役登记和征兵工作进展情况", "组织实施体格检查、政治考核、审定新兵、交接运输和接收退回新兵工作", "协助部队管理接（领）兵人员", "开展征兵工作总结和统计工作", "接待和处理征兵中的来信来访", "其他有关事宜"]⟩
theorem rule_57076d6f3e8a_5 (e : Evidence) :
    confirmed check_57076d6f3e8a_5 e = true ↔ e.sameCase = true ∧ e.common check_57076d6f3e8a_5.head = .yes ∧
      (∃ s ∈ check_57076d6f3e8a_5.items, matched check_57076d6f3e8a_5 e s = true) ∧
      (requiresAll check_57076d6f3e8a_5.mode = true → ∀ s ∈ check_57076d6f3e8a_5.items, accounted check_57076d6f3e8a_5 e s = true) :=
  confirmed_iff check_57076d6f3e8a_5 e
set_option maxRecDepth 4096 in
example : tests check_57076d6f3e8a_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十四条（节选）　在技术市场活动中，有以下行为的，由工商行政管理部门按有关规定处罚：（一）未办理工商登记注册的技术中介机构和技术经纪人从事技术经营活动的；（二）利用技术合同进行欺诈等违法活动的；（三）利用技术交易会进行违法经营活动的；（四）广告主、广告经营者、广告发布者违反本条例规定的。
连续编号分项核对·列举事项的分项归属
-/
def check_ddacd40fa304_24 : Rule :=
  ⟨"在技术市场活动中，有以下行为的，由工商行政管理部门按有关规定处罚：", .candidate, ["未办理工商登记注册的技术中介机构和技术经纪人从事技术经营活动的", "利用技术合同进行欺诈等违法活动的", "利用技术交易会进行违法经营活动的", "广告主、广告经营者、广告发布者违反本条例规定的"]⟩
theorem rule_ddacd40fa304_24 (e : Evidence) :
    confirmed check_ddacd40fa304_24 e = true ↔ e.sameCase = true ∧ e.common check_ddacd40fa304_24.head = .yes ∧
      (∃ s ∈ check_ddacd40fa304_24.items, matched check_ddacd40fa304_24 e s = true) ∧
      (requiresAll check_ddacd40fa304_24.mode = true → ∀ s ∈ check_ddacd40fa304_24.items, accounted check_ddacd40fa304_24 e s = true) :=
  confirmed_iff check_ddacd40fa304_24 e
set_option maxRecDepth 4096 in
example : tests check_ddacd40fa304_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第十二条（节选）　教育督导机构对本级人民政府有关部门和下级人民政府实施的教育督导，包括下列事项：（一）教育法律、法规、规章和国家教育方针、政策的贯彻执行情况；（二）教育事业优先发展保障、教育相关规划的部署与落实、教育改革发展工作推进情况；（三）学前教育普及普惠、义务教育均衡发展、教育现代化和各级各类教育协调发展、教育公平统筹推进情况；（四）教育经费的投入、管理与使用情况；（五）办学条件的保障与改善以及教育教学环境优化情况；（六）校长队伍建设，人员配备、职称评定等教师队伍建设，以及教师和其他教育工作者的权益保障情况；（七）义务教育阶段学生作业负担和校外培训负担减轻工作及成效，依法依规查处教师校外有偿补课行为等情况；（八）教育热点、难点问题解决和教育突发事件处置情况；（九）应当依法督导的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_96c7bb66ac1e_12 : Rule :=
  ⟨"教育督导机构对本级人民政府有关部门和下级人民政府实施的教育督导，包括下列事项：", .candidate, ["教育法律、法规、规章和国家教育方针、政策的贯彻执行情况", "教育事业优先发展保障、教育相关规划的部署与落实、教育改革发展工作推进情况", "学前教育普及普惠、义务教育均衡发展、教育现代化和各级各类教育协调发展、教育公平统筹推进情况", "教育经费的投入、管理与使用情况", "办学条件的保障与改善以及教育教学环境优化情况", "校长队伍建设，人员配备、职称评定等教师队伍建设，以及教师和其他教育工作者的权益保障情况", "义务教育阶段学生作业负担和校外培训负担减轻工作及成效，依法依规查处教师校外有偿补课行为等情况", "教育热点、难点问题解决和教育突发事件处置情况", "应当依法督导的其他事项"]⟩
theorem rule_96c7bb66ac1e_12 (e : Evidence) :
    confirmed check_96c7bb66ac1e_12 e = true ↔ e.sameCase = true ∧ e.common check_96c7bb66ac1e_12.head = .yes ∧
      (∃ s ∈ check_96c7bb66ac1e_12.items, matched check_96c7bb66ac1e_12 e s = true) ∧
      (requiresAll check_96c7bb66ac1e_12.mode = true → ∀ s ∈ check_96c7bb66ac1e_12.items, accounted check_96c7bb66ac1e_12 e s = true) :=
  confirmed_iff check_96c7bb66ac1e_12 e
set_option maxRecDepth 4096 in
example : tests check_96c7bb66ac1e_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二条（节选）　本省行政区域的下列文化经营活动适用本条例：（一）营业性娱乐；（二）营业性演出；（三）互联网上网服务营业场所经营；（四）互联网文化产品经营；（五）美术品经营；（六）营业性艺术培训、艺术摄影摄像；（七）文化经纪；（八）营业性艺术展览、文艺比赛；（九）依法应管理的其他文化经营活动。
连续编号分项核对·列举事项的分项归属
-/
def check_fe34fe33036a_2 : Rule :=
  ⟨"本省行政区域的下列文化经营活动适用本条例：", .candidate, ["营业性娱乐", "营业性演出", "互联网上网服务营业场所经营", "互联网文化产品经营", "美术品经营", "营业性艺术培训、艺术摄影摄像", "文化经纪", "营业性艺术展览、文艺比赛", "依法应管理的其他文化经营活动"]⟩
theorem rule_fe34fe33036a_2 (e : Evidence) :
    confirmed check_fe34fe33036a_2 e = true ↔ e.sameCase = true ∧ e.common check_fe34fe33036a_2.head = .yes ∧
      (∃ s ∈ check_fe34fe33036a_2.items, matched check_fe34fe33036a_2 e s = true) ∧
      (requiresAll check_fe34fe33036a_2.mode = true → ∀ s ∈ check_fe34fe33036a_2.items, accounted check_fe34fe33036a_2 e s = true) :=
  confirmed_iff check_fe34fe33036a_2 e
set_option maxRecDepth 4096 in
example : tests check_fe34fe33036a_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第三十一条（节选）　海事管理机构按照下列规定确定当事人的责任：（一）因一方当事人的过错导致水上交通事故的，承担全部责任；（二）因两方或者两方以上当事人的过错导致水上交通事故的，根据其行为对事故发生的作用以及过错严重程度，分别承担主要责任、同等责任和次要责任。
连续编号分项核对·列举事项的分项归属
-/
def check_43af8a84b3e8_31 : Rule :=
  ⟨"海事管理机构按照下列规定确定当事人的责任：", .candidate, ["因一方当事人的过错导致水上交通事故的，承担全部责任", "因两方或者两方以上当事人的过错导致水上交通事故的，根据其行为对事故发生的作用以及过错严重程度，分别承担主要责任、同等责任和次要责任"]⟩
theorem rule_43af8a84b3e8_31 (e : Evidence) :
    confirmed check_43af8a84b3e8_31 e = true ↔ e.sameCase = true ∧ e.common check_43af8a84b3e8_31.head = .yes ∧
      (∃ s ∈ check_43af8a84b3e8_31.items, matched check_43af8a84b3e8_31 e s = true) ∧
      (requiresAll check_43af8a84b3e8_31.mode = true → ∀ s ∈ check_43af8a84b3e8_31.items, accounted check_43af8a84b3e8_31 e s = true) :=
  confirmed_iff check_43af8a84b3e8_31 e
set_option maxRecDepth 4096 in
example : tests check_43af8a84b3e8_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第三十条（节选）　对未经批准驾驶车货总重超过七十五吨或者车货总重超过规定标准百分之百的货运车辆的，由公路管理机构、道路运输管理机构、公安机关交通管理部门依据各自职责，按照下列规定处罚：（一）对货运车辆驾驶人处二千元罚款，对其交通违法行为记六分，吊销其从业资格证；（二）对货运经营者处三万元罚款，吊销车辆营运证。
连续编号分项核对·列举事项的分项归属
-/
def check_63873c4e4175_30 : Rule :=
  ⟨"对未经批准驾驶车货总重超过七十五吨或者车货总重超过规定标准百分之百的货运车辆的，由公路管理机构、道路运输管理机构、公安机关交通管理部门依据各自职责，按照下列规定处罚：", .candidate, ["对货运车辆驾驶人处二千元罚款，对其交通违法行为记六分，吊销其从业资格证", "对货运经营者处三万元罚款，吊销车辆营运证"]⟩
theorem rule_63873c4e4175_30 (e : Evidence) :
    confirmed check_63873c4e4175_30 e = true ↔ e.sameCase = true ∧ e.common check_63873c4e4175_30.head = .yes ∧
      (∃ s ∈ check_63873c4e4175_30.items, matched check_63873c4e4175_30 e s = true) ∧
      (requiresAll check_63873c4e4175_30.mode = true → ∀ s ∈ check_63873c4e4175_30.items, accounted check_63873c4e4175_30 e s = true) :=
  confirmed_iff check_63873c4e4175_30 e
set_option maxRecDepth 4096 in
example : tests check_63873c4e4175_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第十一条（节选）　省人民政府自然资源主管部门组织实施下列基础测绘项目：（一）建立、更新和维护全省统一的平面控制网、高程控制网和空间定位网；（二）建立、更新和维护省级基础地理信息系统、地理信息公共服务平台；（三）统筹获取、处理和分发全省航空航天遥感基础数据；（四）测制、更新全省1︰10000至1︰5000国家基本比例尺地图、影像图和数字化产品；（五）生产、更新全省地形级实景三维数据，建设成果数据库和服务系统；（六）组织建设、管理和维护卫星导航定位基准站、永久性测量标志等省级测绘基础设施；（七）编制、更新省基本地图、综合地图集；（八）国务院自然资源主管部门和省人民政府确定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_90df118e1e40_11 : Rule :=
  ⟨"省人民政府自然资源主管部门组织实施下列基础测绘项目：", .candidate, ["建立、更新和维护全省统一的平面控制网、高程控制网和空间定位网", "建立、更新和维护省级基础地理信息系统、地理信息公共服务平台", "统筹获取、处理和分发全省航空航天遥感基础数据", "测制、更新全省1︰10000至1︰5000国家基本比例尺地图、影像图和数字化产品", "生产、更新全省地形级实景三维数据，建设成果数据库和服务系统", "组织建设、管理和维护卫星导航定位基准站、永久性测量标志等省级测绘基础设施", "编制、更新省基本地图、综合地图集", "国务院自然资源主管部门和省人民政府确定的其他基础测绘项目"]⟩
theorem rule_90df118e1e40_11 (e : Evidence) :
    confirmed check_90df118e1e40_11 e = true ↔ e.sameCase = true ∧ e.common check_90df118e1e40_11.head = .yes ∧
      (∃ s ∈ check_90df118e1e40_11.items, matched check_90df118e1e40_11 e s = true) ∧
      (requiresAll check_90df118e1e40_11.mode = true → ∀ s ∈ check_90df118e1e40_11.items, accounted check_90df118e1e40_11 e s = true) :=
  confirmed_iff check_90df118e1e40_11 e
set_option maxRecDepth 4096 in
example : tests check_90df118e1e40_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第十二条（节选）　设区的市、县（市）人民政府自然资源主管部门组织实施下列基础测绘项目：（一）加密、维护本行政区域内平面控制网、高程控制网和空间定位网；（二）建立、更新和维护本行政区域基础地理信息系统、地理信息公共服务平台；（三）统筹获取、处理和分发本行政区域航空航天遥感数据；（四）测制、更新本行政区域1︰2000至1︰500国家基本比例尺地图、影像图和数字化产品；（五）生产、更新本行政区域城市级实景三维数据，建设市县级成果数据库；（六）编制、更新本行政区域基本地图、综合地图集；（七）上级自然资源主管部门和设区的市、县（市）人民政府确定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_90df118e1e40_12 : Rule :=
  ⟨"设区的市、县（市）人民政府自然资源主管部门组织实施下列基础测绘项目：", .candidate, ["加密、维护本行政区域内平面控制网、高程控制网和空间定位网", "建立、更新和维护本行政区域基础地理信息系统、地理信息公共服务平台", "统筹获取、处理和分发本行政区域航空航天遥感数据", "测制、更新本行政区域1︰2000至1︰500国家基本比例尺地图、影像图和数字化产品", "生产、更新本行政区域城市级实景三维数据，建设市县级成果数据库", "编制、更新本行政区域基本地图、综合地图集", "上级自然资源主管部门和设区的市、县（市）人民政府确定的其他基础测绘项目"]⟩
theorem rule_90df118e1e40_12 (e : Evidence) :
    confirmed check_90df118e1e40_12 e = true ↔ e.sameCase = true ∧ e.common check_90df118e1e40_12.head = .yes ∧
      (∃ s ∈ check_90df118e1e40_12.items, matched check_90df118e1e40_12 e s = true) ∧
      (requiresAll check_90df118e1e40_12.mode = true → ∀ s ∈ check_90df118e1e40_12.items, accounted check_90df118e1e40_12 e s = true) :=
  confirmed_iff check_90df118e1e40_12 e
set_option maxRecDepth 4096 in
example : tests check_90df118e1e40_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十三条（节选）　履行工商行政管理职责的部门和有关行政部门查处涉嫌侵害消费者权益的违法行为，可以行使下列职权：（一）检查涉嫌侵害消费者合法权益的生产、销售、服务场所；（二）向有关单位和人员调查、了解与涉嫌侵害消费者合法权益经营行为有关的情况；（三）查阅、复制与涉嫌侵害消费者合法权益有关的合同、发票、账簿等资料；（四）依法查封、扣押有证据证明存在严重缺陷可能危害消费者人身、财产安全的商品。
连续编号分项核对·列举事项的分项归属
-/
def check_eb3019d1c5c5_43 : Rule :=
  ⟨"履行工商行政管理职责的部门和有关行政部门查处涉嫌侵害消费者权益的违法行为，可以行使下列职权：", .candidate, ["检查涉嫌侵害消费者合法权益的生产、销售、服务场所", "向有关单位和人员调查、了解与涉嫌侵害消费者合法权益经营行为有关的情况", "查阅、复制与涉嫌侵害消费者合法权益有关的合同、发票、账簿等资料", "依法查封、扣押有证据证明存在严重缺陷可能危害消费者人身、财产安全的商品"]⟩
theorem rule_eb3019d1c5c5_43 (e : Evidence) :
    confirmed check_eb3019d1c5c5_43 e = true ↔ e.sameCase = true ∧ e.common check_eb3019d1c5c5_43.head = .yes ∧
      (∃ s ∈ check_eb3019d1c5c5_43.items, matched check_eb3019d1c5c5_43 e s = true) ∧
      (requiresAll check_eb3019d1c5c5_43.mode = true → ∀ s ∈ check_eb3019d1c5c5_43.items, accounted check_eb3019d1c5c5_43 e s = true) :=
  confirmed_iff check_eb3019d1c5c5_43 e
set_option maxRecDepth 4096 in
example : tests check_eb3019d1c5c5_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第四十四条（节选）　下列人员应当接受消防安全技能培训：（一）单位的消防安全责任人、消防安全管理人；（二）专职、兼职消防管理人员；（三）消防控制室的值班、操作人员；（四）法律、法规规定应当接受消防安全专门培训的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_797aea3f5e44_44 : Rule :=
  ⟨"下列人员应当接受消防安全技能培训：", .candidate, ["单位的消防安全责任人、消防安全管理人", "专职、兼职消防管理人员", "消防控制室的值班、操作人员", "法律、法规规定应当接受消防安全专门培训的人员"]⟩
theorem rule_797aea3f5e44_44 (e : Evidence) :
    confirmed check_797aea3f5e44_44 e = true ↔ e.sameCase = true ∧ e.common check_797aea3f5e44_44.head = .yes ∧
      (∃ s ∈ check_797aea3f5e44_44.items, matched check_797aea3f5e44_44 e s = true) ∧
      (requiresAll check_797aea3f5e44_44.mode = true → ∀ s ∈ check_797aea3f5e44_44.items, accounted check_797aea3f5e44_44 e s = true) :=
  confirmed_iff check_797aea3f5e44_44 e
set_option maxRecDepth 4096 in
example : tests check_797aea3f5e44_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第九条（节选）　省及淮河流域各级人民政府，应当按照各自职责权限，采取下列措施，防治水污染，改善水环境质量：（一）将水污染防治规划纳入国民经济和社会发展规划、年度计划和任期目标；（二）合理规划工业布局，对辖区内造成水体严重污染的排污单位和综合治理项目作出治理决定或者决定停业、关闭；（三）制定水污染紧急情况下的应急或者临时措施，并监督实施；（四）法律、法规规定的其他职责。
连续编号分项核对·列举事项的分项归属
-/
def check_4cf22a455649_9 : Rule :=
  ⟨"省及淮河流域各级人民政府，应当按照各自职责权限，采取下列措施，防治水污染，改善水环境质量：", .candidate, ["将水污染防治规划纳入国民经济和社会发展规划、年度计划和任期目标", "合理规划工业布局，对辖区内造成水体严重污染的排污单位和综合治理项目作出治理决定或者决定停业、关闭", "制定水污染紧急情况下的应急或者临时措施，并监督实施", "法律、法规规定的其他职责"]⟩
theorem rule_4cf22a455649_9 (e : Evidence) :
    confirmed check_4cf22a455649_9 e = true ↔ e.sameCase = true ∧ e.common check_4cf22a455649_9.head = .yes ∧
      (∃ s ∈ check_4cf22a455649_9.items, matched check_4cf22a455649_9 e s = true) ∧
      (requiresAll check_4cf22a455649_9.mode = true → ∀ s ∈ check_4cf22a455649_9.items, accounted check_4cf22a455649_9 e s = true) :=
  confirmed_iff check_4cf22a455649_9 e
set_option maxRecDepth 4096 in
example : tests check_4cf22a455649_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第四十九条（节选）　本条例所称公共场所，是指公众可以进出的场所或者供集体使用的场所，主要包括：（一）宾馆、饭馆、旅店、招待所、咖啡馆、酒吧、茶座；（二）公共浴室、理发店、美容店；（三）影剧院、录像厅（室）、游艺厅（室）、棋牌室、舞厅、音乐厅；（四）体育场（馆）、游泳场（馆）、公园；（五）展览馆、博物馆、美术馆、图书馆等公共文化服务场所；（六）商场（店）、书店；（七）学校、托幼机构、医疗卫生机构；（八）候车（机、船）室、公共交通工具；（九）法律、法规、规章规定的其他公共场所。
连续编号分项核对·列举事项的分项归属
-/
def check_e5f7a5454c9e_49 : Rule :=
  ⟨"本条例所称公共场所，是指公众可以进出的场所或者供集体使用的场所，主要包括：", .candidate, ["宾馆、饭馆、旅店、招待所、咖啡馆、酒吧、茶座", "公共浴室、理发店、美容店", "影剧院、录像厅（室）、游艺厅（室）、棋牌室、舞厅、音乐厅", "体育场（馆）、游泳场（馆）、公园", "展览馆、博物馆、美术馆、图书馆等公共文化服务场所", "商场（店）、书店", "学校、托幼机构、医疗卫生机构", "候车（机、船）室、公共交通工具", "法律、法规、规章规定的其他公共场所"]⟩
theorem rule_e5f7a5454c9e_49 (e : Evidence) :
    confirmed check_e5f7a5454c9e_49 e = true ↔ e.sameCase = true ∧ e.common check_e5f7a5454c9e_49.head = .yes ∧
      (∃ s ∈ check_e5f7a5454c9e_49.items, matched check_e5f7a5454c9e_49 e s = true) ∧
      (requiresAll check_e5f7a5454c9e_49.mode = true → ∀ s ∈ check_e5f7a5454c9e_49.items, accounted check_e5f7a5454c9e_49 e s = true) :=
  confirmed_iff check_e5f7a5454c9e_49 e
set_option maxRecDepth 4096 in
example : tests check_e5f7a5454c9e_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第六条（节选）　县级以上人民政府住房城乡建设部门或者县级以上人民政府确定的物业管理主管部门（以下简称物业管理主管部门）负责本行政区域内物业管理活动的监督管理工作，履行以下职责：（一）拟定、制定和宣传物业管理相关政策措施；（二）依照职权制定物业服务质量标准和技术规范；（三）指导街道办事处（乡镇人民政府）依法开展物业管理相关工作；（四）指导、监督和管理物业管理招投标活动；（五）指导、监督物业共用部位、共用设施设备承接查验活动；（六）监督、管理建筑物及其附属设施的维修资金（以下简称专项维修资金）；（七）依法建立物业服务企业及其从业人员信用管理制度；（八）加强物业管理专业人才队伍建设；（九）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_4e5abe519af4_6 : Rule :=
  ⟨"县级以上人民政府住房城乡建设部门或者县级以上人民政府确定的物业管理主管部门（以下简称物业管理主管部门）负责本行政区域内物业管理活动的监督管理工作，履行以下职责：", .role, ["拟定、制定和宣传物业管理相关政策措施", "依照职权制定物业服务质量标准和技术规范", "指导街道办事处（乡镇人民政府）依法开展物业管理相关工作", "指导、监督和管理物业管理招投标活动", "指导、监督物业共用部位、共用设施设备承接查验活动", "监督、管理建筑物及其附属设施的维修资金（以下简称专项维修资金）", "依法建立物业服务企业及其从业人员信用管理制度", "加强物业管理专业人才队伍建设", "法律、法规规定的其他职责"]⟩
theorem rule_4e5abe519af4_6 (e : Evidence) :
    confirmed check_4e5abe519af4_6 e = true ↔ e.sameCase = true ∧ e.common check_4e5abe519af4_6.head = .yes ∧
      (∃ s ∈ check_4e5abe519af4_6.items, matched check_4e5abe519af4_6 e s = true) ∧
      (requiresAll check_4e5abe519af4_6.mode = true → ∀ s ∈ check_4e5abe519af4_6.items, accounted check_4e5abe519af4_6 e s = true) :=
  confirmed_iff check_4e5abe519af4_6 e
set_option maxRecDepth 4096 in
example : tests check_4e5abe519af4_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第七十九条（节选）　物业管理联席会议主要协调解决下列事项：（一）业主委员会未依法履行职责；（二）业主委员会未依法换届；（三）物业服务企业未依法退出和办理交接手续；（四）物业服务过程中发生的重大矛盾纠纷；（五）其他需要协调解决的相关事项。
连续编号分项核对·列举事项的分项归属
-/
def check_4e5abe519af4_79 : Rule :=
  ⟨"物业管理联席会议主要协调解决下列事项：", .candidate, ["业主委员会未依法履行职责", "业主委员会未依法换届", "物业服务企业未依法退出和办理交接手续", "物业服务过程中发生的重大矛盾纠纷", "其他需要协调解决的相关事项"]⟩
theorem rule_4e5abe519af4_79 (e : Evidence) :
    confirmed check_4e5abe519af4_79 e = true ↔ e.sameCase = true ∧ e.common check_4e5abe519af4_79.head = .yes ∧
      (∃ s ∈ check_4e5abe519af4_79.items, matched check_4e5abe519af4_79 e s = true) ∧
      (requiresAll check_4e5abe519af4_79.mode = true → ∀ s ∈ check_4e5abe519af4_79.items, accounted check_4e5abe519af4_79 e s = true) :=
  confirmed_iff check_4e5abe519af4_79 e
set_option maxRecDepth 4096 in
example : tests check_4e5abe519af4_79 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百一十二条（节选）　本条例所称业主共有资金包括：（一）利用共有部分经营产生的收入，在扣除合理成本之后所得收益；（二）共有部分被依法征收、征用的补偿费；（三）共有资金产生的孳息；（四）除专项维修资金外的其他合法共有收入。
连续编号分项核对·列举事项的分项归属
-/
def check_4e5abe519af4_112 : Rule :=
  ⟨"本条例所称业主共有资金包括：", .candidate, ["利用共有部分经营产生的收入，在扣除合理成本之后所得收益", "共有部分被依法征收、征用的补偿费", "共有资金产生的孳息", "除专项维修资金外的其他合法共有收入"]⟩
theorem rule_4e5abe519af4_112 (e : Evidence) :
    confirmed check_4e5abe519af4_112 e = true ↔ e.sameCase = true ∧ e.common check_4e5abe519af4_112.head = .yes ∧
      (∃ s ∈ check_4e5abe519af4_112.items, matched check_4e5abe519af4_112 e s = true) ∧
      (requiresAll check_4e5abe519af4_112.mode = true → ∀ s ∈ check_4e5abe519af4_112.items, accounted check_4e5abe519af4_112 e s = true) :=
  confirmed_iff check_4e5abe519af4_112 e
set_option maxRecDepth 4096 in
example : tests check_4e5abe519af4_112 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第十一条（节选）　勘查下列矿产资源，由省人民政府地质矿产主管部门审批，颁发勘查许可证：（一）国务院《矿产资源勘查区块登记管理办法》第四条第一款、第二款规定以外的矿产资源；（二）国务院地质矿产主管部门授权审批的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_a5e857bb1b65_11 : Rule :=
  ⟨"勘查下列矿产资源，由省人民政府地质矿产主管部门审批，颁发勘查许可证：", .candidate, ["国务院《矿产资源勘查区块登记管理办法》第四条第一款、第二款规定以外的矿产资源", "国务院地质矿产主管部门授权审批的矿产资源"]⟩
theorem rule_a5e857bb1b65_11 (e : Evidence) :
    confirmed check_a5e857bb1b65_11 e = true ↔ e.sameCase = true ∧ e.common check_a5e857bb1b65_11.head = .yes ∧
      (∃ s ∈ check_a5e857bb1b65_11.items, matched check_a5e857bb1b65_11 e s = true) ∧
      (requiresAll check_a5e857bb1b65_11.mode = true → ∀ s ∈ check_a5e857bb1b65_11.items, accounted check_a5e857bb1b65_11 e s = true) :=
  confirmed_iff check_a5e857bb1b65_11 e
set_option maxRecDepth 4096 in
example : tests check_a5e857bb1b65_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第十五条（节选）　实施矿区生态保护修复活动，应当符合国土空间规划及国土空间生态修复规划的要求，根据矿区生态系统受损程度或者转型利用价值，采取下列不同的方式实施修复：（一）对轻度受损、无明显地质安全隐患、无污染，且自我恢复能力较强的矿区生态系统，可以采取自然恢复方式，加强封育保育和警示防护，促进生态系统自然恢复；（二）对中度受损、存在地质安全隐患或者轻度污染，但具备一定自我恢复能力的矿区生态系统，可以采取人工辅助方式，消除地质安全隐患或者污染，改善物理环境，引入适宜物种，引导和促进生态系统逐步恢复；（三）对严重受损、存在突出地质安全隐患或者严重污染，且自我恢复能力较差的矿区生态系统，应当采取工程、技术、生物等措施进行地貌重塑、植被重建等，改善生态结构，提升生态功能，促进生态系统重建；（四）对具备区位、资源等优势和转型利用价值的历史遗留的废弃矿区，在符合相关规划和产权政策的条件下，鼓励市场化方式推进转型利用，恢复矿区生态环境及土地使用功能，因地制宜建设矿山公园、地质博物馆、植物园、湿地公园、休闲农业、观光绿道等多元化主题项目，推动矿区生态修复与文化、旅游、体育、康养等产业融合发展，促进自然资源节约集约高效利用。
连续编号分项核对·列举事项的分项归属
-/
def check_113bc7058f59_15 : Rule :=
  ⟨"实施矿区生态保护修复活动，应当符合国土空间规划及国土空间生态修复规划的要求，根据矿区生态系统受损程度或者转型利用价值，采取下列不同的方式实施修复：", .candidate, ["对轻度受损、无明显地质安全隐患、无污染，且自我恢复能力较强的矿区生态系统，可以采取自然恢复方式，加强封育保育和警示防护，促进生态系统自然恢复", "对中度受损、存在地质安全隐患或者轻度污染，但具备一定自我恢复能力的矿区生态系统，可以采取人工辅助方式，消除地质安全隐患或者污染，改善物理环境，引入适宜物种，引导和促进生态系统逐步恢复", "对严重受损、存在突出地质安全隐患或者严重污染，且自我恢复能力较差的矿区生态系统，应当采取工程、技术、生物等措施进行地貌重塑、植被重建等，改善生态结构，提升生态功能，促进生态系统重建", "对具备区位、资源等优势和转型利用价值的历史遗留的废弃矿区，在符合相关规划和产权政策的条件下，鼓励市场化方式推进转型利用，恢复矿区生态环境及土地使用功能，因地制宜建设矿山公园、地质博物馆、植物园、湿地公园、休闲农业、观光绿道等多元化主题项目，推动矿区生态修复与文化、旅游、体育、康养等产业融合发展，促进自然资源节约集约高效利用"]⟩
theorem rule_113bc7058f59_15 (e : Evidence) :
    confirmed check_113bc7058f59_15 e = true ↔ e.sameCase = true ∧ e.common check_113bc7058f59_15.head = .yes ∧
      (∃ s ∈ check_113bc7058f59_15.items, matched check_113bc7058f59_15 e s = true) ∧
      (requiresAll check_113bc7058f59_15.mode = true → ∀ s ∈ check_113bc7058f59_15.items, accounted check_113bc7058f59_15 e s = true) :=
  confirmed_iff check_113bc7058f59_15 e
set_option maxRecDepth 4096 in
example : tests check_113bc7058f59_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第二十四条（节选）　县级以上人民政府自然资源等部门应当采取日常监管、专项检查、随机抽查等方式，加强矿区生态保护修复工作监管，重点对下列事项进行监督检查：（一）矿区生态修复方案确定的生态保护修复措施落实情况，验收、管护情况；（二）矿区生态修复费用提取和使用情况，财政资金使用情况；（三）矿区生态保护修复监测情况以及修复效果。
连续编号分项核对·列举事项的分项归属
-/
def check_113bc7058f59_24 : Rule :=
  ⟨"县级以上人民政府自然资源等部门应当采取日常监管、专项检查、随机抽查等方式，加强矿区生态保护修复工作监管，重点对下列事项进行监督检查：", .candidate, ["矿区生态修复方案确定的生态保护修复措施落实情况，验收、管护情况", "矿区生态修复费用提取和使用情况，财政资金使用情况", "矿区生态保护修复监测情况以及修复效果"]⟩
theorem rule_113bc7058f59_24 (e : Evidence) :
    confirmed check_113bc7058f59_24 e = true ↔ e.sameCase = true ∧ e.common check_113bc7058f59_24.head = .yes ∧
      (∃ s ∈ check_113bc7058f59_24.items, matched check_113bc7058f59_24 e s = true) ∧
      (requiresAll check_113bc7058f59_24.mode = true → ∀ s ∈ check_113bc7058f59_24.items, accounted check_113bc7058f59_24 e s = true) :=
  confirmed_iff check_113bc7058f59_24 e
set_option maxRecDepth 4096 in
example : tests check_113bc7058f59_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第十二条（节选）　科普的主要内容：（一）介绍当代科学发展的新思想、新理论、新方法和新成果；（二）普及先进适用的新技术、新工艺、新材料、新能源、新产品的知识；（三）普及信息技术、生态与环境保护、资源合理开发与综合利用和抵御自然灾害等方面的科学技术知识；（四）普及有关医药卫生保健、疾病预防控制、优生优育和商品使用等日常生活中的科学技术知识；（五）普及其他科学技术知识。
连续编号分项核对·列举事项的分项归属
-/
def check_253f3f6f4997_12 : Rule :=
  ⟨"科普的主要内容：", .candidate, ["介绍当代科学发展的新思想、新理论、新方法和新成果", "普及先进适用的新技术、新工艺、新材料、新能源、新产品的知识", "普及信息技术、生态与环境保护、资源合理开发与综合利用和抵御自然灾害等方面的科学技术知识", "普及有关医药卫生保健、疾病预防控制、优生优育和商品使用等日常生活中的科学技术知识", "普及其他科学技术知识"]⟩
theorem rule_253f3f6f4997_12 (e : Evidence) :
    confirmed check_253f3f6f4997_12 e = true ↔ e.sameCase = true ∧ e.common check_253f3f6f4997_12.head = .yes ∧
      (∃ s ∈ check_253f3f6f4997_12.items, matched check_253f3f6f4997_12 e s = true) ∧
      (requiresAll check_253f3f6f4997_12.mode = true → ∀ s ∈ check_253f3f6f4997_12.items, accounted check_253f3f6f4997_12 e s = true) :=
  confirmed_iff check_253f3f6f4997_12 e
set_option maxRecDepth 4096 in
example : tests check_253f3f6f4997_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第三十三条（节选）　对建设、购买、运行绿色建筑的，实行下列扶持政策：（一）建筑物外墙外侧保温隔热层的建筑面积不计入建筑容积率；（二）应用太阳能、浅层地热能、生物质能、空气能等可再生能源的民用建筑，在核算建筑能耗时，其常规能源替代量抵扣相应的能耗量；（三）新建民用建筑实施屋顶绿化的，按照有关规定折算为附属绿地面积；（四）满足装配式建筑要求的商品房项目，其外墙预制部分建筑面积不超过装配式建筑各单体地上规划建筑面积之和百分之三的，不计入成交地块的容积率计算；（五）使用住房公积金贷款购买高于最低标准等级绿色建筑的，公积金贷款额度最高可以上浮百分之二十，具体比例由设区的市住房公积金管理部门确定；（六）县级以上人民政府制定的其他扶持政策。
连续编号分项核对·列举事项的分项归属
-/
def check_f0a440e9a47d_33 : Rule :=
  ⟨"对建设、购买、运行绿色建筑的，实行下列扶持政策：", .candidate, ["建筑物外墙外侧保温隔热层的建筑面积不计入建筑容积率", "应用太阳能、浅层地热能、生物质能、空气能等可再生能源的民用建筑，在核算建筑能耗时，其常规能源替代量抵扣相应的能耗量", "新建民用建筑实施屋顶绿化的，按照有关规定折算为附属绿地面积", "满足装配式建筑要求的商品房项目，其外墙预制部分建筑面积不超过装配式建筑各单体地上规划建筑面积之和百分之三的，不计入成交地块的容积率计算", "使用住房公积金贷款购买高于最低标准等级绿色建筑的，公积金贷款额度最高可以上浮百分之二十，具体比例由设区的市住房公积金管理部门确定", "县级以上人民政府制定的其他扶持政策"]⟩
theorem rule_f0a440e9a47d_33 (e : Evidence) :
    confirmed check_f0a440e9a47d_33 e = true ↔ e.sameCase = true ∧ e.common check_f0a440e9a47d_33.head = .yes ∧
      (∃ s ∈ check_f0a440e9a47d_33.items, matched check_f0a440e9a47d_33 e s = true) ∧
      (requiresAll check_f0a440e9a47d_33.mode = true → ∀ s ∈ check_f0a440e9a47d_33.items, accounted check_f0a440e9a47d_33 e s = true) :=
  confirmed_iff check_f0a440e9a47d_33 e
set_option maxRecDepth 4096 in
example : tests check_f0a440e9a47d_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第九条（节选）　农业行政部门的血防职责：（一）根据政府的血防计划，制定家畜血防实施细则；（二）对家畜血防工作实施监督管理；（三）组织对家畜血吸虫病的预防、监测、控制和治疗；（四）结合农业生产及种植业、养殖业结构调整开展防止钉螺孳生和灭杀钉螺等血防工作；（五）指导血防区农村居民科学兴建沼气池，改善卫生环境；（六）协助卫生行政部门开展渔民血吸虫病查治工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_8719fa7cbd7e_9 : Rule :=
  ⟨"农业行政部门的血防职责：", .role, ["根据政府的血防计划，制定家畜血防实施细则", "对家畜血防工作实施监督管理", "组织对家畜血吸虫病的预防、监测、控制和治疗", "结合农业生产及种植业、养殖业结构调整开展防止钉螺孳生和灭杀钉螺等血防工作", "指导血防区农村居民科学兴建沼气池，改善卫生环境", "协助卫生行政部门开展渔民血吸虫病查治工作"]⟩
theorem rule_8719fa7cbd7e_9 (e : Evidence) :
    confirmed check_8719fa7cbd7e_9 e = true ↔ e.sameCase = true ∧ e.common check_8719fa7cbd7e_9.head = .yes ∧
      (∃ s ∈ check_8719fa7cbd7e_9.items, matched check_8719fa7cbd7e_9 e s = true) ∧
      (requiresAll check_8719fa7cbd7e_9.mode = true → ∀ s ∈ check_8719fa7cbd7e_9.items, accounted check_8719fa7cbd7e_9 e s = true) :=
  confirmed_iff check_8719fa7cbd7e_9 e
set_option maxRecDepth 4096 in
example : tests check_8719fa7cbd7e_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第七条（节选）　县级以上人民政府行使下列行政执法监督职权：（一）对本级人民政府所属部门和下级人民政府制定和发布的违法或者不适当的规范性文件，责令限期修改，或者依法予以撤销；（二）对本级人民政府所属部门和下级人民政府作出的违法或者不适当的具体行政行为，责令限期改正，或者依法予以改变、撤销，或者确认违法；（三）对不履行法定职责的，责令依法履行；（四）对违法设立的行政执法组织或者对不适当的行政执法委托，责令限期改正；（五）对制定和发布违法的规范性文件和作出违法或者不适当的具体行政行为的直接责任人，责成或者建议有关机关给予相应的行政处分。
连续编号分项核对·列举事项的分项归属
-/
def check_8caffbd33df9_7 : Rule :=
  ⟨"县级以上人民政府行使下列行政执法监督职权：", .candidate, ["对本级人民政府所属部门和下级人民政府制定和发布的违法或者不适当的规范性文件，责令限期修改，或者依法予以撤销", "对本级人民政府所属部门和下级人民政府作出的违法或者不适当的具体行政行为，责令限期改正，或者依法予以改变、撤销，或者确认违法", "对不履行法定职责的，责令依法履行", "对违法设立的行政执法组织或者对不适当的行政执法委托，责令限期改正", "对制定和发布违法的规范性文件和作出违法或者不适当的具体行政行为的直接责任人，责成或者建议有关机关给予相应的行政处分"]⟩
theorem rule_8caffbd33df9_7 (e : Evidence) :
    confirmed check_8caffbd33df9_7 e = true ↔ e.sameCase = true ∧ e.common check_8caffbd33df9_7.head = .yes ∧
      (∃ s ∈ check_8caffbd33df9_7.items, matched check_8caffbd33df9_7 e s = true) ∧
      (requiresAll check_8caffbd33df9_7.mode = true → ∀ s ∈ check_8caffbd33df9_7.items, accounted check_8caffbd33df9_7 e s = true) :=
  confirmed_iff check_8caffbd33df9_7 e
set_option maxRecDepth 4096 in
example : tests check_8caffbd33df9_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第六条（节选）　计量行政部门的计量执法人员依法进行下列计量监督、检查：（一）进入计量器具、商品存放地进行检查；（二）使用录音、摄像、照像等手段进行现场勘验调查；（三）查阅、复制有关的帐册、凭证等材料。
连续编号分项核对·列举事项的分项归属
-/
def check_e8ba5ef856ed_6 : Rule :=
  ⟨"计量行政部门的计量执法人员依法进行下列计量监督、检查：", .candidate, ["进入计量器具、商品存放地进行检查", "使用录音、摄像、照像等手段进行现场勘验调查", "查阅、复制有关的帐册、凭证等材料"]⟩
theorem rule_e8ba5ef856ed_6 (e : Evidence) :
    confirmed check_e8ba5ef856ed_6 e = true ↔ e.sameCase = true ∧ e.common check_e8ba5ef856ed_6.head = .yes ∧
      (∃ s ∈ check_e8ba5ef856ed_6.items, matched check_e8ba5ef856ed_6 e s = true) ∧
      (requiresAll check_e8ba5ef856ed_6.mode = true → ∀ s ∈ check_e8ba5ef856ed_6.items, accounted check_e8ba5ef856ed_6 e s = true) :=
  confirmed_iff check_e8ba5ef856ed_6 e
set_option maxRecDepth 4096 in
example : tests check_e8ba5ef856ed_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第十条（节选）　从事下列活动应当使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编播广播、电视节目；（三）发表报告、学术论文；（四）制作、发布广告；（五）制定各种技术标准、检定规程；（六）出版发行图书、报纸、刊物；（七）制发票据、票证、帐册；（八）出具检测、检验数据；（九）制造、销售商品及标注商品标识；（十）国家和省规定应当标明计量单位的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_e8ba5ef856ed_10 : Rule :=
  ⟨"从事下列活动应当使用国家法定计量单位：", .candidate, ["制发公文、公报、统计报表", "编播广播、电视节目", "发表报告、学术论文", "制作、发布广告", "制定各种技术标准、检定规程", "出版发行图书、报纸、刊物", "制发票据、票证、帐册", "出具检测、检验数据", "制造、销售商品及标注商品标识", "国家和省规定应当标明计量单位的其他活动"]⟩
theorem rule_e8ba5ef856ed_10 (e : Evidence) :
    confirmed check_e8ba5ef856ed_10 e = true ↔ e.sameCase = true ∧ e.common check_e8ba5ef856ed_10.head = .yes ∧
      (∃ s ∈ check_e8ba5ef856ed_10.items, matched check_e8ba5ef856ed_10 e s = true) ∧
      (requiresAll check_e8ba5ef856ed_10.mode = true → ∀ s ∈ check_e8ba5ef856ed_10.items, accounted check_e8ba5ef856ed_10 e s = true) :=
  confirmed_iff check_e8ba5ef856ed_10 e
set_option maxRecDepth 4096 in
example : tests check_e8ba5ef856ed_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第二十三条（节选）　保险和福利主要包括：（一）社会保险的种类、范围、标准；（二）补充保险的种类、范围、标准；（三）住房公积金缴纳标准；（四）福利制度和福利设施；（五）职工疗养和休养；（六）医疗期的延长及其待遇；（七）福利费的使用方案。
连续编号分项核对·列举事项的分项归属
-/
def check_cd8f31594cfb_23 : Rule :=
  ⟨"保险和福利主要包括：", .candidate, ["社会保险的种类、范围、标准", "补充保险的种类、范围、标准", "住房公积金缴纳标准", "福利制度和福利设施", "职工疗养和休养", "医疗期的延长及其待遇", "福利费的使用方案"]⟩
theorem rule_cd8f31594cfb_23 (e : Evidence) :
    confirmed check_cd8f31594cfb_23 e = true ↔ e.sameCase = true ∧ e.common check_cd8f31594cfb_23.head = .yes ∧
      (∃ s ∈ check_cd8f31594cfb_23.items, matched check_cd8f31594cfb_23 e s = true) ∧
      (requiresAll check_cd8f31594cfb_23.mode = true → ∀ s ∈ check_cd8f31594cfb_23.items, accounted check_cd8f31594cfb_23 e s = true) :=
  confirmed_iff check_cd8f31594cfb_23 e
set_option maxRecDepth 4096 in
example : tests check_cd8f31594cfb_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第三十六条（节选）　县级以上人民政府非物质文化遗产保护经费应当用于下列事项：（一）非物质文化遗产的普查；（二）濒危非物质文化遗产项目的抢救；（三）非物质文化遗产的传承与传播；（四）传承人的补助和奖励；（五）非物质文化遗产重大项目的研究；（六）非物质文化遗产珍贵资料、实物的征集与收购；（七）非物质文化遗产区域性整体保护；（八）非物质文化遗产保护的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_68013b865e6c_36 : Rule :=
  ⟨"县级以上人民政府非物质文化遗产保护经费应当用于下列事项：", .candidate, ["非物质文化遗产的普查", "濒危非物质文化遗产项目的抢救", "非物质文化遗产的传承与传播", "传承人的补助和奖励", "非物质文化遗产重大项目的研究", "非物质文化遗产珍贵资料、实物的征集与收购", "非物质文化遗产区域性整体保护", "非物质文化遗产保护的其他重大事项"]⟩
theorem rule_68013b865e6c_36 (e : Evidence) :
    confirmed check_68013b865e6c_36 e = true ↔ e.sameCase = true ∧ e.common check_68013b865e6c_36.head = .yes ∧
      (∃ s ∈ check_68013b865e6c_36.items, matched check_68013b865e6c_36 e s = true) ∧
      (requiresAll check_68013b865e6c_36.mode = true → ∀ s ∈ check_68013b865e6c_36.items, accounted check_68013b865e6c_36 e s = true) :=
  confirmed_iff check_68013b865e6c_36 e
set_option maxRecDepth 4096 in
example : tests check_68013b865e6c_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第三条（节选）　本条例所称非税收入，是指除税收收入和政府债务收入以外，本省各级国家机关、事业单位、社会团体及其他组织，依法履行公共事务管理职能、利用国有资源或者国有资产、提供特定服务收取的各项收入，包括：（一）行政事业性收费收入；（二）政府性基金收入；（三）罚没收入；（四）国有资源资产有偿使用收入；（五）国有资本收益；（六）彩票公益金收入；（七）以政府名义接受的捐赠收入；（八）政府收入的利息收入；（九）其他非税收入。
连续编号分项核对·列举事项的分项归属
-/
def check_375558b297a5_3 : Rule :=
  ⟨"本条例所称非税收入，是指除税收收入和政府债务收入以外，本省各级国家机关、事业单位、社会团体及其他组织，依法履行公共事务管理职能、利用国有资源或者国有资产、提供特定服务收取的各项收入，包括：", .candidate, ["行政事业性收费收入", "政府性基金收入", "罚没收入", "国有资源资产有偿使用收入", "国有资本收益", "彩票公益金收入", "以政府名义接受的捐赠收入", "政府收入的利息收入", "其他非税收入"]⟩
theorem rule_375558b297a5_3 (e : Evidence) :
    confirmed check_375558b297a5_3 e = true ↔ e.sameCase = true ∧ e.common check_375558b297a5_3.head = .yes ∧
      (∃ s ∈ check_375558b297a5_3.items, matched check_375558b297a5_3 e s = true) ∧
      (requiresAll check_375558b297a5_3.mode = true → ∀ s ∈ check_375558b297a5_3.items, accounted check_375558b297a5_3 e s = true) :=
  confirmed_iff check_375558b297a5_3 e
set_option maxRecDepth 4096 in
example : tests check_375558b297a5_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第五十一条（节选）　违反本条例规定，有下列行为之一的，应当责令改正：（一）故意隐瞒事实，造成预算、决算失实的；（二）未按规定程序、时限和内容报送或者提交预算草案、决算草案、预算调整方案、预算执行情况报告、审计工作报告、审计整改情况报告以及相关资料的；（三）违反人民代表大会及其常务委员会关于预算、决算、预算调整的决议或者决定的；（四）未经法定程序调整预算的；（五）未经批准进行不同预算科目之间资金调整的；（六）未按规定建立和执行项目资金支出台账制度的；（七）未按规定将汇总的预算决算报送备案的；（八）对常务委员会审议的审计工作报告提出的问题不及时纠正的；（九）其他妨碍常务委员会预算审查监督工作的。
连续编号分项核对·择一事由的触发
-/
def check_b59635758246_51 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，应当责令改正：", .reason, ["故意隐瞒事实，造成预算、决算失实的", "未按规定程序、时限和内容报送或者提交预算草案、决算草案、预算调整方案、预算执行情况报告、审计工作报告、审计整改情况报告以及相关资料的", "违反人民代表大会及其常务委员会关于预算、决算、预算调整的决议或者决定的", "未经法定程序调整预算的", "未经批准进行不同预算科目之间资金调整的", "未按规定建立和执行项目资金支出台账制度的", "未按规定将汇总的预算决算报送备案的", "对常务委员会审议的审计工作报告提出的问题不及时纠正的", "其他妨碍常务委员会预算审查监督工作的"]⟩
theorem rule_b59635758246_51 (e : Evidence) :
    confirmed check_b59635758246_51 e = true ↔ e.sameCase = true ∧ e.common check_b59635758246_51.head = .yes ∧
      (∃ s ∈ check_b59635758246_51.items, matched check_b59635758246_51 e s = true) ∧
      (requiresAll check_b59635758246_51.mode = true → ∀ s ∈ check_b59635758246_51.items, accounted check_b59635758246_51 e s = true) :=
  confirmed_iff check_b59635758246_51 e
set_option maxRecDepth 4096 in
example : tests check_b59635758246_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四十二条（节选）　食品小作坊不得生产加工下列食品：（一）食品添加剂；（二）乳制品、罐头制品、饮料等食品；（三）保健食品、特殊医学用途配方食品、婴幼儿配方食品；（四）采用非固态法发酵工艺生产的白酒；（五）国家和省禁止生产加工的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_fc44524b33ec_42 : Rule :=
  ⟨"食品小作坊不得生产加工下列食品：", .prohibited, ["食品添加剂", "乳制品、罐头制品、饮料等食品", "保健食品、特殊医学用途配方食品、婴幼儿配方食品", "采用非固态法发酵工艺生产的白酒", "国家和省禁止生产加工的其他食品"]⟩
theorem rule_fc44524b33ec_42 (e : Evidence) :
    confirmed check_fc44524b33ec_42 e = true ↔ e.sameCase = true ∧ e.common check_fc44524b33ec_42.head = .yes ∧
      (∃ s ∈ check_fc44524b33ec_42.items, matched check_fc44524b33ec_42 e s = true) ∧
      (requiresAll check_fc44524b33ec_42.mode = true → ∀ s ∈ check_fc44524b33ec_42.items, accounted check_fc44524b33ec_42 e s = true) :=
  confirmed_iff check_fc44524b33ec_42 e
set_option maxRecDepth 4096 in
example : tests check_fc44524b33ec_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十一条（节选）　食品摊贩不得经营下列食品：（一）自制的生鲜乳制品；（二）保健食品、特殊医学用途配方食品、婴幼儿配方食品；（三）国家和省禁止经营的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_fc44524b33ec_51 : Rule :=
  ⟨"食品摊贩不得经营下列食品：", .prohibited, ["自制的生鲜乳制品", "保健食品、特殊医学用途配方食品、婴幼儿配方食品", "国家和省禁止经营的其他食品"]⟩
theorem rule_fc44524b33ec_51 (e : Evidence) :
    confirmed check_fc44524b33ec_51 e = true ↔ e.sameCase = true ∧ e.common check_fc44524b33ec_51.head = .yes ∧
      (∃ s ∈ check_fc44524b33ec_51.items, matched check_fc44524b33ec_51 e s = true) ∧
      (requiresAll check_fc44524b33ec_51.mode = true → ∀ s ∈ check_fc44524b33ec_51.items, accounted check_fc44524b33ec_51 e s = true) :=
  confirmed_iff check_fc44524b33ec_51 e
set_option maxRecDepth 4096 in
example : tests check_fc44524b33ec_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
