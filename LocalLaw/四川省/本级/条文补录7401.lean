import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第九条（节选）　省人民政府、成都市人民政府、眉山市人民政府及其有关部门在天府新区设立的直属机构和派出机构，按照各自职责依法行使相应的行政管理职权，
明列依据与办理记录核对
-/
def check_58ca21d3338a_9 : Rule :=
  ⟨"省人民政府、成都市人民政府、眉山市人民政府及其有关部门在天府新区设立的直属机构和派出机构，", .record, .division, "按照各自职责", "依法行使相应的行政管理职权"⟩
theorem rule_58ca21d3338a_9 (e : Evidence) :
    review check_58ca21d3338a_9 e = .matched ↔ confirmed check_58ca21d3338a_9 e :=
  matched_iff check_58ca21d3338a_9 e
example : tests check_58ca21d3338a_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第十条（节选）　市（州）、县（市、区）人民政府应当根据实际情况，在本级财政预算中安排中小企业发展专项资金。
实际情况和需要核对
-/
def check_34ba5e16deec_10 : Rule :=
  ⟨"市（州）、县（市、区）人民政府", .duty, .circumstance, "根据实际情况", "在本级财政预算中安排中小企业发展专项资金"⟩
theorem rule_34ba5e16deec_10 (e : Evidence) :
    review check_34ba5e16deec_10 e = .matched ↔ confirmed check_34ba5e16deec_10 e :=
  matched_iff check_34ba5e16deec_10 e
example : tests check_34ba5e16deec_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二十七条（节选）　对于符合条件的创业者和创业组织，按照规定给予创业担保贷款财政贴息。
明列依据与办理记录核对
-/
def check_34ba5e16deec_27 : Rule :=
  ⟨"对于符合条件的创业者和创业组织，", .record, .rule, "按照规定", "给予创业担保贷款财政贴息"⟩
theorem rule_34ba5e16deec_27 (e : Evidence) :
    review check_34ba5e16deec_27 e = .matched ↔ confirmed check_34ba5e16deec_27 e :=
  matched_iff check_34ba5e16deec_27 e
example : tests check_34ba5e16deec_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十五条（节选）　中小企业研制和使用首台（套）重大技术装备、首批次新材料、首版次软件产品的，按照有关规定实行认定奖励机制。
明列依据与办理记录核对
-/
def check_34ba5e16deec_35 : Rule :=
  ⟨"中小企业研制和使用首台（套）重大技术装备、首批次新材料、首版次软件产品的，", .record, .rule, "按照有关规定", "实行认定奖励机制"⟩
theorem rule_34ba5e16deec_35 (e : Evidence) :
    review check_34ba5e16deec_35 e = .matched ↔ confirmed check_34ba5e16deec_35 e :=
  matched_iff check_34ba5e16deec_35 e
example : tests check_34ba5e16deec_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十五条（节选）　各级人民政府对作出显著成绩的居民委员会及其成员按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_28a1b24ab163_15 : Rule :=
  ⟨"各级人民政府对作出显著成绩的居民委员会及其成员", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_28a1b24ab163_15 (e : Evidence) :
    review check_28a1b24ab163_15 e = .matched ↔ confirmed check_28a1b24ab163_15 e :=
  matched_iff check_28a1b24ab163_15 e
example : tests check_28a1b24ab163_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十三条（节选）　教师的任用按国家有关规定执行。
明列依据与办理记录核对
-/
def check_76e25cb8a3bc_13 : Rule :=
  ⟨"教师的任用", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_76e25cb8a3bc_13 (e : Evidence) :
    review check_76e25cb8a3bc_13 e = .matched ↔ confirmed check_76e25cb8a3bc_13 e :=
  matched_iff check_76e25cb8a3bc_13 e
example : tests check_76e25cb8a3bc_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十九条（节选）　建立正常晋级增薪制度，具体办法按国务院有关规定执行。
明列依据与办理记录核对
-/
def check_76e25cb8a3bc_19 : Rule :=
  ⟨"建立正常晋级增薪制度，具体办法", .record, .rule, "按国务院有关规定", "执行"⟩
theorem rule_76e25cb8a3bc_19 (e : Evidence) :
    review check_76e25cb8a3bc_19 e = .matched ↔ confirmed check_76e25cb8a3bc_19 e :=
  matched_iff check_76e25cb8a3bc_19 e
example : tests check_76e25cb8a3bc_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十条（节选）　在国家划定的艰苦边远地区从事教育教学工作的教师，按国家有关规定向上高定工资档次。
明列依据与办理记录核对
-/
def check_76e25cb8a3bc_20 : Rule :=
  ⟨"在国家划定的艰苦边远地区从事教育教学工作的教师，", .record, .rule, "按国家有关规定", "向上高定工资档次"⟩
theorem rule_76e25cb8a3bc_20 (e : Evidence) :
    review check_76e25cb8a3bc_20 e = .matched ↔ confirmed check_76e25cb8a3bc_20 e :=
  matched_iff check_76e25cb8a3bc_20 e
example : tests check_76e25cb8a3bc_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十条（节选）　教师考核按照《教师法》及国家有关规定执行。
明列依据与办理记录核对
-/
def check_76e25cb8a3bc_30 : Rule :=
  ⟨"教师考核", .record, .rule, "按照《教师法》及国家有关规定", "执行"⟩
theorem rule_76e25cb8a3bc_30 (e : Evidence) :
    review check_76e25cb8a3bc_30 e = .matched ↔ confirmed check_76e25cb8a3bc_30 e :=
  matched_iff check_76e25cb8a3bc_30 e
example : tests check_76e25cb8a3bc_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十六条（节选）　宗教学校教师按国家有关规定执行。
明列依据与办理记录核对
-/
def check_76e25cb8a3bc_46 : Rule :=
  ⟨"宗教学校教师", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_76e25cb8a3bc_46 (e : Evidence) :
    review check_76e25cb8a3bc_46 e = .matched ↔ confirmed check_76e25cb8a3bc_46 e :=
  matched_iff check_76e25cb8a3bc_46 e
example : tests check_76e25cb8a3bc_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二十二条（节选）　在成都市行政区域内进行的建设工程的考古调查、勘探，按照四川省人民代表大会常务委员会批准的《成都市文物保护管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_3c5f79f45f1b_22 : Rule :=
  ⟨"在成都市行政区域内进行的建设工程的考古调查、勘探，", .record, .rule, "按照四川省人民代表大会常务委员会批准的《成都市文物保护管理条例》的规定", "执行"⟩
theorem rule_3c5f79f45f1b_22 (e : Evidence) :
    review check_3c5f79f45f1b_22 e = .matched ↔ confirmed check_3c5f79f45f1b_22 e :=
  matched_iff check_3c5f79f45f1b_22 e
example : tests check_3c5f79f45f1b_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二十四条（节选）　预算的定额标准按国家规定执行。
明列依据与办理记录核对
-/
def check_3c5f79f45f1b_24 : Rule :=
  ⟨"预算的定额标准", .record, .rule, "按国家规定", "执行"⟩
theorem rule_3c5f79f45f1b_24 (e : Evidence) :
    review check_3c5f79f45f1b_24 e = .matched ↔ confirmed check_3c5f79f45f1b_24 e :=
  matched_iff check_3c5f79f45f1b_24 e
example : tests check_3c5f79f45f1b_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第二十三条（节选）　生产建设单位应当按照批准的水土保持方案和有关技术标准，开展水土保持的初步设计、施工图设计。
明列依据与办理记录核对
-/
def check_6442fbee8fb4_23 : Rule :=
  ⟨"生产建设单位", .duty, .standard, "按照批准的水土保持方案和有关技术标准", "开展水土保持的初步设计、施工图设计"⟩
theorem rule_6442fbee8fb4_23 (e : Evidence) :
    review check_6442fbee8fb4_23 e = .matched ↔ confirmed check_6442fbee8fb4_23 e :=
  matched_iff check_6442fbee8fb4_23 e
example : tests check_6442fbee8fb4_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二十七条（节选）　实施取水许可制度的具体办法，按照国务院和省人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_86573cdf3649_27 : Rule :=
  ⟨"实施取水许可制度的具体办法，", .record, .rule, "按照国务院和省人民政府的有关规定", "执行"⟩
theorem rule_86573cdf3649_27 (e : Evidence) :
    review check_86573cdf3649_27 e = .matched ↔ confirmed check_86573cdf3649_27 e :=
  matched_iff check_86573cdf3649_27 e
example : tests check_86573cdf3649_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十条（节选）　水资源费的征收、管理和使用，按照国务院和省人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_86573cdf3649_30 : Rule :=
  ⟨"水资源费的征收、管理和使用，", .record, .rule, "按照国务院和省人民政府的有关规定", "执行"⟩
theorem rule_86573cdf3649_30 (e : Evidence) :
    review check_86573cdf3649_30 e = .matched ↔ confirmed check_86573cdf3649_30 e :=
  matched_iff check_86573cdf3649_30 e
example : tests check_86573cdf3649_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二十五条（节选）　矿山伤亡事故的报告、抢险、调查和处理，按有关规定执行。
明列依据与办理记录核对
-/
def check_c96271d04ce1_25 : Rule :=
  ⟨"矿山伤亡事故的报告、抢险、调查和处理，", .record, .rule, "按有关规定", "执行"⟩
theorem rule_c96271d04ce1_25 (e : Evidence) :
    review check_c96271d04ce1_25 e = .matched ↔ confirmed check_c96271d04ce1_25 e :=
  matched_iff check_c96271d04ce1_25 e
example : tests check_c96271d04ce1_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第五条（节选）　草原承包经营按照《中华人民共和国农村土地承包法》和《中华人民共和国草原法》等法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_ab01a316147c_5 : Rule :=
  ⟨"草原承包经营", .record, .rule, "按照《中华人民共和国农村土地承包法》和《中华人民共和国草原法》等法律、法规的规定", "执行"⟩
theorem rule_ab01a316147c_5 (e : Evidence) :
    review check_ab01a316147c_5 e = .matched ↔ confirmed check_ab01a316147c_5 e :=
  matched_iff check_ab01a316147c_5 e
example : tests check_ab01a316147c_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第四条（节选）　县级以上地方人民政府林业草原、农业农村、水行政、自然资源、生态环境等主管部门和气象主管机构，按照职责分工，各负其责，
明列依据与办理记录核对
-/
def check_5b0557a60770_4 : Rule :=
  ⟨"县级以上地方人民政府林业草原、农业农村、水行政、自然资源、生态环境等主管部门和气象主管机构，", .record, .division, "按照职责分工", "各负其责"⟩
theorem rule_5b0557a60770_4 (e : Evidence) :
    review check_5b0557a60770_4 e = .matched ↔ confirmed check_5b0557a60770_4 e :=
  matched_iff check_5b0557a60770_4 e
example : tests check_5b0557a60770_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十六条（节选）　省人民代表大会常务委员会法制工作机构按照常务委员会的要求，督促年度立法计划的落实。
明列依据与办理记录核对
-/
def check_1760ab9b4aa8_16 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作机构", .record, .requirement, "按照常务委员会的要求", "督促年度立法计划的落实"⟩
theorem rule_1760ab9b4aa8_16 (e : Evidence) :
    review check_1760ab9b4aa8_16 e = .matched ↔ confirmed check_1760ab9b4aa8_16 e :=
  matched_iff check_1760ab9b4aa8_16 e
example : tests check_1760ab9b4aa8_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第六条（节选）　根据全国人民代表大会常务委员会的规定，省人民代表大会常务委员会任免有关专门人民法院的院长、副院长、审判委员会委员、庭长、副庭长、审判员。
明列依据与办理记录核对
-/
def check_18882679a19f_6 : Rule :=
  ⟨"", .record, .rule, "根据全国人民代表大会常务委员会的规定", "省人民代表大会常务委员会任免有关专门人民法院的院长、副院长、审判委员会委员、庭长、副庭长、审判员"⟩
theorem rule_18882679a19f_6 (e : Evidence) :
    review check_18882679a19f_6 e = .matched ↔ confirmed check_18882679a19f_6 e :=
  matched_iff check_18882679a19f_6 e
example : tests check_18882679a19f_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第八条（节选）　重大事项议案的提请、报告事项的提出和省人民代表大会常务委员会讨论、决定重大事项、审议重大决策的程序，按照《四川省人民代表大会常务委员会议事规则》的有关规定执行。
明列依据与办理记录核对
-/
def check_efa39aeb7dc5_8 : Rule :=
  ⟨"重大事项议案的提请、报告事项的提出和省人民代表大会常务委员会讨论、决定重大事项、审议重大决策的程序，", .record, .rule, "按照《四川省人民代表大会常务委员会议事规则》的有关规定", "执行"⟩
theorem rule_efa39aeb7dc5_8 (e : Evidence) :
    review check_efa39aeb7dc5_8 e = .matched ↔ confirmed check_efa39aeb7dc5_8 e :=
  matched_iff check_efa39aeb7dc5_8 e
example : tests check_efa39aeb7dc5_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_ccd1be703674_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_ccd1be703674_2 (e : Evidence) :
    review check_ccd1be703674_2 e = .matched ↔ confirmed check_ccd1be703674_2 e :=
  matched_iff check_ccd1be703674_2 e
example : tests check_ccd1be703674_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第四十七条（节选）　按照国家政务服务平台移动端建设要求，创立统一的四川政务服务掌上办事总门户，
明列依据与办理记录核对
-/
def check_09cb5b8524e2_47 : Rule :=
  ⟨"", .record, .requirement, "按照国家政务服务平台移动端建设要求", "创立统一的四川政务服务掌上办事总门户"⟩
theorem rule_09cb5b8524e2_47 (e : Evidence) :
    review check_09cb5b8524e2_47 e = .matched ↔ confirmed check_09cb5b8524e2_47 e :=
  matched_iff check_09cb5b8524e2_47 e
example : tests check_09cb5b8524e2_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五十二条（节选）　对代表国家和本省参加国际性、全国性重大赛事取得优异成绩的运动员、教练员及其培养单位或者个人，按照有关规定给予奖励。
明列依据与办理记录核对
-/
def check_f25451725166_52 : Rule :=
  ⟨"对代表国家和本省参加国际性、全国性重大赛事取得优异成绩的运动员、教练员及其培养单位或者个人，", .record, .rule, "按照有关规定", "给予奖励"⟩
theorem rule_f25451725166_52 (e : Evidence) :
    review check_f25451725166_52 e = .matched ↔ confirmed check_f25451725166_52 e :=
  matched_iff check_f25451725166_52 e
example : tests check_f25451725166_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第十七条（节选）　县级以上地方人民政府根据川菜地方特色菜协作发展需要，建立跨行政区域的协作机制，
实际情况和需要核对
-/
def check_330e0bd7a221_17 : Rule :=
  ⟨"县级以上地方人民政府", .record, .need, "根据川菜地方特色菜协作发展需要", "建立跨行政区域的协作机制"⟩
theorem rule_330e0bd7a221_17 (e : Evidence) :
    review check_330e0bd7a221_17 e = .matched ↔ confirmed check_330e0bd7a221_17 e :=
  matched_iff check_330e0bd7a221_17 e
example : tests check_330e0bd7a221_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第二十五条（节选）　省人民政府根据国家基本公共文化服务指导标准，制定公布、适时调整基本公共文化服务实施标准并组织实施。
明列依据与办理记录核对
-/
def check_82476df2b9e5_25 : Rule :=
  ⟨"省人民政府", .record, .standard, "根据国家基本公共文化服务指导标准", "制定公布、适时调整基本公共文化服务实施标准并组织实施"⟩
theorem rule_82476df2b9e5_25 (e : Evidence) :
    review check_82476df2b9e5_25 e = .matched ↔ confirmed check_82476df2b9e5_25 e :=
  matched_iff check_82476df2b9e5_25 e
example : tests check_82476df2b9e5_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十四条（节选）　具体收费项目、标准，按国家和省的有关规定执行，
明列依据与办理记录核对
-/
def check_1c5f20a953df_14 : Rule :=
  ⟨"具体收费项目、标准，", .record, .rule, "按国家和省的有关规定", "执行"⟩
theorem rule_1c5f20a953df_14 (e : Evidence) :
    review check_1c5f20a953df_14 e = .matched ↔ confirmed check_1c5f20a953df_14 e :=
  matched_iff check_1c5f20a953df_14 e
example : tests check_1c5f20a953df_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第十九条（节选）　军用铁路专用线安全保护区的安全管理依照《中华人民共和国铁路法》、国务院《铁路安全管理条例》的相关规定执行。
明列依据与办理记录核对
-/
def check_3aff882d0371_19 : Rule :=
  ⟨"军用铁路专用线安全保护区的安全管理", .record, .rule, "依照《中华人民共和国铁路法》、国务院《铁路安全管理条例》的相关规定", "执行"⟩
theorem rule_3aff882d0371_19 (e : Evidence) :
    review check_3aff882d0371_19 e = .matched ↔ confirmed check_3aff882d0371_19 e :=
  matched_iff check_3aff882d0371_19 e
example : tests check_3aff882d0371_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第七条（节选）　农作物新品种保护依照植物新品种保护有关法律和行政法规规定执行。
明列依据与办理记录核对
-/
def check_8eec834cef52_7 : Rule :=
  ⟨"农作物新品种保护", .record, .rule, "依照植物新品种保护有关法律和行政法规规定", "执行"⟩
theorem rule_8eec834cef52_7 (e : Evidence) :
    review check_8eec834cef52_7 e = .matched ↔ confirmed check_8eec834cef52_7 e :=
  matched_iff check_8eec834cef52_7 e
example : tests check_8eec834cef52_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第三十二条（节选）　扶贫开发项目应当依据农村扶贫开发规划，以贫困村、贫困户为基本单元，
明列依据与办理记录核对
-/
def check_e3cbfb10407a_32 : Rule :=
  ⟨"扶贫开发项目", .duty, .plan, "依据农村扶贫开发规划", "以贫困村、贫困户为基本单元"⟩
theorem rule_e3cbfb10407a_32 (e : Evidence) :
    review check_e3cbfb10407a_32 e = .matched ↔ confirmed check_e3cbfb10407a_32 e :=
  matched_iff check_e3cbfb10407a_32 e
example : tests check_e3cbfb10407a_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十八条（节选）　农村机电提灌机械的安全监理，依照《四川省农业机械管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_b6471b7a2ca4_28 : Rule :=
  ⟨"农村机电提灌机械的安全监理，", .record, .rule, "依照《四川省农业机械管理条例》的规定", "执行"⟩
theorem rule_b6471b7a2ca4_28 (e : Evidence) :
    review check_b6471b7a2ca4_28 e = .matched ↔ confirmed check_b6471b7a2ca4_28 e :=
  matched_iff check_b6471b7a2ca4_28 e
example : tests check_b6471b7a2ca4_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第十三条（节选）　有关国家机关和组织依照地方性法规、自治条例、单行条例的明确规定对专门事项制定的配套规范性文件，
明列依据与办理记录核对
-/
def check_7247cfc6f78e_13 : Rule :=
  ⟨"有关国家机关和组织", .record, .rule, "依照地方性法规、自治条例、单行条例的明确规定", "对专门事项制定的配套规范性文件"⟩
theorem rule_7247cfc6f78e_13 (e : Evidence) :
    review check_7247cfc6f78e_13 e = .matched ↔ confirmed check_7247cfc6f78e_13 e :=
  matched_iff check_7247cfc6f78e_13 e
example : tests check_7247cfc6f78e_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第十八条（节选）　省人民政府及其有关部门按照职责分工，组织开展嘉陵江流域建设项目、重要基础设施和产业布局相关规划等对长江流域生态系统影响的第三方评估、分析、论证等工作。
明列依据与办理记录核对
-/
def check_2776517efd7d_18 : Rule :=
  ⟨"省人民政府及其有关部门", .record, .division, "按照职责分工", "组织开展嘉陵江流域建设项目、重要基础设施和产业布局相关规划等对长江流域生态系统影响的第三方评估、分析、论证等工作"⟩
theorem rule_2776517efd7d_18 (e : Evidence) :
    review check_2776517efd7d_18 e = .matched ↔ confirmed check_2776517efd7d_18 e :=
  matched_iff check_2776517efd7d_18 e
example : tests check_2776517efd7d_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十八条（节选）　县人民政府城乡规划主管部门根据县人民政府所在地镇的城市总体规划，组织编制县人民政府所在地镇的控制性详细规划，
明列依据与办理记录核对
-/
def check_8797dac80494_18 : Rule :=
  ⟨"县人民政府城乡规划主管部门", .record, .plan, "根据县人民政府所在地镇的城市总体规划", "组织编制县人民政府所在地镇的控制性详细规划"⟩
theorem rule_8797dac80494_18 (e : Evidence) :
    review check_8797dac80494_18 e = .matched ↔ confirmed check_8797dac80494_18 e :=
  matched_iff check_8797dac80494_18 e
example : tests check_8797dac80494_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四十二条（节选）　县（市、区）人民政府按照后期扶持人口核定情况和项目计划，组织开展直发直补资金兑付和项目实施工作。
明列依据与办理记录核对
-/
def check_eec87d4dc73c_42 : Rule :=
  ⟨"县（市、区）人民政府", .record, .plan, "按照后期扶持人口核定情况和项目计划", "组织开展直发直补资金兑付和项目实施工作"⟩
theorem rule_eec87d4dc73c_42 (e : Evidence) :
    review check_eec87d4dc73c_42 e = .matched ↔ confirmed check_eec87d4dc73c_42 e :=
  matched_iff check_eec87d4dc73c_42 e
example : tests check_eec87d4dc73c_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第七十八条（节选）　香港特别行政区、澳门特别行政区和台湾居民在本省进行宗教活动，按照法律、行政法规和国家有关规定办理。
明列依据与办理记录核对
-/
def check_41b71eea06fb_78 : Rule :=
  ⟨"香港特别行政区、澳门特别行政区和台湾居民在本省进行宗教活动，", .record, .rule, "按照法律、行政法规和国家有关规定", "办理"⟩
theorem rule_41b71eea06fb_78 (e : Evidence) :
    review check_41b71eea06fb_78 e = .matched ↔ confirmed check_41b71eea06fb_78 e :=
  matched_iff check_41b71eea06fb_78 e
example : tests check_41b71eea06fb_78 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第七条（节选）　县级人民政府农业农村等部门和单位、乡镇人民政府、街道办事处按照各自职责，对家庭农场开展专业辅导、法律法规宣讲和政策解读，
明列依据与办理记录核对
-/
def check_bbe9936eb733_7 : Rule :=
  ⟨"县级人民政府农业农村等部门和单位、乡镇人民政府、街道办事处", .record, .division, "按照各自职责", "对家庭农场开展专业辅导、法律法规宣讲和政策解读"⟩
theorem rule_bbe9936eb733_7 (e : Evidence) :
    review check_bbe9936eb733_7 e = .matched ↔ confirmed check_bbe9936eb733_7 e :=
  matched_iff check_bbe9936eb733_7 e
example : tests check_bbe9936eb733_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第十二条（节选）　常务委员会举行会议时，根据工作需要，安排不是常务委员会组成人员的人大街道工委主任或者副主任列席常务委员会会议，
实际情况和需要核对
-/
def check_ea068b789041_12 : Rule :=
  ⟨"常务委员会举行会议时，", .record, .need, "根据工作需要", "安排不是常务委员会组成人员的人大街道工委主任或者副主任列席常务委员会会议"⟩
theorem rule_ea068b789041_12 (e : Evidence) :
    review check_ea068b789041_12 e = .matched ↔ confirmed check_ea068b789041_12 e :=
  matched_iff check_ea068b789041_12 e
example : tests check_ea068b789041_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十九条（节选）　播放境外广播电视节目的时间与广播电视节目总播放时间的比例，按国务院广播电视行政部门规定执行。
明列依据与办理记录核对
-/
def check_e334d9eded5e_29 : Rule :=
  ⟨"播放境外广播电视节目的时间与广播电视节目总播放时间的比例，", .record, .rule, "按国务院广播电视行政部门规定", "执行"⟩
theorem rule_e334d9eded5e_29 (e : Evidence) :
    review check_e334d9eded5e_29 e = .matched ↔ confirmed check_e334d9eded5e_29 e :=
  matched_iff check_e334d9eded5e_29 e
example : tests check_e334d9eded5e_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十三条（节选）　对在旅游业发展工作中作出突出贡献的组织和个人，按照有关规定给予表彰奖励。
明列依据与办理记录核对
-/
def check_c49cfdfca5ba_13 : Rule :=
  ⟨"对在旅游业发展工作中作出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰奖励"⟩
theorem rule_c49cfdfca5ba_13 (e : Evidence) :
    review check_c49cfdfca5ba_13 e = .matched ↔ confirmed check_c49cfdfca5ba_13 e :=
  matched_iff check_c49cfdfca5ba_13 e
example : tests check_c49cfdfca5ba_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第四十三条（节选）　县级以上地方人民政府根据旅游发展的实际情况，制定促进旅游消费的政策措施。
实际情况和需要核对
-/
def check_c49cfdfca5ba_43 : Rule :=
  ⟨"县级以上地方人民政府", .record, .circumstance, "根据旅游发展的实际情况", "制定促进旅游消费的政策措施"⟩
theorem rule_c49cfdfca5ba_43 (e : Evidence) :
    review check_c49cfdfca5ba_43 e = .matched ↔ confirmed check_c49cfdfca5ba_43 e :=
  matched_iff check_c49cfdfca5ba_43 e
example : tests check_c49cfdfca5ba_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第十二条（节选）　县级以上地方人民政府财政部门根据实物定额和服务标准，制定机关运行经费预算支出定额标准和有关开支标准，
明列依据与办理记录核对
-/
def check_95d83ec817d1_12 : Rule :=
  ⟨"县级以上地方人民政府财政部门", .record, .standard, "根据实物定额和服务标准", "制定机关运行经费预算支出定额标准和有关开支标准"⟩
theorem rule_95d83ec817d1_12 (e : Evidence) :
    review check_95d83ec817d1_12 e = .matched ↔ confirmed check_95d83ec817d1_12 e :=
  matched_iff check_95d83ec817d1_12 e
example : tests check_95d83ec817d1_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第三十六条（节选）　县级以上机关事务管理部门按照建设平安四川、美丽四川要求，带头落实平安建设、绿化美化、卫生健康等社会事务管理工作。
明列依据与办理记录核对
-/
def check_95d83ec817d1_36 : Rule :=
  ⟨"县级以上机关事务管理部门", .record, .requirement, "按照建设平安四川、美丽四川要求", "带头落实平安建设、绿化美化、卫生健康等社会事务管理工作"⟩
theorem rule_95d83ec817d1_36 (e : Evidence) :
    review check_95d83ec817d1_36 e = .matched ↔ confirmed check_95d83ec817d1_36 e :=
  matched_iff check_95d83ec817d1_36 e
example : tests check_95d83ec817d1_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第四十二条（节选）　县级以上机关事务管理部门和有关部门按照职责分工，统筹推进资产管理、办公用房、公务用车、公共机构节能管理和后勤服务等管理服务平台建设，
明列依据与办理记录核对
-/
def check_95d83ec817d1_42 : Rule :=
  ⟨"县级以上机关事务管理部门和有关部门", .record, .division, "按照职责分工", "统筹推进资产管理、办公用房、公务用车、公共机构节能管理和后勤服务等管理服务平台建设"⟩
theorem rule_95d83ec817d1_42 (e : Evidence) :
    review check_95d83ec817d1_42 e = .matched ↔ confirmed check_95d83ec817d1_42 e :=
  matched_iff check_95d83ec817d1_42 e
example : tests check_95d83ec817d1_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第五十三条（节选）　审计机关在规定的职权范围内，根据经批准的审计项目计划，依法对机关运行保障计划执行情况、机关运行保障有关财政收支、国有资产管理等进行审计监督。
明列依据与办理记录核对
-/
def check_95d83ec817d1_53 : Rule :=
  ⟨"审计机关在规定的职权范围内，", .record, .plan, "根据经批准的审计项目计划", "依法对机关运行保障计划执行情况、机关运行保障有关财政收支、国有资产管理等进行审计监督"⟩
theorem rule_95d83ec817d1_53 (e : Evidence) :
    review check_95d83ec817d1_53 e = .matched ↔ confirmed check_95d83ec817d1_53 e :=
  matched_iff check_95d83ec817d1_53 e
example : tests check_95d83ec817d1_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第四十条（节选）　华侨、港澳台同胞以及外国人的丧葬事宜，按国家有关规定执行。
明列依据与办理记录核对
-/
def check_9ebfc8ee6000_40 : Rule :=
  ⟨"华侨、港澳台同胞以及外国人的丧葬事宜，", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_9ebfc8ee6000_40 (e : Evidence) :
    review check_9ebfc8ee6000_40 e = .matched ↔ confirmed check_9ebfc8ee6000_40 e :=
  matched_iff check_9ebfc8ee6000_40 e
example : tests check_9ebfc8ee6000_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第十三条（节选）　经省人民代表大会常务委员会批准的自治条例和单行条例，按照《中华人民共和国立法法》的规定进行备案和公布实施。
明列依据与办理记录核对
-/
def check_b079fe003397_13 : Rule :=
  ⟨"经省人民代表大会常务委员会批准的自治条例和单行条例，", .record, .rule, "按照《中华人民共和国立法法》的规定", "进行备案和公布实施"⟩
theorem rule_b079fe003397_13 (e : Evidence) :
    review check_b079fe003397_13 e = .matched ↔ confirmed check_b079fe003397_13 e :=
  matched_iff check_b079fe003397_13 e
example : tests check_b079fe003397_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十二条（节选）　从事船舶设计、制造和维修的单位，应当按照国家和省有关资质管理的规定，向市（州）级以上航务海事管理机构申请办理相应的资质等级证书，
明列依据与办理记录核对
-/
def check_034771c40f9d_32 : Rule :=
  ⟨"从事船舶设计、制造和维修的单位，", .duty, .rule, "按照国家和省有关资质管理的规定", "向市（州）级以上航务海事管理机构申请办理相应的资质等级证书"⟩
theorem rule_034771c40f9d_32 (e : Evidence) :
    review check_034771c40f9d_32 e = .matched ↔ confirmed check_034771c40f9d_32 e :=
  matched_iff check_034771c40f9d_32 e
example : tests check_034771c40f9d_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第四十七条（节选）　罚没款的收缴办法依照国家有关法律、法规规定执行。
明列依据与办理记录核对
-/
def check_5395ba9b949f_47 : Rule :=
  ⟨"罚没款的收缴办法", .record, .rule, "依照国家有关法律、法规规定", "执行"⟩
theorem rule_5395ba9b949f_47 (e : Evidence) :
    review check_5395ba9b949f_47 e = .matched ↔ confirmed check_5395ba9b949f_47 e :=
  matched_iff check_5395ba9b949f_47 e
example : tests check_5395ba9b949f_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第五十一条（节选）　渔业船舶的登记、检验及船员管理和渔政管理，按国家有关规定执行。
明列依据与办理记录核对
-/
def check_5395ba9b949f_51 : Rule :=
  ⟨"渔业船舶的登记、检验及船员管理和渔政管理，", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_5395ba9b949f_51 (e : Evidence) :
    review check_5395ba9b949f_51 e = .matched ↔ confirmed check_5395ba9b949f_51 e :=
  matched_iff check_5395ba9b949f_51 e
example : tests check_5395ba9b949f_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四条（节选）　河湖长和林长的设置、职责和工作机制，按照有关规定执行。
明列依据与办理记录核对
-/
def check_1c156a77d699_4 : Rule :=
  ⟨"河湖长和林长的设置、职责和工作机制，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_1c156a77d699_4 (e : Evidence) :
    review check_1c156a77d699_4 e = .matched ↔ confirmed check_1c156a77d699_4 e :=
  matched_iff check_1c156a77d699_4 e
example : tests check_1c156a77d699_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第十八条（节选）　省人民政府价格主管部门设立涉案财物价格鉴证复核裁定机构和分支机构，根据国家涉案财物价格鉴证复核裁定有关规定进行复核裁定工作。
明列依据与办理记录核对
-/
def check_c5d6f5f885ee_18 : Rule :=
  ⟨"省人民政府价格主管部门设立涉案财物价格鉴证复核裁定机构和分支机构，", .record, .rule, "根据国家涉案财物价格鉴证复核裁定有关规定", "进行复核裁定工作"⟩
theorem rule_c5d6f5f885ee_18 (e : Evidence) :
    review check_c5d6f5f885ee_18 e = .matched ↔ confirmed check_c5d6f5f885ee_18 e :=
  matched_iff check_c5d6f5f885ee_18 e
example : tests check_c5d6f5f885ee_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第六条（节选）　省烟草专卖行政主管部门会同省人民政府有关部门根据国家烟叶种植计划，对烟叶种植实行计划管理、统一规划、合理布局，
明列依据与办理记录核对
-/
def check_faf0861f09f6_6 : Rule :=
  ⟨"省烟草专卖行政主管部门会同省人民政府有关部门", .record, .plan, "根据国家烟叶种植计划", "对烟叶种植实行计划管理、统一规划、合理布局"⟩
theorem rule_faf0861f09f6_6 (e : Evidence) :
    review check_faf0861f09f6_6 e = .matched ↔ confirmed check_faf0861f09f6_6 e :=
  matched_iff check_faf0861f09f6_6 e
example : tests check_faf0861f09f6_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第七十九条（节选）　物业服务区域内的电梯由物业服务人按照合同约定和特种设备有关法律、法规的规定，承担特种设备使用单位职责。
明列依据与办理记录核对
-/
def check_c3961b007c34_79 : Rule :=
  ⟨"物业服务区域内的电梯由物业服务人", .record, .rule, "按照合同约定和特种设备有关法律、法规的规定", "承担特种设备使用单位职责"⟩
theorem rule_c3961b007c34_79 (e : Evidence) :
    review check_c3961b007c34_79 e = .matched ↔ confirmed check_c3961b007c34_79 e :=
  matched_iff check_c3961b007c34_79 e
example : tests check_c3961b007c34_79 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第二十二条（节选）　地方人民政府及其有关部门、人民法院、人民检察院及其他组织根据需要，将纠纷多元化解和法律服务资源配置到乡镇（街道）、村（社区），
实际情况和需要核对
-/
def check_626c251a338b_22 : Rule :=
  ⟨"地方人民政府及其有关部门、人民法院、人民检察院及其他组织", .record, .need, "根据需要", "将纠纷多元化解和法律服务资源配置到乡镇（街道）、村（社区）"⟩
theorem rule_626c251a338b_22 (e : Evidence) :
    review check_626c251a338b_22 e = .matched ↔ confirmed check_626c251a338b_22 e :=
  matched_iff check_626c251a338b_22 e
example : tests check_626c251a338b_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三条（节选）　红十字会坚持中国共产党的领导，依照法律法规、中国红十字会章程和相关规定，独立自主地开展工作。
明列依据与办理记录核对
-/
def check_1228c84fcc44_3 : Rule :=
  ⟨"红十字会坚持中国共产党的领导，", .record, .rule, "依照法律法规、中国红十字会章程和相关规定", "独立自主地开展工作"⟩
theorem rule_1228c84fcc44_3 (e : Evidence) :
    review check_1228c84fcc44_3 e = .matched ↔ confirmed check_1228c84fcc44_3 e :=
  matched_iff check_1228c84fcc44_3 e
example : tests check_1228c84fcc44_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四十条（节选）　县级以上地方人民政府及其有关部门按照相关规定对非营利性养老机构建设免除行政事业性收费，
明列依据与办理记录核对
-/
def check_8a406e4094cf_40 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门", .record, .rule, "按照相关规定", "对非营利性养老机构建设免除行政事业性收费"⟩
theorem rule_8a406e4094cf_40 (e : Evidence) :
    review check_8a406e4094cf_40 e = .matched ↔ confirmed check_8a406e4094cf_40 e :=
  matched_iff check_8a406e4094cf_40 e
example : tests check_8a406e4094cf_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第七条（节选）　进出口商品、出版古籍、文学书籍及其他需要使用非法定计量单位的，按国家有关规定执行。
明列依据与办理记录核对
-/
def check_1cb93e0d50bb_7 : Rule :=
  ⟨"进出口商品、出版古籍、文学书籍及其他需要使用非法定计量单位的，", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_1cb93e0d50bb_7 (e : Evidence) :
    review check_1cb93e0d50bb_7 e = .matched ↔ confirmed check_1cb93e0d50bb_7 e :=
  matched_iff check_1cb93e0d50bb_7 e
example : tests check_1cb93e0d50bb_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十四条（节选）　罚没款的收缴办法依照国家有关法律、法规规定执行。
明列依据与办理记录核对
-/
def check_1cb93e0d50bb_34 : Rule :=
  ⟨"罚没款的收缴办法", .record, .rule, "依照国家有关法律、法规规定", "执行"⟩
theorem rule_1cb93e0d50bb_34 (e : Evidence) :
    review check_1cb93e0d50bb_34 e = .matched ↔ confirmed check_1cb93e0d50bb_34 e :=
  matched_iff check_1cb93e0d50bb_34 e
example : tests check_1cb93e0d50bb_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第十五条（节选）　省人民政府及其有关部门按照职责分工，组织开展赤水河流域建设项目、重要基础设施和产业布局相关规划等对赤水河流域生态系统影响的第三方评估、分析、论证等工作。
明列依据与办理记录核对
-/
def check_f328f43bb027_15 : Rule :=
  ⟨"省人民政府及其有关部门", .record, .division, "按照职责分工", "组织开展赤水河流域建设项目、重要基础设施和产业布局相关规划等对赤水河流域生态系统影响的第三方评估、分析、论证等工作"⟩
theorem rule_f328f43bb027_15 (e : Evidence) :
    review check_f328f43bb027_15 e = .matched ↔ confirmed check_f328f43bb027_15 e :=
  matched_iff check_f328f43bb027_15 e
example : tests check_f328f43bb027_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第五十七条（节选）　辐射污染防治中涉及职业卫生的，依照《中华人民共和国职业病防治法》等有关规定执行。
明列依据与办理记录核对
-/
def check_a693e8884dc3_57 : Rule :=
  ⟨"辐射污染防治中涉及职业卫生的，", .record, .rule, "依照《中华人民共和国职业病防治法》等有关规定", "执行"⟩
theorem rule_a693e8884dc3_57 (e : Evidence) :
    review check_a693e8884dc3_57 e = .matched ↔ confirmed check_a693e8884dc3_57 e :=
  matched_iff check_a693e8884dc3_57 e
example : tests check_a693e8884dc3_57 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十八条（节选）　省人民政府以及相关的市（州）、县级人民政府应当根据实际情况对少数民族地区和交通不便的边远地区邮政企业提供邮政普遍服务、特殊服务给予适当的财政补贴。
实际情况和需要核对
-/
def check_128215ca4c03_18 : Rule :=
  ⟨"省人民政府以及相关的市（州）、县级人民政府", .duty, .circumstance, "根据实际情况", "对少数民族地区和交通不便的边远地区邮政企业提供邮政普遍服务、特殊服务给予适当的财政补贴"⟩
theorem rule_128215ca4c03_18 (e : Evidence) :
    review check_128215ca4c03_18 e = .matched ↔ confirmed check_128215ca4c03_18 e :=
  matched_iff check_128215ca4c03_18 e
example : tests check_128215ca4c03_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第二十二条（节选）　寄达少数民族地区和交通不便边远地区的邮件，依照有关规定执行。
明列依据与办理记录核对
-/
def check_128215ca4c03_22 : Rule :=
  ⟨"寄达少数民族地区和交通不便边远地区的邮件，", .record, .rule, "依照有关规定", "执行"⟩
theorem rule_128215ca4c03_22 (e : Evidence) :
    review check_128215ca4c03_22 e = .matched ↔ confirmed check_128215ca4c03_22 e :=
  matched_iff check_128215ca4c03_22 e
example : tests check_128215ca4c03_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第四十一条（节选）　邮政管理部门对邮政企业专营业务的管理按照国务院有关规定执行。
明列依据与办理记录核对
-/
def check_128215ca4c03_41 : Rule :=
  ⟨"邮政管理部门对邮政企业专营业务的管理", .record, .rule, "按照国务院有关规定", "执行"⟩
theorem rule_128215ca4c03_41 (e : Evidence) :
    review check_128215ca4c03_41 e = .matched ↔ confirmed check_128215ca4c03_41 e :=
  matched_iff check_128215ca4c03_41 e
example : tests check_128215ca4c03_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第四十条（节选）　农业水费由灌区内各县（市、区）负责收取，按规定向供水单位缴纳。
明列依据与办理记录核对
-/
def check_5cd03b01ac95_40 : Rule :=
  ⟨"农业水费由灌区内各县（市、区）负责收取，", .record, .rule, "按规定", "向供水单位缴纳"⟩
theorem rule_5cd03b01ac95_40 (e : Evidence) :
    review check_5cd03b01ac95_40 e = .matched ↔ confirmed check_5cd03b01ac95_40 e :=
  matched_iff check_5cd03b01ac95_40 e
example : tests check_5cd03b01ac95_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第十四条（节选）　申请采集国家重点保护野生植物应当按照国务院野生植物保护主管部门有关规定办理。
明列依据与办理记录核对
-/
def check_8672e15a2269_14 : Rule :=
  ⟨"申请采集国家重点保护野生植物", .duty, .rule, "按照国务院野生植物保护主管部门有关规定", "办理"⟩
theorem rule_8672e15a2269_14 (e : Evidence) :
    review check_8672e15a2269_14 e = .matched ↔ confirmed check_8672e15a2269_14 e :=
  matched_iff check_8672e15a2269_14 e
example : tests check_8672e15a2269_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十六条（节选）　煤炭、造纸、铁路、交通、水利等部门按规定提取的育林费和绿化资金，
明列依据与办理记录核对
-/
def check_e5ac3e7d973e_26 : Rule :=
  ⟨"煤炭、造纸、铁路、交通、水利等部门", .record, .rule, "按规定", "提取的育林费和绿化资金"⟩
theorem rule_e5ac3e7d973e_26 (e : Evidence) :
    review check_e5ac3e7d973e_26 e = .matched ↔ confirmed check_e5ac3e7d973e_26 e :=
  matched_iff check_e5ac3e7d973e_26 e
example : tests check_e5ac3e7d973e_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十一条（节选）　国有资源（资产）有偿使用收入、国有资本经营收入的收取，按照法律、法规、规章和省人民政府及其财政部门有关规定执行。
明列依据与办理记录核对
-/
def check_9285a0a8458d_11 : Rule :=
  ⟨"国有资源（资产）有偿使用收入、国有资本经营收入的收取，", .record, .rule, "按照法律、法规、规章和省人民政府及其财政部门有关规定", "执行"⟩
theorem rule_9285a0a8458d_11 (e : Evidence) :
    review check_9285a0a8458d_11 e = .matched ↔ confirmed check_9285a0a8458d_11 e :=
  matched_iff check_9285a0a8458d_11 e
example : tests check_9285a0a8458d_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第八条（节选）　犬只管理、免疫和检测，按规定收取费用。
明列依据与办理记录核对
-/
def check_875c5f4972a4_8 : Rule :=
  ⟨"犬只管理、免疫和检测，", .record, .rule, "按规定", "收取费用"⟩
theorem rule_875c5f4972a4_8 (e : Evidence) :
    review check_875c5f4972a4_8 e = .matched ↔ confirmed check_875c5f4972a4_8 e :=
  matched_iff check_875c5f4972a4_8 e
example : tests check_875c5f4972a4_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第十九条（节选）　风景名胜区总体规划和详细规划的审批依照国务院《风景名胜区条例》的规定执行。
明列依据与办理记录核对
-/
def check_176ca4b79cef_19 : Rule :=
  ⟨"风景名胜区总体规划和详细规划的审批", .record, .rule, "依照国务院《风景名胜区条例》的规定", "执行"⟩
theorem rule_176ca4b79cef_19 (e : Evidence) :
    review check_176ca4b79cef_19 e = .matched ↔ confirmed check_176ca4b79cef_19 e :=
  matched_iff check_176ca4b79cef_19 e
example : tests check_176ca4b79cef_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十一条（节选）　风景名胜区管理机构依照有关法律、法规和风景名胜区规划，采用招标等公平竞争的方式确定项目经营者，
明列依据与办理记录核对
-/
def check_176ca4b79cef_41 : Rule :=
  ⟨"风景名胜区管理机构", .record, .plan, "依照有关法律、法规和风景名胜区规划", "采用招标等公平竞争的方式确定项目经营者"⟩
theorem rule_176ca4b79cef_41 (e : Evidence) :
    review check_176ca4b79cef_41 e = .matched ↔ confirmed check_176ca4b79cef_41 e :=
  matched_iff check_176ca4b79cef_41 e
example : tests check_176ca4b79cef_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第五条（节选）　县级以上地方人民政府有关部门、乡（镇）人民政府以及江河、湖泊、水库的管理机构，按照各自职责，做好饮用水水源保护工作。
明列依据与办理记录核对
-/
def check_9a7ad601dfb4_5 : Rule :=
  ⟨"县级以上地方人民政府有关部门、乡（镇）人民政府以及江河、湖泊、水库的管理机构，", .record, .division, "按照各自职责", "做好饮用水水源保护工作"⟩
theorem rule_9a7ad601dfb4_5 (e : Evidence) :
    review check_9a7ad601dfb4_5 e = .matched ↔ confirmed check_9a7ad601dfb4_5 e :=
  matched_iff check_9a7ad601dfb4_5 e
example : tests check_9a7ad601dfb4_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第八条（节选）　三江新区范围内的街道办事处和镇人民政府依法履行各项职能职责，按照三江新区管委会的规定，承办公共服务、公共管理和公共安全等工作。
明列依据与办理记录核对
-/
def check_0f9fd624a703_8 : Rule :=
  ⟨"三江新区范围内的街道办事处和镇人民政府依法履行各项职能职责，", .record, .rule, "按照三江新区管委会的规定", "承办公共服务、公共管理和公共安全等工作"⟩
theorem rule_0f9fd624a703_8 (e : Evidence) :
    review check_0f9fd624a703_8 e = .matched ↔ confirmed check_0f9fd624a703_8 e :=
  matched_iff check_0f9fd624a703_8 e
example : tests check_0f9fd624a703_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
