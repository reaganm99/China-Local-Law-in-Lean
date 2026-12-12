import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第十三条（节选）　民营科技企业进行研究开发和生产所需的特殊生产资料，有关部门应当按照规定供给。
明示办理依据核对
-/
def check_dbcb42a5546b_13 : Rule :=
  ⟨"民营科技企业进行研究开发和生产所需的特殊生产资料，有关部门应当", false, "按照规定", "供给", .rules, false⟩
theorem rule_dbcb42a5546b_13 (e : Evidence) :
    review check_dbcb42a5546b_13 e = .met ↔ observed check_dbcb42a5546b_13 e :=
  met_iff check_dbcb42a5546b_13 e
example : tests check_dbcb42a5546b_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第三十一条（节选）　年满十六周岁至依法享受养老保险待遇，有劳动能力、就业要求，处于失业状态的城乡劳动者，可以按照有关规定在常住地、户籍地、参保地或者就业地的公共就业服务机构进行失业登记。
可选办理依据核对
-/
def check_c4e74e50d9c5_31 : Rule :=
  ⟨"年满十六周岁至依法享受养老保险待遇，有劳动能力、就业要求，处于失业状态的城乡劳动者，可以", true, "按照有关规定", "在常住地、户籍地、参保地或者就业地的公共就业服务机构进行失业登记", .rules, false⟩
theorem rule_c4e74e50d9c5_31 (e : Evidence) :
    review check_c4e74e50d9c5_31 e = .met ↔ observed check_c4e74e50d9c5_31 e :=
  met_iff check_c4e74e50d9c5_31 e
example : tests check_c4e74e50d9c5_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十六条（节选）　广播电台、电视台、有线广播电视站应当按照规定完整地转播中央和省广播电台、电视台的第一套节目。
明示办理依据核对
-/
def check_ea0cb3dc4372_36 : Rule :=
  ⟨"广播电台、电视台、有线广播电视站应当", false, "按照规定", "完整地转播中央和省广播电台、电视台的第一套节目", .rules, false⟩
theorem rule_ea0cb3dc4372_36 (e : Evidence) :
    review check_ea0cb3dc4372_36 e = .met ↔ observed check_ea0cb3dc4372_36 e :=
  met_iff check_ea0cb3dc4372_36 e
example : tests check_ea0cb3dc4372_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第五十四条（节选）　单位和个人有权向住房和城乡建设主管部门和其他有关部门投诉、举报建筑市场违法行为，接到投诉、举报的部门应当按照职责依法处理。
明示办理依据核对
-/
def check_7e283fb819b8_54 : Rule :=
  ⟨"单位和个人有权向住房和城乡建设主管部门和其他有关部门投诉、举报建筑市场违法行为，接到投诉、举报的部门应当", false, "按照职责", "依法处理", .division, false⟩
theorem rule_7e283fb819b8_54 (e : Evidence) :
    review check_7e283fb819b8_54 e = .met ↔ observed check_7e283fb819b8_54 e :=
  met_iff check_7e283fb819b8_54 e
example : tests check_7e283fb819b8_54 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第五条（节选）　建设工程的行政领导责任人，建设单位、项目法人(以下统称建设单位)的主管责任人，勘察、设计、施工、监理等单位的法定代表人，应当按照各自的职责对其经手的工程质量负终身责任。
明示办理依据核对
-/
def check_904001405ac8_5 : Rule :=
  ⟨"建设工程的行政领导责任人，建设单位、项目法人(以下统称建设单位)的主管责任人，勘察、设计、施工、监理等单位的法定代表人，应当", false, "按照各自的职责", "对其经手的工程质量负终身责任", .division, false⟩
theorem rule_904001405ac8_5 (e : Evidence) :
    review check_904001405ac8_5 e = .met ↔ observed check_904001405ac8_5 e :=
  met_iff check_904001405ac8_5 e
example : tests check_904001405ac8_5 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第十五条（节选）　征收单位应当按照规定将征收的政府非税收入缴入国库、财政专户或者财政汇缴结算账户，
明示办理依据核对
-/
def check_f9862573d194_15 : Rule :=
  ⟨"征收单位应当", false, "按照规定", "将征收的政府非税收入缴入国库、财政专户或者财政汇缴结算账户", .rules, false⟩
theorem rule_f9862573d194_15 (e : Evidence) :
    review check_f9862573d194_15 e = .met ↔ observed check_f9862573d194_15 e :=
  met_iff check_f9862573d194_15 e
example : tests check_f9862573d194_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十三条（节选）　行政执法机关在办理行政执法案件过程中，对涉嫌构成犯罪的案件，涉案财物应当按照规定随案移送相关监察机关、司法机关。
明示办理依据核对
-/
def check_7a7a9e3bc31f_13 : Rule :=
  ⟨"行政执法机关在办理行政执法案件过程中，对涉嫌构成犯罪的案件，涉案财物应当", false, "按照规定", "随案移送相关监察机关、司法机关", .rules, false⟩
theorem rule_7a7a9e3bc31f_13 (e : Evidence) :
    review check_7a7a9e3bc31f_13 e = .met ↔ observed check_7a7a9e3bc31f_13 e :=
  met_iff check_7a7a9e3bc31f_13 e
example : tests check_7a7a9e3bc31f_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第二十九条（节选）　鼓励和支持符合有关规定的企业根据国家职业等级标准，结合生产服务实际，对本企业职工的技能水平进行自主考核评价，可以按照规定颁发职业资格等证书。
可选办理依据核对
-/
def check_04015588d653_29 : Rule :=
  ⟨"鼓励和支持符合有关规定的企业根据国家职业等级标准，结合生产服务实际，对本企业职工的技能水平进行自主考核评价，可以", true, "按照规定", "颁发职业资格等证书", .rules, false⟩
theorem rule_04015588d653_29 (e : Evidence) :
    review check_04015588d653_29 e = .met ↔ observed check_04015588d653_29 e :=
  met_iff check_04015588d653_29 e
example : tests check_04015588d653_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十九条（节选）　强制检定计量器具应当按规定限期使用，
明示办理依据核对
-/
def check_12406aee531a_19 : Rule :=
  ⟨"强制检定计量器具应当", false, "按规定", "限期使用", .rules, false⟩
theorem rule_12406aee531a_19 (e : Evidence) :
    review check_12406aee531a_19 e = .met ↔ observed check_12406aee531a_19 e :=
  met_iff check_12406aee531a_19 e
example : tests check_12406aee531a_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第四十七条（节选）　县级以上人民政府交通运输主管部门应当按照规定加强道路运输车辆达标核查管理，
明示办理依据核对
-/
def check_aaf8dcfed04b_47 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门应当", false, "按照规定", "加强道路运输车辆达标核查管理", .rules, false⟩
theorem rule_aaf8dcfed04b_47 (e : Evidence) :
    review check_aaf8dcfed04b_47 e = .met ↔ observed check_aaf8dcfed04b_47 e :=
  met_iff check_aaf8dcfed04b_47 e
example : tests check_aaf8dcfed04b_47 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第五条（节选）　省人民政府发展改革、财政、自然资源等有关部门和高速公路沿线各级人民政府应当按照各自职责，在投资主体进入、招标投标、土地征收和使用以及施工保障等方面，
明示办理依据核对
-/
def check_36a9e4726305_5 : Rule :=
  ⟨"省人民政府发展改革、财政、自然资源等有关部门和高速公路沿线各级人民政府应当", false, "按照各自职责", "在投资主体进入、招标投标、土地征收和使用以及施工保障等方面", .division, false⟩
theorem rule_36a9e4726305_5 (e : Evidence) :
    review check_36a9e4726305_5 e = .met ↔ observed check_36a9e4726305_5 e :=
  met_iff check_36a9e4726305_5 e
example : tests check_36a9e4726305_5 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十五条（节选）　黄河防汛抢险动用国家储备物资，应当按照规定权限调拨。
明示办理依据核对
-/
def check_ae42efeacc0d_35 : Rule :=
  ⟨"黄河防汛抢险动用国家储备物资，应当", false, "按照规定权限", "调拨", .power, false⟩
theorem rule_ae42efeacc0d_35 (e : Evidence) :
    review check_ae42efeacc0d_35 e = .met ↔ observed check_ae42efeacc0d_35 e :=
  met_iff check_ae42efeacc0d_35 e
example : tests check_ae42efeacc0d_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十三条（节选）　加大创新平台载体建设力度，对承担国家级重大创新平台载体及其分支机构建设任务的单位，省人民政府有关部门、自主创新示范区所在地省辖市人民政府以及管理委员会应当按照规定给予奖励或者补助。
明示办理依据核对
-/
def check_031ee4911312_23 : Rule :=
  ⟨"加大创新平台载体建设力度，对承担国家级重大创新平台载体及其分支机构建设任务的单位，省人民政府有关部门、自主创新示范区所在地省辖市人民政府以及管理委员会应当", false, "按照规定", "给予奖励或者补助", .rules, false⟩
theorem rule_031ee4911312_23 (e : Evidence) :
    review check_031ee4911312_23 e = .met ↔ observed check_031ee4911312_23 e :=
  met_iff check_031ee4911312_23 e
example : tests check_031ee4911312_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十二条（节选）　自主创新示范区内创新能力强、人才智力密集的单位，可以按照有关规定自主开展高级职称评审。
可选办理依据核对
-/
def check_031ee4911312_42 : Rule :=
  ⟨"自主创新示范区内创新能力强、人才智力密集的单位，可以", true, "按照有关规定", "自主开展高级职称评审", .rules, false⟩
theorem rule_031ee4911312_42 (e : Evidence) :
    review check_031ee4911312_42 e = .met ↔ observed check_031ee4911312_42 e :=
  met_iff check_031ee4911312_42 e
example : tests check_031ee4911312_42 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
