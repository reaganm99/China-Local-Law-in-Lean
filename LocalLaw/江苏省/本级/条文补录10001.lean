import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第十七条（节选）　工程分包应当符合有关法律、法规规定和合同约定。
义务限定核对·依据或标准
-/
def check_9b3bd28c1598_17 : Rule :=
  ⟨"工程分包应当", .basis, "符合有关法律、法规规定和合同约定"⟩
theorem rule_9b3bd28c1598_17 (e : Evidence) :
    (review check_9b3bd28c1598_17 e = .matched ↔
      e.scope check_9b3bd28c1598_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_9b3bd28c1598_17.conduct = .yes ∧ e.qualification check_9b3bd28c1598_17.aspect check_9b3bd28c1598_17.conduct = .yes) ∧
    (review check_9b3bd28c1598_17 e = .wrongQualification ↔
      e.scope check_9b3bd28c1598_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_9b3bd28c1598_17.conduct = .yes ∧ e.qualification check_9b3bd28c1598_17.aspect check_9b3bd28c1598_17.conduct = .no) :=
  outcomes check_9b3bd28c1598_17 e
example : tests check_9b3bd28c1598_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十五条（节选）　人民调解员调解纠纷应当坚持原则，明法析理，主持公道，提出纠纷解决方案，帮助当事人自愿达成调解协议。
义务限定核对·原则要求
-/
def check_1ea037ef26d3_25 : Rule :=
  ⟨"人民调解员调解纠纷应当", .principle, "坚持原则，明法析理，主持公道，提出纠纷解决方案，帮助当事人自愿达成调解协议"⟩
theorem rule_1ea037ef26d3_25 (e : Evidence) :
    (review check_1ea037ef26d3_25 e = .matched ↔
      e.scope check_1ea037ef26d3_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_1ea037ef26d3_25.conduct = .yes ∧ e.qualification check_1ea037ef26d3_25.aspect check_1ea037ef26d3_25.conduct = .yes) ∧
    (review check_1ea037ef26d3_25 e = .wrongQualification ↔
      e.scope check_1ea037ef26d3_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_1ea037ef26d3_25.conduct = .yes ∧ e.qualification check_1ea037ef26d3_25.aspect check_1ea037ef26d3_25.conduct = .no) :=
  outcomes check_1ea037ef26d3_25 e
example : tests check_1ea037ef26d3_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十九条（节选）　调解笔录应当由人民调解员和当事人、委托代理人签名、盖章或者按指印。
义务限定核对·实施方
-/
def check_1ea037ef26d3_29 : Rule :=
  ⟨"调解笔录应当", .executor, "由人民调解员和当事人、委托代理人签名、盖章或者按指印"⟩
theorem rule_1ea037ef26d3_29 (e : Evidence) :
    (review check_1ea037ef26d3_29 e = .matched ↔
      e.scope check_1ea037ef26d3_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_1ea037ef26d3_29.conduct = .yes ∧ e.qualification check_1ea037ef26d3_29.aspect check_1ea037ef26d3_29.conduct = .yes) ∧
    (review check_1ea037ef26d3_29 e = .wrongQualification ↔
      e.scope check_1ea037ef26d3_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_1ea037ef26d3_29.conduct = .yes ∧ e.qualification check_1ea037ef26d3_29.aspect check_1ea037ef26d3_29.conduct = .no) :=
  outcomes check_1ea037ef26d3_29 e
example : tests check_1ea037ef26d3_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第十七条（节选）　区域、行业工会负责人以及企业工会和工会女职工委员会负责人应当作为代表候选人。
义务限定核对·用途限定
-/
def check_ae37a3ab3520_17 : Rule :=
  ⟨"区域、行业工会负责人以及企业工会和工会女职工委员会负责人应当", .purpose, "作为代表候选人"⟩
theorem rule_ae37a3ab3520_17 (e : Evidence) :
    (review check_ae37a3ab3520_17 e = .matched ↔
      e.scope check_ae37a3ab3520_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_ae37a3ab3520_17.conduct = .yes ∧ e.qualification check_ae37a3ab3520_17.aspect check_ae37a3ab3520_17.conduct = .yes) ∧
    (review check_ae37a3ab3520_17 e = .wrongQualification ↔
      e.scope check_ae37a3ab3520_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_ae37a3ab3520_17.conduct = .yes ∧ e.qualification check_ae37a3ab3520_17.aspect check_ae37a3ab3520_17.conduct = .no) :=
  outcomes check_ae37a3ab3520_17 e
example : tests check_ae37a3ab3520_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第十八条（节选）　综合性公园应当对公民的晨练活动免费开放。
义务限定核对·所涉对象
-/
def check_1e18a7c7c51a_18 : Rule :=
  ⟨"综合性公园应当", .target, "对公民的晨练活动免费开放"⟩
theorem rule_1e18a7c7c51a_18 (e : Evidence) :
    (review check_1e18a7c7c51a_18 e = .matched ↔
      e.scope check_1e18a7c7c51a_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_1e18a7c7c51a_18.conduct = .yes ∧ e.qualification check_1e18a7c7c51a_18.aspect check_1e18a7c7c51a_18.conduct = .yes) ∧
    (review check_1e18a7c7c51a_18 e = .wrongQualification ↔
      e.scope check_1e18a7c7c51a_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_1e18a7c7c51a_18.conduct = .yes ∧ e.qualification check_1e18a7c7c51a_18.aspect check_1e18a7c7c51a_18.conduct = .no) :=
  outcomes check_1e18a7c7c51a_18 e
example : tests check_1e18a7c7c51a_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十六条（节选）　农村公路养护应当按照国家和省有关技术规范、标准和要求实施，保持路基、路面、桥梁、隧道、涵洞和附属设施处于良好的技术状态，保证农村公路正常使用。
义务限定核对·依据或标准
-/
def check_d1053381eeca_36 : Rule :=
  ⟨"农村公路养护应当", .basis, "按照国家和省有关技术规范、标准和要求实施，保持路基、路面、桥梁、隧道、涵洞和附属设施处于良好的技术状态，保证农村公路正常使用"⟩
theorem rule_d1053381eeca_36 (e : Evidence) :
    (review check_d1053381eeca_36 e = .matched ↔
      e.scope check_d1053381eeca_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_d1053381eeca_36.conduct = .yes ∧ e.qualification check_d1053381eeca_36.aspect check_d1053381eeca_36.conduct = .yes) ∧
    (review check_d1053381eeca_36 e = .wrongQualification ↔
      e.scope check_d1053381eeca_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_d1053381eeca_36.conduct = .yes ∧ e.qualification check_d1053381eeca_36.aspect check_d1053381eeca_36.conduct = .no) :=
  outcomes check_d1053381eeca_36 e
example : tests check_d1053381eeca_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第十四条（节选）　理事会成员一般应当在本集体经济组织成员中选举产生。
义务限定核对·时间地点或场合
-/
def check_59d375b99fa9_14 : Rule :=
  ⟨"理事会成员一般应当", .occasion, "在本集体经济组织成员中选举产生"⟩
theorem rule_59d375b99fa9_14 (e : Evidence) :
    (review check_59d375b99fa9_14 e = .matched ↔
      e.scope check_59d375b99fa9_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_59d375b99fa9_14.conduct = .yes ∧ e.qualification check_59d375b99fa9_14.aspect check_59d375b99fa9_14.conduct = .yes) ∧
    (review check_59d375b99fa9_14 e = .wrongQualification ↔
      e.scope check_59d375b99fa9_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_59d375b99fa9_14.conduct = .yes ∧ e.qualification check_59d375b99fa9_14.aspect check_59d375b99fa9_14.conduct = .no) :=
  outcomes check_59d375b99fa9_14 e
example : tests check_59d375b99fa9_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第十二条（节选）　农民专业合作社章程应当依法制定，载明法定事项。
义务限定核对·依据或标准
-/
def check_fdf7ffda665f_12 : Rule :=
  ⟨"农民专业合作社章程应当", .basis, "依法制定，载明法定事项"⟩
theorem rule_fdf7ffda665f_12 (e : Evidence) :
    (review check_fdf7ffda665f_12 e = .matched ↔
      e.scope check_fdf7ffda665f_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_fdf7ffda665f_12.conduct = .yes ∧ e.qualification check_fdf7ffda665f_12.aspect check_fdf7ffda665f_12.conduct = .yes) ∧
    (review check_fdf7ffda665f_12 e = .wrongQualification ↔
      e.scope check_fdf7ffda665f_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_fdf7ffda665f_12.conduct = .yes ∧ e.qualification check_fdf7ffda665f_12.aspect check_fdf7ffda665f_12.conduct = .no) :=
  outcomes check_fdf7ffda665f_12 e
example : tests check_fdf7ffda665f_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第四条（节选）　华侨捐赠应当遵守法律、法规，符合国家和社会公共利益。
义务限定核对·依据或标准
-/
def check_920ea95cbe14_4 : Rule :=
  ⟨"华侨捐赠应当", .basis, "遵守法律、法规，符合国家和社会公共利益"⟩
theorem rule_920ea95cbe14_4 (e : Evidence) :
    (review check_920ea95cbe14_4 e = .matched ↔
      e.scope check_920ea95cbe14_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_920ea95cbe14_4.conduct = .yes ∧ e.qualification check_920ea95cbe14_4.aspect check_920ea95cbe14_4.conduct = .yes) ∧
    (review check_920ea95cbe14_4 e = .wrongQualification ↔
      e.scope check_920ea95cbe14_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_920ea95cbe14_4.conduct = .yes ∧ e.qualification check_920ea95cbe14_4.aspect check_920ea95cbe14_4.conduct = .no) :=
  outcomes check_920ea95cbe14_4 e
example : tests check_920ea95cbe14_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十八条（节选）　推荐代表候选人的政党、人民团体和选民应当向选举委员会介绍所推荐的代表候选人的情况。
义务限定核对·接收方
-/
def check_85a0262c198f_38 : Rule :=
  ⟨"推荐代表候选人的政党、人民团体和选民应当", .recipient, "向选举委员会介绍所推荐的代表候选人的情况"⟩
theorem rule_85a0262c198f_38 (e : Evidence) :
    (review check_85a0262c198f_38 e = .matched ↔
      e.scope check_85a0262c198f_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_85a0262c198f_38.conduct = .yes ∧ e.qualification check_85a0262c198f_38.aspect check_85a0262c198f_38.conduct = .yes) ∧
    (review check_85a0262c198f_38 e = .wrongQualification ↔
      e.scope check_85a0262c198f_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_85a0262c198f_38.conduct = .yes ∧ e.qualification check_85a0262c198f_38.aspect check_85a0262c198f_38.conduct = .no) :=
  outcomes check_85a0262c198f_38 e
example : tests check_85a0262c198f_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第三十条（节选）　确需取用地下水的，许可水量或者用水指标应当通过核减其他取用地下水的单位和个人的取水量或者水权交易获得。
义务限定核对·行为方式
-/
def check_3aa230e66e8c_30 : Rule :=
  ⟨"确需取用地下水的，许可水量或者用水指标应当", .means, "通过核减其他取用地下水的单位和个人的取水量或者水权交易获得"⟩
theorem rule_3aa230e66e8c_30 (e : Evidence) :
    (review check_3aa230e66e8c_30 e = .matched ↔
      e.scope check_3aa230e66e8c_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_3aa230e66e8c_30.conduct = .yes ∧ e.qualification check_3aa230e66e8c_30.aspect check_3aa230e66e8c_30.conduct = .yes) ∧
    (review check_3aa230e66e8c_30 e = .wrongQualification ↔
      e.scope check_3aa230e66e8c_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_3aa230e66e8c_30.conduct = .yes ∧ e.qualification check_3aa230e66e8c_30.aspect check_3aa230e66e8c_30.conduct = .no) :=
  outcomes check_3aa230e66e8c_30 e
example : tests check_3aa230e66e8c_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第三条（节选）　基层卫生事业应当坚持以人民为中心，为人民健康服务，坚持政府主导、社会参与、彰显公益、医防并重的原则。
义务限定核对·原则要求
-/
def check_cbe0ac9e59a3_3 : Rule :=
  ⟨"基层卫生事业应当", .principle, "坚持以人民为中心，为人民健康服务，坚持政府主导、社会参与、彰显公益、医防并重的原则"⟩
theorem rule_cbe0ac9e59a3_3 (e : Evidence) :
    (review check_cbe0ac9e59a3_3 e = .matched ↔
      e.scope check_cbe0ac9e59a3_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_cbe0ac9e59a3_3.conduct = .yes ∧ e.qualification check_cbe0ac9e59a3_3.aspect check_cbe0ac9e59a3_3.conduct = .yes) ∧
    (review check_cbe0ac9e59a3_3 e = .wrongQualification ↔
      e.scope check_cbe0ac9e59a3_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_cbe0ac9e59a3_3.conduct = .yes ∧ e.qualification check_cbe0ac9e59a3_3.aspect check_cbe0ac9e59a3_3.conduct = .no) :=
  outcomes check_cbe0ac9e59a3_3 e
example : tests check_cbe0ac9e59a3_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第四条（节选）　农业技术推广应当坚持因地制宜、开发创新和谁推广谁负责，发挥农业劳动者和农业生产经营组织的积极性，有利于农业、农村经济可持续发展，保障农业增效、农民增收、生态安全。
义务限定核对·原则要求
-/
def check_ca67efd60384_4 : Rule :=
  ⟨"农业技术推广应当", .principle, "坚持因地制宜、开发创新和谁推广谁负责，发挥农业劳动者和农业生产经营组织的积极性，有利于农业、农村经济可持续发展，保障农业增效、农民增收、生态安全"⟩
theorem rule_ca67efd60384_4 (e : Evidence) :
    (review check_ca67efd60384_4 e = .matched ↔
      e.scope check_ca67efd60384_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca67efd60384_4.conduct = .yes ∧ e.qualification check_ca67efd60384_4.aspect check_ca67efd60384_4.conduct = .yes) ∧
    (review check_ca67efd60384_4 e = .wrongQualification ↔
      e.scope check_ca67efd60384_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca67efd60384_4.conduct = .yes ∧ e.qualification check_ca67efd60384_4.aspect check_ca67efd60384_4.conduct = .no) :=
  outcomes check_ca67efd60384_4 e
example : tests check_ca67efd60384_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第十一条（节选）　有关机关、单位的负责人必须在举行日期的三日前将协商结果通报主管机关。
义务限定核对·时间地点或场合
-/
def check_222e627e9f62_11 : Rule :=
  ⟨"有关机关、单位的负责人必须", .occasion, "在举行日期的三日前将协商结果通报主管机关"⟩
theorem rule_222e627e9f62_11 (e : Evidence) :
    (review check_222e627e9f62_11 e = .matched ↔
      e.scope check_222e627e9f62_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_222e627e9f62_11.conduct = .yes ∧ e.qualification check_222e627e9f62_11.aspect check_222e627e9f62_11.conduct = .yes) ∧
    (review check_222e627e9f62_11 e = .wrongQualification ↔
      e.scope check_222e627e9f62_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_222e627e9f62_11.conduct = .yes ∧ e.qualification check_222e627e9f62_11.aspect check_222e627e9f62_11.conduct = .no) :=
  outcomes check_222e627e9f62_11 e
example : tests check_222e627e9f62_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第二十九条（节选）　广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位，制作、播放广播电视节目和其他视听节目应当坚持正确的舆论导向，弘扬社会主义核心价值观，传承中华优秀传统文化，传播文明健康、积极向上的行为理念和生活方式。
义务限定核对·原则要求
-/
def check_5d84512d94fc_29 : Rule :=
  ⟨"广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位，制作、播放广播电视节目和其他视听节目应当", .principle, "坚持正确的舆论导向，弘扬社会主义核心价值观，传承中华优秀传统文化，传播文明健康、积极向上的行为理念和生活方式"⟩
theorem rule_5d84512d94fc_29 (e : Evidence) :
    (review check_5d84512d94fc_29 e = .matched ↔
      e.scope check_5d84512d94fc_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d84512d94fc_29.conduct = .yes ∧ e.qualification check_5d84512d94fc_29.aspect check_5d84512d94fc_29.conduct = .yes) ∧
    (review check_5d84512d94fc_29 e = .wrongQualification ↔
      e.scope check_5d84512d94fc_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d84512d94fc_29.conduct = .yes ∧ e.qualification check_5d84512d94fc_29.aspect check_5d84512d94fc_29.conduct = .no) :=
  outcomes check_5d84512d94fc_29 e
example : tests check_5d84512d94fc_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第三条（节选）　发展循环经济应当在有利于节约资源、保护环境的前提下，采取各种技术可行、经济合理的措施，按照减量化优先的原则，最大化地减少资源消耗和废弃物产生、提高废弃物再利用和资源化水平。
义务限定核对·时间地点或场合
-/
def check_e3de8dab7a2d_3 : Rule :=
  ⟨"发展循环经济应当", .occasion, "在有利于节约资源、保护环境的前提下，采取各种技术可行、经济合理的措施，按照减量化优先的原则，最大化地减少资源消耗和废弃物产生、提高废弃物再利用和资源化水平"⟩
theorem rule_e3de8dab7a2d_3 (e : Evidence) :
    (review check_e3de8dab7a2d_3 e = .matched ↔
      e.scope check_e3de8dab7a2d_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e3de8dab7a2d_3.conduct = .yes ∧ e.qualification check_e3de8dab7a2d_3.aspect check_e3de8dab7a2d_3.conduct = .yes) ∧
    (review check_e3de8dab7a2d_3 e = .wrongQualification ↔
      e.scope check_e3de8dab7a2d_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e3de8dab7a2d_3.conduct = .yes ∧ e.qualification check_e3de8dab7a2d_3.aspect check_e3de8dab7a2d_3.conduct = .no) :=
  outcomes check_e3de8dab7a2d_3 e
example : tests check_e3de8dab7a2d_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第十二条（节选）　依照本条例第十条规定拟邀请招标，以及依照本条例第十一条规定拟不进行招标的，除涉及国家秘密或者商业秘密外，采购人应当在实施采购前通过省招标投标公共服务平台公示具体理由和法律法规依据。
义务限定核对·时间地点或场合
-/
def check_1f012bf1d8d5_12 : Rule :=
  ⟨"依照本条例第十条规定拟邀请招标，以及依照本条例第十一条规定拟不进行招标的，除涉及国家秘密或者商业秘密外，采购人应当", .occasion, "在实施采购前通过省招标投标公共服务平台公示具体理由和法律法规依据"⟩
theorem rule_1f012bf1d8d5_12 (e : Evidence) :
    (review check_1f012bf1d8d5_12 e = .matched ↔
      e.scope check_1f012bf1d8d5_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_1f012bf1d8d5_12.conduct = .yes ∧ e.qualification check_1f012bf1d8d5_12.aspect check_1f012bf1d8d5_12.conduct = .yes) ∧
    (review check_1f012bf1d8d5_12 e = .wrongQualification ↔
      e.scope check_1f012bf1d8d5_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_1f012bf1d8d5_12.conduct = .yes ∧ e.qualification check_1f012bf1d8d5_12.aspect check_1f012bf1d8d5_12.conduct = .no) :=
  outcomes check_1f012bf1d8d5_12 e
example : tests check_1f012bf1d8d5_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第二十一条（节选）　相关部门以及广播、电视、报刊、网站等媒体应当对社会保障卡居民服务一卡通的政策措施、应用场景和使用方式等进行宣传，引导持卡人和相关单位积极、规范使用社会保障卡，营造良好的用卡环境。
义务限定核对·所涉对象
-/
def check_a0f37e75dc86_21 : Rule :=
  ⟨"相关部门以及广播、电视、报刊、网站等媒体应当", .target, "对社会保障卡居民服务一卡通的政策措施、应用场景和使用方式等进行宣传，引导持卡人和相关单位积极、规范使用社会保障卡，营造良好的用卡环境"⟩
theorem rule_a0f37e75dc86_21 (e : Evidence) :
    (review check_a0f37e75dc86_21 e = .matched ↔
      e.scope check_a0f37e75dc86_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_a0f37e75dc86_21.conduct = .yes ∧ e.qualification check_a0f37e75dc86_21.aspect check_a0f37e75dc86_21.conduct = .yes) ∧
    (review check_a0f37e75dc86_21 e = .wrongQualification ↔
      e.scope check_a0f37e75dc86_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_a0f37e75dc86_21.conduct = .yes ∧ e.qualification check_a0f37e75dc86_21.aspect check_a0f37e75dc86_21.conduct = .no) :=
  outcomes check_a0f37e75dc86_21 e
example : tests check_a0f37e75dc86_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第十七条（节选）　政府采购的采购人应当通过落实为中小企业预留采购份额、价格评审优惠、优先采购等措施，支持民营经济组织中的中小企业参与政府采购。
义务限定核对·行为方式
-/
def check_4db926376db4_17 : Rule :=
  ⟨"政府采购的采购人应当", .means, "通过落实为中小企业预留采购份额、价格评审优惠、优先采购等措施，支持民营经济组织中的中小企业参与政府采购"⟩
theorem rule_4db926376db4_17 (e : Evidence) :
    (review check_4db926376db4_17 e = .matched ↔
      e.scope check_4db926376db4_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_4db926376db4_17.conduct = .yes ∧ e.qualification check_4db926376db4_17.aspect check_4db926376db4_17.conduct = .yes) ∧
    (review check_4db926376db4_17 e = .wrongQualification ↔
      e.scope check_4db926376db4_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_4db926376db4_17.conduct = .yes ∧ e.qualification check_4db926376db4_17.aspect check_4db926376db4_17.conduct = .no) :=
  outcomes check_4db926376db4_17 e
example : tests check_4db926376db4_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第十条（节选）　水资源紧缺的地区应当在水资源规划中确定。
义务限定核对·时间地点或场合
-/
def check_2ec49ccdef84_10 : Rule :=
  ⟨"水资源紧缺的地区应当", .occasion, "在水资源规划中确定"⟩
theorem rule_2ec49ccdef84_10 (e : Evidence) :
    (review check_2ec49ccdef84_10 e = .matched ↔
      e.scope check_2ec49ccdef84_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_2ec49ccdef84_10.conduct = .yes ∧ e.qualification check_2ec49ccdef84_10.aspect check_2ec49ccdef84_10.conduct = .yes) ∧
    (review check_2ec49ccdef84_10 e = .wrongQualification ↔
      e.scope check_2ec49ccdef84_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_2ec49ccdef84_10.conduct = .yes ∧ e.qualification check_2ec49ccdef84_10.aspect check_2ec49ccdef84_10.conduct = .no) :=
  outcomes check_2ec49ccdef84_10 e
example : tests check_2ec49ccdef84_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第二十一条（节选）　发展海洋经济应当坚持科技创新驱动，加强海洋基础研究，搭建科技创新载体，提升科技创新能力，构建企业为主体、市场为导向、产学研深度融合的海洋产业协同创新体系。
义务限定核对·原则要求
-/
def check_0a7fe08d0cdf_21 : Rule :=
  ⟨"发展海洋经济应当", .principle, "坚持科技创新驱动，加强海洋基础研究，搭建科技创新载体，提升科技创新能力，构建企业为主体、市场为导向、产学研深度融合的海洋产业协同创新体系"⟩
theorem rule_0a7fe08d0cdf_21 (e : Evidence) :
    (review check_0a7fe08d0cdf_21 e = .matched ↔
      e.scope check_0a7fe08d0cdf_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a7fe08d0cdf_21.conduct = .yes ∧ e.qualification check_0a7fe08d0cdf_21.aspect check_0a7fe08d0cdf_21.conduct = .yes) ∧
    (review check_0a7fe08d0cdf_21 e = .wrongQualification ↔
      e.scope check_0a7fe08d0cdf_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a7fe08d0cdf_21.conduct = .yes ∧ e.qualification check_0a7fe08d0cdf_21.aspect check_0a7fe08d0cdf_21.conduct = .no) :=
  outcomes check_0a7fe08d0cdf_21 e
example : tests check_0a7fe08d0cdf_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第八条（节选）　消费者受上述许诺引导而购买商品或者接受服务的，该许诺应当作为约定的内容。
义务限定核对·用途限定
-/
def check_5105daa0642a_8 : Rule :=
  ⟨"消费者受上述许诺引导而购买商品或者接受服务的，该许诺应当", .purpose, "作为约定的内容"⟩
theorem rule_5105daa0642a_8 (e : Evidence) :
    (review check_5105daa0642a_8 e = .matched ↔
      e.scope check_5105daa0642a_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_5105daa0642a_8.conduct = .yes ∧ e.qualification check_5105daa0642a_8.aspect check_5105daa0642a_8.conduct = .yes) ∧
    (review check_5105daa0642a_8 e = .wrongQualification ↔
      e.scope check_5105daa0642a_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_5105daa0642a_8.conduct = .yes ∧ e.qualification check_5105daa0642a_8.aspect check_5105daa0642a_8.conduct = .no) :=
  outcomes check_5105daa0642a_8 e
example : tests check_5105daa0642a_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第十条（节选）　国家高新区应当围绕产业建设布局，根据创新资源分布状况设立创新核心区，集聚创新资源，带动示范区整体发展。
义务限定核对·所涉对象
-/
def check_b469cd6bb122_10 : Rule :=
  ⟨"国家高新区应当", .target, "围绕产业建设布局，根据创新资源分布状况设立创新核心区，集聚创新资源，带动示范区整体发展"⟩
theorem rule_b469cd6bb122_10 (e : Evidence) :
    (review check_b469cd6bb122_10 e = .matched ↔
      e.scope check_b469cd6bb122_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_b469cd6bb122_10.conduct = .yes ∧ e.qualification check_b469cd6bb122_10.aspect check_b469cd6bb122_10.conduct = .yes) ∧
    (review check_b469cd6bb122_10 e = .wrongQualification ↔
      e.scope check_b469cd6bb122_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_b469cd6bb122_10.conduct = .yes ∧ e.qualification check_b469cd6bb122_10.aspect check_b469cd6bb122_10.conduct = .no) :=
  outcomes check_b469cd6bb122_10 e
example : tests check_b469cd6bb122_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
