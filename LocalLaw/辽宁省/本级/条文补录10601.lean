import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十条（节选）　各专门委员会或者议案审查委员会对代表议案提出处理意见后，由主席团常务主席负责汇总议案处理意见并形成报告，提请主席团讨论决定。
所列节点之后的承办核对
-/
def check_a0b54798f6c9_10 : Rule :=
  ⟨"各专门委员会或者议案审查委员会对代表议案提出处理意见后", .later, "主席团常务主席负责汇总议案处理意见并形成报告，提请主席团讨论决定"⟩
theorem rule_a0b54798f6c9_10 (e : Evidence) :
    review check_a0b54798f6c9_10 e = .recorded ↔ e.scope check_a0b54798f6c9_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a0b54798f6c9_10 e = .yes ∧ e.office check_a0b54798f6c9_10.handling = .yes ∧
      e.action check_a0b54798f6c9_10.handling = .yes :=
  recorded_iff check_a0b54798f6c9_10 e
example : tests check_a0b54798f6c9_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第六十七条（节选）　人民政府、监察委员会、人民法院和人民检察院提出撤职案的，由其负责人在常务委员会会议上作关于撤职案的说明。
明示前提的承办核对
-/
def check_2f9819b82902_67 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院提出撤职案的", .ifCase, "其负责人在常务委员会会议上作关于撤职案的说明"⟩
theorem rule_2f9819b82902_67 (e : Evidence) :
    review check_2f9819b82902_67 e = .recorded ↔ e.scope check_2f9819b82902_67.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2f9819b82902_67 e = .yes ∧ e.office check_2f9819b82902_67.handling = .yes ∧
      e.action check_2f9819b82902_67.handling = .yes :=
  recorded_iff check_2f9819b82902_67 e
example : tests check_2f9819b82902_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第八条（节选）　省管和其他跨市的江河，除国家确定的重要江河外，其流域或者区域的综合规划，由省水行政主管部门会同有关部门和有关市人民政府编制，报省人民政府批准。
明列事项的承办核对
-/
def check_4f3523a4c652_8 : Rule :=
  ⟨"省管和其他跨市的江河，除国家确定的重要江河外，其流域或者区域的综合规划", .matter, "省水行政主管部门会同有关部门和有关市人民政府编制，报省人民政府批准"⟩
theorem rule_4f3523a4c652_8 (e : Evidence) :
    review check_4f3523a4c652_8 e = .recorded ↔ e.scope check_4f3523a4c652_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4f3523a4c652_8 e = .yes ∧ e.office check_4f3523a4c652_8.handling = .yes ∧
      e.action check_4f3523a4c652_8.handling = .yes :=
  recorded_iff check_4f3523a4c652_8 e
example : tests check_4f3523a4c652_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施资源税法授权事项的方案》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50
原文节选
第四条（节选）　符合本办法第二条规定的减免税情形的，由纳税人申报享受各项优惠政策，相关资料留存备查。
明示前提的承办核对
-/
def check_b2a3ffcb0c1a_4 : Rule :=
  ⟨"符合本办法第二条规定的减免税情形的", .ifCase, "纳税人申报享受各项优惠政策，相关资料留存备查"⟩
theorem rule_b2a3ffcb0c1a_4 (e : Evidence) :
    review check_b2a3ffcb0c1a_4 e = .recorded ↔ e.scope check_b2a3ffcb0c1a_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b2a3ffcb0c1a_4 e = .yes ∧ e.office check_b2a3ffcb0c1a_4.handling = .yes ∧
      e.action check_b2a3ffcb0c1a_4.handling = .yes :=
  recorded_iff check_b2a3ffcb0c1a_4 e
example : tests check_b2a3ffcb0c1a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第二十六条（节选）　工程在规定的保修期限内，因勘察设计、施工、监理、检测等原因造成质量问题的，由责任方承担质量责任，负担维修费用。
明示前提的承办核对
-/
def check_9b8b0c46fd08_26 : Rule :=
  ⟨"工程在规定的保修期限内，因勘察设计、施工、监理、检测等原因造成质量问题的", .ifCase, "责任方承担质量责任，负担维修费用"⟩
theorem rule_9b8b0c46fd08_26 (e : Evidence) :
    review check_9b8b0c46fd08_26 e = .recorded ↔ e.scope check_9b8b0c46fd08_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9b8b0c46fd08_26 e = .yes ∧ e.office check_9b8b0c46fd08_26.handling = .yes ∧
      e.action check_9b8b0c46fd08_26.handling = .yes :=
  recorded_iff check_9b8b0c46fd08_26 e
example : tests check_9b8b0c46fd08_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第三十九条（节选）　村民委员会成员因罢免、辞职、职务自行终止等原因出现缺额需要补充的，由村民会议或者村民代表会议依照本办法规定的选举程序在三十日内进行补选。
明示前提的承办核对
-/
def check_444f7ceef8f3_39 : Rule :=
  ⟨"村民委员会成员因罢免、辞职、职务自行终止等原因出现缺额需要补充的", .ifCase, "村民会议或者村民代表会议依照本办法规定的选举程序在三十日内进行补选"⟩
theorem rule_444f7ceef8f3_39 (e : Evidence) :
    review check_444f7ceef8f3_39 e = .recorded ↔ e.scope check_444f7ceef8f3_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_444f7ceef8f3_39 e = .yes ∧ e.office check_444f7ceef8f3_39.handling = .yes ∧
      e.action check_444f7ceef8f3_39.handling = .yes :=
  recorded_iff check_444f7ceef8f3_39 e
example : tests check_444f7ceef8f3_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第三十条（节选）　农村集体经济组织筹资筹劳建设的水利工程，由农村集体经济组织或者其委托的单位、个人负责运行维护。
明列事项的承办核对
-/
def check_9e757a629462_30 : Rule :=
  ⟨"农村集体经济组织筹资筹劳建设的水利工程", .matter, "农村集体经济组织或者其委托的单位、个人负责运行维护"⟩
theorem rule_9e757a629462_30 (e : Evidence) :
    review check_9e757a629462_30 e = .recorded ↔ e.scope check_9e757a629462_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e757a629462_30 e = .yes ∧ e.office check_9e757a629462_30.handling = .yes ∧
      e.action check_9e757a629462_30.handling = .yes :=
  recorded_iff check_9e757a629462_30 e
example : tests check_9e757a629462_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第九条（节选）　科协委员会闭会期间，由其选举产生的同级科协常务委员会领导工作。
所列场合的承办核对
-/
def check_a273af02f0cb_9 : Rule :=
  ⟨"科协委员会闭会期间", .atOccasion, "其选举产生的同级科协常务委员会领导工作"⟩
theorem rule_a273af02f0cb_9 (e : Evidence) :
    review check_a273af02f0cb_9 e = .recorded ↔ e.scope check_a273af02f0cb_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a273af02f0cb_9 e = .yes ∧ e.office check_a273af02f0cb_9.handling = .yes ∧
      e.action check_a273af02f0cb_9.handling = .yes :=
  recorded_iff check_a273af02f0cb_9 e
example : tests check_a273af02f0cb_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第三条（节选）　全国和地方各级人民代表大会的代表在任期内因故出缺，由原选区或者原选举单位补选。
明列事项的承办核对
-/
def check_9fd599223f74_3 : Rule :=
  ⟨"全国和地方各级人民代表大会的代表在任期内因故出缺", .matter, "原选区或者原选举单位补选"⟩
theorem rule_9fd599223f74_3 (e : Evidence) :
    review check_9fd599223f74_3 e = .recorded ↔ e.scope check_9fd599223f74_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9fd599223f74_3 e = .yes ∧ e.office check_9fd599223f74_3.handling = .yes ∧
      e.action check_9fd599223f74_3.handling = .yes :=
  recorded_iff check_9fd599223f74_3 e
example : tests check_9fd599223f74_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第二十条（节选）　补选结果，由补选代表工作的组织者在选举完成时予以宣布。
明列事项的承办核对
-/
def check_9fd599223f74_20 : Rule :=
  ⟨"补选结果", .matter, "补选代表工作的组织者在选举完成时予以宣布"⟩
theorem rule_9fd599223f74_20 (e : Evidence) :
    review check_9fd599223f74_20 e = .recorded ↔ e.scope check_9fd599223f74_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9fd599223f74_20 e = .yes ∧ e.office check_9fd599223f74_20.handling = .yes ∧
      e.action check_9fd599223f74_20.handling = .yes :=
  recorded_iff check_9fd599223f74_20 e
example : tests check_9fd599223f74_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第三十六条（节选）　对本省境内荒漠化土地的治理，由省人民政府参照本条例制定具体办法。
明列事项的承办核对
-/
def check_d260a09f575a_36 : Rule :=
  ⟨"对本省境内荒漠化土地的治理", .matter, "省人民政府参照本条例制定具体办法"⟩
theorem rule_d260a09f575a_36 (e : Evidence) :
    review check_d260a09f575a_36 e = .recorded ↔ e.scope check_d260a09f575a_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d260a09f575a_36 e = .yes ∧ e.office check_d260a09f575a_36.handling = .yes ∧
      e.action check_d260a09f575a_36.handling = .yes :=
  recorded_iff check_d260a09f575a_36 e
example : tests check_d260a09f575a_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第四条（节选）　国家重点风景名胜区，由省人民政府推荐，报国务院批准。
明列事项的承办核对
-/
def check_0fb4fa168b77_4 : Rule :=
  ⟨"国家重点风景名胜区", .matter, "省人民政府推荐，报国务院批准"⟩
theorem rule_0fb4fa168b77_4 (e : Evidence) :
    review check_0fb4fa168b77_4 e = .recorded ↔ e.scope check_0fb4fa168b77_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0fb4fa168b77_4 e = .yes ∧ e.office check_0fb4fa168b77_4.handling = .yes ∧
      e.action check_0fb4fa168b77_4.handling = .yes :=
  recorded_iff check_0fb4fa168b77_4 e
example : tests check_0fb4fa168b77_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
