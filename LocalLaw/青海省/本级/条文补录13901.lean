import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十条（节选）　省人民政府统一部署青海湖流域的退耕还草(林)工作，州、县人民政府负责组织实施。
指定主体实际经办的核对
-/
def check_4ca40e61779d_20 : Rule :=
  ⟨"省人民政府", "省人民政府", "统一部署青海湖流域的退耕还草(林)工作，州、县人民政府负责组织实施", .routine⟩
theorem rule_4ca40e61779d_20 (e : Evidence) :
    completed check_4ca40e61779d_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ca40e61779d_20.scope = .yes ∧
    e.identity check_4ca40e61779d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ca40e61779d_20.office check_4ca40e61779d_20.task = .yes ∧
    e.recorded check_4ca40e61779d_20.office check_4ca40e61779d_20.task = .yes ∧ routeCheck check_4ca40e61779d_20.route e = .yes :=
  completed_iff check_4ca40e61779d_20 e
example : tests check_4ca40e61779d_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十三条（节选）　乡、民族乡、镇人民代表大会设立代表资格审查委员会。
指定主体实际经办的核对
-/
def check_9b97a36c3f65_33 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", "乡、民族乡、镇人民代表大会", "设立代表资格审查委员会", .routine⟩
theorem rule_9b97a36c3f65_33 (e : Evidence) :
    completed check_9b97a36c3f65_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_9b97a36c3f65_33.scope = .yes ∧
    e.identity check_9b97a36c3f65_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9b97a36c3f65_33.office check_9b97a36c3f65_33.task = .yes ∧
    e.recorded check_9b97a36c3f65_33.office check_9b97a36c3f65_33.task = .yes ∧ routeCheck check_9b97a36c3f65_33.route e = .yes :=
  completed_iff check_9b97a36c3f65_33 e
example : tests check_9b97a36c3f65_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第九条（节选）　常务委员会召集省人民代表大会会议，主持省人民代表大会的预备会议。
指定主体实际经办的核对
-/
def check_07c7abefa00e_9 : Rule :=
  ⟨"常务委员会", "常务委员会", "召集省人民代表大会会议，主持省人民代表大会的预备会议", .routine⟩
theorem rule_07c7abefa00e_9 (e : Evidence) :
    completed check_07c7abefa00e_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_07c7abefa00e_9.scope = .yes ∧
    e.identity check_07c7abefa00e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07c7abefa00e_9.office check_07c7abefa00e_9.task = .yes ∧
    e.recorded check_07c7abefa00e_9.office check_07c7abefa00e_9.task = .yes ∧ routeCheck check_07c7abefa00e_9.route e = .yes :=
  completed_iff check_07c7abefa00e_9 e
example : tests check_07c7abefa00e_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十二条（节选）　省人民代表大会各专门委员会在省人民代表大会闭会期间受常务委员会的领导。
指定主体实际经办的核对
-/
def check_07c7abefa00e_32 : Rule :=
  ⟨"省人民代表大会各专门委员会", "省人民代表大会各专门委员会", "在省人民代表大会闭会期间受常务委员会的领导", .routine⟩
theorem rule_07c7abefa00e_32 (e : Evidence) :
    completed check_07c7abefa00e_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_07c7abefa00e_32.scope = .yes ∧
    e.identity check_07c7abefa00e_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07c7abefa00e_32.office check_07c7abefa00e_32.task = .yes ∧
    e.recorded check_07c7abefa00e_32.office check_07c7abefa00e_32.task = .yes ∧ routeCheck check_07c7abefa00e_32.route e = .yes :=
  completed_iff check_07c7abefa00e_32 e
example : tests check_07c7abefa00e_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_e2000a668a9f_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_e2000a668a9f_4 (e : Evidence) :
    completed check_e2000a668a9f_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2000a668a9f_4.scope = .yes ∧
    e.identity check_e2000a668a9f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2000a668a9f_4.office check_e2000a668a9f_4.task = .yes ∧
    e.recorded check_e2000a668a9f_4.office check_e2000a668a9f_4.task = .yes ∧ routeCheck check_e2000a668a9f_4.route e = .yes :=
  completed_iff check_e2000a668a9f_4 e
example : tests check_e2000a668a9f_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十四条（节选）　组织开展国有资产清查核实和评估确认，统一方法、要求，建立全口径国有资产数据库。
指定主体实际经办的核对
-/
def check_cf03917619ca_14 : Rule :=
  ⟨"组织", "组织", "开展国有资产清查核实和评估确认，统一方法、要求，建立全口径国有资产数据库", .routine⟩
theorem rule_cf03917619ca_14 (e : Evidence) :
    completed check_cf03917619ca_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_cf03917619ca_14.scope = .yes ∧
    e.identity check_cf03917619ca_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cf03917619ca_14.office check_cf03917619ca_14.task = .yes ∧
    e.recorded check_cf03917619ca_14.office check_cf03917619ca_14.task = .yes ∧ routeCheck check_cf03917619ca_14.route e = .yes :=
  completed_iff check_cf03917619ca_14 e
example : tests check_cf03917619ca_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六条（节选）　省人民代表大会主席团主持本省出席全国人民代表大会代表的选举。
指定主体实际经办的核对
-/
def check_3f133be2ef77_6 : Rule :=
  ⟨"省人民代表大会主席团", "省人民代表大会主席团", "主持本省出席全国人民代表大会代表的选举", .routine⟩
theorem rule_3f133be2ef77_6 (e : Evidence) :
    completed check_3f133be2ef77_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_3f133be2ef77_6.scope = .yes ∧
    e.identity check_3f133be2ef77_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3f133be2ef77_6.office check_3f133be2ef77_6.task = .yes ∧
    e.recorded check_3f133be2ef77_6.office check_3f133be2ef77_6.task = .yes ∧ routeCheck check_3f133be2ef77_6.route e = .yes :=
  completed_iff check_3f133be2ef77_6 e
example : tests check_3f133be2ef77_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三条（节选）　常务委员会按照民主集中制的原则,集体行使监督职权。
指定主体实际经办的核对
-/
def check_29cdf146ee94_3 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则,集体行使监督职权", .routine⟩
theorem rule_29cdf146ee94_3 (e : Evidence) :
    completed check_29cdf146ee94_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_29cdf146ee94_3.scope = .yes ∧
    e.identity check_29cdf146ee94_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29cdf146ee94_3.office check_29cdf146ee94_3.task = .yes ∧
    e.recorded check_29cdf146ee94_3.office check_29cdf146ee94_3.task = .yes ∧ routeCheck check_29cdf146ee94_3.route e = .yes :=
  completed_iff check_29cdf146ee94_3 e
example : tests check_29cdf146ee94_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第三条（节选）　不设区的市、市辖区的人民政府及街道办事处对居民委员会的工作给予指导、支持和帮助。
指定主体实际经办的核对
-/
def check_2e3d8934cd13_3 : Rule :=
  ⟨"不设区的市、市辖区的人民政府及街道办事处", "不设区的市、市辖区的人民政府及街道办事处", "对居民委员会的工作给予指导、支持和帮助", .routine⟩
theorem rule_2e3d8934cd13_3 (e : Evidence) :
    completed check_2e3d8934cd13_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e3d8934cd13_3.scope = .yes ∧
    e.identity check_2e3d8934cd13_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e3d8934cd13_3.office check_2e3d8934cd13_3.task = .yes ∧
    e.recorded check_2e3d8934cd13_3.office check_2e3d8934cd13_3.task = .yes ∧ routeCheck check_2e3d8934cd13_3.route e = .yes :=
  completed_iff check_2e3d8934cd13_3 e
example : tests check_2e3d8934cd13_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十一条（节选）　工会推动企业、事业单位和社会组织建立和实行厂务公开制度，将涉及职工切身利益的规章制度和有关情况，以及生产经营管理的重大事项，按照程序向职工公开，听取职工意见，接受职工监督。
指定主体实际经办的核对
-/
def check_caa763980188_21 : Rule :=
  ⟨"工会推动企业、事业单位和社会组织", "工会推动企业、事业单位和社会组织", "建立和实行厂务公开制度，将涉及职工切身利益的规章制度和有关情况，以及生产经营管理的重大事项，按照程序向职工公开，听取职工意见，接受职工监督", .routine⟩
theorem rule_caa763980188_21 (e : Evidence) :
    completed check_caa763980188_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_caa763980188_21.scope = .yes ∧
    e.identity check_caa763980188_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_caa763980188_21.office check_caa763980188_21.task = .yes ∧
    e.recorded check_caa763980188_21.office check_caa763980188_21.task = .yes ∧ routeCheck check_caa763980188_21.route e = .yes :=
  completed_iff check_caa763980188_21 e
example : tests check_caa763980188_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十六条（节选）　工会经费审查委员会依法对工会经费收支、资产管理等经济活动进行审查审计监督。
指定主体实际经办的核对
-/
def check_caa763980188_46 : Rule :=
  ⟨"工会经费审查委员会", "工会经费审查委员会", "依法对工会经费收支、资产管理等经济活动进行审查审计监督", .routine⟩
theorem rule_caa763980188_46 (e : Evidence) :
    completed check_caa763980188_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_caa763980188_46.scope = .yes ∧
    e.identity check_caa763980188_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_caa763980188_46.office check_caa763980188_46.task = .yes ∧
    e.recorded check_caa763980188_46.office check_caa763980188_46.task = .yes ∧ routeCheck check_caa763980188_46.route e = .yes :=
  completed_iff check_caa763980188_46 e
example : tests check_caa763980188_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三条（节选）　省人民政府安全生产监督管理部门对全省矿山安全工作实施统一监督。
指定主体实际经办的核对
-/
def check_92ee84967417_3 : Rule :=
  ⟨"省人民政府安全生产监督管理部门", "省人民政府安全生产监督管理部门", "对全省矿山安全工作实施统一监督", .routine⟩
theorem rule_92ee84967417_3 (e : Evidence) :
    completed check_92ee84967417_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_92ee84967417_3.scope = .yes ∧
    e.identity check_92ee84967417_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_92ee84967417_3.office check_92ee84967417_3.task = .yes ∧
    e.recorded check_92ee84967417_3.office check_92ee84967417_3.task = .yes ∧ routeCheck check_92ee84967417_3.route e = .yes :=
  completed_iff check_92ee84967417_3 e
example : tests check_92ee84967417_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十九条（节选）　奖励的具体办法由省人民政府另行制定。
指定主体实际经办的核对
-/
def check_af9bf155eacf_29 : Rule :=
  ⟨"奖励的具体办法由", "省人民政府", "另行制定", .routine⟩
theorem rule_af9bf155eacf_29 (e : Evidence) :
    completed check_af9bf155eacf_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_af9bf155eacf_29.scope = .yes ∧
    e.identity check_af9bf155eacf_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_af9bf155eacf_29.office check_af9bf155eacf_29.task = .yes ∧
    e.recorded check_af9bf155eacf_29.office check_af9bf155eacf_29.task = .yes ∧ routeCheck check_af9bf155eacf_29.route e = .yes :=
  completed_iff check_af9bf155eacf_29 e
example : tests check_af9bf155eacf_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第十四条（节选）　省人民政府生态环境主管部门会同自然资源、水利、林业草原、气象等部门和国家公园等管理机构，建设生态环境监测网络，实现生态环境监测数据共享，加强对生态环境监测的管理。
指定主体共同办理的核对
-/
def check_d11045ed66cf_14 : Rule :=
  ⟨"省人民政府生态环境主管部门", "省人民政府生态环境主管部门", "会同自然资源、水利、林业草原、气象等部门和国家公园等管理机构，建设生态环境监测网络，实现生态环境监测数据共享，加强对生态环境监测的管理", .coordination⟩
theorem rule_d11045ed66cf_14 (e : Evidence) :
    completed check_d11045ed66cf_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_d11045ed66cf_14.scope = .yes ∧
    e.identity check_d11045ed66cf_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d11045ed66cf_14.office check_d11045ed66cf_14.task = .yes ∧
    e.recorded check_d11045ed66cf_14.office check_d11045ed66cf_14.task = .yes ∧ routeCheck check_d11045ed66cf_14.route e = .yes :=
  completed_iff check_d11045ed66cf_14 e
example : tests check_d11045ed66cf_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第六条（节选）　省人民政府地质矿产主管部门主管全省矿产资源勘查、开发的监督管理工作。
指定主体实际经办的核对
-/
def check_06a1ef19c08b_6 : Rule :=
  ⟨"省人民政府地质矿产主管部门", "省人民政府地质矿产主管部门", "主管全省矿产资源勘查、开发的监督管理工作", .routine⟩
theorem rule_06a1ef19c08b_6 (e : Evidence) :
    completed check_06a1ef19c08b_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_06a1ef19c08b_6.scope = .yes ∧
    e.identity check_06a1ef19c08b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_06a1ef19c08b_6.office check_06a1ef19c08b_6.task = .yes ∧
    e.recorded check_06a1ef19c08b_6.office check_06a1ef19c08b_6.task = .yes ∧ routeCheck check_06a1ef19c08b_6.route e = .yes :=
  completed_iff check_06a1ef19c08b_6 e
example : tests check_06a1ef19c08b_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第二十一条（节选）　各级人民政府对科学技术普及经费投入的年增长幅度要高于财政经常性收入的增长幅度。
指定主体实际经办的核对
-/
def check_9bed4676d564_21 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对科学技术普及经费投入的年增长幅度要高于财政经常性收入的增长幅度", .routine⟩
theorem rule_9bed4676d564_21 (e : Evidence) :
    completed check_9bed4676d564_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_9bed4676d564_21.scope = .yes ∧
    e.identity check_9bed4676d564_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9bed4676d564_21.office check_9bed4676d564_21.task = .yes ∧
    e.recorded check_9bed4676d564_21.office check_9bed4676d564_21.task = .yes ∧ routeCheck check_9bed4676d564_21.route e = .yes :=
  completed_iff check_9bed4676d564_21 e
example : tests check_9bed4676d564_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第五条（节选）　设在乡镇（街道）的司法所协助县级人民政府行政执法监督机构依法开展行政执法监督工作。
指定主体实际经办的核对
-/
def check_5b672b06cc6b_5 : Rule :=
  ⟨"设在乡镇（街道）的司法所协助县级人民政府行政执法监督机构", "设在乡镇（街道）的司法所协助县级人民政府行政执法监督机构", "依法开展行政执法监督工作", .routine⟩
theorem rule_5b672b06cc6b_5 (e : Evidence) :
    completed check_5b672b06cc6b_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b672b06cc6b_5.scope = .yes ∧
    e.identity check_5b672b06cc6b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b672b06cc6b_5.office check_5b672b06cc6b_5.task = .yes ∧
    e.recorded check_5b672b06cc6b_5.office check_5b672b06cc6b_5.task = .yes ∧ routeCheck check_5b672b06cc6b_5.route e = .yes :=
  completed_iff check_5b672b06cc6b_5 e
example : tests check_5b672b06cc6b_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第六条（节选）　省人民政府交通运输主管部门主管全省高速公路工作。
指定主体实际经办的核对
-/
def check_32250ed8d37c_6 : Rule :=
  ⟨"省人民政府交通运输主管部门", "省人民政府交通运输主管部门", "主管全省高速公路工作", .routine⟩
theorem rule_32250ed8d37c_6 (e : Evidence) :
    completed check_32250ed8d37c_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_32250ed8d37c_6.scope = .yes ∧
    e.identity check_32250ed8d37c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32250ed8d37c_6.office check_32250ed8d37c_6.task = .yes ∧
    e.recorded check_32250ed8d37c_6.office check_32250ed8d37c_6.task = .yes ∧ routeCheck check_32250ed8d37c_6.route e = .yes :=
  completed_iff check_32250ed8d37c_6 e
example : tests check_32250ed8d37c_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
