import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十四条（节选）　市人民代表大会及其常务委员会监督计划执行的重点是：（一）主要发展、调控目标的实现情况；（二）重点建设项目及人民群众关心的重大事项完成情况；（三）科技、教育等社会事业的发展情况；（四）市人民代表大会批准国民经济和社会发展计划决议的落实情况。
列举事项的分项归属
-/
def check_aec289d514b4_14 : Rule :=
  ⟨"市人民代表大会及其常务委员会监督计划执行的重点是：", .candidate, ["主要发展、调控目标的实现情况", "重点建设项目及人民群众关心的重大事项完成情况", "科技、教育等社会事业的发展情况", "市人民代表大会批准国民经济和社会发展计划决议的落实情况"]⟩
theorem rule_aec289d514b4_14 (e : Evidence) :
    confirmed check_aec289d514b4_14 e = true ↔ e.sameCase = true ∧ e.common check_aec289d514b4_14.head = .yes ∧
      (∃ s ∈ check_aec289d514b4_14.items, matched check_aec289d514b4_14 e s = true) ∧
      (requiresAll check_aec289d514b4_14.mode = true → ∀ s ∈ check_aec289d514b4_14.items, accounted check_aec289d514b4_14 e s = true) :=
  confirmed_iff check_aec289d514b4_14 e
set_option maxRecDepth 4096 in
example : tests check_aec289d514b4_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第十七条（节选）　工会劳动法律监督员的职责：（一）接受工会劳动法律监督委员会的委派，对用人单位执行劳动法律、法规的情况进行调查；（二）对用人单位违反劳动法律、法规的情况向工会劳动法律监督委员会提出意见和建议；（三）对劳动者与用人单位之间发生的劳动争议，可以进行调解，职工向劳动争议仲裁机构申请仲裁或者向人民法院提起诉讼的，应当给予帮助；（四）对用人单位违反劳动法律、法规拒不改正的，向工会劳动法律监督委员会报告，并提出处理的建议；（五）宣传劳动法律、法规、规章和政策。
职责清单中适用项目的记录
-/
def check_fe5935cf430c_17 : Rule :=
  ⟨"工会劳动法律监督员的职责：", .role, ["接受工会劳动法律监督委员会的委派，对用人单位执行劳动法律、法规的情况进行调查", "对用人单位违反劳动法律、法规的情况向工会劳动法律监督委员会提出意见和建议", "对劳动者与用人单位之间发生的劳动争议，可以进行调解，职工向劳动争议仲裁机构申请仲裁或者向人民法院提起诉讼的，应当给予帮助", "对用人单位违反劳动法律、法规拒不改正的，向工会劳动法律监督委员会报告，并提出处理的建议", "宣传劳动法律、法规、规章和政策"]⟩
theorem rule_fe5935cf430c_17 (e : Evidence) :
    confirmed check_fe5935cf430c_17 e = true ↔ e.sameCase = true ∧ e.common check_fe5935cf430c_17.head = .yes ∧
      (∃ s ∈ check_fe5935cf430c_17.items, matched check_fe5935cf430c_17 e s = true) ∧
      (requiresAll check_fe5935cf430c_17.mode = true → ∀ s ∈ check_fe5935cf430c_17.items, accounted check_fe5935cf430c_17 e s = true) :=
  confirmed_iff check_fe5935cf430c_17 e
set_option maxRecDepth 4096 in
example : tests check_fe5935cf430c_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十三条（节选）　在维护公共秩序方面，重点治理以下不文明行为：（一）在公共场所大声喧哗、争吵谩骂；（二）遛犬不牵引；（三）在街道、广场、公园等公共场所开展娱乐、体育活动时，严重妨碍他人正常生活、学习和工作。
列举事项的分项归属
-/
def check_4d4d502c67ce_23 : Rule :=
  ⟨"在维护公共秩序方面，重点治理以下不文明行为：", .candidate, ["在公共场所大声喧哗、争吵谩骂", "遛犬不牵引", "在街道、广场、公园等公共场所开展娱乐、体育活动时，严重妨碍他人正常生活、学习和工作"]⟩
theorem rule_4d4d502c67ce_23 (e : Evidence) :
    confirmed check_4d4d502c67ce_23 e = true ↔ e.sameCase = true ∧ e.common check_4d4d502c67ce_23.head = .yes ∧
      (∃ s ∈ check_4d4d502c67ce_23.items, matched check_4d4d502c67ce_23 e s = true) ∧
      (requiresAll check_4d4d502c67ce_23.mode = true → ∀ s ∈ check_4d4d502c67ce_23.items, accounted check_4d4d502c67ce_23 e s = true) :=
  confirmed_iff check_4d4d502c67ce_23 e
set_option maxRecDepth 4096 in
example : tests check_4d4d502c67ce_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十四条（节选）　在维护道路交通秩序方面，重点治理以下不文明行为：（一）驾驶机动车随意变道、穿插、超车、使用灯光和鸣笛，不礼让通过斑马线的行人；（二）驾驶非机动车不按照交通信号指示通行，违反规定进入机动车道行驶；（三）行人不按照交通信号指示通行，违反规定横穿道路、翻越交通护栏。
列举事项的分项归属
-/
def check_4d4d502c67ce_24 : Rule :=
  ⟨"在维护道路交通秩序方面，重点治理以下不文明行为：", .candidate, ["驾驶机动车随意变道、穿插、超车、使用灯光和鸣笛，不礼让通过斑马线的行人", "驾驶非机动车不按照交通信号指示通行，违反规定进入机动车道行驶", "行人不按照交通信号指示通行，违反规定横穿道路、翻越交通护栏"]⟩
theorem rule_4d4d502c67ce_24 (e : Evidence) :
    confirmed check_4d4d502c67ce_24 e = true ↔ e.sameCase = true ∧ e.common check_4d4d502c67ce_24.head = .yes ∧
      (∃ s ∈ check_4d4d502c67ce_24.items, matched check_4d4d502c67ce_24 e s = true) ∧
      (requiresAll check_4d4d502c67ce_24.mode = true → ∀ s ∈ check_4d4d502c67ce_24.items, accounted check_4d4d502c67ce_24 e s = true) :=
  confirmed_iff check_4d4d502c67ce_24 e
set_option maxRecDepth 4096 in
example : tests check_4d4d502c67ce_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十五条（节选）　在维护社区管理秩序方面，重点治理以下不文明行为：（一）从建筑物、构筑物向外抛物；（二）违反规定在楼道等公共空间内堆放杂物；（三）违反规定进行房屋装饰装修，严重妨碍、影响他人生活、学习和工作。
列举事项的分项归属
-/
def check_4d4d502c67ce_25 : Rule :=
  ⟨"在维护社区管理秩序方面，重点治理以下不文明行为：", .candidate, ["从建筑物、构筑物向外抛物", "违反规定在楼道等公共空间内堆放杂物", "违反规定进行房屋装饰装修，严重妨碍、影响他人生活、学习和工作"]⟩
theorem rule_4d4d502c67ce_25 (e : Evidence) :
    confirmed check_4d4d502c67ce_25 e = true ↔ e.sameCase = true ∧ e.common check_4d4d502c67ce_25.head = .yes ∧
      (∃ s ∈ check_4d4d502c67ce_25.items, matched check_4d4d502c67ce_25 e s = true) ∧
      (requiresAll check_4d4d502c67ce_25.mode = true → ∀ s ∈ check_4d4d502c67ce_25.items, accounted check_4d4d502c67ce_25 e s = true) :=
  confirmed_iff check_4d4d502c67ce_25 e
set_option maxRecDepth 4096 in
example : tests check_4d4d502c67ce_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第二十八条（节选）　下列涉及本区域职工切身利益的事项可以进行区域性集体协商：（一）本区域的最低工资标准；（二）本区域工资的调整幅度；（三）本区域各工种、岗位的劳动安全和卫生标准；（四）本区域女职工的特殊保护；（五）其他需要进行区域性集体协商的事项。
列举事项的分项归属
-/
def check_eb56fef7b0da_28 : Rule :=
  ⟨"下列涉及本区域职工切身利益的事项可以进行区域性集体协商：", .candidate, ["本区域的最低工资标准", "本区域工资的调整幅度", "本区域各工种、岗位的劳动安全和卫生标准", "本区域女职工的特殊保护", "其他需要进行区域性集体协商的事项"]⟩
theorem rule_eb56fef7b0da_28 (e : Evidence) :
    confirmed check_eb56fef7b0da_28 e = true ↔ e.sameCase = true ∧ e.common check_eb56fef7b0da_28.head = .yes ∧
      (∃ s ∈ check_eb56fef7b0da_28.items, matched check_eb56fef7b0da_28 e s = true) ∧
      (requiresAll check_eb56fef7b0da_28.mode = true → ∀ s ∈ check_eb56fef7b0da_28.items, accounted check_eb56fef7b0da_28 e s = true) :=
  confirmed_iff check_eb56fef7b0da_28 e
set_option maxRecDepth 4096 in
example : tests check_eb56fef7b0da_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
