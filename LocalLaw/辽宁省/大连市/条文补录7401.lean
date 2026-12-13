import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第三条（节选）　大连东北亚国际物流中心建设应当按照国家战略部署和省市相关规划，以智慧、绿色、安全、高效为导向，
明列依据与办理记录核对
-/
def check_a847682e649c_3 : Rule :=
  ⟨"大连东北亚国际物流中心建设", .duty, .plan, "按照国家战略部署和省市相关规划", "以智慧、绿色、安全、高效为导向"⟩
theorem rule_a847682e649c_3 (e : Evidence) :
    review check_a847682e649c_3 e = .matched ↔ confirmed check_a847682e649c_3 e :=
  matched_iff check_a847682e649c_3 e
example : tests check_a847682e649c_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第十条（节选）　本市根据国家物流枢纽布局和建设规划，加快推进港口型、生产服务型和商贸服务型国家物流枢纽建设，
明列依据与办理记录核对
-/
def check_a847682e649c_10 : Rule :=
  ⟨"本市", .record, .plan, "根据国家物流枢纽布局和建设规划", "加快推进港口型、生产服务型和商贸服务型国家物流枢纽建设"⟩
theorem rule_a847682e649c_10 (e : Evidence) :
    review check_a847682e649c_10 e = .matched ↔ confirmed check_a847682e649c_10 e :=
  matched_iff check_a847682e649c_10 e
example : tests check_a847682e649c_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十五条（节选）　保税区内企业开设外汇现汇账户、外汇收支、外币计价和结算，应当按照国家有关保税区外汇管理的规定执行。
明列依据与办理记录核对
-/
def check_4b01f9299330_15 : Rule :=
  ⟨"保税区内企业开设外汇现汇账户、外汇收支、外币计价和结算，", .duty, .rule, "按照国家有关保税区外汇管理的规定", "执行"⟩
theorem rule_4b01f9299330_15 (e : Evidence) :
    review check_4b01f9299330_15 e = .matched ↔ confirmed check_4b01f9299330_15 e :=
  matched_iff check_4b01f9299330_15 e
example : tests check_4b01f9299330_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第十八条（节选）　对企业发行债券、金融机构承销本地企业债券，按照有关规定给予扶持或者奖励。
明列依据与办理记录核对
-/
def check_69e62f032dd4_18 : Rule :=
  ⟨"对企业发行债券、金融机构承销本地企业债券，", .record, .rule, "按照有关规定", "给予扶持或者奖励"⟩
theorem rule_69e62f032dd4_18 (e : Evidence) :
    review check_69e62f032dd4_18 e = .matched ↔ confirmed check_69e62f032dd4_18 e :=
  matched_iff check_69e62f032dd4_18 e
example : tests check_69e62f032dd4_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第二十三条（节选）　对金融机构在本市开设总部和分支机构的，按照有关规定给予奖励。
明列依据与办理记录核对
-/
def check_69e62f032dd4_23 : Rule :=
  ⟨"对金融机构在本市开设总部和分支机构的，", .record, .rule, "按照有关规定", "给予奖励"⟩
theorem rule_69e62f032dd4_23 (e : Evidence) :
    review check_69e62f032dd4_23 e = .matched ↔ confirmed check_69e62f032dd4_23 e :=
  matched_iff check_69e62f032dd4_23 e
example : tests check_69e62f032dd4_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第八条（节选）　不可移动文物中文物保护单位的申报、核定、公布、备案和保护，依据法律、法规和国家有关规定执行。
明列依据与办理记录核对
-/
def check_6d93b3acc809_8 : Rule :=
  ⟨"不可移动文物中文物保护单位的申报、核定、公布、备案和保护，", .record, .rule, "依据法律、法规和国家有关规定", "执行"⟩
theorem rule_6d93b3acc809_8 (e : Evidence) :
    review check_6d93b3acc809_8 e = .matched ↔ confirmed check_6d93b3acc809_8 e :=
  matched_iff check_6d93b3acc809_8 e
example : tests check_6d93b3acc809_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三十二条（节选）　地方性法规案的提出和审议，依照《大连市人民代表大会及其常务委员会立法条例》有关规定执行。
明列依据与办理记录核对
-/
def check_212099df0f53_32 : Rule :=
  ⟨"地方性法规案的提出和审议，", .record, .rule, "依照《大连市人民代表大会及其常务委员会立法条例》有关规定", "执行"⟩
theorem rule_212099df0f53_32 (e : Evidence) :
    review check_212099df0f53_32 e = .matched ↔ confirmed check_212099df0f53_32 e :=
  matched_iff check_212099df0f53_32 e
example : tests check_212099df0f53_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第六十八条（节选）　地方性法规的公布程序，依照《大连市人民代表大会及其常务委员会立法条例》有关规定执行。
明列依据与办理记录核对
-/
def check_212099df0f53_68 : Rule :=
  ⟨"地方性法规的公布程序，", .record, .rule, "依照《大连市人民代表大会及其常务委员会立法条例》有关规定", "执行"⟩
theorem rule_212099df0f53_68 (e : Evidence) :
    review check_212099df0f53_68 e = .matched ↔ confirmed check_212099df0f53_68 e :=
  matched_iff check_212099df0f53_68 e
example : tests check_212099df0f53_68 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第六条（节选）　缴存住房公积金的月工资基数、缴存比例，按照《住房公积金管理条例》和国务院有关部门的规定执行，
明列依据与办理记录核对
-/
def check_13fe8609b061_6 : Rule :=
  ⟨"缴存住房公积金的月工资基数、缴存比例，", .record, .rule, "按照《住房公积金管理条例》和国务院有关部门的规定", "执行"⟩
theorem rule_13fe8609b061_6 (e : Evidence) :
    review check_13fe8609b061_6 e = .matched ↔ confirmed check_13fe8609b061_6 e :=
  matched_iff check_13fe8609b061_6 e
example : tests check_13fe8609b061_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第二十六条（节选）　生态保护红线外的生态空间，按照限制开发区域的要求进行管理。
明列依据与办理记录核对
-/
def check_a10de80f26eb_26 : Rule :=
  ⟨"生态保护红线外的生态空间，", .record, .requirement, "按照限制开发区域的要求", "进行管理"⟩
theorem rule_a10de80f26eb_26 (e : Evidence) :
    review check_a10de80f26eb_26 e = .matched ↔ confirmed check_a10de80f26eb_26 e :=
  matched_iff check_a10de80f26eb_26 e
example : tests check_a10de80f26eb_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第三条（节选）　各级计划、财政、审计、工商、规划、房产、环保等部门，应当按各自职责，协同实施本条例。
明列依据与办理记录核对
-/
def check_fbce7f0e6a3a_3 : Rule :=
  ⟨"各级计划、财政、审计、工商、规划、房产、环保等部门，", .duty, .division, "按各自职责", "协同实施本条例"⟩
theorem rule_fbce7f0e6a3a_3 (e : Evidence) :
    review check_fbce7f0e6a3a_3 e = .matched ↔ confirmed check_fbce7f0e6a3a_3 e :=
  matched_iff check_fbce7f0e6a3a_3 e
example : tests check_fbce7f0e6a3a_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第八条（节选）　城市市政设施行政主管部门根据城市市政设施规划，制定城市市政设施年度建设计划，
明列依据与办理记录核对
-/
def check_ab2ca66d99b5_8 : Rule :=
  ⟨"城市市政设施行政主管部门", .record, .plan, "根据城市市政设施规划", "制定城市市政设施年度建设计划"⟩
theorem rule_ab2ca66d99b5_8 (e : Evidence) :
    review check_ab2ca66d99b5_8 e = .matched ↔ confirmed check_ab2ca66d99b5_8 e :=
  matched_iff check_ab2ca66d99b5_8 e
example : tests check_ab2ca66d99b5_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第三条（节选）　本市按照国家战略部署和省统一规划，以推进大连国际海运枢纽和航空枢纽建设为重点，
明列依据与办理记录核对
-/
def check_701ef0267459_3 : Rule :=
  ⟨"本市", .record, .plan, "按照国家战略部署和省统一规划", "以推进大连国际海运枢纽和航空枢纽建设为重点"⟩
theorem rule_701ef0267459_3 (e : Evidence) :
    review check_701ef0267459_3 e = .matched ↔ confirmed check_701ef0267459_3 e :=
  matched_iff check_701ef0267459_3 e
example : tests check_701ef0267459_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第六条（节选）　市及区（市）县人民政府有关部门，按照各自职责，做好与水土保持有关的工作。
明列依据与办理记录核对
-/
def check_fe93f5db987d_6 : Rule :=
  ⟨"市及区（市）县人民政府有关部门，", .record, .division, "按照各自职责", "做好与水土保持有关的工作"⟩
theorem rule_fe93f5db987d_6 (e : Evidence) :
    review check_fe93f5db987d_6 e = .matched ↔ confirmed check_fe93f5db987d_6 e :=
  matched_iff check_fe93f5db987d_6 e
example : tests check_fe93f5db987d_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第十一条（节选）　重要湿地的管理依照法律法规和有关规定执行。
明列依据与办理记录核对
-/
def check_417873be954a_11 : Rule :=
  ⟨"重要湿地的管理", .record, .rule, "依照法律法规和有关规定", "执行"⟩
theorem rule_417873be954a_11 (e : Evidence) :
    review check_417873be954a_11 e = .matched ↔ confirmed check_417873be954a_11 e :=
  matched_iff check_417873be954a_11 e
example : tests check_417873be954a_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第十七条（节选）　业主依照《中华人民共和国民法典》和《物业管理条例》的规定，享有业主权利，
明列依据与办理记录核对
-/
def check_588eaf6617b7_17 : Rule :=
  ⟨"业主", .record, .rule, "依照《中华人民共和国民法典》和《物业管理条例》的规定", "享有业主权利"⟩
theorem rule_588eaf6617b7_17 (e : Evidence) :
    review check_588eaf6617b7_17 e = .matched ↔ confirmed check_588eaf6617b7_17 e :=
  matched_iff check_588eaf6617b7_17 e
example : tests check_588eaf6617b7_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第三十一条（节选）　根据国家规定建立健全生态保护补偿制度，
明列依据与办理记录核对
-/
def check_320925f3caed_31 : Rule :=
  ⟨"", .record, .rule, "根据国家规定", "建立健全生态保护补偿制度"⟩
theorem rule_320925f3caed_31 (e : Evidence) :
    review check_320925f3caed_31 e = .matched ↔ confirmed check_320925f3caed_31 e :=
  matched_iff check_320925f3caed_31 e
example : tests check_320925f3caed_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十条（节选）　生产者应当按照国家有关清洁生产的规定，优先选择易回收、易拆解、易降解、无毒无害或者低毒低害的材料以及有利于清洁生产的工艺和设备，
明列依据与办理记录核对
-/
def check_4f9a76a581cd_20 : Rule :=
  ⟨"生产者", .duty, .rule, "按照国家有关清洁生产的规定", "优先选择易回收、易拆解、易降解、无毒无害或者低毒低害的材料以及有利于清洁生产的工艺和设备"⟩
theorem rule_4f9a76a581cd_20 (e : Evidence) :
    review check_4f9a76a581cd_20 e = .matched ↔ confirmed check_4f9a76a581cd_20 e :=
  matched_iff check_4f9a76a581cd_20 e
example : tests check_4f9a76a581cd_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第四十四条（节选）　厨余垃圾、有害垃圾和其他垃圾处置服务单位应当按照分类标准接收生活垃圾，
明列依据与办理记录核对
-/
def check_4f9a76a581cd_44 : Rule :=
  ⟨"厨余垃圾、有害垃圾和其他垃圾处置服务单位", .duty, .standard, "按照分类标准", "接收生活垃圾"⟩
theorem rule_4f9a76a581cd_44 (e : Evidence) :
    review check_4f9a76a581cd_44 e = .matched ↔ confirmed check_4f9a76a581cd_44 e :=
  matched_iff check_4f9a76a581cd_44 e
example : tests check_4f9a76a581cd_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第六条（节选）　其他国家机关和单位按照各自职责，做好与社会信用相关的工作。
明列依据与办理记录核对
-/
def check_d15e3820234d_6 : Rule :=
  ⟨"其他国家机关和单位", .record, .division, "按照各自职责", "做好与社会信用相关的工作"⟩
theorem rule_d15e3820234d_6 (e : Evidence) :
    review check_d15e3820234d_6 e = .matched ↔ confirmed check_d15e3820234d_6 e :=
  matched_iff check_d15e3820234d_6 e
example : tests check_d15e3820234d_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第二十九条（节选）　种子管理机构在种子生产、经营、质量管理过程中的收费，按物价部门核定的标准执行。
明列依据与办理记录核对
-/
def check_11720c215635_29 : Rule :=
  ⟨"种子管理机构在种子生产、经营、质量管理过程中的收费，", .record, .standard, "按物价部门核定的标准", "执行"⟩
theorem rule_11720c215635_29 (e : Evidence) :
    review check_11720c215635_29 e = .matched ↔ confirmed check_11720c215635_29 e :=
  matched_iff check_11720c215635_29 e
example : tests check_11720c215635_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第九条（节选）　建设非营利性邮政设施，建设用地按照国家有关法律、法规的规定予以划拨，
明列依据与办理记录核对
-/
def check_282d85aeb833_9 : Rule :=
  ⟨"建设非营利性邮政设施，建设用地", .record, .rule, "按照国家有关法律、法规的规定", "予以划拨"⟩
theorem rule_282d85aeb833_9 (e : Evidence) :
    review check_282d85aeb833_9 e = .matched ↔ confirmed check_282d85aeb833_9 e :=
  matched_iff check_282d85aeb833_9 e
example : tests check_282d85aeb833_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第三十八条（节选）　渔业港口的管理，依照国务院的有关规定执行。
明列依据与办理记录核对
-/
def check_073d63c669fb_38 : Rule :=
  ⟨"渔业港口的管理，", .record, .rule, "依照国务院的有关规定", "执行"⟩
theorem rule_073d63c669fb_38 (e : Evidence) :
    review check_073d63c669fb_38 e = .matched ↔ confirmed check_073d63c669fb_38 e :=
  matched_iff check_073d63c669fb_38 e
example : tests check_073d63c669fb_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
