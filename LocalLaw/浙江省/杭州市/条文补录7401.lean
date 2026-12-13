import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第二十条（节选）　国家对度假区的优惠政策有规定的，按国家规定执行。
明列依据与办理记录核对
-/
def check_c878bac02b72_20 : Rule :=
  ⟨"国家对度假区的优惠政策有规定的，", .record, .rule, "按国家规定", "执行"⟩
theorem rule_c878bac02b72_20 (e : Evidence) :
    review check_c878bac02b72_20 e = .matched ↔ confirmed check_c878bac02b72_20 e :=
  matched_iff check_c878bac02b72_20 e
example : tests check_c878bac02b72_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第八条（节选）　对在乡村建设工作中作出显著成绩的单位和个人，按照有关规定给予褒扬。
明列依据与办理记录核对
-/
def check_b5495c42a799_8 : Rule :=
  ⟨"对在乡村建设工作中作出显著成绩的单位和个人，", .record, .rule, "按照有关规定", "给予褒扬"⟩
theorem rule_b5495c42a799_8 (e : Evidence) :
    review check_b5495c42a799_8 e = .matched ↔ confirmed check_b5495c42a799_8 e :=
  matched_iff check_b5495c42a799_8 e
example : tests check_b5495c42a799_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第十四条（节选）　游乐设施的设计、安装、竣工验收，按国家有关规定办理。
明列依据与办理记录核对
-/
def check_f8c0ebd8656b_14 : Rule :=
  ⟨"游乐设施的设计、安装、竣工验收，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_f8c0ebd8656b_14 (e : Evidence) :
    review check_f8c0ebd8656b_14 e = .matched ↔ confirmed check_f8c0ebd8656b_14 e :=
  matched_iff check_f8c0ebd8656b_14 e
example : tests check_f8c0ebd8656b_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三十八条（节选）　与历史文化名城保护有关的奖励或者惩戒信息，应当按照信用管理的规定，纳入单位或者个人的社会信用档案。
明列依据与办理记录核对
-/
def check_f480ea87c881_38 : Rule :=
  ⟨"与历史文化名城保护有关的奖励或者惩戒信息，", .duty, .rule, "按照信用管理的规定", "纳入单位或者个人的社会信用档案"⟩
theorem rule_f480ea87c881_38 (e : Evidence) :
    review check_f480ea87c881_38 e = .matched ↔ confirmed check_f480ea87c881_38 e :=
  matched_iff check_f480ea87c881_38 e
example : tests check_f480ea87c881_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三十九条（节选）　房屋征收部门与被征收人、公房管理部门直管公房或者单位自管公房的承租人应当依照法律、行政法规、省的地方性法规和本条例的规定签订补偿协议。
明列依据与办理记录核对
-/
def check_054605e2efb7_39 : Rule :=
  ⟨"房屋征收部门与被征收人、公房管理部门直管公房或者单位自管公房的承租人", .duty, .rule, "依照法律、行政法规、省的地方性法规和本条例的规定", "签订补偿协议"⟩
theorem rule_054605e2efb7_39 (e : Evidence) :
    review check_054605e2efb7_39 e = .matched ↔ confirmed check_054605e2efb7_39 e :=
  matched_iff check_054605e2efb7_39 e
example : tests check_054605e2efb7_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第八条（节选）　建设用地单位和个人按规定缴纳建设用地相关费用。
明列依据与办理记录核对
-/
def check_05bb26118c4f_8 : Rule :=
  ⟨"建设用地单位和个人", .record, .rule, "按规定", "缴纳建设用地相关费用"⟩
theorem rule_05bb26118c4f_8 (e : Evidence) :
    review check_05bb26118c4f_8 e = .matched ↔ confirmed check_05bb26118c4f_8 e :=
  matched_iff check_05bb26118c4f_8 e
example : tests check_05bb26118c4f_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第九条（节选）　行政区划名称，按行政区划管理的有关规定办理。
明列依据与办理记录核对
-/
def check_de0b118bafec_9 : Rule :=
  ⟨"行政区划名称，", .record, .rule, "按行政区划管理的有关规定", "办理"⟩
theorem rule_de0b118bafec_9 (e : Evidence) :
    review check_de0b118bafec_9 e = .matched ↔ confirmed check_de0b118bafec_9 e :=
  matched_iff check_de0b118bafec_9 e
example : tests check_de0b118bafec_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第四十四条（节选）　本条例涉及萧山区、余杭区人民政府及其有关行政管理部门职权的，按照省、市有关规定办理。
明列依据与办理记录核对
-/
def check_1b4dd39acc1e_44 : Rule :=
  ⟨"本条例涉及萧山区、余杭区人民政府及其有关行政管理部门职权的，", .record, .rule, "按照省、市有关规定", "办理"⟩
theorem rule_1b4dd39acc1e_44 (e : Evidence) :
    review check_1b4dd39acc1e_44 e = .matched ↔ confirmed check_1b4dd39acc1e_44 e :=
  matched_iff check_1b4dd39acc1e_44 e
example : tests check_1b4dd39acc1e_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十二条（节选）　学前教育机构的用水、用电、用气等价格以及垃圾清运等公共服务的收费按照义务教育阶段中小学的标准执行。
明列依据与办理记录核对
-/
def check_6414920be96c_32 : Rule :=
  ⟨"学前教育机构的用水、用电、用气等价格以及垃圾清运等公共服务的收费", .record, .standard, "按照义务教育阶段中小学的标准", "执行"⟩
theorem rule_6414920be96c_32 (e : Evidence) :
    review check_6414920be96c_32 e = .matched ↔ confirmed check_6414920be96c_32 e :=
  matched_iff check_6414920be96c_32 e
example : tests check_6414920be96c_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十三条（节选）　民办学前教育机构按照国家、省、市有关规定，在立项、建设用地、建设规费、税收等方面享受优惠政策，
明列依据与办理记录核对
-/
def check_6414920be96c_33 : Rule :=
  ⟨"民办学前教育机构", .record, .rule, "按照国家、省、市有关规定", "在立项、建设用地、建设规费、税收等方面享受优惠政策"⟩
theorem rule_6414920be96c_33 (e : Evidence) :
    review check_6414920be96c_33 e = .matched ↔ confirmed check_6414920be96c_33 e :=
  matched_iff check_6414920be96c_33 e
example : tests check_6414920be96c_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第二十九条（节选）　巡游出租车运费按照有关规定实行政府定价或者政府指导价，
明列依据与办理记录核对
-/
def check_4aceeae286f2_29 : Rule :=
  ⟨"巡游出租车运费", .record, .rule, "按照有关规定", "实行政府定价或者政府指导价"⟩
theorem rule_4aceeae286f2_29 (e : Evidence) :
    review check_4aceeae286f2_29 e = .matched ↔ confirmed check_4aceeae286f2_29 e :=
  matched_iff check_4aceeae286f2_29 e
example : tests check_4aceeae286f2_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第二十八条（节选）　本条例涉及萧山、余杭两区人民政府及有关行政主管部门职权的，按省、市有关规定办理。
明列依据与办理记录核对
-/
def check_19a52761a995_28 : Rule :=
  ⟨"本条例涉及萧山、余杭两区人民政府及有关行政主管部门职权的，", .record, .rule, "按省、市有关规定", "办理"⟩
theorem rule_19a52761a995_28 (e : Evidence) :
    review check_19a52761a995_28 e = .matched ↔ confirmed check_19a52761a995_28 e :=
  matched_iff check_19a52761a995_28 e
example : tests check_19a52761a995_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三条（节选）　城市河道设施的管理依照《杭州市河湖保护治理条例》的规定执行。
明列依据与办理记录核对
-/
def check_8afb9d0ad596_3 : Rule :=
  ⟨"城市河道设施的管理", .record, .rule, "依照《杭州市河湖保护治理条例》的规定", "执行"⟩
theorem rule_8afb9d0ad596_3 (e : Evidence) :
    review check_8afb9d0ad596_3 e = .matched ↔ confirmed check_8afb9d0ad596_3 e :=
  matched_iff check_8afb9d0ad596_3 e
example : tests check_8afb9d0ad596_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第八条（节选）　在《杭州市历史文化名城保护规划》确定的保护区内进行建设以及本市行政区域内历史文化保护区的认定和公布，按照《浙江省历史文化名城保护条例》规定执行。
明列依据与办理记录核对
-/
def check_a32a112b6f94_8 : Rule :=
  ⟨"在《杭州市历史文化名城保护规划》确定的保护区内进行建设以及本市行政区域内历史文化保护区的认定和公布，", .record, .rule, "按照《浙江省历史文化名城保护条例》规定", "执行"⟩
theorem rule_a32a112b6f94_8 (e : Evidence) :
    review check_a32a112b6f94_8 e = .matched ↔ confirmed check_a32a112b6f94_8 e :=
  matched_iff check_a32a112b6f94_8 e
example : tests check_a32a112b6f94_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第二十六条（节选）　市和区、县（市）人民政府对在机关运行资产管理工作中推行改革创新、提升管理效能、落实集约节约要求等方面做出显著成绩的单位和个人，按照有关规定，给予褒扬激励。
明列依据与办理记录核对
-/
def check_12d462e179fe_26 : Rule :=
  ⟨"市和区、县（市）人民政府对在机关运行资产管理工作中推行改革创新、提升管理效能、落实集约节约要求等方面做出显著成绩的单位和个人，", .record, .rule, "按照有关规定", "给予褒扬激励"⟩
theorem rule_12d462e179fe_26 (e : Evidence) :
    review check_12d462e179fe_26 e = .matched ↔ confirmed check_12d462e179fe_26 e :=
  matched_iff check_12d462e179fe_26 e
example : tests check_12d462e179fe_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第十条（节选）　市和区、县（市）人民政府及其有关部门对在矛盾纠纷预防和多元化解工作中做出显著成绩的单位和个人，按照有关规定给予褒扬。
明列依据与办理记录核对
-/
def check_903ecd00d8eb_10 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门对在矛盾纠纷预防和多元化解工作中做出显著成绩的单位和个人，", .record, .rule, "按照有关规定", "给予褒扬"⟩
theorem rule_903ecd00d8eb_10 (e : Evidence) :
    review check_903ecd00d8eb_10 e = .matched ↔ confirmed check_903ecd00d8eb_10 e :=
  matched_iff check_903ecd00d8eb_10 e
example : tests check_903ecd00d8eb_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第六条（节选）　本市其他国家机关、法律法规授权的具有管理公共事务职能的组织（以下统称行业领域信用管理部门），按照各自职责依法做好社会信用工作。
明列依据与办理记录核对
-/
def check_0c87d3256e78_6 : Rule :=
  ⟨"本市其他国家机关、法律法规授权的具有管理公共事务职能的组织（以下统称行业领域信用管理部门），", .record, .division, "按照各自职责", "依法做好社会信用工作"⟩
theorem rule_0c87d3256e78_6 (e : Evidence) :
    review check_0c87d3256e78_6 e = .matched ↔ confirmed check_0c87d3256e78_6 e :=
  matched_iff check_0c87d3256e78_6 e
example : tests check_0c87d3256e78_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第十五条（节选）　公共信用信息的归集和披露，依照《浙江省公共信用信息管理条例》等有关规定执行。
明列依据与办理记录核对
-/
def check_0c87d3256e78_15 : Rule :=
  ⟨"公共信用信息的归集和披露，", .record, .rule, "依照《浙江省公共信用信息管理条例》等有关规定", "执行"⟩
theorem rule_0c87d3256e78_15 (e : Evidence) :
    review check_0c87d3256e78_15 e = .matched ↔ confirmed check_0c87d3256e78_15 e :=
  matched_iff check_0c87d3256e78_15 e
example : tests check_0c87d3256e78_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第三十条（节选）　千岛湖配水供水工程的水源保护按照《中华人民共和国水污染防治法》《浙江省饮用水水源保护条例》和《杭州市生活饮用水源保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_85b8c9d86de7_30 : Rule :=
  ⟨"千岛湖配水供水工程的水源保护", .record, .rule, "按照《中华人民共和国水污染防治法》《浙江省饮用水水源保护条例》和《杭州市生活饮用水源保护条例》的规定", "执行"⟩
theorem rule_85b8c9d86de7_30 (e : Evidence) :
    review check_85b8c9d86de7_30 e = .matched ↔ confirmed check_85b8c9d86de7_30 e :=
  matched_iff check_85b8c9d86de7_30 e
example : tests check_85b8c9d86de7_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第六条（节选）　机构编制、发展和改革、监察、财政、人力资源和社会保障、审计、统计、政府法制等部门（以下统称绩效管理相关部门）按照各自职责，依法做好绩效管理工作。
明列依据与办理记录核对
-/
def check_1fa10459c64f_6 : Rule :=
  ⟨"机构编制、发展和改革、监察、财政、人力资源和社会保障、审计、统计、政府法制等部门（以下统称绩效管理相关部门）", .record, .division, "按照各自职责", "依法做好绩效管理工作"⟩
theorem rule_1fa10459c64f_6 (e : Evidence) :
    review check_1fa10459c64f_6 e = .matched ↔ confirmed check_1fa10459c64f_6 e :=
  matched_iff check_1fa10459c64f_6 e
example : tests check_1fa10459c64f_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第三十三条（节选）　对绩效评估结果合格以上的单位，按照有关规定进行奖励。
明列依据与办理记录核对
-/
def check_1fa10459c64f_33 : Rule :=
  ⟨"对绩效评估结果合格以上的单位，", .record, .rule, "按照有关规定", "进行奖励"⟩
theorem rule_1fa10459c64f_33 (e : Evidence) :
    review check_1fa10459c64f_33 e = .matched ↔ confirmed check_1fa10459c64f_33 e :=
  matched_iff check_1fa10459c64f_33 e
example : tests check_1fa10459c64f_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
