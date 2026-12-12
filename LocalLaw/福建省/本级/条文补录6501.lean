import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第四十条（节选）　设区的市的地方性法规报经批准后，由设区的市的人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_a8dc95d80edd_40 : Rule :=
  ⟨"设区的市的地方性法规报经批准后，", false, .standing, "设区的市的人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_a8dc95d80edd_40 (e : Evidence) :
    review check_a8dc95d80edd_40 e = .matched ↔ confirmed check_a8dc95d80edd_40 e :=
  matched_iff check_a8dc95d80edd_40 e
example : tests check_a8dc95d80edd_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第十八条（节选）　常委会组成人员违反本守则的，由主任会议提出处理意见或者提请常委会作出决定。
明示承办与办理环节
-/
def check_fca926bf7974_18 : Rule :=
  ⟨"常委会组成人员违反本守则的，", false, .meeting, "主任会议", .drafting, "提出处理意见或者提请常委会作出决定"⟩
theorem rule_fca926bf7974_18 (e : Evidence) :
    review check_fca926bf7974_18 e = .matched ↔ confirmed check_fca926bf7974_18 e :=
  matched_iff check_fca926bf7974_18 e
example : tests check_fca926bf7974_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十九条（节选）　议案在审议中存在重大问题需要进一步研究或者有较大意见分歧的，由主任会议决定交有关专门委员会、常务委员会办事机构、工作机构或者提案人进一步调查研究，
明示承办与办理环节
-/
def check_4a0f2003a56d_29 : Rule :=
  ⟨"议案在审议中存在重大问题需要进一步研究或者有较大意见分歧的，", false, .meeting, "主任会议", .decision, "决定交有关专门委员会、常务委员会办事机构、工作机构或者提案人进一步调查研究"⟩
theorem rule_4a0f2003a56d_29 (e : Evidence) :
    review check_4a0f2003a56d_29 e = .matched ↔ confirmed check_4a0f2003a56d_29 e :=
  matched_iff check_4a0f2003a56d_29 e
example : tests check_4a0f2003a56d_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十条（节选）　省人民代表大会主席团交付常务委员会审议的议案，由常务委员会决定交有关专门委员会或者常务委员会办事机构、工作机构办理。
明示承办与办理环节
-/
def check_4a0f2003a56d_30 : Rule :=
  ⟨"省人民代表大会主席团交付常务委员会审议的议案，", false, .standing, "常务委员会", .decision, "决定交有关专门委员会或者常务委员会办事机构、工作机构办理"⟩
theorem rule_4a0f2003a56d_30 (e : Evidence) :
    review check_4a0f2003a56d_30 e = .matched ↔ confirmed check_4a0f2003a56d_30 e :=
  matched_iff check_4a0f2003a56d_30 e
example : tests check_4a0f2003a56d_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四条（节选）　省人民代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_5c39907991c8_4 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_5c39907991c8_4 (e : Evidence) :
    review check_5c39907991c8_4 e = .matched ↔ confirmed check_5c39907991c8_4 e :=
  matched_iff check_5c39907991c8_4 e
example : tests check_5c39907991c8_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第十一条（节选）　预备会议由常务委员会主持。
明示承办与办理环节
-/
def check_5c39907991c8_11 : Rule :=
  ⟨"预备会议", false, .standing, "常务委员会", .operation, "主持"⟩
theorem rule_5c39907991c8_11 (e : Evidence) :
    review check_5c39907991c8_11 e = .matched ↔ confirmed check_5c39907991c8_11 e :=
  matched_iff check_5c39907991c8_11 e
example : tests check_5c39907991c8_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十五条（节选）　省人民代表大会会议选举和表决人选的具体办法，由大会全体会议通过。
明示承办与办理环节
-/
def check_5c39907991c8_45 : Rule :=
  ⟨"省人民代表大会会议选举和表决人选的具体办法，", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_5c39907991c8_45 (e : Evidence) :
    review check_5c39907991c8_45 e = .matched ↔ confirmed check_5c39907991c8_45 e :=
  matched_iff check_5c39907991c8_45 e
example : tests check_5c39907991c8_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十六条（节选）　省人民代表大会选举的省人民检察院检察长，按程序报经全国人民代表大会常务委员会批准后，由省人民代表大会常务委员会主任会议组织进行宪法宣誓。
明示承办与办理环节
-/
def check_5c39907991c8_46 : Rule :=
  ⟨"省人民代表大会选举的省人民检察院检察长，按程序报经全国人民代表大会常务委员会批准后，", false, .meeting, "省人民代表大会常务委员会主任会议", .operation, "组织进行宪法宣誓"⟩
theorem rule_5c39907991c8_46 (e : Evidence) :
    review check_5c39907991c8_46 e = .matched ↔ confirmed check_5c39907991c8_46 e :=
  matched_iff check_5c39907991c8_46 e
example : tests check_5c39907991c8_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十条（节选）　罢免案提请省人民代表大会全体会议表决前，被提出罢免的人员有权在主席团会议上或者大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_5c39907991c8_50 : Rule :=
  ⟨"罢免案提请省人民代表大会全体会议表决前，被提出罢免的人员有权在主席团会议上或者大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_5c39907991c8_50 (e : Evidence) :
    review check_5c39907991c8_50 e = .matched ↔ confirmed check_5c39907991c8_50 e :=
  matched_iff check_5c39907991c8_50 e
example : tests check_5c39907991c8_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十二条（节选）　常务委员会组成人员、专门委员会成员辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_5c39907991c8_52 : Rule :=
  ⟨"常务委员会组成人员、专门委员会成员辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_5c39907991c8_52 (e : Evidence) :
    review check_5c39907991c8_52 e = .matched ↔ confirmed check_5c39907991c8_52 e :=
  matched_iff check_5c39907991c8_52 e
example : tests check_5c39907991c8_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六十八条（节选）　本规则在省人民代表大会会议期间，由主席团负责解释；
明示承办与办理环节
-/
def check_5c39907991c8_68 : Rule :=
  ⟨"本规则在省人民代表大会会议期间，", false, .presidium, "主席团", .response, "负责解释"⟩
theorem rule_5c39907991c8_68 (e : Evidence) :
    review check_5c39907991c8_68 e = .matched ↔ confirmed check_5c39907991c8_68 e :=
  matched_iff check_5c39907991c8_68 e
example : tests check_5c39907991c8_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第十七条（节选）　对违反规定少发延时工资的，由劳动行政部门责令支付延时工资，
明示承办与办理环节
-/
def check_f623fb229e98_17 : Rule :=
  ⟨"对违反规定少发延时工资的，", false, .department, "劳动行政部门", .order, "责令支付延时工资"⟩
theorem rule_f623fb229e98_17 (e : Evidence) :
    review check_f623fb229e98_17 e = .matched ↔ confirmed check_f623fb229e98_17 e :=
  matched_iff check_f623fb229e98_17 e
example : tests check_f623fb229e98_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第三十条（节选）　造成损失的，由审批机关承担赔偿责任。
明示承办与办理环节
-/
def check_aafcd7199ffd_30 : Rule :=
  ⟨"造成损失的，", false, .body, "审批机关", .operation, "承担赔偿责任"⟩
theorem rule_aafcd7199ffd_30 (e : Evidence) :
    review check_aafcd7199ffd_30 e = .matched ↔ confirmed check_aafcd7199ffd_30 e :=
  matched_iff check_aafcd7199ffd_30 e
example : tests check_aafcd7199ffd_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第三十条（节选）　违反本条例第十六条规定的，由农业机械管理部门责令限期补办相应手续；
明示承办与办理环节
-/
def check_258f51bbffcd_30 : Rule :=
  ⟨"违反本条例第十六条规定的，", false, .department, "农业机械管理部门", .order, "责令限期补办相应手续"⟩
theorem rule_258f51bbffcd_30 (e : Evidence) :
    review check_258f51bbffcd_30 e = .matched ↔ confirmed check_258f51bbffcd_30 e :=
  matched_iff check_258f51bbffcd_30 e
example : tests check_258f51bbffcd_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十二条（节选）　违反规定的用途使用农民负担款物的，由县级以上农业行政主管部门责令其限期改正，
明示承办与办理环节
-/
def check_0e82387f850e_22 : Rule :=
  ⟨"违反规定的用途使用农民负担款物的，", false, .department, "县级以上农业行政主管部门", .order, "责令其限期改正"⟩
theorem rule_0e82387f850e_22 (e : Evidence) :
    review check_0e82387f850e_22 e = .matched ↔ confirmed check_0e82387f850e_22 e :=
  matched_iff check_0e82387f850e_22 e
example : tests check_0e82387f850e_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十三条（节选）　违反本条例规定，超标准、超范围向农民收取款物（用工）的，由县级以上农业行政主管部门责令其如数退还超标准、超范围收取的款物，
明示承办与办理环节
-/
def check_0e82387f850e_23 : Rule :=
  ⟨"违反本条例规定，超标准、超范围向农民收取款物（用工）的，", false, .department, "县级以上农业行政主管部门", .order, "责令其如数退还超标准、超范围收取的款物"⟩
theorem rule_0e82387f850e_23 (e : Evidence) :
    review check_0e82387f850e_23 e = .matched ↔ confirmed check_0e82387f850e_23 e :=
  matched_iff check_0e82387f850e_23 e
example : tests check_0e82387f850e_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十九条（节选）　本条例由福建省人民政府负责解释。
明示承办与办理环节
-/
def check_0e82387f850e_29 : Rule :=
  ⟨"本条例", false, .government, "福建省人民政府", .response, "负责解释"⟩
theorem rule_0e82387f850e_29 (e : Evidence) :
    review check_0e82387f850e_29 e = .matched ↔ confirmed check_0e82387f850e_29 e :=
  matched_iff check_0e82387f850e_29 e
example : tests check_0e82387f850e_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第十四条（节选）　申报传统村落，由所在地县级人民政府提出申请，
明示承办与办理环节
-/
def check_87beb5c038b7_14 : Rule :=
  ⟨"申报传统村落，", false, .government, "所在地县级人民政府", .drafting, "提出申请"⟩
theorem rule_87beb5c038b7_14 (e : Evidence) :
    review check_87beb5c038b7_14 e = .matched ↔ confirmed check_87beb5c038b7_14 e :=
  matched_iff check_87beb5c038b7_14 e
example : tests check_87beb5c038b7_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第九条（节选）　停泊点管理事务涉及多个部门的，由所在地人民政府台湾事务办公室负责协调。
明示承办与办理环节
-/
def check_bc1610477d42_9 : Rule :=
  ⟨"停泊点管理事务涉及多个部门的，", false, .office, "所在地人民政府台湾事务办公室", .response, "负责协调"⟩
theorem rule_bc1610477d42_9 (e : Evidence) :
    review check_bc1610477d42_9 e = .matched ↔ confirmed check_bc1610477d42_9 e :=
  matched_iff check_bc1610477d42_9 e
example : tests check_bc1610477d42_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
原文节选
第四条（节选）　省人民代表大会选举的省人民检察院检察长，报经全国人民代表大会常务委员会批准后，由省人民代表大会常务委员会主任会议组织进行宪法宣誓。
明示承办与办理环节
-/
def check_9dceb38df6b9_4 : Rule :=
  ⟨"省人民代表大会选举的省人民检察院检察长，报经全国人民代表大会常务委员会批准后，", false, .meeting, "省人民代表大会常务委员会主任会议", .operation, "组织进行宪法宣誓"⟩
theorem rule_9dceb38df6b9_4 (e : Evidence) :
    review check_9dceb38df6b9_4 e = .matched ↔ confirmed check_9dceb38df6b9_4 e :=
  matched_iff check_9dceb38df6b9_4 e
example : tests check_9dceb38df6b9_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第十六条（节选）　跨辖区的土地权属争议，由其共同上一级人民政府处理。
明示承办与办理环节
-/
def check_e799d3fb3980_16 : Rule :=
  ⟨"跨辖区的土地权属争议，", false, .government, "其共同上一级人民政府", .response, "处理"⟩
theorem rule_e799d3fb3980_16 (e : Evidence) :
    review check_e799d3fb3980_16 e = .matched ↔ confirmed check_e799d3fb3980_16 e :=
  matched_iff check_e799d3fb3980_16 e
example : tests check_e799d3fb3980_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二十七条（节选）　处理土地权属争议案件的格式文书，由省土地管理局统一制定。
明示承办与办理环节
-/
def check_e799d3fb3980_27 : Rule :=
  ⟨"处理土地权属争议案件的格式文书，", false, .office, "省土地管理局", .drafting, "统一制定"⟩
theorem rule_e799d3fb3980_27 (e : Evidence) :
    review check_e799d3fb3980_27 e = .matched ↔ confirmed check_e799d3fb3980_27 e :=
  matched_iff check_e799d3fb3980_27 e
example : tests check_e799d3fb3980_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第四十三条（节选）　转让、抵押土地使用权，未按本条例规定办理土地登记的，由登记部门责令转让方、抵押人限期补办登记手续，
明示承办与办理环节
-/
def check_2e6325da2d62_43 : Rule :=
  ⟨"转让、抵押土地使用权，未按本条例规定办理土地登记的，", false, .department, "登记部门", .order, "责令转让方、抵押人限期补办登记手续"⟩
theorem rule_2e6325da2d62_43 (e : Evidence) :
    review check_2e6325da2d62_43 e = .matched ↔ confirmed check_2e6325da2d62_43 e :=
  matched_iff check_2e6325da2d62_43 e
example : tests check_2e6325da2d62_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第十六条（节选）　管辖权不明或者管辖权有争议的土地违法案件，由其共同上一级土地管理部门指定管辖。
明示承办与办理环节
-/
def check_358088361cfc_16 : Rule :=
  ⟨"管辖权不明或者管辖权有争议的土地违法案件，", false, .department, "其共同上一级土地管理部门", .decision, "指定管辖"⟩
theorem rule_358088361cfc_16 (e : Evidence) :
    review check_358088361cfc_16 e = .matched ↔ confirmed check_358088361cfc_16 e :=
  matched_iff check_358088361cfc_16 e
example : tests check_358088361cfc_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第三十三条（节选）　本条例应用中的具体问题由省土地管理局负责解释。
明示承办与办理环节
-/
def check_358088361cfc_33 : Rule :=
  ⟨"本条例应用中的具体问题", false, .office, "省土地管理局", .response, "负责解释"⟩
theorem rule_358088361cfc_33 (e : Evidence) :
    review check_358088361cfc_33 e = .matched ↔ confirmed check_358088361cfc_33 e :=
  matched_iff check_358088361cfc_33 e
example : tests check_358088361cfc_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三十条（节选）　用地申请经县级以上地方人民政府自然资源主管部门审核同意后，由县级以上地方人民政府批准。
明示承办与办理环节
-/
def check_a6764ba02342_30 : Rule :=
  ⟨"用地申请经县级以上地方人民政府自然资源主管部门审核同意后，", false, .government, "县级以上地方人民政府", .approval, "批准"⟩
theorem rule_a6764ba02342_30 (e : Evidence) :
    review check_a6764ba02342_30 e = .matched ↔ confirmed check_a6764ba02342_30 e :=
  matched_iff check_a6764ba02342_30 e
example : tests check_a6764ba02342_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十九条（节选）　违反本条例第四十四条第二款规定，不按协议退出旧的宅基地的，由乡(镇)人民政府责令限期退出旧的宅基地，
明示承办与办理环节
-/
def check_a6764ba02342_59 : Rule :=
  ⟨"违反本条例第四十四条第二款规定，不按协议退出旧的宅基地的，", false, .government, "乡(镇)人民政府", .order, "责令限期退出旧的宅基地"⟩
theorem rule_a6764ba02342_59 (e : Evidence) :
    review check_a6764ba02342_59 e = .matched ↔ confirmed check_a6764ba02342_59 e :=
  matched_iff check_a6764ba02342_59 e
example : tests check_a6764ba02342_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十六条（节选）　对已形成的建筑物、构筑物或其他设施，由园林绿化主管部门责令其限期拆除、补种或给予没收。
明示承办与办理环节
-/
def check_437065f75dd8_26 : Rule :=
  ⟨"对已形成的建筑物、构筑物或其他设施，", false, .department, "园林绿化主管部门", .order, "责令其限期拆除、补种或给予没收"⟩
theorem rule_437065f75dd8_26 (e : Evidence) :
    review check_437065f75dd8_26 e = .matched ↔ confirmed check_437065f75dd8_26 e :=
  matched_iff check_437065f75dd8_26 e
example : tests check_437065f75dd8_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第三十三条（节选）　未按本条例规定期限申请房屋产权登记的，由登记部门责令其办理登记，
明示承办与办理环节
-/
def check_ce545c71258e_33 : Rule :=
  ⟨"未按本条例规定期限申请房屋产权登记的，", false, .department, "登记部门", .order, "责令其办理登记"⟩
theorem rule_ce545c71258e_33 (e : Evidence) :
    review check_ce545c71258e_33 e = .matched ↔ confirmed check_ce545c71258e_33 e :=
  matched_iff check_ce545c71258e_33 e
example : tests check_ce545c71258e_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十四条（节选）　破坏或者擅自改变保护区标志的单位或者个人，由县级以上人民政府土地行政主管部门责令其恢复原状或者赔偿损失，
明示承办与办理环节
-/
def check_bd5961d96c6d_24 : Rule :=
  ⟨"破坏或者擅自改变保护区标志的单位或者个人，", false, .department, "县级以上人民政府土地行政主管部门", .order, "责令其恢复原状或者赔偿损失"⟩
theorem rule_bd5961d96c6d_24 (e : Evidence) :
    review check_bd5961d96c6d_24 e = .matched ↔ confirmed check_bd5961d96c6d_24 e :=
  matched_iff check_bd5961d96c6d_24 e
example : tests check_bd5961d96c6d_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十五条（节选）　(二)开发区位于镇总体规划确定的建设用地范围内的，由县(市)人民政府组织编制，
明示承办与办理环节
-/
def check_8bb9819fece5_15 : Rule :=
  ⟨"(二)开发区位于镇总体规划确定的建设用地范围内的，", false, .government, "县(市)人民政府", .operation, "组织编制"⟩
theorem rule_8bb9819fece5_15 (e : Evidence) :
    review check_8bb9819fece5_15 e = .matched ↔ confirmed check_8bb9819fece5_15 e :=
  matched_iff check_8bb9819fece5_15 e
example : tests check_8bb9819fece5_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第二十二条（节选）　必要时由共同的上一级人民政府组织协调。
明示承办与办理环节
-/
def check_8bb9819fece5_22 : Rule :=
  ⟨"必要时", false, .government, "共同的上一级人民政府", .operation, "组织协调"⟩
theorem rule_8bb9819fece5_22 (e : Evidence) :
    review check_8bb9819fece5_22 e = .matched ↔ confirmed check_8bb9819fece5_22 e :=
  matched_iff check_8bb9819fece5_22 e
example : tests check_8bb9819fece5_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十二条（节选）　因国家建设或者公共利益需要必须迁移华侨祖墓的，应当由建设单位告知华侨或者侨眷，
明示承办与办理环节
-/
def check_1d876f5b6e0a_22 : Rule :=
  ⟨"因国家建设或者公共利益需要必须迁移华侨祖墓的，应当", false, .unit, "建设单位", .publication, "告知华侨或者侨眷"⟩
theorem rule_1d876f5b6e0a_22 (e : Evidence) :
    review check_1d876f5b6e0a_22 e = .matched ↔ confirmed check_1d876f5b6e0a_22 e :=
  matched_iff check_1d876f5b6e0a_22 e
example : tests check_1d876f5b6e0a_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第二十五条（节选）　违反本办法第七、八条和第十八条第三款规定的，由上级人民政府责令其限期改正；
明示承办与办理环节
-/
def check_cff8c7c62e58_25 : Rule :=
  ⟨"违反本办法第七、八条和第十八条第三款规定的，", false, .government, "上级人民政府", .order, "责令其限期改正"⟩
theorem rule_cff8c7c62e58_25 (e : Evidence) :
    review check_cff8c7c62e58_25 e = .matched ↔ confirmed check_cff8c7c62e58_25 e :=
  matched_iff check_cff8c7c62e58_25 e
example : tests check_cff8c7c62e58_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第二十三条（节选）　国家下达的内海、领海、专属经济区和其他管辖海域的捕捞限额总量，由省人民政府渔业行政主管部门提出分解方案，
明示承办与办理环节
-/
def check_8324ad2d5752_23 : Rule :=
  ⟨"国家下达的内海、领海、专属经济区和其他管辖海域的捕捞限额总量，", false, .department, "省人民政府渔业行政主管部门", .drafting, "提出分解方案"⟩
theorem rule_8324ad2d5752_23 (e : Evidence) :
    review check_8324ad2d5752_23 e = .matched ↔ confirmed check_8324ad2d5752_23 e :=
  matched_iff check_8324ad2d5752_23 e
example : tests check_8324ad2d5752_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十三条（节选）　未按照规定及时、如实报告矿山事故的，由劳动行政主管部门责令立即补报，
明示承办与办理环节
-/
def check_536d3066d874_33 : Rule :=
  ⟨"未按照规定及时、如实报告矿山事故的，", false, .department, "劳动行政主管部门", .order, "责令立即补报"⟩
theorem rule_536d3066d874_33 (e : Evidence) :
    review check_536d3066d874_33 e = .matched ↔ confirmed check_536d3066d874_33 e :=
  matched_iff check_536d3066d874_33 e
example : tests check_536d3066d874_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第七十八条（节选）　未按规定配建停车场或者改变停车场使用性质的，由县级以上地方人民政府规划主管部门责令限期改正并依法处罚。
明示承办与办理环节
-/
def check_cfc84faa2a5f_78 : Rule :=
  ⟨"未按规定配建停车场或者改变停车场使用性质的，", false, .department, "县级以上地方人民政府规划主管部门", .order, "责令限期改正并依法处罚"⟩
theorem rule_cfc84faa2a5f_78 (e : Evidence) :
    review check_cfc84faa2a5f_78 e = .matched ↔ confirmed check_cfc84faa2a5f_78 e :=
  matched_iff check_cfc84faa2a5f_78 e
example : tests check_cfc84faa2a5f_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第八条（节选）　少数民族人口达到总人口百分之三十以上的村，经村民会议同意，由所在乡（镇）人民政府提出申请，
明示承办与办理环节
-/
def check_1c6b2fd5b196_8 : Rule :=
  ⟨"少数民族人口达到总人口百分之三十以上的村，经村民会议同意，", false, .government, "所在乡（镇）人民政府", .drafting, "提出申请"⟩
theorem rule_1c6b2fd5b196_8 (e : Evidence) :
    review check_1c6b2fd5b196_8 e = .matched ↔ confirmed check_1c6b2fd5b196_8 e :=
  matched_iff check_1c6b2fd5b196_8 e
example : tests check_1c6b2fd5b196_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第十七条（节选）　车载、楼宇、户外等公共视听载体的设置应当依法审批，具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_568a48b678f6_17 : Rule :=
  ⟨"车载、楼宇、户外等公共视听载体的设置应当依法审批，具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_568a48b678f6_17 (e : Evidence) :
    review check_568a48b678f6_17 e = .matched ↔ confirmed check_568a48b678f6_17 e :=
  matched_iff check_568a48b678f6_17 e
example : tests check_568a48b678f6_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第五十五条（节选）　本条例规定的责令停业整顿、降低资质等级和吊销资质证书的行政处罚，由颁发资质证书的机关决定；
明示承办与办理环节
-/
def check_e9cdd2da3691_55 : Rule :=
  ⟨"本条例规定的责令停业整顿、降低资质等级和吊销资质证书的行政处罚，", false, .body, "颁发资质证书的机关", .decision, "决定"⟩
theorem rule_e9cdd2da3691_55 (e : Evidence) :
    review check_e9cdd2da3691_55 e = .matched ↔ confirmed check_e9cdd2da3691_55 e :=
  matched_iff check_e9cdd2da3691_55 e
example : tests check_e9cdd2da3691_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十四条（节选）　对考核不合格的，由本级人民政府取消任命或者由教育督导机构予以解聘。
明示承办与办理环节
-/
def check_96bc2f7f8a28_14 : Rule :=
  ⟨"对考核不合格的，", false, .government, "本级人民政府", .response, "取消任命或者由教育督导机构予以解聘"⟩
theorem rule_96bc2f7f8a28_14 (e : Evidence) :
    review check_96bc2f7f8a28_14 e = .matched ↔ confirmed check_96bc2f7f8a28_14 e :=
  matched_iff check_96bc2f7f8a28_14 e
example : tests check_96bc2f7f8a28_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三十八条（节选）　效能问责决定，采用规范的文书格式，由省机关效能建设工作机构统一制定。
明示承办与办理环节
-/
def check_711703063382_38 : Rule :=
  ⟨"效能问责决定，采用规范的文书格式，", false, .agency, "省机关效能建设工作机构", .drafting, "统一制定"⟩
theorem rule_711703063382_38 (e : Evidence) :
    review check_711703063382_38 e = .matched ↔ confirmed check_711703063382_38 e :=
  matched_iff check_711703063382_38 e
example : tests check_711703063382_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十二条（节选）　工程竣工后，施工单位或个人不及时清理平整施工现场的，由乡级人民政府责令限期清理平整；
明示承办与办理环节
-/
def check_75a7ddc08d4e_32 : Rule :=
  ⟨"工程竣工后，施工单位或个人不及时清理平整施工现场的，", false, .government, "乡级人民政府", .order, "责令限期清理平整"⟩
theorem rule_75a7ddc08d4e_32 (e : Evidence) :
    review check_75a7ddc08d4e_32 e = .matched ↔ confirmed check_75a7ddc08d4e_32 e :=
  matched_iff check_75a7ddc08d4e_32 e
example : tests check_75a7ddc08d4e_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十八条（节选）　本条例由省建设委员会负责解释。
明示承办与办理环节
-/
def check_75a7ddc08d4e_38 : Rule :=
  ⟨"本条例", false, .committee, "省建设委员会", .response, "负责解释"⟩
theorem rule_75a7ddc08d4e_38 (e : Evidence) :
    review check_75a7ddc08d4e_38 e = .matched ↔ confirmed check_75a7ddc08d4e_38 e :=
  matched_iff check_75a7ddc08d4e_38 e
example : tests check_75a7ddc08d4e_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第三十五条（节选）　林权登记申请表、林权抵押登记申请表、林权抵押证明的格式由省人民政府林业主管部门统一制定。
明示承办与办理环节
-/
def check_b1c0ba6a5e92_35 : Rule :=
  ⟨"林权登记申请表、林权抵押登记申请表、林权抵押证明的格式", false, .department, "省人民政府林业主管部门", .drafting, "统一制定"⟩
theorem rule_b1c0ba6a5e92_35 (e : Evidence) :
    review check_b1c0ba6a5e92_35 e = .matched ↔ confirmed check_b1c0ba6a5e92_35 e :=
  matched_iff check_b1c0ba6a5e92_35 e
example : tests check_b1c0ba6a5e92_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十八条（节选）　对未列为文物保护单位的，由所在地的县级人民政府划定必要的保护范围，
明示承办与办理环节
-/
def check_0bc4ca759e9e_18 : Rule :=
  ⟨"对未列为文物保护单位的，", false, .government, "所在地的县级人民政府", .decision, "划定必要的保护范围"⟩
theorem rule_0bc4ca759e9e_18 (e : Evidence) :
    review check_0bc4ca759e9e_18 e = .matched ↔ confirmed check_0bc4ca759e9e_18 e :=
  matched_iff check_0bc4ca759e9e_18 e
example : tests check_0bc4ca759e9e_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十六条（节选）　禁止在二十五度以上陡坡地和饮用水水源一级保护区的山坡地开垦种植农作物，具体范围由县级人民政府划定并公告。
明示承办与办理环节
-/
def check_2b2492101078_16 : Rule :=
  ⟨"禁止在二十五度以上陡坡地和饮用水水源一级保护区的山坡地开垦种植农作物，具体范围", false, .government, "县级人民政府", .decision, "划定并公告"⟩
theorem rule_2b2492101078_16 (e : Evidence) :
    review check_2b2492101078_16 e = .matched ↔ confirmed check_2b2492101078_16 e :=
  matched_iff check_2b2492101078_16 e
example : tests check_2b2492101078_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第十六条（节选）　水行政执法文书格式由省水行政主管部门统一制定。
明示承办与办理环节
-/
def check_5bae0adced72_16 : Rule :=
  ⟨"水行政执法文书格式", false, .department, "省水行政主管部门", .drafting, "统一制定"⟩
theorem rule_5bae0adced72_16 (e : Evidence) :
    review check_5bae0adced72_16 e = .matched ↔ confirmed check_5bae0adced72_16 e :=
  matched_iff check_5bae0adced72_16 e
example : tests check_5bae0adced72_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第二条（节选）　本条例所称防护林，是指以海岸为主线建立的人工森林植被为主体的综合森林生态防御体系，包括防风固沙林、农田防护林、水土保持林、水源涵养林、护岸护堤林、护路林，具体范围由省人民政府确定。
明示承办与办理环节
-/
def check_dadd7591e1dd_2 : Rule :=
  ⟨"本条例所称防护林，是指以海岸为主线建立的人工森林植被为主体的综合森林生态防御体系，包括防风固沙林、农田防护林、水土保持林、水源涵养林、护岸护堤林、护路林，具体范围", false, .government, "省人民政府", .decision, "确定"⟩
theorem rule_dadd7591e1dd_2 (e : Evidence) :
    review check_dadd7591e1dd_2 e = .matched ↔ confirmed check_dadd7591e1dd_2 e :=
  matched_iff check_dadd7591e1dd_2 e
example : tests check_dadd7591e1dd_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十五条（节选）　已批准使用的海域，海域使用权人超过一年未开发利用的，由县级以上地方人民政府海洋行政主管部门责令其开发利用；
明示承办与办理环节
-/
def check_5d90097a694d_25 : Rule :=
  ⟨"已批准使用的海域，海域使用权人超过一年未开发利用的，", false, .department, "县级以上地方人民政府海洋行政主管部门", .order, "责令其开发利用"⟩
theorem rule_5d90097a694d_25 (e : Evidence) :
    review check_5d90097a694d_25 e = .matched ↔ confirmed check_5d90097a694d_25 e :=
  matched_iff check_5d90097a694d_25 e
example : tests check_5d90097a694d_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十六条（节选）　海域使用补偿的具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_5d90097a694d_26 : Rule :=
  ⟨"海域使用补偿的具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_5d90097a694d_26 (e : Evidence) :
    review check_5d90097a694d_26 e = .matched ↔ confirmed check_5d90097a694d_26 e :=
  matched_iff check_5d90097a694d_26 e
example : tests check_5d90097a694d_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四条（节选）　县级以上地方人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
明示承办与办理环节
-/
def check_ef8e53219b83_4 : Rule :=
  ⟨"县级以上地方人民政府应急管理部门对本行政区域内的消防工作实施监督管理，并", false, .agency, "本级人民政府消防救援机构", .operation, "负责实施"⟩
theorem rule_ef8e53219b83_4 (e : Evidence) :
    review check_ef8e53219b83_4 e = .matched ↔ confirmed check_ef8e53219b83_4 e :=
  matched_iff check_ef8e53219b83_4 e
example : tests check_ef8e53219b83_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第十七条（节选）　协商不一致的，按照规划在先的原则，由县级以上地方人民政府协调解决；
明示承办与办理环节
-/
def check_e3195043a382_17 : Rule :=
  ⟨"协商不一致的，按照规划在先的原则，", false, .government, "县级以上地方人民政府", .response, "协调解决"⟩
theorem rule_e3195043a382_17 (e : Evidence) :
    review check_e3195043a382_17 e = .matched ↔ confirmed check_e3195043a382_17 e :=
  matched_iff check_e3195043a382_17 e
example : tests check_e3195043a382_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二十一条（节选）　逾期不进行生产或建设的，由地质矿产主管部门收回采矿权；
明示承办与办理环节
-/
def check_db10386e0afb_21 : Rule :=
  ⟨"逾期不进行生产或建设的，", false, .department, "地质矿产主管部门", .response, "收回采矿权"⟩
theorem rule_db10386e0afb_21 (e : Evidence) :
    review check_db10386e0afb_21 e = .matched ↔ confirmed check_db10386e0afb_21 e :=
  matched_iff check_db10386e0afb_21 e
example : tests check_db10386e0afb_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第十七条（节选）　不可移动红色文化遗存的所有权人和使用权人不明确的，由所在地的县级人民政府指定保护责任人。
明示承办与办理环节
-/
def check_3e274fecfd86_17 : Rule :=
  ⟨"不可移动红色文化遗存的所有权人和使用权人不明确的，", false, .government, "所在地的县级人民政府", .decision, "指定保护责任人"⟩
theorem rule_3e274fecfd86_17 (e : Evidence) :
    review check_3e274fecfd86_17 e = .matched ↔ confirmed check_3e274fecfd86_17 e :=
  matched_iff check_3e274fecfd86_17 e
example : tests check_3e274fecfd86_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第四十四条（节选）　房地产开发企业违反本条例第十七条规定，由县级以上地方人民政府住房和城乡建设主管部门责令限期改正；
明示承办与办理环节
-/
def check_86fe564a3c5e_44 : Rule :=
  ⟨"房地产开发企业违反本条例第十七条规定，", false, .department, "县级以上地方人民政府住房和城乡建设主管部门", .order, "责令限期改正"⟩
theorem rule_86fe564a3c5e_44 (e : Evidence) :
    review check_86fe564a3c5e_44 e = .matched ↔ confirmed check_86fe564a3c5e_44 e :=
  matched_iff check_86fe564a3c5e_44 e
example : tests check_86fe564a3c5e_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第二十五条（节选）　船闸岁修或者大修应当尽可能安排在运输淡季或者枯水期，确需停航维修的，船闸管理单位应当提前报所在地航道主管部门会同辖区海事管理机构批准，由辖区海事机构发布停航通告。
明示承办与办理环节
-/
def check_8279be21f511_25 : Rule :=
  ⟨"船闸岁修或者大修应当尽可能安排在运输淡季或者枯水期，确需停航维修的，船闸管理单位应当提前报所在地航道主管部门会同辖区海事管理机构批准，", false, .agency, "辖区海事机构", .publication, "发布停航通告"⟩
theorem rule_8279be21f511_25 (e : Evidence) :
    review check_8279be21f511_25 e = .matched ↔ confirmed check_8279be21f511_25 e :=
  matched_iff check_8279be21f511_25 e
example : tests check_8279be21f511_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第二十四条（节选）　行政执法辅助人员的具体管理办法由省人民政府另行规定。
明示承办与办理环节
-/
def check_10af3cef6da8_24 : Rule :=
  ⟨"行政执法辅助人员的具体管理办法", false, .government, "省人民政府", .decision, "另行规定"⟩
theorem rule_10af3cef6da8_24 (e : Evidence) :
    review check_10af3cef6da8_24 e = .matched ↔ confirmed check_10af3cef6da8_24 e :=
  matched_iff check_10af3cef6da8_24 e
example : tests check_10af3cef6da8_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三十三条（节选）　县级以上地方人民政府财政部门编制的本级决算草案，经本级人民政府审计机关审计后，报本级人民政府审定，由本级人民政府提请本级人大常委会审查和批准。
明示承办与办理环节
-/
def check_d4eef2272051_33 : Rule :=
  ⟨"县级以上地方人民政府财政部门编制的本级决算草案，经本级人民政府审计机关审计后，报本级人民政府审定，", false, .government, "本级人民政府", .submission, "提请本级人大常委会审查和批准"⟩
theorem rule_d4eef2272051_33 (e : Evidence) :
    review check_d4eef2272051_33 e = .matched ↔ confirmed check_d4eef2272051_33 e :=
  matched_iff check_d4eef2272051_33 e
example : tests check_d4eef2272051_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
