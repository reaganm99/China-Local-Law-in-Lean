import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第一条（节选）　为了维护水上交通秩序，预防和减少水上交通事故，保护人身、财产安全，根据《中华人民共和国内河交通安全管理条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2916068213cd_1 : Rule :=
  ⟨"维护水上交通秩序", "预防和减少水上交通事故", ["保护人身、财产安全"], (some "根据《中华人民共和国内河交通安全管理条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2916068213cd_1 (e : Evidence) :
    review check_2916068213cd_1 e = .allSupported ↔ aligned check_2916068213cd_1 e :=
  allSupported_iff check_2916068213cd_1 e
example : tests check_2916068213cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第一条（节选）　为了加强东江湖水环境保护，防止水污染，根据《中华人民共和国水污染防治法》及其他有关法律、行政法规，结合东江湖流域实际，制定本条例。
并列立法目的与制定依据
-/
def check_1194d1dd4b28_1 : Rule :=
  ⟨"加强东江湖水环境保护", "防止水污染", [], (some "根据《中华人民共和国水污染防治法》及其他有关法律、行政法规"), (some "结合东江湖流域实际")⟩
theorem rule_1194d1dd4b28_1 (e : Evidence) :
    review check_1194d1dd4b28_1 e = .allSupported ↔ aligned check_1194d1dd4b28_1 e :=
  allSupported_iff check_1194d1dd4b28_1 e
example : tests check_1194d1dd4b28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第一条（节选）　为加强中小学校、幼儿园规划和建设工作，促进教育事业健康发展，根据《中华人民共和国教育法》、《中华人民共和国义务教育法》、《中华人民共和国城乡规划法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8312104dc2c_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划和建设工作", "促进教育事业健康发展", [], (some "根据《中华人民共和国教育法》、《中华人民共和国义务教育法》、《中华人民共和国城乡规划法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a8312104dc2c_1 (e : Evidence) :
    review check_a8312104dc2c_1 e = .allSupported ↔ aligned check_a8312104dc2c_1 e :=
  allSupported_iff check_a8312104dc2c_1 e
example : tests check_a8312104dc2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第一条（节选）　为加强乡、民族乡、镇（以下简称乡镇）人民代表大会的工作和建设，保障乡镇人民代表大会依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42ec4a660a56_1 : Rule :=
  ⟨"加强乡、民族乡、镇（以下简称乡镇）人民代表大会的工作和建设", "保障乡镇人民代表大会依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律"), (some "结合本省实际")⟩
theorem rule_42ec4a660a56_1 (e : Evidence) :
    review check_42ec4a660a56_1 e = .allSupported ↔ aligned check_42ec4a660a56_1 e :=
  allSupported_iff check_42ec4a660a56_1 e
example : tests check_42ec4a660a56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第一条（节选）　为了加强交通建设工程质量与安全生产的监督管理，保障人民生命和财产安全，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_402b560b7c07_1 : Rule :=
  ⟨"加强交通建设工程质量与安全生产的监督管理", "保障人民生命和财产安全", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_402b560b7c07_1 (e : Evidence) :
    review check_402b560b7c07_1 e = .allSupported ↔ aligned check_402b560b7c07_1 e :=
  allSupported_iff check_402b560b7c07_1 e
example : tests check_402b560b7c07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第一条（节选）　为了培育和完善人力资源市场，规范人力资源市场活动，保护劳动者、用人单位和人力资源服务机构的合法权益，根据国家有关法律和行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_06004adb6b71_1 : Rule :=
  ⟨"培育和完善人力资源市场", "规范人力资源市场活动", ["保护劳动者、用人单位和人力资源服务机构的合法权益"], (some "根据国家有关法律和行政法规的规定"), (some "结合本省实际")⟩
theorem rule_06004adb6b71_1 (e : Evidence) :
    review check_06004adb6b71_1 e = .allSupported ↔ aligned check_06004adb6b71_1 e :=
  allSupported_iff check_06004adb6b71_1 e
example : tests check_06004adb6b71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，做好代表建议、批评和意见工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_78973d791531_1 : Rule :=
  ⟨"保障省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "做好代表建议、批评和意见工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合本省实际")⟩
theorem rule_78973d791531_1 (e : Evidence) :
    review check_78973d791531_1 e = .allSupported ↔ aligned check_78973d791531_1 e :=
  allSupported_iff check_78973d791531_1 e
example : tests check_78973d791531_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第一条（节选）　为了规范省人民代表大会常务委员会（以下简称常务委员会）的议事程序，提高议事质量和效率，保障常务委员会组成人员依法履行职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律的规定，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_6c4c3da238b9_1 : Rule :=
  ⟨"规范省人民代表大会常务委员会（以下简称常务委员会）的议事程序", "提高议事质量和效率", ["保障常务委员会组成人员依法履行职权"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律的规定"), (some "结合工作实际")⟩
theorem rule_6c4c3da238b9_1 (e : Evidence) :
    review check_6c4c3da238b9_1 e = .allSupported ↔ aligned check_6c4c3da238b9_1 e :=
  allSupported_iff check_6c4c3da238b9_1 e
example : tests check_6c4c3da238b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第一条（节选）　为了提高服务市场主体的质量和效率，增强要素支撑力度，维护市场主体合法权益，营造更加公平、透明、稳定、可预期的发展环境，激发市场活力和社会创造力，推动经济高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_383ee5cc2574_1 : Rule :=
  ⟨"提高服务市场主体的质量和效率", "增强要素支撑力度", ["维护市场主体合法权益", "营造更加公平、透明、稳定、可预期的发展环境", "激发市场活力和社会创造力", "推动经济高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_383ee5cc2574_1 (e : Evidence) :
    review check_383ee5cc2574_1 e = .allSupported ↔ aligned check_383ee5cc2574_1 e :=
  allSupported_iff check_383ee5cc2574_1 e
example : tests check_383ee5cc2574_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第一条（节选）　为了加强传统村落保护，传承优秀传统文化，合理利用传统村落资源，促进乡村振兴，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a313fc5eb6e1_1 : Rule :=
  ⟨"加强传统村落保护", "传承优秀传统文化", ["合理利用传统村落资源", "促进乡村振兴"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a313fc5eb6e1_1 (e : Evidence) :
    review check_a313fc5eb6e1_1 e = .allSupported ↔ aligned check_a313fc5eb6e1_1 e :=
  allSupported_iff check_a313fc5eb6e1_1 e
example : tests check_a313fc5eb6e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第一条（节选）　为了加强体育后备人才培养，提高竞技体育运动水平，促进体育事业高质量发展，根据《中华人民共和国体育法》以及其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0014102361e9_1 : Rule :=
  ⟨"加强体育后备人才培养", "提高竞技体育运动水平", ["促进体育事业高质量发展"], (some "根据《中华人民共和国体育法》以及其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0014102361e9_1 (e : Evidence) :
    review check_0014102361e9_1 e = .allSupported ↔ aligned check_0014102361e9_1 e :=
  allSupported_iff check_0014102361e9_1 e
example : tests check_0014102361e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第一条（节选）　为了加强体育经营活动管理，促进体育经营活动健康发展，根据《中华人民共和国体育法》的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_673dbdadd69f_1 : Rule :=
  ⟨"加强体育经营活动管理", "促进体育经营活动健康发展", [], (some "根据《中华人民共和国体育法》的规定"), (some "结合本省实际")⟩
theorem rule_673dbdadd69f_1 (e : Evidence) :
    review check_673dbdadd69f_1 e = .allSupported ↔ aligned check_673dbdadd69f_1 e :=
  allSupported_iff check_673dbdadd69f_1 e
example : tests check_673dbdadd69f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第一条（节选）　为了促进全民健身活动的开展，保障公民在全民健身活动中的合法权益，提高公民身体素质，根据《中华人民共和国体育法》、《全民健身条例》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b53a8b4113ec_1 : Rule :=
  ⟨"促进全民健身活动的开展", "保障公民在全民健身活动中的合法权益", ["提高公民身体素质"], (some "根据《中华人民共和国体育法》、《全民健身条例》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_b53a8b4113ec_1 (e : Evidence) :
    review check_b53a8b4113ec_1 e = .allSupported ↔ aligned check_b53a8b4113ec_1 e :=
  allSupported_iff check_b53a8b4113ec_1 e
example : tests check_b53a8b4113ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第一条（节选）　为加强农业机械管理，推进农业机械化，建设现代农业，促进农村经济发展，根据《中华人民共和国农业机械化促进法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_45a90e957fdf_1 : Rule :=
  ⟨"加强农业机械管理", "推进农业机械化", ["建设现代农业", "促进农村经济发展"], (some "根据《中华人民共和国农业机械化促进法》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_45a90e957fdf_1 (e : Evidence) :
    review check_45a90e957fdf_1 e = .allSupported ↔ aligned check_45a90e957fdf_1 e :=
  allSupported_iff check_45a90e957fdf_1 e
example : tests check_45a90e957fdf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第一条（节选）　为了保护和改善农业环境，防治农业环境污染，保证农产品质量安全，保障人体健康，促进农业可持续发展，根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0da9261f43f9_1 : Rule :=
  ⟨"保护和改善农业环境", "防治农业环境污染", ["保证农产品质量安全", "保障人体健康", "促进农业可持续发展"], (some "根据国家有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_0da9261f43f9_1 (e : Evidence) :
    review check_0da9261f43f9_1 e = .allSupported ↔ aligned check_0da9261f43f9_1 e :=
  allSupported_iff check_0da9261f43f9_1 e
example : tests check_0da9261f43f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第一条（节选）　为了规范和加强劳动和社会保障（以下称劳动保障）监察工作，维护劳动者的合法权益，根据《中华人民共和国劳动法》、国务院《劳动保障监察条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_869b89dc5a13_1 : Rule :=
  ⟨"规范和加强劳动和社会保障（以下称劳动保障）监察工作", "维护劳动者的合法权益", [], (some "根据《中华人民共和国劳动法》、国务院《劳动保障监察条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_869b89dc5a13_1 (e : Evidence) :
    review check_869b89dc5a13_1 e = .allSupported ↔ aligned check_869b89dc5a13_1 e :=
  allSupported_iff check_869b89dc5a13_1 e
example : tests check_869b89dc5a13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第一条（节选）　为了规范募捐，鼓励捐赠，保护捐赠人、受益人和募捐人的合法权益，促进公益事业发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_34028403cd11_1 : Rule :=
  ⟨"规范募捐", "鼓励捐赠", ["保护捐赠人、受益人和募捐人的合法权益", "促进公益事业发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_34028403cd11_1 (e : Evidence) :
    review check_34028403cd11_1 e = .allSupported ↔ aligned check_34028403cd11_1 e :=
  allSupported_iff check_34028403cd11_1 e
example : tests check_34028403cd11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第一条（节选）　为了加强和规范市辖区、不设区的市、县、自治县人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会的工作，推进基层民主法治建设，保证人民当家作主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_40e638a27259_1 : Rule :=
  ⟨"加强和规范市辖区、不设区的市、县、自治县人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会的工作", "推进基层民主法治建设", ["保证人民当家作主"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定"), (some "结合本省实际")⟩
theorem rule_40e638a27259_1 (e : Evidence) :
    review check_40e638a27259_1 e = .allSupported ↔ aligned check_40e638a27259_1 e :=
  allSupported_iff check_40e638a27259_1 e
example : tests check_40e638a27259_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第一条（节选）　为了保障本省县级以上人民代表大会常务委员会依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进依法治省，根据《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_937e2cef25da_1 : Rule :=
  ⟨"保障本省县级以上人民代表大会常务委员会依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治", "推进依法治省"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律的规定"), (some "结合本省实际")⟩
theorem rule_937e2cef25da_1 (e : Evidence) :
    review check_937e2cef25da_1 e = .allSupported ↔ aligned check_937e2cef25da_1 e :=
  allSupported_iff check_937e2cef25da_1 e
example : tests check_937e2cef25da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第一条（节选）　为了明确商品修理、更换、退货责任，保护消费者、经营者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》、《中华人民共和国消费者权益保护法》的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_4ca434741c2d_1 : Rule :=
  ⟨"明确商品修理、更换、退货责任", "保护消费者、经营者的合法权益", ["维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》、《中华人民共和国消费者权益保护法》的规定"), (some "结合本省实际")⟩
theorem rule_4ca434741c2d_1 (e : Evidence) :
    review check_4ca434741c2d_1 e = .allSupported ↔ aligned check_4ca434741c2d_1 e :=
  allSupported_iff check_4ca434741c2d_1 e
example : tests check_4ca434741c2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第一条（节选）　为了科学合理编制土地利用总体规划，保障土地利用总体规划的实施，根据《中华人民共和国土地管理法》（以下简称《土地管理法》）和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d17c1adf523_1 : Rule :=
  ⟨"科学合理编制土地利用总体规划", "保障土地利用总体规划的实施", [], (some "根据《中华人民共和国土地管理法》（以下简称《土地管理法》）和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_7d17c1adf523_1 (e : Evidence) :
    review check_7d17c1adf523_1 e = .allSupported ↔ aligned check_7d17c1adf523_1 e :=
  allSupported_iff check_7d17c1adf523_1 e
example : tests check_7d17c1adf523_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第一条（节选）　为了规范和促进土地开发整理工作，实现耕地占补平衡和耕地总量动态平衡，保障土地资源可持续利用，根据《中华人民共和国土地管理法》及相关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1cfac0445d67_1 : Rule :=
  ⟨"规范和促进土地开发整理工作", "实现耕地占补平衡和耕地总量动态平衡", ["保障土地资源可持续利用"], (some "根据《中华人民共和国土地管理法》及相关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1cfac0445d67_1 (e : Evidence) :
    review check_1cfac0445d67_1 e = .allSupported ↔ aligned check_1cfac0445d67_1 e :=
  allSupported_iff check_1cfac0445d67_1 e
example : tests check_1cfac0445d67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国立法法》和其他法律的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc8a9b27dd84_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和其他法律的有关规定"), (some "结合本省实际")⟩
theorem rule_fc8a9b27dd84_1 (e : Evidence) :
    review check_fc8a9b27dd84_1 e = .allSupported ↔ aligned check_fc8a9b27dd84_1 e :=
  allSupported_iff check_fc8a9b27dd84_1 e
example : tests check_fc8a9b27dd84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第一条（节选）　为了加强地方金融监督管理，规范地方金融组织及其业务活动，防范和化解金融风险，维护金融消费者合法权益，引导金融服务实体经济，促进地方金融健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3267d4dc36fb_1 : Rule :=
  ⟨"加强地方金融监督管理", "规范地方金融组织及其业务活动", ["防范和化解金融风险", "维护金融消费者合法权益", "引导金融服务实体经济", "促进地方金融健康发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3267d4dc36fb_1 (e : Evidence) :
    review check_3267d4dc36fb_1 e = .allSupported ↔ aligned check_3267d4dc36fb_1 e :=
  allSupported_iff check_3267d4dc36fb_1 e
example : tests check_3267d4dc36fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第一条（节选）　为了保护和改善地质环境，防治地质灾害，保护人民生命财产安全，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d18d4c4b1a83_1 : Rule :=
  ⟨"保护和改善地质环境", "防治地质灾害", ["保护人民生命财产安全"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d18d4c4b1a83_1 (e : Evidence) :
    review check_d18d4c4b1a83_1 e = .allSupported ↔ aligned check_d18d4c4b1a83_1 e :=
  allSupported_iff check_d18d4c4b1a83_1 e
example : tests check_d18d4c4b1a83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第一条（节选）　为加强城镇划拨土地使用权的管理，防止国有土地资产流失，发挥国有土地的经济效益，根据《中华人民共和国土地管理法》、《中华人民共和国城市房地产管理法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_76d5e200440f_1 : Rule :=
  ⟨"加强城镇划拨土地使用权的管理", "防止国有土地资产流失", ["发挥国有土地的经济效益"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国城市房地产管理法》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_76d5e200440f_1 (e : Evidence) :
    review check_76d5e200440f_1 e = .allSupported ↔ aligned check_76d5e200440f_1 e :=
  allSupported_iff check_76d5e200440f_1 e
example : tests check_76d5e200440f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第一条（节选）　为了做好我省大中型水库移民工作，维护移民的合法权益，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_154248f7cd84_1 : Rule :=
  ⟨"做好我省大中型水库移民工作", "维护移民的合法权益", [], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_154248f7cd84_1 (e : Evidence) :
    review check_154248f7cd84_1 e = .allSupported ↔ aligned check_154248f7cd84_1 e :=
  allSupported_iff check_154248f7cd84_1 e
example : tests check_154248f7cd84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据国务院《宗教事务条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_39a4b2aab65b_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据国务院《宗教事务条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_39a4b2aab65b_1 (e : Evidence) :
    review check_39a4b2aab65b_1 e = .allSupported ↔ aligned check_39a4b2aab65b_1 e :=
  allSupported_iff check_39a4b2aab65b_1 e
example : tests check_39a4b2aab65b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第一条（节选）　为了鼓励台湾同胞在本省投资，保护台湾同胞投资者合法权益，根据《中华人民共和国台湾同胞投资保护法》和其他相关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_48b801e6f720_1 : Rule :=
  ⟨"鼓励台湾同胞在本省投资", "保护台湾同胞投资者合法权益", [], (some "根据《中华人民共和国台湾同胞投资保护法》和其他相关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_48b801e6f720_1 (e : Evidence) :
    review check_48b801e6f720_1 e = .allSupported ↔ aligned check_48b801e6f720_1 e :=
  allSupported_iff check_48b801e6f720_1 e
example : tests check_48b801e6f720_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第一条（节选）　为了加强审计监督，维护财政经济秩序，促进廉政建设，保障国民经济健康发展，根据《中华人民共和国审计法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eea4adf1c38c_1 : Rule :=
  ⟨"加强审计监督", "维护财政经济秩序", ["促进廉政建设", "保障国民经济健康发展"], (some "根据《中华人民共和国审计法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_eea4adf1c38c_1 (e : Evidence) :
    review check_eea4adf1c38c_1 e = .allSupported ↔ aligned check_eea4adf1c38c_1 e :=
  allSupported_iff check_eea4adf1c38c_1 e
example : tests check_eea4adf1c38c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第一条（节选）　为了促进小型农田水利事业可持续发展，改善农业生产条件，提高农业综合生产能力，根据《中华人民共和国水法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1dfa1eef3b32_1 : Rule :=
  ⟨"促进小型农田水利事业可持续发展", "改善农业生产条件", ["提高农业综合生产能力"], (some "根据《中华人民共和国水法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_1dfa1eef3b32_1 (e : Evidence) :
    review check_1dfa1eef3b32_1 e = .allSupported ↔ aligned check_1dfa1eef3b32_1 e :=
  allSupported_iff check_1dfa1eef3b32_1 e
example : tests check_1dfa1eef3b32_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第一条（节选）　为了加强对崀山风景名胜区的管理，保护崀山风景名胜资源，根据有关法律、法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_a7a7aa1d3ac1_1 : Rule :=
  ⟨"加强对崀山风景名胜区的管理", "保护崀山风景名胜资源", [], (some "根据有关法律、法规的规定"), none⟩
theorem rule_a7a7aa1d3ac1_1 (e : Evidence) :
    review check_a7a7aa1d3ac1_1 e = .allSupported ↔ aligned check_a7a7aa1d3ac1_1 e :=
  allSupported_iff check_a7a7aa1d3ac1_1 e
example : tests check_a7a7aa1d3ac1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第一条（节选）　为了规范和加强工会劳动法律监督，维护职工合法权益，构建和谐劳动关系，促进经济社会发展，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e849a244c811_1 : Rule :=
  ⟨"规范和加强工会劳动法律监督", "维护职工合法权益", ["构建和谐劳动关系", "促进经济社会发展"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e849a244c811_1 (e : Evidence) :
    review check_e849a244c811_1 e = .allSupported ↔ aligned check_e849a244c811_1 e :=
  allSupported_iff check_e849a244c811_1 e
example : tests check_e849a244c811_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第一条（节选）　为维护建筑市场秩序，保障建筑经营活动当事人的合法权益，培育和发展建筑市场，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_67368b9b6757_1 : Rule :=
  ⟨"维护建筑市场秩序", "保障建筑经营活动当事人的合法权益", ["培育和发展建筑市场"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_67368b9b6757_1 (e : Evidence) :
    review check_67368b9b6757_1 e = .allSupported ↔ aligned check_67368b9b6757_1 e :=
  allSupported_iff check_67368b9b6757_1 e
example : tests check_67368b9b6757_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第一条（节选）　为了规范建设工程勘察设计(以下简称勘察设计)活动，加强对勘察设计的管理，确保勘察设计质量，提高建设工程投资效益，维护社会公共利益和公民生命财产安全，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a45e4edce13_1 : Rule :=
  ⟨"规范建设工程勘察设计(以下简称勘察设计)活动", "加强对勘察设计的管理", ["确保勘察设计质量", "提高建设工程投资效益", "维护社会公共利益和公民生命财产安全"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3a45e4edce13_1 (e : Evidence) :
    review check_3a45e4edce13_1 e = .allSupported ↔ aligned check_3a45e4edce13_1 e :=
  allSupported_iff check_3a45e4edce13_1 e
example : tests check_3a45e4edce13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第一条（节选）　为了规范建设工程监理活动，提高建设工程管理水平和投资效益，确保建设工程质量，根据《中华人民共和国建筑法》和其他法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_abcd02e455d4_1 : Rule :=
  ⟨"规范建设工程监理活动", "提高建设工程管理水平和投资效益", ["确保建设工程质量"], (some "根据《中华人民共和国建筑法》和其他法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_abcd02e455d4_1 (e : Evidence) :
    review check_abcd02e455d4_1 e = .allSupported ↔ aligned check_abcd02e455d4_1 e :=
  allSupported_iff check_abcd02e455d4_1 e
example : tests check_abcd02e455d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第一条（节选）　为了加强建设工程质量和安全生产的监督管理，保障人民生命和财产安全，根据《中华人民共和国建筑法》、《建设工程质量管理条例》、《建设工程安全生产管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7d028f60503_1 : Rule :=
  ⟨"加强建设工程质量和安全生产的监督管理", "保障人民生命和财产安全", [], (some "根据《中华人民共和国建筑法》、《建设工程质量管理条例》、《建设工程安全生产管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c7d028f60503_1 (e : Evidence) :
    review check_c7d028f60503_1 e = .allSupported ↔ aligned check_c7d028f60503_1 e :=
  allSupported_iff check_c7d028f60503_1 e
example : tests check_c7d028f60503_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第一条（节选）　为了深化开发区管理制度改革，规范开发区管理和服务，提升开发区运行效益，激发开发区的创新活力和内生动力，促进开发区高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_119c4f63454a_1 : Rule :=
  ⟨"深化开发区管理制度改革", "规范开发区管理和服务", ["提升开发区运行效益", "激发开发区的创新活力和内生动力", "促进开发区高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_119c4f63454a_1 (e : Evidence) :
    review check_119c4f63454a_1 e = .allSupported ↔ aligned check_119c4f63454a_1 e :=
  allSupported_iff check_119c4f63454a_1 e
example : tests check_119c4f63454a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第一条（节选）　为了鼓励和规范志愿服务活动，倡导奉献他人、提升自我的志愿服务理念，维护志愿者、志愿服务活动组织者和志愿服务对象的合法权益，推动志愿服务事业发展，促进和谐社会建设，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_5f2c037b88ce_1 : Rule :=
  ⟨"鼓励和规范志愿服务活动", "倡导奉献他人、提升自我的志愿服务理念", ["维护志愿者、志愿服务活动组织者和志愿服务对象的合法权益", "推动志愿服务事业发展", "促进和谐社会建设"], none, (some "结合本省实际")⟩
theorem rule_5f2c037b88ce_1 (e : Evidence) :
    review check_5f2c037b88ce_1 e = .allSupported ↔ aligned check_5f2c037b88ce_1 e :=
  allSupported_iff check_5f2c037b88ce_1 e
example : tests check_5f2c037b88ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《湖南省政府投资建设工程造价管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c82301900679b9256bc6
原文节选
第一条（节选）　为了合理确定和有效控制本省行政区域内政府投资建设工程造价，提高财政资金使用效益，根据有关法律和国务院《政府投资条例》的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_e135cb7ebf43_1 : Rule :=
  ⟨"合理确定和有效控制本省行政区域内政府投资建设工程造价", "提高财政资金使用效益", [], (some "根据有关法律和国务院《政府投资条例》的规定"), (some "结合本省实际")⟩
theorem rule_e135cb7ebf43_1 (e : Evidence) :
    review check_e135cb7ebf43_1 e = .allSupported ↔ aligned check_e135cb7ebf43_1 e :=
  allSupported_iff check_e135cb7ebf43_1 e
example : tests check_e135cb7ebf43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第一条（节选）　为了加强教育督导工作，促进教育事业发展，根据《中华人民共和国教育法》及其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_af5d1b19f8e4_1 : Rule :=
  ⟨"加强教育督导工作", "促进教育事业发展", [], (some "根据《中华人民共和国教育法》及其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_af5d1b19f8e4_1 (e : Evidence) :
    review check_af5d1b19f8e4_1 e = .allSupported ↔ aligned check_af5d1b19f8e4_1 e :=
  allSupported_iff check_af5d1b19f8e4_1 e
example : tests check_af5d1b19f8e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第一条（节选）　为了保障散居少数民族的合法权益，巩固和发展平等、团结、互助、和谐的社会主义民族关系，促进各民族交流交往交融，推动各民族共同繁荣发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f3a8252a692_1 : Rule :=
  ⟨"保障散居少数民族的合法权益", "巩固和发展平等、团结、互助、和谐的社会主义民族关系", ["促进各民族交流交往交融", "推动各民族共同繁荣发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1f3a8252a692_1 (e : Evidence) :
    review check_1f3a8252a692_1 e = .allSupported ↔ aligned check_1f3a8252a692_1 e :=
  allSupported_iff check_1f3a8252a692_1 e
example : tests check_1f3a8252a692_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第一条（节选）　为了推进数字产业化和产业数字化，促进数字经济与实体经济深度融合，完善数字经济治理体系，建设数字经济强省，加快发展新质生产力，推动经济高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2d46740049a_1 : Rule :=
  ⟨"推进数字产业化和产业数字化", "促进数字经济与实体经济深度融合", ["完善数字经济治理体系", "建设数字经济强省", "加快发展新质生产力", "推动经济高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c2d46740049a_1 (e : Evidence) :
    review check_c2d46740049a_1 e = .allSupported ↔ aligned check_c2d46740049a_1 e :=
  allSupported_iff check_c2d46740049a_1 e
example : tests check_c2d46740049a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第一条（节选）　为了保障林产品质量安全，维护公众健康，促进林产品科学利用和林业可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_476285bee129_1 : Rule :=
  ⟨"保障林产品质量安全", "维护公众健康", ["促进林产品科学利用和林业可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_476285bee129_1 (e : Evidence) :
    review check_476285bee129_1 e = .allSupported ↔ aligned check_476285bee129_1 e :=
  allSupported_iff check_476285bee129_1 e
example : tests check_476285bee129_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第一条（节选）　为了加强民用运输机场管理，促进民用运输机场建设和发展，保障安全运营，维护各方当事人的合法权益，根据《中华人民共和国民用航空法》、国务院《民用机场管理条例》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_98fe292538e0_1 : Rule :=
  ⟨"加强民用运输机场管理", "促进民用运输机场建设和发展", ["保障安全运营", "维护各方当事人的合法权益"], (some "根据《中华人民共和国民用航空法》、国务院《民用机场管理条例》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_98fe292538e0_1 (e : Evidence) :
    review check_98fe292538e0_1 e = .allSupported ↔ aligned check_98fe292538e0_1 e :=
  allSupported_iff check_98fe292538e0_1 e
example : tests check_98fe292538e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第一条（节选）　为了保护和改善水生态环境，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国长江保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dae270e2313d_1 : Rule :=
  ⟨"保护和改善水生态环境", "保障饮用水安全", ["维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国长江保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_dae270e2313d_1 (e : Evidence) :
    review check_dae270e2313d_1 e = .allSupported ↔ aligned check_dae270e2313d_1 e :=
  allSupported_iff check_dae270e2313d_1 e
example : tests check_dae270e2313d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第一条（节选）　为合理开发利用蕴藏在地表水、地下水中可以用于水力发电的能量资源（以下简称水能资源），实现水能资源可持续利用，根据《中华人民共和国水法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f565fc4ebdf5_1 : Rule :=
  ⟨"合理开发利用蕴藏在地表水、地下水中可以用于水力发电的能量资源（以下简称水能资源）", "实现水能资源可持续利用", [], (some "根据《中华人民共和国水法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_f565fc4ebdf5_1 (e : Evidence) :
    review check_f565fc4ebdf5_1 e = .allSupported ↔ aligned check_f565fc4ebdf5_1 e :=
  allSupported_iff check_f565fc4ebdf5_1 e
example : tests check_f565fc4ebdf5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第一条（节选）　为了加强对货物运输车辆超限超载的治理，保障公路完好、安全和畅通，保护人民生命和财产安全，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《中华人民共和国道路运输条例》、国务院《公路安全保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_58d2dc9e7847_1 : Rule :=
  ⟨"加强对货物运输车辆超限超载的治理", "保障公路完好、安全和畅通", ["保护人民生命和财产安全"], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《中华人民共和国道路运输条例》、国务院《公路安全保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_58d2dc9e7847_1 (e : Evidence) :
    review check_58d2dc9e7847_1 e = .allSupported ↔ aligned check_58d2dc9e7847_1 e :=
  allSupported_iff check_58d2dc9e7847_1 e
example : tests check_58d2dc9e7847_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第一条（节选）　为了保护和改善洞庭湖生态环境，保障经济社会可持续发展，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国生态环境法典》《中华人民共和国长江保护法》《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5d34d1941fb_1 : Rule :=
  ⟨"保护和改善洞庭湖生态环境", "保障经济社会可持续发展", ["推进生态文明建设", "促进人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国长江保护法》《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d5d34d1941fb_1 (e : Evidence) :
    review check_d5d34d1941fb_1 e = .allSupported ↔ aligned check_d5d34d1941fb_1 e :=
  allSupported_iff check_d5d34d1941fb_1 e
example : tests check_d5d34d1941fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第一条（节选）　为了加强洞庭湖区水利管理，改善生态环境，发挥河湖功能，根据有关法律、行政法规，结合洞庭湖区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef5783cf724e_1 : Rule :=
  ⟨"加强洞庭湖区水利管理", "改善生态环境", ["发挥河湖功能"], (some "根据有关法律、行政法规"), (some "结合洞庭湖区实际")⟩
theorem rule_ef5783cf724e_1 (e : Evidence) :
    review check_ef5783cf724e_1 e = .allSupported ↔ aligned check_ef5783cf724e_1 e :=
  allSupported_iff check_ef5783cf724e_1 e
example : tests check_ef5783cf724e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第一条（节选）　为了加强湘江保护，保障湘江流域生活、生产和生态用水安全，推进资源节约型和环境友好型社会建设，根据国家有关法律、行政法规，结合湘江流域实际，制定本条例。
并列立法目的与制定依据
-/
def check_e44140fc931c_1 : Rule :=
  ⟨"加强湘江保护", "保障湘江流域生活、生产和生态用水安全", ["推进资源节约型和环境友好型社会建设"], (some "根据国家有关法律、行政法规"), (some "结合湘江流域实际")⟩
theorem rule_e44140fc931c_1 (e : Evidence) :
    review check_e44140fc931c_1 e = .allSupported ↔ aligned check_e44140fc931c_1 e :=
  allSupported_iff check_e44140fc931c_1 e
example : tests check_e44140fc931c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第一条（节选）　为了加强爱国卫生工作，增强公民卫生意识，改善城乡环境卫生状况，提高公民生活质量和健康水平，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e37cac71110d_1 : Rule :=
  ⟨"加强爱国卫生工作", "增强公民卫生意识", ["改善城乡环境卫生状况", "提高公民生活质量和健康水平"], (some "根据国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_e37cac71110d_1 (e : Evidence) :
    review check_e37cac71110d_1 e = .allSupported ↔ aligned check_e37cac71110d_1 e :=
  allSupported_iff check_e37cac71110d_1 e
example : tests check_e37cac71110d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，营造良好的生活和工作环境，促进社会和谐稳定，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6cb45b649f8_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", ["营造良好的生活和工作环境", "促进社会和谐稳定"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f6cb45b649f8_1 (e : Evidence) :
    review check_f6cb45b649f8_1 e = .allSupported ↔ aligned check_f6cb45b649f8_1 e :=
  allSupported_iff check_f6cb45b649f8_1 e
example : tests check_f6cb45b649f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第一条（节选）　为了保护和改善环境，防治污染和其他公害，促进绿色发展，推进生态文明建设，满足人民日益增长的优美生态环境需要，根据《中华人民共和国环境保护法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42e9a6b7bb1e_1 : Rule :=
  ⟨"保护和改善环境", "防治污染和其他公害", ["促进绿色发展", "推进生态文明建设", "满足人民日益增长的优美生态环境需要"], (some "根据《中华人民共和国环境保护法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_42e9a6b7bb1e_1 (e : Evidence) :
    review check_42e9a6b7bb1e_1 e = .allSupported ↔ aligned check_42e9a6b7bb1e_1 e :=
  allSupported_iff check_42e9a6b7bb1e_1 e
example : tests check_42e9a6b7bb1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第一条（节选）　为了保护电力设施、保障正常的供用电秩序，维护社会公共利益和公共安全，根据《中华人民共和国电力法》、《电力设施保护条例》和《电力供应与使用条例》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bde946273f03_1 : Rule :=
  ⟨"保护电力设施、保障正常的供用电秩序", "维护社会公共利益和公共安全", [], (some "根据《中华人民共和国电力法》、《电力设施保护条例》和《电力供应与使用条例》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_bde946273f03_1 (e : Evidence) :
    review check_bde946273f03_1 e = .allSupported ↔ aligned check_bde946273f03_1 e :=
  allSupported_iff check_bde946273f03_1 e
example : tests check_bde946273f03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第一条（节选）　为了促进和规范矛盾纠纷多元预防化解工作，依法保障人民群众合法权益，提升社会治理水平，维护社会和谐稳定，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5972eb4140d5_1 : Rule :=
  ⟨"促进和规范矛盾纠纷多元预防化解工作", "依法保障人民群众合法权益", ["提升社会治理水平", "维护社会和谐稳定"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5972eb4140d5_1 (e : Evidence) :
    review check_5972eb4140d5_1 e = .allSupported ↔ aligned check_5972eb4140d5_1 e :=
  allSupported_iff check_5972eb4140d5_1 e
example : tests check_5972eb4140d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第一条（节选）　为了加强知识产权保护，激发全社会创新活力，推动知识产权强省建设，促进高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e35dfb48d30c_1 : Rule :=
  ⟨"加强知识产权保护", "激发全社会创新活力", ["推动知识产权强省建设", "促进高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e35dfb48d30c_1 (e : Evidence) :
    review check_e35dfb48d30c_1 e = .allSupported ↔ aligned check_e35dfb48d30c_1 e :=
  allSupported_iff check_e35dfb48d30c_1 e
example : tests check_e35dfb48d30c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第一条（节选）　为了发展矿业，加强矿产资源的勘查、开发利用和保护工作，保障社会主义现代化建设的当前和长远需要，根据《中华人民共和国矿产资源法》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f909db27834b_1 : Rule :=
  ⟨"发展矿业", "加强矿产资源的勘查、开发利用和保护工作", ["保障社会主义现代化建设的当前和长远需要"], (some "根据《中华人民共和国矿产资源法》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f909db27834b_1 (e : Evidence) :
    review check_f909db27834b_1 e = .allSupported ↔ aligned check_f909db27834b_1 e :=
  allSupported_iff check_f909db27834b_1 e
example : tests check_f909db27834b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第一条（节选）　为了加强社会保险基金监管，保障社会保险基金安全，维护参保人员合法权益，根据《中华人民共和国社会保险法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6201debd981a_1 : Rule :=
  ⟨"加强社会保险基金监管", "保障社会保险基金安全", ["维护参保人员合法权益"], (some "根据《中华人民共和国社会保险法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6201debd981a_1 (e : Evidence) :
    review check_6201debd981a_1 e = .allSupported ↔ aligned check_6201debd981a_1 e :=
  allSupported_iff check_6201debd981a_1 e
example : tests check_6201debd981a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第一条（节选）　为了规范社会信用监督管理，维护信用主体合法权益，推进社会信用体系建设，提高社会诚信意识和信用水平，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_891491d45673_1 : Rule :=
  ⟨"规范社会信用监督管理", "维护信用主体合法权益", ["推进社会信用体系建设", "提高社会诚信意识和信用水平"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_891491d45673_1 (e : Evidence) :
    review check_891491d45673_1 e = .allSupported ↔ aligned check_891491d45673_1 e :=
  allSupported_iff check_891491d45673_1 e
example : tests check_891491d45673_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第一条（节选）　为了促进科学技术进步，发挥科学技术协会在科学技术进步工作中的作用，维护科学技术协会的合法权益，根据宪法、科学技术进步法和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd3023166bb4_1 : Rule :=
  ⟨"促进科学技术进步", "发挥科学技术协会在科学技术进步工作中的作用", ["维护科学技术协会的合法权益"], (some "根据宪法、科学技术进步法和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_fd3023166bb4_1 (e : Evidence) :
    review check_fd3023166bb4_1 e = .allSupported ↔ aligned check_fd3023166bb4_1 e :=
  allSupported_iff check_fd3023166bb4_1 e
example : tests check_fd3023166bb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第一条（节选）　为了加强科学技术普及工作，提高公民的科学文化素质，促进经济发展和社会进步，根据《中华人民共和国科学技术进步法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b78ca03ad620_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民的科学文化素质", ["促进经济发展和社会进步"], (some "根据《中华人民共和国科学技术进步法》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_b78ca03ad620_1 (e : Evidence) :
    review check_b78ca03ad620_1 e = .allSupported ↔ aligned check_b78ca03ad620_1 e :=
  allSupported_iff check_b78ca03ad620_1 e
example : tests check_b78ca03ad620_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省秸秆综合利用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0571e86607c76
原文节选
第一条（节选）　为了提高秸秆综合利用水平，规范露天焚烧秸秆，防治大气污染，根据有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_021985285fb8_1 : Rule :=
  ⟨"提高秸秆综合利用水平", "规范露天焚烧秸秆", ["防治大气污染"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_021985285fb8_1 (e : Evidence) :
    review check_021985285fb8_1 e = .allSupported ↔ aligned check_021985285fb8_1 e :=
  allSupported_iff check_021985285fb8_1 e
example : tests check_021985285fb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第一条（节选）　为了保护和提高耕地质量，确保粮食及其他农产品数量和质量安全,促进农业可持续发展，根据《中华人民共和国农业法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_76716ab7445e_1 : Rule :=
  ⟨"保护和提高耕地质量", "确保粮食及其他农产品数量和质量安全,促进农业可持续发展", [], (some "根据《中华人民共和国农业法》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_76716ab7445e_1 (e : Evidence) :
    review check_76716ab7445e_1 e = .allSupported ↔ aligned check_76716ab7445e_1 e :=
  allSupported_iff check_76716ab7445e_1 e
example : tests check_76716ab7445e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第一条（节选）　为了发挥职工代表大会的作用，维护职工的合法权益，促进企业、事业单位以及其他组织的健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea90f1dccf19_1 : Rule :=
  ⟨"发挥职工代表大会的作用", "维护职工的合法权益", ["促进企业、事业单位以及其他组织的健康发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ea90f1dccf19_1 (e : Evidence) :
    review check_ea90f1dccf19_1 e = .allSupported ↔ aligned check_ea90f1dccf19_1 e :=
  allSupported_iff check_ea90f1dccf19_1 e
example : tests check_ea90f1dccf19_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第一条（节选）　为了预防、控制和消灭血吸虫病，保障人体健康、动物健康和公共卫生，促进经济社会发展，根据国家有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d70a33be870_1 : Rule :=
  ⟨"预防、控制和消灭血吸虫病", "保障人体健康、动物健康和公共卫生", ["促进经济社会发展"], (some "根据国家有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1d70a33be870_1 (e : Evidence) :
    review check_1d70a33be870_1 e = .allSupported ↔ aligned check_1d70a33be870_1 e :=
  allSupported_iff check_1d70a33be870_1 e
example : tests check_1d70a33be870_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第一条（节选）　为加强行政事业性收费管理，维护国家利益，保护自然人、法人和其他组织的合法权益，根据法律、法规的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e36a742b807_1 : Rule :=
  ⟨"加强行政事业性收费管理", "维护国家利益", ["保护自然人、法人和其他组织的合法权益"], (some "根据法律、法规的有关规定"), (some "结合本省实际")⟩
theorem rule_0e36a742b807_1 (e : Evidence) :
    review check_0e36a742b807_1 e = .allSupported ↔ aligned check_0e36a742b807_1 e :=
  allSupported_iff check_0e36a742b807_1 e
example : tests check_0e36a742b807_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第一条（节选）　为加强行政执法工作，保障法律、法规、规章的正确实施，促进行政执法机关依法行使职权，保护公民、法人和其他组织的合法权益，维护社会秩序和公共利益，根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_012111d661a3_1 : Rule :=
  ⟨"加强行政执法工作", "保障法律、法规、规章的正确实施", ["促进行政执法机关依法行使职权", "保护公民、法人和其他组织的合法权益", "维护社会秩序和公共利益"], (some "根据国家有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_012111d661a3_1 (e : Evidence) :
    review check_012111d661a3_1 e = .allSupported ↔ aligned check_012111d661a3_1 e :=
  allSupported_iff check_012111d661a3_1 e
example : tests check_012111d661a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第一条（节选）　为了加强行政执法监督工作，全面推进严格规范公正文明执法，推进法治政府建设，保障公民、法人和其他组织的合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2212b37bff8f_1 : Rule :=
  ⟨"加强行政执法监督工作", "全面推进严格规范公正文明执法", ["推进法治政府建设", "保障公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2212b37bff8f_1 (e : Evidence) :
    review check_2212b37bff8f_1 e = .allSupported ↔ aligned check_2212b37bff8f_1 e :=
  allSupported_iff check_2212b37bff8f_1 e
example : tests check_2212b37bff8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第一条（节选）　为了加强规范性文件的备案审查工作，维护国家法制统一，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c926628545b_1 : Rule :=
  ⟨"加强规范性文件的备案审查工作", "维护国家法制统一", [], (some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定"), (some "结合本省实际")⟩
theorem rule_2c926628545b_1 (e : Evidence) :
    review check_2c926628545b_1 e = .allSupported ↔ aligned check_2c926628545b_1 e :=
  allSupported_iff check_2c926628545b_1 e
example : tests check_2c926628545b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第一条（节选）　为了规范财政监督，维护财经秩序，保障财政资金安全规范有效使用，根据《中华人民共和国预算法》、《财政违法行为处罚处分条例》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_08176057a61a_1 : Rule :=
  ⟨"规范财政监督", "维护财经秩序", ["保障财政资金安全规范有效使用"], (some "根据《中华人民共和国预算法》、《财政违法行为处罚处分条例》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_08176057a61a_1 (e : Evidence) :
    review check_08176057a61a_1 e = .allSupported ↔ aligned check_08176057a61a_1 e :=
  allSupported_iff check_08176057a61a_1 e
example : tests check_08176057a61a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业高质量发展，根据《中华人民共和国道路运输条例》和其他法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64b038802951_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "促进道路运输业高质量发展"], (some "根据《中华人民共和国道路运输条例》和其他法律、行政法规"), (some "结合本省实际")⟩
theorem rule_64b038802951_1 (e : Evidence) :
    review check_64b038802951_1 e = .allSupported ↔ aligned check_64b038802951_1 e :=
  allSupported_iff check_64b038802951_1 e
example : tests check_64b038802951_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路安全畅通，保护人民生命财产安全，根据《中华人民共和国铁路法》、国务院《铁路安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae299a7a036a_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路安全畅通", ["保护人民生命财产安全"], (some "根据《中华人民共和国铁路法》、国务院《铁路安全管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ae299a7a036a_1 (e : Evidence) :
    review check_ae299a7a036a_1 e = .allSupported ↔ aligned check_ae299a7a036a_1 e :=
  allSupported_iff check_ae299a7a036a_1 e
example : tests check_ae299a7a036a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第一条（节选）　为了加强雷电灾害防御（以下简称防雷）工作，保护人民生命财产和公共安全，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b42ffe59787e_1 : Rule :=
  ⟨"加强雷电灾害防御（以下简称防雷）工作", "保护人民生命财产和公共安全", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b42ffe59787e_1 (e : Evidence) :
    review check_b42ffe59787e_1 e = .allSupported ↔ aligned check_b42ffe59787e_1 e :=
  allSupported_iff check_b42ffe59787e_1 e
example : tests check_b42ffe59787e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第一条（节选）　为了规范非税收入征收、管理和支出，保护缴纳义务人的合法权益，健全公共财政职能，提高财政收入质量，保障和促进经济社会发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3755dbfc8d0_1 : Rule :=
  ⟨"规范非税收入征收、管理和支出", "保护缴纳义务人的合法权益", ["健全公共财政职能", "提高财政收入质量", "保障和促进经济社会发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a3755dbfc8d0_1 (e : Evidence) :
    review check_a3755dbfc8d0_1 e = .allSupported ↔ aligned check_a3755dbfc8d0_1 e :=
  allSupported_iff check_a3755dbfc8d0_1 e
example : tests check_a3755dbfc8d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第一条（节选）　为了加强韶山风景名胜区管理，有效保护和合理利用韶山风景名胜资源，发挥韶山革命纪念地和爱国主义教育基地的作用，根据有关法律、行政法规的规定，结合韶山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0810c7e216df_1 : Rule :=
  ⟨"加强韶山风景名胜区管理", "有效保护和合理利用韶山风景名胜资源", ["发挥韶山革命纪念地和爱国主义教育基地的作用"], (some "根据有关法律、行政法规的规定"), (some "结合韶山风景名胜区实际")⟩
theorem rule_0810c7e216df_1 (e : Evidence) :
    review check_0810c7e216df_1 e = .allSupported ↔ aligned check_0810c7e216df_1 e :=
  allSupported_iff check_0810c7e216df_1 e
example : tests check_0810c7e216df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第一条（节选）　为了加强对风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c502569772d_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5c502569772d_1 (e : Evidence) :
    review check_5c502569772d_1 e = .allSupported ↔ aligned check_5c502569772d_1 e :=
  allSupported_iff check_5c502569772d_1 e
example : tests check_5c502569772d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护人民群众身体健康，根据《中华人民共和国生态环境法典》《中华人民共和国水法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f37370784f9c_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护人民群众身体健康"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_f37370784f9c_1 (e : Evidence) :
    review check_f37370784f9c_1 e = .allSupported ↔ aligned check_f37370784f9c_1 e :=
  allSupported_iff check_f37370784f9c_1 e
example : tests check_f37370784f9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第一条（节选）　为了促进高新技术发展，提高自主创新能力，发挥高新技术在国民经济和社会发展中的重要作用，根据《中华人民共和国科学技术进步法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_416b856e0530_1 : Rule :=
  ⟨"促进高新技术发展", "提高自主创新能力", ["发挥高新技术在国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国科学技术进步法》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_416b856e0530_1 (e : Evidence) :
    review check_416b856e0530_1 e = .allSupported ↔ aligned check_416b856e0530_1 e :=
  allSupported_iff check_416b856e0530_1 e
example : tests check_416b856e0530_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第一条（节选）　为了加强高速公路建设和管理，保障高速公路的建设质量、高效运营和安全畅通，提升高速公路服务水平，维护高速公路经营者和使用者的合法权益，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d85874de50f2_1 : Rule :=
  ⟨"加强高速公路建设和管理", "保障高速公路的建设质量、高效运营和安全畅通", ["提升高速公路服务水平", "维护高速公路经营者和使用者的合法权益"], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d85874de50f2_1 (e : Evidence) :
    review check_d85874de50f2_1 e = .allSupported ↔ aligned check_d85874de50f2_1 e :=
  allSupported_iff check_d85874de50f2_1 e
example : tests check_d85874de50f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
