import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十五条（节选）　行政机关对企业的监督检查应当依法进行，提高监督检查实效。
义务限定核对·依据或标准
-/
def check_375bd5577111_15 : Rule :=
  ⟨"行政机关对企业的监督检查应当", .basis, "依法进行，提高监督检查实效"⟩
theorem rule_375bd5577111_15 (e : Evidence) :
    (review check_375bd5577111_15 e = .matched ↔
      e.scope check_375bd5577111_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_375bd5577111_15.conduct = .yes ∧ e.qualification check_375bd5577111_15.aspect check_375bd5577111_15.conduct = .yes) ∧
    (review check_375bd5577111_15 e = .wrongQualification ↔
      e.scope check_375bd5577111_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_375bd5577111_15.conduct = .yes ∧ e.qualification check_375bd5577111_15.aspect check_375bd5577111_15.conduct = .no) :=
  outcomes check_375bd5577111_15 e
example : tests check_375bd5577111_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第二十六条（节选）　销售的农作物种子应当符合国家标准、行业标准或者地方标准，附有标签和使用说明。
义务限定核对·依据或标准
-/
def check_9b896986ddf7_26 : Rule :=
  ⟨"销售的农作物种子应当", .basis, "符合国家标准、行业标准或者地方标准，附有标签和使用说明"⟩
theorem rule_9b896986ddf7_26 (e : Evidence) :
    (review check_9b896986ddf7_26 e = .matched ↔
      e.scope check_9b896986ddf7_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_9b896986ddf7_26.conduct = .yes ∧ e.qualification check_9b896986ddf7_26.aspect check_9b896986ddf7_26.conduct = .yes) ∧
    (review check_9b896986ddf7_26 e = .wrongQualification ↔
      e.scope check_9b896986ddf7_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_9b896986ddf7_26.conduct = .yes ∧ e.qualification check_9b896986ddf7_26.aspect check_9b896986ddf7_26.conduct = .no) :=
  outcomes check_9b896986ddf7_26 e
example : tests check_9b896986ddf7_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文节选
第三条（节选）　专题询问的议题应当围绕关系本地区改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，结合人民代表大会代表提出的议案建议、人民代表大会及其常务委员会各项工作中发现的突出问题以及公开征集意见中社会公众反映的热点难点问题提出。
义务限定核对·所涉对象
-/
def check_a3aa5fcbd6a6_3 : Rule :=
  ⟨"专题询问的议题应当", .target, "围绕关系本地区改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，结合人民代表大会代表提出的议案建议、人民代表大会及其常务委员会各项工作中发现的突出问题以及公开征集意见中社会公众反映的热点难点问题提出"⟩
theorem rule_a3aa5fcbd6a6_3 (e : Evidence) :
    (review check_a3aa5fcbd6a6_3 e = .matched ↔
      e.scope check_a3aa5fcbd6a6_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3aa5fcbd6a6_3.conduct = .yes ∧ e.qualification check_a3aa5fcbd6a6_3.aspect check_a3aa5fcbd6a6_3.conduct = .yes) ∧
    (review check_a3aa5fcbd6a6_3 e = .wrongQualification ↔
      e.scope check_a3aa5fcbd6a6_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3aa5fcbd6a6_3.conduct = .yes ∧ e.qualification check_a3aa5fcbd6a6_3.aspect check_a3aa5fcbd6a6_3.conduct = .no) :=
  outcomes check_a3aa5fcbd6a6_3 e
example : tests check_a3aa5fcbd6a6_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文节选
第十五条（节选）　专题询问应当作为宣传法律法规、规范权力运行、推动和促进工作的有效途径。
义务限定核对·用途限定
-/
def check_a3aa5fcbd6a6_15 : Rule :=
  ⟨"专题询问应当", .purpose, "作为宣传法律法规、规范权力运行、推动和促进工作的有效途径"⟩
theorem rule_a3aa5fcbd6a6_15 (e : Evidence) :
    (review check_a3aa5fcbd6a6_15 e = .matched ↔
      e.scope check_a3aa5fcbd6a6_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3aa5fcbd6a6_15.conduct = .yes ∧ e.qualification check_a3aa5fcbd6a6_15.aspect check_a3aa5fcbd6a6_15.conduct = .yes) ∧
    (review check_a3aa5fcbd6a6_15 e = .wrongQualification ↔
      e.scope check_a3aa5fcbd6a6_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_a3aa5fcbd6a6_15.conduct = .yes ∧ e.qualification check_a3aa5fcbd6a6_15.aspect check_a3aa5fcbd6a6_15.conduct = .no) :=
  outcomes check_a3aa5fcbd6a6_15 e
example : tests check_a3aa5fcbd6a6_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第十二条（节选）　土地整治项目在立项前应当由确定项目的主管部门进行可行性论证。
义务限定核对·实施方
-/
def check_eda67111f45a_12 : Rule :=
  ⟨"土地整治项目在立项前应当", .executor, "由确定项目的主管部门进行可行性论证"⟩
theorem rule_eda67111f45a_12 (e : Evidence) :
    (review check_eda67111f45a_12 e = .matched ↔
      e.scope check_eda67111f45a_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_eda67111f45a_12.conduct = .yes ∧ e.qualification check_eda67111f45a_12.aspect check_eda67111f45a_12.conduct = .yes) ∧
    (review check_eda67111f45a_12 e = .wrongQualification ↔
      e.scope check_eda67111f45a_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_eda67111f45a_12.conduct = .yes ∧ e.qualification check_eda67111f45a_12.aspect check_eda67111f45a_12.conduct = .no) :=
  outcomes check_eda67111f45a_12 e
example : tests check_eda67111f45a_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第三条（节选）　地方病防治应当坚持政府领导、部门协作，预防为主、防治结合，因地制宜、综合施策的原则。
义务限定核对·原则要求
-/
def check_cc6f32264b6f_3 : Rule :=
  ⟨"地方病防治应当", .principle, "坚持政府领导、部门协作，预防为主、防治结合，因地制宜、综合施策的原则"⟩
theorem rule_cc6f32264b6f_3 (e : Evidence) :
    (review check_cc6f32264b6f_3 e = .matched ↔
      e.scope check_cc6f32264b6f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_cc6f32264b6f_3.conduct = .yes ∧ e.qualification check_cc6f32264b6f_3.aspect check_cc6f32264b6f_3.conduct = .yes) ∧
    (review check_cc6f32264b6f_3 e = .wrongQualification ↔
      e.scope check_cc6f32264b6f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_cc6f32264b6f_3.conduct = .yes ∧ e.qualification check_cc6f32264b6f_3.aspect check_cc6f32264b6f_3.conduct = .no) :=
  outcomes check_cc6f32264b6f_3 e
example : tests check_cc6f32264b6f_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十七条（节选）　表决稿应当在交付全体会议表决前印发常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_5801dd930fe3_57 : Rule :=
  ⟨"表决稿应当", .occasion, "在交付全体会议表决前印发常务委员会组成人员"⟩
theorem rule_5801dd930fe3_57 (e : Evidence) :
    (review check_5801dd930fe3_57 e = .matched ↔
      e.scope check_5801dd930fe3_57.context = .yes ∧ e.linked = .yes ∧
      e.action check_5801dd930fe3_57.conduct = .yes ∧ e.qualification check_5801dd930fe3_57.aspect check_5801dd930fe3_57.conduct = .yes) ∧
    (review check_5801dd930fe3_57 e = .wrongQualification ↔
      e.scope check_5801dd930fe3_57.context = .yes ∧ e.linked = .yes ∧
      e.action check_5801dd930fe3_57.conduct = .yes ∧ e.qualification check_5801dd930fe3_57.aspect check_5801dd930fe3_57.conduct = .no) :=
  outcomes check_5801dd930fe3_57 e
example : tests check_5801dd930fe3_57 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第十条（节选）　社会各界应当根据科技活动周的主题开展科普活动。
义务限定核对·依据或标准
-/
def check_af2c12cd3728_10 : Rule :=
  ⟨"社会各界应当", .basis, "根据科技活动周的主题开展科普活动"⟩
theorem rule_af2c12cd3728_10 (e : Evidence) :
    (review check_af2c12cd3728_10 e = .matched ↔
      e.scope check_af2c12cd3728_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_af2c12cd3728_10.conduct = .yes ∧ e.qualification check_af2c12cd3728_10.aspect check_af2c12cd3728_10.conduct = .yes) ∧
    (review check_af2c12cd3728_10 e = .wrongQualification ↔
      e.scope check_af2c12cd3728_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_af2c12cd3728_10.conduct = .yes ∧ e.qualification check_af2c12cd3728_10.aspect check_af2c12cd3728_10.conduct = .no) :=
  outcomes check_af2c12cd3728_10 e
example : tests check_af2c12cd3728_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第十二条（节选）　施工总承包的，建筑工程主体结构的施工必须由总承包单位自行完成。
义务限定核对·实施方
-/
def check_b7b396a2af4b_12 : Rule :=
  ⟨"施工总承包的，建筑工程主体结构的施工必须", .executor, "由总承包单位自行完成"⟩
theorem rule_b7b396a2af4b_12 (e : Evidence) :
    (review check_b7b396a2af4b_12 e = .matched ↔
      e.scope check_b7b396a2af4b_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_b7b396a2af4b_12.conduct = .yes ∧ e.qualification check_b7b396a2af4b_12.aspect check_b7b396a2af4b_12.conduct = .yes) ∧
    (review check_b7b396a2af4b_12 e = .wrongQualification ↔
      e.scope check_b7b396a2af4b_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_b7b396a2af4b_12.conduct = .yes ∧ e.qualification check_b7b396a2af4b_12.aspect check_b7b396a2af4b_12.conduct = .no) :=
  outcomes check_b7b396a2af4b_12 e
example : tests check_b7b396a2af4b_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第三十条（节选）　建设工程勘察、设计文件必须用于勘察、设计合同约定的建设工程。
义务限定核对·用途限定
-/
def check_b38087747f40_30 : Rule :=
  ⟨"建设工程勘察、设计文件必须", .purpose, "用于勘察、设计合同约定的建设工程"⟩
theorem rule_b38087747f40_30 (e : Evidence) :
    (review check_b38087747f40_30 e = .matched ↔
      e.scope check_b38087747f40_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_b38087747f40_30.conduct = .yes ∧ e.qualification check_b38087747f40_30.aspect check_b38087747f40_30.conduct = .yes) ∧
    (review check_b38087747f40_30 e = .wrongQualification ↔
      e.scope check_b38087747f40_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_b38087747f40_30.conduct = .yes ∧ e.qualification check_b38087747f40_30.aspect check_b38087747f40_30.conduct = .no) :=
  outcomes check_b38087747f40_30 e
example : tests check_b38087747f40_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第三条（节选）　整沟治理应当坚持规划先行、系统修复、整体保护、因地制宜、综合治理、一体推进，实现生态效益、社会效益和经济效益相统一。
义务限定核对·原则要求
-/
def check_7fc4d16f0a1f_3 : Rule :=
  ⟨"整沟治理应当", .principle, "坚持规划先行、系统修复、整体保护、因地制宜、综合治理、一体推进，实现生态效益、社会效益和经济效益相统一"⟩
theorem rule_7fc4d16f0a1f_3 (e : Evidence) :
    (review check_7fc4d16f0a1f_3 e = .matched ↔
      e.scope check_7fc4d16f0a1f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_7fc4d16f0a1f_3.conduct = .yes ∧ e.qualification check_7fc4d16f0a1f_3.aspect check_7fc4d16f0a1f_3.conduct = .yes) ∧
    (review check_7fc4d16f0a1f_3 e = .wrongQualification ↔
      e.scope check_7fc4d16f0a1f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_7fc4d16f0a1f_3.conduct = .yes ∧ e.qualification check_7fc4d16f0a1f_3.aspect check_7fc4d16f0a1f_3.conduct = .no) :=
  outcomes check_7fc4d16f0a1f_3 e
example : tests check_7fc4d16f0a1f_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十五条（节选）　既有民用建筑节能改造应当根据当地的经济、社会发展水平和地理气候条件等实际情况，与城市基础设施改造、旧城改造、城中村改造、小区综合改造相结合，有计划、分步骤地实施。
义务限定核对·依据或标准
-/
def check_fe8bf1208709_25 : Rule :=
  ⟨"既有民用建筑节能改造应当", .basis, "根据当地的经济、社会发展水平和地理气候条件等实际情况，与城市基础设施改造、旧城改造、城中村改造、小区综合改造相结合，有计划、分步骤地实施"⟩
theorem rule_fe8bf1208709_25 (e : Evidence) :
    (review check_fe8bf1208709_25 e = .matched ↔
      e.scope check_fe8bf1208709_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe8bf1208709_25.conduct = .yes ∧ e.qualification check_fe8bf1208709_25.aspect check_fe8bf1208709_25.conduct = .yes) ∧
    (review check_fe8bf1208709_25 e = .wrongQualification ↔
      e.scope check_fe8bf1208709_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe8bf1208709_25.conduct = .yes ∧ e.qualification check_fe8bf1208709_25.aspect check_fe8bf1208709_25.conduct = .no) :=
  outcomes check_fe8bf1208709_25 e
example : tests check_fe8bf1208709_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第七条（节选）　见义勇为协会、见义勇为基金会应当按照法律、法规和本条例的有关规定以及各自的章程，做好见义勇为人员保护和奖励的具体工作。
义务限定核对·依据或标准
-/
def check_bc1593e02c5e_7 : Rule :=
  ⟨"见义勇为协会、见义勇为基金会应当", .basis, "按照法律、法规和本条例的有关规定以及各自的章程，做好见义勇为人员保护和奖励的具体工作"⟩
theorem rule_bc1593e02c5e_7 (e : Evidence) :
    (review check_bc1593e02c5e_7 e = .matched ↔
      e.scope check_bc1593e02c5e_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc1593e02c5e_7.conduct = .yes ∧ e.qualification check_bc1593e02c5e_7.aspect check_bc1593e02c5e_7.conduct = .yes) ∧
    (review check_bc1593e02c5e_7 e = .wrongQualification ↔
      e.scope check_bc1593e02c5e_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc1593e02c5e_7.conduct = .yes ∧ e.qualification check_bc1593e02c5e_7.aspect check_bc1593e02c5e_7.conduct = .no) :=
  outcomes check_bc1593e02c5e_7 e
example : tests check_bc1593e02c5e_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第十三条（节选）　食品小作坊、小经营店应当在明显位置张挂营业执照、许可证或者备案证、食品安全相关制度。
义务限定核对·时间地点或场合
-/
def check_e87f9fb5337d_13 : Rule :=
  ⟨"食品小作坊、小经营店应当", .occasion, "在明显位置张挂营业执照、许可证或者备案证、食品安全相关制度"⟩
theorem rule_e87f9fb5337d_13 (e : Evidence) :
    (review check_e87f9fb5337d_13 e = .matched ↔
      e.scope check_e87f9fb5337d_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_e87f9fb5337d_13.conduct = .yes ∧ e.qualification check_e87f9fb5337d_13.aspect check_e87f9fb5337d_13.conduct = .yes) ∧
    (review check_e87f9fb5337d_13 e = .wrongQualification ↔
      e.scope check_e87f9fb5337d_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_e87f9fb5337d_13.conduct = .yes ∧ e.qualification check_e87f9fb5337d_13.aspect check_e87f9fb5337d_13.conduct = .no) :=
  outcomes check_e87f9fb5337d_13 e
example : tests check_e87f9fb5337d_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
