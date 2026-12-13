import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第十一条（节选）　常委会组成人员行使提议案权、质询权、询问权和提出建议、批评、意见等权利应当依法进行，在审议议案时积极发表意见。
义务限定核对·依据或标准
-/
def check_5ba45952ac7b_11 : Rule :=
  ⟨"常委会组成人员行使提议案权、质询权、询问权和提出建议、批评、意见等权利应当", .basis, "依法进行，在审议议案时积极发表意见"⟩
theorem rule_5ba45952ac7b_11 (e : Evidence) :
    (review check_5ba45952ac7b_11 e = .matched ↔
      e.scope check_5ba45952ac7b_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ba45952ac7b_11.conduct = .yes ∧ e.qualification check_5ba45952ac7b_11.aspect check_5ba45952ac7b_11.conduct = .yes) ∧
    (review check_5ba45952ac7b_11 e = .wrongQualification ↔
      e.scope check_5ba45952ac7b_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ba45952ac7b_11.conduct = .yes ∧ e.qualification check_5ba45952ac7b_11.aspect check_5ba45952ac7b_11.conduct = .no) :=
  outcomes check_5ba45952ac7b_11 e
example : tests check_5ba45952ac7b_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第二十八条（节选）　工资集体合同期满前六十日内，工资集体协商双方应当依照本条例规定的协商程序重新签订工资集体合同。
义务限定核对·依据或标准
-/
def check_835ef11d152a_28 : Rule :=
  ⟨"工资集体合同期满前六十日内，工资集体协商双方应当", .basis, "依照本条例规定的协商程序重新签订工资集体合同"⟩
theorem rule_835ef11d152a_28 (e : Evidence) :
    (review check_835ef11d152a_28 e = .matched ↔
      e.scope check_835ef11d152a_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_835ef11d152a_28.conduct = .yes ∧ e.qualification check_835ef11d152a_28.aspect check_835ef11d152a_28.conduct = .yes) ∧
    (review check_835ef11d152a_28 e = .wrongQualification ↔
      e.scope check_835ef11d152a_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_835ef11d152a_28.conduct = .yes ∧ e.qualification check_835ef11d152a_28.aspect check_835ef11d152a_28.conduct = .no) :=
  outcomes check_835ef11d152a_28 e
example : tests check_835ef11d152a_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第二十七条（节选）　销售的农作物种子应当符合国家或者行业标准，附有标签和使用说明。
义务限定核对·依据或标准
-/
def check_71ae564d8fc3_27 : Rule :=
  ⟨"销售的农作物种子应当", .basis, "符合国家或者行业标准，附有标签和使用说明"⟩
theorem rule_71ae564d8fc3_27 (e : Evidence) :
    (review check_71ae564d8fc3_27 e = .matched ↔
      e.scope check_71ae564d8fc3_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_71ae564d8fc3_27.conduct = .yes ∧ e.qualification check_71ae564d8fc3_27.aspect check_71ae564d8fc3_27.conduct = .yes) ∧
    (review check_71ae564d8fc3_27 e = .wrongQualification ↔
      e.scope check_71ae564d8fc3_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_71ae564d8fc3_27.conduct = .yes ∧ e.qualification check_71ae564d8fc3_27.aspect check_71ae564d8fc3_27.conduct = .no) :=
  outcomes check_71ae564d8fc3_27 e
example : tests check_71ae564d8fc3_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第三十八条（节选）　商务主管部门和供销合作社应当采取扶持措施，帮助农民专业合作社与商贸流通企业开展农超对接，设立农产品专营店或者在大中型超市设立专营柜台，支持农民专业合作社进行农资连锁经营和农产品连锁销售，组织各种展示展销活动。
义务限定核对·行为方式
-/
def check_b3e0c991adfe_38 : Rule :=
  ⟨"商务主管部门和供销合作社应当", .means, "采取扶持措施，帮助农民专业合作社与商贸流通企业开展农超对接，设立农产品专营店或者在大中型超市设立专营柜台，支持农民专业合作社进行农资连锁经营和农产品连锁销售，组织各种展示展销活动"⟩
theorem rule_b3e0c991adfe_38 (e : Evidence) :
    (review check_b3e0c991adfe_38 e = .matched ↔
      e.scope check_b3e0c991adfe_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3e0c991adfe_38.conduct = .yes ∧ e.qualification check_b3e0c991adfe_38.aspect check_b3e0c991adfe_38.conduct = .yes) ∧
    (review check_b3e0c991adfe_38 e = .wrongQualification ↔
      e.scope check_b3e0c991adfe_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3e0c991adfe_38.conduct = .yes ∧ e.qualification check_b3e0c991adfe_38.aspect check_b3e0c991adfe_38.conduct = .no) :=
  outcomes check_b3e0c991adfe_38 e
example : tests check_b3e0c991adfe_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第十一条（节选）　出版物应当由依法设立的出版单位出版。
义务限定核对·实施方
-/
def check_246ea1019564_11 : Rule :=
  ⟨"出版物应当", .executor, "由依法设立的出版单位出版"⟩
theorem rule_246ea1019564_11 (e : Evidence) :
    (review check_246ea1019564_11 e = .matched ↔
      e.scope check_246ea1019564_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_246ea1019564_11.conduct = .yes ∧ e.qualification check_246ea1019564_11.aspect check_246ea1019564_11.conduct = .yes) ∧
    (review check_246ea1019564_11 e = .wrongQualification ↔
      e.scope check_246ea1019564_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_246ea1019564_11.conduct = .yes ∧ e.qualification check_246ea1019564_11.aspect check_246ea1019564_11.conduct = .no) :=
  outcomes check_246ea1019564_11 e
example : tests check_246ea1019564_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第十九条（节选）　出版物的印刷或者复制应当由依法设立的出版物印刷或者复制企业承担。
义务限定核对·实施方
-/
def check_246ea1019564_19 : Rule :=
  ⟨"出版物的印刷或者复制应当", .executor, "由依法设立的出版物印刷或者复制企业承担"⟩
theorem rule_246ea1019564_19 (e : Evidence) :
    (review check_246ea1019564_19 e = .matched ↔
      e.scope check_246ea1019564_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_246ea1019564_19.conduct = .yes ∧ e.qualification check_246ea1019564_19.aspect check_246ea1019564_19.conduct = .yes) ∧
    (review check_246ea1019564_19 e = .wrongQualification ↔
      e.scope check_246ea1019564_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_246ea1019564_19.conduct = .yes ∧ e.qualification check_246ea1019564_19.aspect check_246ea1019564_19.conduct = .no) :=
  outcomes check_246ea1019564_19 e
example : tests check_246ea1019564_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第二十六条（节选）　出版物应当由依法取得许可的单位和个人发行。
义务限定核对·实施方
-/
def check_246ea1019564_26 : Rule :=
  ⟨"出版物应当", .executor, "由依法取得许可的单位和个人发行"⟩
theorem rule_246ea1019564_26 (e : Evidence) :
    (review check_246ea1019564_26 e = .matched ↔
      e.scope check_246ea1019564_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_246ea1019564_26.conduct = .yes ∧ e.qualification check_246ea1019564_26.aspect check_246ea1019564_26.conduct = .yes) ∧
    (review check_246ea1019564_26 e = .wrongQualification ↔
      e.scope check_246ea1019564_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_246ea1019564_26.conduct = .yes ∧ e.qualification check_246ea1019564_26.aspect check_246ea1019564_26.conduct = .no) :=
  outcomes check_246ea1019564_26 e
example : tests check_246ea1019564_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三条（节选）　城市、镇和乡应当依照本条例制定城乡规划。
义务限定核对·依据或标准
-/
def check_e1b3cf9d3cad_3 : Rule :=
  ⟨"城市、镇和乡应当", .basis, "依照本条例制定城乡规划"⟩
theorem rule_e1b3cf9d3cad_3 (e : Evidence) :
    (review check_e1b3cf9d3cad_3 e = .matched ↔
      e.scope check_e1b3cf9d3cad_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e1b3cf9d3cad_3.conduct = .yes ∧ e.qualification check_e1b3cf9d3cad_3.aspect check_e1b3cf9d3cad_3.conduct = .yes) ∧
    (review check_e1b3cf9d3cad_3 e = .wrongQualification ↔
      e.scope check_e1b3cf9d3cad_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e1b3cf9d3cad_3.conduct = .yes ∧ e.qualification check_e1b3cf9d3cad_3.aspect check_e1b3cf9d3cad_3.conduct = .no) :=
  outcomes check_e1b3cf9d3cad_3 e
example : tests check_e1b3cf9d3cad_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第十二条（节选）　控制性详细规划确定的各地块的主要用途、建筑密度、建筑高度、容积率、绿地率、停车泊位、建筑后退红线距离、基础设施和公共服务设施配套建设的规定应当作为强制性内容。
义务限定核对·用途限定
-/
def check_466bca7dd46a_12 : Rule :=
  ⟨"控制性详细规划确定的各地块的主要用途、建筑密度、建筑高度、容积率、绿地率、停车泊位、建筑后退红线距离、基础设施和公共服务设施配套建设的规定应当", .purpose, "作为强制性内容"⟩
theorem rule_466bca7dd46a_12 (e : Evidence) :
    (review check_466bca7dd46a_12 e = .matched ↔
      e.scope check_466bca7dd46a_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_466bca7dd46a_12.conduct = .yes ∧ e.qualification check_466bca7dd46a_12.aspect check_466bca7dd46a_12.conduct = .yes) ∧
    (review check_466bca7dd46a_12 e = .wrongQualification ↔
      e.scope check_466bca7dd46a_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_466bca7dd46a_12.conduct = .yes ∧ e.qualification check_466bca7dd46a_12.aspect check_466bca7dd46a_12.conduct = .no) :=
  outcomes check_466bca7dd46a_12 e
example : tests check_466bca7dd46a_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十六条（节选）　继父母、养父母应当对受其抚养教育的未成年继子女、养子女履行家庭教育义务。
义务限定核对·所涉对象
-/
def check_54b4d3be4eb1_16 : Rule :=
  ⟨"继父母、养父母应当", .target, "对受其抚养教育的未成年继子女、养子女履行家庭教育义务"⟩
theorem rule_54b4d3be4eb1_16 (e : Evidence) :
    (review check_54b4d3be4eb1_16 e = .matched ↔
      e.scope check_54b4d3be4eb1_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_54b4d3be4eb1_16.conduct = .yes ∧ e.qualification check_54b4d3be4eb1_16.aspect check_54b4d3be4eb1_16.conduct = .yes) ∧
    (review check_54b4d3be4eb1_16 e = .wrongQualification ↔
      e.scope check_54b4d3be4eb1_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_54b4d3be4eb1_16.conduct = .yes ∧ e.qualification check_54b4d3be4eb1_16.aspect check_54b4d3be4eb1_16.conduct = .no) :=
  outcomes check_54b4d3be4eb1_16 e
example : tests check_54b4d3be4eb1_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三条（节选）　调处山林权属争议应当坚持逐级负责，分级调处，主动协商，着重调解的原则。
义务限定核对·原则要求
-/
def check_a044e6e804ab_3 : Rule :=
  ⟨"调处山林权属争议应当", .principle, "坚持逐级负责，分级调处，主动协商，着重调解的原则"⟩
theorem rule_a044e6e804ab_3 (e : Evidence) :
    (review check_a044e6e804ab_3 e = .matched ↔
      e.scope check_a044e6e804ab_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_a044e6e804ab_3.conduct = .yes ∧ e.qualification check_a044e6e804ab_3.aspect check_a044e6e804ab_3.conduct = .yes) ∧
    (review check_a044e6e804ab_3 e = .wrongQualification ↔
      e.scope check_a044e6e804ab_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_a044e6e804ab_3.conduct = .yes ∧ e.qualification check_a044e6e804ab_3.aspect check_a044e6e804ab_3.conduct = .no) :=
  outcomes check_a044e6e804ab_3 e
example : tests check_a044e6e804ab_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第三十四条（节选）　广播电台、电视台与境外广播电视等机构互转、互换、联办、联合制作和进出口广播电视节目，必须由省人民政府广播电视行政部门按权限审定。
义务限定核对·实施方
-/
def check_3c7c0a43d31e_34 : Rule :=
  ⟨"广播电台、电视台与境外广播电视等机构互转、互换、联办、联合制作和进出口广播电视节目，必须", .executor, "由省人民政府广播电视行政部门按权限审定"⟩
theorem rule_3c7c0a43d31e_34 (e : Evidence) :
    (review check_3c7c0a43d31e_34 e = .matched ↔
      e.scope check_3c7c0a43d31e_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_3c7c0a43d31e_34.conduct = .yes ∧ e.qualification check_3c7c0a43d31e_34.aspect check_3c7c0a43d31e_34.conduct = .yes) ∧
    (review check_3c7c0a43d31e_34 e = .wrongQualification ↔
      e.scope check_3c7c0a43d31e_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_3c7c0a43d31e_34.conduct = .yes ∧ e.qualification check_3c7c0a43d31e_34.aspect check_3c7c0a43d31e_34.conduct = .no) :=
  outcomes check_3c7c0a43d31e_34 e
example : tests check_3c7c0a43d31e_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第十七条（节选）　户外广告应当由具有合法经营资格的广告经营者设计、制作、发布。
义务限定核对·实施方
-/
def check_c1007b3c4dc5_17 : Rule :=
  ⟨"户外广告应当", .executor, "由具有合法经营资格的广告经营者设计、制作、发布"⟩
theorem rule_c1007b3c4dc5_17 (e : Evidence) :
    (review check_c1007b3c4dc5_17 e = .matched ↔
      e.scope check_c1007b3c4dc5_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_c1007b3c4dc5_17.conduct = .yes ∧ e.qualification check_c1007b3c4dc5_17.aspect check_c1007b3c4dc5_17.conduct = .yes) ∧
    (review check_c1007b3c4dc5_17 e = .wrongQualification ↔
      e.scope check_c1007b3c4dc5_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_c1007b3c4dc5_17.conduct = .yes ∧ e.qualification check_c1007b3c4dc5_17.aspect check_c1007b3c4dc5_17.conduct = .no) :=
  outcomes check_c1007b3c4dc5_17 e
example : tests check_c1007b3c4dc5_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十五条（节选）　个人在技术贸易中取得的收入应当依法纳税。
义务限定核对·依据或标准
-/
def check_36dcc2842532_25 : Rule :=
  ⟨"个人在技术贸易中取得的收入应当", .basis, "依法纳税"⟩
theorem rule_36dcc2842532_25 (e : Evidence) :
    (review check_36dcc2842532_25 e = .matched ↔
      e.scope check_36dcc2842532_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_36dcc2842532_25.conduct = .yes ∧ e.qualification check_36dcc2842532_25.aspect check_36dcc2842532_25.conduct = .yes) ∧
    (review check_36dcc2842532_25 e = .wrongQualification ↔
      e.scope check_36dcc2842532_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_36dcc2842532_25.conduct = .yes ∧ e.qualification check_36dcc2842532_25.aspect check_36dcc2842532_25.conduct = .no) :=
  outcomes check_36dcc2842532_25 e
example : tests check_36dcc2842532_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第十八条（节选）　候选人不接受提名的，本人应当在正式候选人名单公布之日前书面向村民选举委员会提出。
义务限定核对·时间地点或场合
-/
def check_996a48c15d98_18 : Rule :=
  ⟨"候选人不接受提名的，本人应当", .occasion, "在正式候选人名单公布之日前书面向村民选举委员会提出"⟩
theorem rule_996a48c15d98_18 (e : Evidence) :
    (review check_996a48c15d98_18 e = .matched ↔
      e.scope check_996a48c15d98_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_996a48c15d98_18.conduct = .yes ∧ e.qualification check_996a48c15d98_18.aspect check_996a48c15d98_18.conduct = .yes) ∧
    (review check_996a48c15d98_18 e = .wrongQualification ↔
      e.scope check_996a48c15d98_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_996a48c15d98_18.conduct = .yes ∧ e.qualification check_996a48c15d98_18.aspect check_996a48c15d98_18.conduct = .no) :=
  outcomes check_996a48c15d98_18 e
example : tests check_996a48c15d98_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第四十三条（节选）　河道主管机关收取的各项费用，必须用于河道堤防工程的建设、维护和管理以及设施的更新改造。
义务限定核对·用途限定
-/
def check_228549236539_43 : Rule :=
  ⟨"河道主管机关收取的各项费用，必须", .purpose, "用于河道堤防工程的建设、维护和管理以及设施的更新改造"⟩
theorem rule_228549236539_43 (e : Evidence) :
    (review check_228549236539_43 e = .matched ↔
      e.scope check_228549236539_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_228549236539_43.conduct = .yes ∧ e.qualification check_228549236539_43.aspect check_228549236539_43.conduct = .yes) ∧
    (review check_228549236539_43 e = .wrongQualification ↔
      e.scope check_228549236539_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_228549236539_43.conduct = .yes ∧ e.qualification check_228549236539_43.aspect check_228549236539_43.conduct = .no) :=
  outcomes check_228549236539_43 e
example : tests check_228549236539_43 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十九条（节选）　物业保修期间，建设单位因破产、解散、被撤销等原因注销的，在注销登记前应当通过工程质量潜在缺陷保险、委托维修或者提供担保等方式履行房屋质量保修责任。
义务限定核对·行为方式
-/
def check_6f620ce6e5e2_39 : Rule :=
  ⟨"物业保修期间，建设单位因破产、解散、被撤销等原因注销的，在注销登记前应当", .means, "通过工程质量潜在缺陷保险、委托维修或者提供担保等方式履行房屋质量保修责任"⟩
theorem rule_6f620ce6e5e2_39 (e : Evidence) :
    (review check_6f620ce6e5e2_39 e = .matched ↔
      e.scope check_6f620ce6e5e2_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_6f620ce6e5e2_39.conduct = .yes ∧ e.qualification check_6f620ce6e5e2_39.aspect check_6f620ce6e5e2_39.conduct = .yes) ∧
    (review check_6f620ce6e5e2_39 e = .wrongQualification ↔
      e.scope check_6f620ce6e5e2_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_6f620ce6e5e2_39.conduct = .yes ∧ e.qualification check_6f620ce6e5e2_39.aspect check_6f620ce6e5e2_39.conduct = .no) :=
  outcomes check_6f620ce6e5e2_39 e
example : tests check_6f620ce6e5e2_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十八条（节选）　农村生活垃圾中的有害垃圾应当由村民交村保洁员或者自行投放至村内指定的有害垃圾收集点。
义务限定核对·实施方
-/
def check_65e1f07e5d9b_58 : Rule :=
  ⟨"农村生活垃圾中的有害垃圾应当", .executor, "由村民交村保洁员或者自行投放至村内指定的有害垃圾收集点"⟩
theorem rule_65e1f07e5d9b_58 (e : Evidence) :
    (review check_65e1f07e5d9b_58 e = .matched ↔
      e.scope check_65e1f07e5d9b_58.context = .yes ∧ e.linked = .yes ∧
      e.action check_65e1f07e5d9b_58.conduct = .yes ∧ e.qualification check_65e1f07e5d9b_58.aspect check_65e1f07e5d9b_58.conduct = .yes) ∧
    (review check_65e1f07e5d9b_58 e = .wrongQualification ↔
      e.scope check_65e1f07e5d9b_58.context = .yes ∧ e.linked = .yes ∧
      e.action check_65e1f07e5d9b_58.conduct = .yes ∧ e.qualification check_65e1f07e5d9b_58.aspect check_65e1f07e5d9b_58.conduct = .no) :=
  outcomes check_65e1f07e5d9b_58 e
example : tests check_65e1f07e5d9b_58 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十八条（节选）　在全国科技活动周和科普日等大型活动期间，社会各界应当根据活动的主题开展科普活动。
义务限定核对·依据或标准
-/
def check_3e9b7ef3c1a1_28 : Rule :=
  ⟨"在全国科技活动周和科普日等大型活动期间，社会各界应当", .basis, "根据活动的主题开展科普活动"⟩
theorem rule_3e9b7ef3c1a1_28 (e : Evidence) :
    (review check_3e9b7ef3c1a1_28 e = .matched ↔
      e.scope check_3e9b7ef3c1a1_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_3e9b7ef3c1a1_28.conduct = .yes ∧ e.qualification check_3e9b7ef3c1a1_28.aspect check_3e9b7ef3c1a1_28.conduct = .yes) ∧
    (review check_3e9b7ef3c1a1_28 e = .wrongQualification ↔
      e.scope check_3e9b7ef3c1a1_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_3e9b7ef3c1a1_28.conduct = .yes ∧ e.qualification check_3e9b7ef3c1a1_28.aspect check_3e9b7ef3c1a1_28.conduct = .no) :=
  outcomes check_3e9b7ef3c1a1_28 e
example : tests check_3e9b7ef3c1a1_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第十条（节选）　有关部门、企业事业单位和其他组织向上级部门和单位提供的统计资料，必须由本部门、本单位负责人或者统计负责人审核、签署或者盖章后上报。
义务限定核对·实施方
-/
def check_a56f8a6a5c0d_10 : Rule :=
  ⟨"有关部门、企业事业单位和其他组织向上级部门和单位提供的统计资料，必须", .executor, "由本部门、本单位负责人或者统计负责人审核、签署或者盖章后上报"⟩
theorem rule_a56f8a6a5c0d_10 (e : Evidence) :
    (review check_a56f8a6a5c0d_10 e = .matched ↔
      e.scope check_a56f8a6a5c0d_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_a56f8a6a5c0d_10.conduct = .yes ∧ e.qualification check_a56f8a6a5c0d_10.aspect check_a56f8a6a5c0d_10.conduct = .yes) ∧
    (review check_a56f8a6a5c0d_10 e = .wrongQualification ↔
      e.scope check_a56f8a6a5c0d_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_a56f8a6a5c0d_10.conduct = .yes ∧ e.qualification check_a56f8a6a5c0d_10.aspect check_a56f8a6a5c0d_10.conduct = .no) :=
  outcomes check_a56f8a6a5c0d_10 e
example : tests check_a56f8a6a5c0d_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第十八条（节选）　统计调查表应当在表的右上角标明表号、制定机关、批准或者备案文号、有效期限等标志。
义务限定核对·时间地点或场合
-/
def check_a56f8a6a5c0d_18 : Rule :=
  ⟨"统计调查表应当", .occasion, "在表的右上角标明表号、制定机关、批准或者备案文号、有效期限等标志"⟩
theorem rule_a56f8a6a5c0d_18 (e : Evidence) :
    (review check_a56f8a6a5c0d_18 e = .matched ↔
      e.scope check_a56f8a6a5c0d_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_a56f8a6a5c0d_18.conduct = .yes ∧ e.qualification check_a56f8a6a5c0d_18.aspect check_a56f8a6a5c0d_18.conduct = .yes) ∧
    (review check_a56f8a6a5c0d_18 e = .wrongQualification ↔
      e.scope check_a56f8a6a5c0d_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_a56f8a6a5c0d_18.conduct = .yes ∧ e.qualification check_a56f8a6a5c0d_18.aspect check_a56f8a6a5c0d_18.conduct = .no) :=
  outcomes check_a56f8a6a5c0d_18 e
example : tests check_a56f8a6a5c0d_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
