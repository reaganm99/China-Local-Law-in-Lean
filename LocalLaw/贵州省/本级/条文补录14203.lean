import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第六十八条（节选）　交通运输主管部门及其交通建设工程质量监督机构工作人员在交通建设工程质量安全监督工作中失职渎职、滥用职权、徇私舞弊的，依法给予处分。
处分对象及认定核对
-/
def check_847767d81c15_68 : Rule :=
  ⟨"交通运输主管部门及其交通建设工程质量监督机构工作人员在交通建设工程质量安全监督工作中失职渎职、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_847767d81c15_68 (e : Evidence) :
    inspectCase check_847767d81c15_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_847767d81c15_68.situation = .yes ∧ e.responseScope check_847767d81c15_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_847767d81c15_68.branch e = .yes ∧
    e.record check_847767d81c15_68.branch check_847767d81c15_68.response = .yes :=
  documented_iff check_847767d81c15_68 e
example : tests check_847767d81c15_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第三十五条（节选）　违反本条例第十七条规定，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_8cb4a4378733_35 : Rule :=
  ⟨"违反本条例第十七条规定，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_8cb4a4378733_35 (e : Evidence) :
    inspectCase check_8cb4a4378733_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cb4a4378733_35.situation = .yes ∧ e.responseScope check_8cb4a4378733_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cb4a4378733_35.branch e = .yes ∧
    e.record check_8cb4a4378733_35.branch check_8cb4a4378733_35.response = .yes :=
  documented_iff check_8cb4a4378733_35 e
example : tests check_8cb4a4378733_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第四十一条（节选）　公证员因玩忽职守、徇私舞弊出具错证、假证，尚不构成犯罪的，由主管的司法行政部门依法给予处分。
处分对象及认定核对
-/
def check_a9b8c7ab3dbf_41 : Rule :=
  ⟨"公证员因玩忽职守、徇私舞弊出具错证、假证，尚不构成犯罪的", "由主管的司法行政部门依法给予处分", .discipline⟩
theorem rule_a9b8c7ab3dbf_41 (e : Evidence) :
    inspectCase check_a9b8c7ab3dbf_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a9b8c7ab3dbf_41.situation = .yes ∧ e.responseScope check_a9b8c7ab3dbf_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a9b8c7ab3dbf_41.branch e = .yes ∧
    e.record check_a9b8c7ab3dbf_41.branch check_a9b8c7ab3dbf_41.response = .yes :=
  documented_iff check_a9b8c7ab3dbf_41 e
example : tests check_a9b8c7ab3dbf_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第三十六条（节选）　农业行政主管部门和其他相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_3e277fbdb6ae_36 : Rule :=
  ⟨"农业行政主管部门和其他相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3e277fbdb6ae_36 (e : Evidence) :
    inspectCase check_3e277fbdb6ae_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e277fbdb6ae_36.situation = .yes ∧ e.responseScope check_3e277fbdb6ae_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e277fbdb6ae_36.branch e = .yes ∧
    e.record check_3e277fbdb6ae_36.branch check_3e277fbdb6ae_36.response = .yes :=
  documented_iff check_3e277fbdb6ae_36 e
example : tests check_3e277fbdb6ae_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第二十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_2774958a63df_26 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_2774958a63df_26 (e : Evidence) :
    inspectCase check_2774958a63df_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2774958a63df_26.situation = .yes ∧ e.responseScope check_2774958a63df_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2774958a63df_26.branch e = .yes ∧
    e.record check_2774958a63df_26.branch check_2774958a63df_26.response = .yes :=
  documented_iff check_2774958a63df_26 e
example : tests check_2774958a63df_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_6ef9cc845d8f_27 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_6ef9cc845d8f_27 (e : Evidence) :
    inspectCase check_6ef9cc845d8f_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ef9cc845d8f_27.situation = .yes ∧ e.responseScope check_6ef9cc845d8f_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ef9cc845d8f_27.branch e = .yes ∧
    e.record check_6ef9cc845d8f_27.branch check_6ef9cc845d8f_27.response = .yes :=
  documented_iff check_6ef9cc845d8f_27 e
example : tests check_6ef9cc845d8f_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_d2f6205bd09d_37 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_d2f6205bd09d_37 (e : Evidence) :
    inspectCase check_d2f6205bd09d_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2f6205bd09d_37.situation = .yes ∧ e.responseScope check_d2f6205bd09d_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2f6205bd09d_37.branch e = .yes ∧
    e.record check_d2f6205bd09d_37.branch check_d2f6205bd09d_37.response = .yes :=
  documented_iff check_d2f6205bd09d_37 e
example : tests check_d2f6205bd09d_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第七十三条（节选）　国家机关工作人员、企业事业单位人员不履行环境保护职责或者履行职责不力，致使环境质量明显下降、重大环境问题长期得不到解决、环境严重污染的，由其上级机关、主管部门或者监察机关按照有关规定给予处分。
处分对象及认定核对
-/
def check_af8aece8f9ad_73 : Rule :=
  ⟨"国家机关工作人员、企业事业单位人员不履行环境保护职责或者履行职责不力，致使环境质量明显下降、重大环境问题长期得不到解决、环境严重污染的", "由其上级机关、主管部门或者监察机关按照有关规定给予处分", .discipline⟩
theorem rule_af8aece8f9ad_73 (e : Evidence) :
    inspectCase check_af8aece8f9ad_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af8aece8f9ad_73.situation = .yes ∧ e.responseScope check_af8aece8f9ad_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af8aece8f9ad_73.branch e = .yes ∧
    e.record check_af8aece8f9ad_73.branch check_af8aece8f9ad_73.response = .yes :=
  documented_iff check_af8aece8f9ad_73 e
example : tests check_af8aece8f9ad_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第四十四条（节选）　县级以上人民政府文化(文物)行政部门及其他有关部门工作人员在安顺屯堡文化遗产保护管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，由其所在单位或者上级行政主管部门给予行政处分。
处分对象及认定核对
-/
def check_f0a9db752601_44 : Rule :=
  ⟨"县级以上人民政府文化(文物)行政部门及其他有关部门工作人员在安顺屯堡文化遗产保护管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "由其所在单位或者上级行政主管部门给予行政处分", .discipline⟩
theorem rule_f0a9db752601_44 (e : Evidence) :
    inspectCase check_f0a9db752601_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0a9db752601_44.situation = .yes ∧ e.responseScope check_f0a9db752601_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0a9db752601_44.branch e = .yes ∧
    e.record check_f0a9db752601_44.branch check_f0a9db752601_44.response = .yes :=
  documented_iff check_f0a9db752601_44 e
example : tests check_f0a9db752601_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_0b7bbd2bd614_52 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_0b7bbd2bd614_52 (e : Evidence) :
    inspectCase check_0b7bbd2bd614_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b7bbd2bd614_52.situation = .yes ∧ e.responseScope check_0b7bbd2bd614_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b7bbd2bd614_52.branch e = .yes ∧
    e.record check_0b7bbd2bd614_52.branch check_0b7bbd2bd614_52.response = .yes :=
  documented_iff check_0b7bbd2bd614_52 e
example : tests check_0b7bbd2bd614_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_fa3cc8e38677_41 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_fa3cc8e38677_41 (e : Evidence) :
    inspectCase check_fa3cc8e38677_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fa3cc8e38677_41.situation = .yes ∧ e.responseScope check_fa3cc8e38677_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fa3cc8e38677_41.branch e = .yes ∧
    e.record check_fa3cc8e38677_41.branch check_fa3cc8e38677_41.response = .yes :=
  documented_iff check_fa3cc8e38677_41 e
example : tests check_fa3cc8e38677_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_8c6fef6b2cdb_29 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_8c6fef6b2cdb_29 (e : Evidence) :
    inspectCase check_8c6fef6b2cdb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c6fef6b2cdb_29.situation = .yes ∧ e.responseScope check_8c6fef6b2cdb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c6fef6b2cdb_29.branch e = .yes ∧
    e.record check_8c6fef6b2cdb_29.branch check_8c6fef6b2cdb_29.response = .yes :=
  documented_iff check_8c6fef6b2cdb_29 e
example : tests check_8c6fef6b2cdb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第四十五条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_ac5a545a3520_45 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_ac5a545a3520_45 (e : Evidence) :
    inspectCase check_ac5a545a3520_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ac5a545a3520_45.situation = .yes ∧ e.responseScope check_ac5a545a3520_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ac5a545a3520_45.branch e = .yes ∧
    e.record check_ac5a545a3520_45.branch check_ac5a545a3520_45.response = .yes :=
  documented_iff check_ac5a545a3520_45 e
example : tests check_ac5a545a3520_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第二十九条（节选）　违反本条例其他规定的，按照国务院《殡葬管理条例》和有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_d2ece5196b79_29 : Rule :=
  ⟨"违反本条例其他规定的", "按照国务院《殡葬管理条例》和有关法律、法规的规定处罚", .refer⟩
theorem rule_d2ece5196b79_29 (e : Evidence) :
    inspectCase check_d2ece5196b79_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2ece5196b79_29.situation = .yes ∧ e.responseScope check_d2ece5196b79_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2ece5196b79_29.branch e = .yes ∧
    e.record check_d2ece5196b79_29.branch check_d2ece5196b79_29.response = .yes :=
  documented_iff check_d2ece5196b79_29 e
example : tests check_d2ece5196b79_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、行政法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_2cdefc8ea881_29 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规有处罚规定的", "从其规定", .refer⟩
theorem rule_2cdefc8ea881_29 (e : Evidence) :
    inspectCase check_2cdefc8ea881_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2cdefc8ea881_29.situation = .yes ∧ e.responseScope check_2cdefc8ea881_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2cdefc8ea881_29.branch e = .yes ∧
    e.record check_2cdefc8ea881_29.branch check_2cdefc8ea881_29.response = .yes :=
  documented_iff check_2cdefc8ea881_29 e
example : tests check_2cdefc8ea881_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第八十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_065fd24002b8_88 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_065fd24002b8_88 (e : Evidence) :
    inspectCase check_065fd24002b8_88 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_065fd24002b8_88.situation = .yes ∧ e.responseScope check_065fd24002b8_88.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_065fd24002b8_88.branch e = .yes ∧
    e.record check_065fd24002b8_88.branch check_065fd24002b8_88.response = .yes :=
  documented_iff check_065fd24002b8_88 e
example : tests check_065fd24002b8_88 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第四十一条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_1f2bc661ef49_41 : Rule :=
  ⟨"违反本条例规定的其他行为，有关法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_1f2bc661ef49_41 (e : Evidence) :
    inspectCase check_1f2bc661ef49_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1f2bc661ef49_41.situation = .yes ∧ e.responseScope check_1f2bc661ef49_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1f2bc661ef49_41.branch e = .yes ∧
    e.record check_1f2bc661ef49_41.branch check_1f2bc661ef49_41.response = .yes :=
  documented_iff check_1f2bc661ef49_41 e
example : tests check_1f2bc661ef49_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第三十四条（节选）　违反本条例规定的其他违法行为，有关法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_e9596a42e5c3_34 : Rule :=
  ⟨"违反本条例规定的其他违法行为，有关法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_e9596a42e5c3_34 (e : Evidence) :
    inspectCase check_e9596a42e5c3_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9596a42e5c3_34.situation = .yes ∧ e.responseScope check_e9596a42e5c3_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9596a42e5c3_34.branch e = .yes ∧
    e.record check_e9596a42e5c3_34.branch check_e9596a42e5c3_34.response = .yes :=
  documented_iff check_e9596a42e5c3_34 e
example : tests check_e9596a42e5c3_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第三十一条（节选）　县级以上人民政府卫生行政部门及其工作人员，在献血、用血的监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分。
处分对象及认定核对
-/
def check_fc22918bcd9f_31 : Rule :=
  ⟨"县级以上人民政府卫生行政部门及其工作人员，在献血、用血的监督管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_fc22918bcd9f_31 (e : Evidence) :
    inspectCase check_fc22918bcd9f_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc22918bcd9f_31.situation = .yes ∧ e.responseScope check_fc22918bcd9f_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc22918bcd9f_31.branch e = .yes ∧
    e.record check_fc22918bcd9f_31.branch check_fc22918bcd9f_31.response = .yes :=
  documented_iff check_fc22918bcd9f_31 e
example : tests check_fc22918bcd9f_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第六十九条（节选）　违反本条例规定的其他行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_7dcdcdea39ef_69 : Rule :=
  ⟨"违反本条例规定的其他行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_7dcdcdea39ef_69 (e : Evidence) :
    inspectCase check_7dcdcdea39ef_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7dcdcdea39ef_69.situation = .yes ∧ e.responseScope check_7dcdcdea39ef_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7dcdcdea39ef_69.branch e = .yes ∧
    e.record check_7dcdcdea39ef_69.branch check_7dcdcdea39ef_69.response = .yes :=
  documented_iff check_7dcdcdea39ef_69 e
example : tests check_7dcdcdea39ef_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第三十三条（节选）　县级以上人民政府科学技术行政部门和有关部门工作人员在科普工作中玩忽职守、徇私舞弊、滥用职权，尚不构成犯罪的，依法给予行政处分。
处分对象及认定核对
-/
def check_6256590e2fc5_33 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门和有关部门工作人员在科普工作中玩忽职守、徇私舞弊、滥用职权，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_6256590e2fc5_33 (e : Evidence) :
    inspectCase check_6256590e2fc5_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6256590e2fc5_33.situation = .yes ∧ e.responseScope check_6256590e2fc5_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6256590e2fc5_33.branch e = .yes ∧
    e.record check_6256590e2fc5_33.branch check_6256590e2fc5_33.response = .yes :=
  documented_iff check_6256590e2fc5_33 e
example : tests check_6256590e2fc5_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第二十六条（节选）　各级人民政府科技行政管理部门和有关部门的工作人员滥用职权、玩忽职守、徇私舞弊，造成科技资金投入损失的，依法给予行政处分。
处分对象及认定核对
-/
def check_4f9d5559754f_26 : Rule :=
  ⟨"各级人民政府科技行政管理部门和有关部门的工作人员滥用职权、玩忽职守、徇私舞弊，造成科技资金投入损失的", "依法给予行政处分", .discipline⟩
theorem rule_4f9d5559754f_26 (e : Evidence) :
    inspectCase check_4f9d5559754f_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f9d5559754f_26.situation = .yes ∧ e.responseScope check_4f9d5559754f_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f9d5559754f_26.branch e = .yes ∧
    e.record check_4f9d5559754f_26.branch check_4f9d5559754f_26.response = .yes :=
  documented_iff check_4f9d5559754f_26 e
example : tests check_4f9d5559754f_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_4955515a8833_41 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_4955515a8833_41 (e : Evidence) :
    inspectCase check_4955515a8833_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4955515a8833_41.situation = .yes ∧ e.responseScope check_4955515a8833_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4955515a8833_41.branch e = .yes ∧
    e.record check_4955515a8833_41.branch check_4955515a8833_41.response = .yes :=
  documented_iff check_4955515a8833_41 e
example : tests check_4955515a8833_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_ecb8dece76b6_38 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_ecb8dece76b6_38 (e : Evidence) :
    inspectCase check_ecb8dece76b6_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ecb8dece76b6_38.situation = .yes ∧ e.responseScope check_ecb8dece76b6_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ecb8dece76b6_38.branch e = .yes ∧
    e.record check_ecb8dece76b6_38.branch check_ecb8dece76b6_38.response = .yes :=
  documented_iff check_ecb8dece76b6_38 e
example : tests check_ecb8dece76b6_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第三十五条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_707974229dac_35 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_707974229dac_35 (e : Evidence) :
    inspectCase check_707974229dac_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_707974229dac_35.situation = .yes ∧ e.responseScope check_707974229dac_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_707974229dac_35.branch e = .yes ∧
    e.record check_707974229dac_35.branch check_707974229dac_35.response = .yes :=
  documented_iff check_707974229dac_35 e
example : tests check_707974229dac_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
