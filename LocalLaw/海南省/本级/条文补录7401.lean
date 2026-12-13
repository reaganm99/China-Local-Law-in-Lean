import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第十九条（节选）　选举程序依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定执行。
明列依据与办理记录核对
-/
def check_3763467d367c_19 : Rule :=
  ⟨"选举程序", .record, .rule, "依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定", "执行"⟩
theorem rule_3763467d367c_19 (e : Evidence) :
    review check_3763467d367c_19 e = .matched ↔ confirmed check_3763467d367c_19 e :=
  matched_iff check_3763467d367c_19 e
example : tests check_3763467d367c_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第四十条（节选）　乡镇人民代表大会代表的选举、补选，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《海南省县乡两级人民代表大会选举实施细则》等法律、法规的有关规定执行。
明列依据与办理记录核对
-/
def check_3763467d367c_40 : Rule :=
  ⟨"乡镇人民代表大会代表的选举、补选，", .record, .rule, "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《海南省县乡两级人民代表大会选举实施细则》等法律、法规的有关规定", "执行"⟩
theorem rule_3763467d367c_40 (e : Evidence) :
    review check_3763467d367c_40 e = .matched ↔ confirmed check_3763467d367c_40 e :=
  matched_iff check_3763467d367c_40 e
example : tests check_3763467d367c_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第十一条（节选）　对拒不执行省人大常委会作出的重大事项决定的，依照《海南省各级人民代表大会常务委员会监督条例》的有关规定处理。
明列依据与办理记录核对
-/
def check_20dd169fba70_11 : Rule :=
  ⟨"对拒不执行省人大常委会作出的重大事项决定的，", .record, .rule, "依照《海南省各级人民代表大会常务委员会监督条例》的有关规定", "处理"⟩
theorem rule_20dd169fba70_11 (e : Evidence) :
    review check_20dd169fba70_11 e = .matched ↔ confirmed check_20dd169fba70_11 e :=
  matched_iff check_20dd169fba70_11 e
example : tests check_20dd169fba70_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第四十四条（节选）　参与发展养老服务业的境外投资者，按照有关规定享受与境内投资者同等优惠扶持政策。
明列依据与办理记录核对
-/
def check_0fd56186d8c8_44 : Rule :=
  ⟨"参与发展养老服务业的境外投资者，", .record, .rule, "按照有关规定", "享受与境内投资者同等优惠扶持政策"⟩
theorem rule_0fd56186d8c8_44 (e : Evidence) :
    review check_0fd56186d8c8_44 e = .matched ↔ confirmed check_0fd56186d8c8_44 e :=
  matched_iff check_0fd56186d8c8_44 e
example : tests check_0fd56186d8c8_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第四十一条（节选）　外籍华人在本省的正当权益，依照法律法规和本省有关规定予以保护。
明列依据与办理记录核对
-/
def check_ce186ae79d0c_41 : Rule :=
  ⟨"外籍华人在本省的正当权益，", .record, .rule, "依照法律法规和本省有关规定", "予以保护"⟩
theorem rule_ce186ae79d0c_41 (e : Evidence) :
    review check_ce186ae79d0c_41 e = .matched ↔ confirmed check_ce186ae79d0c_41 e :=
  matched_iff check_ce186ae79d0c_41 e
example : tests check_ce186ae79d0c_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三十八条（节选）　在选民直接选举人民代表大会代表时，选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_0c99e12c1a6d_38 : Rule :=
  ⟨"在选民直接选举人民代表大会代表时，选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_0c99e12c1a6d_38 (e : Evidence) :
    review check_0c99e12c1a6d_38 e = .matched ↔ confirmed check_0c99e12c1a6d_38 e :=
  matched_iff check_0c99e12c1a6d_38 e
example : tests check_0c99e12c1a6d_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二十九条（节选）　国家安全机关依照法律、法规和国家有关规定，履行防范、制止和惩治间谍行为以外的危害国家安全行为的职责，
明列依据与办理记录核对
-/
def check_6023e6f6b01e_29 : Rule :=
  ⟨"国家安全机关", .record, .rule, "依照法律、法规和国家有关规定", "履行防范、制止和惩治间谍行为以外的危害国家安全行为的职责"⟩
theorem rule_6023e6f6b01e_29 (e : Evidence) :
    review check_6023e6f6b01e_29 e = .matched ↔ confirmed check_6023e6f6b01e_29 e :=
  matched_iff check_6023e6f6b01e_29 e
example : tests check_6023e6f6b01e_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第五十三条（节选）　本条例所规定的各种收费按有关规定执行。
明列依据与办理记录核对
-/
def check_814bb514de71_53 : Rule :=
  ⟨"本条例所规定的各种收费", .record, .rule, "按有关规定", "执行"⟩
theorem rule_814bb514de71_53 (e : Evidence) :
    review check_814bb514de71_53 e = .matched ↔ confirmed check_814bb514de71_53 e :=
  matched_iff check_814bb514de71_53 e
example : tests check_814bb514de71_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第五十四条（节选）　有本条例规定的违法行为的，依照有关规定记入信用档案，
明列依据与办理记录核对
-/
def check_9693e8ff41f2_54 : Rule :=
  ⟨"有本条例规定的违法行为的，", .record, .rule, "依照有关规定", "记入信用档案"⟩
theorem rule_9693e8ff41f2_54 (e : Evidence) :
    review check_9693e8ff41f2_54 e = .matched ↔ confirmed check_9693e8ff41f2_54 e :=
  matched_iff check_9693e8ff41f2_54 e
example : tests check_9693e8ff41f2_54 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十七条（节选）　社会组织或者个人依法举办的民办学校实施义务教育的，依照《中华人民共和国民办教育促进法》有关规定执行；
明列依据与办理记录核对
-/
def check_ad1ec645f7f7_57 : Rule :=
  ⟨"社会组织或者个人依法举办的民办学校实施义务教育的，", .record, .rule, "依照《中华人民共和国民办教育促进法》有关规定", "执行"⟩
theorem rule_ad1ec645f7f7_57 (e : Evidence) :
    review check_ad1ec645f7f7_57 e = .matched ↔ confirmed check_ad1ec645f7f7_57 e :=
  matched_iff check_ad1ec645f7f7_57 e
example : tests check_ad1ec645f7f7_57 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第三十二条（节选）　志愿服务活动的组织者安排志愿者到省外、境外从事志愿服务活动，按照国家和本条例的有关规定执行。
明列依据与办理记录核对
-/
def check_6f1dcee04ca7_32 : Rule :=
  ⟨"志愿服务活动的组织者安排志愿者到省外、境外从事志愿服务活动，", .record, .rule, "按照国家和本条例的有关规定", "执行"⟩
theorem rule_6f1dcee04ca7_32 (e : Evidence) :
    review check_6f1dcee04ca7_32 e = .matched ↔ confirmed check_6f1dcee04ca7_32 e :=
  matched_iff check_6f1dcee04ca7_32 e
example : tests check_6f1dcee04ca7_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第十一条（节选）　建设项目审批部门、规划行政主管部门依照无障碍环境建设标准做好审核工作，
明列依据与办理记录核对
-/
def check_a5a87b670d7f_11 : Rule :=
  ⟨"建设项目审批部门、规划行政主管部门", .record, .standard, "依照无障碍环境建设标准", "做好审核工作"⟩
theorem rule_a5a87b670d7f_11 (e : Evidence) :
    review check_a5a87b670d7f_11 e = .matched ↔ confirmed check_a5a87b670d7f_11 e :=
  matched_iff check_a5a87b670d7f_11 e
example : tests check_a5a87b670d7f_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第三十二条（节选）　有本条例规定的违法行为的，依照有关规定记入信用档案，
明列依据与办理记录核对
-/
def check_a5a87b670d7f_32 : Rule :=
  ⟨"有本条例规定的违法行为的，", .record, .rule, "依照有关规定", "记入信用档案"⟩
theorem rule_a5a87b670d7f_32 (e : Evidence) :
    review check_a5a87b670d7f_32 e = .matched ↔ confirmed check_a5a87b670d7f_32 e :=
  matched_iff check_a5a87b670d7f_32 e
example : tests check_a5a87b670d7f_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第五条（节选）　县级以上人民政府有关部门按照职责分工，共同做好本省气象灾害及其衍生、次生灾害的防御工作。
明列依据与办理记录核对
-/
def check_8dff7c4621df_5 : Rule :=
  ⟨"县级以上人民政府有关部门", .record, .division, "按照职责分工", "共同做好本省气象灾害及其衍生、次生灾害的防御工作"⟩
theorem rule_8dff7c4621df_5 (e : Evidence) :
    review check_8dff7c4621df_5 e = .matched ↔ confirmed check_8dff7c4621df_5 e :=
  matched_iff check_8dff7c4621df_5 e
example : tests check_8dff7c4621df_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第二十九条（节选）　气象主管机构所属气象台站应当按照职责和公共服务需要向社会统一发布灾害性天气警报和气象灾害预警信号，
实际情况和需要核对
-/
def check_8dff7c4621df_29 : Rule :=
  ⟨"气象主管机构所属气象台站", .duty, .need, "按照职责和公共服务需要", "向社会统一发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_8dff7c4621df_29 (e : Evidence) :
    review check_8dff7c4621df_29 e = .matched ↔ confirmed check_8dff7c4621df_29 e :=
  matched_iff check_8dff7c4621df_29 e
example : tests check_8dff7c4621df_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第三十五条（节选）　因建设或者其他原因造成永久基本农田污染的，依照环境保护法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_64607af8c7d6_35 : Rule :=
  ⟨"因建设或者其他原因造成永久基本农田污染的，", .record, .rule, "依照环境保护法律、法规的规定", "处理"⟩
theorem rule_64607af8c7d6_35 (e : Evidence) :
    review check_64607af8c7d6_35 e = .matched ↔ confirmed check_64607af8c7d6_35 e :=
  matched_iff check_64607af8c7d6_35 e
example : tests check_64607af8c7d6_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第二十条（节选）　省和市、县、自治县测绘地理信息主管部门应当按照国家有关规定，向社会提供公开和便捷的测绘成果服务，
明列依据与办理记录核对
-/
def check_259d9aa9d1dc_20 : Rule :=
  ⟨"省和市、县、自治县测绘地理信息主管部门", .duty, .rule, "按照国家有关规定", "向社会提供公开和便捷的测绘成果服务"⟩
theorem rule_259d9aa9d1dc_20 (e : Evidence) :
    review check_259d9aa9d1dc_20 e = .matched ↔ confirmed check_259d9aa9d1dc_20 e :=
  matched_iff check_259d9aa9d1dc_20 e
example : tests check_259d9aa9d1dc_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第十二条（节选）　自然保护区总体规划可以根据保护对象特点和保护发展需要，划定核心区、缓冲区和实验区，
明列依据与可选行为核对
-/
def check_91fccf5c65b4_12 : Rule :=
  ⟨"自然保护区总体规划", .option, .need, "根据保护对象特点和保护发展需要", "划定核心区、缓冲区和实验区"⟩
theorem rule_91fccf5c65b4_12 (e : Evidence) :
    review check_91fccf5c65b4_12 e = .matched ↔ confirmed check_91fccf5c65b4_12 e :=
  matched_iff check_91fccf5c65b4_12 e
example : tests check_91fccf5c65b4_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第三十三条（节选）　经批准在自然保护区内进行科研活动的单位和个人，应当按照约定的要求，将其活动形成的图表、照片、标本、论文等成果副本，
明列依据与办理记录核对
-/
def check_91fccf5c65b4_33 : Rule :=
  ⟨"经批准在自然保护区内进行科研活动的单位和个人，", .duty, .requirement, "按照约定的要求", "将其活动形成的图表、照片、标本、论文等成果副本"⟩
theorem rule_91fccf5c65b4_33 (e : Evidence) :
    review check_91fccf5c65b4_33 e = .matched ↔ confirmed check_91fccf5c65b4_33 e :=
  matched_iff check_91fccf5c65b4_33 e
example : tests check_91fccf5c65b4_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十条（节选）　县级以上人民政府计量行政部门按照国家计量授权管理办法的规定，可授权经考核合格的有关计量检定机构，
明列依据与办理记录核对
-/
def check_80853f44d315_10 : Rule :=
  ⟨"县级以上人民政府计量行政部门", .record, .rule, "按照国家计量授权管理办法的规定", "可授权经考核合格的有关计量检定机构"⟩
theorem rule_80853f44d315_10 (e : Evidence) :
    review check_80853f44d315_10 e = .matched ↔ confirmed check_80853f44d315_10 e :=
  matched_iff check_80853f44d315_10 e
example : tests check_80853f44d315_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四十九条（节选）　逾期不支付的，责令用人单位按应付金额50％以上100％以下的标准向职工协商代表加付赔偿金。
明列依据与办理记录核对
-/
def check_c4ae13643224_49 : Rule :=
  ⟨"逾期不支付的，责令用人单位", .record, .standard, "按应付金额50％以上100％以下的标准", "向职工协商代表加付赔偿金"⟩
theorem rule_c4ae13643224_49 (e : Evidence) :
    review check_c4ae13643224_49 e = .matched ↔ confirmed check_c4ae13643224_49 e :=
  matched_iff check_c4ae13643224_49 e
example : tests check_c4ae13643224_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第十三条（节选）　对饮用水水源按照不同水源特点和确保饮用水安全的要求，划定一定面积的水域、陆域作为饮用水水源保护区，
明列依据与办理记录核对
-/
def check_b5843ebd5bd0_13 : Rule :=
  ⟨"对饮用水水源", .record, .requirement, "按照不同水源特点和确保饮用水安全的要求", "划定一定面积的水域、陆域作为饮用水水源保护区"⟩
theorem rule_b5843ebd5bd0_13 (e : Evidence) :
    review check_b5843ebd5bd0_13 e = .matched ↔ confirmed check_b5843ebd5bd0_13 e :=
  matched_iff check_b5843ebd5bd0_13 e
example : tests check_b5843ebd5bd0_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十七条（节选）　对注册在海南自由贸易港并实质性运营的国际船舶及其辅助性业务经营者、船员服务机构和船舶检验机构，按照有关规定享受企业所得税优惠；
明列依据与办理记录核对
-/
def check_b4a055744cc3_37 : Rule :=
  ⟨"对注册在海南自由贸易港并实质性运营的国际船舶及其辅助性业务经营者、船员服务机构和船舶检验机构，", .record, .rule, "按照有关规定", "享受企业所得税优惠"⟩
theorem rule_b4a055744cc3_37 (e : Evidence) :
    review check_b4a055744cc3_37 e = .matched ↔ confirmed check_b4a055744cc3_37 e :=
  matched_iff check_b4a055744cc3_37 e
example : tests check_b4a055744cc3_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
