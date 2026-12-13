import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第二十二条（节选）　敦煌莫高窟保护管理机构应当按照国家有关规定，建立健全管理制度，
明列依据与办理记录核对
-/
def check_5c4892e7d977_22 : Rule :=
  ⟨"敦煌莫高窟保护管理机构", .duty, .rule, "按照国家有关规定", "建立健全管理制度"⟩
theorem rule_5c4892e7d977_22 (e : Evidence) :
    review check_5c4892e7d977_22 e = .matched ↔ confirmed check_5c4892e7d977_22 e :=
  matched_iff check_5c4892e7d977_22 e
example : tests check_5c4892e7d977_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第九条（节选）　甘肃专利奖的申请、推荐、授予、奖励等工作，按照有关规定执行。
明列依据与办理记录核对
-/
def check_a8fc664d59d5_9 : Rule :=
  ⟨"甘肃专利奖的申请、推荐、授予、奖励等工作，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_a8fc664d59d5_9 (e : Evidence) :
    review check_a8fc664d59d5_9 e = .matched ↔ confirmed check_a8fc664d59d5_9 e :=
  matched_iff check_a8fc664d59d5_9 e
example : tests check_a8fc664d59d5_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第九条（节选）　各级人民政府和县级以上人民政府有关部门对在义务教育实施工作中做出突出贡献的组织和个人，按照相关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_94d3dd12bdde_9 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门对在义务教育实施工作中做出突出贡献的组织和个人，", .record, .rule, "按照相关规定", "给予表彰、奖励"⟩
theorem rule_94d3dd12bdde_9 (e : Evidence) :
    review check_94d3dd12bdde_9 e = .matched ↔ confirmed check_94d3dd12bdde_9 e :=
  matched_iff check_94d3dd12bdde_9 e
example : tests check_94d3dd12bdde_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第六十五条（节选）　民办学校实施义务教育的，依照民办教育法律法规的规定执行；
明列依据与办理记录核对
-/
def check_94d3dd12bdde_65 : Rule :=
  ⟨"民办学校实施义务教育的，", .record, .rule, "依照民办教育法律法规的规定", "执行"⟩
theorem rule_94d3dd12bdde_65 (e : Evidence) :
    review check_94d3dd12bdde_65 e = .matched ↔ confirmed check_94d3dd12bdde_65 e :=
  matched_iff check_94d3dd12bdde_65 e
example : tests check_94d3dd12bdde_65 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十条（节选）　法规案的提出、审议和表决以及批准设区的市、自治州、嘉峪关市的地方性法规和自治州、自治县的自治条例、单行条例，依照《甘肃省地方立法条例》的规定执行。
明列依据与办理记录核对
-/
def check_98e040e8498d_30 : Rule :=
  ⟨"法规案的提出、审议和表决以及批准设区的市、自治州、嘉峪关市的地方性法规和自治州、自治县的自治条例、单行条例，", .record, .rule, "依照《甘肃省地方立法条例》的规定", "执行"⟩
theorem rule_98e040e8498d_30 (e : Evidence) :
    review check_98e040e8498d_30 e = .matched ↔ confirmed check_98e040e8498d_30 e :=
  matched_iff check_98e040e8498d_30 e
example : tests check_98e040e8498d_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十七条（节选）　列入会议议程的法规案的提出、审议，依照《甘肃省地方立法条例》的规定执行。
明列依据与办理记录核对
-/
def check_12b985e4e692_27 : Rule :=
  ⟨"列入会议议程的法规案的提出、审议，", .record, .rule, "依照《甘肃省地方立法条例》的规定", "执行"⟩
theorem rule_12b985e4e692_27 (e : Evidence) :
    review check_12b985e4e692_27 e = .matched ↔ confirmed check_12b985e4e692_27 e :=
  matched_iff check_12b985e4e692_27 e
example : tests check_12b985e4e692_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第三条（节选）　农村公路的范围界定以及专用公路的建设和管理等，依照法律法规和国家的相关规定执行。
明列依据与办理记录核对
-/
def check_85b302223cfa_3 : Rule :=
  ⟨"农村公路的范围界定以及专用公路的建设和管理等，", .record, .rule, "依照法律法规和国家的相关规定", "执行"⟩
theorem rule_85b302223cfa_3 (e : Evidence) :
    review check_85b302223cfa_3 e = .matched ↔ confirmed check_85b302223cfa_3 e :=
  matched_iff check_85b302223cfa_3 e
example : tests check_85b302223cfa_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第三十六条（节选）　农业机械事故责任的认定和调查处理，依照国务院《农业机械安全监督管理条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_34baffc9cf3a_36 : Rule :=
  ⟨"农业机械事故责任的认定和调查处理，", .record, .rule, "依照国务院《农业机械安全监督管理条例》的有关规定", "执行"⟩
theorem rule_34baffc9cf3a_36 (e : Evidence) :
    review check_34baffc9cf3a_36 e = .matched ↔ confirmed check_34baffc9cf3a_36 e :=
  matched_iff check_34baffc9cf3a_36 e
example : tests check_34baffc9cf3a_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第十五条（节选）　县级以上人民政府农业农村主管部门和乡村振兴行政部门按照各自职责，分别负责乡村人才培训计划的制定和组织实施。
明列依据与办理记录核对
-/
def check_5eb2087f7e16_15 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门和乡村振兴行政部门", .record, .division, "按照各自职责", "分别负责乡村人才培训计划的制定和组织实施"⟩
theorem rule_5eb2087f7e16_15 (e : Evidence) :
    review check_5eb2087f7e16_15 e = .matched ↔ confirmed check_5eb2087f7e16_15 e :=
  matched_iff check_5eb2087f7e16_15 e
example : tests check_5eb2087f7e16_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第二条（节选）　地方性法规、自治条例和单行条例的报送备案工作，依照有关法律和国家规定执行。
明列依据与办理记录核对
-/
def check_d8449a05defa_2 : Rule :=
  ⟨"地方性法规、自治条例和单行条例的报送备案工作，", .record, .rule, "依照有关法律和国家规定", "执行"⟩
theorem rule_d8449a05defa_2 (e : Evidence) :
    review check_d8449a05defa_2 e = .matched ↔ confirmed check_d8449a05defa_2 e :=
  matched_iff check_d8449a05defa_2 e
example : tests check_d8449a05defa_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第五条（节选）　县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下称相关专工委）按照职责分工，具体负责相关领域规范性文件的审查工作。
明列依据与办理记录核对
-/
def check_d8449a05defa_5 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下称相关专工委）", .record, .division, "按照职责分工", "具体负责相关领域规范性文件的审查工作"⟩
theorem rule_d8449a05defa_5 (e : Evidence) :
    review check_d8449a05defa_5 e = .matched ↔ confirmed check_d8449a05defa_5 e :=
  matched_iff check_d8449a05defa_5 e
example : tests check_d8449a05defa_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第六十三条（节选）　立法后评估可以根据需要，委托具备评估能力的高等院校、科研机构、立法研究咨询机构、中介组织和行业协会等机构或者单位进行。
明列依据与可选行为核对
-/
def check_32091514bb1a_63 : Rule :=
  ⟨"立法后评估", .option, .need, "根据需要", "委托具备评估能力的高等院校、科研机构、立法研究咨询机构、中介组织和行业协会等机构或者单位进行"⟩
theorem rule_32091514bb1a_63 (e : Evidence) :
    review check_32091514bb1a_63 e = .matched ↔ confirmed check_32091514bb1a_63 e :=
  matched_iff check_32091514bb1a_63 e
example : tests check_32091514bb1a_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第九十四条（节选）　本省与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，按照法律、行政法规和国家有关规定办理。
明列依据与办理记录核对
-/
def check_4bc68c1b298e_94 : Rule :=
  ⟨"本省与香港特别行政区、澳门特别行政区和台湾地区进行宗教交往，", .record, .rule, "按照法律、行政法规和国家有关规定", "办理"⟩
theorem rule_4bc68c1b298e_94 (e : Evidence) :
    review check_4bc68c1b298e_94 e = .matched ↔ confirmed check_4bc68c1b298e_94 e :=
  matched_iff check_4bc68c1b298e_94 e
example : tests check_4bc68c1b298e_94 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十一条（节选）　教育费附加按国务院有关规定执行。
明列依据与办理记录核对
-/
def check_8ea3a0226edc_31 : Rule :=
  ⟨"教育费附加", .record, .rule, "按国务院有关规定", "执行"⟩
theorem rule_8ea3a0226edc_31 (e : Evidence) :
    review check_8ea3a0226edc_31 e = .matched ↔ confirmed check_8ea3a0226edc_31 e :=
  matched_iff check_8ea3a0226edc_31 e
example : tests check_8ea3a0226edc_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十三条（节选）　分级管理的办法和职责范围，按省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_8ea3a0226edc_33 : Rule :=
  ⟨"分级管理的办法和职责范围，", .record, .rule, "按省人民政府有关规定", "执行"⟩
theorem rule_8ea3a0226edc_33 (e : Evidence) :
    review check_8ea3a0226edc_33 e = .matched ↔ confirmed check_8ea3a0226edc_33 e :=
  matched_iff check_8ea3a0226edc_33 e
example : tests check_8ea3a0226edc_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三十条（节选）　无固定工资收入的代表执行代表职务，根据有关规定给予适当补贴。
明列依据与办理记录核对
-/
def check_261e897a005c_30 : Rule :=
  ⟨"无固定工资收入的代表执行代表职务，", .record, .rule, "根据有关规定", "给予适当补贴"⟩
theorem rule_261e897a005c_30 (e : Evidence) :
    review check_261e897a005c_30 e = .matched ↔ confirmed check_261e897a005c_30 e :=
  matched_iff check_261e897a005c_30 e
example : tests check_261e897a005c_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第十二条（节选）　各级人民政府要按照属地管理原则和有关社会救助政策规定，对生活困难符合社会救助条件的归侨、侨眷，
明列依据与办理记录核对
-/
def check_0bada2df6129_12 : Rule :=
  ⟨"各级人民政府要", .record, .rule, "按照属地管理原则和有关社会救助政策规定", "对生活困难符合社会救助条件的归侨、侨眷"⟩
theorem rule_0bada2df6129_12 (e : Evidence) :
    review check_0bada2df6129_12 e = .matched ↔ confirmed check_0bada2df6129_12 e :=
  matched_iff check_0bada2df6129_12 e
example : tests check_0bada2df6129_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第十九条（节选）　归侨、归侨子女和华侨在省内的子女以及侨眷报考非义务教育的各级各类学校，按照国家和我省有关规定予以照顾。
明列依据与办理记录核对
-/
def check_0bada2df6129_19 : Rule :=
  ⟨"归侨、归侨子女和华侨在省内的子女以及侨眷报考非义务教育的各级各类学校，", .record, .rule, "按照国家和我省有关规定", "予以照顾"⟩
theorem rule_0bada2df6129_19 (e : Evidence) :
    review check_0bada2df6129_19 e = .matched ↔ confirmed check_0bada2df6129_19 e :=
  matched_iff check_0bada2df6129_19 e
example : tests check_0bada2df6129_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第四条（节选）　普通高等学校、成人高等学校和各类中等专业学校，按《教师法》的规定，对教师的聘任、考核、奖惩、培训等进行自主管理。
明列依据与办理记录核对
-/
def check_3ffcf0a7a46a_4 : Rule :=
  ⟨"普通高等学校、成人高等学校和各类中等专业学校，", .record, .rule, "按《教师法》的规定", "对教师的聘任、考核、奖惩、培训等进行自主管理"⟩
theorem rule_3ffcf0a7a46a_4 (e : Evidence) :
    review check_3ffcf0a7a46a_4 e = .matched ↔ confirmed check_3ffcf0a7a46a_4 e :=
  matched_iff check_3ffcf0a7a46a_4 e
example : tests check_3ffcf0a7a46a_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第十八条（节选）　按照国家规定实行天然林全面保护制度，
明列依据与办理记录核对
-/
def check_f705b04fed9c_18 : Rule :=
  ⟨"", .record, .rule, "按照国家规定", "实行天然林全面保护制度"⟩
theorem rule_f705b04fed9c_18 (e : Evidence) :
    review check_f705b04fed9c_18 e = .matched ↔ confirmed check_f705b04fed9c_18 e :=
  matched_iff check_f705b04fed9c_18 e
example : tests check_f705b04fed9c_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十条（节选）　托儿所、幼儿园的卫生保健工作，按照卫生、教育行政部门的规定执行。
明列依据与办理记录核对
-/
def check_27584b7c4922_20 : Rule :=
  ⟨"托儿所、幼儿园的卫生保健工作，", .record, .rule, "按照卫生、教育行政部门的规定", "执行"⟩
theorem rule_27584b7c4922_20 (e : Evidence) :
    review check_27584b7c4922_20 e = .matched ↔ confirmed check_27584b7c4922_20 e :=
  matched_iff check_27584b7c4922_20 e
example : tests check_27584b7c4922_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三十七条（节选）　本规定颁布实施后，省人民政府有关部门要按照职责分工制定具体办法并报省人民政府。
明列依据与办理记录核对
-/
def check_7db03e26753f_37 : Rule :=
  ⟨"本规定颁布实施后，省人民政府有关部门要", .record, .division, "按照职责分工", "制定具体办法并报省人民政府"⟩
theorem rule_7db03e26753f_37 (e : Evidence) :
    review check_7db03e26753f_37 e = .matched ↔ confirmed check_7db03e26753f_37 e :=
  matched_iff check_7db03e26753f_37 e
example : tests check_7db03e26753f_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第十条（节选）　有关建设工程勘察、设计的发包与承包，依照国家法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_87475d177329_10 : Rule :=
  ⟨"有关建设工程勘察、设计的发包与承包，", .record, .rule, "依照国家法律、法规的规定", "执行"⟩
theorem rule_87475d177329_10 (e : Evidence) :
    review check_87475d177329_10 e = .matched ↔ confirmed check_87475d177329_10 e :=
  matched_iff check_87475d177329_10 e
example : tests check_87475d177329_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十一条（节选）　政府投资项目的工程初步设计审查管理，按照法律法规和国家、省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_87475d177329_21 : Rule :=
  ⟨"政府投资项目的工程初步设计审查管理，", .record, .rule, "按照法律法规和国家、省人民政府有关规定", "执行"⟩
theorem rule_87475d177329_21 (e : Evidence) :
    review check_87475d177329_21 e = .matched ↔ confirmed check_87475d177329_21 e :=
  matched_iff check_87475d177329_21 e
example : tests check_87475d177329_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第七条（节选）　建设工程计价依据包括建设工程造价标准规范、计价规则、计价定额、指标指数、市场价格信息等内容。
明列依据与办理记录核对
-/
def check_e2086a87a87f_7 : Rule :=
  ⟨"建设工程计价", .record, .standard, "依据包括建设工程造价标准", "规范、计价规则、计价定额、指标指数、市场价格信息等内容"⟩
theorem rule_e2086a87a87f_7 (e : Evidence) :
    review check_e2086a87a87f_7 e = .matched ↔ confirmed check_e2086a87a87f_7 e :=
  matched_iff check_e2086a87a87f_7 e
example : tests check_e2086a87a87f_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第五条（节选）　商务、科技、工信等部门按照职责分工，分类做好经济技术开发区、高新技术产业开发区、化工园区等开发区的指导、协调、管理和服务工作。
明列依据与办理记录核对
-/
def check_a2f21c192f35_5 : Rule :=
  ⟨"商务、科技、工信等部门", .record, .division, "按照职责分工", "分类做好经济技术开发区、高新技术产业开发区、化工园区等开发区的指导、协调、管理和服务工作"⟩
theorem rule_a2f21c192f35_5 (e : Evidence) :
    review check_a2f21c192f35_5 e = .matched ↔ confirmed check_a2f21c192f35_5 e :=
  matched_iff check_a2f21c192f35_5 e
example : tests check_a2f21c192f35_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第八条（节选）　县级以上人民政府文物行政部门根据保护需要，组织编制本行政区域内不可移动文物的保护规划，
实际情况和需要核对
-/
def check_a7cee6142817_8 : Rule :=
  ⟨"县级以上人民政府文物行政部门", .record, .need, "根据保护需要", "组织编制本行政区域内不可移动文物的保护规划"⟩
theorem rule_a7cee6142817_8 (e : Evidence) :
    review check_a7cee6142817_8 e = .matched ↔ confirmed check_a7cee6142817_8 e :=
  matched_iff check_a7cee6142817_8 e
example : tests check_a7cee6142817_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第十五条（节选）　制定公共客运规划、安排公共客运线路，应当根据旅游业发展的需要，建立旅游客运公共交通枢纽或者旅游集散地，
实际情况和需要核对
-/
def check_00a1e21648f1_15 : Rule :=
  ⟨"制定公共客运规划、安排公共客运线路，", .duty, .need, "根据旅游业发展的需要", "建立旅游客运公共交通枢纽或者旅游集散地"⟩
theorem rule_00a1e21648f1_15 (e : Evidence) :
    review check_00a1e21648f1_15 e = .matched ↔ confirmed check_00a1e21648f1_15 e :=
  matched_iff check_00a1e21648f1_15 e
example : tests check_00a1e21648f1_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第二十八条（节选）　旅游企业依照法律、法规和国家有关规定享受相关税收优惠，
明列依据与办理记录核对
-/
def check_00a1e21648f1_28 : Rule :=
  ⟨"旅游企业", .record, .rule, "依照法律、法规和国家有关规定", "享受相关税收优惠"⟩
theorem rule_00a1e21648f1_28 (e : Evidence) :
    review check_00a1e21648f1_28 e = .matched ↔ confirmed check_00a1e21648f1_28 e :=
  matched_iff check_00a1e21648f1_28 e
example : tests check_00a1e21648f1_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十二条（节选）　植物新品种保护按照国家相关法律法规规定执行。
明列依据与办理记录核对
-/
def check_72699bfb0296_12 : Rule :=
  ⟨"植物新品种保护", .record, .rule, "按照国家相关法律法规规定", "执行"⟩
theorem rule_72699bfb0296_12 (e : Evidence) :
    review check_72699bfb0296_12 e = .matched ↔ confirmed check_72699bfb0296_12 e :=
  matched_iff check_72699bfb0296_12 e
example : tests check_72699bfb0296_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十五条（节选）　省林业主管部门可以根据需要建立林木种质资源库、林木种质资源保护区或者林木种质资源保护地，
明列依据与可选行为核对
-/
def check_72699bfb0296_25 : Rule :=
  ⟨"省林业主管部门", .option, .need, "根据需要", "建立林木种质资源库、林木种质资源保护区或者林木种质资源保护地"⟩
theorem rule_72699bfb0296_25 (e : Evidence) :
    review check_72699bfb0296_25 e = .matched ↔ confirmed check_72699bfb0296_25 e :=
  matched_iff check_72699bfb0296_25 e
example : tests check_72699bfb0296_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第二十条（节选）　依法没收的假冒伪劣商品和生产工具、设备、原材料、半成品，依照有关规定处理，
明列依据与办理记录核对
-/
def check_bcf33b333e4e_20 : Rule :=
  ⟨"依法没收的假冒伪劣商品和生产工具、设备、原材料、半成品，", .record, .rule, "依照有关规定", "处理"⟩
theorem rule_bcf33b333e4e_20 (e : Evidence) :
    review check_bcf33b333e4e_20 e = .matched ↔ confirmed check_bcf33b333e4e_20 e :=
  matched_iff check_bcf33b333e4e_20 e
example : tests check_bcf33b333e4e_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第十二条（节选）　其他水利工程设施根据县级以上人民政府的要求承担公益性任务所发生的费用，
明列依据与办理记录核对
-/
def check_a3309b8c371f_12 : Rule :=
  ⟨"其他水利工程设施", .record, .requirement, "根据县级以上人民政府的要求", "承担公益性任务所发生的费用"⟩
theorem rule_a3309b8c371f_12 (e : Evidence) :
    review check_a3309b8c371f_12 e = .matched ↔ confirmed check_a3309b8c371f_12 e :=
  matched_iff check_a3309b8c371f_12 e
example : tests check_a3309b8c371f_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第五条（节选）　河湖长制责任单位按照职责分工，协同推进河道管理保护工作。
明列依据与办理记录核对
-/
def check_e2029201b2bb_5 : Rule :=
  ⟨"河湖长制责任单位", .record, .division, "按照职责分工", "协同推进河道管理保护工作"⟩
theorem rule_e2029201b2bb_5 (e : Evidence) :
    review check_e2029201b2bb_5 e = .matched ↔ confirmed check_e2029201b2bb_5 e :=
  matched_iff check_e2029201b2bb_5 e
example : tests check_e2029201b2bb_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第六条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_a6b504e9dcdb_6 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_a6b504e9dcdb_6 (e : Evidence) :
    review check_a6b504e9dcdb_6 e = .matched ↔ confirmed check_a6b504e9dcdb_6 e :=
  matched_iff check_a6b504e9dcdb_6 e
example : tests check_a6b504e9dcdb_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十四条（节选）　新设、改设、扩大入河排污口的，依照《中华人民共和国生态环境法典》的有关规定执行。
明列依据与办理记录核对
-/
def check_ae6cbba6408a_34 : Rule :=
  ⟨"新设、改设、扩大入河排污口的，", .record, .rule, "依照《中华人民共和国生态环境法典》的有关规定", "执行"⟩
theorem rule_ae6cbba6408a_34 (e : Evidence) :
    review check_ae6cbba6408a_34 e = .matched ↔ confirmed check_ae6cbba6408a_34 e :=
  matched_iff check_ae6cbba6408a_34 e
example : tests check_ae6cbba6408a_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三十九条（节选）　农村家庭申请住房救助的，按照县级以上人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_341d47226214_39 : Rule :=
  ⟨"农村家庭申请住房救助的，", .record, .rule, "按照县级以上人民政府有关规定", "执行"⟩
theorem rule_341d47226214_39 (e : Evidence) :
    review check_341d47226214_39 e = .matched ↔ confirmed check_341d47226214_39 e :=
  matched_iff check_341d47226214_39 e
example : tests check_341d47226214_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第二十一条（节选）　县级以上人民政府根据当地经济、科学技术和社会发展需要，将科技馆、青少年科技活动中心等科普设施，
实际情况和需要核对
-/
def check_084502eb7457_21 : Rule :=
  ⟨"县级以上人民政府", .record, .need, "根据当地经济、科学技术和社会发展需要", "将科技馆、青少年科技活动中心等科普设施"⟩
theorem rule_084502eb7457_21 (e : Evidence) :
    review check_084502eb7457_21 e = .matched ↔ confirmed check_084502eb7457_21 e :=
  matched_iff check_084502eb7457_21 e
example : tests check_084502eb7457_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第二十二条（节选）　科协及有关部门对在科协和科普工作中作出突出贡献的科学技术团体、科普工作者、科协工作者，按规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_084502eb7457_22 : Rule :=
  ⟨"科协及有关部门对在科协和科普工作中作出突出贡献的科学技术团体、科普工作者、科协工作者，", .record, .rule, "按规定", "给予表彰和奖励"⟩
theorem rule_084502eb7457_22 (e : Evidence) :
    review check_084502eb7457_22 e = .matched ↔ confirmed check_084502eb7457_22 e :=
  matched_iff check_084502eb7457_22 e
example : tests check_084502eb7457_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十四条（节选）　行政执法证件的具体管理工作按照省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_36cd3de60d74_14 : Rule :=
  ⟨"行政执法证件的具体管理工作", .record, .rule, "按照省人民政府有关规定", "执行"⟩
theorem rule_36cd3de60d74_14 (e : Evidence) :
    review check_36cd3de60d74_14 e = .matched ↔ confirmed check_36cd3de60d74_14 e :=
  matched_iff check_36cd3de60d74_14 e
example : tests check_36cd3de60d74_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第四条（节选）　进出口商品和出版古籍、文学书籍等需要使用非法定计量单位的，依照法律、行政法规和国家有关规定执行。
明列依据与办理记录核对
-/
def check_93924bd2c634_4 : Rule :=
  ⟨"进出口商品和出版古籍、文学书籍等需要使用非法定计量单位的，", .record, .rule, "依照法律、行政法规和国家有关规定", "执行"⟩
theorem rule_93924bd2c634_4 (e : Evidence) :
    review check_93924bd2c634_4 e = .matched ↔ confirmed check_93924bd2c634_4 e :=
  matched_iff check_93924bd2c634_4 e
example : tests check_93924bd2c634_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十八条（节选）　校车安全管理依据国务院《校车安全管理条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_00d78b626194_28 : Rule :=
  ⟨"校车安全管理", .record, .rule, "依据国务院《校车安全管理条例》的有关规定", "执行"⟩
theorem rule_00d78b626194_28 (e : Evidence) :
    review check_00d78b626194_28 e = .matched ↔ confirmed check_00d78b626194_28 e :=
  matched_iff check_00d78b626194_28 e
example : tests check_00d78b626194_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第十六条（节选）　风景名胜区规划的编制和审批程序，依照国务院《风景名胜区条例》的规定执行。
明列依据与办理记录核对
-/
def check_32153ea0e1b6_16 : Rule :=
  ⟨"风景名胜区规划的编制和审批程序，", .record, .rule, "依照国务院《风景名胜区条例》的规定", "执行"⟩
theorem rule_32153ea0e1b6_16 (e : Evidence) :
    review check_32153ea0e1b6_16 e = .matched ↔ confirmed check_32153ea0e1b6_16 e :=
  matched_iff check_32153ea0e1b6_16 e
example : tests check_32153ea0e1b6_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第三十七条（节选）　因食品小作坊、小经营店、小摊点引发的食品安全事故，按照《中华人民共和国食品安全法》食品安全事故处置相关规定处理。
明列依据与办理记录核对
-/
def check_7331dedaea1a_37 : Rule :=
  ⟨"因食品小作坊、小经营店、小摊点引发的食品安全事故，", .record, .rule, "按照《中华人民共和国食品安全法》食品安全事故处置相关规定", "处理"⟩
theorem rule_7331dedaea1a_37 (e : Evidence) :
    review check_7331dedaea1a_37 e = .matched ↔ confirmed check_7331dedaea1a_37 e :=
  matched_iff check_7331dedaea1a_37 e
example : tests check_7331dedaea1a_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第七条（节选）　黄河流域县级以上人民政府及其有关部门按照职责分工，健全完善生态环境风险报告和预警机制。
明列依据与办理记录核对
-/
def check_480693c61ae8_7 : Rule :=
  ⟨"黄河流域县级以上人民政府及其有关部门", .record, .division, "按照职责分工", "健全完善生态环境风险报告和预警机制"⟩
theorem rule_480693c61ae8_7 (e : Evidence) :
    review check_480693c61ae8_7 e = .matched ↔ confirmed check_480693c61ae8_7 e :=
  matched_iff check_480693c61ae8_7 e
example : tests check_480693c61ae8_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第三十一条（节选）　依据国家有关法律、法规的规定，保护区划定的外围保护地带，
明列依据与办理记录核对
-/
def check_1e1f4e18ed9e_31 : Rule :=
  ⟨"", .record, .rule, "依据国家有关法律、法规的规定", "保护区划定的外围保护地带"⟩
theorem rule_1e1f4e18ed9e_31 (e : Evidence) :
    review check_1e1f4e18ed9e_31 e = .matched ↔ confirmed check_1e1f4e18ed9e_31 e :=
  matched_iff check_1e1f4e18ed9e_31 e
example : tests check_1e1f4e18ed9e_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
