import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第三条（节选）　乡、镇人民政府的乡长、副乡长，镇长、副镇长由乡、镇人民代表大会选举产生，每届任期五年，可连选连任。
指定主体实际经办的核对
-/
def check_3612aca98493_3 : Rule :=
  ⟨"乡、镇人民政府的乡长、副乡长，镇长、副镇长由", "乡、镇人民代表大会", "选举产生，每届任期五年，可连选连任", .routine⟩
theorem rule_3612aca98493_3 (e : Evidence) :
    completed check_3612aca98493_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_3612aca98493_3.scope = .yes ∧
    e.identity check_3612aca98493_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3612aca98493_3.office check_3612aca98493_3.task = .yes ∧
    e.recorded check_3612aca98493_3.office check_3612aca98493_3.task = .yes ∧ routeCheck check_3612aca98493_3.route e = .yes :=
  completed_iff check_3612aca98493_3 e
example : tests check_3612aca98493_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第五条（节选）　乡、镇人民政府根据工作需要和精干的原则，设置必要的工作部门和配备专职工作人员。
指定主体实际经办的核对
-/
def check_3612aca98493_5 : Rule :=
  ⟨"乡、镇人民政府", "乡、镇人民政府", "根据工作需要和精干的原则，设置必要的工作部门和配备专职工作人员", .routine⟩
theorem rule_3612aca98493_5 (e : Evidence) :
    completed check_3612aca98493_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3612aca98493_5.scope = .yes ∧
    e.identity check_3612aca98493_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3612aca98493_5.office check_3612aca98493_5.task = .yes ∧
    e.recorded check_3612aca98493_5.office check_3612aca98493_5.task = .yes ∧ routeCheck check_3612aca98493_5.route e = .yes :=
  completed_iff check_3612aca98493_5 e
example : tests check_3612aca98493_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第六条（节选）　立法听证会的举行和听证项目，由常委会主任会议决定。
指定主体作出决定的核对
-/
def check_56df9d197ce4_6 : Rule :=
  ⟨"立法听证会的举行和听证项目，由", "常委会主任会议", "决定", .decision⟩
theorem rule_56df9d197ce4_6 (e : Evidence) :
    completed check_56df9d197ce4_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_56df9d197ce4_6.scope = .yes ∧
    e.identity check_56df9d197ce4_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56df9d197ce4_6.office check_56df9d197ce4_6.task = .yes ∧
    e.recorded check_56df9d197ce4_6.office check_56df9d197ce4_6.task = .yes ∧ routeCheck check_56df9d197ce4_6.route e = .yes :=
  completed_iff check_56df9d197ce4_6 e
example : tests check_56df9d197ce4_6 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十六条（节选）　立法听证会的主持人由听证机构的主要负责人担任。
指定主体实际经办的核对
-/
def check_56df9d197ce4_16 : Rule :=
  ⟨"立法听证会的主持人由", "听证机构的主要负责人", "担任", .routine⟩
theorem rule_56df9d197ce4_16 (e : Evidence) :
    completed check_56df9d197ce4_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_56df9d197ce4_16.scope = .yes ∧
    e.identity check_56df9d197ce4_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56df9d197ce4_16.office check_56df9d197ce4_16.task = .yes ∧
    e.recorded check_56df9d197ce4_16.office check_56df9d197ce4_16.task = .yes ∧ routeCheck check_56df9d197ce4_16.route e = .yes :=
  completed_iff check_56df9d197ce4_16 e
example : tests check_56df9d197ce4_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十五条（节选）　对举报有功人员应依照有关规定，由举报机构给予表彰或奖励。
指定主体实际经办的核对
-/
def check_f69ec1744fd5_15 : Rule :=
  ⟨"对举报有功人员应依照有关规定，由", "举报机构", "给予表彰或奖励", .routine⟩
theorem rule_f69ec1744fd5_15 (e : Evidence) :
    completed check_f69ec1744fd5_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_f69ec1744fd5_15.scope = .yes ∧
    e.identity check_f69ec1744fd5_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f69ec1744fd5_15.office check_f69ec1744fd5_15.task = .yes ∧
    e.recorded check_f69ec1744fd5_15.office check_f69ec1744fd5_15.task = .yes ∧ routeCheck check_f69ec1744fd5_15.route e = .yes :=
  completed_iff check_f69ec1744fd5_15 e
example : tests check_f69ec1744fd5_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第三条（节选）　自治区行政区域内的企业按照本条例规定建立和推行厂务公开制度。
指定主体实际经办的核对
-/
def check_09f06efc14a4_3 : Rule :=
  ⟨"自治区行政区域内的企业", "自治区行政区域内的企业", "按照本条例规定建立和推行厂务公开制度", .routine⟩
theorem rule_09f06efc14a4_3 (e : Evidence) :
    completed check_09f06efc14a4_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_09f06efc14a4_3.scope = .yes ∧
    e.identity check_09f06efc14a4_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_09f06efc14a4_3.office check_09f06efc14a4_3.task = .yes ∧
    e.recorded check_09f06efc14a4_3.office check_09f06efc14a4_3.task = .yes ∧ routeCheck check_09f06efc14a4_3.route e = .yes :=
  completed_iff check_09f06efc14a4_3 e
example : tests check_09f06efc14a4_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十七条（节选）　监督检查权属发生争议的，由共同上一级监督检查部门指定查处部门。
指定主体实际经办的核对
-/
def check_3d6bc906a97c_27 : Rule :=
  ⟨"监督检查权属发生争议的，由", "共同上一级监督检查部门", "指定查处部门", .routine⟩
theorem rule_3d6bc906a97c_27 (e : Evidence) :
    completed check_3d6bc906a97c_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_3d6bc906a97c_27.scope = .yes ∧
    e.identity check_3d6bc906a97c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3d6bc906a97c_27.office check_3d6bc906a97c_27.task = .yes ∧
    e.recorded check_3d6bc906a97c_27.office check_3d6bc906a97c_27.task = .yes ∧ routeCheck check_3d6bc906a97c_27.route e = .yes :=
  completed_iff check_3d6bc906a97c_27 e
example : tests check_3d6bc906a97c_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第九条（节选）　自治区人民政府物价行政部门制定合理的中医诊疗价格标准，充分体现中医劳务价值。
指定主体实际经办的核对
-/
def check_b10012f1c9bd_9 : Rule :=
  ⟨"自治区人民政府物价行政部门", "自治区人民政府物价行政部门", "制定合理的中医诊疗价格标准，充分体现中医劳务价值", .routine⟩
theorem rule_b10012f1c9bd_9 (e : Evidence) :
    completed check_b10012f1c9bd_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_b10012f1c9bd_9.scope = .yes ∧
    e.identity check_b10012f1c9bd_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b10012f1c9bd_9.office check_b10012f1c9bd_9.task = .yes ∧
    e.recorded check_b10012f1c9bd_9.office check_b10012f1c9bd_9.task = .yes ∧ routeCheck check_b10012f1c9bd_9.route e = .yes :=
  completed_iff check_b10012f1c9bd_9 e
example : tests check_b10012f1c9bd_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十九条（节选）　自治区人民政府卫生行政部门根据自治区卫生专业技术人员继续教育规划，制定中医人员在职培训规划。
指定主体实际经办的核对
-/
def check_b10012f1c9bd_29 : Rule :=
  ⟨"自治区人民政府卫生行政部门", "自治区人民政府卫生行政部门", "根据自治区卫生专业技术人员继续教育规划，制定中医人员在职培训规划", .routine⟩
theorem rule_b10012f1c9bd_29 (e : Evidence) :
    completed check_b10012f1c9bd_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_b10012f1c9bd_29.scope = .yes ∧
    e.identity check_b10012f1c9bd_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b10012f1c9bd_29.office check_b10012f1c9bd_29.task = .yes ∧
    e.recorded check_b10012f1c9bd_29.office check_b10012f1c9bd_29.task = .yes ∧ routeCheck check_b10012f1c9bd_29.route e = .yes :=
  completed_iff check_b10012f1c9bd_29 e
example : tests check_b10012f1c9bd_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十条（节选）　师承教育办法，由自治区人民政府卫生行政部门会同人事行政部门制定。
指定主体共同办理的核对
-/
def check_b10012f1c9bd_30 : Rule :=
  ⟨"师承教育办法，由", "自治区人民政府卫生行政部门", "会同人事行政部门制定", .coordination⟩
theorem rule_b10012f1c9bd_30 (e : Evidence) :
    completed check_b10012f1c9bd_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_b10012f1c9bd_30.scope = .yes ∧
    e.identity check_b10012f1c9bd_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b10012f1c9bd_30.office check_b10012f1c9bd_30.task = .yes ∧
    e.recorded check_b10012f1c9bd_30.office check_b10012f1c9bd_30.task = .yes ∧ routeCheck check_b10012f1c9bd_30.route e = .yes :=
  completed_iff check_b10012f1c9bd_30 e
example : tests check_b10012f1c9bd_30 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十三条（节选）　基本农田保护区以乡（镇）为单位划区定界，由县级人民政府土地行政主管部门会同同级农业行政主管部门组织实施。
指定主体共同办理的核对
-/
def check_8cc958491582_13 : Rule :=
  ⟨"基本农田保护区以乡（镇）为单位划区定界，由", "县级人民政府土地行政主管部门", "会同同级农业行政主管部门组织实施", .coordination⟩
theorem rule_8cc958491582_13 (e : Evidence) :
    completed check_8cc958491582_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_8cc958491582_13.scope = .yes ∧
    e.identity check_8cc958491582_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8cc958491582_13.office check_8cc958491582_13.task = .yes ∧
    e.recorded check_8cc958491582_13.office check_8cc958491582_13.task = .yes ∧ routeCheck check_8cc958491582_13.route e = .yes :=
  completed_iff check_8cc958491582_13 e
example : tests check_8cc958491582_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十五条（节选）　基本农田保护区划区定界后，由自治区人民政府组织土地行政主管部门和农业行政主管部门验收确认。
指定主体实际经办的核对
-/
def check_8cc958491582_15 : Rule :=
  ⟨"基本农田保护区划区定界后，由", "自治区人民政府", "组织土地行政主管部门和农业行政主管部门验收确认", .routine⟩
theorem rule_8cc958491582_15 (e : Evidence) :
    completed check_8cc958491582_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_8cc958491582_15.scope = .yes ∧
    e.identity check_8cc958491582_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8cc958491582_15.office check_8cc958491582_15.task = .yes ∧
    e.recorded check_8cc958491582_15.office check_8cc958491582_15.task = .yes ∧ routeCheck check_8cc958491582_15.route e = .yes :=
  completed_iff check_8cc958491582_15 e
example : tests check_8cc958491582_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第六条（节选）　同级人民政府科学技术行政主管部门对农业技术推广工作进行指导。
指定主体实际经办的核对
-/
def check_70da0b228b39_6 : Rule :=
  ⟨"同级人民政府科学技术行政主管部门", "同级人民政府科学技术行政主管部门", "对农业技术推广工作进行指导", .routine⟩
theorem rule_70da0b228b39_6 (e : Evidence) :
    completed check_70da0b228b39_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_70da0b228b39_6.scope = .yes ∧
    e.identity check_70da0b228b39_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_70da0b228b39_6.office check_70da0b228b39_6.task = .yes ∧
    e.recorded check_70da0b228b39_6.office check_70da0b228b39_6.task = .yes ∧ routeCheck check_70da0b228b39_6.route e = .yes :=
  completed_iff check_70da0b228b39_6 e
example : tests check_70da0b228b39_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第四条（节选）　自治区教育行政部门主管全区教师工作。
指定主体实际经办的核对
-/
def check_0b1039559448_4 : Rule :=
  ⟨"自治区教育行政部门", "自治区教育行政部门", "主管全区教师工作", .routine⟩
theorem rule_0b1039559448_4 (e : Evidence) :
    completed check_0b1039559448_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b1039559448_4.scope = .yes ∧
    e.identity check_0b1039559448_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b1039559448_4.office check_0b1039559448_4.task = .yes ∧
    e.recorded check_0b1039559448_4.office check_0b1039559448_4.task = .yes ∧ routeCheck check_0b1039559448_4.route e = .yes :=
  completed_iff check_0b1039559448_4 e
example : tests check_0b1039559448_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十四条（节选）　具体办法由自治区人力资源社会保障主管部门会同教育行政部门制定。
指定主体共同办理的核对
-/
def check_0b1039559448_14 : Rule :=
  ⟨"具体办法由", "自治区人力资源社会保障主管部门", "会同教育行政部门制定", .coordination⟩
theorem rule_0b1039559448_14 (e : Evidence) :
    completed check_0b1039559448_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b1039559448_14.scope = .yes ∧
    e.identity check_0b1039559448_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b1039559448_14.office check_0b1039559448_14.task = .yes ∧
    e.recorded check_0b1039559448_14.office check_0b1039559448_14.task = .yes ∧ routeCheck check_0b1039559448_14.route e = .yes :=
  completed_iff check_0b1039559448_14 e
example : tests check_0b1039559448_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第十二条（节选）　自治区文物行政主管部门负责组织制定全国重点文物保护单位和自治区级文物保护单位的具体保护措施，并公告施行。
指定主体实际经办的核对
-/
def check_c16c85cf3155_12 : Rule :=
  ⟨"自治区文物行政主管部门", "自治区文物行政主管部门", "负责组织制定全国重点文物保护单位和自治区级文物保护单位的具体保护措施，并公告施行", .routine⟩
theorem rule_c16c85cf3155_12 (e : Evidence) :
    completed check_c16c85cf3155_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_c16c85cf3155_12.scope = .yes ∧
    e.identity check_c16c85cf3155_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c16c85cf3155_12.office check_c16c85cf3155_12.task = .yes ∧
    e.recorded check_c16c85cf3155_12.office check_c16c85cf3155_12.task = .yes ∧ routeCheck check_c16c85cf3155_12.route e = .yes :=
  completed_iff check_c16c85cf3155_12 e
example : tests check_c16c85cf3155_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四条（节选）　自治区人民政府建设行政主管部门负责自治区市容环境卫生监督管理工作。
指定主体实际经办的核对
-/
def check_788d88d6087e_4 : Rule :=
  ⟨"自治区人民政府建设行政主管部门", "自治区人民政府建设行政主管部门", "负责自治区市容环境卫生监督管理工作", .routine⟩
theorem rule_788d88d6087e_4 (e : Evidence) :
    completed check_788d88d6087e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_788d88d6087e_4.scope = .yes ∧
    e.identity check_788d88d6087e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_788d88d6087e_4.office check_788d88d6087e_4.task = .yes ∧
    e.recorded check_788d88d6087e_4.office check_788d88d6087e_4.task = .yes ∧ routeCheck check_788d88d6087e_4.route e = .yes :=
  completed_iff check_788d88d6087e_4 e
example : tests check_788d88d6087e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十七条（节选）　未确定责任区的市容环境卫生，由市容环境卫生行政主管部门负责。
指定主体实际经办的核对
-/
def check_788d88d6087e_17 : Rule :=
  ⟨"未确定责任区的市容环境卫生，由", "市容环境卫生行政主管部门", "负责", .routine⟩
theorem rule_788d88d6087e_17 (e : Evidence) :
    completed check_788d88d6087e_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_788d88d6087e_17.scope = .yes ∧
    e.identity check_788d88d6087e_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_788d88d6087e_17.office check_788d88d6087e_17.task = .yes ∧
    e.recorded check_788d88d6087e_17.office check_788d88d6087e_17.task = .yes ∧ routeCheck check_788d88d6087e_17.route e = .yes :=
  completed_iff check_788d88d6087e_17 e
example : tests check_788d88d6087e_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第四条（节选）　自治区人民政府建设行政主管部门负责全区建设工程勘察、设计监督管理。
指定主体实际经办的核对
-/
def check_6ee58cbdb214_4 : Rule :=
  ⟨"自治区人民政府建设行政主管部门", "自治区人民政府建设行政主管部门", "负责全区建设工程勘察、设计监督管理", .routine⟩
theorem rule_6ee58cbdb214_4 (e : Evidence) :
    completed check_6ee58cbdb214_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ee58cbdb214_4.scope = .yes ∧
    e.identity check_6ee58cbdb214_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ee58cbdb214_4.office check_6ee58cbdb214_4.task = .yes ∧
    e.recorded check_6ee58cbdb214_4.office check_6ee58cbdb214_4.task = .yes ∧ routeCheck check_6ee58cbdb214_4.route e = .yes :=
  completed_iff check_6ee58cbdb214_4 e
example : tests check_6ee58cbdb214_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十二条（节选）　执业资格的注册及管理，由自治区建设行政主管部门按照国家有关规定办理。
指定主体实际经办的核对
-/
def check_6ee58cbdb214_12 : Rule :=
  ⟨"执业资格的注册及管理，由", "自治区建设行政主管部门", "按照国家有关规定办理", .routine⟩
theorem rule_6ee58cbdb214_12 (e : Evidence) :
    completed check_6ee58cbdb214_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ee58cbdb214_12.scope = .yes ∧
    e.identity check_6ee58cbdb214_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ee58cbdb214_12.office check_6ee58cbdb214_12.task = .yes ∧
    e.recorded check_6ee58cbdb214_12.office check_6ee58cbdb214_12.task = .yes ∧ routeCheck check_6ee58cbdb214_12.route e = .yes :=
  completed_iff check_6ee58cbdb214_12 e
example : tests check_6ee58cbdb214_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十一条（节选）　技术商品的价格，由当事人根据该项技术成果的社会效益、经济效益、研究成本、成熟程度、使用范围以及当事人享有的权益和承担的风险等因素议定。
指定主体实际经办的核对
-/
def check_3a00ab540ea8_21 : Rule :=
  ⟨"技术商品的价格，由", "当事人", "根据该项技术成果的社会效益、经济效益、研究成本、成熟程度、使用范围以及当事人享有的权益和承担的风险等因素议定", .routine⟩
theorem rule_3a00ab540ea8_21 (e : Evidence) :
    completed check_3a00ab540ea8_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_3a00ab540ea8_21.scope = .yes ∧
    e.identity check_3a00ab540ea8_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3a00ab540ea8_21.office check_3a00ab540ea8_21.task = .yes ∧
    e.recorded check_3a00ab540ea8_21.office check_3a00ab540ea8_21.task = .yes ∧ routeCheck check_3a00ab540ea8_21.route e = .yes :=
  completed_iff check_3a00ab540ea8_21 e
example : tests check_3a00ab540ea8_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第五条（节选）　自治区人民政府交通主管部门负责收费公路的监督、管理工作。
指定主体实际经办的核对
-/
def check_7c328f5835db_5 : Rule :=
  ⟨"自治区人民政府交通主管部门", "自治区人民政府交通主管部门", "负责收费公路的监督、管理工作", .routine⟩
theorem rule_7c328f5835db_5 (e : Evidence) :
    completed check_7c328f5835db_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_7c328f5835db_5.scope = .yes ∧
    e.identity check_7c328f5835db_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7c328f5835db_5.office check_7c328f5835db_5.task = .yes ∧
    e.recorded check_7c328f5835db_5.office check_7c328f5835db_5.task = .yes ∧ routeCheck check_7c328f5835db_5.route e = .yes :=
  completed_iff check_7c328f5835db_5 e
example : tests check_7c328f5835db_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第六条（节选）　自治区人民政府交通主管部门对自治区行政区域内的政府还贷公路实行统一管理、统一贷款、统一还款。
指定主体实际经办的核对
-/
def check_7c328f5835db_6 : Rule :=
  ⟨"自治区人民政府交通主管部门", "自治区人民政府交通主管部门", "对自治区行政区域内的政府还贷公路实行统一管理、统一贷款、统一还款", .routine⟩
theorem rule_7c328f5835db_6 (e : Evidence) :
    completed check_7c328f5835db_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_7c328f5835db_6.scope = .yes ∧
    e.identity check_7c328f5835db_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7c328f5835db_6.office check_7c328f5835db_6.task = .yes ∧
    e.recorded check_7c328f5835db_6.office check_7c328f5835db_6.task = .yes ∧ routeCheck check_7c328f5835db_6.route e = .yes :=
  completed_iff check_7c328f5835db_6 e
example : tests check_7c328f5835db_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三条（节选）　自治区人民政府自然资源主管部门负责自治区测绘工作的统一监督管理。
指定主体实际经办的核对
-/
def check_2ddb56b6a1aa_3 : Rule :=
  ⟨"自治区人民政府自然资源主管部门", "自治区人民政府自然资源主管部门", "负责自治区测绘工作的统一监督管理", .routine⟩
theorem rule_2ddb56b6a1aa_3 (e : Evidence) :
    completed check_2ddb56b6a1aa_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ddb56b6a1aa_3.scope = .yes ∧
    e.identity check_2ddb56b6a1aa_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ddb56b6a1aa_3.office check_2ddb56b6a1aa_3.task = .yes ∧
    e.recorded check_2ddb56b6a1aa_3.office check_2ddb56b6a1aa_3.task = .yes ∧ routeCheck check_2ddb56b6a1aa_3.route e = .yes :=
  completed_iff check_2ddb56b6a1aa_3 e
example : tests check_2ddb56b6a1aa_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第四条（节选）　私营企业工会依法取得社会团体法人资格，工会主席为工会的法定代表人。
指定主体实际经办的核对
-/
def check_7c3127bc424e_4 : Rule :=
  ⟨"私营企业工会", "私营企业工会", "依法取得社会团体法人资格，工会主席为工会的法定代表人", .routine⟩
theorem rule_7c3127bc424e_4 (e : Evidence) :
    completed check_7c3127bc424e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_7c3127bc424e_4.scope = .yes ∧
    e.identity check_7c3127bc424e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7c3127bc424e_4.office check_7c3127bc424e_4.task = .yes ∧
    e.recorded check_7c3127bc424e_4.office check_7c3127bc424e_4.task = .yes ∧ routeCheck check_7c3127bc424e_4.route e = .yes :=
  completed_iff check_7c3127bc424e_4 e
example : tests check_7c3127bc424e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第九条（节选）　私营企业工会与企业建立集体协商制度，代表职工与企业就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项签订集体合同。
指定主体实际经办的核对
-/
def check_7c3127bc424e_9 : Rule :=
  ⟨"私营企业工会与企业", "私营企业工会与企业", "建立集体协商制度，代表职工与企业就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项签订集体合同", .routine⟩
theorem rule_7c3127bc424e_9 (e : Evidence) :
    completed check_7c3127bc424e_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_7c3127bc424e_9.scope = .yes ∧
    e.identity check_7c3127bc424e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7c3127bc424e_9.office check_7c3127bc424e_9.task = .yes ∧
    e.recorded check_7c3127bc424e_9.office check_7c3127bc424e_9.task = .yes ∧ routeCheck check_7c3127bc424e_9.route e = .yes :=
  completed_iff check_7c3127bc424e_9 e
example : tests check_7c3127bc424e_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十五条（节选）　工会开展活动一般在非生产时间进行。
指定主体实际经办的核对
-/
def check_7c3127bc424e_15 : Rule :=
  ⟨"工会", "工会", "开展活动一般在非生产时间进行", .routine⟩
theorem rule_7c3127bc424e_15 (e : Evidence) :
    completed check_7c3127bc424e_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_7c3127bc424e_15.scope = .yes ∧
    e.identity check_7c3127bc424e_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7c3127bc424e_15.office check_7c3127bc424e_15.task = .yes ∧
    e.recorded check_7c3127bc424e_15.office check_7c3127bc424e_15.task = .yes ∧ routeCheck check_7c3127bc424e_15.route e = .yes :=
  completed_iff check_7c3127bc424e_15 e
example : tests check_7c3127bc424e_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第五条（节选）　各级结核病防治机构承担本行政区域内的结核病防治工作。
指定主体实际经办的核对
-/
def check_2e395d601de4_5 : Rule :=
  ⟨"各级结核病防治机构", "各级结核病防治机构", "承担本行政区域内的结核病防治工作", .routine⟩
theorem rule_2e395d601de4_5 (e : Evidence) :
    completed check_2e395d601de4_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e395d601de4_5.scope = .yes ∧
    e.identity check_2e395d601de4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e395d601de4_5.office check_2e395d601de4_5.task = .yes ∧
    e.recorded check_2e395d601de4_5.office check_2e395d601de4_5.task = .yes ∧ routeCheck check_2e395d601de4_5.route e = .yes :=
  completed_iff check_2e395d601de4_5 e
example : tests check_2e395d601de4_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十九条（节选）　宁夏商检机构对实施出口质量许可制度和卫生注册登记制度的出口商品生产企业，可会同有关部门按规定进行考核。
指定主体实际经办的核对
-/
def check_f48e19602511_29 : Rule :=
  ⟨"宁夏商检机构", "宁夏商检机构", "对实施出口质量许可制度和卫生注册登记制度的出口商品生产企业，可会同有关部门按规定进行考核", .routine⟩
theorem rule_f48e19602511_29 (e : Evidence) :
    completed check_f48e19602511_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_f48e19602511_29.scope = .yes ∧
    e.identity check_f48e19602511_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f48e19602511_29.office check_f48e19602511_29.task = .yes ∧
    e.recorded check_f48e19602511_29.office check_f48e19602511_29.task = .yes ∧ routeCheck check_f48e19602511_29.route e = .yes :=
  completed_iff check_f48e19602511_29 e
example : tests check_f48e19602511_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
