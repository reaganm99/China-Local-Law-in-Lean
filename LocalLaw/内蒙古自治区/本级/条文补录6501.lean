import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第四条（节选）　盟市、旗县级乌兰牧骑由本级人民政府文化行政主管部门提出申请，
明示承办与办理环节
-/
def check_72351ed1f65a_4 : Rule :=
  ⟨"盟市、旗县级乌兰牧骑", false, .department, "本级人民政府文化行政主管部门", .drafting, "提出申请"⟩
theorem rule_72351ed1f65a_4 (e : Evidence) :
    review check_72351ed1f65a_4 e = .matched ↔ confirmed check_72351ed1f65a_4 e :=
  matched_iff check_72351ed1f65a_4 e
example : tests check_72351ed1f65a_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第十四条（节选）　乌兰牧骑队员职称评审，应当考虑其职业属性和岗位需求，突出考评创新成果和实绩贡献，具体办法由自治区人民政府制定。
明示承办与办理环节
-/
def check_72351ed1f65a_14 : Rule :=
  ⟨"乌兰牧骑队员职称评审，应当考虑其职业属性和岗位需求，突出考评创新成果和实绩贡献，具体办法", false, .government, "自治区人民政府", .drafting, "制定"⟩
theorem rule_72351ed1f65a_14 (e : Evidence) :
    review check_72351ed1f65a_14 e = .matched ↔ confirmed check_72351ed1f65a_14 e :=
  matched_iff check_72351ed1f65a_14 e
example : tests check_72351ed1f65a_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第二十三条（节选）　企业、事业单位和其他社会组织设立的业余乌兰牧骑，应当弘扬乌兰牧骑优良传统，履行乌兰牧骑职能，具体管理办法由自治区人民政府制定。
明示承办与办理环节
-/
def check_72351ed1f65a_23 : Rule :=
  ⟨"企业、事业单位和其他社会组织设立的业余乌兰牧骑，应当弘扬乌兰牧骑优良传统，履行乌兰牧骑职能，具体管理办法", false, .government, "自治区人民政府", .drafting, "制定"⟩
theorem rule_72351ed1f65a_23 (e : Evidence) :
    review check_72351ed1f65a_23 e = .matched ↔ confirmed check_72351ed1f65a_23 e :=
  matched_iff check_72351ed1f65a_23 e
example : tests check_72351ed1f65a_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第六十五条（节选）　用人单位或者个人弄虚作假，骗取政府人才政策优惠或者扶持资金的，由有关部门取消其获得的相关荣誉、奖励，
明示承办与办理环节
-/
def check_1ae0a7d47f2d_65 : Rule :=
  ⟨"用人单位或者个人弄虚作假，骗取政府人才政策优惠或者扶持资金的，", false, .department, "有关部门", .response, "取消其获得的相关荣誉、奖励"⟩
theorem rule_1ae0a7d47f2d_65 (e : Evidence) :
    review check_1ae0a7d47f2d_65 e = .matched ↔ confirmed check_1ae0a7d47f2d_65 e :=
  matched_iff check_1ae0a7d47f2d_65 e
example : tests check_1ae0a7d47f2d_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第四条（节选）　规定自治区行政区域特别重大事项的地方性法规，应当由自治区人民代表大会通过。
明示承办与办理环节
-/
def check_da16ed88b4cb_4 : Rule :=
  ⟨"规定自治区行政区域特别重大事项的地方性法规，应当", false, .assembly, "自治区人民代表大会", .approval, "通过"⟩
theorem rule_da16ed88b4cb_4 (e : Evidence) :
    review check_da16ed88b4cb_4 e = .matched ↔ confirmed check_da16ed88b4cb_4 e :=
  matched_iff check_da16ed88b4cb_4 e
example : tests check_da16ed88b4cb_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第六十七条（节选）　地方性法规、自治条例和单行条例的规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规、自治条例和单行条例解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_da16ed88b4cb_67 : Rule :=
  ⟨"地方性法规、自治条例和单行条例的规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规、自治条例和单行条例解释草案，", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_da16ed88b4cb_67 (e : Evidence) :
    review check_da16ed88b4cb_67 e = .matched ↔ confirmed check_da16ed88b4cb_67 e :=
  matched_iff check_da16ed88b4cb_67 e
example : tests check_da16ed88b4cb_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第三十四条（节选）　任命的自治区监察委员会副主任，自治区高级人民法院副院长，自治区人民检察院副检察长，由常务委员会颁发任命书。
明示承办与办理环节
-/
def check_297a9f0ac344_34 : Rule :=
  ⟨"任命的自治区监察委员会副主任，自治区高级人民法院副院长，自治区人民检察院副检察长，", false, .standing, "常务委员会", .operation, "颁发任命书"⟩
theorem rule_297a9f0ac344_34 (e : Evidence) :
    review check_297a9f0ac344_34 e = .matched ↔ confirmed check_297a9f0ac344_34 e :=
  matched_iff check_297a9f0ac344_34 e
example : tests check_297a9f0ac344_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十九条（节选）　常务委员会全体会议听取议案说明后，由分组会议审议，
明示承办与办理环节
-/
def check_b034799a37f9_19 : Rule :=
  ⟨"常务委员会全体会议听取议案说明后，", false, .meeting, "分组会议", .approval, "审议"⟩
theorem rule_b034799a37f9_19 (e : Evidence) :
    review check_b034799a37f9_19 e = .matched ↔ confirmed check_b034799a37f9_19 e :=
  matched_iff check_b034799a37f9_19 e
example : tests check_b034799a37f9_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十条（节选）　地方性法规议案经常务委员会会议听取说明并审议后，由自治区人民代表大会法制委员会统一审议，
明示承办与办理环节
-/
def check_b034799a37f9_20 : Rule :=
  ⟨"地方性法规议案经常务委员会会议听取说明并审议后，", false, .committee, "自治区人民代表大会法制委员会", .approval, "统一审议"⟩
theorem rule_b034799a37f9_20 (e : Evidence) :
    review check_b034799a37f9_20 e = .matched ↔ confirmed check_b034799a37f9_20 e :=
  matched_iff check_b034799a37f9_20 e
example : tests check_b034799a37f9_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十五条（节选）　常务委员会全体会议听取专项工作报告后，由分组会议审议，
明示承办与办理环节
-/
def check_b034799a37f9_25 : Rule :=
  ⟨"常务委员会全体会议听取专项工作报告后，", false, .meeting, "分组会议", .approval, "审议"⟩
theorem rule_b034799a37f9_25 (e : Evidence) :
    review check_b034799a37f9_25 e = .matched ↔ confirmed check_b034799a37f9_25 e :=
  matched_iff check_b034799a37f9_25 e
example : tests check_b034799a37f9_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第八条（节选）　自治区人民代表大会预备会议，由自治区人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_f3c0ede61e6b_8 : Rule :=
  ⟨"自治区人民代表大会预备会议，", false, .standing, "自治区人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_f3c0ede61e6b_8 (e : Evidence) :
    review check_f3c0ede61e6b_8 e = .matched ↔ confirmed check_f3c0ede61e6b_8 e :=
  matched_iff check_f3c0ede61e6b_8 e
example : tests check_f3c0ede61e6b_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第十二条（节选）　自治区人民代表大会会议由自治区人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_f3c0ede61e6b_12 : Rule :=
  ⟨"自治区人民代表大会会议", false, .standing, "自治区人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_f3c0ede61e6b_12 (e : Evidence) :
    review check_f3c0ede61e6b_12 e = .matched ↔ confirmed check_f3c0ede61e6b_12 e :=
  matched_iff check_f3c0ede61e6b_12 e
example : tests check_f3c0ede61e6b_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十九条（节选）　自治区人民代表大会选举办法草案，经主席团讨论，交各代表团审议后，由主席团提请大会全体会议通过。
明示承办与办理环节
-/
def check_f3c0ede61e6b_49 : Rule :=
  ⟨"自治区人民代表大会选举办法草案，经主席团讨论，交各代表团审议后，", false, .presidium, "主席团", .submission, "提请大会全体会议通过"⟩
theorem rule_f3c0ede61e6b_49 (e : Evidence) :
    review check_f3c0ede61e6b_49 e = .matched ↔ confirmed check_f3c0ede61e6b_49 e :=
  matched_iff check_f3c0ede61e6b_49 e
example : tests check_f3c0ede61e6b_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十三条（节选）　在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_f3c0ede61e6b_53 : Rule :=
  ⟨"在主席团会议上提出的申辩意见或者书面提出的申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_f3c0ede61e6b_53 (e : Evidence) :
    review check_f3c0ede61e6b_53 e = .matched ↔ confirmed check_f3c0ede61e6b_53 e :=
  matched_iff check_f3c0ede61e6b_53 e
example : tests check_f3c0ede61e6b_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第四十二条（节选）　违反本条例第三十二条、第三十五条规定，研究开发机构、高等院校等事业单位未按照规定对有关人员给予奖励的，由其主管部门责令改正；
明示承办与办理环节
-/
def check_f430d07044b0_42 : Rule :=
  ⟨"违反本条例第三十二条、第三十五条规定，研究开发机构、高等院校等事业单位未按照规定对有关人员给予奖励的，", false, .department, "其主管部门", .order, "责令改正"⟩
theorem rule_f430d07044b0_42 (e : Evidence) :
    review check_f430d07044b0_42 e = .matched ↔ confirmed check_f430d07044b0_42 e :=
  matched_iff check_f430d07044b0_42 e
example : tests check_f430d07044b0_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第十二条（节选）　元上都遗址保护范围和建设控制地带由自治区人民政府划定并公布。
明示承办与办理环节
-/
def check_853764cc5acd_12 : Rule :=
  ⟨"元上都遗址保护范围和建设控制地带", false, .government, "自治区人民政府", .decision, "划定并公布"⟩
theorem rule_853764cc5acd_12 (e : Evidence) :
    review check_853764cc5acd_12 e = .matched ↔ confirmed check_853764cc5acd_12 e :=
  matched_iff check_853764cc5acd_12 e
example : tests check_853764cc5acd_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第十六条（节选）　国家征收公路建设用地的，依照法定程序批准后，由旗县级以上人民政府予以公告并组织实施。
明示承办与办理环节
-/
def check_4efbf2d4673e_16 : Rule :=
  ⟨"国家征收公路建设用地的，依照法定程序批准后，", false, .government, "旗县级以上人民政府", .publication, "予以公告并组织实施"⟩
theorem rule_4efbf2d4673e_16 (e : Evidence) :
    review check_4efbf2d4673e_16 e = .matched ↔ confirmed check_4efbf2d4673e_16 e :=
  matched_iff check_4efbf2d4673e_16 e
example : tests check_4efbf2d4673e_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第十三条（节选）　前期工作必须由具有相应资质的勘测设计单位承担。
明示承办与办理环节
-/
def check_39abc3102604_13 : Rule :=
  ⟨"前期工作必须", false, .unit, "具有相应资质的勘测设计单位", .operation, "承担"⟩
theorem rule_39abc3102604_13 (e : Evidence) :
    review check_39abc3102604_13 e = .matched ↔ confirmed check_39abc3102604_13 e :=
  matched_iff check_39abc3102604_13 e
example : tests check_39abc3102604_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第十一条（节选）　对职业介绍机构、职业技能培训机构和职业技能考核鉴定机构遵守国家有关职业介绍、职业技能培训和职业技能考核鉴定规定情况的劳动保障监察，由其所在地的旗县级劳动保障行政部门实施。
明示承办与办理环节
-/
def check_84d842b52e57_11 : Rule :=
  ⟨"对职业介绍机构、职业技能培训机构和职业技能考核鉴定机构遵守国家有关职业介绍、职业技能培训和职业技能考核鉴定规定情况的劳动保障监察，", false, .department, "其所在地的旗县级劳动保障行政部门", .operation, "实施"⟩
theorem rule_84d842b52e57_11 (e : Evidence) :
    review check_84d842b52e57_11 e = .matched ↔ confirmed check_84d842b52e57_11 e :=
  matched_iff check_84d842b52e57_11 e
example : tests check_84d842b52e57_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第四十一条（节选）　旗县级以上的各级人民代表大会在选举上一级人民代表大会代表时，由各该级人民代表大会主席团主持。
明示承办与办理环节
-/
def check_7af522fa468a_41 : Rule :=
  ⟨"旗县级以上的各级人民代表大会在选举上一级人民代表大会代表时，", false, .presidium, "各该级人民代表大会主席团", .operation, "主持"⟩
theorem rule_7af522fa468a_41 (e : Evidence) :
    review check_7af522fa468a_41 e = .matched ↔ confirmed check_7af522fa468a_41 e :=
  matched_iff check_7af522fa468a_41 e
example : tests check_7af522fa468a_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十四条（节选）　旗县级以上的各级人民代表大会常务委员会组成人员，旗县级以上的各级人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_7af522fa468a_54 : Rule :=
  ⟨"旗县级以上的各级人民代表大会常务委员会组成人员，旗县级以上的各级人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_7af522fa468a_54 (e : Evidence) :
    review check_7af522fa468a_54 e = .matched ↔ confirmed check_7af522fa468a_54 e :=
  matched_iff check_7af522fa468a_54 e
example : tests check_7af522fa468a_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第三十四条（节选）　经依法批准占用实验区自然资源的，应当实行资源有偿使用制度，具体办法由自治区人民政府制定。
明示承办与办理环节
-/
def check_67ce7b90eb86_34 : Rule :=
  ⟨"经依法批准占用实验区自然资源的，应当实行资源有偿使用制度，具体办法", false, .government, "自治区人民政府", .drafting, "制定"⟩
theorem rule_67ce7b90eb86_34 (e : Evidence) :
    review check_67ce7b90eb86_34 e = .matched ↔ confirmed check_67ce7b90eb86_34 e :=
  matched_iff check_67ce7b90eb86_34 e
example : tests check_67ce7b90eb86_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第三十八条（节选）　对暂不开发利用或者现阶段不具备治理修复条件的污染地块，由所在地旗县级人民政府组织划定管控区域，
明示承办与办理环节
-/
def check_9e57b1f6a8cd_38 : Rule :=
  ⟨"对暂不开发利用或者现阶段不具备治理修复条件的污染地块，", false, .government, "所在地旗县级人民政府", .operation, "组织划定管控区域"⟩
theorem rule_9e57b1f6a8cd_38 (e : Evidence) :
    review check_9e57b1f6a8cd_38 e = .matched ↔ confirmed check_9e57b1f6a8cd_38 e :=
  matched_iff check_9e57b1f6a8cd_38 e
example : tests check_9e57b1f6a8cd_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第十三条（节选）　农牧业灌溉建设项目需要取用地下水的，由建设单位申请取水。
明示承办与办理环节
-/
def check_68fb8c479f28_13 : Rule :=
  ⟨"农牧业灌溉建设项目需要取用地下水的，", false, .unit, "建设单位", .submission, "申请取水"⟩
theorem rule_68fb8c479f28_13 (e : Evidence) :
    review check_68fb8c479f28_13 e = .matched ↔ confirmed check_68fb8c479f28_13 e :=
  matched_iff check_68fb8c479f28_13 e
example : tests check_68fb8c479f28_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六十一条（节选）　违反本条例第三十一条第一款规定，宗教活动场所未实行民主管理或者未按期换届的，由宗教事务部门责令其限期改正；
明示承办与办理环节
-/
def check_2e018201071f_61 : Rule :=
  ⟨"违反本条例第三十一条第一款规定，宗教活动场所未实行民主管理或者未按期换届的，", false, .department, "宗教事务部门", .order, "责令其限期改正"⟩
theorem rule_2e018201071f_61 (e : Evidence) :
    review check_2e018201071f_61 e = .matched ↔ confirmed check_2e018201071f_61 e :=
  matched_iff check_2e018201071f_61 e
example : tests check_2e018201071f_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六十三条（节选）　违反本条例第三十九条第三款规定，未获自治区人民政府宗教事务部门备案的自治区外宗教教职人员到自治区行政区域内宗教活动场所担任主要教职的，由宗教事务部门责令其停止教务活动；
明示承办与办理环节
-/
def check_2e018201071f_63 : Rule :=
  ⟨"违反本条例第三十九条第三款规定，未获自治区人民政府宗教事务部门备案的自治区外宗教教职人员到自治区行政区域内宗教活动场所担任主要教职的，", false, .department, "宗教事务部门", .order, "责令其停止教务活动"⟩
theorem rule_2e018201071f_63 (e : Evidence) :
    review check_2e018201071f_63 e = .matched ↔ confirmed check_2e018201071f_63 e :=
  matched_iff check_2e018201071f_63 e
example : tests check_2e018201071f_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第四十六条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_527de15b9cc5_46 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_527de15b9cc5_46 (e : Evidence) :
    review check_527de15b9cc5_46 e = .matched ↔ confirmed check_527de15b9cc5_46 e :=
  matched_iff check_527de15b9cc5_46 e
example : tests check_527de15b9cc5_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第五十四条（节选）　违反本办法规定，在临时使用的林地上修建永久性建筑物，或者临时使用林地期满后一年内未恢复植被或者林业生产条件的，由旗县级以上人民政府林业和草原主管部门责令限期恢复植被和林业生产条件，
明示承办与办理环节
-/
def check_b5fc6387a56f_54 : Rule :=
  ⟨"违反本办法规定，在临时使用的林地上修建永久性建筑物，或者临时使用林地期满后一年内未恢复植被或者林业生产条件的，", false, .department, "旗县级以上人民政府林业和草原主管部门", .order, "责令限期恢复植被和林业生产条件"⟩
theorem rule_b5fc6387a56f_54 (e : Evidence) :
    review check_b5fc6387a56f_54 e = .matched ↔ confirmed check_b5fc6387a56f_54 e :=
  matched_iff check_b5fc6387a56f_54 e
example : tests check_b5fc6387a56f_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第三十五条（节选）　一级文物、二级文物、三级文物应当由自治区人民政府文物行政部门组织专家进行评审确定，
明示承办与办理环节
-/
def check_7a8372014cb8_35 : Rule :=
  ⟨"一级文物、二级文物、三级文物应当", false, .department, "自治区人民政府文物行政部门", .operation, "组织专家进行评审确定"⟩
theorem rule_7a8372014cb8_35 (e : Evidence) :
    review check_7a8372014cb8_35 e = .matched ↔ confirmed check_7a8372014cb8_35 e :=
  matched_iff check_7a8372014cb8_35 e
example : tests check_7a8372014cb8_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第二十七条（节选）　跨行政区域的旅游资源整合、开发、利用和保护，应当由共同的上一级人民政府组织实施。
明示承办与办理环节
-/
def check_0a3696357db0_27 : Rule :=
  ⟨"跨行政区域的旅游资源整合、开发、利用和保护，应当", false, .government, "共同的上一级人民政府", .operation, "组织实施"⟩
theorem rule_0a3696357db0_27 (e : Evidence) :
    review check_0a3696357db0_27 e = .matched ↔ confirmed check_0a3696357db0_27 e :=
  matched_iff check_0a3696357db0_27 e
example : tests check_0a3696357db0_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十七条（节选）　本条例由内蒙古自治区人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_af4a7468d5b3_57 : Rule :=
  ⟨"本条例", false, .standing, "内蒙古自治区人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_af4a7468d5b3_57 (e : Evidence) :
    review check_af4a7468d5b3_57 e = .matched ↔ confirmed check_af4a7468d5b3_57 e :=
  matched_iff check_af4a7468d5b3_57 e
example : tests check_af4a7468d5b3_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第三条（节选）　人民代表大会由本级人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_b0bcb7d13d80_3 : Rule :=
  ⟨"人民代表大会", false, .standing, "本级人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_b0bcb7d13d80_3 (e : Evidence) :
    review check_b0bcb7d13d80_3 e = .matched ↔ confirmed check_b0bcb7d13d80_3 e :=
  matched_iff check_b0bcb7d13d80_3 e
example : tests check_b0bcb7d13d80_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第九条（节选）　预备会议由本级人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_b0bcb7d13d80_9 : Rule :=
  ⟨"预备会议", false, .standing, "本级人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_b0bcb7d13d80_9 (e : Evidence) :
    review check_b0bcb7d13d80_9 e = .matched ↔ confirmed check_b0bcb7d13d80_9 e :=
  matched_iff check_b0bcb7d13d80_9 e
example : tests check_b0bcb7d13d80_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第三十七条（节选）　见面的方式，由主席团决定。
明示承办与办理环节
-/
def check_b0bcb7d13d80_37 : Rule :=
  ⟨"见面的方式，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_b0bcb7d13d80_37 (e : Evidence) :
    review check_b0bcb7d13d80_37 e = .matched ↔ confirmed check_b0bcb7d13d80_37 e :=
  matched_iff check_b0bcb7d13d80_37 e
example : tests check_b0bcb7d13d80_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十一条（节选）　在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_b0bcb7d13d80_41 : Rule :=
  ⟨"在主席团会议上提出的申辩意见或者书面提出的申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_b0bcb7d13d80_41 (e : Evidence) :
    review check_b0bcb7d13d80_41 e = .matched ↔ confirmed check_b0bcb7d13d80_41 e :=
  matched_iff check_b0bcb7d13d80_41 e
example : tests check_b0bcb7d13d80_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第三十七条（节选）　尚未制定国家、行业、地方标准的民用建筑节能新技术、新材料，应当由建设单位组织具备相应资格的技术专家论证，
明示承办与办理环节
-/
def check_10b765ff0dd5_37 : Rule :=
  ⟨"尚未制定国家、行业、地方标准的民用建筑节能新技术、新材料，应当", false, .unit, "建设单位", .operation, "组织具备相应资格的技术专家论证"⟩
theorem rule_10b765ff0dd5_37 (e : Evidence) :
    review check_10b765ff0dd5_37 e = .matched ↔ confirmed check_10b765ff0dd5_37 e :=
  matched_iff check_10b765ff0dd5_37 e
example : tests check_10b765ff0dd5_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第四十条（节选）　因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，由旗县级以上人民政府组织实施修复。
明示承办与办理环节
-/
def check_a1bf5b9fc344_40 : Rule :=
  ⟨"因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，", false, .government, "旗县级以上人民政府", .operation, "组织实施修复"⟩
theorem rule_a1bf5b9fc344_40 (e : Evidence) :
    review check_a1bf5b9fc344_40 e = .matched ↔ confirmed check_a1bf5b9fc344_40 e :=
  matched_iff check_a1bf5b9fc344_40 e
example : tests check_a1bf5b9fc344_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第四十五条（节选）　违反本条例规定，煤矿建设项目不符合煤炭发展规划、煤炭矿区总体规划和煤炭产业政策，或者未批准先建设的，由旗县级以上人民政府煤炭管理部门责令停产停业。
明示承办与办理环节
-/
def check_907ec407a9dd_45 : Rule :=
  ⟨"违反本条例规定，煤矿建设项目不符合煤炭发展规划、煤炭矿区总体规划和煤炭产业政策，或者未批准先建设的，", false, .department, "旗县级以上人民政府煤炭管理部门", .order, "责令停产停业"⟩
theorem rule_907ec407a9dd_45 (e : Evidence) :
    review check_907ec407a9dd_45 e = .matched ↔ confirmed check_907ec407a9dd_45 e :=
  matched_iff check_907ec407a9dd_45 e
example : tests check_907ec407a9dd_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第四十六条（节选）　违反本条例规定，煤矿企业未按照规定建设绿色矿山，或者未达到绿色矿山建设标准逾期未整改的，由旗县级以上人民政府自然资源管理部门责令停产停业。
明示承办与办理环节
-/
def check_907ec407a9dd_46 : Rule :=
  ⟨"违反本条例规定，煤矿企业未按照规定建设绿色矿山，或者未达到绿色矿山建设标准逾期未整改的，", false, .department, "旗县级以上人民政府自然资源管理部门", .order, "责令停产停业"⟩
theorem rule_907ec407a9dd_46 (e : Evidence) :
    review check_907ec407a9dd_46 e = .matched ↔ confirmed check_907ec407a9dd_46 e :=
  matched_iff check_907ec407a9dd_46 e
example : tests check_907ec407a9dd_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第四十条（节选）　矿区生态修复责任人灭失或者无法确认的，由所在地旗县级以上人民政府组织开展矿区生态修复，
明示承办与办理环节
-/
def check_4b2c6d067d90_40 : Rule :=
  ⟨"矿区生态修复责任人灭失或者无法确认的，", false, .government, "所在地旗县级以上人民政府", .operation, "组织开展矿区生态修复"⟩
theorem rule_4b2c6d067d90_40 (e : Evidence) :
    review check_4b2c6d067d90_40 e = .matched ↔ confirmed check_4b2c6d067d90_40 e :=
  matched_iff check_4b2c6d067d90_40 e
example : tests check_4b2c6d067d90_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第八条（节选）　现在岗统计人员没有取得《统计员资格合格证》的，由主管的统计机关统一组织培训，
明示承办与办理环节
-/
def check_1ff5b670963e_8 : Rule :=
  ⟨"现在岗统计人员没有取得《统计员资格合格证》的，", false, .body, "主管的统计机关", .operation, "统一组织培训"⟩
theorem rule_1ff5b670963e_8 (e : Evidence) :
    review check_1ff5b670963e_8 e = .matched ↔ confirmed check_1ff5b670963e_8 e :=
  matched_iff check_1ff5b670963e_8 e
example : tests check_1ff5b670963e_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第三十六条（节选）　本条例具体实施办法由自治区人民政府制定。
明示承办与办理环节
-/
def check_1ff5b670963e_36 : Rule :=
  ⟨"本条例具体实施办法", false, .government, "自治区人民政府", .drafting, "制定"⟩
theorem rule_1ff5b670963e_36 (e : Evidence) :
    review check_1ff5b670963e_36 e = .matched ↔ confirmed check_1ff5b670963e_36 e :=
  matched_iff check_1ff5b670963e_36 e
example : tests check_1ff5b670963e_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第八条（节选）　由主席团主持会议，
明示承办与办理环节
-/
def check_5f6b287f57d4_8 : Rule :=
  ⟨"", false, .presidium, "主席团", .operation, "主持会议"⟩
theorem rule_5f6b287f57d4_8 (e : Evidence) :
    review check_5f6b287f57d4_8 e = .matched ↔ confirmed check_5f6b287f57d4_8 e :=
  matched_iff check_5f6b287f57d4_8 e
example : tests check_5f6b287f57d4_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第十条（节选）　经批准设立的开发区（园区）的预算草案、预算调整方案、决算草案，按照财政隶属关系，由政府财政部门提交本级人民代表大会或者常务委员会审查批准。
明示承办与办理环节
-/
def check_2d1d29bf5950_10 : Rule :=
  ⟨"经批准设立的开发区（园区）的预算草案、预算调整方案、决算草案，按照财政隶属关系，", false, .department, "政府财政部门", .submission, "提交本级人民代表大会或者常务委员会审查批准"⟩
theorem rule_2d1d29bf5950_10 (e : Evidence) :
    review check_2d1d29bf5950_10 e = .matched ↔ confirmed check_2d1d29bf5950_10 e :=
  matched_iff check_2d1d29bf5950_10 e
example : tests check_2d1d29bf5950_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第三十七条（节选）　旗县级以上人民政府财政部门编制本级决算草案，经本级人民政府审计部门审计后，报本级人民政府审定，在每年六月至九月期间，由本级人民政府提请本级人民代表大会常务委员会审查和批准。
明示承办与办理环节
-/
def check_2d1d29bf5950_37 : Rule :=
  ⟨"旗县级以上人民政府财政部门编制本级决算草案，经本级人民政府审计部门审计后，报本级人民政府审定，在每年六月至九月期间，", false, .government, "本级人民政府", .submission, "提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_2d1d29bf5950_37 (e : Evidence) :
    review check_2d1d29bf5950_37 e = .matched ↔ confirmed check_2d1d29bf5950_37 e :=
  matched_iff check_2d1d29bf5950_37 e
example : tests check_2d1d29bf5950_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第十三条（节选）　禁止生产经营的食品目录由自治区人民政府食品安全监督管理部门制定，
明示承办与办理环节
-/
def check_0c1b0e5c5225_13 : Rule :=
  ⟨"禁止生产经营的食品目录", false, .department, "自治区人民政府食品安全监督管理部门", .drafting, "制定"⟩
theorem rule_0c1b0e5c5225_13 (e : Evidence) :
    review check_0c1b0e5c5225_13 e = .matched ↔ confirmed check_0c1b0e5c5225_13 e :=
  matched_iff check_0c1b0e5c5225_13 e
example : tests check_0c1b0e5c5225_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第五十四条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩在一年内累计三次因违反本条例规定受到责令停产停业、吊销登记证以外处罚处理的，由旗县级以上人民政府食品安全监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_0c1b0e5c5225_54 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩在一年内累计三次因违反本条例规定受到责令停产停业、吊销登记证以外处罚处理的，", false, .department, "旗县级以上人民政府食品安全监督管理部门", .order, "责令停产停业"⟩
theorem rule_0c1b0e5c5225_54 (e : Evidence) :
    review check_0c1b0e5c5225_54 e = .matched ↔ confirmed check_0c1b0e5c5225_54 e :=
  matched_iff check_0c1b0e5c5225_54 e
example : tests check_0c1b0e5c5225_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第十八条（节选）　在饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，由旗县级以上人民政府责令拆除或者关闭。
明示承办与办理环节
-/
def check_c8d78feeb680_18 : Rule :=
  ⟨"在饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，", false, .government, "旗县级以上人民政府", .order, "责令拆除或者关闭"⟩
theorem rule_c8d78feeb680_18 (e : Evidence) :
    review check_c8d78feeb680_18 e = .matched ↔ confirmed check_c8d78feeb680_18 e :=
  matched_iff check_c8d78feeb680_18 e
example : tests check_c8d78feeb680_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第二十四条（节选）　跨行政区域饮用水水源保护管理按照行政管辖原则分别由所在地人民政府负责。
明示承办与办理环节
-/
def check_c8d78feeb680_24 : Rule :=
  ⟨"跨行政区域饮用水水源保护管理按照行政管辖原则分别", false, .government, "所在地人民政府", .operation, "负责"⟩
theorem rule_c8d78feeb680_24 (e : Evidence) :
    review check_c8d78feeb680_24 e = .matched ↔ confirmed check_c8d78feeb680_24 e :=
  matched_iff check_c8d78feeb680_24 e
example : tests check_c8d78feeb680_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
