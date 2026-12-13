import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第七条（节选）　市人民代表大会及其常务委员会对事关本市经济社会发展和公众利益的重大立法事项，应当与政协委员、民主党派、工商联、无党派人士、人民团体和社会组织进行立法协商。
与字限定与同案行为核对
-/
def check_f9df89fcc933_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会对事关本市经济社会发展和公众利益的重大立法事项，", false, .withParty, "政协委员、民主党派、工商联、无党派人士、人民团体和社会组织", "进行", "立法协商"⟩
theorem rule_f9df89fcc933_7 (e : Evidence) :
    review check_f9df89fcc933_7 e = .matched ↔ confirmed check_f9df89fcc933_7 e :=
  matched_iff check_f9df89fcc933_7 e
example : tests check_f9df89fcc933_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第九条（节选）　市、县（市）区财政应当在预算中安排担保机构贷款担保风险补偿专项资金，
在字限定与同案行为核对
-/
def check_0463d0d9bf6c_9 : Rule :=
  ⟨"市、县（市）区财政", false, .setting, "预算中", "安排", "担保机构贷款担保风险补偿专项资金"⟩
theorem rule_0463d0d9bf6c_9 (e : Evidence) :
    review check_0463d0d9bf6c_9 e = .matched ↔ confirmed check_0463d0d9bf6c_9 e :=
  matched_iff check_0463d0d9bf6c_9 e
example : tests check_0463d0d9bf6c_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第二十四条（节选）　燃气经营者应当与燃气用户签订供气合同，
与字限定与同案行为核对
-/
def check_8474f0cee302_24 : Rule :=
  ⟨"燃气经营者", false, .withParty, "燃气用户", "签订", "供气合同"⟩
theorem rule_8474f0cee302_24 (e : Evidence) :
    review check_8474f0cee302_24 e = .matched ↔ confirmed check_8474f0cee302_24 e :=
  matched_iff check_8474f0cee302_24 e
example : tests check_8474f0cee302_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十七条（节选）　市、县（市）区文物行政主管部门应当对历史文化街区区域内的工业遗产类别文物进行详细调查，
对字限定与同案行为核对
-/
def check_217b2e9e0490_17 : Rule :=
  ⟨"市、县（市）区文物行政主管部门", false, .regarding, "历史文化街区区域内的工业遗产类别文物", "进行", "详细调查"⟩
theorem rule_217b2e9e0490_17 (e : Evidence) :
    review check_217b2e9e0490_17 e = .matched ↔ confirmed check_217b2e9e0490_17 e :=
  matched_iff check_217b2e9e0490_17 e
example : tests check_217b2e9e0490_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十九条（节选）　工业遗产保护责任人应当在遗产区域内醒目位置设立标志，
在字限定与同案行为核对
-/
def check_217b2e9e0490_19 : Rule :=
  ⟨"工业遗产保护责任人", false, .setting, "遗产区域内醒目位置", "设立", "标志"⟩
theorem rule_217b2e9e0490_19 (e : Evidence) :
    review check_217b2e9e0490_19 e = .matched ↔ confirmed check_217b2e9e0490_19 e :=
  matched_iff check_217b2e9e0490_19 e
example : tests check_217b2e9e0490_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第三十二条（节选）　教育部门、学校和有关社会团体应当将培养青少年志愿服务意识和能力纳入学校教育全过程。
将字限定与同案行为核对
-/
def check_984b0df7da74_32 : Rule :=
  ⟨"教育部门、学校和有关社会团体", false, .object, "培养青少年志愿服务意识和能力", "纳入", "学校教育全过程"⟩
theorem rule_984b0df7da74_32 (e : Evidence) :
    review check_984b0df7da74_32 e = .matched ↔ confirmed check_984b0df7da74_32 e :=
  matched_iff check_984b0df7da74_32 e
example : tests check_984b0df7da74_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第二十二条（节选）　热线主管部门可以与同级监察机关建立问题通报机制，
与字限定与同案行为核对
-/
def check_91d11344c4e4_22 : Rule :=
  ⟨"热线主管部门", true, .withParty, "同级监察机关", "建立", "问题通报机制"⟩
theorem rule_91d11344c4e4_22 (e : Evidence) :
    review check_91d11344c4e4_22 e = .matched ↔ confirmed check_91d11344c4e4_22 e :=
  matched_iff check_91d11344c4e4_22 e
example : tests check_91d11344c4e4_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十七条（节选）　市、县（市）区人民政府和企业事业组织应当为科学技术人员的合理流动创造环境和条件，
为字限定与同案行为核对
-/
def check_fa3276c16b72_37 : Rule :=
  ⟨"市、县（市）区人民政府和企业事业组织", false, .forParty, "科学技术人员的合理流动", "创造", "环境和条件"⟩
theorem rule_fa3276c16b72_37 (e : Evidence) :
    review check_fa3276c16b72_37 e = .matched ↔ confirmed check_fa3276c16b72_37 e :=
  matched_iff check_fa3276c16b72_37 e
example : tests check_fa3276c16b72_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十一条（节选）　供水企业、自建供水设施和房产管理单位及单位用户应当对水源工程、供水管网、用水设施、器具等加强维护和管理，
对字限定与同案行为核对
-/
def check_28f13bc2917b_21 : Rule :=
  ⟨"供水企业、自建供水设施和房产管理单位及单位用户", false, .regarding, "水源工程、供水管网、用水设施、器具等", "加强", "维护和管理"⟩
theorem rule_28f13bc2917b_21 (e : Evidence) :
    review check_28f13bc2917b_21 e = .matched ↔ confirmed check_28f13bc2917b_21 e :=
  matched_iff check_28f13bc2917b_21 e
example : tests check_28f13bc2917b_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第十七条（节选）　节能管理机构应当对重点用能设备实行定期监测，
对字限定与同案行为核对
-/
def check_8849bf7d82dd_17 : Rule :=
  ⟨"节能管理机构", false, .regarding, "重点用能设备", "实行", "定期监测"⟩
theorem rule_8849bf7d82dd_17 (e : Evidence) :
    review check_8849bf7d82dd_17 e = .matched ↔ confirmed check_8849bf7d82dd_17 e :=
  matched_iff check_8849bf7d82dd_17 e
example : tests check_8849bf7d82dd_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
