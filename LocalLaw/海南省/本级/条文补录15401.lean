import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十六条（节选）　产品或者其包装上的标识应当真实，并符合下列要求：（一）有产品质量检验合格证明；（二）有中文标明的产品名称、生产厂厂名和厂址；（三）根据产品的特点和使用要求，需要标明产品规格、等级、所含主要成份的名称和含量的，用中文相应予以标明；需要事先让消费者知晓的，应当在外包装上标明，或者预先向消费者提供有关资料；（四）限期使用的产品，应当在显著位置清晰地标明生产日期和安全使用期或者失效日期；（五）使用不当，容易造成产品本身损坏或者可能危及人身、财产安全的产品，应当有警示标志或者中文警示说明。
连续编号分项核对·列举事项的分项归属
-/
def check_817c99c75cae_26 : Rule :=
  ⟨"产品或者其包装上的标识应当真实，并符合下列要求：", .candidate, ["有产品质量检验合格证明", "有中文标明的产品名称、生产厂厂名和厂址", "根据产品的特点和使用要求，需要标明产品规格、等级、所含主要成份的名称和含量的，用中文相应予以标明；需要事先让消费者知晓的，应当在外包装上标明，或者预先向消费者提供有关资料", "限期使用的产品，应当在显著位置清晰地标明生产日期和安全使用期或者失效日期", "使用不当，容易造成产品本身损坏或者可能危及人身、财产安全的产品，应当有警示标志或者中文警示说明"]⟩
theorem rule_817c99c75cae_26 (e : Evidence) :
    confirmed check_817c99c75cae_26 e = true ↔ e.sameCase = true ∧ e.common check_817c99c75cae_26.head = .yes ∧
      (∃ s ∈ check_817c99c75cae_26.items, matched check_817c99c75cae_26 e s = true) ∧
      (requiresAll check_817c99c75cae_26.mode = true → ∀ s ∈ check_817c99c75cae_26.items, accounted check_817c99c75cae_26 e s = true) :=
  confirmed_iff check_817c99c75cae_26 e
set_option maxRecDepth 4096 in
example : tests check_817c99c75cae_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第七条（节选）　下列事项不应当作为代表建议、批评和意见提出：（一）涉及解决代表本人或者亲属个人问题的；（二）代转人民群众来信或者司法案件材料的；（三）属于学术探讨、产品推介的；（四）法律或者政策咨询的；（五）没有实际内容的；（六）不属于本省管辖范围的；（七）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_a51730f02f87_7 : Rule :=
  ⟨"下列事项不应当作为代表建议、批评和意见提出：", .candidate, ["涉及解决代表本人或者亲属个人问题的", "代转人民群众来信或者司法案件材料的", "属于学术探讨、产品推介的", "法律或者政策咨询的", "没有实际内容的", "不属于本省管辖范围的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_a51730f02f87_7 (e : Evidence) :
    confirmed check_a51730f02f87_7 e = true ↔ e.sameCase = true ∧ e.common check_a51730f02f87_7.head = .yes ∧
      (∃ s ∈ check_a51730f02f87_7.items, matched check_a51730f02f87_7 e s = true) ∧
      (requiresAll check_a51730f02f87_7.mode = true → ∀ s ∈ check_a51730f02f87_7.items, accounted check_a51730f02f87_7 e s = true) :=
  confirmed_iff check_a51730f02f87_7 e
set_option maxRecDepth 4096 in
example : tests check_a51730f02f87_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第五条（节选）　省人大常委会任免本省国家行政机关中的下列人员：（一）在省人民代表大会闭会期间，根据省长的提名，决定个别副省长的任免；（二）根据省长的提名，决定属于省人民政府组成人员的秘书长、厅长、委员会和办公室主任的任免，报国务院备案。
连续编号分项核对·列举事项的分项归属
-/
def check_172da9795a45_5 : Rule :=
  ⟨"省人大常委会任免本省国家行政机关中的下列人员：", .candidate, ["在省人民代表大会闭会期间，根据省长的提名，决定个别副省长的任免", "根据省长的提名，决定属于省人民政府组成人员的秘书长、厅长、委员会和办公室主任的任免，报国务院备案"]⟩
theorem rule_172da9795a45_5 (e : Evidence) :
    confirmed check_172da9795a45_5 e = true ↔ e.sameCase = true ∧ e.common check_172da9795a45_5.head = .yes ∧
      (∃ s ∈ check_172da9795a45_5.items, matched check_172da9795a45_5 e s = true) ∧
      (requiresAll check_172da9795a45_5.mode = true → ∀ s ∈ check_172da9795a45_5.items, accounted check_172da9795a45_5 e s = true) :=
  confirmed_iff check_172da9795a45_5 e
set_option maxRecDepth 4096 in
example : tests check_172da9795a45_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第七条（节选）　省人大常委会任免本省国家审判机关中的下列人员：（一）根据省人大常委会主任会议的提名，任免海南自由贸易港知识产权法院院长，决定任免省第一、第二中级人民法院院长；（二）根据省高级人民法院院长的提名，任免省高级人民法院和省第一、第二中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员；（三）根据海南自由贸易港知识产权法院院长的提名，任免海南自由贸易港知识产权法院副院长、庭长、副庭长、审判委员会委员、审判员。
连续编号分项核对·列举事项的分项归属
-/
def check_172da9795a45_7 : Rule :=
  ⟨"省人大常委会任免本省国家审判机关中的下列人员：", .candidate, ["根据省人大常委会主任会议的提名，任免海南自由贸易港知识产权法院院长，决定任免省第一、第二中级人民法院院长", "根据省高级人民法院院长的提名，任免省高级人民法院和省第一、第二中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员", "根据海南自由贸易港知识产权法院院长的提名，任免海南自由贸易港知识产权法院副院长、庭长、副庭长、审判委员会委员、审判员"]⟩
theorem rule_172da9795a45_7 (e : Evidence) :
    confirmed check_172da9795a45_7 e = true ↔ e.sameCase = true ∧ e.common check_172da9795a45_7.head = .yes ∧
      (∃ s ∈ check_172da9795a45_7.items, matched check_172da9795a45_7 e s = true) ∧
      (requiresAll check_172da9795a45_7.mode = true → ∀ s ∈ check_172da9795a45_7.items, accounted check_172da9795a45_7 e s = true) :=
  confirmed_iff check_172da9795a45_7 e
set_option maxRecDepth 4096 in
example : tests check_172da9795a45_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第八条（节选）　省人大常委会任免本省国家检察机关中的下列人员：（一）根据省人民检察院检察长的提名，决定任免省人民检察院第一、第二分院检察长；（二）根据省人民检察院检察长的提名，任免省人民检察院和省人民检察院第一、第二分院副检察长、检察委员会委员、检察员；（三）根据省人民检察院检察长的提请，批准任免各市、县、自治县人民检察院检察长。
连续编号分项核对·列举事项的分项归属
-/
def check_172da9795a45_8 : Rule :=
  ⟨"省人大常委会任免本省国家检察机关中的下列人员：", .candidate, ["根据省人民检察院检察长的提名，决定任免省人民检察院第一、第二分院检察长", "根据省人民检察院检察长的提名，任免省人民检察院和省人民检察院第一、第二分院副检察长、检察委员会委员、检察员", "根据省人民检察院检察长的提请，批准任免各市、县、自治县人民检察院检察长"]⟩
theorem rule_172da9795a45_8 (e : Evidence) :
    confirmed check_172da9795a45_8 e = true ↔ e.sameCase = true ∧ e.common check_172da9795a45_8.head = .yes ∧
      (∃ s ∈ check_172da9795a45_8.items, matched check_172da9795a45_8 e s = true) ∧
      (requiresAll check_172da9795a45_8.mode = true → ∀ s ∈ check_172da9795a45_8.items, accounted check_172da9795a45_8 e s = true) :=
  confirmed_iff check_172da9795a45_8 e
set_option maxRecDepth 4096 in
example : tests check_172da9795a45_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第九条（节选）　在省人民代表大会闭会期间，省人大常委会推选或者决定下列代理人选：（一）在省人大常委会主任因为健康情况不能工作或者缺位的时候，由省人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止；（二）省长因故不能担任职务的时候，根据省人大常委会主任会议的提名，从副省长中决定代理的人选；（三）省监察委员会主任因故不能担任职务的时候，根据省人大常委会主任会议的提名，从副主任中决定代理的人选；（四）省高级人民法院院长因故不能担任职务的时候，根据省人大常委会主任会议的提名，从副院长中决定代理的人选；（五）省人民检察院检察长因故不能担任职务的时候，根据省人大常委会主任会议的提名，从副检察长中决定代理的人选。
连续编号分项核对·列举事项的分项归属
-/
def check_172da9795a45_9 : Rule :=
  ⟨"在省人民代表大会闭会期间，省人大常委会推选或者决定下列代理人选：", .candidate, ["在省人大常委会主任因为健康情况不能工作或者缺位的时候，由省人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止", "省长因故不能担任职务的时候，根据省人大常委会主任会议的提名，从副省长中决定代理的人选", "省监察委员会主任因故不能担任职务的时候，根据省人大常委会主任会议的提名，从副主任中决定代理的人选", "省高级人民法院院长因故不能担任职务的时候，根据省人大常委会主任会议的提名，从副院长中决定代理的人选", "省人民检察院检察长因故不能担任职务的时候，根据省人大常委会主任会议的提名，从副检察长中决定代理的人选"]⟩
theorem rule_172da9795a45_9 (e : Evidence) :
    confirmed check_172da9795a45_9 e = true ↔ e.sameCase = true ∧ e.common check_172da9795a45_9.head = .yes ∧
      (∃ s ∈ check_172da9795a45_9.items, matched check_172da9795a45_9 e s = true) ∧
      (requiresAll check_172da9795a45_9.mode = true → ∀ s ∈ check_172da9795a45_9.items, accounted check_172da9795a45_9 e s = true) :=
  confirmed_iff check_172da9795a45_9 e
set_option maxRecDepth 4096 in
example : tests check_172da9795a45_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第二条（节选）　本省行政区域内的下列重大事项应当报请省人大常委会讨论、决定：(一)贯彻执行宪法、法律、法规以及全国人民代表大会及其常务委员会和省人民代表大会的决定、决议的重大措施；(二)经济体制的重大改革方案和经济建设、社会发展的中长期规划的修订方案；(三)国民经济和社会发展计划、预算的调整和部分变更及省本级决算；(四)推进依法治省、促进民族团结和维护社会稳定的重大部署；(五)教育、科学技术、文化、卫生、民政等事业的发展规划；(六)人口发展、土地管理、环境资源保护方面的重大措施；(七)人大代表的选举和人大换届选举工作；(八)省人民检察院检察长因不同意检察委员会多数人的意见而报请决定的重大问题；(九)在省人民代表大会闭会期间，对省人民代表大会代表进行逮捕或者刑事审判以及采取法律规定的其他限制人身自由措施的申请许可；(十)省人民代表大会交付的需由省人大常委会讨论决定的重大事项；(十一)法律、法规规定由省级人大常委会讨论、决定或者省人大常委会认为需要讨论、决定的其他重大事项；(十二)省人民政府、省高级人民法院、省人民检察院认为需要提请讨论、决定的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_20dd169fba70_2 : Rule :=
  ⟨"本省行政区域内的下列重大事项应当报请省人大常委会讨论、决定：", .candidate, ["贯彻执行宪法、法律、法规以及全国人民代表大会及其常务委员会和省人民代表大会的决定、决议的重大措施", "经济体制的重大改革方案和经济建设、社会发展的中长期规划的修订方案", "国民经济和社会发展计划、预算的调整和部分变更及省本级决算", "推进依法治省、促进民族团结和维护社会稳定的重大部署", "教育、科学技术、文化、卫生、民政等事业的发展规划", "人口发展、土地管理、环境资源保护方面的重大措施", "人大代表的选举和人大换届选举工作", "省人民检察院检察长因不同意检察委员会多数人的意见而报请决定的重大问题", "在省人民代表大会闭会期间，对省人民代表大会代表进行逮捕或者刑事审判以及采取法律规定的其他限制人身自由措施的申请许可", "省人民代表大会交付的需由省人大常委会讨论决定的重大事项", "法律、法规规定由省级人大常委会讨论、决定或者省人大常委会认为需要讨论、决定的其他重大事项", "省人民政府、省高级人民法院、省人民检察院认为需要提请讨论、决定的其他重大事项"]⟩
theorem rule_20dd169fba70_2 (e : Evidence) :
    confirmed check_20dd169fba70_2 e = true ↔ e.sameCase = true ∧ e.common check_20dd169fba70_2.head = .yes ∧
      (∃ s ∈ check_20dd169fba70_2.items, matched check_20dd169fba70_2 e s = true) ∧
      (requiresAll check_20dd169fba70_2.mode = true → ∀ s ∈ check_20dd169fba70_2.items, accounted check_20dd169fba70_2 e s = true) :=
  confirmed_iff check_20dd169fba70_2 e
set_option maxRecDepth 4096 in
example : tests check_20dd169fba70_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第三条（节选）　本省行政区域内的下列重大事项，应当向省人大常委会提出报告：(一)省国民经济和社会发展计划执行情况，全省和省本级预算执行情况；(二)省本级预算执行及其他财政收支的审计情况；(三)社会反映强烈的重大突发性事件和对人民生命财产造成重大损失的特大事故、重大自然灾害的处理情况；(四)关系国计民生的大型工程项目、城市大型基础设施建设项目及对环境保护有重大影响的建设项目的立项及其建设情况；(五)省人民政府机构改革方案及省人民政府组成部门、派出机构的设置和变更；(六)市县级行政区域的设立、撤销、合并或者变更方案；(七)省高级人民法院、海南中级人民法院有关工作机构和洋浦开发区审判机关及其有关工作机构的设立、变更、撤销；(八)省人民检察院派出机构和洋浦开发区检察机关的设立、变更、撤销；(九)与国外建立省级友好关系情况；(十)法律法规规定应当报告或者省人大常委会认为需要报告的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_20dd169fba70_3 : Rule :=
  ⟨"本省行政区域内的下列重大事项，应当向省人大常委会提出报告：", .candidate, ["省国民经济和社会发展计划执行情况，全省和省本级预算执行情况", "省本级预算执行及其他财政收支的审计情况", "社会反映强烈的重大突发性事件和对人民生命财产造成重大损失的特大事故、重大自然灾害的处理情况", "关系国计民生的大型工程项目、城市大型基础设施建设项目及对环境保护有重大影响的建设项目的立项及其建设情况", "省人民政府机构改革方案及省人民政府组成部门、派出机构的设置和变更", "市县级行政区域的设立、撤销、合并或者变更方案", "省高级人民法院、海南中级人民法院有关工作机构和洋浦开发区审判机关及其有关工作机构的设立、变更、撤销", "省人民检察院派出机构和洋浦开发区检察机关的设立、变更、撤销", "与国外建立省级友好关系情况", "法律法规规定应当报告或者省人大常委会认为需要报告的其他重大事项"]⟩
theorem rule_20dd169fba70_3 (e : Evidence) :
    confirmed check_20dd169fba70_3 e = true ↔ e.sameCase = true ∧ e.common check_20dd169fba70_3.head = .yes ∧
      (∃ s ∈ check_20dd169fba70_3.items, matched check_20dd169fba70_3 e s = true) ∧
      (requiresAll check_20dd169fba70_3.mode = true → ∀ s ∈ check_20dd169fba70_3.items, accounted check_20dd169fba70_3 e s = true) :=
  confirmed_iff check_20dd169fba70_3 e
set_option maxRecDepth 4096 in
example : tests check_20dd169fba70_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第十六条（节选）　下列人员应聘辅警的，在同等条件下优先聘用：（一）退役军人；（二）国家综合性消防救援队伍转退的人员；（三）见义勇为人员；（四）警察类或者政法类院校毕业生；（五）国家和本省规定可以优先招聘的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_1f63e24732fc_16 : Rule :=
  ⟨"下列人员应聘辅警的，在同等条件下优先聘用：", .candidate, ["退役军人", "国家综合性消防救援队伍转退的人员", "见义勇为人员", "警察类或者政法类院校毕业生", "国家和本省规定可以优先招聘的其他人员"]⟩
theorem rule_1f63e24732fc_16 (e : Evidence) :
    confirmed check_1f63e24732fc_16 e = true ↔ e.sameCase = true ∧ e.common check_1f63e24732fc_16.head = .yes ∧
      (∃ s ∈ check_1f63e24732fc_16.items, matched check_1f63e24732fc_16 e s = true) ∧
      (requiresAll check_1f63e24732fc_16.mode = true → ∀ s ∈ check_1f63e24732fc_16.items, accounted check_1f63e24732fc_16 e s = true) :=
  confirmed_iff check_1f63e24732fc_16 e
set_option maxRecDepth 4096 in
example : tests check_1f63e24732fc_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第二十二条（节选）　承担基本公共卫生服务的医疗机构应当按照有关规定，开展老年人健康管理和常见病预防工作，为符合条件的老年人提供下列服务：（一）建立健康档案、定期免费体检等基本公共卫生服务；（二）健康指导、保健咨询、慢性病管理等家庭医生签约服务；（三）为符合相关医疗指征等条件的老年人提供上门诊视、设立家庭病床、居家护理等服务。
连续编号分项核对·列举事项的分项归属
-/
def check_0fd56186d8c8_22 : Rule :=
  ⟨"承担基本公共卫生服务的医疗机构应当按照有关规定，开展老年人健康管理和常见病预防工作，为符合条件的老年人提供下列服务：", .candidate, ["建立健康档案、定期免费体检等基本公共卫生服务", "健康指导、保健咨询、慢性病管理等家庭医生签约服务", "为符合相关医疗指征等条件的老年人提供上门诊视、设立家庭病床、居家护理等服务"]⟩
theorem rule_0fd56186d8c8_22 (e : Evidence) :
    confirmed check_0fd56186d8c8_22 e = true ↔ e.sameCase = true ∧ e.common check_0fd56186d8c8_22.head = .yes ∧
      (∃ s ∈ check_0fd56186d8c8_22.items, matched check_0fd56186d8c8_22 e s = true) ∧
      (requiresAll check_0fd56186d8c8_22.mode = true → ∀ s ∈ check_0fd56186d8c8_22.items, accounted check_0fd56186d8c8_22 e s = true) :=
  confirmed_iff check_0fd56186d8c8_22 e
set_option maxRecDepth 4096 in
example : tests check_0fd56186d8c8_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第四十一条（节选）　养老机构有下列行为之一的，由有关部门停止相关的优惠措施：（一）依照本条例第四十条规定应当处罚的行为；（二）擅自改变主要场地或者主要设施用途的;（三）发生责任事故，造成人员伤亡后果的；（四）存在严重安全隐患，相关职能部门发出整改通知后拒不整改或者整改不合格的；（五）法律、法规或者省人民政府规定的其他违法违规行为。
连续编号分项核对·择一事由的触发
-/
def check_0d894aa28dd8_41 : Rule :=
  ⟨"养老机构有下列行为之一的，由有关部门停止相关的优惠措施：", .reason, ["依照本条例第四十条规定应当处罚的行为", "擅自改变主要场地或者主要设施用途的", "发生责任事故，造成人员伤亡后果的", "存在严重安全隐患，相关职能部门发出整改通知后拒不整改或者整改不合格的", "法律、法规或者省人民政府规定的其他违法违规行为"]⟩
theorem rule_0d894aa28dd8_41 (e : Evidence) :
    confirmed check_0d894aa28dd8_41 e = true ↔ e.sameCase = true ∧ e.common check_0d894aa28dd8_41.head = .yes ∧
      (∃ s ∈ check_0d894aa28dd8_41.items, matched check_0d894aa28dd8_41 e s = true) ∧
      (requiresAll check_0d894aa28dd8_41.mode = true → ∀ s ∈ check_0d894aa28dd8_41.items, accounted check_0d894aa28dd8_41 e s = true) :=
  confirmed_iff check_0d894aa28dd8_41 e
set_option maxRecDepth 4096 in
example : tests check_0d894aa28dd8_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第三十六条（节选）　制定机关未按照书面审查意见或者处理计划修改、废止规范性文件的，法制工作机构和相关专工委依法提出下列建议、议案，由人大常委会主任会议决定提请人大常委会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人大及其常委会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_df5c3177541b_36 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划修改、废止规范性文件的，法制工作机构和相关专工委依法提出下列建议、议案，由人大常委会主任会议决定提请人大常委会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人大及其常委会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销"]⟩
theorem rule_df5c3177541b_36 (e : Evidence) :
    confirmed check_df5c3177541b_36 e = true ↔ e.sameCase = true ∧ e.common check_df5c3177541b_36.head = .yes ∧
      (∃ s ∈ check_df5c3177541b_36.items, matched check_df5c3177541b_36 e s = true) ∧
      (requiresAll check_df5c3177541b_36.mode = true → ∀ s ∈ check_df5c3177541b_36.items, accounted check_df5c3177541b_36 e s = true) :=
  confirmed_iff check_df5c3177541b_36 e
set_option maxRecDepth 4096 in
example : tests check_df5c3177541b_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第六条（节选）　根据《六十条》确定的农民集体土地所有权，由于下列原因发生变更的，按变更后的现状确定集体土地所有权：（一）因村、队、社合并或分割等管理体制的变化引起土地所有权变更的；（二）因土地开发、国家征地、集体兴办企事业或者自然灾害等原因进行过土地调整的；（三）因农田基本建设和行政区划变动等原因重新划定土地所有权界线的。
连续编号分项核对·列举事项的分项归属
-/
def check_21ef2179a007_6 : Rule :=
  ⟨"根据《六十条》确定的农民集体土地所有权，由于下列原因发生变更的，按变更后的现状确定集体土地所有权：", .candidate, ["因村、队、社合并或分割等管理体制的变化引起土地所有权变更的", "因土地开发、国家征地、集体兴办企事业或者自然灾害等原因进行过土地调整的", "因农田基本建设和行政区划变动等原因重新划定土地所有权界线的"]⟩
theorem rule_21ef2179a007_6 (e : Evidence) :
    confirmed check_21ef2179a007_6 e = true ↔ e.sameCase = true ∧ e.common check_21ef2179a007_6.head = .yes ∧
      (∃ s ∈ check_21ef2179a007_6.items, matched check_21ef2179a007_6 e s = true) ∧
      (requiresAll check_21ef2179a007_6.mode = true → ∀ s ∈ check_21ef2179a007_6.items, accounted check_21ef2179a007_6 e s = true) :=
  confirmed_iff check_21ef2179a007_6 e
set_option maxRecDepth 4096 in
example : tests check_21ef2179a007_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四十条（节选）　下列案件不作为土地权属争议案件受理：（一）一方已取得土地权属证书，另一方侵占其土地的案件；（二）行政区域边界争议案件；（三）土地违法案件；（四）农村土地承包经营权争议案件；（五）法律、法规、规章规定的其他不作为土地权属争议的案件。
连续编号分项核对·列举事项的分项归属
-/
def check_21ef2179a007_40 : Rule :=
  ⟨"下列案件不作为土地权属争议案件受理：", .candidate, ["一方已取得土地权属证书，另一方侵占其土地的案件", "行政区域边界争议案件", "土地违法案件", "农村土地承包经营权争议案件", "法律、法规、规章规定的其他不作为土地权属争议的案件"]⟩
theorem rule_21ef2179a007_40 (e : Evidence) :
    confirmed check_21ef2179a007_40 e = true ↔ e.sameCase = true ∧ e.common check_21ef2179a007_40.head = .yes ∧
      (∃ s ∈ check_21ef2179a007_40.items, matched check_21ef2179a007_40 e s = true) ∧
      (requiresAll check_21ef2179a007_40.mode = true → ∀ s ∈ check_21ef2179a007_40.items, accounted check_21ef2179a007_40 e s = true) :=
  confirmed_iff check_21ef2179a007_40 e
set_option maxRecDepth 4096 in
example : tests check_21ef2179a007_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二条（节选）　本省城镇下列用人单位及其从业人员必须按照本条例参加城镇从业人员基本医疗保险（以下简称基本医疗保险）：（一）企业及其从业人员；（二）机关、事业单位、社会团体、民办非企业单位、基金会、律师事务所、会计师事务所等组织及其从业人员；（三）部队所属用人单位中无军籍的从业人员；（四）有雇工的个体工商户及其从业人员。
连续编号分项核对·列举事项的分项归属
-/
def check_42f4603e0bfc_2 : Rule :=
  ⟨"本省城镇下列用人单位及其从业人员必须按照本条例参加城镇从业人员基本医疗保险（以下简称基本医疗保险）：", .candidate, ["企业及其从业人员", "机关、事业单位、社会团体、民办非企业单位、基金会、律师事务所、会计师事务所等组织及其从业人员", "部队所属用人单位中无军籍的从业人员", "有雇工的个体工商户及其从业人员"]⟩
theorem rule_42f4603e0bfc_2 (e : Evidence) :
    confirmed check_42f4603e0bfc_2 e = true ↔ e.sameCase = true ∧ e.common check_42f4603e0bfc_2.head = .yes ∧
      (∃ s ∈ check_42f4603e0bfc_2.items, matched check_42f4603e0bfc_2 e s = true) ∧
      (requiresAll check_42f4603e0bfc_2.mode = true → ∀ s ∈ check_42f4603e0bfc_2.items, accounted check_42f4603e0bfc_2 e s = true) :=
  confirmed_iff check_42f4603e0bfc_2 e
set_option maxRecDepth 4096 in
example : tests check_42f4603e0bfc_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第三条（节选）　失业人员符合下列条件的，可以从失业保险基金中领取失业保险金：（一）失业前用人单位和本人已经缴纳失业保险费满1年的；（二）非因本人意愿中断就业的；（三）已进行失业登记，并有求职要求的。
连续编号分项核对·列举事项的分项归属
-/
def check_5be887f8ce9a_3 : Rule :=
  ⟨"失业人员符合下列条件的，可以从失业保险基金中领取失业保险金：", .candidate, ["失业前用人单位和本人已经缴纳失业保险费满1年的", "非因本人意愿中断就业的", "已进行失业登记，并有求职要求的"]⟩
theorem rule_5be887f8ce9a_3 (e : Evidence) :
    confirmed check_5be887f8ce9a_3 e = true ↔ e.sameCase = true ∧ e.common check_5be887f8ce9a_3.head = .yes ∧
      (∃ s ∈ check_5be887f8ce9a_3.items, matched check_5be887f8ce9a_3 e s = true) ∧
      (requiresAll check_5be887f8ce9a_3.mode = true → ∀ s ∈ check_5be887f8ce9a_3.items, accounted check_5be887f8ce9a_3 e s = true) :=
  confirmed_iff check_5be887f8ce9a_3 e
set_option maxRecDepth 4096 in
example : tests check_5be887f8ce9a_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第十五条（节选）　失业保险基金的开支范围：（一）失业保险金；（二）失业人员在领取失业保险金期间应缴纳的城镇从业人员基本医疗保险（含生育保险）费；（三）失业人员在领取失业保险金期间死亡的一次性丧葬补助金和其供养的配偶、直系亲属的抚恤金；（四）失业人员在领取失业保险金期间接受职业培训、职业介绍补贴费用；（五）国务院规定或者批准的与失业保险有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_5be887f8ce9a_15 : Rule :=
  ⟨"失业保险基金的开支范围：", .candidate, ["失业保险金", "失业人员在领取失业保险金期间应缴纳的城镇从业人员基本医疗保险（含生育保险）费", "失业人员在领取失业保险金期间死亡的一次性丧葬补助金和其供养的配偶、直系亲属的抚恤金", "失业人员在领取失业保险金期间接受职业培训、职业介绍补贴费用", "国务院规定或者批准的与失业保险有关的其他费用"]⟩
theorem rule_5be887f8ce9a_15 (e : Evidence) :
    confirmed check_5be887f8ce9a_15 e = true ↔ e.sameCase = true ∧ e.common check_5be887f8ce9a_15.head = .yes ∧
      (∃ s ∈ check_5be887f8ce9a_15.items, matched check_5be887f8ce9a_15 e s = true) ∧
      (requiresAll check_5be887f8ce9a_15.mode = true → ∀ s ∈ check_5be887f8ce9a_15.items, accounted check_5be887f8ce9a_15 e s = true) :=
  confirmed_iff check_5be887f8ce9a_15 e
set_option maxRecDepth 4096 in
example : tests check_5be887f8ce9a_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第十七条（节选）　绿地建设和养护管理按照下列规定分工负责：（一）市、县、自治县人民政府和乡、镇人民政府投资建设的城镇各类绿地，由市、县、自治县人民政府园林绿化主管部门和乡、镇人民政府负责建设和养护；（二）单位或者个人投资建设的绿地，由单位或者个人负责建设和养护；（三）新建居住区的绿地，由建设单位负责建设，由业主或者业主委托的物业管理企业负责养护；（四）铁路、公路、河道管理范围内的防护绿地，分别由铁路、公路、水务管理机构负责建设和养护。
连续编号分项核对·列举事项的分项归属
-/
def check_aeadc4615c3a_17 : Rule :=
  ⟨"绿地建设和养护管理按照下列规定分工负责：", .candidate, ["市、县、自治县人民政府和乡、镇人民政府投资建设的城镇各类绿地，由市、县、自治县人民政府园林绿化主管部门和乡、镇人民政府负责建设和养护", "单位或者个人投资建设的绿地，由单位或者个人负责建设和养护", "新建居住区的绿地，由建设单位负责建设，由业主或者业主委托的物业管理企业负责养护", "铁路、公路、河道管理范围内的防护绿地，分别由铁路、公路、水务管理机构负责建设和养护"]⟩
theorem rule_aeadc4615c3a_17 (e : Evidence) :
    confirmed check_aeadc4615c3a_17 e = true ↔ e.sameCase = true ∧ e.common check_aeadc4615c3a_17.head = .yes ∧
      (∃ s ∈ check_aeadc4615c3a_17.items, matched check_aeadc4615c3a_17 e s = true) ∧
      (requiresAll check_aeadc4615c3a_17.mode = true → ∀ s ∈ check_aeadc4615c3a_17.items, accounted check_aeadc4615c3a_17 e s = true) :=
  confirmed_iff check_aeadc4615c3a_17 e
set_option maxRecDepth 4096 in
example : tests check_aeadc4615c3a_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第八条（节选）　乡镇、街道人民调解委员会委员一般由下列人员担任：（一）本乡镇、街道有关负责人；（二）本乡镇、街道司法所工作人员；（三）本乡镇、街道辖区内其他人民调解委员会的主任；（四）在本乡镇、街道辖区内居住的具备一定法律知识、专业知识，热心人民调解工作的成年公民。
连续编号分项核对·列举事项的分项归属
-/
def check_78e0ec4873ab_8 : Rule :=
  ⟨"乡镇、街道人民调解委员会委员一般由下列人员担任：", .candidate, ["本乡镇、街道有关负责人", "本乡镇、街道司法所工作人员", "本乡镇、街道辖区内其他人民调解委员会的主任", "在本乡镇、街道辖区内居住的具备一定法律知识、专业知识，热心人民调解工作的成年公民"]⟩
theorem rule_78e0ec4873ab_8 (e : Evidence) :
    confirmed check_78e0ec4873ab_8 e = true ↔ e.sameCase = true ∧ e.common check_78e0ec4873ab_8.head = .yes ∧
      (∃ s ∈ check_78e0ec4873ab_8.items, matched check_78e0ec4873ab_8 e s = true) ∧
      (requiresAll check_78e0ec4873ab_8.mode = true → ∀ s ∈ check_78e0ec4873ab_8.items, accounted check_78e0ec4873ab_8 e s = true) :=
  confirmed_iff check_78e0ec4873ab_8 e
set_option maxRecDepth 4096 in
example : tests check_78e0ec4873ab_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第三十四条（节选）　职工因下列原因被解除劳动（聘用）合同的，由劳动行政部门责令单位恢复其工作，并按照解除劳动（聘用）合同前正常工作期间的劳动报酬和福利待遇标准，补发被解除劳动（聘用）合同期间应得的报酬，或者责令该单位给予本人上一年度收入二倍的赔偿：（一）依法组织工会或者参加工会活动；（二）工会工作人员依法履行工会工作职责。
连续编号分项核对·列举事项的分项归属
-/
def check_b30070b3e33a_34 : Rule :=
  ⟨"职工因下列原因被解除劳动（聘用）合同的，由劳动行政部门责令单位恢复其工作，并按照解除劳动（聘用）合同前正常工作期间的劳动报酬和福利待遇标准，补发被解除劳动（聘用）合同期间应得的报酬，或者责令该单位给予本人上一年度收入二倍的赔偿：", .candidate, ["依法组织工会或者参加工会活动", "工会工作人员依法履行工会工作职责"]⟩
theorem rule_b30070b3e33a_34 (e : Evidence) :
    confirmed check_b30070b3e33a_34 e = true ↔ e.sameCase = true ∧ e.common check_b30070b3e33a_34.head = .yes ∧
      (∃ s ∈ check_b30070b3e33a_34.items, matched check_b30070b3e33a_34 e s = true) ∧
      (requiresAll check_b30070b3e33a_34.mode = true → ∀ s ∈ check_b30070b3e33a_34.items, accounted check_b30070b3e33a_34 e s = true) :=
  confirmed_iff check_b30070b3e33a_34 e
set_option maxRecDepth 4096 in
example : tests check_b30070b3e33a_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十六条（节选）　采购人发现下列情况的，有权建议财政部门处理：（一）中标价格高于同一地区同期同一品牌、型号市场平均价格的；（二）中标后，供应商未在规定时间内与采购人签订供货合同的；（三）供应商未按照合同约定及时供货，或变相调换不同规格产品（不含同品牌升级换代的产品）进行替代的；（四）供应商所供产品质量不合格的；（五）供应商未按照合同约定履行售后服务承诺的；（六）其他需要财政部门处理的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_fcd4a79e07d1_36 : Rule :=
  ⟨"采购人发现下列情况的，有权建议财政部门处理：", .candidate, ["中标价格高于同一地区同期同一品牌、型号市场平均价格的", "中标后，供应商未在规定时间内与采购人签订供货合同的", "供应商未按照合同约定及时供货，或变相调换不同规格产品（不含同品牌升级换代的产品）进行替代的", "供应商所供产品质量不合格的", "供应商未按照合同约定履行售后服务承诺的", "其他需要财政部门处理的情况"]⟩
theorem rule_fcd4a79e07d1_36 (e : Evidence) :
    confirmed check_fcd4a79e07d1_36 e = true ↔ e.sameCase = true ∧ e.common check_fcd4a79e07d1_36.head = .yes ∧
      (∃ s ∈ check_fcd4a79e07d1_36.items, matched check_fcd4a79e07d1_36 e s = true) ∧
      (requiresAll check_fcd4a79e07d1_36.mode = true → ∀ s ∈ check_fcd4a79e07d1_36.items, accounted check_fcd4a79e07d1_36 e s = true) :=
  confirmed_iff check_fcd4a79e07d1_36 e
set_option maxRecDepth 4096 in
example : tests check_fcd4a79e07d1_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第十条（节选）　下列项目用海，应当报省人民政府审批：（一）围海二十七公顷以上、不足一百公顷的项目用海；（二）不改变海域自然属性二百公顷以上、不足七百公顷的项目用海；（三）省重大项目用海；（四）跨沿海市、县、自治县的项目用海；（五）其他应当由省人民政府批准的项目用海。
连续编号分项核对·列举事项的分项归属
-/
def check_8cd26a304bbc_10 : Rule :=
  ⟨"下列项目用海，应当报省人民政府审批：", .candidate, ["围海二十七公顷以上、不足一百公顷的项目用海", "不改变海域自然属性二百公顷以上、不足七百公顷的项目用海", "省重大项目用海", "跨沿海市、县、自治县的项目用海", "其他应当由省人民政府批准的项目用海"]⟩
theorem rule_8cd26a304bbc_10 (e : Evidence) :
    confirmed check_8cd26a304bbc_10 e = true ↔ e.sameCase = true ∧ e.common check_8cd26a304bbc_10.head = .yes ∧
      (∃ s ∈ check_8cd26a304bbc_10.items, matched check_8cd26a304bbc_10 e s = true) ∧
      (requiresAll check_8cd26a304bbc_10.mode = true → ∀ s ∈ check_8cd26a304bbc_10.items, accounted check_8cd26a304bbc_10 e s = true) :=
  confirmed_iff check_8cd26a304bbc_10 e
set_option maxRecDepth 4096 in
example : tests check_8cd26a304bbc_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第五条（节选）　消费者享有下列权利：(一)自主选购商品和选择服务；(二)了解所购买、使用的商品或者所接受的服务的价格、质量、计量、性能等真实情况；(三)受到法定的质量、计量、价格、安全、卫生等保障；(四)索要购货或者服务收费凭证；(五)购买的商品在规定或者约定的期限内出现故障或者不能正常使用的，要求修理、重作、更换、退货；(六)其人格尊严、民族风俗习惯受到尊重；(七)合法权益受到损害时，要求赔偿，提出批评、建议或者进行投诉、起诉；(八)检举、控告侵害消费者权益的行为和国家机关及其工作人员的违法失职行为；(九)依法成立维护自身合法权益的社会团体；(十)依法享有的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_f748abf5ed92_5 : Rule :=
  ⟨"消费者享有下列权利：", .candidate, ["自主选购商品和选择服务", "了解所购买、使用的商品或者所接受的服务的价格、质量、计量、性能等真实情况", "受到法定的质量、计量、价格、安全、卫生等保障", "索要购货或者服务收费凭证", "购买的商品在规定或者约定的期限内出现故障或者不能正常使用的，要求修理、重作、更换、退货", "其人格尊严、民族风俗习惯受到尊重", "合法权益受到损害时，要求赔偿，提出批评、建议或者进行投诉、起诉", "检举、控告侵害消费者权益的行为和国家机关及其工作人员的违法失职行为", "依法成立维护自身合法权益的社会团体", "依法享有的其他权利"]⟩
theorem rule_f748abf5ed92_5 (e : Evidence) :
    confirmed check_f748abf5ed92_5 e = true ↔ e.sameCase = true ∧ e.common check_f748abf5ed92_5.head = .yes ∧
      (∃ s ∈ check_f748abf5ed92_5.items, matched check_f748abf5ed92_5 e s = true) ∧
      (requiresAll check_f748abf5ed92_5.mode = true → ∀ s ∈ check_f748abf5ed92_5.items, accounted check_f748abf5ed92_5 e s = true) :=
  confirmed_iff check_f748abf5ed92_5 e
set_option maxRecDepth 4096 in
example : tests check_f748abf5ed92_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三十二条（节选）　经营者提供商品或者服务，造成消费者或者其他受害人人身伤害、死亡的，应当按照《中华人民共和国消费者权益保护法》第四十一条、第四十二条规定的项目和下列标准支付费用：(一)医疗费，按照医院对受害者治疗所需费用计算；(二)治疗期间护理费，受害者住院治疗期间生活不能自理的，按照当地雇请1名护理人员所需费用计算；(三)误工费，按照受害者的工资标准或者实际收入的数额计算；(四)残疾者生活自助具费，按照受害者购置普及型器具所需的费用计算；(五)残疾者生活补助费，根据受害者伤残等级，按照当地年平均生活费的10倍以上20倍以下计算；(六)残疾赔偿金，根据受害者伤残等级，按照当地职工年平均工资的5倍以上10倍以下计算；(七)丧葬费，按照当地殡葬单位基本服务项目收费标准计算；(八)死亡赔偿金，按照当地年平均生活费的20倍计算；(九)受害者扶养人员的生活费，以当地平均生活费为标准，被扶养人是未成年人的，按扶养到18周岁计算；被赡养人和其他由受害者扶养的丧失劳动能力的人，按扶养20年计算。
连续编号分项核对·列举事项的分项归属
-/
def check_f748abf5ed92_32 : Rule :=
  ⟨"经营者提供商品或者服务，造成消费者或者其他受害人人身伤害、死亡的，应当按照《中华人民共和国消费者权益保护法》第四十一条、第四十二条规定的项目和下列标准支付费用：", .candidate, ["医疗费，按照医院对受害者治疗所需费用计算", "治疗期间护理费，受害者住院治疗期间生活不能自理的，按照当地雇请1名护理人员所需费用计算", "误工费，按照受害者的工资标准或者实际收入的数额计算", "残疾者生活自助具费，按照受害者购置普及型器具所需的费用计算", "残疾者生活补助费，根据受害者伤残等级，按照当地年平均生活费的10倍以上20倍以下计算", "残疾赔偿金，根据受害者伤残等级，按照当地职工年平均工资的5倍以上10倍以下计算", "丧葬费，按照当地殡葬单位基本服务项目收费标准计算", "死亡赔偿金，按照当地年平均生活费的20倍计算", "受害者扶养人员的生活费，以当地平均生活费为标准，被扶养人是未成年人的，按扶养到18周岁计算；被赡养人和其他由受害者扶养的丧失劳动能力的人，按扶养20年计算"]⟩
theorem rule_f748abf5ed92_32 (e : Evidence) :
    confirmed check_f748abf5ed92_32 e = true ↔ e.sameCase = true ∧ e.common check_f748abf5ed92_32.head = .yes ∧
      (∃ s ∈ check_f748abf5ed92_32.items, matched check_f748abf5ed92_32 e s = true) ∧
      (requiresAll check_f748abf5ed92_32.mode = true → ∀ s ∈ check_f748abf5ed92_32.items, accounted check_f748abf5ed92_32 e s = true) :=
  confirmed_iff check_f748abf5ed92_32 e
set_option maxRecDepth 4096 in
example : tests check_f748abf5ed92_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十三条（节选）　货运机动车超过核定载质量的，按照下列规定处罚：（一）超过核定载质量未达30%的，处500元罚款；（二）超过核定载质量30%不到50%的，处1000元罚款，并处暂扣机动车驾驶证1个月；（三）超过核定载质量50%不到100%的，处1500元罚款，并处暂扣机动车驾驶证3个月；（四）超过核定载质量100%的，处2000元罚款，并处暂扣机动车驾驶证6个月。
连续编号分项核对·列举事项的分项归属
-/
def check_e83476478a4d_73 : Rule :=
  ⟨"货运机动车超过核定载质量的，按照下列规定处罚：", .candidate, ["超过核定载质量未达30%的，处500元罚款", "超过核定载质量30%不到50%的，处1000元罚款，并处暂扣机动车驾驶证1个月", "超过核定载质量50%不到100%的，处1500元罚款，并处暂扣机动车驾驶证3个月", "超过核定载质量100%的，处2000元罚款，并处暂扣机动车驾驶证6个月"]⟩
theorem rule_e83476478a4d_73 (e : Evidence) :
    confirmed check_e83476478a4d_73 e = true ↔ e.sameCase = true ∧ e.common check_e83476478a4d_73.head = .yes ∧
      (∃ s ∈ check_e83476478a4d_73.items, matched check_e83476478a4d_73 e s = true) ∧
      (requiresAll check_e83476478a4d_73.mode = true → ∀ s ∈ check_e83476478a4d_73.items, accounted check_e83476478a4d_73 e s = true) :=
  confirmed_iff check_e83476478a4d_73 e
set_option maxRecDepth 4096 in
example : tests check_e83476478a4d_73 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第二十条（节选）　举行集会、游行、示威活动，有下列情形之一的，人民警察应予以制止：(一)未依法申请或者申请未获许可的；(二)未按照许可范围进行活动的；(三)出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_b0ec215c7918_20 : Rule :=
  ⟨"举行集会、游行、示威活动，有下列情形之一的，人民警察应予以制止：", .reason, ["未依法申请或者申请未获许可的", "未按照许可范围进行活动的", "出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_b0ec215c7918_20 (e : Evidence) :
    confirmed check_b0ec215c7918_20 e = true ↔ e.sameCase = true ∧ e.common check_b0ec215c7918_20.head = .yes ∧
      (∃ s ∈ check_b0ec215c7918_20.items, matched check_b0ec215c7918_20 e s = true) ∧
      (requiresAll check_b0ec215c7918_20.mode = true → ∀ s ∈ check_b0ec215c7918_20.items, accounted check_b0ec215c7918_20 e s = true) :=
  confirmed_iff check_b0ec215c7918_20 e
set_option maxRecDepth 4096 in
example : tests check_b0ec215c7918_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十四条（节选）　审计机关对政府部门管理的和其他单位受政府委托管理的下列公众资金的财务收支及管理绩效，进行审计监督：（一）养老、失业、医疗、工伤、生育和城乡居民最低生活等社会保障基金；（二）救灾、救济、抚恤等社会救济救助资金；（三）住房公积金、保障性住房资金、城市拆迁补偿资金、房屋专项维修资金；（四）社会捐赠资金、彩票公益金及其他社会公益性资金;（五）法律、法规规定应当接受审计监督的其他公众资金。
连续编号分项核对·列举事项的分项归属
-/
def check_c1ad6430e66b_34 : Rule :=
  ⟨"审计机关对政府部门管理的和其他单位受政府委托管理的下列公众资金的财务收支及管理绩效，进行审计监督：", .candidate, ["养老、失业、医疗、工伤、生育和城乡居民最低生活等社会保障基金", "救灾、救济、抚恤等社会救济救助资金", "住房公积金、保障性住房资金、城市拆迁补偿资金、房屋专项维修资金", "社会捐赠资金、彩票公益金及其他社会公益性资金", "法律、法规规定应当接受审计监督的其他公众资金"]⟩
theorem rule_c1ad6430e66b_34 (e : Evidence) :
    confirmed check_c1ad6430e66b_34 e = true ↔ e.sameCase = true ∧ e.common check_c1ad6430e66b_34.head = .yes ∧
      (∃ s ∈ check_c1ad6430e66b_34.items, matched check_c1ad6430e66b_34 e s = true) ∧
      (requiresAll check_c1ad6430e66b_34.mode = true → ∀ s ∈ check_c1ad6430e66b_34.items, accounted check_c1ad6430e66b_34 e s = true) :=
  confirmed_iff check_c1ad6430e66b_34 e
set_option maxRecDepth 4096 in
example : tests check_c1ad6430e66b_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十八条（节选）　征兵工作人员和其他国家工作人员不得有下列行为：(一)在征兵工作中收受贿赂；(二)出具假户籍、假学历证明或者其他假证件；(三)在体格检查、政治审查工作中弄虚作假；(四)不执行体格检查和政治审查标准，导致退兵；(五)其他玩忽职守、滥用职权、徇私舞弊的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_01ae8465a5f7_28 : Rule :=
  ⟨"征兵工作人员和其他国家工作人员不得有下列行为：", .prohibited, ["在征兵工作中收受贿赂", "出具假户籍、假学历证明或者其他假证件", "在体格检查、政治审查工作中弄虚作假", "不执行体格检查和政治审查标准，导致退兵", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_01ae8465a5f7_28 (e : Evidence) :
    confirmed check_01ae8465a5f7_28 e = true ↔ e.sameCase = true ∧ e.common check_01ae8465a5f7_28.head = .yes ∧
      (∃ s ∈ check_01ae8465a5f7_28.items, matched check_01ae8465a5f7_28 e s = true) ∧
      (requiresAll check_01ae8465a5f7_28.mode = true → ∀ s ∈ check_01ae8465a5f7_28.items, accounted check_01ae8465a5f7_28 e s = true) :=
  confirmed_iff check_01ae8465a5f7_28 e
set_option maxRecDepth 4096 in
example : tests check_01ae8465a5f7_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十二条（节选）　公民应当维护公共环境卫生，遵守下列规定：（一）爱护公共卫生，不随地吐痰、吐槟榔渣汁、吐甘蔗渣、吐口香糖、便溺，不乱扔废弃物；（二）控制吸烟行为，不在室内公共场所、公共交通工具内以及学校、幼儿园、医疗卫生机构等特殊场所吸烟（含电子烟），室外公共场所设置的吸烟区不得位于行人必经的通道上；（三）维护公共场所和公共设施整洁，不随意涂写、刻画、粘贴、喷涂，不污损公共场所标示物；（四）保持公厕卫生，爱护公厕设施，使用公厕后即时冲水，不占用母婴室、无障碍卫生间；（五）维护公共安全，不从建筑物、构筑物和其他设施内向外抛洒物品；（六）临路临街的单位、门店、住户履行“门前三包”责任，做好门前环境卫生、容貌和秩序维护工作。
连续编号分项核对·逐项要求的履行记录
-/
def check_d75aef215379_12 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列规定：", .duty, ["爱护公共卫生，不随地吐痰、吐槟榔渣汁、吐甘蔗渣、吐口香糖、便溺，不乱扔废弃物", "控制吸烟行为，不在室内公共场所、公共交通工具内以及学校、幼儿园、医疗卫生机构等特殊场所吸烟（含电子烟），室外公共场所设置的吸烟区不得位于行人必经的通道上", "维护公共场所和公共设施整洁，不随意涂写、刻画、粘贴、喷涂，不污损公共场所标示物", "保持公厕卫生，爱护公厕设施，使用公厕后即时冲水，不占用母婴室、无障碍卫生间", "维护公共安全，不从建筑物、构筑物和其他设施内向外抛洒物品", "临路临街的单位、门店、住户履行“门前三包”责任，做好门前环境卫生、容貌和秩序维护工作"]⟩
theorem rule_d75aef215379_12 (e : Evidence) :
    confirmed check_d75aef215379_12 e = true ↔ e.sameCase = true ∧ e.common check_d75aef215379_12.head = .yes ∧
      (∃ s ∈ check_d75aef215379_12.items, matched check_d75aef215379_12 e s = true) ∧
      (requiresAll check_d75aef215379_12.mode = true → ∀ s ∈ check_d75aef215379_12.items, accounted check_d75aef215379_12 e s = true) :=
  confirmed_iff check_d75aef215379_12 e
set_option maxRecDepth 4096 in
example : tests check_d75aef215379_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第十五条（节选）　下列部门和单位应当协助防止和查处城镇违法建筑：（一）建设主管部门对未依法领取建设工程规划许可证的建设工程，不得核发施工许可证；（二）房地产管理部门在办理房屋初始登记手续时，对无法提供建设工程规划验收合格证件的，不得核发房屋所有权证书；（三）工商、卫生、食品药品监督、文体、公安、消防等主管部门核发有关证照时，对无法提供有关建筑物、构筑物合法证明的，不得核发有关证照；（四）街道办事处、居（村）民委员会、物业服务企业在本区域内发现城镇违法建筑的，应当及时向当地负有查处职责的机关报告并予以配合；（五）公安机关负责依法查处城镇违法建筑执法现场出现的有关违法犯罪行为。
连续编号分项核对·列举事项的分项归属
-/
def check_6d3e15d1f6f2_15 : Rule :=
  ⟨"下列部门和单位应当协助防止和查处城镇违法建筑：", .candidate, ["建设主管部门对未依法领取建设工程规划许可证的建设工程，不得核发施工许可证", "房地产管理部门在办理房屋初始登记手续时，对无法提供建设工程规划验收合格证件的，不得核发房屋所有权证书", "工商、卫生、食品药品监督、文体、公安、消防等主管部门核发有关证照时，对无法提供有关建筑物、构筑物合法证明的，不得核发有关证照", "街道办事处、居（村）民委员会、物业服务企业在本区域内发现城镇违法建筑的，应当及时向当地负有查处职责的机关报告并予以配合", "公安机关负责依法查处城镇违法建筑执法现场出现的有关违法犯罪行为"]⟩
theorem rule_6d3e15d1f6f2_15 (e : Evidence) :
    confirmed check_6d3e15d1f6f2_15 e = true ↔ e.sameCase = true ∧ e.common check_6d3e15d1f6f2_15.head = .yes ∧
      (∃ s ∈ check_6d3e15d1f6f2_15.items, matched check_6d3e15d1f6f2_15 e s = true) ∧
      (requiresAll check_6d3e15d1f6f2_15.mode = true → ∀ s ∈ check_6d3e15d1f6f2_15.items, accounted check_6d3e15d1f6f2_15 e s = true) :=
  confirmed_iff check_6d3e15d1f6f2_15 e
set_option maxRecDepth 4096 in
example : tests check_6d3e15d1f6f2_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第二十二条（节选）　本规定所称尚可采取改正措施消除对规划实施影响的城镇违法建筑，包括：（一）未取得建设工程规划许可证，但已取得城乡规划主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后符合审查文件要求的；（二）未按照建设工程规划许可证的内容进行建设，但是可以通过改建或者部分拆除达到与许可证要求一致的。
连续编号分项核对·列举事项的分项归属
-/
def check_6d3e15d1f6f2_22 : Rule :=
  ⟨"本规定所称尚可采取改正措施消除对规划实施影响的城镇违法建筑，包括：", .candidate, ["未取得建设工程规划许可证，但已取得城乡规划主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后符合审查文件要求的", "未按照建设工程规划许可证的内容进行建设，但是可以通过改建或者部分拆除达到与许可证要求一致的"]⟩
theorem rule_6d3e15d1f6f2_22 (e : Evidence) :
    confirmed check_6d3e15d1f6f2_22 e = true ↔ e.sameCase = true ∧ e.common check_6d3e15d1f6f2_22.head = .yes ∧
      (∃ s ∈ check_6d3e15d1f6f2_22.items, matched check_6d3e15d1f6f2_22 e s = true) ∧
      (requiresAll check_6d3e15d1f6f2_22.mode = true → ∀ s ∈ check_6d3e15d1f6f2_22.items, accounted check_6d3e15d1f6f2_22 e s = true) :=
  confirmed_iff check_6d3e15d1f6f2_22 e
set_option maxRecDepth 4096 in
example : tests check_6d3e15d1f6f2_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第三十条（节选）　气象主管机构所属台站参照以下标准发布台风预警信号：（一）24小时内可能或者已经受热带气旋影响，沿海或者陆地平均风力达6级以上，或者阵风8级以上并可能持续，发布台风蓝色预警信号；（二）24小时内可能或者已经受热带气旋影响，沿海或者陆地平均风力达8级以上，或者阵风10级以上并可能持续，发布台风黄色预警信号；（三）12小时内可能或者已经受热带气旋影响，沿海或者陆地平均风力达10级以上，或者阵风12级以上并可能持续，发布台风橙色预警信号；（四）6小时内可能或者已经受热带气旋影响，沿海或者陆地平均风力达12级以上，或者阵风达14级以上并可能持续，发布台风红色预警信号。
连续编号分项核对·列举事项的分项归属
-/
def check_8dff7c4621df_30 : Rule :=
  ⟨"气象主管机构所属台站参照以下标准发布台风预警信号：", .candidate, ["24小时内可能或者已经受热带气旋影响，沿海或者陆地平均风力达6级以上，或者阵风8级以上并可能持续，发布台风蓝色预警信号", "24小时内可能或者已经受热带气旋影响，沿海或者陆地平均风力达8级以上，或者阵风10级以上并可能持续，发布台风黄色预警信号", "12小时内可能或者已经受热带气旋影响，沿海或者陆地平均风力达10级以上，或者阵风12级以上并可能持续，发布台风橙色预警信号", "6小时内可能或者已经受热带气旋影响，沿海或者陆地平均风力达12级以上，或者阵风达14级以上并可能持续，发布台风红色预警信号"]⟩
theorem rule_8dff7c4621df_30 (e : Evidence) :
    confirmed check_8dff7c4621df_30 e = true ↔ e.sameCase = true ∧ e.common check_8dff7c4621df_30.head = .yes ∧
      (∃ s ∈ check_8dff7c4621df_30.items, matched check_8dff7c4621df_30 e s = true) ∧
      (requiresAll check_8dff7c4621df_30.mode = true → ∀ s ∈ check_8dff7c4621df_30.items, accounted check_8dff7c4621df_30 e s = true) :=
  confirmed_iff check_8dff7c4621df_30 e
set_option maxRecDepth 4096 in
example : tests check_8dff7c4621df_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第八条（节选）　市、县、自治县人民政府可以根据当地的实际情况，将下列农业生产用地划为永久基本农田，报省人民政府核准：（一）在水利水电工程管理保护范围以外、有良好水利灌溉条件的坡度二十五度以下的草本园地；（二）农业生产结构调整改为草本园地，规划期内可以还耕的耕地。
连续编号分项核对·列举事项的分项归属
-/
def check_64607af8c7d6_8 : Rule :=
  ⟨"市、县、自治县人民政府可以根据当地的实际情况，将下列农业生产用地划为永久基本农田，报省人民政府核准：", .candidate, ["在水利水电工程管理保护范围以外、有良好水利灌溉条件的坡度二十五度以下的草本园地", "农业生产结构调整改为草本园地，规划期内可以还耕的耕地"]⟩
theorem rule_64607af8c7d6_8 (e : Evidence) :
    confirmed check_64607af8c7d6_8 e = true ↔ e.sameCase = true ∧ e.common check_64607af8c7d6_8.head = .yes ∧
      (∃ s ∈ check_64607af8c7d6_8.items, matched check_64607af8c7d6_8 e s = true) ∧
      (requiresAll check_64607af8c7d6_8.mode = true → ∀ s ∈ check_64607af8c7d6_8.items, accounted check_64607af8c7d6_8 e s = true) :=
  confirmed_iff check_64607af8c7d6_8 e
set_option maxRecDepth 4096 in
example : tests check_64607af8c7d6_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第七条（节选）　下列区域为禁采区：（一）河道防洪工程、河道整治工程、水库枢纽、水文观测设施、涵闸以及取水、排水、水电站等工程及其附属设施安全保护范围；（二）水库大坝、河道堤防保护范围；（三）河道顶冲段、险工、险段、规划保留区；（四）桥梁、涵洞、码头、航道、电力电缆、通信电缆、过河管道、隧道等工程及其附属设施安全保护范围；（五）饮用水水源保护区、自然保护区、风景名胜区等划入生态保护红线的区域；（六）依法禁止采砂的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_b021d08ccdaf_7 : Rule :=
  ⟨"下列区域为禁采区：", .candidate, ["河道防洪工程、河道整治工程、水库枢纽、水文观测设施、涵闸以及取水、排水、水电站等工程及其附属设施安全保护范围", "水库大坝、河道堤防保护范围", "河道顶冲段、险工、险段、规划保留区", "桥梁、涵洞、码头、航道、电力电缆、通信电缆、过河管道、隧道等工程及其附属设施安全保护范围", "饮用水水源保护区、自然保护区、风景名胜区等划入生态保护红线的区域", "依法禁止采砂的其他区域"]⟩
theorem rule_b021d08ccdaf_7 (e : Evidence) :
    confirmed check_b021d08ccdaf_7 e = true ↔ e.sameCase = true ∧ e.common check_b021d08ccdaf_7.head = .yes ∧
      (∃ s ∈ check_b021d08ccdaf_7.items, matched check_b021d08ccdaf_7 e s = true) ∧
      (requiresAll check_b021d08ccdaf_7.mode = true → ∀ s ∈ check_b021d08ccdaf_7.items, accounted check_b021d08ccdaf_7 e s = true) :=
  confirmed_iff check_b021d08ccdaf_7 e
set_option maxRecDepth 4096 in
example : tests check_b021d08ccdaf_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第七条（节选）　下列事项当事人，因经济困难没有委托代理人的，可以申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）主张因发生劳动争议产生的民事权益；（五）请求环境污染、生态破坏损害赔偿；（六）主张因公共卫生、安全生产产生的民事权益；（七）请求工伤事故、交通事故、食品药品安全事故、医疗事故人身损害赔偿；（八）请求高危作业、产品质量损害赔偿；（九）主张因农村土地承包经营权及其流转中合法权益受到侵害产生的民事权益；（十）主张因农作物受到损坏产生的民事权益；（十一）请求征地、房屋拆迁补偿；（十二）请求认定公民无民事行为能力或者限制民事行为能力；（十三）请求给付赡养费、抚养费、扶养费；（十四）因对方重婚或者有配偶者与他人同居的受害方要求离婚；（十五）因继承权受到侵害请求确认或者赔偿；（十六）法律、法规、规章和省人民政府规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_0b01b1ab2899_7 : Rule :=
  ⟨"下列事项当事人，因经济困难没有委托代理人的，可以申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "主张因发生劳动争议产生的民事权益", "请求环境污染、生态破坏损害赔偿", "主张因公共卫生、安全生产产生的民事权益", "请求工伤事故、交通事故、食品药品安全事故、医疗事故人身损害赔偿", "请求高危作业、产品质量损害赔偿", "主张因农村土地承包经营权及其流转中合法权益受到侵害产生的民事权益", "主张因农作物受到损坏产生的民事权益", "请求征地、房屋拆迁补偿", "请求认定公民无民事行为能力或者限制民事行为能力", "请求给付赡养费、抚养费、扶养费", "因对方重婚或者有配偶者与他人同居的受害方要求离婚", "因继承权受到侵害请求确认或者赔偿", "法律、法规、规章和省人民政府规定的其他情形"]⟩
theorem rule_0b01b1ab2899_7 (e : Evidence) :
    confirmed check_0b01b1ab2899_7 e = true ↔ e.sameCase = true ∧ e.common check_0b01b1ab2899_7.head = .yes ∧
      (∃ s ∈ check_0b01b1ab2899_7.items, matched check_0b01b1ab2899_7 e s = true) ∧
      (requiresAll check_0b01b1ab2899_7.mode = true → ∀ s ∈ check_0b01b1ab2899_7.items, accounted check_0b01b1ab2899_7 e s = true) :=
  confirmed_iff check_0b01b1ab2899_7 e
set_option maxRecDepth 4096 in
example : tests check_0b01b1ab2899_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十六条（节选）　海上搜救机构接到险情报告时，应当尽可能了解下列情况：（一）险情发生的时间、地点、原因、现状、已采取的措施和救助需求；（二）遇险船舶、设施、航空器及其所有人、经营人的名称及联系方式；（三）遇险人员的数量、国籍及伤亡情况；（四）险情现场的风力、风向、流向、流速、潮汐、水温、浪高等气象、海况信息；（五）其他险情信息。
连续编号分项核对·列举事项的分项归属
-/
def check_40a5c8f5e54a_16 : Rule :=
  ⟨"海上搜救机构接到险情报告时，应当尽可能了解下列情况：", .candidate, ["险情发生的时间、地点、原因、现状、已采取的措施和救助需求", "遇险船舶、设施、航空器及其所有人、经营人的名称及联系方式", "遇险人员的数量、国籍及伤亡情况", "险情现场的风力、风向、流向、流速、潮汐、水温、浪高等气象、海况信息", "其他险情信息"]⟩
theorem rule_40a5c8f5e54a_16 (e : Evidence) :
    confirmed check_40a5c8f5e54a_16 e = true ↔ e.sameCase = true ∧ e.common check_40a5c8f5e54a_16.head = .yes ∧
      (∃ s ∈ check_40a5c8f5e54a_16.items, matched check_40a5c8f5e54a_16 e s = true) ∧
      (requiresAll check_40a5c8f5e54a_16.mode = true → ∀ s ∈ check_40a5c8f5e54a_16.items, accounted check_40a5c8f5e54a_16 e s = true) :=
  confirmed_iff check_40a5c8f5e54a_16 e
set_option maxRecDepth 4096 in
example : tests check_40a5c8f5e54a_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三十七条（节选）　参加搜救行动的人员受伤、致残或者死亡的，按照下列规定办理：（一）有用人单位且用人单位已参加工伤保险的，按照规定享受工伤保险待遇；用人单位未参加工伤保险的，由用人单位按照工伤保险的项目及标准支付费用；用人单位不支付的，从工伤保险基金中先行支付，先行支付的费用由用人单位予以偿还；（二）无用人单位的，由险情发生地的沿海市、县、自治县人民政府按照工伤保险的项目及标准支付费用；难以界定险情发生地的，由省人民政府按照工伤保险的项目及标准支付费用；（三）符合国家和本省见义勇为规定的，依法给予奖励；（四）符合烈士评定情形的，依法评定为烈士。
连续编号分项核对·列举事项的分项归属
-/
def check_40a5c8f5e54a_37 : Rule :=
  ⟨"参加搜救行动的人员受伤、致残或者死亡的，按照下列规定办理：", .candidate, ["有用人单位且用人单位已参加工伤保险的，按照规定享受工伤保险待遇；用人单位未参加工伤保险的，由用人单位按照工伤保险的项目及标准支付费用；用人单位不支付的，从工伤保险基金中先行支付，先行支付的费用由用人单位予以偿还", "无用人单位的，由险情发生地的沿海市、县、自治县人民政府按照工伤保险的项目及标准支付费用；难以界定险情发生地的，由省人民政府按照工伤保险的项目及标准支付费用", "符合国家和本省见义勇为规定的，依法给予奖励", "符合烈士评定情形的，依法评定为烈士"]⟩
theorem rule_40a5c8f5e54a_37 (e : Evidence) :
    confirmed check_40a5c8f5e54a_37 e = true ↔ e.sameCase = true ∧ e.common check_40a5c8f5e54a_37.head = .yes ∧
      (∃ s ∈ check_40a5c8f5e54a_37.items, matched check_40a5c8f5e54a_37 e s = true) ∧
      (requiresAll check_40a5c8f5e54a_37.mode = true → ∀ s ∈ check_40a5c8f5e54a_37.items, accounted check_40a5c8f5e54a_37 e s = true) :=
  confirmed_iff check_40a5c8f5e54a_37 e
set_option maxRecDepth 4096 in
example : tests check_40a5c8f5e54a_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第十七条（节选）　承担生态保护责任的下列单位和个人可以获得生态保护补偿：（一）市、县、自治县人民政府及其派出机关；（二）乡镇人民政府；（三）村（居）民委员会；（四）集体经济组织及成员；（五）其他应当获得生态保护补偿的单位和个人。
连续编号分项核对·列举事项的分项归属
-/
def check_edc8d98f497f_17 : Rule :=
  ⟨"承担生态保护责任的下列单位和个人可以获得生态保护补偿：", .candidate, ["市、县、自治县人民政府及其派出机关", "乡镇人民政府", "村（居）民委员会", "集体经济组织及成员", "其他应当获得生态保护补偿的单位和个人"]⟩
theorem rule_edc8d98f497f_17 (e : Evidence) :
    confirmed check_edc8d98f497f_17 e = true ↔ e.sameCase = true ∧ e.common check_edc8d98f497f_17.head = .yes ∧
      (∃ s ∈ check_edc8d98f497f_17.items, matched check_edc8d98f497f_17 e s = true) ∧
      (requiresAll check_edc8d98f497f_17.mode = true → ∀ s ∈ check_edc8d98f497f_17.items, accounted check_edc8d98f497f_17 e s = true) :=
  confirmed_iff check_edc8d98f497f_17 e
set_option maxRecDepth 4096 in
example : tests check_edc8d98f497f_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第三十三条（节选）　开采下列矿产资源由省人民政府自然资源主管部门审批登记，颁发采矿许可证，出让采矿权：（一）可供开采的矿产储量规模为小型及以上的矿产资源；（二）省人民政府规定由省人民政府自然资源主管部门审批登记的矿产资源；（三）国务院自然资源主管部门授权审批登记的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_06c0be1e6aae_33 : Rule :=
  ⟨"开采下列矿产资源由省人民政府自然资源主管部门审批登记，颁发采矿许可证，出让采矿权：", .candidate, ["可供开采的矿产储量规模为小型及以上的矿产资源", "省人民政府规定由省人民政府自然资源主管部门审批登记的矿产资源", "国务院自然资源主管部门授权审批登记的矿产资源"]⟩
theorem rule_06c0be1e6aae_33 (e : Evidence) :
    confirmed check_06c0be1e6aae_33 e = true ↔ e.sameCase = true ∧ e.common check_06c0be1e6aae_33.head = .yes ∧
      (∃ s ∈ check_06c0be1e6aae_33.items, matched check_06c0be1e6aae_33 e s = true) ∧
      (requiresAll check_06c0be1e6aae_33.mode = true → ∀ s ∈ check_06c0be1e6aae_33.items, accounted check_06c0be1e6aae_33 e s = true) :=
  confirmed_iff check_06c0be1e6aae_33 e
set_option maxRecDepth 4096 in
example : tests check_06c0be1e6aae_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第三十四条（节选）　开采下列矿产资源由市、县、自治县人民政府自然资源主管部门审批登记，颁发采矿许可证，出让采矿权，并报省人民政府自然资源主管部门备案：（一）用作普通建筑材料的砂（不含河砂）、石、土；（二）省人民政府规定由市、县、自治县人民政府自然资源主管部门审批登记的其他矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_06c0be1e6aae_34 : Rule :=
  ⟨"开采下列矿产资源由市、县、自治县人民政府自然资源主管部门审批登记，颁发采矿许可证，出让采矿权，并报省人民政府自然资源主管部门备案：", .candidate, ["用作普通建筑材料的砂（不含河砂）、石、土", "省人民政府规定由市、县、自治县人民政府自然资源主管部门审批登记的其他矿产资源"]⟩
theorem rule_06c0be1e6aae_34 (e : Evidence) :
    confirmed check_06c0be1e6aae_34 e = true ↔ e.sameCase = true ∧ e.common check_06c0be1e6aae_34.head = .yes ∧
      (∃ s ∈ check_06c0be1e6aae_34.items, matched check_06c0be1e6aae_34 e s = true) ∧
      (requiresAll check_06c0be1e6aae_34.mode = true → ∀ s ∈ check_06c0be1e6aae_34.items, accounted check_06c0be1e6aae_34 e s = true) :=
  confirmed_iff check_06c0be1e6aae_34 e
set_option maxRecDepth 4096 in
example : tests check_06c0be1e6aae_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第八条（节选）　其主要职责是：(一)贯彻执行有关社会治安综合治理的法律、法规和政策；(二)研究制定和组织落实本行政区域的社会治安综合治理措施；(三)协调、指导、督促和检查本行政区域各部门、各单位的社会治安综合治理工作；(四)总结和推广典型经验，表彰先进，推动后进；(五)提出对不履行本条例规定的职责，导致本地区、本部门、本单位社会治安混乱的负责人的政纪处分建议；(六)处理社会治安综合治理的其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_87004d71769d_8 : Rule :=
  ⟨"其主要职责是：", .role, ["贯彻执行有关社会治安综合治理的法律、法规和政策", "研究制定和组织落实本行政区域的社会治安综合治理措施", "协调、指导、督促和检查本行政区域各部门、各单位的社会治安综合治理工作", "总结和推广典型经验，表彰先进，推动后进", "提出对不履行本条例规定的职责，导致本地区、本部门、本单位社会治安混乱的负责人的政纪处分建议", "处理社会治安综合治理的其他事项"]⟩
theorem rule_87004d71769d_8 (e : Evidence) :
    confirmed check_87004d71769d_8 e = true ↔ e.sameCase = true ∧ e.common check_87004d71769d_8.head = .yes ∧
      (∃ s ∈ check_87004d71769d_8.items, matched check_87004d71769d_8 e s = true) ∧
      (requiresAll check_87004d71769d_8.mode = true → ∀ s ∈ check_87004d71769d_8.items, accounted check_87004d71769d_8 e s = true) :=
  confirmed_iff check_87004d71769d_8 e
set_option maxRecDepth 4096 in
example : tests check_87004d71769d_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十五条（节选）　司法行政机关主要职责：(一)做好在全体公民中开展法制宣传教育的组织工作；(二)加强人民调解和乡镇法律服务工作，化解民间纠纷，缓解社会矛盾；(三)加强对服刑、劳动教养人员的管理教育，提高改造教育质量，减少脱逃和重新犯罪；(四)加强公证、律师工作，保护公民、法人的合法权益，预防和减少纠纷。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_87004d71769d_15 : Rule :=
  ⟨"司法行政机关主要职责：", .role, ["做好在全体公民中开展法制宣传教育的组织工作", "加强人民调解和乡镇法律服务工作，化解民间纠纷，缓解社会矛盾", "加强对服刑、劳动教养人员的管理教育，提高改造教育质量，减少脱逃和重新犯罪", "加强公证、律师工作，保护公民、法人的合法权益，预防和减少纠纷"]⟩
theorem rule_87004d71769d_15 (e : Evidence) :
    confirmed check_87004d71769d_15 e = true ↔ e.sameCase = true ∧ e.common check_87004d71769d_15.head = .yes ∧
      (∃ s ∈ check_87004d71769d_15.items, matched check_87004d71769d_15 e s = true) ∧
      (requiresAll check_87004d71769d_15.mode = true → ∀ s ∈ check_87004d71769d_15.items, accounted check_87004d71769d_15 e s = true) :=
  confirmed_iff check_87004d71769d_15 e
set_option maxRecDepth 4096 in
example : tests check_87004d71769d_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018272b156915c6d
原文节选
第三条（节选）　尚未制定法律、行政法规或者地方性法规的，对违反行政管理秩序的行为，规章可以在下列限额内设定罚款的数额：（一）省人民政府制定的规章对违反行政管理秩序的行为设定罚款的限额为二十万元；（二）有规章制定权的市人民政府制定的规章对违反行政管理秩序的行为设定罚款的限额为十万元。
连续编号分项核对·列举事项的分项归属
-/
def check_22b3a6690805_3 : Rule :=
  ⟨"尚未制定法律、行政法规或者地方性法规的，对违反行政管理秩序的行为，规章可以在下列限额内设定罚款的数额：", .candidate, ["省人民政府制定的规章对违反行政管理秩序的行为设定罚款的限额为二十万元", "有规章制定权的市人民政府制定的规章对违反行政管理秩序的行为设定罚款的限额为十万元"]⟩
theorem rule_22b3a6690805_3 (e : Evidence) :
    confirmed check_22b3a6690805_3 e = true ↔ e.sameCase = true ∧ e.common check_22b3a6690805_3.head = .yes ∧
      (∃ s ∈ check_22b3a6690805_3.items, matched check_22b3a6690805_3 e s = true) ∧
      (requiresAll check_22b3a6690805_3.mode = true → ∀ s ∈ check_22b3a6690805_3.items, accounted check_22b3a6690805_3 e s = true) :=
  confirmed_iff check_22b3a6690805_3 e
set_option maxRecDepth 4096 in
example : tests check_22b3a6690805_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第四十一条（节选）　违反本条例，有下列行为之一的，处以三千元的罚款：（一）擅自转移、破坏已封存计量器具的；（二）擅自生产、销售已责令停止生产、销售的计量器具的。
连续编号分项核对·择一事由的触发
-/
def check_80853f44d315_41 : Rule :=
  ⟨"违反本条例，有下列行为之一的，处以三千元的罚款：", .reason, ["擅自转移、破坏已封存计量器具的", "擅自生产、销售已责令停止生产、销售的计量器具的"]⟩
theorem rule_80853f44d315_41 (e : Evidence) :
    confirmed check_80853f44d315_41 e = true ↔ e.sameCase = true ∧ e.common check_80853f44d315_41.head = .yes ∧
      (∃ s ∈ check_80853f44d315_41.items, matched check_80853f44d315_41 e s = true) ∧
      (requiresAll check_80853f44d315_41.mode = true → ∀ s ∈ check_80853f44d315_41.items, accounted check_80853f44d315_41 e s = true) :=
  confirmed_iff check_80853f44d315_41 e
set_option maxRecDepth 4096 in
example : tests check_80853f44d315_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第二十三条（节选）　用人单位与职工方可以就下列事项的全部或者部分进行平等协商：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）职业健康保障措施；（五）保险福利；（六）女职工、未成年工特殊保护；（七）职工培训；（八）劳动管理制度；（九）劳动定额；（十）经济性裁员；（十一）用人单位改制、兼并、解散、关闭、破产、停产、被吊销营业执照或生产经营发生重大变化时，职工的工资性收入、保险福利等权益的保障办法；（十二）集体合同的协商程序、协商资料的提供、集体合同的适用范围及有效期间；（十三）双方认为需要协商的与劳动关系有关的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_c4ae13643224_23 : Rule :=
  ⟨"用人单位与职工方可以就下列事项的全部或者部分进行平等协商：", .candidate, ["劳动报酬", "工作时间", "休息休假", "职业健康保障措施", "保险福利", "女职工、未成年工特殊保护", "职工培训", "劳动管理制度", "劳动定额", "经济性裁员", "用人单位改制、兼并、解散、关闭、破产、停产、被吊销营业执照或生产经营发生重大变化时，职工的工资性收入、保险福利等权益的保障办法", "集体合同的协商程序、协商资料的提供、集体合同的适用范围及有效期间", "双方认为需要协商的与劳动关系有关的其他事项"]⟩
theorem rule_c4ae13643224_23 (e : Evidence) :
    confirmed check_c4ae13643224_23 e = true ↔ e.sameCase = true ∧ e.common check_c4ae13643224_23.head = .yes ∧
      (∃ s ∈ check_c4ae13643224_23.items, matched check_c4ae13643224_23 e s = true) ∧
      (requiresAll check_c4ae13643224_23.mode = true → ∀ s ∈ check_c4ae13643224_23.items, accounted check_c4ae13643224_23 e s = true) :=
  confirmed_iff check_c4ae13643224_23 e
set_option maxRecDepth 4096 in
example : tests check_c4ae13643224_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第八条（节选）　中小学校应当履行以下预防中小学生溺水职责：（一）开展预防溺水知识教育和游泳技能、救生技能等培训，提升中小学生安全意识和救生能力；（二）加强中小学生到校与离校管理，出现未按时到校、上课期间请假外出、学校提早或者延迟放学等特殊情形时，及时与中小学生的父母或者其他监护人联系；（三）寒暑假、节假日、休息日等溺水风险较高时段，以及台风、强降雨、大风等自然灾害来临前，应当对中小学生及其父母或者其他监护人，进行预防溺水安全提示；（四）定期排查校内溺水安全隐患，设置预防溺水保护措施，加强校内和教育教学期间安全管理；（五）校内有游泳池的学校应当制定预防溺水工作预案，加强溺水应急演练工作，确保预防溺水措施、设备、人员到位；（六）加大校内广播、墙绘、板报等预防溺水宣传力度，利用班会、家长会等活动做好预防溺水安全教育、宣传工作；（七）教育引导中小学生之间互相提醒、监督，报告同伴的危险涉水意图或者行为。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_9eab14b58129_8 : Rule :=
  ⟨"中小学校应当履行以下预防中小学生溺水职责：", .role, ["开展预防溺水知识教育和游泳技能、救生技能等培训，提升中小学生安全意识和救生能力", "加强中小学生到校与离校管理，出现未按时到校、上课期间请假外出、学校提早或者延迟放学等特殊情形时，及时与中小学生的父母或者其他监护人联系", "寒暑假、节假日、休息日等溺水风险较高时段，以及台风、强降雨、大风等自然灾害来临前，应当对中小学生及其父母或者其他监护人，进行预防溺水安全提示", "定期排查校内溺水安全隐患，设置预防溺水保护措施，加强校内和教育教学期间安全管理", "校内有游泳池的学校应当制定预防溺水工作预案，加强溺水应急演练工作，确保预防溺水措施、设备、人员到位", "加大校内广播、墙绘、板报等预防溺水宣传力度，利用班会、家长会等活动做好预防溺水安全教育、宣传工作", "教育引导中小学生之间互相提醒、监督，报告同伴的危险涉水意图或者行为"]⟩
theorem rule_9eab14b58129_8 (e : Evidence) :
    confirmed check_9eab14b58129_8 e = true ↔ e.sameCase = true ∧ e.common check_9eab14b58129_8.head = .yes ∧
      (∃ s ∈ check_9eab14b58129_8.items, matched check_9eab14b58129_8 e s = true) ∧
      (requiresAll check_9eab14b58129_8.mode = true → ∀ s ∈ check_9eab14b58129_8.items, accounted check_9eab14b58129_8 e s = true) :=
  confirmed_iff check_9eab14b58129_8 e
set_option maxRecDepth 4096 in
example : tests check_9eab14b58129_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
