import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第三十一条（节选）　地方铁路建设工程的质量监督管理，由省交通运输主管部门确定的交通建设工程监督机构根据职责负责，程序和标准按照国家和省有关规定执行。
明列事项的承办核对
-/
def check_9b3bd28c1598_31 : Rule :=
  ⟨"地方铁路建设工程的质量监督管理", .matter, "省交通运输主管部门确定的交通建设工程监督机构根据职责负责，程序和标准按照国家和省有关规定执行"⟩
theorem rule_9b3bd28c1598_31 (e : Evidence) :
    review check_9b3bd28c1598_31 e = .recorded ↔ e.scope check_9b3bd28c1598_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9b3bd28c1598_31 e = .yes ∧ e.office check_9b3bd28c1598_31.handling = .yes ∧
      e.action check_9b3bd28c1598_31.handling = .yes :=
  recorded_iff check_9b3bd28c1598_31 e
example : tests check_9b3bd28c1598_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十四条（节选）　向省人民代表大会常务委员会提出属于省人民代表大会常务委员会职权范围内与本委员会有关的议案，由主任会议决定提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再提请常务委员会会议审议。
明列事项的承办核对
-/
def check_e2fabd448f96_14 : Rule :=
  ⟨"向省人民代表大会常务委员会提出属于省人民代表大会常务委员会职权范围内与本委员会有关的议案", .matter, "主任会议决定提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再提请常务委员会会议审议"⟩
theorem rule_e2fabd448f96_14 (e : Evidence) :
    review check_e2fabd448f96_14 e = .recorded ↔ e.scope check_e2fabd448f96_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e2fabd448f96_14 e = .yes ∧ e.office check_e2fabd448f96_14.handling = .yes ∧
      e.action check_e2fabd448f96_14.handling = .yes :=
  recorded_iff check_e2fabd448f96_14 e
example : tests check_e2fabd448f96_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第二十五条（节选）　代表建议、批评和意见的办理情况，由省人民政府、省高级人民法院、省人民检察院和省人民代表大会常务委员会代表工作机构每年向省人民代表大会常务委员会报告，并予以公开。
明列事项的承办核对
-/
def check_dc69ed600c13_25 : Rule :=
  ⟨"代表建议、批评和意见的办理情况", .matter, "省人民政府、省高级人民法院、省人民检察院和省人民代表大会常务委员会代表工作机构每年向省人民代表大会常务委员会报告，并予以公开"⟩
theorem rule_dc69ed600c13_25 (e : Evidence) :
    review check_dc69ed600c13_25 e = .recorded ↔ e.scope check_dc69ed600c13_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dc69ed600c13_25 e = .yes ∧ e.office check_dc69ed600c13_25.handling = .yes ∧
      e.action check_dc69ed600c13_25.handling = .yes :=
  recorded_iff check_dc69ed600c13_25 e
example : tests check_dc69ed600c13_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第十六条（节选）　代表小组和专业组的活动，由各组召集人负责组织。
明列事项的承办核对
-/
def check_9923312a773f_16 : Rule :=
  ⟨"代表小组和专业组的活动", .matter, "各组召集人负责组织"⟩
theorem rule_9923312a773f_16 (e : Evidence) :
    review check_9923312a773f_16 e = .recorded ↔ e.scope check_9923312a773f_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9923312a773f_16 e = .yes ∧ e.office check_9923312a773f_16.handling = .yes ∧
      e.action check_9923312a773f_16.handling = .yes :=
  recorded_iff check_9923312a773f_16 e
example : tests check_9923312a773f_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第六十三条（节选）　省人民代表大会会议期间，代表在代表团全体会议、代表小组会议和专题审议会议上的发言，由秘书处整理成简报印发代表。
明列事项的承办核对
-/
def check_294b2a91c307_63 : Rule :=
  ⟨"省人民代表大会会议期间，代表在代表团全体会议、代表小组会议和专题审议会议上的发言", .matter, "秘书处整理成简报印发代表"⟩
theorem rule_294b2a91c307_63 (e : Evidence) :
    review check_294b2a91c307_63 e = .recorded ↔ e.scope check_294b2a91c307_63.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_294b2a91c307_63 e = .yes ∧ e.office check_294b2a91c307_63.handling = .yes ∧
      e.action check_294b2a91c307_63.handling = .yes :=
  recorded_iff check_294b2a91c307_63 e
example : tests check_294b2a91c307_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第十三条（节选）　专业性、行业性人民调解委员会委员，由县（市、区）人民调解委员会或者社会团体、其他组织推选的人员担任。
明列事项的承办核对
-/
def check_1ea037ef26d3_13 : Rule :=
  ⟨"专业性、行业性人民调解委员会委员", .matter, "县（市、区）人民调解委员会或者社会团体、其他组织推选的人员担任"⟩
theorem rule_1ea037ef26d3_13 (e : Evidence) :
    review check_1ea037ef26d3_13 e = .recorded ↔ e.scope check_1ea037ef26d3_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1ea037ef26d3_13 e = .yes ∧ e.office check_1ea037ef26d3_13.handling = .yes ∧
      e.action check_1ea037ef26d3_13.handling = .yes :=
  recorded_iff check_1ea037ef26d3_13 e
example : tests check_1ea037ef26d3_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第五条（节选）　县道、乡道的监督管理，由县（市、区）交通运输主管部门负责。
明列事项的承办核对
-/
def check_e1ae4f51926f_5 : Rule :=
  ⟨"县道、乡道的监督管理", .matter, "县（市、区）交通运输主管部门负责"⟩
theorem rule_e1ae4f51926f_5 (e : Evidence) :
    review check_e1ae4f51926f_5 e = .recorded ↔ e.scope check_e1ae4f51926f_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e1ae4f51926f_5 e = .yes ∧ e.office check_e1ae4f51926f_5.handling = .yes ∧
      e.action check_e1ae4f51926f_5.handling = .yes :=
  recorded_iff check_e1ae4f51926f_5 e
example : tests check_e1ae4f51926f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第十一条（节选）　在人民代表大会闭会期间，省长、市长、县长、区长和监察委员会主任、人民法院院长、人民检察院检察长因故不能担任职务或者缺位时，根据主任会议的提名，由人大常委会分别从本级人民政府、监察委员会、人民法院、人民检察院的副职领导人中决定一人代理省长、市长、县长、区长和监察委员会主任、人民法院院长、人民检察院检察长的职务。
明列事项的承办核对
-/
def check_b945cfbd49e3_11 : Rule :=
  ⟨"在人民代表大会闭会期间，省长、市长、县长、区长和监察委员会主任、人民法院院长、人民检察院检察长因故不能担任职务或者缺位时，根据主任会议的提名", .matter, "人大常委会分别从本级人民政府、监察委员会、人民法院、人民检察院的副职领导人中决定一人代理省长、市长、县长、区长和监察委员会主任、人民法院院长、人民检察院检察长的职务"⟩
theorem rule_b945cfbd49e3_11 (e : Evidence) :
    review check_b945cfbd49e3_11 e = .recorded ↔ e.scope check_b945cfbd49e3_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b945cfbd49e3_11 e = .yes ∧ e.office check_b945cfbd49e3_11.handling = .yes ∧
      e.action check_b945cfbd49e3_11.handling = .yes :=
  recorded_iff check_b945cfbd49e3_11 e
example : tests check_b945cfbd49e3_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第十二条（节选）　两个以上的制定机关联合制定的规范性文件，由牵头制定机关负责报送备案。
明列事项的承办核对
-/
def check_9e5d8d8cfb92_12 : Rule :=
  ⟨"两个以上的制定机关联合制定的规范性文件", .matter, "牵头制定机关负责报送备案"⟩
theorem rule_9e5d8d8cfb92_12 (e : Evidence) :
    review check_9e5d8d8cfb92_12 e = .recorded ↔ e.scope check_9e5d8d8cfb92_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e5d8d8cfb92_12 e = .yes ∧ e.office check_9e5d8d8cfb92_12.handling = .yes ∧
      e.action check_9e5d8d8cfb92_12.handling = .yes :=
  recorded_iff check_9e5d8d8cfb92_12 e
example : tests check_9e5d8d8cfb92_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十二条（节选）　对备案登记的规范性文件，由相关委员会、备案审查工作机构进行主动审查。
明列事项的承办核对
-/
def check_9e5d8d8cfb92_22 : Rule :=
  ⟨"对备案登记的规范性文件", .matter, "相关委员会、备案审查工作机构进行主动审查"⟩
theorem rule_9e5d8d8cfb92_22 (e : Evidence) :
    review check_9e5d8d8cfb92_22 e = .recorded ↔ e.scope check_9e5d8d8cfb92_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e5d8d8cfb92_22 e = .yes ∧ e.office check_9e5d8d8cfb92_22.handling = .yes ∧
      e.action check_9e5d8d8cfb92_22.handling = .yes :=
  recorded_iff check_9e5d8d8cfb92_22 e
example : tests check_9e5d8d8cfb92_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三十三条（节选）　经初步审查研究，发现规范性文件可能存在本条例第二十八条规定情形的，由备案审查工作机构会同相关委员会进行研究论证。
明示前提的承办核对
-/
def check_9e5d8d8cfb92_33 : Rule :=
  ⟨"经初步审查研究，发现规范性文件可能存在本条例第二十八条规定情形的", .ifCase, "备案审查工作机构会同相关委员会进行研究论证"⟩
theorem rule_9e5d8d8cfb92_33 (e : Evidence) :
    review check_9e5d8d8cfb92_33 e = .recorded ↔ e.scope check_9e5d8d8cfb92_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e5d8d8cfb92_33 e = .yes ∧ e.office check_9e5d8d8cfb92_33.handling = .yes ∧
      e.action check_9e5d8d8cfb92_33.handling = .yes :=
  recorded_iff check_9e5d8d8cfb92_33 e
example : tests check_9e5d8d8cfb92_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三十五条（节选）　在审查研究过程中发现重大问题，或者备案审查工作机构与相关委员会发生较大意见分歧的，由备案审查工作机构向人民代表大会常务委员会主任会议报告。
明示前提的承办核对
-/
def check_9e5d8d8cfb92_35 : Rule :=
  ⟨"在审查研究过程中发现重大问题，或者备案审查工作机构与相关委员会发生较大意见分歧的", .ifCase, "备案审查工作机构向人民代表大会常务委员会主任会议报告"⟩
theorem rule_9e5d8d8cfb92_35 (e : Evidence) :
    review check_9e5d8d8cfb92_35 e = .recorded ↔ e.scope check_9e5d8d8cfb92_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e5d8d8cfb92_35 e = .yes ∧ e.office check_9e5d8d8cfb92_35.handling = .yes ∧
      e.action check_9e5d8d8cfb92_35.handling = .yes :=
  recorded_iff check_9e5d8d8cfb92_35 e
example : tests check_9e5d8d8cfb92_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第十八条（节选）　地方各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_85a0262c198f_18 : Rule :=
  ⟨"地方各级人民代表大会代表名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_85a0262c198f_18 (e : Evidence) :
    review check_85a0262c198f_18 e = .recorded ↔ e.scope check_85a0262c198f_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_85a0262c198f_18 e = .yes ∧ e.office check_85a0262c198f_18.handling = .yes ∧
      e.action check_85a0262c198f_18.handling = .yes :=
  recorded_iff check_85a0262c198f_18 e
example : tests check_85a0262c198f_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第三十条（节选）　（二）农村居住地区，由村民委员会负责。
明列事项的承办核对
-/
def check_b3896a6eb331_30 : Rule :=
  ⟨"（二）农村居住地区", .matter, "村民委员会负责"⟩
theorem rule_b3896a6eb331_30 (e : Evidence) :
    review check_b3896a6eb331_30 e = .recorded ↔ e.scope check_b3896a6eb331_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b3896a6eb331_30 e = .yes ∧ e.office check_b3896a6eb331_30.handling = .yes ∧
      e.action check_b3896a6eb331_30.handling = .yes :=
  recorded_iff check_b3896a6eb331_30 e
example : tests check_b3896a6eb331_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第十三条（节选）　城镇开发边界内的详细规划，由设区的市、县（市）自然资源主管部门组织编制，报本级人民政府批准。
明列事项的承办核对
-/
def check_9ab3ca9b6267_13 : Rule :=
  ⟨"城镇开发边界内的详细规划", .matter, "设区的市、县（市）自然资源主管部门组织编制，报本级人民政府批准"⟩
theorem rule_9ab3ca9b6267_13 (e : Evidence) :
    review check_9ab3ca9b6267_13 e = .recorded ↔ e.scope check_9ab3ca9b6267_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9ab3ca9b6267_13 e = .yes ∧ e.office check_9ab3ca9b6267_13.handling = .yes ∧
      e.action check_9ab3ca9b6267_13.handling = .yes :=
  recorded_iff check_9ab3ca9b6267_13 e
example : tests check_9ab3ca9b6267_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十四条（节选）　县级以上的地方各级人民代表大会代表建议、批评和意见的办理情况，由常务委员会代表工作机构或者有关机关、组织向本级人民代表大会常务委员会报告，并印发下一次人民代表大会会议。
明列事项的承办核对
-/
def check_082aca1a2496_44 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表建议、批评和意见的办理情况", .matter, "常务委员会代表工作机构或者有关机关、组织向本级人民代表大会常务委员会报告，并印发下一次人民代表大会会议"⟩
theorem rule_082aca1a2496_44 (e : Evidence) :
    review check_082aca1a2496_44 e = .recorded ↔ e.scope check_082aca1a2496_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_082aca1a2496_44 e = .yes ∧ e.office check_082aca1a2496_44.handling = .yes ∧
      e.action check_082aca1a2496_44.handling = .yes :=
  recorded_iff check_082aca1a2496_44 e
example : tests check_082aca1a2496_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十八条（节选）　在办理终结手续时，对已参加基本养老保险的归侨、侨眷职工，由社会保险经办机构一次性支付基本养老保险个人账户储存额，同时终止养老保险关系。
明列事项的承办核对
-/
def check_1b8f62231854_18 : Rule :=
  ⟨"在办理终结手续时，对已参加基本养老保险的归侨、侨眷职工", .matter, "社会保险经办机构一次性支付基本养老保险个人账户储存额，同时终止养老保险关系"⟩
theorem rule_1b8f62231854_18 (e : Evidence) :
    review check_1b8f62231854_18 e = .recorded ↔ e.scope check_1b8f62231854_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1b8f62231854_18 e = .yes ∧ e.office check_1b8f62231854_18.handling = .yes ∧
      e.action check_1b8f62231854_18.handling = .yes :=
  recorded_iff check_1b8f62231854_18 e
example : tests check_1b8f62231854_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第二十二条（节选）　村民委员会的成员，由村民选举委员会召开选民大会进行差额选举产生。
明列事项的承办核对
-/
def check_64d5cea611c1_22 : Rule :=
  ⟨"村民委员会的成员", .matter, "村民选举委员会召开选民大会进行差额选举产生"⟩
theorem rule_64d5cea611c1_22 (e : Evidence) :
    review check_64d5cea611c1_22 e = .recorded ↔ e.scope check_64d5cea611c1_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_64d5cea611c1_22 e = .yes ∧ e.office check_64d5cea611c1_22.handling = .yes ∧
      e.action check_64d5cea611c1_22.handling = .yes :=
  recorded_iff check_64d5cea611c1_22 e
example : tests check_64d5cea611c1_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第六十二条（节选）　法律、法规和本条例规定的有关航道行政、港口行政、水路运输、地方海事行政、工程质量监督管理等涉及的行政许可及其监督管理，由交通运输主管部门实施。
明列事项的承办核对
-/
def check_cea0c0e1bcaa_62 : Rule :=
  ⟨"法律、法规和本条例规定的有关航道行政、港口行政、水路运输、地方海事行政、工程质量监督管理等涉及的行政许可及其监督管理", .matter, "交通运输主管部门实施"⟩
theorem rule_cea0c0e1bcaa_62 (e : Evidence) :
    review check_cea0c0e1bcaa_62 e = .recorded ↔ e.scope check_cea0c0e1bcaa_62.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cea0c0e1bcaa_62 e = .yes ∧ e.office check_cea0c0e1bcaa_62.handling = .yes ∧
      e.action check_cea0c0e1bcaa_62.handling = .yes :=
  recorded_iff check_cea0c0e1bcaa_62 e
example : tests check_cea0c0e1bcaa_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第九条（节选）　海洋功能区划按照国家规定定期进行修改的，由原编制机关会同本级人民政府有关部门提出修改方案，并按照本条例第八条规定的程序报原批准机关批准。
明示前提的承办核对
-/
def check_4a1e892b9c1c_9 : Rule :=
  ⟨"海洋功能区划按照国家规定定期进行修改的", .ifCase, "原编制机关会同本级人民政府有关部门提出修改方案，并按照本条例第八条规定的程序报原批准机关批准"⟩
theorem rule_4a1e892b9c1c_9 (e : Evidence) :
    review check_4a1e892b9c1c_9 e = .recorded ↔ e.scope check_4a1e892b9c1c_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4a1e892b9c1c_9 e = .yes ∧ e.office check_4a1e892b9c1c_9.handling = .yes ∧
      e.action check_4a1e892b9c1c_9.handling = .yes :=
  recorded_iff check_4a1e892b9c1c_9 e
example : tests check_4a1e892b9c1c_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第十三条（节选）　跨行政区域的项目用海，由共同的上一级人民政府按规定权限审批。
明列事项的承办核对
-/
def check_4a1e892b9c1c_13 : Rule :=
  ⟨"跨行政区域的项目用海", .matter, "共同的上一级人民政府按规定权限审批"⟩
theorem rule_4a1e892b9c1c_13 (e : Evidence) :
    review check_4a1e892b9c1c_13 e = .recorded ↔ e.scope check_4a1e892b9c1c_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4a1e892b9c1c_13 e = .yes ∧ e.office check_4a1e892b9c1c_13.handling = .yes ∧
      e.action check_4a1e892b9c1c_13.handling = .yes :=
  recorded_iff check_4a1e892b9c1c_13 e
example : tests check_4a1e892b9c1c_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第十一条（节选）　物业管理区域内业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会的职责。
明示前提的承办核对
-/
def check_4ba1afce5484_11 : Rule :=
  ⟨"物业管理区域内业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会的职责"⟩
theorem rule_4ba1afce5484_11 (e : Evidence) :
    review check_4ba1afce5484_11 e = .recorded ↔ e.scope check_4ba1afce5484_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4ba1afce5484_11 e = .yes ∧ e.office check_4ba1afce5484_11.handling = .yes ∧
      e.action check_4ba1afce5484_11.handling = .yes :=
  recorded_iff check_4ba1afce5484_11 e
example : tests check_4ba1afce5484_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第六十四条（节选）　占用业主共有的道路或者其他场地用于停放汽车的车位、车库，由业主大会或者业主大会授权的业主委员会决定使用。
明列事项的承办核对
-/
def check_4ba1afce5484_64 : Rule :=
  ⟨"占用业主共有的道路或者其他场地用于停放汽车的车位、车库", .matter, "业主大会或者业主大会授权的业主委员会决定使用"⟩
theorem rule_4ba1afce5484_64 (e : Evidence) :
    review check_4ba1afce5484_64 e = .recorded ↔ e.scope check_4ba1afce5484_64.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4ba1afce5484_64 e = .yes ∧ e.office check_4ba1afce5484_64.handling = .yes ∧
      e.action check_4ba1afce5484_64.handling = .yes :=
  recorded_iff check_4ba1afce5484_64 e
example : tests check_4ba1afce5484_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
