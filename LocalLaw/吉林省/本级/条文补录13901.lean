import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第五条（节选）　省林业和草原主管部门和通榆县人民政府对保护区的工作实行双重领导。
指定主体实际经办的核对
-/
def check_a52e78b2d8da_5 : Rule :=
  ⟨"省林业和草原主管部门和通榆县人民政府", "省林业和草原主管部门和通榆县人民政府", "对保护区的工作实行双重领导", .routine⟩
theorem rule_a52e78b2d8da_5 (e : Evidence) :
    completed check_a52e78b2d8da_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a52e78b2d8da_5.scope = .yes ∧
    e.identity check_a52e78b2d8da_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a52e78b2d8da_5.office check_a52e78b2d8da_5.task = .yes ∧
    e.recorded check_a52e78b2d8da_5.office check_a52e78b2d8da_5.task = .yes ∧ routeCheck check_a52e78b2d8da_5.route e = .yes :=
  completed_iff check_a52e78b2d8da_5 e
example : tests check_a52e78b2d8da_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第十七条（节选）　省人大常委会代表工作委员会对代表提出的建议、批评和意见，按照其内容和有关单位的职责，分别交省人民政府、省监察委员会、省高级人民法院、省人民检察院及其他有关机关、组织研究办理。
指定主体实际经办的核对
-/
def check_94d34cf9a1e6_17 : Rule :=
  ⟨"省人大常委会代表工作委员会", "省人大常委会代表工作委员会", "对代表提出的建议、批评和意见，按照其内容和有关单位的职责，分别交省人民政府、省监察委员会、省高级人民法院、省人民检察院及其他有关机关、组织研究办理", .routine⟩
theorem rule_94d34cf9a1e6_17 (e : Evidence) :
    completed check_94d34cf9a1e6_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_94d34cf9a1e6_17.scope = .yes ∧
    e.identity check_94d34cf9a1e6_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94d34cf9a1e6_17.office check_94d34cf9a1e6_17.task = .yes ∧
    e.recorded check_94d34cf9a1e6_17.office check_94d34cf9a1e6_17.task = .yes ∧ routeCheck check_94d34cf9a1e6_17.route e = .yes :=
  completed_iff check_94d34cf9a1e6_17 e
example : tests check_94d34cf9a1e6_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第四十条（节选）　讨论下级人民代表大会常务委员会提出的需要答复的有关事项，提出处理意见。
指定主体实际经办的核对
-/
def check_896b435b3e96_40 : Rule :=
  ⟨"讨论下级人民代表大会常务委员会", "讨论下级人民代表大会常务委员会", "提出的需要答复的有关事项，提出处理意见", .routine⟩
theorem rule_896b435b3e96_40 (e : Evidence) :
    completed check_896b435b3e96_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_896b435b3e96_40.scope = .yes ∧
    e.identity check_896b435b3e96_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_896b435b3e96_40.office check_896b435b3e96_40.task = .yes ∧
    e.recorded check_896b435b3e96_40.office check_896b435b3e96_40.task = .yes ∧ routeCheck check_896b435b3e96_40.route e = .yes :=
  completed_iff check_896b435b3e96_40 e
example : tests check_896b435b3e96_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十九条（节选）　任命省人大常委会代表资格审查委员会主任委员、副主任委员和委员，由主任会议在常委会组成人员中提名。
指定主体实际经办的核对
-/
def check_9dd387639822_19 : Rule :=
  ⟨"任命省人大常委会代表资格审查委员会主任委员、副主任委员和委员，由", "主任会议", "在常委会组成人员中提名", .routine⟩
theorem rule_9dd387639822_19 (e : Evidence) :
    completed check_9dd387639822_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_9dd387639822_19.scope = .yes ∧
    e.identity check_9dd387639822_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9dd387639822_19.office check_9dd387639822_19.task = .yes ∧
    e.recorded check_9dd387639822_19.office check_9dd387639822_19.task = .yes ∧ routeCheck check_9dd387639822_19.route e = .yes :=
  completed_iff check_9dd387639822_19 e
example : tests check_9dd387639822_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十条（节选）　省人大常委会对报请批准的自治条例和单行条例的审查和批准工作，一般应在四个月内完成。
指定主体实际经办的核对
-/
def check_43fe1e81f13c_10 : Rule :=
  ⟨"省人大常委会", "省人大常委会", "对报请批准的自治条例和单行条例的审查和批准工作，一般应在四个月内完成", .routine⟩
theorem rule_43fe1e81f13c_10 (e : Evidence) :
    completed check_43fe1e81f13c_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_43fe1e81f13c_10.scope = .yes ∧
    e.identity check_43fe1e81f13c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43fe1e81f13c_10.office check_43fe1e81f13c_10.task = .yes ∧
    e.recorded check_43fe1e81f13c_10.office check_43fe1e81f13c_10.task = .yes ∧ routeCheck check_43fe1e81f13c_10.route e = .yes :=
  completed_iff check_43fe1e81f13c_10 e
example : tests check_43fe1e81f13c_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第四条（节选）　省人民代表大会常务委员会审议议案、决定问题，实行民主集中制原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_f38deb8c9401_4 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "审议议案、决定问题，实行民主集中制原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_f38deb8c9401_4 (e : Evidence) :
    completed check_f38deb8c9401_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f38deb8c9401_4.scope = .yes ∧
    e.identity check_f38deb8c9401_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f38deb8c9401_4.office check_f38deb8c9401_4.task = .yes ∧
    e.recorded check_f38deb8c9401_4.office check_f38deb8c9401_4.task = .yes ∧ routeCheck check_f38deb8c9401_4.route e = .yes :=
  completed_iff check_f38deb8c9401_4 e
example : tests check_f38deb8c9401_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第四十九条（节选）　各级文化主管部门支持并指导相应公共文化设施管理单位开展公共文化服务理论研究，加强理论工作者的教育和培训。
指定主体实际经办的核对
-/
def check_46c110c3a547_49 : Rule :=
  ⟨"各级文化主管部门支持并指导相应公共文化设施管理单位", "各级文化主管部门支持并指导相应公共文化设施管理单位", "开展公共文化服务理论研究，加强理论工作者的教育和培训", .routine⟩
theorem rule_46c110c3a547_49 (e : Evidence) :
    completed check_46c110c3a547_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_46c110c3a547_49.scope = .yes ∧
    e.identity check_46c110c3a547_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_46c110c3a547_49.office check_46c110c3a547_49.task = .yes ∧
    e.recorded check_46c110c3a547_49.office check_46c110c3a547_49.task = .yes ∧ routeCheck check_46c110c3a547_49.route e = .yes :=
  completed_iff check_46c110c3a547_49 e
example : tests check_46c110c3a547_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第五条（节选）　司法行政部门依法对公证机构、公证员和公证协会进行监督、指导。
指定主体实际经办的核对
-/
def check_250f28f7f8c9_5 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "依法对公证机构、公证员和公证协会进行监督、指导", .routine⟩
theorem rule_250f28f7f8c9_5 (e : Evidence) :
    completed check_250f28f7f8c9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_250f28f7f8c9_5.scope = .yes ∧
    e.identity check_250f28f7f8c9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_250f28f7f8c9_5.office check_250f28f7f8c9_5.task = .yes ∧
    e.recorded check_250f28f7f8c9_5.office check_250f28f7f8c9_5.task = .yes ∧ routeCheck check_250f28f7f8c9_5.route e = .yes :=
  completed_iff check_250f28f7f8c9_5 e
example : tests check_250f28f7f8c9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第二十三条（节选）　品种认定具体办法，由省人民政府农业农村主管部门制定。
指定主体实际经办的核对
-/
def check_77ac511e913e_23 : Rule :=
  ⟨"品种认定具体办法，由", "省人民政府农业农村主管部门", "制定", .routine⟩
theorem rule_77ac511e913e_23 (e : Evidence) :
    completed check_77ac511e913e_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_77ac511e913e_23.scope = .yes ∧
    e.identity check_77ac511e913e_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_77ac511e913e_23.office check_77ac511e913e_23.task = .yes ∧
    e.recorded check_77ac511e913e_23.office check_77ac511e913e_23.task = .yes ∧ routeCheck check_77ac511e913e_23.route e = .yes :=
  completed_iff check_77ac511e913e_23 e
example : tests check_77ac511e913e_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第三条（节选）　劳动合同是劳动者与用人单位建立劳动关系、明确双方权利和义务的协议。
指定主体实际经办的核对
-/
def check_3d8c3a79e706_3 : Rule :=
  ⟨"劳动合同是劳动者与用人单位", "劳动合同是劳动者与用人单位", "建立劳动关系、明确双方权利和义务的协议", .routine⟩
theorem rule_3d8c3a79e706_3 (e : Evidence) :
    completed check_3d8c3a79e706_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_3d8c3a79e706_3.scope = .yes ∧
    e.identity check_3d8c3a79e706_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3d8c3a79e706_3.office check_3d8c3a79e706_3.task = .yes ∧
    e.recorded check_3d8c3a79e706_3.office check_3d8c3a79e706_3.task = .yes ∧ routeCheck check_3d8c3a79e706_3.route e = .yes :=
  completed_iff check_3d8c3a79e706_3 e
example : tests check_3d8c3a79e706_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十九条（节选）　省人民代表大会及其常务委员会根据区域协调发展的需要，会同有关省级人民代表大会及其常务委员会建立健全区域协同立法工作机制，协同制定地方性法规。
指定主体实际经办的核对
-/
def check_cd18224d19e5_79 : Rule :=
  ⟨"省人民代表大会及其常务委员会", "省人民代表大会及其常务委员会", "根据区域协调发展的需要，会同有关省级人民代表大会及其常务委员会建立健全区域协同立法工作机制，协同制定地方性法规", .routine⟩
theorem rule_cd18224d19e5_79 (e : Evidence) :
    completed check_cd18224d19e5_79 e = true ↔ e.sameMatter = true ∧ e.conditions check_cd18224d19e5_79.scope = .yes ∧
    e.identity check_cd18224d19e5_79.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cd18224d19e5_79.office check_cd18224d19e5_79.task = .yes ∧
    e.recorded check_cd18224d19e5_79.office check_cd18224d19e5_79.task = .yes ∧ routeCheck check_cd18224d19e5_79.route e = .yes :=
  completed_iff check_cd18224d19e5_79 e
example : tests check_cd18224d19e5_79 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第五条（节选）　省人民政府地方金融监督管理部门依照国家和本条例有关规定，负责对本省行政区域内地方金融组织及其活动的监督管理、金融风险防范与处置工作，并对地方金融的促进与发展进行综合指导。
指定主体实际经办的核对
-/
def check_3654ed5b08b4_5 : Rule :=
  ⟨"省人民政府地方金融监督管理部门", "省人民政府地方金融监督管理部门", "依照国家和本条例有关规定，负责对本省行政区域内地方金融组织及其活动的监督管理、金融风险防范与处置工作，并对地方金融的促进与发展进行综合指导", .routine⟩
theorem rule_3654ed5b08b4_5 (e : Evidence) :
    completed check_3654ed5b08b4_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3654ed5b08b4_5.scope = .yes ∧
    e.identity check_3654ed5b08b4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3654ed5b08b4_5.office check_3654ed5b08b4_5.task = .yes ∧
    e.recorded check_3654ed5b08b4_5.office check_3654ed5b08b4_5.task = .yes ∧ routeCheck check_3654ed5b08b4_5.route e = .yes :=
  completed_iff check_3654ed5b08b4_5 e
example : tests check_3654ed5b08b4_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第八条（节选）　房屋权利人依法登记的房屋权利受法律保护。
指定主体实际经办的核对
-/
def check_3c433f1e91c9_8 : Rule :=
  ⟨"房屋权利人", "房屋权利人", "依法登记的房屋权利受法律保护", .routine⟩
theorem rule_3c433f1e91c9_8 (e : Evidence) :
    completed check_3c433f1e91c9_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c433f1e91c9_8.scope = .yes ∧
    e.identity check_3c433f1e91c9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c433f1e91c9_8.office check_3c433f1e91c9_8.task = .yes ∧
    e.recorded check_3c433f1e91c9_8.office check_3c433f1e91c9_8.task = .yes ∧ routeCheck check_3c433f1e91c9_8.route e = .yes :=
  completed_iff check_3c433f1e91c9_8 e
example : tests check_3c433f1e91c9_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第六十五条（节选）　建立数据要素价格机制，有偿使用的公共数据由政府指导定价，企业数据与个人数据依法自主定价。
指定主体实际经办的核对
-/
def check_d64efb7df639_65 : Rule :=
  ⟨"建立数据要素价格机制，有偿使用的公共数据由", "政府", "指导定价，企业数据与个人数据依法自主定价", .routine⟩
theorem rule_d64efb7df639_65 (e : Evidence) :
    completed check_d64efb7df639_65 e = true ↔ e.sameMatter = true ∧ e.conditions check_d64efb7df639_65.scope = .yes ∧
    e.identity check_d64efb7df639_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d64efb7df639_65.office check_d64efb7df639_65.task = .yes ∧
    e.recorded check_d64efb7df639_65.office check_d64efb7df639_65.task = .yes ∧ routeCheck check_d64efb7df639_65.route e = .yes :=
  completed_iff check_d64efb7df639_65 e
example : tests check_d64efb7df639_65 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十五条（节选）　市、州人民政府对连续在乡（镇）农业技术推广机构从事农业技术推广工作二十年以上有突出贡献的农业技术推广人员颁发荣誉证书。
指定主体实际经办的核对
-/
def check_d713a09afa9a_25 : Rule :=
  ⟨"市、州人民政府", "市、州人民政府", "对连续在乡（镇）农业技术推广机构从事农业技术推广工作二十年以上有突出贡献的农业技术推广人员颁发荣誉证书", .routine⟩
theorem rule_d713a09afa9a_25 (e : Evidence) :
    completed check_d713a09afa9a_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_d713a09afa9a_25.scope = .yes ∧
    e.identity check_d713a09afa9a_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d713a09afa9a_25.office check_d713a09afa9a_25.task = .yes ∧
    e.recorded check_d713a09afa9a_25.office check_d713a09afa9a_25.task = .yes ∧ routeCheck check_d713a09afa9a_25.route e = .yes :=
  completed_iff check_d713a09afa9a_25 e
example : tests check_d713a09afa9a_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五条（节选）　常务委员会对本级人民政府、人民法院和人民检察院的工作实施监督，促进依法行政、公正司法。
指定主体实际经办的核对
-/
def check_8c311be551e7_5 : Rule :=
  ⟨"常务委员会", "常务委员会", "对本级人民政府、人民法院和人民检察院的工作实施监督，促进依法行政、公正司法", .routine⟩
theorem rule_8c311be551e7_5 (e : Evidence) :
    completed check_8c311be551e7_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8c311be551e7_5.scope = .yes ∧
    e.identity check_8c311be551e7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8c311be551e7_5.office check_8c311be551e7_5.task = .yes ∧
    e.recorded check_8c311be551e7_5.office check_8c311be551e7_5.task = .yes ∧ routeCheck check_8c311be551e7_5.route e = .yes :=
  completed_iff check_8c311be551e7_5 e
example : tests check_8c311be551e7_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第十二条（节选）　省人民政府设立少数民族发展资金等专项资金，扶助民族自治地方发展经济和社会事业，并随着经济发展和财政收入的增长逐步增加。
指定主体实际经办的核对
-/
def check_a412bed22c86_12 : Rule :=
  ⟨"省人民政府", "省人民政府", "设立少数民族发展资金等专项资金，扶助民族自治地方发展经济和社会事业，并随着经济发展和财政收入的增长逐步增加", .routine⟩
theorem rule_a412bed22c86_12 (e : Evidence) :
    completed check_a412bed22c86_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_a412bed22c86_12.scope = .yes ∧
    e.identity check_a412bed22c86_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a412bed22c86_12.office check_a412bed22c86_12.task = .yes ∧
    e.recorded check_a412bed22c86_12.office check_a412bed22c86_12.task = .yes ∧ routeCheck check_a412bed22c86_12.route e = .yes :=
  completed_iff check_a412bed22c86_12 e
example : tests check_a412bed22c86_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第十七条（节选）　民政部门负责指导督促婚姻登记、收养登记、儿童福利、未成年人救助保护等机构，开展家庭教育宣传、指导、服务活动。
指定主体实际经办的核对
-/
def check_2c2c9f7ed72f_17 : Rule :=
  ⟨"民政部门", "民政部门", "负责指导督促婚姻登记、收养登记、儿童福利、未成年人救助保护等机构，开展家庭教育宣传、指导、服务活动", .routine⟩
theorem rule_2c2c9f7ed72f_17 (e : Evidence) :
    completed check_2c2c9f7ed72f_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_2c2c9f7ed72f_17.scope = .yes ∧
    e.identity check_2c2c9f7ed72f_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2c2c9f7ed72f_17.office check_2c2c9f7ed72f_17.task = .yes ∧
    e.recorded check_2c2c9f7ed72f_17.office check_2c2c9f7ed72f_17.task = .yes ∧ routeCheck check_2c2c9f7ed72f_17.route e = .yes :=
  completed_iff check_2c2c9f7ed72f_17 e
example : tests check_2c2c9f7ed72f_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第三十一条（节选）　各企业事业单位对内部管理的有关规定和当地群众民主讨论制定的乡规民约，不属本例管理范围。
指定主体实际经办的核对
-/
def check_bc76a49b776c_31 : Rule :=
  ⟨"各企业事业单位", "各企业事业单位", "对内部管理的有关规定和当地群众民主讨论制定的乡规民约，不属本例管理范围", .routine⟩
theorem rule_bc76a49b776c_31 (e : Evidence) :
    completed check_bc76a49b776c_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc76a49b776c_31.scope = .yes ∧
    e.identity check_bc76a49b776c_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc76a49b776c_31.office check_bc76a49b776c_31.task = .yes ∧
    e.recorded check_bc76a49b776c_31.office check_bc76a49b776c_31.task = .yes ∧ routeCheck check_bc76a49b776c_31.route e = .yes :=
  completed_iff check_bc76a49b776c_31 e
example : tests check_bc76a49b776c_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第二十二条（节选）　地方标准实施中需要解释的，由发布该标准的标准化主管部门会同有关部门负责解释。
指定主体共同办理的核对
-/
def check_ba6f621dd53e_22 : Rule :=
  ⟨"地方标准实施中需要解释的，由", "发布该标准的标准化主管部门", "会同有关部门负责解释", .coordination⟩
theorem rule_ba6f621dd53e_22 (e : Evidence) :
    completed check_ba6f621dd53e_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_ba6f621dd53e_22.scope = .yes ∧
    e.identity check_ba6f621dd53e_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ba6f621dd53e_22.office check_ba6f621dd53e_22.task = .yes ∧
    e.recorded check_ba6f621dd53e_22.office check_ba6f621dd53e_22.task = .yes ∧ routeCheck check_ba6f621dd53e_22.route e = .yes :=
  completed_iff check_ba6f621dd53e_22 e
example : tests check_ba6f621dd53e_22 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十三条（节选）　各级人民政府在每年全国植树节和我省植树周期间，要广泛开展植树造林宣传教育，认真落实植树造林任务，适时组织和领导植树造林。
指定主体实际经办的核对
-/
def check_686679d1da66_33 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "在每年全国植树节和我省植树周期间，要广泛开展植树造林宣传教育，认真落实植树造林任务，适时组织和领导植树造林", .routine⟩
theorem rule_686679d1da66_33 (e : Evidence) :
    completed check_686679d1da66_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_686679d1da66_33.scope = .yes ∧
    e.identity check_686679d1da66_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_686679d1da66_33.office check_686679d1da66_33.task = .yes ∧
    e.recorded check_686679d1da66_33.office check_686679d1da66_33.task = .yes ∧ routeCheck check_686679d1da66_33.route e = .yes :=
  completed_iff check_686679d1da66_33 e
example : tests check_686679d1da66_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第五十一条（节选）　省人民政府水行政主管部门和项目所在地市、县级人民政府水行政主管部门负责对生产建设项目水土保持方案的编制、设计、监理、监测和评估等技术服务行为进行监督管理。
指定主体实际经办的核对
-/
def check_090c60e210c8_51 : Rule :=
  ⟨"省人民政府水行政主管部门和项目所在地市、县级人民政府水行政主管部门", "省人民政府水行政主管部门和项目所在地市、县级人民政府水行政主管部门", "负责对生产建设项目水土保持方案的编制、设计、监理、监测和评估等技术服务行为进行监督管理", .routine⟩
theorem rule_090c60e210c8_51 (e : Evidence) :
    completed check_090c60e210c8_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_090c60e210c8_51.scope = .yes ∧
    e.identity check_090c60e210c8_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_090c60e210c8_51.office check_090c60e210c8_51.task = .yes ∧
    e.recorded check_090c60e210c8_51.office check_090c60e210c8_51.task = .yes ∧ routeCheck check_090c60e210c8_51.route e = .yes :=
  completed_iff check_090c60e210c8_51 e
example : tests check_090c60e210c8_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第四十一条（节选）　省人民政府司法行政部门会同同级财政部门根据本省经济发展水平，参考办理各类法律援助事项的成本、基本劳务费用等因素核定法律援助事项办案补贴标准，并根据需要适时调整。
指定主体共同办理的核对
-/
def check_b04da6b8ebff_41 : Rule :=
  ⟨"省人民政府司法行政部门", "省人民政府司法行政部门", "会同同级财政部门根据本省经济发展水平，参考办理各类法律援助事项的成本、基本劳务费用等因素核定法律援助事项办案补贴标准，并根据需要适时调整", .coordination⟩
theorem rule_b04da6b8ebff_41 (e : Evidence) :
    completed check_b04da6b8ebff_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_b04da6b8ebff_41.scope = .yes ∧
    e.identity check_b04da6b8ebff_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b04da6b8ebff_41.office check_b04da6b8ebff_41.task = .yes ∧
    e.recorded check_b04da6b8ebff_41.office check_b04da6b8ebff_41.task = .yes ∧ routeCheck check_b04da6b8ebff_41.route e = .yes :=
  completed_iff check_b04da6b8ebff_41 e
example : tests check_b04da6b8ebff_41 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第三十九条（节选）　省人民政府管理机关事务的机构在同级发展改革部门的指导下，负责推进、指导、协调全省的公共机构节能工作。
指定主体实际经办的核对
-/
def check_208942c30fe6_39 : Rule :=
  ⟨"省人民政府", "省人民政府", "管理机关事务的机构在同级发展改革部门的指导下，负责推进、指导、协调全省的公共机构节能工作", .routine⟩
theorem rule_208942c30fe6_39 (e : Evidence) :
    completed check_208942c30fe6_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_208942c30fe6_39.scope = .yes ∧
    e.identity check_208942c30fe6_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_208942c30fe6_39.office check_208942c30fe6_39.task = .yes ∧
    e.recorded check_208942c30fe6_39.office check_208942c30fe6_39.task = .yes ∧ routeCheck check_208942c30fe6_39.route e = .yes :=
  completed_iff check_208942c30fe6_39 e
example : tests check_208942c30fe6_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二十五条（节选）　各级人民政府对本辖区的草原定期组织勘测调查，分等定级，核定载畜量，优化畜种结构，实行草畜平衡制度。
指定主体实际经办的核对
-/
def check_2aea0b61f66b_25 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对本辖区的草原定期组织勘测调查，分等定级，核定载畜量，优化畜种结构，实行草畜平衡制度", .routine⟩
theorem rule_2aea0b61f66b_25 (e : Evidence) :
    completed check_2aea0b61f66b_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_2aea0b61f66b_25.scope = .yes ∧
    e.identity check_2aea0b61f66b_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2aea0b61f66b_25.office check_2aea0b61f66b_25.task = .yes ∧
    e.recorded check_2aea0b61f66b_25.office check_2aea0b61f66b_25.task = .yes ∧ routeCheck check_2aea0b61f66b_25.route e = .yes :=
  completed_iff check_2aea0b61f66b_25 e
example : tests check_2aea0b61f66b_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十九条（节选）　符合革命烈士条件的，根据《革命烈士褒扬条例》的规定，由省人民政府批准为革命烈士。
指定主体实际经办的核对
-/
def check_3fee857051a3_19 : Rule :=
  ⟨"符合革命烈士条件的，根据《革命烈士褒扬条例》的规定，由", "省人民政府", "批准为革命烈士", .routine⟩
theorem rule_3fee857051a3_19 (e : Evidence) :
    completed check_3fee857051a3_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_3fee857051a3_19.scope = .yes ∧
    e.identity check_3fee857051a3_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3fee857051a3_19.office check_3fee857051a3_19.task = .yes ∧
    e.recorded check_3fee857051a3_19.office check_3fee857051a3_19.task = .yes ∧ routeCheck check_3fee857051a3_19.route e = .yes :=
  completed_iff check_3fee857051a3_19 e
example : tests check_3fee857051a3_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第六条（节选）　铁路监督管理机构依法履行铁路安全监督管理职责。
指定主体实际经办的核对
-/
def check_72b5d14dd88c_6 : Rule :=
  ⟨"铁路监督管理机构", "铁路监督管理机构", "依法履行铁路安全监督管理职责", .routine⟩
theorem rule_72b5d14dd88c_6 (e : Evidence) :
    completed check_72b5d14dd88c_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_72b5d14dd88c_6.scope = .yes ∧
    e.identity check_72b5d14dd88c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_72b5d14dd88c_6.office check_72b5d14dd88c_6.task = .yes ∧
    e.recorded check_72b5d14dd88c_6.office check_72b5d14dd88c_6.task = .yes ∧ routeCheck check_72b5d14dd88c_6.route e = .yes :=
  completed_iff check_72b5d14dd88c_6 e
example : tests check_72b5d14dd88c_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十条（节选）　各级防汛指挥机构应储备一定数量的防汛抢险物资，储备办法由各级防汛指挥机构办事机构会同同级有关部门制定。
指定主体共同办理的核对
-/
def check_b7f3355d82a7_20 : Rule :=
  ⟨"各级防汛指挥机构应储备一定数量的防汛抢险物资，储备办法由", "各级防汛指挥机构办事机构", "会同同级有关部门制定", .coordination⟩
theorem rule_b7f3355d82a7_20 (e : Evidence) :
    completed check_b7f3355d82a7_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7f3355d82a7_20.scope = .yes ∧
    e.identity check_b7f3355d82a7_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7f3355d82a7_20.office check_b7f3355d82a7_20.task = .yes ∧
    e.recorded check_b7f3355d82a7_20.office check_b7f3355d82a7_20.task = .yes ∧ routeCheck check_b7f3355d82a7_20.route e = .yes :=
  completed_iff check_b7f3355d82a7_20 e
example : tests check_b7f3355d82a7_20 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五十八条（节选）　本级人民政府审计部门在收到意见和建议的五日内，将研究处理情况向本级人民代表大会财政经济委员会、常务委员会有关工作机构反馈。
指定主体实际经办的核对
-/
def check_18f635aab24a_58 : Rule :=
  ⟨"本级人民政府审计部门", "本级人民政府审计部门", "在收到意见和建议的五日内，将研究处理情况向本级人民代表大会财政经济委员会、常务委员会有关工作机构反馈", .routine⟩
theorem rule_18f635aab24a_58 (e : Evidence) :
    completed check_18f635aab24a_58 e = true ↔ e.sameMatter = true ∧ e.conditions check_18f635aab24a_58.scope = .yes ∧
    e.identity check_18f635aab24a_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_18f635aab24a_58.office check_18f635aab24a_58.task = .yes ∧
    e.recorded check_18f635aab24a_58.office check_18f635aab24a_58.task = .yes ∧ routeCheck check_18f635aab24a_58.route e = .yes :=
  completed_iff check_18f635aab24a_58 e
example : tests check_18f635aab24a_58 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第六十条（节选）　被审计部门在本级人民代表大会常务委员会会议结束后的二十日内，将本部门审计整改情况报告向社会公开。
指定主体实际经办的核对
-/
def check_18f635aab24a_60 : Rule :=
  ⟨"被审计部门", "被审计部门", "在本级人民代表大会常务委员会会议结束后的二十日内，将本部门审计整改情况报告向社会公开", .routine⟩
theorem rule_18f635aab24a_60 (e : Evidence) :
    completed check_18f635aab24a_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_18f635aab24a_60.scope = .yes ∧
    e.identity check_18f635aab24a_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_18f635aab24a_60.office check_18f635aab24a_60.task = .yes ∧
    e.recorded check_18f635aab24a_60.office check_18f635aab24a_60.task = .yes ∧ routeCheck check_18f635aab24a_60.route e = .yes :=
  completed_iff check_18f635aab24a_60 e
example : tests check_18f635aab24a_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
