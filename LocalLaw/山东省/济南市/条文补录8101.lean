import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第十三条（节选）　市人大常委会应当对提请讨论、决定的重大事项进行合法性审查，
对字限定与同案行为核对
-/
def check_a7862a613140_13 : Rule :=
  ⟨"市人大常委会", false, .regarding, "提请讨论、决定的重大事项", "进行", "合法性审查"⟩
theorem rule_a7862a613140_13 (e : Evidence) :
    review check_a7862a613140_13 e = .matched ↔ confirmed check_a7862a613140_13 e :=
  matched_iff check_a7862a613140_13 e
example : tests check_a7862a613140_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第十四条（节选）　市、区县人民政府和有关部门应当对符合规定的残疾儿童优先开展康复救助，
对字限定与同案行为核对
-/
def check_1f90cda263ef_14 : Rule :=
  ⟨"市、区县人民政府和有关部门", false, .regarding, "符合规定的残疾儿童优先", "开展", "康复救助"⟩
theorem rule_1f90cda263ef_14 (e : Evidence) :
    review check_1f90cda263ef_14 e = .matched ↔ confirmed check_1f90cda263ef_14 e :=
  matched_iff check_1f90cda263ef_14 e
example : tests check_1f90cda263ef_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第三十九条（节选）　名泉保护主管部门应当对名泉泉池、泉渠及人文景观实施巡查，
对字限定与同案行为核对
-/
def check_c423a8a4710f_39 : Rule :=
  ⟨"名泉保护主管部门", false, .regarding, "名泉泉池、泉渠及人文景观", "实施", "巡查"⟩
theorem rule_c423a8a4710f_39 (e : Evidence) :
    review check_c423a8a4710f_39 e = .matched ↔ confirmed check_c423a8a4710f_39 e :=
  matched_iff check_c423a8a4710f_39 e
example : tests check_c423a8a4710f_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第四十条（节选）　水行政主管部门应当对泉水补给区保护范围内的河道水系保护情况进行巡查，
对字限定与同案行为核对
-/
def check_c423a8a4710f_40 : Rule :=
  ⟨"水行政主管部门", false, .regarding, "泉水补给区保护范围内的河道水系保护情况", "进行", "巡查"⟩
theorem rule_c423a8a4710f_40 (e : Evidence) :
    review check_c423a8a4710f_40 e = .matched ↔ confirmed check_c423a8a4710f_40 e :=
  matched_iff check_c423a8a4710f_40 e
example : tests check_c423a8a4710f_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第二十三条（节选）　提出地名有偿冠名的申请人，应当向市、县（市）民政部门提供地名有偿冠名申请书和拟冠名地名分析报告、合法有效的资金信用证明、营业执照、法定代表人证明书。
向字限定与同案行为核对
-/
def check_d29f06259dff_23 : Rule :=
  ⟨"提出地名有偿冠名的申请人，", false, .toward, "市、县（市）民政部门", "提供", "地名有偿冠名申请书和拟冠名地名分析报告、合法有效的资金信用证明、营业执照、法定代表人证明书"⟩
theorem rule_d29f06259dff_23 (e : Evidence) :
    review check_d29f06259dff_23 e = .matched ↔ confirmed check_d29f06259dff_23 e :=
  matched_iff check_d29f06259dff_23 e
example : tests check_d29f06259dff_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六十四条（节选）　市人民代表大会常务委员会法制工作机构可以对有关具体问题的地方性法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_c6e29f0666d5_64 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关具体问题的地方性法规询问", "进行", "研究予以答复"⟩
theorem rule_c6e29f0666d5_64 (e : Evidence) :
    review check_c6e29f0666d5_64 e = .matched ↔ confirmed check_c6e29f0666d5_64 e :=
  matched_iff check_c6e29f0666d5_64 e
example : tests check_c6e29f0666d5_64 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_c6e29f0666d5_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_c6e29f0666d5_68 (e : Evidence) :
    review check_c6e29f0666d5_68 e = .matched ↔ confirmed check_c6e29f0666d5_68 e :=
  matched_iff check_c6e29f0666d5_68 e
example : tests check_c6e29f0666d5_68 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第十一条（节选）　新建、改建、扩建市政、公用基础设施工程地下管线，建设单位应当对其地下管线专业图进行整理完善，
对字限定与同案行为核对
-/
def check_5c7b1c73ca37_11 : Rule :=
  ⟨"新建、改建、扩建市政、公用基础设施工程地下管线，建设单位", false, .regarding, "其地下管线专业图", "进行", "整理完善"⟩
theorem rule_5c7b1c73ca37_11 (e : Evidence) :
    review check_5c7b1c73ca37_11 e = .matched ↔ confirmed check_5c7b1c73ca37_11 e :=
  matched_iff check_5c7b1c73ca37_11 e
example : tests check_5c7b1c73ca37_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第三十三条（节选）　城市轨道交通经营单位应当为检查维护提供便利。
为字限定与同案行为核对
-/
def check_43b306a64e48_33 : Rule :=
  ⟨"城市轨道交通经营单位", false, .forParty, "检查维护", "提供", "便利"⟩
theorem rule_43b306a64e48_33 (e : Evidence) :
    review check_43b306a64e48_33 e = .matched ↔ confirmed check_43b306a64e48_33 e :=
  matched_iff check_43b306a64e48_33 e
example : tests check_43b306a64e48_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第七条（节选）　企业、事业单位、机关、社会团体和其他组织应当对职工参加和组织工会给予支持，
对字限定与同案行为核对
-/
def check_8565113714bb_7 : Rule :=
  ⟨"企业、事业单位、机关、社会团体和其他组织", false, .regarding, "职工参加和组织工会", "给予", "支持"⟩
theorem rule_8565113714bb_7 (e : Evidence) :
    review check_8565113714bb_7 e = .matched ↔ confirmed check_8565113714bb_7 e :=
  matched_iff check_8565113714bb_7 e
example : tests check_8565113714bb_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第十九条（节选）　需要志愿服务的个人或者单位可以向志愿服务组织提出申请。
向字限定与同案行为核对
-/
def check_11dc18d790f9_19 : Rule :=
  ⟨"需要志愿服务的个人或者单位", true, .toward, "志愿服务组织", "提出", "申请"⟩
theorem rule_11dc18d790f9_19 (e : Evidence) :
    review check_11dc18d790f9_19 e = .matched ↔ confirmed check_11dc18d790f9_19 e :=
  matched_iff check_11dc18d790f9_19 e
example : tests check_11dc18d790f9_19 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十七条（节选）　市、区县人民政府相关部门应当对数字经济领域的新技术、新产业、新业态、新模式实行包容审慎监管。
对字限定与同案行为核对
-/
def check_bc4d8377eac5_57 : Rule :=
  ⟨"市、区县人民政府相关部门", false, .regarding, "数字经济领域的新技术、新产业、新业态、新模式", "实行", "包容审慎监管"⟩
theorem rule_bc4d8377eac5_57 (e : Evidence) :
    review check_bc4d8377eac5_57 e = .matched ↔ confirmed check_bc4d8377eac5_57 e :=
  matched_iff check_bc4d8377eac5_57 e
example : tests check_bc4d8377eac5_57 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十三条（节选）　水土保持方案应当对生产建设项目可能造成的水土流失进行预测，
对字限定与同案行为核对
-/
def check_3c9b7394c1ce_13 : Rule :=
  ⟨"水土保持方案", false, .regarding, "生产建设项目可能造成的水土流失", "进行", "预测"⟩
theorem rule_3c9b7394c1ce_13 (e : Evidence) :
    review check_3c9b7394c1ce_13 e = .matched ↔ confirmed check_3c9b7394c1ce_13 e :=
  matched_iff check_3c9b7394c1ce_13 e
example : tests check_3c9b7394c1ce_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
