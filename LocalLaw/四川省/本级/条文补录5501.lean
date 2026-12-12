import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十二条（节选）　需要暂时调整或者暂时停止适用有关地方性法规、地方政府规章的，由制定机关依法调整实施或暂时中止适用。
依法办理主体核对
-/
def check_ad3144615eaa_42 : Rule := ⟨"需要暂时调整或者暂时停止适用有关地方性法规、地方政府规章的，", "制定机关", .assigned, "调整实施或暂时中止适用"⟩
theorem rule_ad3144615eaa_42 (e : Evidence) :
    review check_ad3144615eaa_42 e = .confirmed ↔ verified check_ad3144615eaa_42 e :=
  verified_iff check_ad3144615eaa_42 e
example : tests check_ad3144615eaa_42 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第六条（节选）　农村集体经济组织成员有权依法承包由本集体经济组织发包的农村土地。
依法行权事项核对
-/
def check_80fe59cdfa5f_6 : Rule := ⟨"", "农村集体经济组织成员", .right, "承包由本集体经济组织发包的农村土地"⟩
theorem rule_80fe59cdfa5f_6 (e : Evidence) :
    review check_80fe59cdfa5f_6 e = .confirmed ↔ verified check_80fe59cdfa5f_6 e :=
  verified_iff check_80fe59cdfa5f_6 e
example : tests check_80fe59cdfa5f_6 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十九条（节选）　农民专业合作社应当依法向税务主管部门申报纳税，向市场监管、农业农村主管部门报送年度财务信息。
依法履行事项核对
-/
def check_9c84d3cee64d_19 : Rule := ⟨"", "农民专业合作社", .duty, "向税务主管部门申报纳税，向市场监管、农业农村主管部门报送年度财务信息"⟩
theorem rule_9c84d3cee64d_19 (e : Evidence) :
    review check_9c84d3cee64d_19 e = .confirmed ↔ verified check_9c84d3cee64d_19 e :=
  verified_iff check_9c84d3cee64d_19 e
example : tests check_9c84d3cee64d_19 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十五条（节选）　因挖损、塌陷、压占等造成土地破坏，用地单位和个人应当依法承担复垦义务；
依法履行事项核对
-/
def check_151546df6503_25 : Rule := ⟨"因挖损、塌陷、压占等造成土地破坏，", "用地单位和个人", .duty, "承担复垦义务"⟩
theorem rule_151546df6503_25 (e : Evidence) :
    review check_151546df6503_25 e = .confirmed ↔ verified check_151546df6503_25 e :=
  verified_iff check_151546df6503_25 e
example : tests check_151546df6503_25 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第八条（节选）　乡、民族乡、镇人民代表大会主席、副主席由本级人民代表大会依法选举产生，任期同本级人民代表大会任期相同。
依法办理主体核对
-/
def check_f551fca05c1d_8 : Rule := ⟨"乡、民族乡、镇人民代表大会主席、副主席", "本级人民代表大会", .assigned, "选举产生，任期同本级人民代表大会任期相同"⟩
theorem rule_f551fca05c1d_8 (e : Evidence) :
    review check_f551fca05c1d_8 e = .confirmed ↔ verified check_f551fca05c1d_8 e :=
  verified_iff check_f551fca05c1d_8 e
example : tests check_f551fca05c1d_8 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第四条（节选）　代表所在单位应当依法为代表建议、批评和意见工作提供保障。
依法履行事项核对
-/
def check_fd90b509d8b8_4 : Rule := ⟨"", "代表所在单位", .duty, "为代表建议、批评和意见工作提供保障"⟩
theorem rule_fd90b509d8b8_4 (e : Evidence) :
    review check_fd90b509d8b8_4 e = .confirmed ↔ verified check_fd90b509d8b8_4 e :=
  verified_iff check_fd90b509d8b8_4 e
example : tests check_fd90b509d8b8_4 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第二十五条（节选）　评标由招标人依法组建的评标委员会负责。
依法办理主体核对
-/
def check_14484e8f536d_25 : Rule := ⟨"评标", "招标人", .assigned, "组建的评标委员会负责"⟩
theorem rule_14484e8f536d_25 (e : Evidence) :
    review check_14484e8f536d_25 e = .confirmed ↔ verified check_14484e8f536d_25 e :=
  verified_iff check_14484e8f536d_25 e
example : tests check_14484e8f536d_25 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第六十八条（节选）　违反法律规定，污染土壤环境、破坏土壤生态等损害社会公共利益的，人民检察院或者符合法律规定的社会组织可以依法向人民法院提起诉讼。
依法许可事项核对
-/
def check_bc2c28dcaf05_68 : Rule := ⟨"违反法律规定，污染土壤环境、破坏土壤生态等损害社会公共利益的，", "人民检察院或者符合法律规定的社会组织", .permission, "向人民法院提起诉讼"⟩
theorem rule_bc2c28dcaf05_68 (e : Evidence) :
    review check_bc2c28dcaf05_68 e = .confirmed ↔ verified check_bc2c28dcaf05_68 e :=
  verified_iff check_bc2c28dcaf05_68 e
example : tests check_bc2c28dcaf05_68 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第三十八条（节选）　情节严重的，由行政监察机关依法给予行政处分。
依法办理主体核对
-/
def check_de1a15ab58c6_38 : Rule := ⟨"情节严重的，", "行政监察机关", .assigned, "给予行政处分"⟩
theorem rule_de1a15ab58c6_38 (e : Evidence) :
    review check_de1a15ab58c6_38 e = .confirmed ↔ verified check_de1a15ab58c6_38 e :=
  verified_iff check_de1a15ab58c6_38 e
example : tests check_de1a15ab58c6_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第十二条（节选）　新建、扩建、改建工程，由建设单位依法申请办理施工许可证。
依法办理主体核对
-/
def check_c7d575a98049_12 : Rule := ⟨"新建、扩建、改建工程，", "建设单位", .assigned, "申请办理施工许可证"⟩
theorem rule_c7d575a98049_12 (e : Evidence) :
    review check_c7d575a98049_12 e = .confirmed ↔ verified check_c7d575a98049_12 e :=
  verified_iff check_c7d575a98049_12 e
example : tests check_c7d575a98049_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十六条（节选）　共同生活的其他成年家庭成员应当依法协助未成年人的父母或者其他监护人抚养、教育和保护未成年人。
依法履行事项核对
-/
def check_fc14fff78fca_16 : Rule := ⟨"", "共同生活的其他成年家庭成员", .duty, "协助未成年人的父母或者其他监护人抚养、教育和保护未成年人"⟩
theorem rule_fc14fff78fca_16 (e : Evidence) :
    review check_fc14fff78fca_16 e = .confirmed ↔ verified check_fc14fff78fca_16 e :=
  verified_iff check_fc14fff78fca_16 e
example : tests check_fc14fff78fca_16 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第四十条（节选）　村镇建设实行监察制度，由村镇建设行政管理人员依法对村镇规划、建设、管理进行监督检查。
依法办理主体核对
-/
def check_2ae89507143a_40 : Rule := ⟨"村镇建设实行监察制度，", "村镇建设行政管理人员", .assigned, "对村镇规划、建设、管理进行监督检查"⟩
theorem rule_2ae89507143a_40 (e : Evidence) :
    review check_2ae89507143a_40 e = .confirmed ↔ verified check_2ae89507143a_40 e :=
  verified_iff check_2ae89507143a_40 e
example : tests check_2ae89507143a_40 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第十二条（节选）　船舶所有人或者经营人应当依法加强对船舶、船员的管理，合理调度和使用船舶，确保船舶处于适航状态。
依法履行事项核对
-/
def check_034771c40f9d_12 : Rule := ⟨"", "船舶所有人或者经营人", .duty, "加强对船舶、船员的管理，合理调度和使用船舶，确保船舶处于适航状态"⟩
theorem rule_034771c40f9d_12 (e : Evidence) :
    review check_034771c40f9d_12 e = .confirmed ↔ verified check_034771c40f9d_12 e :=
  verified_iff check_034771c40f9d_12 e
example : tests check_034771c40f9d_12 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第二十四条（节选）　造成严重后果的，由省人民政府价格主管部门依法责令其整改，或吊销其价格鉴证机构资质证，或建议颁证机关吊销其价格鉴证机构资质证。
依法办理主体核对
-/
def check_c5d6f5f885ee_24 : Rule := ⟨"造成严重后果的，", "省人民政府价格主管部门", .assigned, "责令其整改，或吊销其价格鉴证机构资质证，或建议颁证机关吊销其价格鉴证机构资质证"⟩
theorem rule_c5d6f5f885ee_24 (e : Evidence) :
    review check_c5d6f5f885ee_24 e = .confirmed ↔ verified check_c5d6f5f885ee_24 e :=
  verified_iff check_c5d6f5f885ee_24 e
example : tests check_c5d6f5f885ee_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第六十三条（节选）　擅自改变养老服务设施国有建设用地用途的，由国土资源主管部门依法收回国有建设用地使用权。
依法办理主体核对
-/
def check_8a406e4094cf_63 : Rule := ⟨"擅自改变养老服务设施国有建设用地用途的，", "国土资源主管部门", .assigned, "收回国有建设用地使用权"⟩
theorem rule_8a406e4094cf_63 (e : Evidence) :
    review check_8a406e4094cf_63 e = .confirmed ↔ verified check_8a406e4094cf_63 e :=
  verified_iff check_8a406e4094cf_63 e
example : tests check_8a406e4094cf_63 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第四十三条（节选）　破坏、污染老鹰水库饮用水水源生态环境等损害社会公共利益的，人民检察院或者符合法律规定的社会组织可以依法向人民法院提起诉讼。
依法许可事项核对
-/
def check_e9444439b58a_43 : Rule := ⟨"破坏、污染老鹰水库饮用水水源生态环境等损害社会公共利益的，", "人民检察院或者符合法律规定的社会组织", .permission, "向人民法院提起诉讼"⟩
theorem rule_e9444439b58a_43 (e : Evidence) :
    review check_e9444439b58a_43 e = .confirmed ↔ verified check_e9444439b58a_43 e :=
  verified_iff check_e9444439b58a_43 e
example : tests check_e9444439b58a_43 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第六十五条（节选）　未在规定时间内按要求改正或者整顿后仍不合格的，由原许可机关依法核减相应的经营范围或者吊销道路运输经营许可。
依法办理主体核对
-/
def check_64d4165d6897_65 : Rule := ⟨"未在规定时间内按要求改正或者整顿后仍不合格的，", "原许可机关", .assigned, "核减相应的经营范围或者吊销道路运输经营许可"⟩
theorem rule_64d4165d6897_65 (e : Evidence) :
    review check_64d4165d6897_65 e = .confirmed ↔ verified check_64d4165d6897_65 e :=
  verified_iff check_64d4165d6897_65 e
example : tests check_64d4165d6897_65 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第六十六条（节选）　未在规定时间内按要求改正或者整顿不合格的，由原许可机关依法核减相应的经营范围或者吊销道路运输经营许可。
依法办理主体核对
-/
def check_64d4165d6897_66 : Rule := ⟨"未在规定时间内按要求改正或者整顿不合格的，", "原许可机关", .assigned, "核减相应的经营范围或者吊销道路运输经营许可"⟩
theorem rule_64d4165d6897_66 (e : Evidence) :
    review check_64d4165d6897_66 e = .confirmed ↔ verified check_64d4165d6897_66 e :=
  verified_iff check_64d4165d6897_66 e
example : tests check_64d4165d6897_66 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二十五条（节选）　执收单位漏征、少征的非税收入，由执收单位依法向缴款义务人追征、补征。
依法办理主体核对
-/
def check_9285a0a8458d_25 : Rule := ⟨"执收单位漏征、少征的非税收入，", "执收单位", .assigned, "向缴款义务人追征、补征"⟩
theorem rule_9285a0a8458d_25 (e : Evidence) :
    review check_9285a0a8458d_25 e = .confirmed ↔ verified check_9285a0a8458d_25 e :=
  verified_iff check_9285a0a8458d_25 e
example : tests check_9285a0a8458d_25 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
