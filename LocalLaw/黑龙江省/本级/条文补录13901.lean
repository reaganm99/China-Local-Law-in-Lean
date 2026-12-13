import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第五条（节选）　省、市(行署)人民政府专利管理部门设立专门机构或者配备专职人员处理专利侵权纠纷、调解专利纠纷、查处假冒他人专利和冒充专利行为。
指定主体实际经办的核对
-/
def check_5798946539f6_5 : Rule :=
  ⟨"省、市(行署)人民政府专利管理部门", "省、市(行署)人民政府专利管理部门", "设立专门机构或者配备专职人员处理专利侵权纠纷、调解专利纠纷、查处假冒他人专利和冒充专利行为", .routine⟩
theorem rule_5798946539f6_5 (e : Evidence) :
    completed check_5798946539f6_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5798946539f6_5.scope = .yes ∧
    e.identity check_5798946539f6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5798946539f6_5.office check_5798946539f6_5.task = .yes ∧
    e.recorded check_5798946539f6_5.office check_5798946539f6_5.task = .yes ∧ routeCheck check_5798946539f6_5.route e = .yes :=
  completed_iff check_5798946539f6_5 e
example : tests check_5798946539f6_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十九条（节选）　组织实施常务委员会开展的与本专门委员会有关的执法检查以及代表视察等项工作。
指定主体实际经办的核对
-/
def check_0637f9d1bc83_19 : Rule :=
  ⟨"组织", "组织", "实施常务委员会开展的与本专门委员会有关的执法检查以及代表视察等项工作", .routine⟩
theorem rule_0637f9d1bc83_19 (e : Evidence) :
    completed check_0637f9d1bc83_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_0637f9d1bc83_19.scope = .yes ∧
    e.identity check_0637f9d1bc83_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0637f9d1bc83_19.office check_0637f9d1bc83_19.task = .yes ∧
    e.recorded check_0637f9d1bc83_19.office check_0637f9d1bc83_19.task = .yes ∧ routeCheck check_0637f9d1bc83_19.route e = .yes :=
  completed_iff check_0637f9d1bc83_19 e
example : tests check_0637f9d1bc83_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第四条（节选）　省人大常委会对设区的市、县（市、区）人大常委会人事任免工作进行监督指导。
指定主体实际经办的核对
-/
def check_95416d903dba_4 : Rule :=
  ⟨"省人大常委会", "省人大常委会", "对设区的市、县（市、区）人大常委会人事任免工作进行监督指导", .routine⟩
theorem rule_95416d903dba_4 (e : Evidence) :
    completed check_95416d903dba_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_95416d903dba_4.scope = .yes ∧
    e.identity check_95416d903dba_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_95416d903dba_4.office check_95416d903dba_4.task = .yes ∧
    e.recorded check_95416d903dba_4.office check_95416d903dba_4.task = .yes ∧ routeCheck check_95416d903dba_4.route e = .yes :=
  completed_iff check_95416d903dba_4 e
example : tests check_95416d903dba_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_7e6495edd671_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_7e6495edd671_4 (e : Evidence) :
    completed check_7e6495edd671_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_7e6495edd671_4.scope = .yes ∧
    e.identity check_7e6495edd671_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7e6495edd671_4.office check_7e6495edd671_4.task = .yes ∧
    e.recorded check_7e6495edd671_4.office check_7e6495edd671_4.task = .yes ∧ routeCheck check_7e6495edd671_4.route e = .yes :=
  completed_iff check_7e6495edd671_4 e
example : tests check_7e6495edd671_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第十九条（节选）　代表团审议议案和有关报告，一般以代表小组会议进行审议，也可根据需要召开代表团全体会议进行审议。
指定主体实际经办的核对
-/
def check_812790524f39_19 : Rule :=
  ⟨"代表团", "代表团", "审议议案和有关报告，一般以代表小组会议进行审议，也可根据需要召开代表团全体会议进行审议", .routine⟩
theorem rule_812790524f39_19 (e : Evidence) :
    completed check_812790524f39_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_812790524f39_19.scope = .yes ∧
    e.identity check_812790524f39_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_812790524f39_19.office check_812790524f39_19.task = .yes ∧
    e.recorded check_812790524f39_19.office check_812790524f39_19.task = .yes ∧ routeCheck check_812790524f39_19.route e = .yes :=
  completed_iff check_812790524f39_19 e
example : tests check_812790524f39_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十三条（节选）　各级体育行政部门对在发展体育事业、开展体育科研中做出突出贡献的组织和个人，给予表彰和奖励。
指定主体实际经办的核对
-/
def check_bb38994544c2_33 : Rule :=
  ⟨"各级体育行政部门", "各级体育行政部门", "对在发展体育事业、开展体育科研中做出突出贡献的组织和个人，给予表彰和奖励", .routine⟩
theorem rule_bb38994544c2_33 (e : Evidence) :
    completed check_bb38994544c2_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_bb38994544c2_33.scope = .yes ∧
    e.identity check_bb38994544c2_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bb38994544c2_33.office check_bb38994544c2_33.task = .yes ∧
    e.recorded check_bb38994544c2_33.office check_bb38994544c2_33.task = .yes ∧ routeCheck check_bb38994544c2_33.route e = .yes :=
  completed_iff check_bb38994544c2_33 e
example : tests check_bb38994544c2_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第十六条（节选）　以间接方式履行植树义务的具体折算办法由省人民政府绿化委员会办公室制定。
指定主体实际经办的核对
-/
def check_b4b01a578af5_16 : Rule :=
  ⟨"以间接方式履行植树义务的具体折算办法由", "省人民政府绿化委员会办公室", "制定", .routine⟩
theorem rule_b4b01a578af5_16 (e : Evidence) :
    completed check_b4b01a578af5_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_b4b01a578af5_16.scope = .yes ∧
    e.identity check_b4b01a578af5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b4b01a578af5_16.office check_b4b01a578af5_16.task = .yes ∧
    e.recorded check_b4b01a578af5_16.office check_b4b01a578af5_16.task = .yes ∧ routeCheck check_b4b01a578af5_16.route e = .yes :=
  completed_iff check_b4b01a578af5_16 e
example : tests check_b4b01a578af5_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第五条（节选）　本条例由各级价格主管部门负责组织实施。
指定主体实际经办的核对
-/
def check_5381e953ac77_5 : Rule :=
  ⟨"本条例由", "各级价格主管部门", "负责组织实施", .routine⟩
theorem rule_5381e953ac77_5 (e : Evidence) :
    completed check_5381e953ac77_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5381e953ac77_5.scope = .yes ∧
    e.identity check_5381e953ac77_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5381e953ac77_5.office check_5381e953ac77_5.task = .yes ∧
    e.recorded check_5381e953ac77_5.office check_5381e953ac77_5.task = .yes ∧ routeCheck check_5381e953ac77_5.route e = .yes :=
  completed_iff check_5381e953ac77_5 e
example : tests check_5381e953ac77_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第五十三条（节选）　对无营业执照、许可证或者已被依法吊销营业执照、许可证，有劳动用工行为的，由人力资源和社会保障行政部门依照本条例有关规定实施劳动保障监察，并及时通报有关部门予以查处。
指定主体实际经办的核对
-/
def check_87247e0a3ac6_53 : Rule :=
  ⟨"对无营业执照、许可证或者已被依法吊销营业执照、许可证，有劳动用工行为的，由", "人力资源和社会保障行政部门", "依照本条例有关规定实施劳动保障监察，并及时通报有关部门予以查处", .routine⟩
theorem rule_87247e0a3ac6_53 (e : Evidence) :
    completed check_87247e0a3ac6_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_87247e0a3ac6_53.scope = .yes ∧
    e.identity check_87247e0a3ac6_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_87247e0a3ac6_53.office check_87247e0a3ac6_53.task = .yes ∧
    e.recorded check_87247e0a3ac6_53.office check_87247e0a3ac6_53.task = .yes ∧ routeCheck check_87247e0a3ac6_53.route e = .yes :=
  completed_iff check_87247e0a3ac6_53 e
example : tests check_87247e0a3ac6_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十一条（节选）　县、乡两级人民代表大会代表的名额，由本级选举委员会根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
指定主体实际经办的核对
-/
def check_187968d4aeae_21 : Rule :=
  ⟨"县、乡两级人民代表大会代表的名额，由", "本级选举委员会", "根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配", .routine⟩
theorem rule_187968d4aeae_21 (e : Evidence) :
    completed check_187968d4aeae_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_187968d4aeae_21.scope = .yes ∧
    e.identity check_187968d4aeae_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_187968d4aeae_21.office check_187968d4aeae_21.task = .yes ∧
    e.recorded check_187968d4aeae_21.office check_187968d4aeae_21.task = .yes ∧ routeCheck check_187968d4aeae_21.route e = .yes :=
  completed_iff check_187968d4aeae_21 e
example : tests check_187968d4aeae_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第二十二条（节选）　供电企业依法行使用电检查权，并接受电力行政管理部门的监督。
指定主体实际经办的核对
-/
def check_ad98c66443ab_22 : Rule :=
  ⟨"供电企业", "供电企业", "依法行使用电检查权，并接受电力行政管理部门的监督", .routine⟩
theorem rule_ad98c66443ab_22 (e : Evidence) :
    completed check_ad98c66443ab_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad98c66443ab_22.scope = .yes ∧
    e.identity check_ad98c66443ab_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad98c66443ab_22.office check_ad98c66443ab_22.task = .yes ∧
    e.recorded check_ad98c66443ab_22.office check_ad98c66443ab_22.task = .yes ∧ routeCheck check_ad98c66443ab_22.route e = .yes :=
  completed_iff check_ad98c66443ab_22 e
example : tests check_ad98c66443ab_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第三十七条（节选）　司法行政部门、价格主管部门对司法鉴定机构执行司法鉴定收费规定情况予以监督管理。
指定主体实际经办的核对
-/
def check_a7757cac9279_37 : Rule :=
  ⟨"司法行政部门、价格主管部门", "司法行政部门、价格主管部门", "对司法鉴定机构执行司法鉴定收费规定情况予以监督管理", .routine⟩
theorem rule_a7757cac9279_37 (e : Evidence) :
    completed check_a7757cac9279_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_a7757cac9279_37.scope = .yes ∧
    e.identity check_a7757cac9279_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a7757cac9279_37.office check_a7757cac9279_37.task = .yes ∧
    e.recorded check_a7757cac9279_37.office check_a7757cac9279_37.task = .yes ∧ routeCheck check_a7757cac9279_37.route e = .yes :=
  completed_iff check_a7757cac9279_37 e
example : tests check_a7757cac9279_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第十三条（节选）　上级人民政府对下级人民政府耕地保护责任目标落实情况进行考核。
指定主体实际经办的核对
-/
def check_c35184502caf_13 : Rule :=
  ⟨"上级人民政府", "上级人民政府", "对下级人民政府耕地保护责任目标落实情况进行考核", .routine⟩
theorem rule_c35184502caf_13 (e : Evidence) :
    completed check_c35184502caf_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_c35184502caf_13.scope = .yes ∧
    e.identity check_c35184502caf_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c35184502caf_13.office check_c35184502caf_13.task = .yes ∧
    e.recorded check_c35184502caf_13.office check_c35184502caf_13.task = .yes ∧ routeCheck check_c35184502caf_13.route e = .yes :=
  completed_iff check_c35184502caf_13 e
example : tests check_c35184502caf_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第三条（节选）　城市清除冰雪实行政府领导、部门管理、分区负责、全民参与的原则。
指定主体实际经办的核对
-/
def check_b7c3712e1ee0_3 : Rule :=
  ⟨"城市清除冰雪实行政府", "城市清除冰雪实行政府", "领导、部门管理、分区负责、全民参与的原则", .routine⟩
theorem rule_b7c3712e1ee0_3 (e : Evidence) :
    completed check_b7c3712e1ee0_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7c3712e1ee0_3.scope = .yes ∧
    e.identity check_b7c3712e1ee0_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7c3712e1ee0_3.office check_b7c3712e1ee0_3.task = .yes ∧
    e.recorded check_b7c3712e1ee0_3.office check_b7c3712e1ee0_3.task = .yes ∧ routeCheck check_b7c3712e1ee0_3.route e = .yes :=
  completed_iff check_b7c3712e1ee0_3 e
example : tests check_b7c3712e1ee0_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第二十六条（节选）　房产主管部门根据有利生产、方便生活、自愿互利的原则，组织开展房屋互换活动产权单位和有关部门应予支持。
指定主体实际经办的核对
-/
def check_3cb78e362f64_26 : Rule :=
  ⟨"房产主管部门", "房产主管部门", "根据有利生产、方便生活、自愿互利的原则，组织开展房屋互换活动产权单位和有关部门应予支持", .routine⟩
theorem rule_3cb78e362f64_26 (e : Evidence) :
    completed check_3cb78e362f64_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_3cb78e362f64_26.scope = .yes ∧
    e.identity check_3cb78e362f64_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3cb78e362f64_26.office check_3cb78e362f64_26.task = .yes ∧
    e.recorded check_3cb78e362f64_26.office check_3cb78e362f64_26.task = .yes ∧ routeCheck check_3cb78e362f64_26.route e = .yes :=
  completed_iff check_3cb78e362f64_26 e
example : tests check_3cb78e362f64_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第二十四条（节选）　训练期间专业队员由所在单位给予与其他在岗人员同等待遇。
指定主体实际经办的核对
-/
def check_93bd5f27463b_24 : Rule :=
  ⟨"训练期间专业队员由", "所在单位", "给予与其他在岗人员同等待遇", .routine⟩
theorem rule_93bd5f27463b_24 (e : Evidence) :
    completed check_93bd5f27463b_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_93bd5f27463b_24.scope = .yes ∧
    e.identity check_93bd5f27463b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_93bd5f27463b_24.office check_93bd5f27463b_24.task = .yes ∧
    e.recorded check_93bd5f27463b_24.office check_93bd5f27463b_24.task = .yes ∧ routeCheck check_93bd5f27463b_24.route e = .yes :=
  completed_iff check_93bd5f27463b_24 e
example : tests check_93bd5f27463b_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五条（节选）　常务委员会在本行政区域内保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威。
指定主体实际经办的核对
-/
def check_4c1bc09cc0a7_5 : Rule :=
  ⟨"常务委员会", "常务委员会", "在本行政区域内保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威", .routine⟩
theorem rule_4c1bc09cc0a7_5 (e : Evidence) :
    completed check_4c1bc09cc0a7_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_4c1bc09cc0a7_5.scope = .yes ∧
    e.identity check_4c1bc09cc0a7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4c1bc09cc0a7_5.office check_4c1bc09cc0a7_5.task = .yes ∧
    e.recorded check_4c1bc09cc0a7_5.office check_4c1bc09cc0a7_5.task = .yes ∧ routeCheck check_4c1bc09cc0a7_5.route e = .yes :=
  completed_iff check_4c1bc09cc0a7_5 e
example : tests check_4c1bc09cc0a7_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第八条（节选）　常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_4c1bc09cc0a7_8 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_4c1bc09cc0a7_8 (e : Evidence) :
    completed check_4c1bc09cc0a7_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_4c1bc09cc0a7_8.scope = .yes ∧
    e.identity check_4c1bc09cc0a7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4c1bc09cc0a7_8.office check_4c1bc09cc0a7_8.task = .yes ∧
    e.recorded check_4c1bc09cc0a7_8.office check_4c1bc09cc0a7_8.task = .yes ∧ routeCheck check_4c1bc09cc0a7_8.route e = .yes :=
  completed_iff check_4c1bc09cc0a7_8 e
example : tests check_4c1bc09cc0a7_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第三十二条（节选）　各级人民政府民族工作部门对本办法的执行情况进行监督检查，每年将执行情况向同级人民政府报告，并提出意见和建议。
指定主体实际经办的核对
-/
def check_4304734b002e_32 : Rule :=
  ⟨"各级人民政府民族工作部门", "各级人民政府民族工作部门", "对本办法的执行情况进行监督检查，每年将执行情况向同级人民政府报告，并提出意见和建议", .routine⟩
theorem rule_4304734b002e_32 (e : Evidence) :
    completed check_4304734b002e_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_4304734b002e_32.scope = .yes ∧
    e.identity check_4304734b002e_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4304734b002e_32.office check_4304734b002e_32.task = .yes ∧
    e.recorded check_4304734b002e_32.office check_4304734b002e_32.task = .yes ∧ routeCheck check_4304734b002e_32.route e = .yes :=
  completed_iff check_4304734b002e_32 e
example : tests check_4304734b002e_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第四条（节选）　各级人民政府对本行政区内的防洪工作实行统一领导，全面负责。
指定主体实际经办的核对
-/
def check_d2e42380659c_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对本行政区内的防洪工作实行统一领导，全面负责", .routine⟩
theorem rule_d2e42380659c_4 (e : Evidence) :
    completed check_d2e42380659c_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2e42380659c_4.scope = .yes ∧
    e.identity check_d2e42380659c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2e42380659c_4.office check_d2e42380659c_4.task = .yes ∧
    e.recorded check_d2e42380659c_4.office check_d2e42380659c_4.task = .yes ∧ routeCheck check_d2e42380659c_4.route e = .yes :=
  completed_iff check_d2e42380659c_4 e
example : tests check_d2e42380659c_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十二条（节选）　水利工程管理单位在管好用好工程前提下，因地制宜地开展多种经营，逐步提高自给能力。
指定主体实际经办的核对
-/
def check_8db6c6f9919e_32 : Rule :=
  ⟨"水利工程管理单位", "水利工程管理单位", "在管好用好工程前提下，因地制宜地开展多种经营，逐步提高自给能力", .routine⟩
theorem rule_8db6c6f9919e_32 (e : Evidence) :
    completed check_8db6c6f9919e_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_8db6c6f9919e_32.scope = .yes ∧
    e.identity check_8db6c6f9919e_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8db6c6f9919e_32.office check_8db6c6f9919e_32.task = .yes ∧
    e.recorded check_8db6c6f9919e_32.office check_8db6c6f9919e_32.task = .yes ∧ routeCheck check_8db6c6f9919e_32.route e = .yes :=
  completed_iff check_8db6c6f9919e_32 e
example : tests check_8db6c6f9919e_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第五条（节选）　省、设区的市级人民政府生态环境主管部门对本行政区域内水污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_2c25f6946a96_5 : Rule :=
  ⟨"省、设区的市级人民政府生态环境主管部门", "省、设区的市级人民政府生态环境主管部门", "对本行政区域内水污染防治工作实施统一监督管理", .routine⟩
theorem rule_2c25f6946a96_5 (e : Evidence) :
    completed check_2c25f6946a96_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2c25f6946a96_5.scope = .yes ∧
    e.identity check_2c25f6946a96_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2c25f6946a96_5.office check_2c25f6946a96_5.task = .yes ∧
    e.recorded check_2c25f6946a96_5.office check_2c25f6946a96_5.task = .yes ∧ routeCheck check_2c25f6946a96_5.route e = .yes :=
  completed_iff check_2c25f6946a96_5 e
example : tests check_2c25f6946a96_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第二十二条（节选）　法律援助适用的经济困难标准由省人民政府根据本行政区域内国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要等因素确定，面向社会公布，并实行动态调整。
指定主体实际经办的核对
-/
def check_f3f7af0b30d0_22 : Rule :=
  ⟨"法律援助适用的经济困难标准由", "省人民政府", "根据本行政区域内国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要等因素确定，面向社会公布，并实行动态调整", .routine⟩
theorem rule_f3f7af0b30d0_22 (e : Evidence) :
    completed check_f3f7af0b30d0_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_f3f7af0b30d0_22.scope = .yes ∧
    e.identity check_f3f7af0b30d0_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f3f7af0b30d0_22.office check_f3f7af0b30d0_22.task = .yes ∧
    e.recorded check_f3f7af0b30d0_22.office check_f3f7af0b30d0_22.task = .yes ∧ routeCheck check_f3f7af0b30d0_22.route e = .yes :=
  completed_iff check_f3f7af0b30d0_22 e
example : tests check_f3f7af0b30d0_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第二十五条（节选）　省人民政府司法行政部门会同民政等有关部门和单位建立线上核查机制，为通过信息共享查询申请人的经济困难状况提供便利。
指定主体共同办理的核对
-/
def check_f3f7af0b30d0_25 : Rule :=
  ⟨"省人民政府司法行政部门", "省人民政府司法行政部门", "会同民政等有关部门和单位建立线上核查机制，为通过信息共享查询申请人的经济困难状况提供便利", .coordination⟩
theorem rule_f3f7af0b30d0_25 (e : Evidence) :
    completed check_f3f7af0b30d0_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_f3f7af0b30d0_25.scope = .yes ∧
    e.identity check_f3f7af0b30d0_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f3f7af0b30d0_25.office check_f3f7af0b30d0_25.task = .yes ∧
    e.recorded check_f3f7af0b30d0_25.office check_f3f7af0b30d0_25.task = .yes ∧ routeCheck check_f3f7af0b30d0_25.route e = .yes :=
  completed_iff check_f3f7af0b30d0_25 e
example : tests check_f3f7af0b30d0_25 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第十三条（节选）　县级自然资源行政主管部门会同同级农业农村行政主管部门，根据当地国土空间规划，按照国家规定划定永久基本农田,实行最严格保护。
指定主体共同办理的核对
-/
def check_cb770fcd9e39_13 : Rule :=
  ⟨"县级自然资源行政主管部门", "县级自然资源行政主管部门", "会同同级农业农村行政主管部门，根据当地国土空间规划，按照国家规定划定永久基本农田,实行最严格保护", .coordination⟩
theorem rule_cb770fcd9e39_13 (e : Evidence) :
    completed check_cb770fcd9e39_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_cb770fcd9e39_13.scope = .yes ∧
    e.identity check_cb770fcd9e39_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cb770fcd9e39_13.office check_cb770fcd9e39_13.task = .yes ∧
    e.recorded check_cb770fcd9e39_13.office check_cb770fcd9e39_13.task = .yes ∧ routeCheck check_cb770fcd9e39_13.route e = .yes :=
  completed_iff check_cb770fcd9e39_13 e
example : tests check_cb770fcd9e39_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第十四条（节选）　省地震工作管理部门对地震监测设施和地震观测环境定期进行督查。
指定主体实际经办的核对
-/
def check_8120980145dc_14 : Rule :=
  ⟨"省地震工作管理部门", "省地震工作管理部门", "对地震监测设施和地震观测环境定期进行督查", .routine⟩
theorem rule_8120980145dc_14 (e : Evidence) :
    completed check_8120980145dc_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_8120980145dc_14.scope = .yes ∧
    e.identity check_8120980145dc_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8120980145dc_14.office check_8120980145dc_14.task = .yes ∧
    e.recorded check_8120980145dc_14.office check_8120980145dc_14.task = .yes ∧ routeCheck check_8120980145dc_14.route e = .yes :=
  completed_iff check_8120980145dc_14 e
example : tests check_8120980145dc_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
