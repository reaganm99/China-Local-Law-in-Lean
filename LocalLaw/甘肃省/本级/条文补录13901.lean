import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第五条（节选）　乡镇人民政府和街道办事处根据其职责做好本辖区学校安全工作。
指定主体实际经办的核对
-/
def check_a5c6ea98f137_5 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "根据其职责做好本辖区学校安全工作", .routine⟩
theorem rule_a5c6ea98f137_5 (e : Evidence) :
    completed check_a5c6ea98f137_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a5c6ea98f137_5.scope = .yes ∧
    e.identity check_a5c6ea98f137_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a5c6ea98f137_5.office check_a5c6ea98f137_5.task = .yes ∧
    e.recorded check_a5c6ea98f137_5.office check_a5c6ea98f137_5.task = .yes ∧ routeCheck check_a5c6ea98f137_5.route e = .yes :=
  completed_iff check_a5c6ea98f137_5 e
example : tests check_a5c6ea98f137_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四十一条（节选）　住建部门依法对校园安全保护区内房屋建筑、市政公用工程、拆除工程施工安全进行监督管理。
指定主体实际经办的核对
-/
def check_a5c6ea98f137_41 : Rule :=
  ⟨"住建部门", "住建部门", "依法对校园安全保护区内房屋建筑、市政公用工程、拆除工程施工安全进行监督管理", .routine⟩
theorem rule_a5c6ea98f137_41 (e : Evidence) :
    completed check_a5c6ea98f137_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_a5c6ea98f137_41.scope = .yes ∧
    e.identity check_a5c6ea98f137_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a5c6ea98f137_41.office check_a5c6ea98f137_41.task = .yes ∧
    e.recorded check_a5c6ea98f137_41.office check_a5c6ea98f137_41.task = .yes ∧ routeCheck check_a5c6ea98f137_41.route e = .yes :=
  completed_iff check_a5c6ea98f137_41 e
example : tests check_a5c6ea98f137_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十二条（节选）　本省的定价目录由省人民政府价格主管部门按国家规定的权限、范围和程序制定并公布。
指定主体实际经办的核对
-/
def check_1773282985a8_12 : Rule :=
  ⟨"本省的定价目录由", "省人民政府价格主管部门", "按国家规定的权限、范围和程序制定并公布", .routine⟩
theorem rule_1773282985a8_12 (e : Evidence) :
    completed check_1773282985a8_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_1773282985a8_12.scope = .yes ∧
    e.identity check_1773282985a8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1773282985a8_12.office check_1773282985a8_12.task = .yes ∧
    e.recorded check_1773282985a8_12.office check_1773282985a8_12.task = .yes ∧ routeCheck check_1773282985a8_12.route e = .yes :=
  completed_iff check_1773282985a8_12 e
example : tests check_1773282985a8_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第二十六条（节选）　省人民政府根据经济、社会发展的需要和政府、经营者、消费者的承受能力，确定市场价格总水平控制目标，列入国民经济和社会发展计划，并综合运用法律的、经济的和必要的行政手段予以实现。
指定主体实际经办的核对
-/
def check_1773282985a8_26 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据经济、社会发展的需要和政府、经营者、消费者的承受能力，确定市场价格总水平控制目标，列入国民经济和社会发展计划，并综合运用法律的、经济的和必要的行政手段予以实现", .routine⟩
theorem rule_1773282985a8_26 (e : Evidence) :
    completed check_1773282985a8_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_1773282985a8_26.scope = .yes ∧
    e.identity check_1773282985a8_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1773282985a8_26.office check_1773282985a8_26.task = .yes ∧
    e.recorded check_1773282985a8_26.office check_1773282985a8_26.task = .yes ∧ routeCheck check_1773282985a8_26.route e = .yes :=
  completed_iff check_1773282985a8_26 e
example : tests check_1773282985a8_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第二十条（节选）　各级人民政府鼓励自然人、法人或者非法人组织创办各种类型的企业，鼓励中小企业发展新兴产业。
指定主体实际经办的核对
-/
def check_8feb23118829_20 : Rule :=
  ⟨"各级人民政府鼓励自然人、法人或者非法人", "各级人民政府鼓励自然人、法人或者非法人", "组织创办各种类型的企业，鼓励中小企业发展新兴产业", .routine⟩
theorem rule_8feb23118829_20 (e : Evidence) :
    completed check_8feb23118829_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_8feb23118829_20.scope = .yes ∧
    e.identity check_8feb23118829_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8feb23118829_20.office check_8feb23118829_20.task = .yes ∧
    e.recorded check_8feb23118829_20.office check_8feb23118829_20.task = .yes ∧ routeCheck check_8feb23118829_20.route e = .yes :=
  completed_iff check_8feb23118829_20 e
example : tests check_8feb23118829_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第二十条（节选）　公众参与地方性法规制定工作所需经费，由同级财政予以保障。
指定主体实际经办的核对
-/
def check_cd1a8c50214a_20 : Rule :=
  ⟨"公众参与地方性法规制定工作所需经费，由", "同级财政", "予以保障", .routine⟩
theorem rule_cd1a8c50214a_20 (e : Evidence) :
    completed check_cd1a8c50214a_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_cd1a8c50214a_20.scope = .yes ∧
    e.identity check_cd1a8c50214a_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cd1a8c50214a_20.office check_cd1a8c50214a_20.task = .yes ∧
    e.recorded check_cd1a8c50214a_20.office check_cd1a8c50214a_20.task = .yes ∧ routeCheck check_cd1a8c50214a_20.route e = .yes :=
  completed_iff check_cd1a8c50214a_20 e
example : tests check_cd1a8c50214a_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第七条（节选）　省人民政府根据国家基本公共文化服务指导标准，结合本省实际需求、财政能力和文化特色，制定公布基本公共文化服务实施标准，并动态调整。
指定主体实际经办的核对
-/
def check_099eb5788a1e_7 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据国家基本公共文化服务指导标准，结合本省实际需求、财政能力和文化特色，制定公布基本公共文化服务实施标准，并动态调整", .routine⟩
theorem rule_099eb5788a1e_7 (e : Evidence) :
    completed check_099eb5788a1e_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_099eb5788a1e_7.scope = .yes ∧
    e.identity check_099eb5788a1e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_099eb5788a1e_7.office check_099eb5788a1e_7.task = .yes ∧
    e.recorded check_099eb5788a1e_7.office check_099eb5788a1e_7.task = .yes ∧ routeCheck check_099eb5788a1e_7.route e = .yes :=
  completed_iff check_099eb5788a1e_7 e
example : tests check_099eb5788a1e_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第十九条（节选）　推动公共图书馆、博物馆、文化馆等公共文化设施管理单位根据其功能定位建立健全法人治理结构，吸收有关方面代表、专业人士和公众参与管理。
指定主体实际经办的核对
-/
def check_099eb5788a1e_19 : Rule :=
  ⟨"推动公共图书馆、博物馆、文化馆等公共文化设施管理单位", "推动公共图书馆、博物馆、文化馆等公共文化设施管理单位", "根据其功能定位建立健全法人治理结构，吸收有关方面代表、专业人士和公众参与管理", .routine⟩
theorem rule_099eb5788a1e_19 (e : Evidence) :
    completed check_099eb5788a1e_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_099eb5788a1e_19.scope = .yes ∧
    e.identity check_099eb5788a1e_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_099eb5788a1e_19.office check_099eb5788a1e_19.task = .yes ∧
    e.recorded check_099eb5788a1e_19.office check_099eb5788a1e_19.task = .yes ∧ routeCheck check_099eb5788a1e_19.route e = .yes :=
  completed_iff check_099eb5788a1e_19 e
example : tests check_099eb5788a1e_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第二十九条（节选）　省人民政府制定并适时调整政府购买公共文化服务的指导性意见和目录。
指定主体实际经办的核对
-/
def check_099eb5788a1e_29 : Rule :=
  ⟨"省人民政府", "省人民政府", "制定并适时调整政府购买公共文化服务的指导性意见和目录", .routine⟩
theorem rule_099eb5788a1e_29 (e : Evidence) :
    completed check_099eb5788a1e_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_099eb5788a1e_29.scope = .yes ∧
    e.identity check_099eb5788a1e_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_099eb5788a1e_29.office check_099eb5788a1e_29.task = .yes ∧
    e.recorded check_099eb5788a1e_29.office check_099eb5788a1e_29.task = .yes ∧ routeCheck check_099eb5788a1e_29.route e = .yes :=
  completed_iff check_099eb5788a1e_29 e
example : tests check_099eb5788a1e_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第十三条（节选）　具体办法由省人民政府农业农村主管部门制定。
指定主体实际经办的核对
-/
def check_3f8c023d0159_13 : Rule :=
  ⟨"具体办法由", "省人民政府农业农村主管部门", "制定", .routine⟩
theorem rule_3f8c023d0159_13 (e : Evidence) :
    completed check_3f8c023d0159_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_3f8c023d0159_13.scope = .yes ∧
    e.identity check_3f8c023d0159_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3f8c023d0159_13.office check_3f8c023d0159_13.task = .yes ∧
    e.recorded check_3f8c023d0159_13.office check_3f8c023d0159_13.task = .yes ∧ routeCheck check_3f8c023d0159_13.route e = .yes :=
  completed_iff check_3f8c023d0159_13 e
example : tests check_3f8c023d0159_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第六条（节选）　省人民政府生态环境主管部门对本省农村生活垃圾污染环境的防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_fb350007d8fa_6 : Rule :=
  ⟨"省人民政府生态环境主管部门", "省人民政府生态环境主管部门", "对本省农村生活垃圾污染环境的防治工作实施统一监督管理", .routine⟩
theorem rule_fb350007d8fa_6 (e : Evidence) :
    completed check_fb350007d8fa_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_fb350007d8fa_6.scope = .yes ∧
    e.identity check_fb350007d8fa_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fb350007d8fa_6.office check_fb350007d8fa_6.task = .yes ∧
    e.recorded check_fb350007d8fa_6.office check_fb350007d8fa_6.task = .yes ∧ routeCheck check_fb350007d8fa_6.route e = .yes :=
  completed_iff check_fb350007d8fa_6 e
example : tests check_fb350007d8fa_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十五条（节选）　省教育行政主管部门对全省实施义务教育的情况实行检查、督导、评估。
指定主体实际经办的核对
-/
def check_8ea3a0226edc_35 : Rule :=
  ⟨"省教育行政主管部门", "省教育行政主管部门", "对全省实施义务教育的情况实行检查、督导、评估", .routine⟩
theorem rule_8ea3a0226edc_35 (e : Evidence) :
    completed check_8ea3a0226edc_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ea3a0226edc_35.scope = .yes ∧
    e.identity check_8ea3a0226edc_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ea3a0226edc_35.office check_8ea3a0226edc_35.task = .yes ∧
    e.recorded check_8ea3a0226edc_35.office check_8ea3a0226edc_35.task = .yes ∧ routeCheck check_8ea3a0226edc_35.route e = .yes :=
  completed_iff check_8ea3a0226edc_35 e
example : tests check_8ea3a0226edc_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第六条（节选）　县、乡两级人民代表大会选举经费不足的，由省、设区的市、自治州财政给予补助。
指定主体实际经办的核对
-/
def check_c41837ddbaee_6 : Rule :=
  ⟨"县、乡两级人民代表大会选举经费不足的，由", "省、设区的市、自治州财政", "给予补助", .routine⟩
theorem rule_c41837ddbaee_6 (e : Evidence) :
    completed check_c41837ddbaee_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c41837ddbaee_6.scope = .yes ∧
    e.identity check_c41837ddbaee_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c41837ddbaee_6.office check_c41837ddbaee_6.task = .yes ∧
    e.recorded check_c41837ddbaee_6.office check_c41837ddbaee_6.task = .yes ∧ routeCheck check_c41837ddbaee_6.route e = .yes :=
  completed_iff check_c41837ddbaee_6 e
example : tests check_c41837ddbaee_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第十三条（节选）　各级人民政府对散居在农村的贫困归侨、侨眷应纳入当地扶贫开发计划统筹安排，优先安排扶贫资金、扶贫项目。
指定主体实际经办的核对
-/
def check_0bada2df6129_13 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对散居在农村的贫困归侨、侨眷应纳入当地扶贫开发计划统筹安排，优先安排扶贫资金、扶贫项目", .routine⟩
theorem rule_0bada2df6129_13 (e : Evidence) :
    completed check_0bada2df6129_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_0bada2df6129_13.scope = .yes ∧
    e.identity check_0bada2df6129_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0bada2df6129_13.office check_0bada2df6129_13.task = .yes ∧
    e.recorded check_0bada2df6129_13.office check_0bada2df6129_13.task = .yes ∧ routeCheck check_0bada2df6129_13.route e = .yes :=
  completed_iff check_0bada2df6129_13 e
example : tests check_0bada2df6129_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第二十条（节选）　各级人民政府和有关部门对有突出贡献的教师、特级教师，按规定发给政府津贴。
指定主体实际经办的核对
-/
def check_3ffcf0a7a46a_20 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "对有突出贡献的教师、特级教师，按规定发给政府津贴", .routine⟩
theorem rule_3ffcf0a7a46a_20 (e : Evidence) :
    completed check_3ffcf0a7a46a_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_3ffcf0a7a46a_20.scope = .yes ∧
    e.identity check_3ffcf0a7a46a_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3ffcf0a7a46a_20.office check_3ffcf0a7a46a_20.task = .yes ∧
    e.recorded check_3ffcf0a7a46a_20.office check_3ffcf0a7a46a_20.task = .yes ∧ routeCheck check_3ffcf0a7a46a_20.route e = .yes :=
  completed_iff check_3ffcf0a7a46a_20 e
example : tests check_3ffcf0a7a46a_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第二十三条（节选）　乡镇、街道、社区公共就业服务机构负责本辖区内用人单位就业信息收集，调查失业人员和零就业家庭状况，开展人力资源就业失业登记调查，建立社区就业和失业人员档案，为社区失业人员和用人单位提供服务。
指定主体实际经办的核对
-/
def check_dfe0c77d9a1e_23 : Rule :=
  ⟨"乡镇、街道、社区公共就业服务机构", "乡镇、街道、社区公共就业服务机构", "负责本辖区内用人单位就业信息收集，调查失业人员和零就业家庭状况，开展人力资源就业失业登记调查，建立社区就业和失业人员档案，为社区失业人员和用人单位提供服务", .routine⟩
theorem rule_dfe0c77d9a1e_23 (e : Evidence) :
    completed check_dfe0c77d9a1e_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_dfe0c77d9a1e_23.scope = .yes ∧
    e.identity check_dfe0c77d9a1e_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dfe0c77d9a1e_23.office check_dfe0c77d9a1e_23.task = .yes ∧
    e.recorded check_dfe0c77d9a1e_23.office check_dfe0c77d9a1e_23.task = .yes ∧ routeCheck check_dfe0c77d9a1e_23.route e = .yes :=
  completed_iff check_dfe0c77d9a1e_23 e
example : tests check_dfe0c77d9a1e_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第二十四条（节选）　因身体原因退回的，退回人员返回原征集地后，由原征集地人民政府按照有关规定将其纳入社会保障体系，享受相应待遇。
指定主体实际经办的核对
-/
def check_f9888a05829f_24 : Rule :=
  ⟨"因身体原因退回的，退回人员返回原征集地后，由", "原征集地人民政府", "按照有关规定将其纳入社会保障体系，享受相应待遇", .routine⟩
theorem rule_f9888a05829f_24 (e : Evidence) :
    completed check_f9888a05829f_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9888a05829f_24.scope = .yes ∧
    e.identity check_f9888a05829f_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9888a05829f_24.office check_f9888a05829f_24.task = .yes ∧
    e.recorded check_f9888a05829f_24.office check_f9888a05829f_24.task = .yes ∧ routeCheck check_f9888a05829f_24.route e = .yes :=
  completed_iff check_f9888a05829f_24 e
example : tests check_f9888a05829f_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第七条（节选）　自然人、法人和非法人组织依法享有数据持有、使用、经营等与数据相关的权益。
指定主体实际经办的核对
-/
def check_178da1c14f8d_7 : Rule :=
  ⟨"自然人、法人和非法人", "自然人、法人和非法人", "组织依法享有数据持有、使用、经营等与数据相关的权益", .routine⟩
theorem rule_178da1c14f8d_7 (e : Evidence) :
    completed check_178da1c14f8d_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_178da1c14f8d_7.scope = .yes ∧
    e.identity check_178da1c14f8d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_178da1c14f8d_7.office check_178da1c14f8d_7.task = .yes ∧
    e.recorded check_178da1c14f8d_7.office check_178da1c14f8d_7.task = .yes ∧ routeCheck check_178da1c14f8d_7.route e = .yes :=
  completed_iff check_178da1c14f8d_7 e
example : tests check_178da1c14f8d_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第二十六条（节选）　省人民政府发展改革部门会同数据主管部门探索建立符合数据要素特性的定价模式和价格形成机制。
指定主体共同办理的核对
-/
def check_178da1c14f8d_26 : Rule :=
  ⟨"省人民政府发展改革部门", "省人民政府发展改革部门", "会同数据主管部门探索建立符合数据要素特性的定价模式和价格形成机制", .coordination⟩
theorem rule_178da1c14f8d_26 (e : Evidence) :
    completed check_178da1c14f8d_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_178da1c14f8d_26.scope = .yes ∧
    e.identity check_178da1c14f8d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_178da1c14f8d_26.office check_178da1c14f8d_26.task = .yes ∧
    e.recorded check_178da1c14f8d_26.office check_178da1c14f8d_26.task = .yes ∧ routeCheck check_178da1c14f8d_26.route e = .yes :=
  completed_iff check_178da1c14f8d_26 e
example : tests check_178da1c14f8d_26 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第六条（节选）　市（州）、县（市、区）人民政府标准化行政主管部门依法统一管理本行政区域内的标准化工作。
指定主体实际经办的核对
-/
def check_b3cc62ac21d0_6 : Rule :=
  ⟨"市（州）、县（市、区）人民政府标准化行政主管部门", "市（州）、县（市、区）人民政府标准化行政主管部门", "依法统一管理本行政区域内的标准化工作", .routine⟩
theorem rule_b3cc62ac21d0_6 (e : Evidence) :
    completed check_b3cc62ac21d0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b3cc62ac21d0_6.scope = .yes ∧
    e.identity check_b3cc62ac21d0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b3cc62ac21d0_6.office check_b3cc62ac21d0_6.task = .yes ∧
    e.recorded check_b3cc62ac21d0_6.office check_b3cc62ac21d0_6.task = .yes ∧ routeCheck check_b3cc62ac21d0_6.route e = .yes :=
  completed_iff check_b3cc62ac21d0_6 e
example : tests check_b3cc62ac21d0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十二条（节选）　市场监管部门和有关行政部门在社区、学校、企业、商场、市场、旅游景区等生活消费集中区域建立消费维权联络点（站），开展消费宣传和引导，接受消费者咨询、投诉，推动经营者诚信自律。
指定主体实际经办的核对
-/
def check_f0d85173c229_52 : Rule :=
  ⟨"市场监管部门和有关行政部门", "市场监管部门和有关行政部门", "在社区、学校、企业、商场、市场、旅游景区等生活消费集中区域建立消费维权联络点（站），开展消费宣传和引导，接受消费者咨询、投诉，推动经营者诚信自律", .routine⟩
theorem rule_f0d85173c229_52 (e : Evidence) :
    completed check_f0d85173c229_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_f0d85173c229_52.scope = .yes ∧
    e.identity check_f0d85173c229_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f0d85173c229_52.office check_f0d85173c229_52.task = .yes ∧
    e.recorded check_f0d85173c229_52.office check_f0d85173c229_52.task = .yes ∧ routeCheck check_f0d85173c229_52.route e = .yes :=
  completed_iff check_f0d85173c229_52 e
example : tests check_f0d85173c229_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十九条（节选）　法人和非法人组织社会信用信息的归集以统一社会信用代码作为关联匹配的唯一标识。
指定主体实际经办的核对
-/
def check_8569de9331d4_19 : Rule :=
  ⟨"法人和非法人", "法人和非法人", "组织社会信用信息的归集以统一社会信用代码作为关联匹配的唯一标识", .routine⟩
theorem rule_8569de9331d4_19 (e : Evidence) :
    completed check_8569de9331d4_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_8569de9331d4_19.scope = .yes ∧
    e.identity check_8569de9331d4_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8569de9331d4_19.office check_8569de9331d4_19.task = .yes ∧
    e.recorded check_8569de9331d4_19.office check_8569de9331d4_19.task = .yes ∧ routeCheck check_8569de9331d4_19.route e = .yes :=
  completed_iff check_8569de9331d4_19 e
example : tests check_8569de9331d4_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十九条（节选）　县级人民政府按照区域临时救助标准，根据当地经济社会发展水平和救助对象困难类型、困难程度，以及其他社会救助制度保障水平，确定和公布本行政区域内的临时救助标准，并适时调整。
指定主体实际经办的核对
-/
def check_341d47226214_49 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "按照区域临时救助标准，根据当地经济社会发展水平和救助对象困难类型、困难程度，以及其他社会救助制度保障水平，确定和公布本行政区域内的临时救助标准，并适时调整", .routine⟩
theorem rule_341d47226214_49 (e : Evidence) :
    completed check_341d47226214_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_341d47226214_49.scope = .yes ∧
    e.identity check_341d47226214_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_341d47226214_49.office check_341d47226214_49.task = .yes ∧
    e.recorded check_341d47226214_49.office check_341d47226214_49.task = .yes ∧ routeCheck check_341d47226214_49.route e = .yes :=
  completed_iff check_341d47226214_49 e
example : tests check_341d47226214_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第三条（节选）　乡镇人民政府和街道办事处根据辖区的实际情况，组织开展心理健康活动，预防精神障碍发生，促进精神障碍患者康复等工作。
指定主体实际经办的核对
-/
def check_306315bf40c7_3 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "根据辖区的实际情况，组织开展心理健康活动，预防精神障碍发生，促进精神障碍患者康复等工作", .routine⟩
theorem rule_306315bf40c7_3 (e : Evidence) :
    completed check_306315bf40c7_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_306315bf40c7_3.scope = .yes ∧
    e.identity check_306315bf40c7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_306315bf40c7_3.office check_306315bf40c7_3.task = .yes ∧
    e.recorded check_306315bf40c7_3.office check_306315bf40c7_3.task = .yes ∧ routeCheck check_306315bf40c7_3.route e = .yes :=
  completed_iff check_306315bf40c7_3 e
example : tests check_306315bf40c7_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第八条（节选）　乡镇卫生院、社区卫生服务机构开展精神障碍的预防，患者管理和康复技术指导服务。
指定主体实际经办的核对
-/
def check_306315bf40c7_8 : Rule :=
  ⟨"乡镇卫生院、社区卫生服务机构", "乡镇卫生院、社区卫生服务机构", "开展精神障碍的预防，患者管理和康复技术指导服务", .routine⟩
theorem rule_306315bf40c7_8 (e : Evidence) :
    completed check_306315bf40c7_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_306315bf40c7_8.scope = .yes ∧
    e.identity check_306315bf40c7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_306315bf40c7_8.office check_306315bf40c7_8.task = .yes ∧
    e.recorded check_306315bf40c7_8.office check_306315bf40c7_8.task = .yes ∧ routeCheck check_306315bf40c7_8.route e = .yes :=
  completed_iff check_306315bf40c7_8 e
example : tests check_306315bf40c7_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第十四条（节选）　职业学校和职业培训机构在办学形式、专业（工种）设置、教学计划、教材选用、教师聘用、教学活动组织实施、经费使用以及招生、基本建设等方面享有自主权。
指定主体实际经办的核对
-/
def check_19d7ba6ff740_14 : Rule :=
  ⟨"职业学校和职业培训机构", "职业学校和职业培训机构", "在办学形式、专业（工种）设置、教学计划、教材选用、教师聘用、教学活动组织实施、经费使用以及招生、基本建设等方面享有自主权", .routine⟩
theorem rule_19d7ba6ff740_14 (e : Evidence) :
    completed check_19d7ba6ff740_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_19d7ba6ff740_14.scope = .yes ∧
    e.identity check_19d7ba6ff740_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_19d7ba6ff740_14.office check_19d7ba6ff740_14.task = .yes ∧
    e.recorded check_19d7ba6ff740_14.office check_19d7ba6ff740_14.task = .yes ∧ routeCheck check_19d7ba6ff740_14.route e = .yes :=
  completed_iff check_19d7ba6ff740_14 e
example : tests check_19d7ba6ff740_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处在上级地震工作主管部门的指导下，做好本行政区域内的防震减灾工作。
指定主体实际经办的核对
-/
def check_6f8d478bc6cb_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "在上级地震工作主管部门的指导下，做好本行政区域内的防震减灾工作", .routine⟩
theorem rule_6f8d478bc6cb_6 (e : Evidence) :
    completed check_6f8d478bc6cb_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6f8d478bc6cb_6.scope = .yes ∧
    e.identity check_6f8d478bc6cb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6f8d478bc6cb_6.office check_6f8d478bc6cb_6.task = .yes ∧
    e.recorded check_6f8d478bc6cb_6.office check_6f8d478bc6cb_6.task = .yes ∧ routeCheck check_6f8d478bc6cb_6.route e = .yes :=
  completed_iff check_6f8d478bc6cb_6 e
example : tests check_6f8d478bc6cb_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第九条（节选）　省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门依法认定陇剧代表性传承人，给予场所、经费等支持，保障其开展传承、传播活动。
指定主体实际经办的核对
-/
def check_41afca0ff24d_9 : Rule :=
  ⟨"省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门", "省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门", "依法认定陇剧代表性传承人，给予场所、经费等支持，保障其开展传承、传播活动", .routine⟩
theorem rule_41afca0ff24d_9 (e : Evidence) :
    completed check_41afca0ff24d_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_41afca0ff24d_9.scope = .yes ∧
    e.identity check_41afca0ff24d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_41afca0ff24d_9.office check_41afca0ff24d_9.task = .yes ∧
    e.recorded check_41afca0ff24d_9.office check_41afca0ff24d_9.task = .yes ∧ routeCheck check_41afca0ff24d_9.route e = .yes :=
  completed_iff check_41afca0ff24d_9 e
example : tests check_41afca0ff24d_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
