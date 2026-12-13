import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十二条（节选）　丽江古城内的街、巷、门应当按照历史状况及功能原样进行维护、修缮。
义务限定核对·依据或标准
-/
def check_94c6a4fb732b_12 : Rule :=
  ⟨"丽江古城内的街、巷、门应当", .basis, "按照历史状况及功能原样进行维护、修缮"⟩
theorem rule_94c6a4fb732b_12 (e : Evidence) :
    (review check_94c6a4fb732b_12 e = .matched ↔
      e.scope check_94c6a4fb732b_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_94c6a4fb732b_12.conduct = .yes ∧ e.qualification check_94c6a4fb732b_12.aspect check_94c6a4fb732b_12.conduct = .yes) ∧
    (review check_94c6a4fb732b_12 e = .wrongQualification ↔
      e.scope check_94c6a4fb732b_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_94c6a4fb732b_12.conduct = .yes ∧ e.qualification check_94c6a4fb732b_12.aspect check_94c6a4fb732b_12.conduct = .no) :=
  outcomes check_94c6a4fb732b_12 e
example : tests check_94c6a4fb732b_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十条（节选）　代表提出议案，领衔代表应当向参加联名附议的代表分别提供议案文本，经附议人认真审阅议案后签名附议。
义务限定核对·接收方
-/
def check_e9109e2158a0_10 : Rule :=
  ⟨"代表提出议案，领衔代表应当", .recipient, "向参加联名附议的代表分别提供议案文本，经附议人认真审阅议案后签名附议"⟩
theorem rule_e9109e2158a0_10 (e : Evidence) :
    (review check_e9109e2158a0_10 e = .matched ↔
      e.scope check_e9109e2158a0_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_e9109e2158a0_10.conduct = .yes ∧ e.qualification check_e9109e2158a0_10.aspect check_e9109e2158a0_10.conduct = .yes) ∧
    (review check_e9109e2158a0_10 e = .wrongQualification ↔
      e.scope check_e9109e2158a0_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_e9109e2158a0_10.conduct = .yes ∧ e.qualification check_e9109e2158a0_10.aspect check_e9109e2158a0_10.conduct = .no) :=
  outcomes check_e9109e2158a0_10 e
example : tests check_e9109e2158a0_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十九条（节选）　省人民代表大会代表10人以上联名提出的议案，经主席团决定不列入本次会议议程的，交付省人民代表大会有关的专门委员会审议或者常务委员会有关的工作委员会研究，有关的委员会应当于当年的11月前审议或者研究完毕，答复提案人，并向省人民代表大会常务委员会提出报告。
义务限定核对·时间地点或场合
-/
def check_b8a7c30951b7_39 : Rule :=
  ⟨"省人民代表大会代表10人以上联名提出的议案，经主席团决定不列入本次会议议程的，交付省人民代表大会有关的专门委员会审议或者常务委员会有关的工作委员会研究，有关的委员会应当", .occasion, "于当年的11月前审议或者研究完毕，答复提案人，并向省人民代表大会常务委员会提出报告"⟩
theorem rule_b8a7c30951b7_39 (e : Evidence) :
    (review check_b8a7c30951b7_39 e = .matched ↔
      e.scope check_b8a7c30951b7_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8a7c30951b7_39.conduct = .yes ∧ e.qualification check_b8a7c30951b7_39.aspect check_b8a7c30951b7_39.conduct = .yes) ∧
    (review check_b8a7c30951b7_39 e = .wrongQualification ↔
      e.scope check_b8a7c30951b7_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8a7c30951b7_39.conduct = .yes ∧ e.qualification check_b8a7c30951b7_39.aspect check_b8a7c30951b7_39.conduct = .no) :=
  outcomes check_b8a7c30951b7_39 e
example : tests check_b8a7c30951b7_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第十四条（节选）　评估结果应当作为考核信息化工作的重要依据。
义务限定核对·用途限定
-/
def check_e153af2ce67c_14 : Rule :=
  ⟨"评估结果应当", .purpose, "作为考核信息化工作的重要依据"⟩
theorem rule_e153af2ce67c_14 (e : Evidence) :
    (review check_e153af2ce67c_14 e = .matched ↔
      e.scope check_e153af2ce67c_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_e153af2ce67c_14.conduct = .yes ∧ e.qualification check_e153af2ce67c_14.aspect check_e153af2ce67c_14.conduct = .yes) ∧
    (review check_e153af2ce67c_14 e = .wrongQualification ↔
      e.scope check_e153af2ce67c_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_e153af2ce67c_14.conduct = .yes ∧ e.qualification check_e153af2ce67c_14.aspect check_e153af2ce67c_14.conduct = .no) :=
  outcomes check_e153af2ce67c_14 e
example : tests check_e153af2ce67c_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第三十一条（节选）　公共图书馆开放时间应当符合国家和省有关标准，满足社会公众需要。
义务限定核对·依据或标准
-/
def check_3da02191aee0_31 : Rule :=
  ⟨"公共图书馆开放时间应当", .basis, "符合国家和省有关标准，满足社会公众需要"⟩
theorem rule_3da02191aee0_31 (e : Evidence) :
    (review check_3da02191aee0_31 e = .matched ↔
      e.scope check_3da02191aee0_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_3da02191aee0_31.conduct = .yes ∧ e.qualification check_3da02191aee0_31.aspect check_3da02191aee0_31.conduct = .yes) ∧
    (review check_3da02191aee0_31 e = .wrongQualification ↔
      e.scope check_3da02191aee0_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_3da02191aee0_31.conduct = .yes ∧ e.qualification check_3da02191aee0_31.aspect check_3da02191aee0_31.conduct = .no) :=
  outcomes check_3da02191aee0_31 e
example : tests check_3da02191aee0_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第三十四条（节选）　公共图书馆应当通过其网站或者其他方式，将本馆的馆址、联系方式、馆藏文献信息目录、服务内容、服务开展情况、开放时间、借阅规则、收费项目及标准、投诉方式等信息向社会公开。
义务限定核对·行为方式
-/
def check_3da02191aee0_34 : Rule :=
  ⟨"公共图书馆应当", .means, "通过其网站或者其他方式，将本馆的馆址、联系方式、馆藏文献信息目录、服务内容、服务开展情况、开放时间、借阅规则、收费项目及标准、投诉方式等信息向社会公开"⟩
theorem rule_3da02191aee0_34 (e : Evidence) :
    (review check_3da02191aee0_34 e = .matched ↔
      e.scope check_3da02191aee0_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_3da02191aee0_34.conduct = .yes ∧ e.qualification check_3da02191aee0_34.aspect check_3da02191aee0_34.conduct = .yes) ∧
    (review check_3da02191aee0_34 e = .wrongQualification ↔
      e.scope check_3da02191aee0_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_3da02191aee0_34.conduct = .yes ∧ e.qualification check_3da02191aee0_34.aspect check_3da02191aee0_34.conduct = .no) :=
  outcomes check_3da02191aee0_34 e
example : tests check_3da02191aee0_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十二条（节选）　农村公路应当根据国家和本省制定的技术标准，结合本行政区域的实际情况和经济条件进行建设。
义务限定核对·依据或标准
-/
def check_d68e3d3cfcfe_12 : Rule :=
  ⟨"农村公路应当", .basis, "根据国家和本省制定的技术标准，结合本行政区域的实际情况和经济条件进行建设"⟩
theorem rule_d68e3d3cfcfe_12 (e : Evidence) :
    (review check_d68e3d3cfcfe_12 e = .matched ↔
      e.scope check_d68e3d3cfcfe_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_d68e3d3cfcfe_12.conduct = .yes ∧ e.qualification check_d68e3d3cfcfe_12.aspect check_d68e3d3cfcfe_12.conduct = .yes) ∧
    (review check_d68e3d3cfcfe_12 e = .wrongQualification ↔
      e.scope check_d68e3d3cfcfe_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_d68e3d3cfcfe_12.conduct = .yes ∧ e.qualification check_d68e3d3cfcfe_12.aspect check_d68e3d3cfcfe_12.conduct = .no) :=
  outcomes check_d68e3d3cfcfe_12 e
example : tests check_d68e3d3cfcfe_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第二条（节选）　在本省行政区域内，从事园艺植物新品种的引进、繁育、生产、经营、转让和合作交流等活动，必须遵守本条例。
义务限定核对·依据或标准
-/
def check_d5fb545428a6_2 : Rule :=
  ⟨"在本省行政区域内，从事园艺植物新品种的引进、繁育、生产、经营、转让和合作交流等活动，必须", .basis, "遵守本条例"⟩
theorem rule_d5fb545428a6_2 (e : Evidence) :
    (review check_d5fb545428a6_2 e = .matched ↔
      e.scope check_d5fb545428a6_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_d5fb545428a6_2.conduct = .yes ∧ e.qualification check_d5fb545428a6_2.aspect check_d5fb545428a6_2.conduct = .yes) ∧
    (review check_d5fb545428a6_2 e = .wrongQualification ↔
      e.scope check_d5fb545428a6_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_d5fb545428a6_2.conduct = .yes ∧ e.qualification check_d5fb545428a6_2.aspect check_d5fb545428a6_2.conduct = .no) :=
  outcomes check_d5fb545428a6_2 e
example : tests check_d5fb545428a6_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第六十五条（节选）　撤职案应当以书面形式提出，写明撤职的对象和理由，并提供有关材料。
义务限定核对·行为方式
-/
def check_3bc990566fe4_65 : Rule :=
  ⟨"撤职案应当", .means, "以书面形式提出，写明撤职的对象和理由，并提供有关材料"⟩
theorem rule_3bc990566fe4_65 (e : Evidence) :
    (review check_3bc990566fe4_65 e = .matched ↔
      e.scope check_3bc990566fe4_65.context = .yes ∧ e.linked = .yes ∧
      e.action check_3bc990566fe4_65.conduct = .yes ∧ e.qualification check_3bc990566fe4_65.aspect check_3bc990566fe4_65.conduct = .yes) ∧
    (review check_3bc990566fe4_65 e = .wrongQualification ↔
      e.scope check_3bc990566fe4_65.context = .yes ∧ e.linked = .yes ∧
      e.action check_3bc990566fe4_65.conduct = .yes ∧ e.qualification check_3bc990566fe4_65.aspect check_3bc990566fe4_65.conduct = .no) :=
  outcomes check_3bc990566fe4_65 e
example : tests check_3bc990566fe4_65 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第四十三条（节选）　上级人民政府和民族自治地方应当在人才工作专项资金中设立少数民族人才培训专款，加强民族自治地方少数民族管理人才、技术人才和乡土人才的培养。
义务限定核对·时间地点或场合
-/
def check_f6470282491c_43 : Rule :=
  ⟨"上级人民政府和民族自治地方应当", .occasion, "在人才工作专项资金中设立少数民族人才培训专款，加强民族自治地方少数民族管理人才、技术人才和乡土人才的培养"⟩
theorem rule_f6470282491c_43 (e : Evidence) :
    (review check_f6470282491c_43 e = .matched ↔
      e.scope check_f6470282491c_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_f6470282491c_43.conduct = .yes ∧ e.qualification check_f6470282491c_43.aspect check_f6470282491c_43.conduct = .yes) ∧
    (review check_f6470282491c_43 e = .wrongQualification ↔
      e.scope check_f6470282491c_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_f6470282491c_43.conduct = .yes ∧ e.qualification check_f6470282491c_43.aspect check_f6470282491c_43.conduct = .no) :=
  outcomes check_f6470282491c_43 e
example : tests check_f6470282491c_43 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十四条（节选）　修建铁路、公路、水工程，开办矿山企业、电力企业和其他大中型企业，以及个体采矿，必须依照《水土保持法》和《实施条例》的规定，实行水土保持方案审查制度，具体报批办法依照国家的有关规定执行。
义务限定核对·依据或标准
-/
def check_0ce113956418_14 : Rule :=
  ⟨"修建铁路、公路、水工程，开办矿山企业、电力企业和其他大中型企业，以及个体采矿，必须", .basis, "依照《水土保持法》和《实施条例》的规定，实行水土保持方案审查制度，具体报批办法依照国家的有关规定执行"⟩
theorem rule_0ce113956418_14 (e : Evidence) :
    (review check_0ce113956418_14 e = .matched ↔
      e.scope check_0ce113956418_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ce113956418_14.conduct = .yes ∧ e.qualification check_0ce113956418_14.aspect check_0ce113956418_14.conduct = .yes) ∧
    (review check_0ce113956418_14 e = .wrongQualification ↔
      e.scope check_0ce113956418_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ce113956418_14.conduct = .yes ∧ e.qualification check_0ce113956418_14.aspect check_0ce113956418_14.conduct = .no) :=
  outcomes check_0ce113956418_14 e
example : tests check_0ce113956418_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十五条（节选）　有线电视网和无线转播站应当把最佳频率和频道用于完整传送或者转播中央和省的第一套广播电视节目。
义务限定核对·处置对象
-/
def check_729dd2e81900_15 : Rule :=
  ⟨"有线电视网和无线转播站应当", .subjectMatter, "把最佳频率和频道用于完整传送或者转播中央和省的第一套广播电视节目"⟩
theorem rule_729dd2e81900_15 (e : Evidence) :
    (review check_729dd2e81900_15 e = .matched ↔
      e.scope check_729dd2e81900_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_729dd2e81900_15.conduct = .yes ∧ e.qualification check_729dd2e81900_15.aspect check_729dd2e81900_15.conduct = .yes) ∧
    (review check_729dd2e81900_15 e = .wrongQualification ↔
      e.scope check_729dd2e81900_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_729dd2e81900_15.conduct = .yes ∧ e.qualification check_729dd2e81900_15.aspect check_729dd2e81900_15.conduct = .no) :=
  outcomes check_729dd2e81900_15 e
example : tests check_729dd2e81900_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第十三条（节选）　建设工程勘察、设计招标投标应当在住房城乡建设行政主管部门或者有关部门监督下进行。
义务限定核对·时间地点或场合
-/
def check_15849bb47fa9_13 : Rule :=
  ⟨"建设工程勘察、设计招标投标应当", .occasion, "在住房城乡建设行政主管部门或者有关部门监督下进行"⟩
theorem rule_15849bb47fa9_13 (e : Evidence) :
    (review check_15849bb47fa9_13 e = .matched ↔
      e.scope check_15849bb47fa9_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_15849bb47fa9_13.conduct = .yes ∧ e.qualification check_15849bb47fa9_13.aspect check_15849bb47fa9_13.conduct = .yes) ∧
    (review check_15849bb47fa9_13 e = .wrongQualification ↔
      e.scope check_15849bb47fa9_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_15849bb47fa9_13.conduct = .yes ∧ e.qualification check_15849bb47fa9_13.aspect check_15849bb47fa9_13.conduct = .no) :=
  outcomes check_15849bb47fa9_13 e
example : tests check_15849bb47fa9_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十九条（节选）　建设工程初步设计审批文件应当对工程建设的规模、标准、使用性质、主要工艺与设备、总图运输、公用辅助设计、生产及生活建筑面积、安全要求、环境保护、工程投资、节能减排、抗震设防等方面提出具体明确的书面意见。
义务限定核对·所涉对象
-/
def check_15849bb47fa9_29 : Rule :=
  ⟨"建设工程初步设计审批文件应当", .target, "对工程建设的规模、标准、使用性质、主要工艺与设备、总图运输、公用辅助设计、生产及生活建筑面积、安全要求、环境保护、工程投资、节能减排、抗震设防等方面提出具体明确的书面意见"⟩
theorem rule_15849bb47fa9_29 (e : Evidence) :
    (review check_15849bb47fa9_29 e = .matched ↔
      e.scope check_15849bb47fa9_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_15849bb47fa9_29.conduct = .yes ∧ e.qualification check_15849bb47fa9_29.aspect check_15849bb47fa9_29.conduct = .yes) ∧
    (review check_15849bb47fa9_29 e = .wrongQualification ↔
      e.scope check_15849bb47fa9_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_15849bb47fa9_29.conduct = .yes ∧ e.qualification check_15849bb47fa9_29.aspect check_15849bb47fa9_29.conduct = .no) :=
  outcomes check_15849bb47fa9_29 e
example : tests check_15849bb47fa9_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第十四条（节选）　建设工程竣工结算应当根据批准的初步设计及其概算、建设工程合同的约定、批准的设计变更和竣工结算编制办法进行编制。
义务限定核对·依据或标准
-/
def check_1822cd00a144_14 : Rule :=
  ⟨"建设工程竣工结算应当", .basis, "根据批准的初步设计及其概算、建设工程合同的约定、批准的设计变更和竣工结算编制办法进行编制"⟩
theorem rule_1822cd00a144_14 (e : Evidence) :
    (review check_1822cd00a144_14 e = .matched ↔
      e.scope check_1822cd00a144_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_1822cd00a144_14.conduct = .yes ∧ e.qualification check_1822cd00a144_14.aspect check_1822cd00a144_14.conduct = .yes) ∧
    (review check_1822cd00a144_14 e = .wrongQualification ↔
      e.scope check_1822cd00a144_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_1822cd00a144_14.conduct = .yes ∧ e.qualification check_1822cd00a144_14.aspect check_1822cd00a144_14.conduct = .no) :=
  outcomes check_1822cd00a144_14 e
example : tests check_1822cd00a144_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十四条（节选）　选举大会会场的监票人、唱票人、计票人应当在当日内核对选举大会会场和投票站的选票，公开唱票和计票。
义务限定核对·时间地点或场合
-/
def check_b17795a7fa49_24 : Rule :=
  ⟨"选举大会会场的监票人、唱票人、计票人应当", .occasion, "在当日内核对选举大会会场和投票站的选票，公开唱票和计票"⟩
theorem rule_b17795a7fa49_24 (e : Evidence) :
    (review check_b17795a7fa49_24 e = .matched ↔
      e.scope check_b17795a7fa49_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_b17795a7fa49_24.conduct = .yes ∧ e.qualification check_b17795a7fa49_24.aspect check_b17795a7fa49_24.conduct = .yes) ∧
    (review check_b17795a7fa49_24 e = .wrongQualification ↔
      e.scope check_b17795a7fa49_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_b17795a7fa49_24.conduct = .yes ∧ e.qualification check_b17795a7fa49_24.aspect check_b17795a7fa49_24.conduct = .no) :=
  outcomes check_b17795a7fa49_24 e
example : tests check_b17795a7fa49_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第四条（节选）　民族乡应当坚持科学发展观，自力更生，艰苦创业，因地制宜地发展经济、教育、科技、文化、卫生和体育等各项事业，促进社会主义物质文明、政治文明和精神文明协调发展。
义务限定核对·原则要求
-/
def check_31b103bfedbe_4 : Rule :=
  ⟨"民族乡应当", .principle, "坚持科学发展观，自力更生，艰苦创业，因地制宜地发展经济、教育、科技、文化、卫生和体育等各项事业，促进社会主义物质文明、政治文明和精神文明协调发展"⟩
theorem rule_31b103bfedbe_4 (e : Evidence) :
    (review check_31b103bfedbe_4 e = .matched ↔
      e.scope check_31b103bfedbe_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_31b103bfedbe_4.conduct = .yes ∧ e.qualification check_31b103bfedbe_4.aspect check_31b103bfedbe_4.conduct = .yes) ∧
    (review check_31b103bfedbe_4 e = .wrongQualification ↔
      e.scope check_31b103bfedbe_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_31b103bfedbe_4.conduct = .yes ∧ e.qualification check_31b103bfedbe_4.aspect check_31b103bfedbe_4.conduct = .no) :=
  outcomes check_31b103bfedbe_4 e
example : tests check_31b103bfedbe_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第二十五条（节选）　绿色发展区应当通过完善生态制度、维护生态安全、优化生态环境，加大城镇、村庄规划建设管控力度，优化文化旅游、生态产业布局，发展绿色经济。
义务限定核对·行为方式
-/
def check_73344a18beca_25 : Rule :=
  ⟨"绿色发展区应当", .means, "通过完善生态制度、维护生态安全、优化生态环境，加大城镇、村庄规划建设管控力度，优化文化旅游、生态产业布局，发展绿色经济"⟩
theorem rule_73344a18beca_25 (e : Evidence) :
    (review check_73344a18beca_25 e = .matched ↔
      e.scope check_73344a18beca_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_73344a18beca_25.conduct = .yes ∧ e.qualification check_73344a18beca_25.aspect check_73344a18beca_25.conduct = .yes) ∧
    (review check_73344a18beca_25 e = .wrongQualification ↔
      e.scope check_73344a18beca_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_73344a18beca_25.conduct = .yes ∧ e.qualification check_73344a18beca_25.aspect check_73344a18beca_25.conduct = .no) :=
  outcomes check_73344a18beca_25 e
example : tests check_73344a18beca_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第三条（节选）　矛盾纠纷多元化解应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的工作体制，统筹优化资源配置，畅通诉求表达渠道，依法开展矛盾纠纷化解工作。
义务限定核对·原则要求
-/
def check_107e7062defb_3 : Rule :=
  ⟨"矛盾纠纷多元化解应当", .principle, "坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的工作体制，统筹优化资源配置，畅通诉求表达渠道，依法开展矛盾纠纷化解工作"⟩
theorem rule_107e7062defb_3 (e : Evidence) :
    (review check_107e7062defb_3 e = .matched ↔
      e.scope check_107e7062defb_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_107e7062defb_3.conduct = .yes ∧ e.qualification check_107e7062defb_3.aspect check_107e7062defb_3.conduct = .yes) ∧
    (review check_107e7062defb_3 e = .wrongQualification ↔
      e.scope check_107e7062defb_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_107e7062defb_3.conduct = .yes ∧ e.qualification check_107e7062defb_3.aspect check_107e7062defb_3.conduct = .no) :=
  outcomes check_107e7062defb_3 e
example : tests check_107e7062defb_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第二十六条（节选）　赤水河流域河道采砂应当依法取得县级以上人民政府水行政部门的许可。
义务限定核对·依据或标准
-/
def check_b8ffb56a6d1d_26 : Rule :=
  ⟨"赤水河流域河道采砂应当", .basis, "依法取得县级以上人民政府水行政部门的许可"⟩
theorem rule_b8ffb56a6d1d_26 (e : Evidence) :
    (review check_b8ffb56a6d1d_26 e = .matched ↔
      e.scope check_b8ffb56a6d1d_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8ffb56a6d1d_26.conduct = .yes ∧ e.qualification check_b8ffb56a6d1d_26.aspect check_b8ffb56a6d1d_26.conduct = .yes) ∧
    (review check_b8ffb56a6d1d_26 e = .wrongQualification ↔
      e.scope check_b8ffb56a6d1d_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_b8ffb56a6d1d_26.conduct = .yes ∧ e.qualification check_b8ffb56a6d1d_26.aspect check_b8ffb56a6d1d_26.conduct = .no) :=
  outcomes check_b8ffb56a6d1d_26 e
example : tests check_b8ffb56a6d1d_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第二十一条（节选）　双方首席代表，每年至少应当向职工代表大会或者职工大会报告一次集体合同的履行情况。
义务限定核对·接收方
-/
def check_400fe869816a_21 : Rule :=
  ⟨"双方首席代表，每年至少应当", .recipient, "向职工代表大会或者职工大会报告一次集体合同的履行情况"⟩
theorem rule_400fe869816a_21 (e : Evidence) :
    (review check_400fe869816a_21 e = .matched ↔
      e.scope check_400fe869816a_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_400fe869816a_21.conduct = .yes ∧ e.qualification check_400fe869816a_21.aspect check_400fe869816a_21.conduct = .yes) ∧
    (review check_400fe869816a_21 e = .wrongQualification ↔
      e.scope check_400fe869816a_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_400fe869816a_21.conduct = .yes ∧ e.qualification check_400fe869816a_21.aspect check_400fe869816a_21.conduct = .no) :=
  outcomes check_400fe869816a_21 e
example : tests check_400fe869816a_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第二十五条（节选）　风景名胜区内的野生动植物应当依法保护。
义务限定核对·依据或标准
-/
def check_4527826d65d0_25 : Rule :=
  ⟨"风景名胜区内的野生动植物应当", .basis, "依法保护"⟩
theorem rule_4527826d65d0_25 (e : Evidence) :
    (review check_4527826d65d0_25 e = .matched ↔
      e.scope check_4527826d65d0_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_4527826d65d0_25.conduct = .yes ∧ e.qualification check_4527826d65d0_25.aspect check_4527826d65d0_25.conduct = .yes) ∧
    (review check_4527826d65d0_25 e = .wrongQualification ↔
      e.scope check_4527826d65d0_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_4527826d65d0_25.conduct = .yes ∧ e.qualification check_4527826d65d0_25.aspect check_4527826d65d0_25.conduct = .no) :=
  outcomes check_4527826d65d0_25 e
example : tests check_4527826d65d0_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
