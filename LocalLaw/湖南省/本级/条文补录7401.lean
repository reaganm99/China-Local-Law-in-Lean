import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第二十二条（节选）　法律法规没有规定法律责任的，按照村规民约的规定进行处理。
明列依据与办理记录核对
-/
def check_d40ee9839b61_22 : Rule :=
  ⟨"法律法规没有规定法律责任的，", .record, .rule, "按照村规民约的规定", "进行处理"⟩
theorem rule_d40ee9839b61_22 (e : Evidence) :
    review check_d40ee9839b61_22 e = .matched ↔ confirmed check_d40ee9839b61_22 e :=
  matched_iff check_d40ee9839b61_22 e
example : tests check_d40ee9839b61_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第十五条（节选）　省人大常委会审议有关重大事项的议案或者报告的具体程序，按照《湖南省人民代表大会常务委员会议事规则》的规定执行。
明列依据与办理记录核对
-/
def check_89b11d5aa2ba_15 : Rule :=
  ⟨"省人大常委会审议有关重大事项的议案或者报告的具体程序，", .record, .rule, "按照《湖南省人民代表大会常务委员会议事规则》的规定", "执行"⟩
theorem rule_89b11d5aa2ba_15 (e : Evidence) :
    review check_89b11d5aa2ba_15 e = .matched ↔ confirmed check_89b11d5aa2ba_15 e :=
  matched_iff check_89b11d5aa2ba_15 e
example : tests check_89b11d5aa2ba_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十六条（节选）　涉及立法项目的议案，按照《湖南省地方立法条例》的规定处理。
明列依据与办理记录核对
-/
def check_6c4c3da238b9_16 : Rule :=
  ⟨"涉及立法项目的议案，", .record, .rule, "按照《湖南省地方立法条例》的规定", "处理"⟩
theorem rule_6c4c3da238b9_16 (e : Evidence) :
    review check_6c4c3da238b9_16 e = .matched ↔ confirmed check_6c4c3da238b9_16 e :=
  matched_iff check_6c4c3da238b9_16 e
example : tests check_6c4c3da238b9_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十四条（节选）　列入会议议程的地方性法规草案的审议和表决，按照《湖南省地方立法条例》的规定执行。
明列依据与办理记录核对
-/
def check_af71b7de1f3a_24 : Rule :=
  ⟨"列入会议议程的地方性法规草案的审议和表决，", .record, .rule, "按照《湖南省地方立法条例》的规定", "执行"⟩
theorem rule_af71b7de1f3a_24 (e : Evidence) :
    review check_af71b7de1f3a_24 e = .matched ↔ confirmed check_af71b7de1f3a_24 e :=
  matched_iff check_af71b7de1f3a_24 e
example : tests check_af71b7de1f3a_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十三条（节选）　对体育培训和体育经纪人的管理，按照国家和省人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_673dbdadd69f_13 : Rule :=
  ⟨"对体育培训和体育经纪人的管理，", .record, .rule, "按照国家和省人民政府的有关规定", "执行"⟩
theorem rule_673dbdadd69f_13 (e : Evidence) :
    review check_673dbdadd69f_13 e = .matched ↔ confirmed check_673dbdadd69f_13 e :=
  matched_iff check_673dbdadd69f_13 e
example : tests check_673dbdadd69f_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二十五条（节选）　全民健身设施管理单位和健身站（点）应当根据需要配备相应技术等级的社会体育指导人员，
实际情况和需要核对
-/
def check_b53a8b4113ec_25 : Rule :=
  ⟨"全民健身设施管理单位和健身站（点）", .duty, .need, "根据需要", "配备相应技术等级的社会体育指导人员"⟩
theorem rule_b53a8b4113ec_25 (e : Evidence) :
    review check_b53a8b4113ec_25 e = .matched ↔ confirmed check_b53a8b4113ec_25 e :=
  matched_iff check_b53a8b4113ec_25 e
example : tests check_b53a8b4113ec_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第三十一条（节选）　逾期不支付的，责令按照应付金额百分之五十以上一倍以下的标准，向劳动者加付赔偿金。
明列依据与办理记录核对
-/
def check_869b89dc5a13_31 : Rule :=
  ⟨"逾期不支付的，责令", .record, .standard, "按照应付金额百分之五十以上一倍以下的标准", "向劳动者加付赔偿金"⟩
theorem rule_869b89dc5a13_31 (e : Evidence) :
    review check_869b89dc5a13_31 e = .matched ↔ confirmed check_869b89dc5a13_31 e :=
  matched_iff check_869b89dc5a13_31 e
example : tests check_869b89dc5a13_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第四十条（节选）　福利彩票和体育彩票等有奖募捐按照国家彩票管理的有关规定执行。
明列依据与办理记录核对
-/
def check_34028403cd11_40 : Rule :=
  ⟨"福利彩票和体育彩票等有奖募捐", .record, .rule, "按照国家彩票管理的有关规定", "执行"⟩
theorem rule_34028403cd11_40 (e : Evidence) :
    review check_34028403cd11_40 e = .matched ↔ confirmed check_34028403cd11_40 e :=
  matched_iff check_34028403cd11_40 e
example : tests check_34028403cd11_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十九条（节选）　县级以上人民代表大会常务委员会听取和审议国民经济和社会发展计划的执行情况报告的具体程序按照《湖南省人民代表大会常务委员会关于加强经济工作监督的决定》的规定执行，
明列依据与办理记录核对
-/
def check_937e2cef25da_19 : Rule :=
  ⟨"县级以上人民代表大会常务委员会听取和审议国民经济和社会发展计划的执行情况报告的具体程序", .record, .rule, "按照《湖南省人民代表大会常务委员会关于加强经济工作监督的决定》的规定", "执行"⟩
theorem rule_937e2cef25da_19 (e : Evidence) :
    review check_937e2cef25da_19 e = .matched ↔ confirmed check_937e2cef25da_19 e :=
  matched_iff check_937e2cef25da_19 e
example : tests check_937e2cef25da_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第二十条（节选）　县级以上人民代表大会常务委员会审查和批准决算、听取和审议预算执行情况报告的具体程序、重点审查内容，按照《中华人民共和国预算法》《湖南省预算审查监督条例》的规定执行。
明列依据与办理记录核对
-/
def check_937e2cef25da_20 : Rule :=
  ⟨"县级以上人民代表大会常务委员会审查和批准决算、听取和审议预算执行情况报告的具体程序、重点审查内容，", .record, .rule, "按照《中华人民共和国预算法》《湖南省预算审查监督条例》的规定", "执行"⟩
theorem rule_937e2cef25da_20 (e : Evidence) :
    review check_937e2cef25da_20 e = .matched ↔ confirmed check_937e2cef25da_20 e :=
  matched_iff check_937e2cef25da_20 e
example : tests check_937e2cef25da_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十条（节选）　少数民族的代表名额依照法律和本细则规定确定；
明列依据与办理记录核对
-/
def check_27397d0c188a_30 : Rule :=
  ⟨"少数民族的代表名额", .record, .rule, "依照法律和本细则规定", "确定"⟩
theorem rule_27397d0c188a_30 (e : Evidence) :
    review check_27397d0c188a_30 e = .matched ↔ confirmed check_27397d0c188a_30 e :=
  matched_iff check_27397d0c188a_30 e
example : tests check_27397d0c188a_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十四条（节选）　在选民直接选举人民代表大会代表时，选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_27397d0c188a_34 : Rule :=
  ⟨"在选民直接选举人民代表大会代表时，选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_27397d0c188a_34 (e : Evidence) :
    review check_27397d0c188a_34 e = .matched ↔ confirmed check_27397d0c188a_34 e :=
  matched_iff check_27397d0c188a_34 e
example : tests check_27397d0c188a_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十八条（节选）　政府规章制定的具体程序，按照国务院的规定执行。
明列依据与办理记录核对
-/
def check_fc8a9b27dd84_48 : Rule :=
  ⟨"政府规章制定的具体程序，", .record, .rule, "按照国务院的规定", "执行"⟩
theorem rule_fc8a9b27dd84_48 (e : Evidence) :
    review check_fc8a9b27dd84_48 e = .matched ↔ confirmed check_fc8a9b27dd84_48 e :=
  matched_iff check_fc8a9b27dd84_48 e
example : tests check_fc8a9b27dd84_48 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第七条（节选）　为国家利益和社会公共利益作出突出贡献的宗教团体、宗教院校、宗教活动场所和宗教教职人员，按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_39a4b2aab65b_7 : Rule :=
  ⟨"为国家利益和社会公共利益作出突出贡献的宗教团体、宗教院校、宗教活动场所和宗教教职人员，", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_39a4b2aab65b_7 (e : Evidence) :
    review check_39a4b2aab65b_7 e = .matched ↔ confirmed check_39a4b2aab65b_7 e :=
  matched_iff check_39a4b2aab65b_7 e
example : tests check_39a4b2aab65b_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第四十一条（节选）　宗教团体、宗教院校、宗教活动场所可以按照国家有关规定，从事以自养为目的的经营活动，
明列依据与可选行为核对
-/
def check_39a4b2aab65b_41 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", .option, .rule, "按照国家有关规定", "从事以自养为目的的经营活动"⟩
theorem rule_39a4b2aab65b_41 (e : Evidence) :
    review check_39a4b2aab65b_41 e = .matched ↔ confirmed check_39a4b2aab65b_41 e :=
  matched_iff check_39a4b2aab65b_41 e
example : tests check_39a4b2aab65b_41 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十三条（节选）　对公路造成损害的，还应当按照公路赔偿标准予以赔偿。
明列依据与办理记录核对
-/
def check_34628f8b2e6d_33 : Rule :=
  ⟨"对公路造成损害的，还", .duty, .standard, "按照公路赔偿标准", "予以赔偿"⟩
theorem rule_34628f8b2e6d_33 (e : Evidence) :
    review check_34628f8b2e6d_33 e = .matched ↔ confirmed check_34628f8b2e6d_33 e :=
  matched_iff check_34628f8b2e6d_33 e
example : tests check_34628f8b2e6d_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第二十四条（节选）　村农民技术员协助开展公益性农业技术推广活动的，按照规定给予补助。
明列依据与办理记录核对
-/
def check_0850954ee4bd_24 : Rule :=
  ⟨"村农民技术员协助开展公益性农业技术推广活动的，", .record, .rule, "按照规定", "给予补助"⟩
theorem rule_0850954ee4bd_24 (e : Evidence) :
    review check_0850954ee4bd_24 e = .matched ↔ confirmed check_0850954ee4bd_24 e :=
  matched_iff check_0850954ee4bd_24 e
example : tests check_0850954ee4bd_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十三条（节选）　在充分尊重农村村民意愿的前提下，可以依据国土空间规划，以乡（镇）或者村为单位开展全域土地综合整治，
明列依据与可选行为核对
-/
def check_291b9d3cfd4d_43 : Rule :=
  ⟨"在充分尊重农村村民意愿的前提下，", .option, .plan, "依据国土空间规划", "以乡（镇）或者村为单位开展全域土地综合整治"⟩
theorem rule_291b9d3cfd4d_43 (e : Evidence) :
    review check_291b9d3cfd4d_43 e = .matched ↔ confirmed check_291b9d3cfd4d_43 e :=
  matched_iff check_291b9d3cfd4d_43 e
example : tests check_291b9d3cfd4d_43 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十七条（节选）　县级以上人民政府自然资源、农业农村主管部门和乡（镇）人民政府按照各自职责，建立土地巡查、违法信息共享、违法案件查处和举报等制度，
明列依据与办理记录核对
-/
def check_291b9d3cfd4d_47 : Rule :=
  ⟨"县级以上人民政府自然资源、农业农村主管部门和乡（镇）人民政府", .record, .division, "按照各自职责", "建立土地巡查、违法信息共享、违法案件查处和举报等制度"⟩
theorem rule_291b9d3cfd4d_47 (e : Evidence) :
    review check_291b9d3cfd4d_47 e = .matched ↔ confirmed check_291b9d3cfd4d_47 e :=
  matched_iff check_291b9d3cfd4d_47 e
example : tests check_291b9d3cfd4d_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第十条（节选）　失业人员、进城务工的农村劳动者参加职业培训的，按照规定享受职业培训补贴；
明列依据与办理记录核对
-/
def check_af64e3cfc67c_10 : Rule :=
  ⟨"失业人员、进城务工的农村劳动者参加职业培训的，", .record, .rule, "按照规定", "享受职业培训补贴"⟩
theorem rule_af64e3cfc67c_10 (e : Evidence) :
    review check_af64e3cfc67c_10 e = .matched ↔ confirmed check_af64e3cfc67c_10 e :=
  matched_iff check_af64e3cfc67c_10 e
example : tests check_af64e3cfc67c_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十七条（节选）　地方各级人民政府根据实际情况，给予同级工会一定经费补助。
实际情况和需要核对
-/
def check_5b42be4ab311_27 : Rule :=
  ⟨"地方各级人民政府", .record, .circumstance, "根据实际情况", "给予同级工会一定经费补助"⟩
theorem rule_5b42be4ab311_27 (e : Evidence) :
    review check_5b42be4ab311_27 e = .matched ↔ confirmed check_5b42be4ab311_27 e :=
  matched_iff check_5b42be4ab311_27 e
example : tests check_5b42be4ab311_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第七条（节选）　上级人民政府根据民族自治地方的实际，优先安排基础设施建设项目。
实际情况和需要核对
-/
def check_643b93908dd5_7 : Rule :=
  ⟨"上级人民政府", .record, .circumstance, "根据民族自治地方的实际", "优先安排基础设施建设项目"⟩
theorem rule_643b93908dd5_7 (e : Evidence) :
    review check_643b93908dd5_7 e = .matched ↔ confirmed check_643b93908dd5_7 e :=
  matched_iff check_643b93908dd5_7 e
example : tests check_643b93908dd5_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第三十三条（节选）　上级国家机关有计划地选派民族自治地方的少数民族干部到上级机关、经济相对发达地区交流或者挂职锻炼，根据民族自治地方的需要，组织和选派经济相对发达地区的专业人才到民族自治地方工作。
实际情况和需要核对
-/
def check_643b93908dd5_33 : Rule :=
  ⟨"上级国家机关有计划地选派民族自治地方的少数民族干部到上级机关、经济相对发达地区交流或者挂职锻炼，", .record, .need, "根据民族自治地方的需要", "组织和选派经济相对发达地区的专业人才到民族自治地方工作"⟩
theorem rule_643b93908dd5_33 (e : Evidence) :
    review check_643b93908dd5_33 e = .matched ↔ confirmed check_643b93908dd5_33 e :=
  matched_iff check_643b93908dd5_33 e
example : tests check_643b93908dd5_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第三十二条（节选）　对乘坐城市公共客运交通工具的老年人按照政府有关规定实行免费或者提供票价优惠。
明列依据与办理记录核对
-/
def check_7771e2965c12_32 : Rule :=
  ⟨"对乘坐城市公共客运交通工具的老年人", .record, .rule, "按照政府有关规定", "实行免费或者提供票价优惠"⟩
theorem rule_7771e2965c12_32 (e : Evidence) :
    review check_7771e2965c12_32 e = .matched ↔ confirmed check_7771e2965c12_32 e :=
  matched_iff check_7771e2965c12_32 e
example : tests check_7771e2965c12_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第十九条（节选）　新建、扩建、改建本办法第十六条规定以外的其他建设工程，必须按照国家颁布的地震烈度区划图或者地震动参数区划图确定抗震设防要求，进行抗震设防。
明列依据与办理记录核对
-/
def check_119536dbe657_19 : Rule :=
  ⟨"新建、扩建、改建本办法第十六条规定以外的其他建设工程，", .duty, .requirement, "按照国家颁布的地震烈度区划图或者地震动参数区划图确定抗震设防要求", "进行抗震设防"⟩
theorem rule_119536dbe657_19 (e : Evidence) :
    review check_119536dbe657_19 e = .matched ↔ confirmed check_119536dbe657_19 e :=
  matched_iff check_119536dbe657_19 e
example : tests check_119536dbe657_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第三十二条（节选）　审计机关可以依照国家和省人民政府的规定，向有关部门通报或者向社会公布有关事项的审计结果，
明列依据与可选行为核对
-/
def check_eea4adf1c38c_32 : Rule :=
  ⟨"审计机关", .option, .rule, "依照国家和省人民政府的规定", "向有关部门通报或者向社会公布有关事项的审计结果"⟩
theorem rule_eea4adf1c38c_32 (e : Evidence) :
    review check_eea4adf1c38c_32 e = .matched ↔ confirmed check_eea4adf1c38c_32 e :=
  matched_iff check_eea4adf1c38c_32 e
example : tests check_eea4adf1c38c_32 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第七条（节选）　对为促进家庭教育发展做出突出贡献的集体和个人,按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_1a7c0d9fe3ff_7 : Rule :=
  ⟨"对为促进家庭教育发展做出突出贡献的集体和个人,", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_1a7c0d9fe3ff_7 (e : Evidence) :
    review check_1a7c0d9fe3ff_7 e = .matched ↔ confirmed check_1a7c0d9fe3ff_7 e :=
  matched_iff check_1a7c0d9fe3ff_7 e
example : tests check_1a7c0d9fe3ff_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第八条（节选）　崀山风景名胜区总体规划及详细规划的编制、报批和修改，严格按照国务院《风景名胜区条例》的规定执行。
明列依据与办理记录核对
-/
def check_a7a7aa1d3ac1_8 : Rule :=
  ⟨"崀山风景名胜区总体规划及详细规划的编制、报批和修改，严格", .record, .rule, "按照国务院《风景名胜区条例》的规定", "执行"⟩
theorem rule_a7a7aa1d3ac1_8 (e : Evidence) :
    review check_a7a7aa1d3ac1_8 e = .matched ↔ confirmed check_a7a7aa1d3ac1_8 e :=
  matched_iff check_a7a7aa1d3ac1_8 e
example : tests check_a7a7aa1d3ac1_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第六条（节选）　监理单位的资质等级核定、业务范围和审批权限，按照国家和省人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_abcd02e455d4_6 : Rule :=
  ⟨"监理单位的资质等级核定、业务范围和审批权限，", .record, .rule, "按照国家和省人民政府的有关规定", "执行"⟩
theorem rule_abcd02e455d4_6 (e : Evidence) :
    review check_abcd02e455d4_6 e = .matched ↔ confirmed check_abcd02e455d4_6 e :=
  matched_iff check_abcd02e455d4_6 e
example : tests check_abcd02e455d4_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三十三条（节选）　建设工程监理费计取标准按照国家有关规定执行，
明列依据与办理记录核对
-/
def check_abcd02e455d4_33 : Rule :=
  ⟨"建设工程监理费计取标准", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_abcd02e455d4_33 (e : Evidence) :
    review check_abcd02e455d4_33 e = .matched ↔ confirmed check_abcd02e455d4_33 e :=
  matched_iff check_abcd02e455d4_33 e
example : tests check_abcd02e455d4_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第三十四条（节选）　志愿服务活动组织者招募境外志愿者以及安排志愿者到省外、境外从事志愿服务活动，按照国家和本条例的有关规定执行。
明列依据与办理记录核对
-/
def check_5f2c037b88ce_34 : Rule :=
  ⟨"志愿服务活动组织者招募境外志愿者以及安排志愿者到省外、境外从事志愿服务活动，", .record, .rule, "按照国家和本条例的有关规定", "执行"⟩
theorem rule_5f2c037b88ce_34 (e : Evidence) :
    review check_5f2c037b88ce_34 e = .matched ↔ confirmed check_5f2c037b88ce_34 e :=
  matched_iff check_5f2c037b88ce_34 e
example : tests check_5f2c037b88ce_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第十三条（节选）　其他水利工程根据县级以上人民政府的要求承担公益性任务所发生的费用，
明列依据与办理记录核对
-/
def check_d4af416641b6_13 : Rule :=
  ⟨"其他水利工程", .record, .requirement, "根据县级以上人民政府的要求", "承担公益性任务所发生的费用"⟩
theorem rule_d4af416641b6_13 (e : Evidence) :
    review check_d4af416641b6_13 e = .matched ↔ confirmed check_d4af416641b6_13 e :=
  matched_iff check_d4af416641b6_13 e
example : tests check_d4af416641b6_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第三十条（节选）　4.按照有关生态环境保护规定做好生态环境修复工作；
明列依据与办理记录核对
-/
def check_21f949f58c39_30 : Rule :=
  ⟨"4.", .record, .rule, "按照有关生态环境保护规定", "做好生态环境修复工作"⟩
theorem rule_21f949f58c39_30 (e : Evidence) :
    review check_21f949f58c39_30 e = .matched ↔ confirmed check_21f949f58c39_30 e :=
  matched_iff check_21f949f58c39_30 e
example : tests check_21f949f58c39_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十五条（节选）　电力设施保护范围和保护区按照《电力设施保护条例》的规定确定。
明列依据与办理记录核对
-/
def check_bde946273f03_15 : Rule :=
  ⟨"电力设施保护范围和保护区", .record, .rule, "按照《电力设施保护条例》的规定", "确定"⟩
theorem rule_bde946273f03_15 (e : Evidence) :
    review check_bde946273f03_15 e = .matched ↔ confirmed check_bde946273f03_15 e :=
  matched_iff check_bde946273f03_15 e
example : tests check_bde946273f03_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第二十条（节选）　风景名胜区管理机构根据旅游发展需要，适当安排符合条件的当地村（居）民就业，
实际情况和需要核对
-/
def check_702541819ee8_20 : Rule :=
  ⟨"风景名胜区管理机构", .record, .need, "根据旅游发展需要", "适当安排符合条件的当地村（居）民就业"⟩
theorem rule_702541819ee8_20 (e : Evidence) :
    review check_702541819ee8_20 e = .matched ↔ confirmed check_702541819ee8_20 e :=
  matched_iff check_702541819ee8_20 e
example : tests check_702541819ee8_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第三十一条（节选）　互联网用户公众账号生产运营者的账号注册地、账号实际运营地不一致的，按照相关规定处理。
明列依据与办理记录核对
-/
def check_b68416f482f4_31 : Rule :=
  ⟨"互联网用户公众账号生产运营者的账号注册地、账号实际运营地不一致的，", .record, .rule, "按照相关规定", "处理"⟩
theorem rule_b68416f482f4_31 (e : Evidence) :
    review check_b68416f482f4_31 e = .matched ↔ confirmed check_b68416f482f4_31 e :=
  matched_iff check_b68416f482f4_31 e
example : tests check_b68416f482f4_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十一条（节选）　见义勇为人员符合嘉奖、记功、授予劳动模范或者先进工作者等行政奖励条件的，按照有关规定给予奖励。
明列依据与办理记录核对
-/
def check_8e02ce192b2c_11 : Rule :=
  ⟨"见义勇为人员符合嘉奖、记功、授予劳动模范或者先进工作者等行政奖励条件的，", .record, .rule, "按照有关规定", "给予奖励"⟩
theorem rule_8e02ce192b2c_11 (e : Evidence) :
    review check_8e02ce192b2c_11 e = .matched ↔ confirmed check_8e02ce192b2c_11 e :=
  matched_iff check_8e02ce192b2c_11 e
example : tests check_8e02ce192b2c_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第十条（节选）　县级以上人民政府财政部门应当根据职责分工，督促预算单位完善资产采购、入库登记、保管清查等管理制度，
明列依据与办理记录核对
-/
def check_08176057a61a_10 : Rule :=
  ⟨"县级以上人民政府财政部门", .duty, .division, "根据职责分工", "督促预算单位完善资产采购、入库登记、保管清查等管理制度"⟩
theorem rule_08176057a61a_10 (e : Evidence) :
    review check_08176057a61a_10 e = .matched ↔ confirmed check_08176057a61a_10 e :=
  matched_iff check_08176057a61a_10 e
example : tests check_08176057a61a_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第二十二条（节选）　对企业、个人涉及财政事项的行为，按照有关法律、法规、规章的规定进行监督。
明列依据与办理记录核对
-/
def check_08176057a61a_22 : Rule :=
  ⟨"对企业、个人涉及财政事项的行为，", .record, .rule, "按照有关法律、法规、规章的规定", "进行监督"⟩
theorem rule_08176057a61a_22 (e : Evidence) :
    review check_08176057a61a_22 e = .matched ↔ confirmed check_08176057a61a_22 e :=
  matched_iff check_08176057a61a_22 e
example : tests check_08176057a61a_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第七条（节选）　按照机构编制管理相关规定，推进机构设置和职能配置优化协同高效。
明列依据与办理记录核对
-/
def check_92f6502760a3_7 : Rule :=
  ⟨"", .record, .rule, "按照机构编制管理相关规定", "推进机构设置和职能配置优化协同高效"⟩
theorem rule_92f6502760a3_7 (e : Evidence) :
    review check_92f6502760a3_7 e = .matched ↔ confirmed check_92f6502760a3_7 e :=
  matched_iff check_92f6502760a3_7 e
example : tests check_92f6502760a3_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第八条（节选）　韶山风景名胜区实行分级保护，按照韶山风景名胜区总体规划，分为一级保护区、二级保护区、三级保护区。
明列依据与办理记录核对
-/
def check_0810c7e216df_8 : Rule :=
  ⟨"韶山风景名胜区实行分级保护，", .record, .plan, "按照韶山风景名胜区总体规划", "分为一级保护区、二级保护区、三级保护区"⟩
theorem rule_0810c7e216df_8 (e : Evidence) :
    review check_0810c7e216df_8 e = .matched ↔ confirmed check_0810c7e216df_8 e :=
  matched_iff check_0810c7e216df_8 e
example : tests check_0810c7e216df_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第八条（节选）　风景名胜区分为国家级风景名胜区和省级风景名胜区，其申报和设立按照国务院《风景名胜区条例》和其他有关规定办理。
明列依据与办理记录核对
-/
def check_5c502569772d_8 : Rule :=
  ⟨"风景名胜区分为国家级风景名胜区和省级风景名胜区，其申报和设立", .record, .rule, "按照国务院《风景名胜区条例》和其他有关规定", "办理"⟩
theorem rule_5c502569772d_8 (e : Evidence) :
    review check_5c502569772d_8 e = .matched ↔ confirmed check_5c502569772d_8 e :=
  matched_iff check_5c502569772d_8 e
example : tests check_5c502569772d_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第十条（节选）　风景名胜区总体规划和详细规划编制要求和审批程序按照国务院《风景名胜区条例》和其他有关规定执行。
明列依据与办理记录核对
-/
def check_5c502569772d_10 : Rule :=
  ⟨"风景名胜区总体规划和详细规划编制要求和审批程序", .record, .rule, "按照国务院《风景名胜区条例》和其他有关规定", "执行"⟩
theorem rule_5c502569772d_10 (e : Evidence) :
    review check_5c502569772d_10 e = .matched ↔ confirmed check_5c502569772d_10 e :=
  matched_iff check_5c502569772d_10 e
example : tests check_5c502569772d_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十条（节选）　高新区所在地设区的市、自治州人民政府应当按照产业集聚、土地集约、功能配套的要求编制高新区发展规划，
明列依据与办理记录核对
-/
def check_416b856e0530_30 : Rule :=
  ⟨"高新区所在地设区的市、自治州人民政府", .duty, .requirement, "按照产业集聚、土地集约、功能配套的要求", "编制高新区发展规划"⟩
theorem rule_416b856e0530_30 (e : Evidence) :
    review check_416b856e0530_30 e = .matched ↔ confirmed check_416b856e0530_30 e :=
  matched_iff check_416b856e0530_30 e
example : tests check_416b856e0530_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
