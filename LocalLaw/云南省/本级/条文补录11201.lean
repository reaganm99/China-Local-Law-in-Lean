import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十三条（节选）　代表议案应当由省人大有关专门委员会、常委会工作机构先进行审议和研究提出初步意见，再由议案审查委员会审议后，向大会主席团提出关于议案处理意见的报告。
前一环节结束后的事项时序
-/
def check_e9109e2158a0_13 : Rule :=
  ⟨"代表议案应当由省人大有关专门委员会、常委会工作机构先进行审议和研究提出初步意见，再由议案审查委员会审议后", .done, "，向大会主席团提出关于议案处理意见的报告"⟩
theorem rule_e9109e2158a0_13 (e : Evidence) :
    review check_e9109e2158a0_13 e = .inOrder ↔ e.scope check_e9109e2158a0_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e9109e2158a0_13.before = .yes ∧ requiredOutcome check_e9109e2158a0_13 e = .yes ∧
      e.secondRecorded check_e9109e2158a0_13.next = .yes ∧ ∃ i j, e.position check_e9109e2158a0_13.before = some i ∧
        e.position check_e9109e2158a0_13.next = some j ∧ i < j :=
  order_iff check_e9109e2158a0_13 e
example : tests check_e9109e2158a0_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四十三条（节选）　经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，由有关委员会作审议意见的报告并提供地方性法规草案建议修改稿，经分组会议审议后，由法制委员会提出审议结果的报告和地方性法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决。
前一环节结束后的事项时序
-/
def check_97c3cc85b930_43 : Rule :=
  ⟨"经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，由有关委员会作审议意见的报告并提供地方性法规草案建议修改稿，经分组会议审议后", .done, "，由法制委员会提出审议结果的报告和地方性法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决"⟩
theorem rule_97c3cc85b930_43 (e : Evidence) :
    review check_97c3cc85b930_43 e = .inOrder ↔ e.scope check_97c3cc85b930_43.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_97c3cc85b930_43.before = .yes ∧ requiredOutcome check_97c3cc85b930_43 e = .yes ∧
      e.secondRecorded check_97c3cc85b930_43.next = .yes ∧ ∃ i j, e.position check_97c3cc85b930_43.before = some i ∧
        e.position check_97c3cc85b930_43.next = some j ∧ i < j :=
  order_iff check_97c3cc85b930_43 e
example : tests check_97c3cc85b930_43 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第二十四条（节选）　农村居民个人的缴费标准，由省人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_60583ffdd8c4_24 : Rule :=
  ⟨"农村居民个人的缴费标准，由省人民政府批准后", .positive, "实施"⟩
theorem rule_60583ffdd8c4_24 (e : Evidence) :
    review check_60583ffdd8c4_24 e = .inOrder ↔ e.scope check_60583ffdd8c4_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_60583ffdd8c4_24.before = .yes ∧ requiredOutcome check_60583ffdd8c4_24 e = .yes ∧
      e.secondRecorded check_60583ffdd8c4_24.next = .yes ∧ ∃ i j, e.position check_60583ffdd8c4_24.before = some i ∧
        e.position check_60583ffdd8c4_24.next = some j ∧ i < j :=
  order_iff check_60583ffdd8c4_24 e
example : tests check_60583ffdd8c4_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十七条（节选）　补选结果，经本级代表资格审查委员会审查后，分别由县级人大常委会、乡级人大主席团确认并予公告，发给代表证，并报本级人民代表大会备案。
前一环节结束后的事项时序
-/
def check_dbd3652ddcc7_67 : Rule :=
  ⟨"补选结果，经本级代表资格审查委员会审查后", .done, "，分别由县级人大常委会、乡级人大主席团确认并予公告，发给代表证，并报本级人民代表大会备案"⟩
theorem rule_dbd3652ddcc7_67 (e : Evidence) :
    review check_dbd3652ddcc7_67 e = .inOrder ↔ e.scope check_dbd3652ddcc7_67.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_dbd3652ddcc7_67.before = .yes ∧ requiredOutcome check_dbd3652ddcc7_67 e = .yes ∧
      e.secondRecorded check_dbd3652ddcc7_67.next = .yes ∧ ∃ i j, e.position check_dbd3652ddcc7_67.before = some i ∧
        e.position check_dbd3652ddcc7_67.next = some j ∧ i < j :=
  order_iff check_dbd3652ddcc7_67 e
example : tests check_dbd3652ddcc7_67 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第三十四条（节选）　由学校实施的服务性收费、代收费项目及其项目的价格标准，应当经省财政、教育行政部门和价格主管部门审定并公布后，方可实施。
前一环节结束后的事项时序
-/
def check_e8176409a317_34 : Rule :=
  ⟨"由学校实施的服务性收费、代收费项目及其项目的价格标准，应当经省财政、教育行政部门和价格主管部门审定并公布后", .done, "，方可实施"⟩
theorem rule_e8176409a317_34 (e : Evidence) :
    review check_e8176409a317_34 e = .inOrder ↔ e.scope check_e8176409a317_34.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e8176409a317_34.before = .yes ∧ requiredOutcome check_e8176409a317_34 e = .yes ∧
      e.secondRecorded check_e8176409a317_34.next = .yes ∧ ∃ i j, e.position check_e8176409a317_34.before = some i ∧
        e.position check_e8176409a317_34.next = some j ∧ i < j :=
  order_iff check_e8176409a317_34 e
example : tests check_e8176409a317_34 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第十六条（节选）　竣工验收合格后，方可交付使用。
经准许或通过后的事项时序
-/
def check_4b13c7f8c6f2_16 : Rule :=
  ⟨"竣工验收合格后", .positive, "，方可交付使用"⟩
theorem rule_4b13c7f8c6f2_16 (e : Evidence) :
    review check_4b13c7f8c6f2_16 e = .inOrder ↔ e.scope check_4b13c7f8c6f2_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4b13c7f8c6f2_16.before = .yes ∧ requiredOutcome check_4b13c7f8c6f2_16 e = .yes ∧
      e.secondRecorded check_4b13c7f8c6f2_16.next = .yes ∧ ∃ i j, e.position check_4b13c7f8c6f2_16.before = some i ∧
        e.position check_4b13c7f8c6f2_16.next = some j ∧ i < j :=
  order_iff check_4b13c7f8c6f2_16 e
example : tests check_4b13c7f8c6f2_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十三条（节选）　技术合同成立后，技术出让方可以持技术合同书到当地技术合同登记机构进行认定登记。
前一环节结束后的事项时序
-/
def check_082ac1a05497_23 : Rule :=
  ⟨"技术合同成立后", .done, "，技术出让方可以持技术合同书到当地技术合同登记机构进行认定登记"⟩
theorem rule_082ac1a05497_23 (e : Evidence) :
    review check_082ac1a05497_23 e = .inOrder ↔ e.scope check_082ac1a05497_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_082ac1a05497_23.before = .yes ∧ requiredOutcome check_082ac1a05497_23 e = .yes ∧
      e.secondRecorded check_082ac1a05497_23.next = .yes ∧ ∃ i j, e.position check_082ac1a05497_23.before = some i ∧
        e.position check_082ac1a05497_23.next = some j ∧ i < j :=
  order_iff check_082ac1a05497_23 e
example : tests check_082ac1a05497_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第九条（节选）　（二）拟定水库保护区的保护开发利用规划、综合整治方案及保护管理配套办法，报昭通市人民政府批准后，负责监督实施。
经准许或通过后的事项时序
-/
def check_bd7f344690f6_9 : Rule :=
  ⟨"（二）拟定水库保护区的保护开发利用规划、综合整治方案及保护管理配套办法，报昭通市人民政府批准后", .positive, "，负责监督实施"⟩
theorem rule_bd7f344690f6_9 (e : Evidence) :
    review check_bd7f344690f6_9 e = .inOrder ↔ e.scope check_bd7f344690f6_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_bd7f344690f6_9.before = .yes ∧ requiredOutcome check_bd7f344690f6_9 e = .yes ∧
      e.secondRecorded check_bd7f344690f6_9.next = .yes ∧ ∃ i j, e.position check_bd7f344690f6_9.before = some i ∧
        e.position check_bd7f344690f6_9.next = some j ∧ i < j :=
  order_iff check_bd7f344690f6_9 e
example : tests check_bd7f344690f6_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第十六条（节选）　村民选举委员会对被提名的候选人进行资格审查后，按照主任、副主任正式候选人人数分别比应选人数多1人、委员正式候选人人数比应选人数多1至2人的数额，以提名得票多少的顺序确定正式候选人。
前一环节结束后的事项时序
-/
def check_b17795a7fa49_16 : Rule :=
  ⟨"村民选举委员会对被提名的候选人进行资格审查后", .done, "，按照主任、副主任正式候选人人数分别比应选人数多1人、委员正式候选人人数比应选人数多1至2人的数额，以提名得票多少的顺序确定正式候选人"⟩
theorem rule_b17795a7fa49_16 (e : Evidence) :
    review check_b17795a7fa49_16 e = .inOrder ↔ e.scope check_b17795a7fa49_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b17795a7fa49_16.before = .yes ∧ requiredOutcome check_b17795a7fa49_16 e = .yes ∧
      e.secondRecorded check_b17795a7fa49_16.next = .yes ∧ ∃ i j, e.position check_b17795a7fa49_16.before = some i ∧
        e.position check_b17795a7fa49_16.next = some j ∧ i < j :=
  order_iff check_b17795a7fa49_16 e
example : tests check_b17795a7fa49_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第七条（节选）　需要出口本省珍贵树种及其制品的，应当经出口者所在地的地州市林业行政主管部门审查，报省林业行政主管部门审核同意后，按有关规定办理出口手续。
经准许或通过后的事项时序
-/
def check_6f346e22ed29_7 : Rule :=
  ⟨"需要出口本省珍贵树种及其制品的，应当经出口者所在地的地州市林业行政主管部门审查，报省林业行政主管部门审核同意后", .positive, "，按有关规定办理出口手续"⟩
theorem rule_6f346e22ed29_7 (e : Evidence) :
    review check_6f346e22ed29_7 e = .inOrder ↔ e.scope check_6f346e22ed29_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6f346e22ed29_7.before = .yes ∧ requiredOutcome check_6f346e22ed29_7 e = .yes ∧
      e.secondRecorded check_6f346e22ed29_7.next = .yes ∧ ∃ i j, e.position check_6f346e22ed29_7.before = some i ∧
        e.position check_6f346e22ed29_7.next = some j ∧ i < j :=
  order_iff check_6f346e22ed29_7 e
example : tests check_6f346e22ed29_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第十二条（节选）　外国人申请在本省境内对珍贵树种进行野外考察的，应当经省林业行政主管部门审核后，按照有关审批权限批准。
前一环节结束后的事项时序
-/
def check_6f346e22ed29_12 : Rule :=
  ⟨"外国人申请在本省境内对珍贵树种进行野外考察的，应当经省林业行政主管部门审核后", .done, "，按照有关审批权限批准"⟩
theorem rule_6f346e22ed29_12 (e : Evidence) :
    review check_6f346e22ed29_12 e = .inOrder ↔ e.scope check_6f346e22ed29_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6f346e22ed29_12.before = .yes ∧ requiredOutcome check_6f346e22ed29_12 e = .yes ∧
      e.secondRecorded check_6f346e22ed29_12.next = .yes ∧ ∃ i j, e.position check_6f346e22ed29_12.before = some i ∧
        e.position check_6f346e22ed29_12.next = some j ∧ i < j :=
  order_iff check_6f346e22ed29_12 e
example : tests check_6f346e22ed29_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第十条（节选）　补选的代表经代表资格审查委员会审查后，报本级人民代表大会常务委员会确认并予以公告。
前一环节结束后的事项时序
-/
def check_e154f41831cd_10 : Rule :=
  ⟨"补选的代表经代表资格审查委员会审查后", .done, "，报本级人民代表大会常务委员会确认并予以公告"⟩
theorem rule_e154f41831cd_10 (e : Evidence) :
    review check_e154f41831cd_10 e = .inOrder ↔ e.scope check_e154f41831cd_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e154f41831cd_10.before = .yes ∧ requiredOutcome check_e154f41831cd_10 e = .yes ∧
      e.secondRecorded check_e154f41831cd_10.next = .yes ∧ ∃ i j, e.position check_e154f41831cd_10.before = some i ∧
        e.position check_e154f41831cd_10.next = some j ∧ i < j :=
  order_iff check_e154f41831cd_10 e
example : tests check_e154f41831cd_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第十一条（节选）　入湖河道所在地州（市）人民政府应当综合考虑入湖河道对湖泊水量、水质、生态环境的影响，科学论证确定入湖河道名录，报省人民政府水行政主管部门商有关部门审核后，由州（市）人民政府向社会公布。
前一环节结束后的事项时序
-/
def check_4579c6346962_11 : Rule :=
  ⟨"入湖河道所在地州（市）人民政府应当综合考虑入湖河道对湖泊水量、水质、生态环境的影响，科学论证确定入湖河道名录，报省人民政府水行政主管部门商有关部门审核后", .done, "，由州（市）人民政府向社会公布"⟩
theorem rule_4579c6346962_11 (e : Evidence) :
    review check_4579c6346962_11 e = .inOrder ↔ e.scope check_4579c6346962_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4579c6346962_11.before = .yes ∧ requiredOutcome check_4579c6346962_11 e = .yes ∧
      e.secondRecorded check_4579c6346962_11.next = .yes ∧ ∃ i j, e.position check_4579c6346962_11.before = some i ∧
        e.position check_4579c6346962_11.next = some j ∧ i < j :=
  order_iff check_4579c6346962_11 e
example : tests check_4579c6346962_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第五条（节选）　城市防洪规划，由城市人民政府组织水行政主管部门、建设行政主管部门和其他有关部门依据流域、区域防洪规划编制，按照省人民政府的规定，报经批准后纳入城市总体规划。
经准许或通过后的事项时序
-/
def check_2ad8874db37a_5 : Rule :=
  ⟨"城市防洪规划，由城市人民政府组织水行政主管部门、建设行政主管部门和其他有关部门依据流域、区域防洪规划编制，按照省人民政府的规定，报经批准后", .positive, "纳入城市总体规划"⟩
theorem rule_2ad8874db37a_5 (e : Evidence) :
    review check_2ad8874db37a_5 e = .inOrder ↔ e.scope check_2ad8874db37a_5.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2ad8874db37a_5.before = .yes ∧ requiredOutcome check_2ad8874db37a_5 e = .yes ∧
      e.secondRecorded check_2ad8874db37a_5.next = .yes ∧ ∃ i j, e.position check_2ad8874db37a_5.before = some i ∧
        e.position check_2ad8874db37a_5.next = some j ∧ i < j :=
  order_iff check_2ad8874db37a_5 e
example : tests check_2ad8874db37a_5 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
