import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第二十六条（节选）　市知识产权局应当依法查处假冒他人专利、冒充专利以及为假冒他人专利、冒充专利提供生产经营便利的行为。
依法履行事项核对
-/
def check_2bfa62861a85_26 : Rule := ⟨"", "市知识产权局", .duty, "查处假冒他人专利、冒充专利以及为假冒他人专利、冒充专利提供生产经营便利的行为"⟩
theorem rule_2bfa62861a85_26 (e : Evidence) :
    review check_2bfa62861a85_26 e = .confirmed ↔ verified check_2bfa62861a85_26 e :=
  verified_iff check_2bfa62861a85_26 e
example : tests check_2bfa62861a85_26 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第十三条（节选）　有关部门应当依法对住房租赁矛盾纠纷的调解提供支持和指导。
依法履行事项核对
-/
def check_c9246deba8e8_13 : Rule := ⟨"", "有关部门", .duty, "对住房租赁矛盾纠纷的调解提供支持和指导"⟩
theorem rule_c9246deba8e8_13 (e : Evidence) :
    review check_c9246deba8e8_13 e = .confirmed ↔ verified check_c9246deba8e8_13 e :=
  verified_iff check_c9246deba8e8_13 e
example : tests check_c9246deba8e8_13 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第二十七条（节选）　对两年内因违法发布房源信息受到三次以上行政处罚，或者在停业整顿期间的信息发布者，由网络信息平台经营者依法采取一定期限内限制其发布房源信息的措施。
依法办理主体核对
-/
def check_c9246deba8e8_27 : Rule := ⟨"对两年内因违法发布房源信息受到三次以上行政处罚，或者在停业整顿期间的信息发布者，", "网络信息平台经营者", .assigned, "采取一定期限内限制其发布房源信息的措施"⟩
theorem rule_c9246deba8e8_27 (e : Evidence) :
    review check_c9246deba8e8_27 e = .confirmed ↔ verified check_c9246deba8e8_27 e :=
  verified_iff check_c9246deba8e8_27 e
example : tests check_c9246deba8e8_27 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第五十五条（节选）　饲养犬只影响他人生活、造成他人损害的，被侵权人可以依法向调解组织申请调解或者向人民法院提起诉讼。
依法许可事项核对
-/
def check_bd4abe27c286_55 : Rule := ⟨"饲养犬只影响他人生活、造成他人损害的，", "被侵权人", .permission, "向调解组织申请调解或者向人民法院提起诉讼"⟩
theorem rule_bd4abe27c286_55 (e : Evidence) :
    review check_bd4abe27c286_55 e = .confirmed ↔ verified check_bd4abe27c286_55 e :=
  verified_iff check_bd4abe27c286_55 e
example : tests check_bd4abe27c286_55 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第七条（节选）　人大街道工委组成人员由区人大常委会依法任免。
依法办理主体核对
-/
def check_6922a75821e5_7 : Rule := ⟨"人大街道工委组成人员", "区人大常委会", .assigned, "任免"⟩
theorem rule_6922a75821e5_7 (e : Evidence) :
    review check_6922a75821e5_7 e = .confirmed ↔ verified check_6922a75821e5_7 e :=
  verified_iff check_6922a75821e5_7 e
example : tests check_6922a75821e5_7 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第六条（节选）　实施义务教育所需的经费、师资、校舍及设施设备等，由市和区人民政府依法予以保障。
依法办理主体核对
-/
def check_3cfef4b3db1f_6 : Rule := ⟨"实施义务教育所需的经费、师资、校舍及设施设备等，", "市和区人民政府", .assigned, "予以保障"⟩
theorem rule_3cfef4b3db1f_6 (e : Evidence) :
    review check_3cfef4b3db1f_6 e = .confirmed ↔ verified check_3cfef4b3db1f_6 e :=
  verified_iff check_3cfef4b3db1f_6 e
example : tests check_3cfef4b3db1f_6 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第三十二条（节选）　对有经济困难的归侨、侨眷，本市法律援助机构应当依法为其提供法律援助。
依法履行事项核对
-/
def check_ddbce27c6e02_32 : Rule := ⟨"对有经济困难的归侨、侨眷，", "本市法律援助机构", .duty, "为其提供法律援助"⟩
theorem rule_ddbce27c6e02_32 (e : Evidence) :
    review check_ddbce27c6e02_32 e = .confirmed ↔ verified check_ddbce27c6e02_32 e :=
  verified_iff check_ddbce27c6e02_32 e
example : tests check_ddbce27c6e02_32 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第二十二条（节选）　评标由招标人依法组建的评标委员会负责。
依法办理主体核对
-/
def check_0520e5e1d2ae_22 : Rule := ⟨"评标", "招标人", .assigned, "组建的评标委员会负责"⟩
theorem rule_0520e5e1d2ae_22 (e : Evidence) :
    review check_0520e5e1d2ae_22 e = .confirmed ↔ verified check_0520e5e1d2ae_22 e :=
  verified_iff check_0520e5e1d2ae_22 e
example : tests check_0520e5e1d2ae_22 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第二十八条（节选）　除直接涉及国家安全、公共安全、生态环境保护以及直接关系人身健康和生命财产安全的资质许可事项外，信用记录良好、无违法违规行为的检验检测机构申请资质许可变更或者延续的，资质许可部门可以依法简化现场评审或者采用书面评审等方式。
依法许可事项核对
-/
def check_7efc45a17005_28 : Rule := ⟨"除直接涉及国家安全、公共安全、生态环境保护以及直接关系人身健康和生命财产安全的资质许可事项外，信用记录良好、无违法违规行为的检验检测机构申请资质许可变更或者延续的，", "资质许可部门", .permission, "简化现场评审或者采用书面评审等方式"⟩
theorem rule_7efc45a17005_28 (e : Evidence) :
    review check_7efc45a17005_28 e = .confirmed ↔ verified check_7efc45a17005_28 e :=
  verified_iff check_7efc45a17005_28 e
example : tests check_7efc45a17005_28 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十一条（节选）　市场准入负面清单以外的领域，包括民营经济组织在内的各类经济组织可以依法平等进入。
依法许可事项核对
-/
def check_c452535b2b0c_11 : Rule := ⟨"市场准入负面清单以外的领域，", "包括民营经济组织在内的各类经济组织", .permission, "平等进入"⟩
theorem rule_c452535b2b0c_11 (e : Evidence) :
    review check_c452535b2b0c_11 e = .confirmed ↔ verified check_c452535b2b0c_11 e :=
  verified_iff check_c452535b2b0c_11 e
example : tests check_c452535b2b0c_11 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第九十五条（节选）　市或者区人民政府对排污单位作出责令停业、关闭决定的，以及市或者区生态环境部门对排污单位作出责令停产整治决定的，供电企业应当依法采取措施，中止对排污单位供电。
依法履行事项核对
-/
def check_5065a928fc91_95 : Rule := ⟨"市或者区人民政府对排污单位作出责令停业、关闭决定的，以及市或者区生态环境部门对排污单位作出责令停产整治决定的，", "供电企业", .duty, "采取措施，中止对排污单位供电"⟩
theorem rule_5065a928fc91_95 (e : Evidence) :
    review check_5065a928fc91_95 e = .confirmed ↔ verified check_5065a928fc91_95 e :=
  verified_iff check_5065a928fc91_95 e
example : tests check_5065a928fc91_95 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四十七条（节选）　乡镇人民政府、街道办事处和相关社会救助管理部门应当依法主动公开社会救助政策、救助项目、申请流程以及社会救助资金、物资的管理和使用情况等相关信息。
依法履行事项核对
-/
def check_f63336d1b683_47 : Rule := ⟨"", "乡镇人民政府、街道办事处和相关社会救助管理部门", .duty, "主动公开社会救助政策、救助项目、申请流程以及社会救助资金、物资的管理和使用情况等相关信息"⟩
theorem rule_f63336d1b683_47 (e : Evidence) :
    review check_f63336d1b683_47 e = .confirmed ↔ verified check_f63336d1b683_47 e :=
  verified_iff check_f63336d1b683_47 e
example : tests check_f63336d1b683_47 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第十二条（节选）　市和区人民政府有关部门设立的统计机构或者配备的统计人员应当依法组织、管理本部门职责范围内的统计工作，协助本级人民政府统计机构对统计违法行为进行查处。
依法履行事项核对
-/
def check_09241ef1afe9_12 : Rule := ⟨"", "市和区人民政府有关部门设立的统计机构或者配备的统计人员", .duty, "组织、管理本部门职责范围内的统计工作，协助本级人民政府统计机构对统计违法行为进行查处"⟩
theorem rule_09241ef1afe9_12 (e : Evidence) :
    review check_09241ef1afe9_12 e = .confirmed ↔ verified check_09241ef1afe9_12 e :=
  verified_iff check_09241ef1afe9_12 e
example : tests check_09241ef1afe9_12 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第十六条（节选）　市或者区人民政府可以依法征收或者征用饮用水水源保护区和准保护区内的土地，用于涵养林建设，保护饮用水水源水质。
依法许可事项核对
-/
def check_7cffcf441d6c_16 : Rule := ⟨"", "市或者区人民政府", .permission, "征收或者征用饮用水水源保护区和准保护区内的土地，用于涵养林建设，保护饮用水水源水质"⟩
theorem rule_7cffcf441d6c_16 (e : Evidence) :
    review check_7cffcf441d6c_16 e = .confirmed ↔ verified check_7cffcf441d6c_16 e :=
  verified_iff check_7cffcf441d6c_16 e
example : tests check_7cffcf441d6c_16 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
