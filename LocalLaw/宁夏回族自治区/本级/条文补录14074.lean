import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第九条（节选）　乡、镇人民政府要指导、支持和帮助村民委员会和居民委员会开展工作，充分发挥村民委员会和居民委员会的自治作用。
指定主体实际经办的核对
-/
def check_3612aca98493_9 : Rule :=
  ⟨"乡、镇人民政府要指导、支持和帮助村民委员会和居民委员会", "乡、镇人民政府要指导、支持和帮助村民委员会和居民委员会", "开展工作，充分发挥村民委员会和居民委员会的自治作用", .routine⟩
theorem rule_3612aca98493_9 (e : Evidence) :
    completed check_3612aca98493_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_3612aca98493_9.scope = .yes ∧
    e.identity check_3612aca98493_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3612aca98493_9.office check_3612aca98493_9.task = .yes ∧
    e.recorded check_3612aca98493_9.office check_3612aca98493_9.task = .yes ∧ routeCheck check_3612aca98493_9.route e = .yes :=
  completed_iff check_3612aca98493_9 e
example : tests check_3612aca98493_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十五条（节选）　中国共产党农村基层组织按照中国共产党章程和有关规定发挥全面领导作用。
指定主体实际经办的核对
-/
def check_c19e42ea53c4_45 : Rule :=
  ⟨"中国共产党农村基层组织", "中国共产党农村基层组织", "按照中国共产党章程和有关规定发挥全面领导作用", .routine⟩
theorem rule_c19e42ea53c4_45 (e : Evidence) :
    completed check_c19e42ea53c4_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_c19e42ea53c4_45.scope = .yes ∧
    e.identity check_c19e42ea53c4_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c19e42ea53c4_45.office check_c19e42ea53c4_45.task = .yes ∧
    e.recorded check_c19e42ea53c4_45.office check_c19e42ea53c4_45.task = .yes ∧ routeCheck check_c19e42ea53c4_45.route e = .yes :=
  completed_iff check_c19e42ea53c4_45 e
example : tests check_c19e42ea53c4_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四条（节选）　各级人民政府领导本行政区域内的人口与计划生育工作，负责组织本条例的实施。
指定主体实际经办的核对
-/
def check_d5e54530b5b8_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的人口与计划生育工作，负责组织本条例的实施", .routine⟩
theorem rule_d5e54530b5b8_4 (e : Evidence) :
    completed check_d5e54530b5b8_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_d5e54530b5b8_4.scope = .yes ∧
    e.identity check_d5e54530b5b8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d5e54530b5b8_4.office check_d5e54530b5b8_4.task = .yes ∧
    e.recorded check_d5e54530b5b8_4.office check_d5e54530b5b8_4.task = .yes ∧ routeCheck check_d5e54530b5b8_4.route e = .yes :=
  completed_iff check_d5e54530b5b8_4 e
example : tests check_d5e54530b5b8_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第十六条（节选）　鼓励用人单位制定实施本单位的人才评价、考核等标准，并给予被评定人员相关待遇。
指定主体实际经办的核对
-/
def check_6375452b8989_16 : Rule :=
  ⟨"鼓励用人单位", "鼓励用人单位", "制定实施本单位的人才评价、考核等标准，并给予被评定人员相关待遇", .routine⟩
theorem rule_6375452b8989_16 (e : Evidence) :
    completed check_6375452b8989_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_6375452b8989_16.scope = .yes ∧
    e.identity check_6375452b8989_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6375452b8989_16.office check_6375452b8989_16.task = .yes ∧
    e.recorded check_6375452b8989_16.office check_6375452b8989_16.task = .yes ∧ routeCheck check_6375452b8989_16.route e = .yes :=
  completed_iff check_6375452b8989_16 e
example : tests check_6375452b8989_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十三条（节选）　闭会期间提出的代表建议、批评和意见由自治区人大常委会代表工作机构受理。
指定主体实际经办的核对
-/
def check_8ced354526ef_13 : Rule :=
  ⟨"闭会期间提出的代表建议、批评和意见由", "自治区人大常委会代表工作机构", "受理", .routine⟩
theorem rule_8ced354526ef_13 (e : Evidence) :
    completed check_8ced354526ef_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ced354526ef_13.scope = .yes ∧
    e.identity check_8ced354526ef_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ced354526ef_13.office check_8ced354526ef_13.task = .yes ∧
    e.recorded check_8ced354526ef_13.office check_8ced354526ef_13.task = .yes ∧ routeCheck check_8ced354526ef_13.route e = .yes :=
  completed_iff check_8ced354526ef_13 e
example : tests check_8ced354526ef_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十六条（节选）　（二）代表对行政机关工作提出的建议、批评和意见，由自治区人民政府办理。
指定主体实际经办的核对
-/
def check_8ced354526ef_16 : Rule :=
  ⟨"（二）代表对行政机关工作提出的建议、批评和意见，由", "自治区人民政府", "办理", .routine⟩
theorem rule_8ced354526ef_16 (e : Evidence) :
    completed check_8ced354526ef_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ced354526ef_16.scope = .yes ∧
    e.identity check_8ced354526ef_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ced354526ef_16.office check_8ced354526ef_16.task = .yes ∧
    e.recorded check_8ced354526ef_16.office check_8ced354526ef_16.task = .yes ∧ routeCheck check_8ced354526ef_16.route e = .yes :=
  completed_iff check_8ced354526ef_16 e
example : tests check_8ced354526ef_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第四十三条（节选）　自治区选出的全国人大代表就自治区各方面的工作提出的建议、批评和意见，由自治区人大常委会交有关机关、组织办理。
指定主体实际经办的核对
-/
def check_8ced354526ef_43 : Rule :=
  ⟨"自治区选出的全国人大代表就自治区各方面的工作提出的建议、批评和意见，由", "自治区人大常委会交有关机关、组织", "办理", .routine⟩
theorem rule_8ced354526ef_43 (e : Evidence) :
    completed check_8ced354526ef_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ced354526ef_43.scope = .yes ∧
    e.identity check_8ced354526ef_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ced354526ef_43.office check_8ced354526ef_43.task = .yes ∧
    e.recorded check_8ced354526ef_43.office check_8ced354526ef_43.task = .yes ∧ routeCheck check_8ced354526ef_43.route e = .yes :=
  completed_iff check_8ced354526ef_43 e
example : tests check_8ced354526ef_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十四条（节选）　自治区人民检察院检察长的辞职被接受后，由自治区人民检察院报经最高人民检察院检察长提请全国人大常委会批准。
指定主体实际经办的核对
-/
def check_68a99bfa92ab_14 : Rule :=
  ⟨"自治区人民检察院检察长的辞职被接受后，由", "自治区人民检察院", "报经最高人民检察院检察长提请全国人大常委会批准", .routine⟩
theorem rule_68a99bfa92ab_14 (e : Evidence) :
    completed check_68a99bfa92ab_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_68a99bfa92ab_14.scope = .yes ∧
    e.identity check_68a99bfa92ab_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68a99bfa92ab_14.office check_68a99bfa92ab_14.task = .yes ∧
    e.recorded check_68a99bfa92ab_14.office check_68a99bfa92ab_14.task = .yes ∧ routeCheck check_68a99bfa92ab_14.route e = .yes :=
  completed_iff check_68a99bfa92ab_14 e
example : tests check_68a99bfa92ab_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十五条（节选）　常务委员会的人事任免工作机构对提请的任免议案进行初步审查，向主任会议报告，由主任会议决定提交常务委员会会议审议。
指定主体作出决定的核对
-/
def check_68a99bfa92ab_25 : Rule :=
  ⟨"常务委员会的人事任免工作机构对提请的任免议案进行初步审查，向主任会议报告，由", "主任会议", "决定提交常务委员会会议审议", .decision⟩
theorem rule_68a99bfa92ab_25 (e : Evidence) :
    completed check_68a99bfa92ab_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_68a99bfa92ab_25.scope = .yes ∧
    e.identity check_68a99bfa92ab_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68a99bfa92ab_25.office check_68a99bfa92ab_25.task = .yes ∧
    e.recorded check_68a99bfa92ab_25.office check_68a99bfa92ab_25.task = .yes ∧ routeCheck check_68a99bfa92ab_25.route e = .yes :=
  completed_iff check_68a99bfa92ab_25 e
example : tests check_68a99bfa92ab_25 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十二条（节选）　主任会议提出的撤销职务议案，直接提请常务委员会审议。
指定主体实际经办的核对
-/
def check_68a99bfa92ab_32 : Rule :=
  ⟨"主任会议", "主任会议", "提出的撤销职务议案，直接提请常务委员会审议", .routine⟩
theorem rule_68a99bfa92ab_32 (e : Evidence) :
    completed check_68a99bfa92ab_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_68a99bfa92ab_32.scope = .yes ∧
    e.identity check_68a99bfa92ab_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68a99bfa92ab_32.office check_68a99bfa92ab_32.task = .yes ∧
    e.recorded check_68a99bfa92ab_32.office check_68a99bfa92ab_32.task = .yes ∧ routeCheck check_68a99bfa92ab_32.route e = .yes :=
  completed_iff check_68a99bfa92ab_32 e
example : tests check_68a99bfa92ab_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十五条（节选）　常务委员会通过的任免、撤职、接受辞职和批准罢免的国家机关工作人员，由常务委员会予以公布，并发文通知提请机关。
指定主体实际经办的核对
-/
def check_68a99bfa92ab_35 : Rule :=
  ⟨"常务委员会通过的任免、撤职、接受辞职和批准罢免的国家机关工作人员，由", "常务委员会", "予以公布，并发文通知提请机关", .routine⟩
theorem rule_68a99bfa92ab_35 (e : Evidence) :
    completed check_68a99bfa92ab_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_68a99bfa92ab_35.scope = .yes ∧
    e.identity check_68a99bfa92ab_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68a99bfa92ab_35.office check_68a99bfa92ab_35.task = .yes ∧
    e.recorded check_68a99bfa92ab_35.office check_68a99bfa92ab_35.task = .yes ∧ routeCheck check_68a99bfa92ab_35.route e = .yes :=
  completed_iff check_68a99bfa92ab_35 e
example : tests check_68a99bfa92ab_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_aff1184042ef_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_aff1184042ef_4 (e : Evidence) :
    completed check_aff1184042ef_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_aff1184042ef_4.scope = .yes ∧
    e.identity check_aff1184042ef_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aff1184042ef_4.office check_aff1184042ef_4.task = .yes ∧
    e.recorded check_aff1184042ef_4.office check_aff1184042ef_4.task = .yes ∧ routeCheck check_aff1184042ef_4.route e = .yes :=
  completed_iff check_aff1184042ef_4 e
example : tests check_aff1184042ef_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第九条（节选）　会议期间议程需要调整的，由主任会议提出，经常务委员会全体会议同意。
指定主体实际经办的核对
-/
def check_aff1184042ef_9 : Rule :=
  ⟨"会议期间议程需要调整的，由", "主任会议", "提出，经常务委员会全体会议同意", .routine⟩
theorem rule_aff1184042ef_9 (e : Evidence) :
    completed check_aff1184042ef_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_aff1184042ef_9.scope = .yes ∧
    e.identity check_aff1184042ef_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aff1184042ef_9.office check_aff1184042ef_9.task = .yes ∧
    e.recorded check_aff1184042ef_9.office check_aff1184042ef_9.task = .yes ∧ routeCheck check_aff1184042ef_9.route e = .yes :=
  completed_iff check_aff1184042ef_9 e
example : tests check_aff1184042ef_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十八条（节选）　自治区人民代表大会主席团交付常务委员会审议的议案和自治区人民代表大会授权常务委员会审议决定的问题，由主任会议提请常务委员会会议审议、决定。
指定主体实际经办的核对
-/
def check_aff1184042ef_18 : Rule :=
  ⟨"自治区人民代表大会主席团交付常务委员会审议的议案和自治区人民代表大会授权常务委员会审议决定的问题，由", "主任会议", "提请常务委员会会议审议、决定", .routine⟩
theorem rule_aff1184042ef_18 (e : Evidence) :
    completed check_aff1184042ef_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_aff1184042ef_18.scope = .yes ∧
    e.identity check_aff1184042ef_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aff1184042ef_18.office check_aff1184042ef_18.task = .yes ∧
    e.recorded check_aff1184042ef_18.office check_aff1184042ef_18.task = .yes ∧ routeCheck check_aff1184042ef_18.route e = .yes :=
  completed_iff check_aff1184042ef_18 e
example : tests check_aff1184042ef_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十八条（节选）　常务委员会根据年度工作计划听取自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院的专项工作报告。
指定主体实际经办的核对
-/
def check_aff1184042ef_28 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据年度工作计划听取自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院的专项工作报告", .routine⟩
theorem rule_aff1184042ef_28 (e : Evidence) :
    completed check_aff1184042ef_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_aff1184042ef_28.scope = .yes ∧
    e.identity check_aff1184042ef_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aff1184042ef_28.office check_aff1184042ef_28.task = .yes ∧
    e.recorded check_aff1184042ef_28.office check_aff1184042ef_28.task = .yes ∧ routeCheck check_aff1184042ef_28.route e = .yes :=
  completed_iff check_aff1184042ef_28 e
example : tests check_aff1184042ef_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第六条（节选）　基层人民法院对人民调解委员会调解民间纠纷进行业务指导。
指定主体实际经办的核对
-/
def check_ccf5c4647fde_6 : Rule :=
  ⟨"基层人民法院", "基层人民法院", "对人民调解委员会调解民间纠纷进行业务指导", .routine⟩
theorem rule_ccf5c4647fde_6 (e : Evidence) :
    completed check_ccf5c4647fde_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_ccf5c4647fde_6.scope = .yes ∧
    e.identity check_ccf5c4647fde_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ccf5c4647fde_6.office check_ccf5c4647fde_6.task = .yes ∧
    e.recorded check_ccf5c4647fde_6.office check_ccf5c4647fde_6.task = .yes ∧ routeCheck check_ccf5c4647fde_6.route e = .yes :=
  completed_iff check_ccf5c4647fde_6 e
example : tests check_ccf5c4647fde_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第七条（节选）　人民调解员协会等组织依照法律、行政法规及相关规定，为人民调解委员会提供咨询、培训、权益维护等服务，引导、教育、监督会员依法履行人民调解职责，加强行业自律，推动诚信建设，促进行业发展。
指定主体实际经办的核对
-/
def check_ccf5c4647fde_7 : Rule :=
  ⟨"人民调解员协会等组织", "人民调解员协会等组织", "依照法律、行政法规及相关规定，为人民调解委员会提供咨询、培训、权益维护等服务，引导、教育、监督会员依法履行人民调解职责，加强行业自律，推动诚信建设，促进行业发展", .routine⟩
theorem rule_ccf5c4647fde_7 (e : Evidence) :
    completed check_ccf5c4647fde_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_ccf5c4647fde_7.scope = .yes ∧
    e.identity check_ccf5c4647fde_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ccf5c4647fde_7.office check_ccf5c4647fde_7.task = .yes ∧
    e.recorded check_ccf5c4647fde_7.office check_ccf5c4647fde_7.task = .yes ∧ routeCheck check_ccf5c4647fde_7.route e = .yes :=
  completed_iff check_ccf5c4647fde_7 e
example : tests check_ccf5c4647fde_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十条（节选）　村民委员会、居民委员会设立人民调解委员会。
指定主体实际经办的核对
-/
def check_ccf5c4647fde_10 : Rule :=
  ⟨"村民委员会、居民委员会", "村民委员会、居民委员会", "设立人民调解委员会", .routine⟩
theorem rule_ccf5c4647fde_10 (e : Evidence) :
    completed check_ccf5c4647fde_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_ccf5c4647fde_10.scope = .yes ∧
    e.identity check_ccf5c4647fde_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ccf5c4647fde_10.office check_ccf5c4647fde_10.task = .yes ∧
    e.recorded check_ccf5c4647fde_10.office check_ccf5c4647fde_10.task = .yes ∧ routeCheck check_ccf5c4647fde_10.route e = .yes :=
  completed_iff check_ccf5c4647fde_10 e
example : tests check_ccf5c4647fde_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二十二条（节选）　民间纠纷一般由纠纷发生地或者当事人所在地的村民委员会、居民委员会或者单位的人民调解委员会受理。
指定主体实际经办的核对
-/
def check_ccf5c4647fde_22 : Rule :=
  ⟨"民间纠纷一般由", "纠纷发生地或者当事人所在地的村民委员会、居民委员会或者单位的人民调解委员会", "受理", .routine⟩
theorem rule_ccf5c4647fde_22 (e : Evidence) :
    completed check_ccf5c4647fde_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_ccf5c4647fde_22.scope = .yes ∧
    e.identity check_ccf5c4647fde_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ccf5c4647fde_22.office check_ccf5c4647fde_22.task = .yes ∧
    e.recorded check_ccf5c4647fde_22.office check_ccf5c4647fde_22.task = .yes ∧ routeCheck check_ccf5c4647fde_22.route e = .yes :=
  completed_iff check_ccf5c4647fde_22 e
example : tests check_ccf5c4647fde_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十二条（节选）　司法行政部门根据民间纠纷调解工作需要，会同相关主管部门设立人民调解咨询专家库，为人民调解工作提供专业咨询意见和调解建议。
指定主体实际经办的核对
-/
def check_ccf5c4647fde_32 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "根据民间纠纷调解工作需要，会同相关主管部门设立人民调解咨询专家库，为人民调解工作提供专业咨询意见和调解建议", .routine⟩
theorem rule_ccf5c4647fde_32 (e : Evidence) :
    completed check_ccf5c4647fde_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_ccf5c4647fde_32.scope = .yes ∧
    e.identity check_ccf5c4647fde_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ccf5c4647fde_32.office check_ccf5c4647fde_32.task = .yes ∧
    e.recorded check_ccf5c4647fde_32.office check_ccf5c4647fde_32.task = .yes ∧ routeCheck check_ccf5c4647fde_32.route e = .yes :=
  completed_iff check_ccf5c4647fde_32 e
example : tests check_ccf5c4647fde_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十一条（节选）　企业职工代表大会代表的构成和名额由上一级工会提出指导性意见。
指定主体实际经办的核对
-/
def check_aa984d44aca1_11 : Rule :=
  ⟨"企业职工代表大会代表的构成和名额由", "上一级工会", "提出指导性意见", .routine⟩
theorem rule_aa984d44aca1_11 (e : Evidence) :
    completed check_aa984d44aca1_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa984d44aca1_11.scope = .yes ∧
    e.identity check_aa984d44aca1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa984d44aca1_11.office check_aa984d44aca1_11.task = .yes ∧
    e.recorded check_aa984d44aca1_11.office check_aa984d44aca1_11.task = .yes ∧ routeCheck check_aa984d44aca1_11.route e = .yes :=
  completed_iff check_aa984d44aca1_11 e
example : tests check_aa984d44aca1_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十九条（节选）　职工董事、职工监事候选人由企业工会在征求多数职工意见的基础上提名，经职工（代表）大会或其他民主形式选举产生。
指定主体实际经办的核对
-/
def check_aa984d44aca1_29 : Rule :=
  ⟨"职工董事、职工监事候选人由", "企业工会", "在征求多数职工意见的基础上提名，经职工（代表）大会或其他民主形式选举产生", .routine⟩
theorem rule_aa984d44aca1_29 (e : Evidence) :
    completed check_aa984d44aca1_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa984d44aca1_29.scope = .yes ∧
    e.identity check_aa984d44aca1_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa984d44aca1_29.office check_aa984d44aca1_29.task = .yes ∧
    e.recorded check_aa984d44aca1_29.office check_aa984d44aca1_29.task = .yes ∧ routeCheck check_aa984d44aca1_29.route e = .yes :=
  completed_iff check_aa984d44aca1_29 e
example : tests check_aa984d44aca1_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第七条（节选）　自治区人民政府根据工作需要开展营商环境评价。
指定主体实际经办的核对
-/
def check_5c38f80eb4a8_7 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "根据工作需要开展营商环境评价", .routine⟩
theorem rule_5c38f80eb4a8_7 (e : Evidence) :
    completed check_5c38f80eb4a8_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_5c38f80eb4a8_7.scope = .yes ∧
    e.identity check_5c38f80eb4a8_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5c38f80eb4a8_7.office check_5c38f80eb4a8_7.task = .yes ∧
    e.recorded check_5c38f80eb4a8_7.office check_5c38f80eb4a8_7.task = .yes ∧ routeCheck check_5c38f80eb4a8_7.route e = .yes :=
  completed_iff check_5c38f80eb4a8_7 e
example : tests check_5c38f80eb4a8_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十三条（节选）　学校按照相关规定，投保学校责任保险。
指定主体实际经办的核对
-/
def check_d998ad322815_23 : Rule :=
  ⟨"学校", "学校", "按照相关规定，投保学校责任保险", .routine⟩
theorem rule_d998ad322815_23 (e : Evidence) :
    completed check_d998ad322815_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_d998ad322815_23.scope = .yes ∧
    e.identity check_d998ad322815_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d998ad322815_23.office check_d998ad322815_23.task = .yes ∧
    e.recorded check_d998ad322815_23.office check_d998ad322815_23.task = .yes ∧ routeCheck check_d998ad322815_23.route e = .yes :=
  completed_iff check_d998ad322815_23 e
example : tests check_d998ad322815_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十四条（节选）　具体收费办法由自治区人民政府价格主管部门会同有关部门制定。
指定主体共同办理的核对
-/
def check_99fc5d1f9424_34 : Rule :=
  ⟨"具体收费办法由", "自治区人民政府价格主管部门", "会同有关部门制定", .coordination⟩
theorem rule_99fc5d1f9424_34 (e : Evidence) :
    completed check_99fc5d1f9424_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_99fc5d1f9424_34.scope = .yes ∧
    e.identity check_99fc5d1f9424_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_99fc5d1f9424_34.office check_99fc5d1f9424_34.task = .yes ∧
    e.recorded check_99fc5d1f9424_34.office check_99fc5d1f9424_34.task = .yes ∧ routeCheck check_99fc5d1f9424_34.route e = .yes :=
  completed_iff check_99fc5d1f9424_34 e
example : tests check_99fc5d1f9424_34 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十五条（节选）　鼓励中小微企业开展科技成果转化。
指定主体实际经办的核对
-/
def check_5b27dbb86639_15 : Rule :=
  ⟨"鼓励中小微企业", "鼓励中小微企业", "开展科技成果转化", .routine⟩
theorem rule_5b27dbb86639_15 (e : Evidence) :
    completed check_5b27dbb86639_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b27dbb86639_15.scope = .yes ∧
    e.identity check_5b27dbb86639_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b27dbb86639_15.office check_5b27dbb86639_15.task = .yes ∧
    e.recorded check_5b27dbb86639_15.office check_5b27dbb86639_15.task = .yes ∧ routeCheck check_5b27dbb86639_15.route e = .yes :=
  completed_iff check_5b27dbb86639_15 e
example : tests check_5b27dbb86639_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十条（节选）　鼓励企业、高等院校、研究开发机构设立具有独立法人资格的科技中介服务机构。
指定主体实际经办的核对
-/
def check_5b27dbb86639_30 : Rule :=
  ⟨"鼓励企业、高等院校、研究开发机构", "鼓励企业、高等院校、研究开发机构", "设立具有独立法人资格的科技中介服务机构", .routine⟩
theorem rule_5b27dbb86639_30 (e : Evidence) :
    completed check_5b27dbb86639_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b27dbb86639_30.scope = .yes ∧
    e.identity check_5b27dbb86639_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b27dbb86639_30.office check_5b27dbb86639_30.task = .yes ∧
    e.recorded check_5b27dbb86639_30.office check_5b27dbb86639_30.task = .yes ∧ routeCheck check_5b27dbb86639_30.route e = .yes :=
  completed_iff check_5b27dbb86639_30 e
example : tests check_5b27dbb86639_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十三条（节选）　鼓励科技中介服务机构依法开展跨境、跨区域的科技成果转化服务、技术交流合作和技术贸易往来，引进、消化和吸收国内外先进技术和科技成果在自治区内转化。
指定主体实际经办的核对
-/
def check_5b27dbb86639_33 : Rule :=
  ⟨"鼓励科技中介服务机构", "鼓励科技中介服务机构", "依法开展跨境、跨区域的科技成果转化服务、技术交流合作和技术贸易往来，引进、消化和吸收国内外先进技术和科技成果在自治区内转化", .routine⟩
theorem rule_5b27dbb86639_33 (e : Evidence) :
    completed check_5b27dbb86639_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b27dbb86639_33.scope = .yes ∧
    e.identity check_5b27dbb86639_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b27dbb86639_33.office check_5b27dbb86639_33.task = .yes ∧
    e.recorded check_5b27dbb86639_33.office check_5b27dbb86639_33.task = .yes ∧ routeCheck check_5b27dbb86639_33.route e = .yes :=
  completed_iff check_5b27dbb86639_33 e
example : tests check_5b27dbb86639_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十四条（节选）　引导和支持科技中介服务机构依法成立行业协会，为科技中介活动提供信息、培训、咨询等服务。
指定主体实际经办的核对
-/
def check_5b27dbb86639_34 : Rule :=
  ⟨"引导和支持科技中介服务机构", "引导和支持科技中介服务机构", "依法成立行业协会，为科技中介活动提供信息、培训、咨询等服务", .routine⟩
theorem rule_5b27dbb86639_34 (e : Evidence) :
    completed check_5b27dbb86639_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b27dbb86639_34.scope = .yes ∧
    e.identity check_5b27dbb86639_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b27dbb86639_34.office check_5b27dbb86639_34.task = .yes ∧
    e.recorded check_5b27dbb86639_34.office check_5b27dbb86639_34.task = .yes ∧ routeCheck check_5b27dbb86639_34.route e = .yes :=
  completed_iff check_5b27dbb86639_34 e
example : tests check_5b27dbb86639_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十五条（节选）　鼓励企业建立促进科技成果转化的考核体系和奖励分配机制。
指定主体实际经办的核对
-/
def check_5b27dbb86639_35 : Rule :=
  ⟨"鼓励企业", "鼓励企业", "建立促进科技成果转化的考核体系和奖励分配机制", .routine⟩
theorem rule_5b27dbb86639_35 (e : Evidence) :
    completed check_5b27dbb86639_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b27dbb86639_35.scope = .yes ∧
    e.identity check_5b27dbb86639_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b27dbb86639_35.office check_5b27dbb86639_35.task = .yes ∧
    e.recorded check_5b27dbb86639_35.office check_5b27dbb86639_35.task = .yes ∧ routeCheck check_5b27dbb86639_35.route e = .yes :=
  completed_iff check_5b27dbb86639_35 e
example : tests check_5b27dbb86639_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十二条（节选）　鼓励和支持有条件的学校、科研机构等单位在法定节假日、公休日或者寒暑假期间向公众开放内部图书馆、图书室等，提供全民阅读公益服务。
指定主体实际经办的核对
-/
def check_3627bc34ca93_12 : Rule :=
  ⟨"鼓励和支持有条件的学校、科研机构等单位", "鼓励和支持有条件的学校、科研机构等单位", "在法定节假日、公休日或者寒暑假期间向公众开放内部图书馆、图书室等，提供全民阅读公益服务", .routine⟩
theorem rule_3627bc34ca93_12 (e : Evidence) :
    completed check_3627bc34ca93_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_3627bc34ca93_12.scope = .yes ∧
    e.identity check_3627bc34ca93_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3627bc34ca93_12.office check_3627bc34ca93_12.task = .yes ∧
    e.recorded check_3627bc34ca93_12.office check_3627bc34ca93_12.task = .yes ∧ routeCheck check_3627bc34ca93_12.route e = .yes :=
  completed_iff check_3627bc34ca93_12 e
example : tests check_3627bc34ca93_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十七条（节选）　鼓励公民、法人和其他组织依法参与公共文化设施的建设、运营和管理。
指定主体实际经办的核对
-/
def check_c500cf2f13d9_37 : Rule :=
  ⟨"鼓励公民、法人和其他组织", "鼓励公民、法人和其他组织", "依法参与公共文化设施的建设、运营和管理", .routine⟩
theorem rule_c500cf2f13d9_37 (e : Evidence) :
    completed check_c500cf2f13d9_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_c500cf2f13d9_37.scope = .yes ∧
    e.identity check_c500cf2f13d9_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c500cf2f13d9_37.office check_c500cf2f13d9_37.task = .yes ∧
    e.recorded check_c500cf2f13d9_37.office check_c500cf2f13d9_37.task = .yes ∧ routeCheck check_c500cf2f13d9_37.route e = .yes :=
  completed_iff check_c500cf2f13d9_37 e
example : tests check_c500cf2f13d9_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第八条（节选）　公证机构按照统筹规划、合理布局的原则，综合经济社会发展和公证业务需求等情况设立。
指定主体实际经办的核对
-/
def check_84a55c1379d8_8 : Rule :=
  ⟨"公证机构", "公证机构", "按照统筹规划、合理布局的原则，综合经济社会发展和公证业务需求等情况设立", .routine⟩
theorem rule_84a55c1379d8_8 (e : Evidence) :
    completed check_84a55c1379d8_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_84a55c1379d8_8.scope = .yes ∧
    e.identity check_84a55c1379d8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84a55c1379d8_8.office check_84a55c1379d8_8.task = .yes ∧
    e.recorded check_84a55c1379d8_8.office check_84a55c1379d8_8.task = .yes ∧ routeCheck check_84a55c1379d8_8.route e = .yes :=
  completed_iff check_84a55c1379d8_8 e
example : tests check_84a55c1379d8_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十二条（节选）　支持公证机构依法在人民法院调解、取证、送达、保全、执行等环节提供公证法律服务。
指定主体实际经办的核对
-/
def check_84a55c1379d8_12 : Rule :=
  ⟨"支持公证机构", "支持公证机构", "依法在人民法院调解、取证、送达、保全、执行等环节提供公证法律服务", .routine⟩
theorem rule_84a55c1379d8_12 (e : Evidence) :
    completed check_84a55c1379d8_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_84a55c1379d8_12.scope = .yes ∧
    e.identity check_84a55c1379d8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84a55c1379d8_12.office check_84a55c1379d8_12.task = .yes ∧
    e.recorded check_84a55c1379d8_12.office check_84a55c1379d8_12.task = .yes ∧ routeCheck check_84a55c1379d8_12.route e = .yes :=
  completed_iff check_84a55c1379d8_12 e
example : tests check_84a55c1379d8_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十六条（节选）　公证机构按照规定向当事人收取公证费。
指定主体实际经办的核对
-/
def check_84a55c1379d8_16 : Rule :=
  ⟨"公证机构", "公证机构", "按照规定向当事人收取公证费", .routine⟩
theorem rule_84a55c1379d8_16 (e : Evidence) :
    completed check_84a55c1379d8_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_84a55c1379d8_16.scope = .yes ∧
    e.identity check_84a55c1379d8_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84a55c1379d8_16.office check_84a55c1379d8_16.task = .yes ∧
    e.recorded check_84a55c1379d8_16.office check_84a55c1379d8_16.task = .yes ∧ routeCheck check_84a55c1379d8_16.route e = .yes :=
  completed_iff check_84a55c1379d8_16 e
example : tests check_84a55c1379d8_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十八条（节选）　公证机构依法参加公证执业责任保险。
指定主体实际经办的核对
-/
def check_84a55c1379d8_18 : Rule :=
  ⟨"公证机构", "公证机构", "依法参加公证执业责任保险", .routine⟩
theorem rule_84a55c1379d8_18 (e : Evidence) :
    completed check_84a55c1379d8_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_84a55c1379d8_18.scope = .yes ∧
    e.identity check_84a55c1379d8_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84a55c1379d8_18.office check_84a55c1379d8_18.task = .yes ∧
    e.recorded check_84a55c1379d8_18.office check_84a55c1379d8_18.task = .yes ∧ routeCheck check_84a55c1379d8_18.route e = .yes :=
  completed_iff check_84a55c1379d8_18 e
example : tests check_84a55c1379d8_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三十二条（节选）　新建、改建公路施工期间建筑控制区的管理，由承建方、公路管理机构与沿线市、县、乡人民政府共同负责。
指定主体共同办理的核对
-/
def check_1db3dfbe6d54_32 : Rule :=
  ⟨"新建、改建公路施工期间建筑控制区的管理，由", "承建方、公路管理机构与沿线市、县、乡人民政府", "共同负责", .coordination⟩
theorem rule_1db3dfbe6d54_32 (e : Evidence) :
    completed check_1db3dfbe6d54_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_1db3dfbe6d54_32.scope = .yes ∧
    e.identity check_1db3dfbe6d54_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1db3dfbe6d54_32.office check_1db3dfbe6d54_32.task = .yes ∧
    e.recorded check_1db3dfbe6d54_32.office check_1db3dfbe6d54_32.task = .yes ∧ routeCheck check_1db3dfbe6d54_32.route e = .yes :=
  completed_iff check_1db3dfbe6d54_32 e
example : tests check_1db3dfbe6d54_32 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十八条（节选）　公路路产补偿费收费项目和收费标准，由自治区财政、物价部门会同自治区交通行政管理部门制定。
指定主体共同办理的核对
-/
def check_1db3dfbe6d54_48 : Rule :=
  ⟨"公路路产补偿费收费项目和收费标准，由", "自治区财政、物价部门", "会同自治区交通行政管理部门制定", .coordination⟩
theorem rule_1db3dfbe6d54_48 (e : Evidence) :
    completed check_1db3dfbe6d54_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_1db3dfbe6d54_48.scope = .yes ∧
    e.identity check_1db3dfbe6d54_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1db3dfbe6d54_48.office check_1db3dfbe6d54_48.task = .yes ∧
    e.recorded check_1db3dfbe6d54_48.office check_1db3dfbe6d54_48.task = .yes ∧ routeCheck check_1db3dfbe6d54_48.route e = .yes :=
  completed_iff check_1db3dfbe6d54_48 e
example : tests check_1db3dfbe6d54_48 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第三条（节选）　自然保护区管理机构按照工作职责，负责自然保护区的保护和管理工作。
指定主体实际经办的核对
-/
def check_e8e069265bd5_3 : Rule :=
  ⟨"自然保护区管理机构", "自然保护区管理机构", "按照工作职责，负责自然保护区的保护和管理工作", .routine⟩
theorem rule_e8e069265bd5_3 (e : Evidence) :
    completed check_e8e069265bd5_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_e8e069265bd5_3.scope = .yes ∧
    e.identity check_e8e069265bd5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e8e069265bd5_3.office check_e8e069265bd5_3.task = .yes ∧
    e.recorded check_e8e069265bd5_3.office check_e8e069265bd5_3.task = .yes ∧ routeCheck check_e8e069265bd5_3.route e = .yes :=
  completed_iff check_e8e069265bd5_3 e
example : tests check_e8e069265bd5_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第十条（节选）　县道、乡道的命名和编号，由自治区人民政府交通运输主管部门按照国家有关规定确定。
指定主体实际经办的核对
-/
def check_3fc55f51e8dd_10 : Rule :=
  ⟨"县道、乡道的命名和编号，由", "自治区人民政府交通运输主管部门", "按照国家有关规定确定", .routine⟩
theorem rule_3fc55f51e8dd_10 (e : Evidence) :
    completed check_3fc55f51e8dd_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_3fc55f51e8dd_10.scope = .yes ∧
    e.identity check_3fc55f51e8dd_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3fc55f51e8dd_10.office check_3fc55f51e8dd_10.task = .yes ∧
    e.recorded check_3fc55f51e8dd_10.office check_3fc55f51e8dd_10.task = .yes ∧ routeCheck check_3fc55f51e8dd_10.route e = .yes :=
  completed_iff check_3fc55f51e8dd_10 e
example : tests check_3fc55f51e8dd_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第十八条（节选）　承包合同的无效，由人民法院或者承包合同仲裁机构确认。
指定主体实际经办的核对
-/
def check_5a3e4f3f5065_18 : Rule :=
  ⟨"承包合同的无效，由", "人民法院或者承包合同仲裁机构", "确认", .routine⟩
theorem rule_5a3e4f3f5065_18 (e : Evidence) :
    completed check_5a3e4f3f5065_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a3e4f3f5065_18.scope = .yes ∧
    e.identity check_5a3e4f3f5065_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a3e4f3f5065_18.office check_5a3e4f3f5065_18.task = .yes ∧
    e.recorded check_5a3e4f3f5065_18.office check_5a3e4f3f5065_18.task = .yes ∧ routeCheck check_5a3e4f3f5065_18.route e = .yes :=
  completed_iff check_5a3e4f3f5065_18 e
example : tests check_5a3e4f3f5065_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十一条（节选）　实施人力资源调查统计和就业、失业登记制度，具体办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_5f8ced0e476d_21 : Rule :=
  ⟨"实施人力资源调查统计和就业、失业登记制度，具体办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_5f8ced0e476d_21 (e : Evidence) :
    completed check_5f8ced0e476d_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_5f8ced0e476d_21.scope = .yes ∧
    e.identity check_5f8ced0e476d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5f8ced0e476d_21.office check_5f8ced0e476d_21.task = .yes ∧
    e.recorded check_5f8ced0e476d_21.office check_5f8ced0e476d_21.task = .yes ∧ routeCheck check_5f8ced0e476d_21.route e = .yes :=
  completed_iff check_5f8ced0e476d_21 e
example : tests check_5f8ced0e476d_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十七条（节选）　自治区人民政府司法行政部门建立司法鉴定专家库，组织开展司法鉴定专家评审、质量评估和专家咨询等工作。
指定主体实际经办的核对
-/
def check_9325cd749710_37 : Rule :=
  ⟨"自治区人民政府司法行政部门", "自治区人民政府司法行政部门", "建立司法鉴定专家库，组织开展司法鉴定专家评审、质量评估和专家咨询等工作", .routine⟩
theorem rule_9325cd749710_37 (e : Evidence) :
    completed check_9325cd749710_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_9325cd749710_37.scope = .yes ∧
    e.identity check_9325cd749710_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9325cd749710_37.office check_9325cd749710_37.task = .yes ∧
    e.recorded check_9325cd749710_37.office check_9325cd749710_37.task = .yes ∧ routeCheck check_9325cd749710_37.route e = .yes :=
  completed_iff check_9325cd749710_37 e
example : tests check_9325cd749710_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十一条（节选）　司法鉴定的收费标准由自治区人民政府价格主管部门会同自治区人民政府司法行政部门制定。
指定主体共同办理的核对
-/
def check_9325cd749710_41 : Rule :=
  ⟨"司法鉴定的收费标准由", "自治区人民政府价格主管部门", "会同自治区人民政府司法行政部门制定", .coordination⟩
theorem rule_9325cd749710_41 (e : Evidence) :
    completed check_9325cd749710_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_9325cd749710_41.scope = .yes ∧
    e.identity check_9325cd749710_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9325cd749710_41.office check_9325cd749710_41.task = .yes ∧
    e.recorded check_9325cd749710_41.office check_9325cd749710_41.task = .yes ∧ routeCheck check_9325cd749710_41.route e = .yes :=
  completed_iff check_9325cd749710_41 e
example : tests check_9325cd749710_41 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第十二条（节选）　两个以上的制定机关联合制定的规范性文件，由牵头制定机关负责报送备案。
指定主体实际经办的核对
-/
def check_3643bcdc3a72_12 : Rule :=
  ⟨"两个以上的制定机关联合制定的规范性文件，由", "牵头制定机关", "负责报送备案", .routine⟩
theorem rule_3643bcdc3a72_12 (e : Evidence) :
    completed check_3643bcdc3a72_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_3643bcdc3a72_12.scope = .yes ∧
    e.identity check_3643bcdc3a72_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3643bcdc3a72_12.office check_3643bcdc3a72_12.task = .yes ∧
    e.recorded check_3643bcdc3a72_12.office check_3643bcdc3a72_12.task = .yes ∧ routeCheck check_3643bcdc3a72_12.route e = .yes :=
  completed_iff check_3643bcdc3a72_12 e
example : tests check_3643bcdc3a72_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第十九条（节选）　备案审查工作机构、有关专门委员会、工作委员会对备案登记的规范性文件进行主动审查，提出意见。
指定主体实际经办的核对
-/
def check_3643bcdc3a72_19 : Rule :=
  ⟨"备案审查工作机构、有关专门委员会、工作委员会", "备案审查工作机构、有关专门委员会、工作委员会", "对备案登记的规范性文件进行主动审查，提出意见", .routine⟩
theorem rule_3643bcdc3a72_19 (e : Evidence) :
    completed check_3643bcdc3a72_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_3643bcdc3a72_19.scope = .yes ∧
    e.identity check_3643bcdc3a72_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3643bcdc3a72_19.office check_3643bcdc3a72_19.task = .yes ∧
    e.recorded check_3643bcdc3a72_19.office check_3643bcdc3a72_19.task = .yes ∧ routeCheck check_3643bcdc3a72_19.route e = .yes :=
  completed_iff check_3643bcdc3a72_19 e
example : tests check_3643bcdc3a72_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二十一条（节选）　对有关机关通过备案审查衔接联动机制移送的规范性文件，由备案审查工作机构进行审查。
指定主体实际经办的核对
-/
def check_3643bcdc3a72_21 : Rule :=
  ⟨"对有关机关通过备案审查衔接联动机制移送的规范性文件，由", "备案审查工作机构", "进行审查", .routine⟩
theorem rule_3643bcdc3a72_21 (e : Evidence) :
    completed check_3643bcdc3a72_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_3643bcdc3a72_21.scope = .yes ∧
    e.identity check_3643bcdc3a72_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3643bcdc3a72_21.office check_3643bcdc3a72_21.task = .yes ∧
    e.recorded check_3643bcdc3a72_21.office check_3643bcdc3a72_21.task = .yes ∧ routeCheck check_3643bcdc3a72_21.route e = .yes :=
  completed_iff check_3643bcdc3a72_21 e
example : tests check_3643bcdc3a72_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十一条（节选）　经沟通协调仍不能形成一致意见的，由备案审查工作机构报请本级人大常委会主任会议决定。
指定主体实际经办的核对
-/
def check_3643bcdc3a72_31 : Rule :=
  ⟨"经沟通协调仍不能形成一致意见的，由", "备案审查工作机构", "报请本级人大常委会主任会议决定", .routine⟩
theorem rule_3643bcdc3a72_31 (e : Evidence) :
    completed check_3643bcdc3a72_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_3643bcdc3a72_31.scope = .yes ∧
    e.identity check_3643bcdc3a72_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3643bcdc3a72_31.office check_3643bcdc3a72_31.task = .yes ∧
    e.recorded check_3643bcdc3a72_31.office check_3643bcdc3a72_31.task = .yes ∧ routeCheck check_3643bcdc3a72_31.route e = .yes :=
  completed_iff check_3643bcdc3a72_31 e
example : tests check_3643bcdc3a72_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十二条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院向人大常委会书面提出审查要求的，由备案审查工作机构、有关专门委员会、工作委员会按照职责分工进行审查、提出意见。
指定主体实际经办的核对
-/
def check_3643bcdc3a72_32 : Rule :=
  ⟨"县级以上人民政府、监察委员会、人民法院、人民检察院向人大常委会书面提出审查要求的，由", "备案审查工作机构、有关专门委员会、工作委员会", "按照职责分工进行审查、提出意见", .routine⟩
theorem rule_3643bcdc3a72_32 (e : Evidence) :
    completed check_3643bcdc3a72_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_3643bcdc3a72_32.scope = .yes ∧
    e.identity check_3643bcdc3a72_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3643bcdc3a72_32.office check_3643bcdc3a72_32.task = .yes ∧
    e.recorded check_3643bcdc3a72_32.office check_3643bcdc3a72_32.task = .yes ∧ routeCheck check_3643bcdc3a72_32.route e = .yes :=
  completed_iff check_3643bcdc3a72_32 e
example : tests check_3643bcdc3a72_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十六条（节选）　经主任会议研究，认为需要修改或者废止的，由备案审查工作机构向制定机关出具书面审查意见。
指定主体实际经办的核对
-/
def check_3643bcdc3a72_36 : Rule :=
  ⟨"经主任会议研究，认为需要修改或者废止的，由", "备案审查工作机构", "向制定机关出具书面审查意见", .routine⟩
theorem rule_3643bcdc3a72_36 (e : Evidence) :
    completed check_3643bcdc3a72_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_3643bcdc3a72_36.scope = .yes ∧
    e.identity check_3643bcdc3a72_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3643bcdc3a72_36.office check_3643bcdc3a72_36.task = .yes ∧
    e.recorded check_3643bcdc3a72_36.office check_3643bcdc3a72_36.task = .yes ∧ routeCheck check_3643bcdc3a72_36.route e = .yes :=
  completed_iff check_3643bcdc3a72_36 e
example : tests check_3643bcdc3a72_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第四十九条（节选）　自治区监察委员会、高级人民法院、人民检察院依照法定权限确定本系统规范性文件的制定主体清单。
指定主体实际经办的核对
-/
def check_3643bcdc3a72_49 : Rule :=
  ⟨"自治区监察委员会、高级人民法院、人民检察院", "自治区监察委员会、高级人民法院、人民检察院", "依照法定权限确定本系统规范性文件的制定主体清单", .routine⟩
theorem rule_3643bcdc3a72_49 (e : Evidence) :
    completed check_3643bcdc3a72_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_3643bcdc3a72_49.scope = .yes ∧
    e.identity check_3643bcdc3a72_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3643bcdc3a72_49.office check_3643bcdc3a72_49.task = .yes ∧
    e.recorded check_3643bcdc3a72_49.office check_3643bcdc3a72_49.task = .yes ∧ routeCheck check_3643bcdc3a72_49.route e = .yes :=
  completed_iff check_3643bcdc3a72_49 e
example : tests check_3643bcdc3a72_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第六条（节选）　生态环境主管部门对本行政区域内的固体废物污染环境防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_81eb94a0b204_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内的固体废物污染环境防治工作实施统一监督管理", .routine⟩
theorem rule_81eb94a0b204_6 (e : Evidence) :
    completed check_81eb94a0b204_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_81eb94a0b204_6.scope = .yes ∧
    e.identity check_81eb94a0b204_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81eb94a0b204_6.office check_81eb94a0b204_6.task = .yes ∧
    e.recorded check_81eb94a0b204_6.office check_81eb94a0b204_6.task = .yes ∧ routeCheck check_81eb94a0b204_6.route e = .yes :=
  completed_iff check_81eb94a0b204_6 e
example : tests check_81eb94a0b204_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十五条（节选）　国土空间相关专项规划修改，由组织编制机关按照原审批程序报批。
指定主体实际经办的核对
-/
def check_2621b1950e60_25 : Rule :=
  ⟨"国土空间相关专项规划修改，由", "组织", "编制机关按照原审批程序报批", .routine⟩
theorem rule_2621b1950e60_25 (e : Evidence) :
    completed check_2621b1950e60_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_2621b1950e60_25.scope = .yes ∧
    e.identity check_2621b1950e60_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2621b1950e60_25.office check_2621b1950e60_25.task = .yes ∧
    e.recorded check_2621b1950e60_25.office check_2621b1950e60_25.task = .yes ∧ routeCheck check_2621b1950e60_25.route e = .yes :=
  completed_iff check_2621b1950e60_25 e
example : tests check_2621b1950e60_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十八条（节选）　组织实施国土综合整治，促进耕地保护，推进土地节约集约利用，改善乡村生态环境和生产生活条件。
指定主体实际经办的核对
-/
def check_2621b1950e60_38 : Rule :=
  ⟨"组织", "组织", "实施国土综合整治，促进耕地保护，推进土地节约集约利用，改善乡村生态环境和生产生活条件", .routine⟩
theorem rule_2621b1950e60_38 (e : Evidence) :
    completed check_2621b1950e60_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_2621b1950e60_38.scope = .yes ∧
    e.identity check_2621b1950e60_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2621b1950e60_38.office check_2621b1950e60_38.task = .yes ∧
    e.recorded check_2621b1950e60_38.office check_2621b1950e60_38.task = .yes ∧ routeCheck check_2621b1950e60_38.route e = .yes :=
  completed_iff check_2621b1950e60_38 e
example : tests check_2621b1950e60_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十五条（节选）　设区的市、县（市）人民政府对本行政区域的挖沙、采石、建窑、建坟、取土、垃圾填埋等用地实行统一管理。
指定主体实际经办的核对
-/
def check_ff1f1d0a0ad6_35 : Rule :=
  ⟨"设区的市、县（市）人民政府", "设区的市、县（市）人民政府", "对本行政区域的挖沙、采石、建窑、建坟、取土、垃圾填埋等用地实行统一管理", .routine⟩
theorem rule_ff1f1d0a0ad6_35 (e : Evidence) :
    completed check_ff1f1d0a0ad6_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff1f1d0a0ad6_35.scope = .yes ∧
    e.identity check_ff1f1d0a0ad6_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff1f1d0a0ad6_35.office check_ff1f1d0a0ad6_35.task = .yes ∧
    e.recorded check_ff1f1d0a0ad6_35.office check_ff1f1d0a0ad6_35.task = .yes ∧ routeCheck check_ff1f1d0a0ad6_35.route e = .yes :=
  completed_iff check_ff1f1d0a0ad6_35 e
example : tests check_ff1f1d0a0ad6_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十四条（节选）　对个别未签订征地补偿安置协议的，由实施征收的人民政府依据征地补偿安置方案和征地补偿登记结果及时作出征地补偿安置决定，并依法组织实施。
指定主体实际经办的核对
-/
def check_ff1f1d0a0ad6_44 : Rule :=
  ⟨"对个别未签订征地补偿安置协议的，由", "实施征收的人民政府", "依据征地补偿安置方案和征地补偿登记结果及时作出征地补偿安置决定，并依法组织实施", .routine⟩
theorem rule_ff1f1d0a0ad6_44 (e : Evidence) :
    completed check_ff1f1d0a0ad6_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff1f1d0a0ad6_44.scope = .yes ∧
    e.identity check_ff1f1d0a0ad6_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff1f1d0a0ad6_44.office check_ff1f1d0a0ad6_44.task = .yes ∧
    e.recorded check_ff1f1d0a0ad6_44.office check_ff1f1d0a0ad6_44.task = .yes ∧ routeCheck check_ff1f1d0a0ad6_44.route e = .yes :=
  completed_iff check_ff1f1d0a0ad6_44 e
example : tests check_ff1f1d0a0ad6_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十九条（节选）　以租赁方式供应国有建设用地的，由设区的市、县（市）人民政府统一组织，自然资源主管部门负责具体实施，参照国有土地使用权出让程序，通过招标、拍卖、挂牌或者协议等公开方式确定国有建设用地承租人，并签订国有土地租赁合同。
指定主体实际经办的核对
-/
def check_ff1f1d0a0ad6_49 : Rule :=
  ⟨"以租赁方式供应国有建设用地的，由", "设区的市、县（市）人民政府", "统一组织，自然资源主管部门负责具体实施，参照国有土地使用权出让程序，通过招标、拍卖、挂牌或者协议等公开方式确定国有建设用地承租人，并签订国有土地租赁合同", .routine⟩
theorem rule_ff1f1d0a0ad6_49 (e : Evidence) :
    completed check_ff1f1d0a0ad6_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff1f1d0a0ad6_49.scope = .yes ∧
    e.identity check_ff1f1d0a0ad6_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff1f1d0a0ad6_49.office check_ff1f1d0a0ad6_49.task = .yes ∧
    e.recorded check_ff1f1d0a0ad6_49.office check_ff1f1d0a0ad6_49.task = .yes ∧ routeCheck check_ff1f1d0a0ad6_49.route e = .yes :=
  completed_iff check_ff1f1d0a0ad6_49 e
example : tests check_ff1f1d0a0ad6_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第五条（节选）　生态环境主管部门对本行政区域内土壤污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_92d345c53998_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内土壤污染防治工作实施统一监督管理", .routine⟩
theorem rule_92d345c53998_5 (e : Evidence) :
    completed check_92d345c53998_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_92d345c53998_5.scope = .yes ∧
    e.identity check_92d345c53998_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_92d345c53998_5.office check_92d345c53998_5.task = .yes ∧
    e.recorded check_92d345c53998_5.office check_92d345c53998_5.task = .yes ∧ routeCheck check_92d345c53998_5.route e = .yes :=
  completed_iff check_92d345c53998_5 e
example : tests check_92d345c53998_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第七条（节选）　自治区人民政府按照国家规定设立自治区土壤污染防治基金，主要用于农用地土壤污染防治和土壤污染责任人或者土地使用权人无法认定的土壤污染风险管控和修复，以及自治区人民政府规定的其他土壤污染防治事项。
指定主体实际经办的核对
-/
def check_92d345c53998_7 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "按照国家规定设立自治区土壤污染防治基金，主要用于农用地土壤污染防治和土壤污染责任人或者土地使用权人无法认定的土壤污染风险管控和修复，以及自治区人民政府规定的其他土壤污染防治事项", .routine⟩
theorem rule_92d345c53998_7 (e : Evidence) :
    completed check_92d345c53998_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_92d345c53998_7.scope = .yes ∧
    e.identity check_92d345c53998_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_92d345c53998_7.office check_92d345c53998_7.task = .yes ∧
    e.recorded check_92d345c53998_7.office check_92d345c53998_7.task = .yes ∧ routeCheck check_92d345c53998_7.route e = .yes :=
  completed_iff check_92d345c53998_7 e
example : tests check_92d345c53998_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第八条（节选）　鼓励有条件的学校开展土壤环境保护专业技术教育。
指定主体实际经办的核对
-/
def check_92d345c53998_8 : Rule :=
  ⟨"鼓励有条件的学校", "鼓励有条件的学校", "开展土壤环境保护专业技术教育", .routine⟩
theorem rule_92d345c53998_8 (e : Evidence) :
    completed check_92d345c53998_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_92d345c53998_8.scope = .yes ∧
    e.identity check_92d345c53998_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_92d345c53998_8.office check_92d345c53998_8.task = .yes ∧
    e.recorded check_92d345c53998_8.office check_92d345c53998_8.task = .yes ∧ routeCheck check_92d345c53998_8.route e = .yes :=
  completed_iff check_92d345c53998_8 e
example : tests check_92d345c53998_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十四条（节选）　自治区级储备粮保管费用补贴及贷款利息由自治区财政按季预拨，年终进行结算。
指定主体实际经办的核对
-/
def check_1fdda9137c3d_24 : Rule :=
  ⟨"自治区级储备粮保管费用补贴及贷款利息由", "自治区财政", "按季预拨，年终进行结算", .routine⟩
theorem rule_1fdda9137c3d_24 (e : Evidence) :
    completed check_1fdda9137c3d_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_1fdda9137c3d_24.scope = .yes ∧
    e.identity check_1fdda9137c3d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1fdda9137c3d_24.office check_1fdda9137c3d_24.task = .yes ∧
    e.recorded check_1fdda9137c3d_24.office check_1fdda9137c3d_24.task = .yes ∧ routeCheck check_1fdda9137c3d_24.route e = .yes :=
  completed_iff check_1fdda9137c3d_24 e
example : tests check_1fdda9137c3d_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十条（节选）　轮换费用补贴由本级财政部门按照轮换计划预拨和验收结算。
指定主体实际经办的核对
-/
def check_1fdda9137c3d_30 : Rule :=
  ⟨"轮换费用补贴由", "本级财政部门", "按照轮换计划预拨和验收结算", .routine⟩
theorem rule_1fdda9137c3d_30 (e : Evidence) :
    completed check_1fdda9137c3d_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_1fdda9137c3d_30.scope = .yes ∧
    e.identity check_1fdda9137c3d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1fdda9137c3d_30.office check_1fdda9137c3d_30.task = .yes ∧
    e.recorded check_1fdda9137c3d_30.office check_1fdda9137c3d_30.task = .yes ∧ routeCheck check_1fdda9137c3d_30.route e = .yes :=
  completed_iff check_1fdda9137c3d_30 e
example : tests check_1fdda9137c3d_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十六条（节选）　房地产开发项目转让和商品房销售价格，由当事人协商议定。
指定主体实际经办的核对
-/
def check_e556c6cd0450_36 : Rule :=
  ⟨"房地产开发项目转让和商品房销售价格，由", "当事人", "协商议定", .routine⟩
theorem rule_e556c6cd0450_36 (e : Evidence) :
    completed check_e556c6cd0450_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_e556c6cd0450_36.scope = .yes ∧
    e.identity check_e556c6cd0450_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e556c6cd0450_36.office check_e556c6cd0450_36.task = .yes ∧
    e.recorded check_e556c6cd0450_36.office check_e556c6cd0450_36.task = .yes ∧ routeCheck check_e556c6cd0450_36.route e = .yes :=
  completed_iff check_e556c6cd0450_36 e
example : tests check_e556c6cd0450_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十条（节选）　具体办法由自治区人民政府另行制定。
指定主体实际经办的核对
-/
def check_e556c6cd0450_40 : Rule :=
  ⟨"具体办法由", "自治区人民政府", "另行制定", .routine⟩
theorem rule_e556c6cd0450_40 (e : Evidence) :
    completed check_e556c6cd0450_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_e556c6cd0450_40.scope = .yes ∧
    e.identity check_e556c6cd0450_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e556c6cd0450_40.office check_e556c6cd0450_40.task = .yes ∧
    e.recorded check_e556c6cd0450_40.office check_e556c6cd0450_40.task = .yes ∧ routeCheck check_e556c6cd0450_40.route e = .yes :=
  completed_iff check_e556c6cd0450_40 e
example : tests check_e556c6cd0450_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第六条（节选）　自治区人民政府住房城乡建设主管部门负责全区地下管线工作的综合监督管理。
指定主体实际经办的核对
-/
def check_fbf0b50c0bdb_6 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", "自治区人民政府住房城乡建设主管部门", "负责全区地下管线工作的综合监督管理", .routine⟩
theorem rule_fbf0b50c0bdb_6 (e : Evidence) :
    completed check_fbf0b50c0bdb_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_fbf0b50c0bdb_6.scope = .yes ∧
    e.identity check_fbf0b50c0bdb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fbf0b50c0bdb_6.office check_fbf0b50c0bdb_6.task = .yes ∧
    e.recorded check_fbf0b50c0bdb_6.office check_fbf0b50c0bdb_6.task = .yes ∧ routeCheck check_fbf0b50c0bdb_6.route e = .yes :=
  completed_iff check_fbf0b50c0bdb_6 e
example : tests check_fbf0b50c0bdb_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第五条（节选）　自治区人民政府对设区的市和县（市、区）大气环境质量改善目标、大气污染防治重点任务完成情况实行考核。
指定主体实际经办的核对
-/
def check_693667c12bda_5 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "对设区的市和县（市、区）大气环境质量改善目标、大气污染防治重点任务完成情况实行考核", .routine⟩
theorem rule_693667c12bda_5 (e : Evidence) :
    completed check_693667c12bda_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_693667c12bda_5.scope = .yes ∧
    e.identity check_693667c12bda_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_693667c12bda_5.office check_693667c12bda_5.task = .yes ∧
    e.recorded check_693667c12bda_5.office check_693667c12bda_5.task = .yes ∧ routeCheck check_693667c12bda_5.route e = .yes :=
  completed_iff check_693667c12bda_5 e
example : tests check_693667c12bda_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十四条（节选）　自治区人民政府组织自治区生态环境主管部门、市场监督管理部门，根据大气环境质量状况制定严于国家标准的恶臭污染物排放地方标准。
指定主体实际经办的核对
-/
def check_693667c12bda_14 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "组织自治区生态环境主管部门、市场监督管理部门，根据大气环境质量状况制定严于国家标准的恶臭污染物排放地方标准", .routine⟩
theorem rule_693667c12bda_14 (e : Evidence) :
    completed check_693667c12bda_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_693667c12bda_14.scope = .yes ∧
    e.identity check_693667c12bda_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_693667c12bda_14.office check_693667c12bda_14.task = .yes ∧
    e.recorded check_693667c12bda_14.office check_693667c12bda_14.task = .yes ∧ routeCheck check_693667c12bda_14.route e = .yes :=
  completed_iff check_693667c12bda_14 e
example : tests check_693667c12bda_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十七条（节选）　自治区人民政府生态环境主管部门会同有关部门对环境污染问题突出、防治工作不力、群众反映强烈的地区，约谈县级以上人民政府及其有关部门主要负责人，要求其采取有效措施及时整改。
指定主体共同办理的核对
-/
def check_693667c12bda_37 : Rule :=
  ⟨"自治区人民政府生态环境主管部门", "自治区人民政府生态环境主管部门", "会同有关部门对环境污染问题突出、防治工作不力、群众反映强烈的地区，约谈县级以上人民政府及其有关部门主要负责人，要求其采取有效措施及时整改", .coordination⟩
theorem rule_693667c12bda_37 (e : Evidence) :
    completed check_693667c12bda_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_693667c12bda_37.scope = .yes ∧
    e.identity check_693667c12bda_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_693667c12bda_37.office check_693667c12bda_37.task = .yes ∧
    e.recorded check_693667c12bda_37.office check_693667c12bda_37.task = .yes ∧ routeCheck check_693667c12bda_37.route e = .yes :=
  completed_iff check_693667c12bda_37 e
example : tests check_693667c12bda_37 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十二条（节选）　鼓励和支持乳制品生产企业开展精深加工，改造提升生产设备和加工工艺，加强产品创新研发，开发生产配方乳粉、奶油、蛋白粉、奶酪等高品质、高附加值的乳制品，优化乳制品结构，满足市场多元化需求。
指定主体实际经办的核对
-/
def check_ebafe9aca48f_32 : Rule :=
  ⟨"鼓励和支持乳制品生产企业", "鼓励和支持乳制品生产企业", "开展精深加工，改造提升生产设备和加工工艺，加强产品创新研发，开发生产配方乳粉、奶油、蛋白粉、奶酪等高品质、高附加值的乳制品，优化乳制品结构，满足市场多元化需求", .routine⟩
theorem rule_ebafe9aca48f_32 (e : Evidence) :
    completed check_ebafe9aca48f_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_ebafe9aca48f_32.scope = .yes ∧
    e.identity check_ebafe9aca48f_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ebafe9aca48f_32.office check_ebafe9aca48f_32.task = .yes ∧
    e.recorded check_ebafe9aca48f_32.office check_ebafe9aca48f_32.task = .yes ∧ routeCheck check_ebafe9aca48f_32.route e = .yes :=
  completed_iff check_ebafe9aca48f_32 e
example : tests check_ebafe9aca48f_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四条（节选）　各级人民政府领导本行政区域内的妇女权益保障工作，建立健全妇女权益保障的各项政策措施，保障妇女在政治、经济、文化教育、社会和家庭等各方面享有与男性平等的权利。
指定主体实际经办的核对
-/
def check_16696bd43dac_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的妇女权益保障工作，建立健全妇女权益保障的各项政策措施，保障妇女在政治、经济、文化教育、社会和家庭等各方面享有与男性平等的权利", .routine⟩
theorem rule_16696bd43dac_4 (e : Evidence) :
    completed check_16696bd43dac_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_16696bd43dac_4.scope = .yes ∧
    e.identity check_16696bd43dac_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_16696bd43dac_4.office check_16696bd43dac_4.task = .yes ∧
    e.recorded check_16696bd43dac_4.office check_16696bd43dac_4.task = .yes ∧ routeCheck check_16696bd43dac_4.route e = .yes :=
  completed_iff check_16696bd43dac_4 e
example : tests check_16696bd43dac_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十一条（节选）　鼓励单位和组织对获得“三八红旗手”等荣誉称号的妇女给予奖励。
指定主体实际经办的核对
-/
def check_16696bd43dac_11 : Rule :=
  ⟨"鼓励单位和组织", "鼓励单位和组织", "对获得“三八红旗手”等荣誉称号的妇女给予奖励", .routine⟩
theorem rule_16696bd43dac_11 (e : Evidence) :
    completed check_16696bd43dac_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_16696bd43dac_11.scope = .yes ∧
    e.identity check_16696bd43dac_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_16696bd43dac_11.office check_16696bd43dac_11.task = .yes ∧
    e.recorded check_16696bd43dac_11.office check_16696bd43dac_11.task = .yes ∧ routeCheck check_16696bd43dac_11.route e = .yes :=
  completed_iff check_16696bd43dac_11 e
example : tests check_16696bd43dac_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第八条（节选）　生产经营单位其他负责人对分管业务范围内的安全生产工作负责。
指定主体实际经办的核对
-/
def check_8f7023be3ad0_8 : Rule :=
  ⟨"生产经营单位其他负责人", "生产经营单位其他负责人", "对分管业务范围内的安全生产工作负责", .routine⟩
theorem rule_8f7023be3ad0_8 (e : Evidence) :
    completed check_8f7023be3ad0_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_8f7023be3ad0_8.scope = .yes ∧
    e.identity check_8f7023be3ad0_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8f7023be3ad0_8.office check_8f7023be3ad0_8.task = .yes ∧
    e.recorded check_8f7023be3ad0_8.office check_8f7023be3ad0_8.task = .yes ∧ routeCheck check_8f7023be3ad0_8.route e = .yes :=
  completed_iff check_8f7023be3ad0_8 e
example : tests check_8f7023be3ad0_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第十五条（节选）　鼓励生产经营单位制定并执行严于国家标准、行业标准的企业标准，积极参与制定国家标准、行业标准、地方标准和团体标准，创建国际标准，推动标准和规则互认。
指定主体实际经办的核对
-/
def check_8f7023be3ad0_15 : Rule :=
  ⟨"鼓励生产经营单位", "鼓励生产经营单位", "制定并执行严于国家标准、行业标准的企业标准，积极参与制定国家标准、行业标准、地方标准和团体标准，创建国际标准，推动标准和规则互认", .routine⟩
theorem rule_8f7023be3ad0_15 (e : Evidence) :
    completed check_8f7023be3ad0_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_8f7023be3ad0_15.scope = .yes ∧
    e.identity check_8f7023be3ad0_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8f7023be3ad0_15.office check_8f7023be3ad0_15.task = .yes ∧
    e.recorded check_8f7023be3ad0_15.office check_8f7023be3ad0_15.task = .yes ∧ routeCheck check_8f7023be3ad0_15.route e = .yes :=
  completed_iff check_8f7023be3ad0_15 e
example : tests check_8f7023be3ad0_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十三条（节选）　各级人民政府宗教事务部门负责归口管理所在地伊斯兰教朝觐事务。
指定主体实际经办的核对
-/
def check_cb084507879e_43 : Rule :=
  ⟨"各级人民政府宗教事务部门", "各级人民政府宗教事务部门", "负责归口管理所在地伊斯兰教朝觐事务", .routine⟩
theorem rule_cb084507879e_43 (e : Evidence) :
    completed check_cb084507879e_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_cb084507879e_43.scope = .yes ∧
    e.identity check_cb084507879e_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cb084507879e_43.office check_cb084507879e_43.task = .yes ∧
    e.recorded check_cb084507879e_43.office check_cb084507879e_43.task = .yes ∧ routeCheck check_cb084507879e_43.route e = .yes :=
  completed_iff check_cb084507879e_43 e
example : tests check_cb084507879e_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三条（节选）　本自治区出席全国人民代表大会的代表，由自治区人民代表大会选举。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_3 : Rule :=
  ⟨"本自治区出席全国人民代表大会的代表，由", "自治区人民代表大会", "选举", .routine⟩
theorem rule_da67b11b6fa3_3 (e : Evidence) :
    completed check_da67b11b6fa3_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_3.scope = .yes ∧
    e.identity check_da67b11b6fa3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_3.office check_da67b11b6fa3_3.task = .yes ∧
    e.recorded check_da67b11b6fa3_3.office check_da67b11b6fa3_3.task = .yes ∧ routeCheck check_da67b11b6fa3_3.route e = .yes :=
  completed_iff check_da67b11b6fa3_3 e
example : tests check_da67b11b6fa3_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第六条（节选）　自治区、设区的市的人民代表大会常务委员会主持本级人民代表大会代表的选举，指导本行政区域内县级以下人民代表大会代表的选举。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_6 : Rule :=
  ⟨"自治区、设区的市的人民代表大会常务委员会", "自治区、设区的市的人民代表大会常务委员会", "主持本级人民代表大会代表的选举，指导本行政区域内县级以下人民代表大会代表的选举", .routine⟩
theorem rule_da67b11b6fa3_6 (e : Evidence) :
    completed check_da67b11b6fa3_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_6.scope = .yes ∧
    e.identity check_da67b11b6fa3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_6.office check_da67b11b6fa3_6.task = .yes ∧
    e.recorded check_da67b11b6fa3_6.office check_da67b11b6fa3_6.task = .yes ∧ routeCheck check_da67b11b6fa3_6.route e = .yes :=
  completed_iff check_da67b11b6fa3_6 e
example : tests check_da67b11b6fa3_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第八条（节选）　县、不设区的市、市辖区的选举委员会根据工作需要，可在街道办事处、厂矿、企业事业单位等设立必要的选举办事机构。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_8 : Rule :=
  ⟨"县、不设区的市、市辖区的选举委员会", "县、不设区的市、市辖区的选举委员会", "根据工作需要，可在街道办事处、厂矿、企业事业单位等设立必要的选举办事机构", .routine⟩
theorem rule_da67b11b6fa3_8 (e : Evidence) :
    completed check_da67b11b6fa3_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_8.scope = .yes ∧
    e.identity check_da67b11b6fa3_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_8.office check_da67b11b6fa3_8.task = .yes ∧
    e.recorded check_da67b11b6fa3_8.office check_da67b11b6fa3_8.task = .yes ∧ routeCheck check_da67b11b6fa3_8.route e = .yes :=
  completed_iff check_da67b11b6fa3_8 e
example : tests check_da67b11b6fa3_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十一条（节选）　自治区人民代表大会代表的具体名额，由全国人民代表大会常务委员会依法确定。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_11 : Rule :=
  ⟨"自治区人民代表大会代表的具体名额，由", "全国人民代表大会常务委员会", "依法确定", .routine⟩
theorem rule_da67b11b6fa3_11 (e : Evidence) :
    completed check_da67b11b6fa3_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_11.scope = .yes ∧
    e.identity check_da67b11b6fa3_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_11.office check_da67b11b6fa3_11.task = .yes ∧
    e.recorded check_da67b11b6fa3_11.office check_da67b11b6fa3_11.task = .yes ∧ routeCheck check_da67b11b6fa3_11.route e = .yes :=
  completed_iff check_da67b11b6fa3_11 e
example : tests check_da67b11b6fa3_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十二条（节选）　重新确定乡、镇人民代表大会代表名额的，由县级人民代表大会常务委员会在二十日内将重新确定代表名额的情况报上一级人民代表大会常务委员会备案，并报自治区人民代表大会常务委员会备案。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_12 : Rule :=
  ⟨"重新确定乡、镇人民代表大会代表名额的，由", "县级人民代表大会常务委员会", "在二十日内将重新确定代表名额的情况报上一级人民代表大会常务委员会备案，并报自治区人民代表大会常务委员会备案", .routine⟩
theorem rule_da67b11b6fa3_12 (e : Evidence) :
    completed check_da67b11b6fa3_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_12.scope = .yes ∧
    e.identity check_da67b11b6fa3_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_12.office check_da67b11b6fa3_12.task = .yes ∧
    e.recorded check_da67b11b6fa3_12.office check_da67b11b6fa3_12.task = .yes ∧ routeCheck check_da67b11b6fa3_12.route e = .yes :=
  completed_iff check_da67b11b6fa3_12 e
example : tests check_da67b11b6fa3_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十三条（节选）　自治区地方各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_13 : Rule :=
  ⟨"自治区地方各级人民代表大会代表名额，由", "本级人民代表大会常务委员会或者本级选举委员会", "根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配", .routine⟩
theorem rule_da67b11b6fa3_13 (e : Evidence) :
    completed check_da67b11b6fa3_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_13.scope = .yes ∧
    e.identity check_da67b11b6fa3_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_13.office check_da67b11b6fa3_13.task = .yes ∧
    e.recorded check_da67b11b6fa3_13.office check_da67b11b6fa3_13.task = .yes ∧ routeCheck check_da67b11b6fa3_13.route e = .yes :=
  completed_iff check_da67b11b6fa3_13 e
example : tests check_da67b11b6fa3_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十六条（节选）　在地方各级人民代表大会代表总数中，应有适当名额由该级人民代表大会常务委员会或者本级选举委员会根据情况分配给有关选举单位或者选区进行选举。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_16 : Rule :=
  ⟨"在地方各级人民代表大会代表总数中，应有适当名额由", "该级人民代表大会常务委员会或者本级选举委员会", "根据情况分配给有关选举单位或者选区进行选举", .routine⟩
theorem rule_da67b11b6fa3_16 (e : Evidence) :
    completed check_da67b11b6fa3_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_16.scope = .yes ∧
    e.identity check_da67b11b6fa3_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_16.office check_da67b11b6fa3_16.task = .yes ∧
    e.recorded check_da67b11b6fa3_16.office check_da67b11b6fa3_16.task = .yes ∧ routeCheck check_da67b11b6fa3_16.route e = .yes :=
  completed_iff check_da67b11b6fa3_16 e
example : tests check_da67b11b6fa3_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十八条（节选）　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，由各该级人民代表大会主席团主持。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_38 : Rule :=
  ⟨"县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，由", "各该级人民代表大会主席团", "主持", .routine⟩
theorem rule_da67b11b6fa3_38 (e : Evidence) :
    completed check_da67b11b6fa3_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_38.scope = .yes ∧
    e.identity check_da67b11b6fa3_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_38.office check_da67b11b6fa3_38.task = .yes ∧
    e.recorded check_da67b11b6fa3_38.office check_da67b11b6fa3_38.task = .yes ∧ routeCheck check_da67b11b6fa3_38.route e = .yes :=
  completed_iff check_da67b11b6fa3_38 e
example : tests check_da67b11b6fa3_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十六条（节选）　县级以上的地方各级人民代表大会常务委员会组成人员和专门委员会成员的代表职务被罢免的，其常务委员会组成人员或者专门委员会成员的职务相应撤销，由主席团或者常务委员会予以公告。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_56 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会组成人员和专门委员会成员的代表职务被罢免的，其常务委员会组成人员或者专门委员会成员的职务相应撤销，由", "主席团或者常务委员会", "予以公告", .routine⟩
theorem rule_da67b11b6fa3_56 (e : Evidence) :
    completed check_da67b11b6fa3_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_56.scope = .yes ∧
    e.identity check_da67b11b6fa3_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_56.office check_da67b11b6fa3_56.task = .yes ∧
    e.recorded check_da67b11b6fa3_56.office check_da67b11b6fa3_56.task = .yes ∧ routeCheck check_da67b11b6fa3_56.route e = .yes :=
  completed_iff check_da67b11b6fa3_56 e
example : tests check_da67b11b6fa3_56 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十八条（节选）　县级以上的地方各级人民代表大会常务委员会组成人员和专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
指定主体实际经办的核对
-/
def check_da67b11b6fa3_58 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会组成人员和专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由", "常务委员会", "予以公告", .routine⟩
theorem rule_da67b11b6fa3_58 (e : Evidence) :
    completed check_da67b11b6fa3_58 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67b11b6fa3_58.scope = .yes ∧
    e.identity check_da67b11b6fa3_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67b11b6fa3_58.office check_da67b11b6fa3_58.task = .yes ∧
    e.recorded check_da67b11b6fa3_58.office check_da67b11b6fa3_58.task = .yes ∧ routeCheck check_da67b11b6fa3_58.route e = .yes :=
  completed_iff check_da67b11b6fa3_58 e
example : tests check_da67b11b6fa3_58 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第二十二条（节选）　各级人民政府建立农业技术推广专项资金，用于实施农业技术推广项目。
指定主体实际经办的核对
-/
def check_70da0b228b39_22 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "建立农业技术推广专项资金，用于实施农业技术推广项目", .routine⟩
theorem rule_70da0b228b39_22 (e : Evidence) :
    completed check_70da0b228b39_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_70da0b228b39_22.scope = .yes ∧
    e.identity check_70da0b228b39_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_70da0b228b39_22.office check_70da0b228b39_22.task = .yes ∧
    e.recorded check_70da0b228b39_22.office check_70da0b228b39_22.task = .yes ∧ routeCheck check_70da0b228b39_22.route e = .yes :=
  completed_iff check_70da0b228b39_22 e
example : tests check_70da0b228b39_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第八条（节选）　常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_b4591d5a5cb1_8 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_b4591d5a5cb1_8 (e : Evidence) :
    completed check_b4591d5a5cb1_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_b4591d5a5cb1_8.scope = .yes ∧
    e.identity check_b4591d5a5cb1_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b4591d5a5cb1_8.office check_b4591d5a5cb1_8.task = .yes ∧
    e.recorded check_b4591d5a5cb1_8.office check_b4591d5a5cb1_8.task = .yes ∧ routeCheck check_b4591d5a5cb1_8.route e = .yes :=
  completed_iff check_b4591d5a5cb1_8 e
example : tests check_b4591d5a5cb1_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十五条（节选）　常务委员会听取和审议审计工作报告后的六个月内，听取和审议本级人民政府关于审计查出问题整改情况的报告。
指定主体实际经办的核对
-/
def check_b4591d5a5cb1_25 : Rule :=
  ⟨"常务委员会", "常务委员会", "听取和审议审计工作报告后的六个月内，听取和审议本级人民政府关于审计查出问题整改情况的报告", .routine⟩
theorem rule_b4591d5a5cb1_25 (e : Evidence) :
    completed check_b4591d5a5cb1_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_b4591d5a5cb1_25.scope = .yes ∧
    e.identity check_b4591d5a5cb1_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b4591d5a5cb1_25.office check_b4591d5a5cb1_25.task = .yes ∧
    e.recorded check_b4591d5a5cb1_25.office check_b4591d5a5cb1_25.task = .yes ∧ routeCheck check_b4591d5a5cb1_25.route e = .yes :=
  completed_iff check_b4591d5a5cb1_25 e
example : tests check_b4591d5a5cb1_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十六条（节选）　常务委员会根据《中华人民共和国预算法》、《中华人民共和国审计法》、《宁夏回族自治区预算审查监督条例》等有关法律、法规规定，确定对决算草案和预算执行情况、审计工作报告的重点审查内容。
指定主体实际经办的核对
-/
def check_b4591d5a5cb1_26 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据《中华人民共和国预算法》、《中华人民共和国审计法》、《宁夏回族自治区预算审查监督条例》等有关法律、法规规定，确定对决算草案和预算执行情况、审计工作报告的重点审查内容", .routine⟩
theorem rule_b4591d5a5cb1_26 (e : Evidence) :
    completed check_b4591d5a5cb1_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_b4591d5a5cb1_26.scope = .yes ∧
    e.identity check_b4591d5a5cb1_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b4591d5a5cb1_26.office check_b4591d5a5cb1_26.task = .yes ∧
    e.recorded check_b4591d5a5cb1_26.office check_b4591d5a5cb1_26.task = .yes ∧ routeCheck check_b4591d5a5cb1_26.route e = .yes :=
  completed_iff check_b4591d5a5cb1_26 e
example : tests check_b4591d5a5cb1_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十六条（节选）　常务委员会按照精干、效能的原则，组织执法检查组。
指定主体实际经办的核对
-/
def check_b4591d5a5cb1_36 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照精干、效能的原则，组织执法检查组", .routine⟩
theorem rule_b4591d5a5cb1_36 (e : Evidence) :
    completed check_b4591d5a5cb1_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_b4591d5a5cb1_36.scope = .yes ∧
    e.identity check_b4591d5a5cb1_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b4591d5a5cb1_36.office check_b4591d5a5cb1_36.task = .yes ∧
    e.recorded check_b4591d5a5cb1_36.office check_b4591d5a5cb1_36.task = .yes ∧ routeCheck check_b4591d5a5cb1_36.route e = .yes :=
  completed_iff check_b4591d5a5cb1_36 e
example : tests check_b4591d5a5cb1_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五十条（节选）　人民代表大会有关专门委员会或者常务委员会有关工作机构对研究处理情况的报告提出审议意见或意见，与研究处理情况的报告一并提交主任会议研究。
指定主体实际经办的核对
-/
def check_b4591d5a5cb1_50 : Rule :=
  ⟨"人民代表大会有关专门委员会或者常务委员会有关工作机构", "人民代表大会有关专门委员会或者常务委员会有关工作机构", "对研究处理情况的报告提出审议意见或意见，与研究处理情况的报告一并提交主任会议研究", .routine⟩
theorem rule_b4591d5a5cb1_50 (e : Evidence) :
    completed check_b4591d5a5cb1_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_b4591d5a5cb1_50.scope = .yes ∧
    e.identity check_b4591d5a5cb1_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b4591d5a5cb1_50.office check_b4591d5a5cb1_50.task = .yes ∧
    e.recorded check_b4591d5a5cb1_50.office check_b4591d5a5cb1_50.task = .yes ∧ routeCheck check_b4591d5a5cb1_50.route e = .yes :=
  completed_iff check_b4591d5a5cb1_50 e
example : tests check_b4591d5a5cb1_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五十六条（节选）　有关专门委员会和常务委员会工作机构、办事机构按照规定的职责和程序，承担监督公开的具体工作。
指定主体实际经办的核对
-/
def check_b4591d5a5cb1_56 : Rule :=
  ⟨"有关专门委员会和常务委员会工作机构、办事机构", "有关专门委员会和常务委员会工作机构、办事机构", "按照规定的职责和程序，承担监督公开的具体工作", .routine⟩
theorem rule_b4591d5a5cb1_56 (e : Evidence) :
    completed check_b4591d5a5cb1_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_b4591d5a5cb1_56.scope = .yes ∧
    e.identity check_b4591d5a5cb1_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b4591d5a5cb1_56.office check_b4591d5a5cb1_56.task = .yes ∧
    e.recorded check_b4591d5a5cb1_56.office check_b4591d5a5cb1_56.task = .yes ∧ routeCheck check_b4591d5a5cb1_56.route e = .yes :=
  completed_iff check_b4591d5a5cb1_56 e
example : tests check_b4591d5a5cb1_56 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二条（节选）　县（市、区）、乡镇人民政府和街道办事处对居民委员会的工作给予指导、支持和帮助。
指定主体实际经办的核对
-/
def check_db5c74670888_2 : Rule :=
  ⟨"县（市、区）、乡镇人民政府和街道办事处", "县（市、区）、乡镇人民政府和街道办事处", "对居民委员会的工作给予指导、支持和帮助", .routine⟩
theorem rule_db5c74670888_2 (e : Evidence) :
    completed check_db5c74670888_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_db5c74670888_2.scope = .yes ∧
    e.identity check_db5c74670888_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db5c74670888_2.office check_db5c74670888_2.task = .yes ∧
    e.recorded check_db5c74670888_2.office check_db5c74670888_2.task = .yes ∧ routeCheck check_db5c74670888_2.route e = .yes :=
  completed_iff check_db5c74670888_2 e
example : tests check_db5c74670888_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第七条（节选）　县（市、区）人民政府的有关部门对居民委员会的下属委员会进行业务指导，并提供相应的支持和帮助。
指定主体实际经办的核对
-/
def check_db5c74670888_7 : Rule :=
  ⟨"县（市、区）人民政府的有关部门", "县（市、区）人民政府的有关部门", "对居民委员会的下属委员会进行业务指导，并提供相应的支持和帮助", .routine⟩
theorem rule_db5c74670888_7 (e : Evidence) :
    completed check_db5c74670888_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_db5c74670888_7.scope = .yes ∧
    e.identity check_db5c74670888_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db5c74670888_7.office check_db5c74670888_7.task = .yes ∧
    e.recorded check_db5c74670888_7.office check_db5c74670888_7.task = .yes ∧ routeCheck check_db5c74670888_7.route e = .yes :=
  completed_iff check_db5c74670888_7 e
example : tests check_db5c74670888_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第十条（节选）　居民委员会设立若干居民小组。
指定主体实际经办的核对
-/
def check_db5c74670888_10 : Rule :=
  ⟨"居民委员会", "居民委员会", "设立若干居民小组", .routine⟩
theorem rule_db5c74670888_10 (e : Evidence) :
    completed check_db5c74670888_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_db5c74670888_10.scope = .yes ∧
    e.identity check_db5c74670888_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db5c74670888_10.office check_db5c74670888_10.task = .yes ∧
    e.recorded check_db5c74670888_10.office check_db5c74670888_10.task = .yes ∧ routeCheck check_db5c74670888_10.route e = .yes :=
  completed_iff check_db5c74670888_10 e
example : tests check_db5c74670888_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第十一条（节选）　居民委员会的选举由居民选举委员会主持。
指定主体实际经办的核对
-/
def check_db5c74670888_11 : Rule :=
  ⟨"居民委员会的选举由", "居民选举委员会", "主持", .routine⟩
theorem rule_db5c74670888_11 (e : Evidence) :
    completed check_db5c74670888_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_db5c74670888_11.scope = .yes ∧
    e.identity check_db5c74670888_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db5c74670888_11.office check_db5c74670888_11.task = .yes ∧
    e.recorded check_db5c74670888_11.office check_db5c74670888_11.task = .yes ∧ routeCheck check_db5c74670888_11.route e = .yes :=
  completed_iff check_db5c74670888_11 e
example : tests check_db5c74670888_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二十二条（节选）　居民委员会日常运转经费、成员报酬及其标准，由县（市、区）人民政府或者上级人民政府规定并拨付。
指定主体实际经办的核对
-/
def check_db5c74670888_22 : Rule :=
  ⟨"居民委员会日常运转经费、成员报酬及其标准，由", "县（市、区）人民政府或者上级人民政府", "规定并拨付", .routine⟩
theorem rule_db5c74670888_22 (e : Evidence) :
    completed check_db5c74670888_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_db5c74670888_22.scope = .yes ∧
    e.identity check_db5c74670888_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db5c74670888_22.office check_db5c74670888_22.task = .yes ∧
    e.recorded check_db5c74670888_22.office check_db5c74670888_22.task = .yes ∧ routeCheck check_db5c74670888_22.route e = .yes :=
  completed_iff check_db5c74670888_22 e
example : tests check_db5c74670888_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二十四条（节选）　自治区基层群众自治指导监督部门按照国家和自治区有关规定组织编制社区工作事项指导目录，明确依法自治事项、依法协助事项，进行动态调整并向社会公布。
指定主体实际经办的核对
-/
def check_db5c74670888_24 : Rule :=
  ⟨"自治区基层群众自治指导监督部门", "自治区基层群众自治指导监督部门", "按照国家和自治区有关规定组织编制社区工作事项指导目录，明确依法自治事项、依法协助事项，进行动态调整并向社会公布", .routine⟩
theorem rule_db5c74670888_24 (e : Evidence) :
    completed check_db5c74670888_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_db5c74670888_24.scope = .yes ∧
    e.identity check_db5c74670888_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db5c74670888_24.office check_db5c74670888_24.task = .yes ∧
    e.recorded check_db5c74670888_24.office check_db5c74670888_24.task = .yes ∧ routeCheck check_db5c74670888_24.route e = .yes :=
  completed_iff check_db5c74670888_24 e
example : tests check_db5c74670888_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十一条（节选）　各级工会组织根据有关规定管理工会工作人员。
指定主体实际经办的核对
-/
def check_14a8966173ab_11 : Rule :=
  ⟨"各级工会", "各级工会", "组织根据有关规定管理工会工作人员", .routine⟩
theorem rule_14a8966173ab_11 (e : Evidence) :
    completed check_14a8966173ab_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_14a8966173ab_11.scope = .yes ∧
    e.identity check_14a8966173ab_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14a8966173ab_11.office check_14a8966173ab_11.task = .yes ∧
    e.recorded check_14a8966173ab_11.office check_14a8966173ab_11.task = .yes ∧ routeCheck check_14a8966173ab_11.route e = .yes :=
  completed_iff check_14a8966173ab_11 e
example : tests check_14a8966173ab_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十一条（节选）　工会依法对安全生产工作进行监督，按照国家规定对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督，提出意见。
指定主体实际经办的核对
-/
def check_14a8966173ab_21 : Rule :=
  ⟨"工会", "工会", "依法对安全生产工作进行监督，按照国家规定对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督，提出意见", .routine⟩
theorem rule_14a8966173ab_21 (e : Evidence) :
    completed check_14a8966173ab_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_14a8966173ab_21.scope = .yes ∧
    e.identity check_14a8966173ab_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14a8966173ab_21.office check_14a8966173ab_21.task = .yes ∧
    e.recorded check_14a8966173ab_21.office check_14a8966173ab_21.task = .yes ∧ routeCheck check_14a8966173ab_21.route e = .yes :=
  completed_iff check_14a8966173ab_21 e
example : tests check_14a8966173ab_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十四条（节选）　工会依法参加企业的劳动争议调解工作。
指定主体实际经办的核对
-/
def check_14a8966173ab_24 : Rule :=
  ⟨"工会", "工会", "依法参加企业的劳动争议调解工作", .routine⟩
theorem rule_14a8966173ab_24 (e : Evidence) :
    completed check_14a8966173ab_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_14a8966173ab_24.scope = .yes ∧
    e.identity check_14a8966173ab_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14a8966173ab_24.office check_14a8966173ab_24.task = .yes ∧
    e.recorded check_14a8966173ab_24.office check_14a8966173ab_24.task = .yes ∧ routeCheck check_14a8966173ab_24.route e = .yes :=
  completed_iff check_14a8966173ab_24 e
example : tests check_14a8966173ab_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
