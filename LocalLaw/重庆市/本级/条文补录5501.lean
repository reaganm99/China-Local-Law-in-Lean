import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三条（节选）　本市有关机关、组织应当依法认真办理代表建议、批评和意见，做好答复和落实工作。
依法履行事项核对
-/
def check_4dde4c1cf394_3 : Rule := ⟨"", "本市有关机关、组织", .duty, "认真办理代表建议、批评和意见，做好答复和落实工作"⟩
theorem rule_4dde4c1cf394_3 (e : Evidence) :
    review check_4dde4c1cf394_3 e = .confirmed ↔ verified check_4dde4c1cf394_3 e :=
  verified_iff check_4dde4c1cf394_3 e
example : tests check_4dde4c1cf394_3 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十七条（节选）　市人民代表大会闭会期间，市人民政府副市长出缺，由市人大常委会依法个别任命；
依法办理主体核对
-/
def check_d51fe30272d4_57 : Rule := ⟨"市人民代表大会闭会期间，市人民政府副市长出缺，", "市人大常委会", .assigned, "个别任命"⟩
theorem rule_d51fe30272d4_57 (e : Evidence) :
    review check_d51fe30272d4_57 e = .confirmed ↔ verified check_d51fe30272d4_57 e :=
  verified_iff check_d51fe30272d4_57 e
example : tests check_d51fe30272d4_57 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第七条（节选）　供销合作社可以依法出资设立社有企业。
依法许可事项核对
-/
def check_b6d4c568f101_7 : Rule := ⟨"", "供销合作社", .permission, "出资设立社有企业"⟩
theorem rule_b6d4c568f101_7 (e : Evidence) :
    review check_b6d4c568f101_7 e = .confirmed ↔ verified check_b6d4c568f101_7 e :=
  verified_iff check_b6d4c568f101_7 e
example : tests check_b6d4c568f101_7 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第二十七条（节选）　国家安全机关和其他负有反间谍工作职责的单位工作人员滥用职权、玩忽职守、徇私舞弊，或者有非法拘禁、刑讯逼供、暴力取证、违反规定泄露国家秘密、工作秘密、商业秘密和个人隐私、个人信息等行为的，由有关机关依法予以处理。
依法办理主体核对
-/
def check_60242b3cbdaf_27 : Rule := ⟨"国家安全机关和其他负有反间谍工作职责的单位工作人员滥用职权、玩忽职守、徇私舞弊，或者有非法拘禁、刑讯逼供、暴力取证、违反规定泄露国家秘密、工作秘密、商业秘密和个人隐私、个人信息等行为的，", "有关机关", .assigned, "予以处理"⟩
theorem rule_60242b3cbdaf_27 (e : Evidence) :
    review check_60242b3cbdaf_27 e = .confirmed ↔ verified check_60242b3cbdaf_27 e :=
  verified_iff check_60242b3cbdaf_27 e
example : tests check_60242b3cbdaf_27 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第二十条（节选）　城乡规划主管部门应当依法公布经审定的修建性详细规划。
依法履行事项核对
-/
def check_be7bfb6ca5d0_20 : Rule := ⟨"", "城乡规划主管部门", .duty, "公布经审定的修建性详细规划"⟩
theorem rule_be7bfb6ca5d0_20 (e : Evidence) :
    review check_be7bfb6ca5d0_20 e = .confirmed ↔ verified check_be7bfb6ca5d0_20 e :=
  verified_iff check_be7bfb6ca5d0_20 e
example : tests check_be7bfb6ca5d0_20 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第五十一条（节选）　逾期未达到整改要求的，占用城市园林公共绿地的，由区县（自治县）人民政府依法组织强制拆除绿地内的违法建（构）筑物，并按照补偿费的五倍至十倍处以罚款；
依法办理主体核对
-/
def check_11d468cecb90_51 : Rule := ⟨"逾期未达到整改要求的，占用城市园林公共绿地的，", "区县（自治县）人民政府", .assigned, "组织强制拆除绿地内的违法建（构）筑物，并按照补偿费的五倍至十倍处以罚款"⟩
theorem rule_11d468cecb90_51 (e : Evidence) :
    review check_11d468cecb90_51 e = .confirmed ↔ verified check_11d468cecb90_51 e :=
  verified_iff check_11d468cecb90_51 e
example : tests check_11d468cecb90_51 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第十七条（节选）　监理单位应当依法对施工质量安全实施监理，对施工质量安全承担监理责任。
依法履行事项核对
-/
def check_7b5d1b11c9b6_17 : Rule := ⟨"", "监理单位", .duty, "对施工质量安全实施监理，对施工质量安全承担监理责任"⟩
theorem rule_7b5d1b11c9b6_17 (e : Evidence) :
    review check_7b5d1b11c9b6_17 e = .confirmed ↔ verified check_7b5d1b11c9b6_17 e :=
  verified_iff check_7b5d1b11c9b6_17 e
example : tests check_7b5d1b11c9b6_17 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第十三条（节选）　有关选举工作后续事宜，分别由区县（自治县）人民代表大会常务委员会和乡、民族乡、镇人民代表大会主席团依法处理。
依法办理主体核对
-/
def check_2a1150c521ab_13 : Rule := ⟨"有关选举工作后续事宜，分别", "区县（自治县）人民代表大会常务委员会和乡、民族乡、镇人民代表大会主席团", .assigned, "处理"⟩
theorem rule_2a1150c521ab_13 (e : Evidence) :
    review check_2a1150c521ab_13 e = .confirmed ↔ verified check_2a1150c521ab_13 e :=
  verified_iff check_2a1150c521ab_13 e
example : tests check_2a1150c521ab_13 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二十五条（节选）　土地经营权流转的方式、期限、价款和具体条件，由流转双方依法平等协商确定。
依法办理主体核对
-/
def check_209bd84f4ce5_25 : Rule := ⟨"土地经营权流转的方式、期限、价款和具体条件，", "流转双方", .assigned, "平等协商确定"⟩
theorem rule_209bd84f4ce5_25 (e : Evidence) :
    review check_209bd84f4ce5_25 e = .confirmed ↔ verified check_209bd84f4ce5_25 e :=
  verified_iff check_209bd84f4ce5_25 e
example : tests check_209bd84f4ce5_25 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第十五条（节选）　语言文字工作部门和其他有关部门及其工作人员应当依法履行职责。
依法履行事项核对
-/
def check_1bd6413f0e4d_15 : Rule := ⟨"", "语言文字工作部门和其他有关部门及其工作人员", .duty, "履行职责"⟩
theorem rule_1bd6413f0e4d_15 (e : Evidence) :
    review check_1bd6413f0e4d_15 e = .confirmed ↔ verified check_1bd6413f0e4d_15 e :=
  verified_iff check_1bd6413f0e4d_15 e
example : tests check_1bd6413f0e4d_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二十六条（节选）　对确有经济困难的归侨、侨眷，法律援助机构应当依法为其提供法律援助。
依法履行事项核对
-/
def check_9c2f813d52fd_26 : Rule := ⟨"对确有经济困难的归侨、侨眷，", "法律援助机构", .duty, "为其提供法律援助"⟩
theorem rule_9c2f813d52fd_26 (e : Evidence) :
    review check_9c2f813d52fd_26 e = .confirmed ↔ verified check_9c2f813d52fd_26 e :=
  verified_iff check_9c2f813d52fd_26 e
example : tests check_9c2f813d52fd_26 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十六条（节选）　淹没企业迁建项目在完成补偿额百分之九十的当年，项目法人应将原企业已补偿的全部房屋、土地、不可搬迁设备、设施等有形资产的产权交区县（自治县）人民政府移民行政部门，由移民行政部门依法处置。
依法办理主体核对
-/
def check_540e00300e52_36 : Rule := ⟨"淹没企业迁建项目在完成补偿额百分之九十的当年，项目法人应将原企业已补偿的全部房屋、土地、不可搬迁设备、设施等有形资产的产权交区县（自治县）人民政府移民行政部门，", "移民行政部门", .assigned, "处置"⟩
theorem rule_540e00300e52_36 (e : Evidence) :
    review check_540e00300e52_36 e = .confirmed ↔ verified check_540e00300e52_36 e :=
  verified_iff check_540e00300e52_36 e
example : tests check_540e00300e52_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第十六条（节选）　对国家级开发区管理机构，市人民政府可以依法赋予其部分市级经济管理权限和区县级经济管理权限；
依法许可事项核对
-/
def check_319d75fe0530_16 : Rule := ⟨"对国家级开发区管理机构，", "市人民政府", .permission, "赋予其部分市级经济管理权限和区县级经济管理权限"⟩
theorem rule_319d75fe0530_16 (e : Evidence) :
    review check_319d75fe0530_16 e = .confirmed ↔ verified check_319d75fe0530_16 e :=
  verified_iff check_319d75fe0530_16 e
example : tests check_319d75fe0530_16 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第三十七条（节选）　违反水上交通安全管理规定的行为，由海事管理机构依法处理；
依法办理主体核对
-/
def check_9ab1719119f5_37 : Rule := ⟨"违反水上交通安全管理规定的行为，", "海事管理机构", .assigned, "处理"⟩
theorem rule_9ab1719119f5_37 (e : Evidence) :
    review check_9ab1719119f5_37 e = .confirmed ↔ verified check_9ab1719119f5_37 e :=
  verified_iff check_9ab1719119f5_37 e
example : tests check_9ab1719119f5_37 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十八条（节选）　（三）物业管理区域内供水、供电、供气、通讯、有线电视等相关管线和设施设备的维修、养护费用，由有关单位依法承担；
依法办理主体核对
-/
def check_53b44a05d5c7_88 : Rule := ⟨"（三）物业管理区域内供水、供电、供气、通讯、有线电视等相关管线和设施设备的维修、养护费用，", "有关单位", .assigned, "承担"⟩
theorem rule_53b44a05d5c7_88 (e : Evidence) :
    review check_53b44a05d5c7_88 e = .confirmed ↔ verified check_53b44a05d5c7_88 e :=
  verified_iff check_53b44a05d5c7_88 e
example : tests check_53b44a05d5c7_88 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第五十四条（节选）　负有知识产权管理职责的部门应当依法采取措施，防止不以真实发明创造活动为基础的非正常专利申请、不以使用为目的的恶意商标注册申请、违反诚实信用原则的作品登记申请等行为。
依法履行事项核对
-/
def check_cadb0a146849_54 : Rule := ⟨"", "负有知识产权管理职责的部门", .duty, "采取措施，防止不以真实发明创造活动为基础的非正常专利申请、不以使用为目的的恶意商标注册申请、违反诚实信用原则的作品登记申请等行为"⟩
theorem rule_cadb0a146849_54 (e : Evidence) :
    review check_cadb0a146849_54 e = .confirmed ↔ verified check_cadb0a146849_54 e :=
  verified_iff check_cadb0a146849_54 e
example : tests check_cadb0a146849_54 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第九条（节选）　市、区县（自治县）人民政府及其有关部门应当依法公开节能相关信息，及时答复公众的意见、建议和举报，为公众参与和监督提供便利。
依法履行事项核对
-/
def check_e23e4cd68bef_9 : Rule := ⟨"", "市、区县（自治县）人民政府及其有关部门", .duty, "公开节能相关信息，及时答复公众的意见、建议和举报，为公众参与和监督提供便利"⟩
theorem rule_e23e4cd68bef_9 (e : Evidence) :
    review check_e23e4cd68bef_9 e = .confirmed ↔ verified check_e23e4cd68bef_9 e :=
  verified_iff check_e23e4cd68bef_9 e
example : tests check_e23e4cd68bef_9 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第二十九条（节选）　违反本规定以及其他有关法律、法规受到行政处罚的，由野生动物保护主管部门和其他相关部门依法将违法行为信息纳入公共信用信息系统，并采取相应惩戒措施。
依法办理主体核对
-/
def check_697194218e5e_29 : Rule := ⟨"违反本规定以及其他有关法律、法规受到行政处罚的，", "野生动物保护主管部门和其他相关部门", .assigned, "将违法行为信息纳入公共信用信息系统，并采取相应惩戒措施"⟩
theorem rule_697194218e5e_29 (e : Evidence) :
    review check_697194218e5e_29 e = .confirmed ↔ verified check_697194218e5e_29 e :=
  verified_iff check_697194218e5e_29 e
example : tests check_697194218e5e_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第十八条（节选）　违反城市规划管理的，由规划管理部门依法查处。
依法办理主体核对
-/
def check_6a3a61f06dc8_18 : Rule := ⟨"违反城市规划管理的，", "规划管理部门", .assigned, "查处"⟩
theorem rule_6a3a61f06dc8_18 (e : Evidence) :
    review check_6a3a61f06dc8_18 e = .confirmed ↔ verified check_6a3a61f06dc8_18 e :=
  verified_iff check_6a3a61f06dc8_18 e
example : tests check_6a3a61f06dc8_18 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
