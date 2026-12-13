import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四十五条（节选）　市和区、县人民政府及有关部门设立创业投资引导资金和基金，采取阶段参股、跟进投资、风险补助等多种方式，支持境内外创业投资机构在示范区开展不同阶段的投资业务。
指定主体实际经办的核对
-/
def check_735b9808b856_45 : Rule :=
  ⟨"市和区、县人民政府及有关部门", "市和区、县人民政府及有关部门", "设立创业投资引导资金和基金，采取阶段参股、跟进投资、风险补助等多种方式，支持境内外创业投资机构在示范区开展不同阶段的投资业务", .routine⟩
theorem rule_735b9808b856_45 (e : Evidence) :
    completed check_735b9808b856_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_735b9808b856_45.scope = .yes ∧
    e.identity check_735b9808b856_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_735b9808b856_45.office check_735b9808b856_45.task = .yes ∧
    e.recorded check_735b9808b856_45.office check_735b9808b856_45.task = .yes ∧ routeCheck check_735b9808b856_45.route e = .yes :=
  completed_iff check_735b9808b856_45 e
example : tests check_735b9808b856_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十四条（节选）　本市鼓励在京仲裁机构制定线上仲裁规则，积极参与跨境商事争议在线解决机制建设，服务国际商事争议在线解决。
指定主体实际经办的核对
-/
def check_fa5052356a3c_14 : Rule :=
  ⟨"本市鼓励在京仲裁机构", "本市鼓励在京仲裁机构", "制定线上仲裁规则，积极参与跨境商事争议在线解决机制建设，服务国际商事争议在线解决", .routine⟩
theorem rule_fa5052356a3c_14 (e : Evidence) :
    completed check_fa5052356a3c_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa5052356a3c_14.scope = .yes ∧
    e.identity check_fa5052356a3c_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa5052356a3c_14.office check_fa5052356a3c_14.task = .yes ∧
    e.recorded check_fa5052356a3c_14.office check_fa5052356a3c_14.task = .yes ∧ routeCheck check_fa5052356a3c_14.route e = .yes :=
  completed_iff check_fa5052356a3c_14 e
example : tests check_fa5052356a3c_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十八条（节选）　城市副中心管理委员会会同通州区人民政府结合实际需求，合理确定家园中心公益性和经营性面积占比、供地方式及出让地价。
指定主体共同办理的核对
-/
def check_a6bfe7439702_58 : Rule :=
  ⟨"城市副中心管理委员会", "城市副中心管理委员会", "会同通州区人民政府结合实际需求，合理确定家园中心公益性和经营性面积占比、供地方式及出让地价", .coordination⟩
theorem rule_a6bfe7439702_58 (e : Evidence) :
    completed check_a6bfe7439702_58 e = true ↔ e.sameMatter = true ∧ e.conditions check_a6bfe7439702_58.scope = .yes ∧
    e.identity check_a6bfe7439702_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a6bfe7439702_58.office check_a6bfe7439702_58.task = .yes ∧
    e.recorded check_a6bfe7439702_58.office check_a6bfe7439702_58.task = .yes ∧ routeCheck check_a6bfe7439702_58.route e = .yes :=
  completed_iff check_a6bfe7439702_58 e
example : tests check_a6bfe7439702_58 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第七条（节选）　市人大常委会根据市监察委员会主任的提请，任免市监察委员会副主任、委员。
指定主体实际经办的核对
-/
def check_95b0e28bf0f0_7 : Rule :=
  ⟨"市人大常委会", "市人大常委会", "根据市监察委员会主任的提请，任免市监察委员会副主任、委员", .routine⟩
theorem rule_95b0e28bf0f0_7 (e : Evidence) :
    completed check_95b0e28bf0f0_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_95b0e28bf0f0_7.scope = .yes ∧
    e.identity check_95b0e28bf0f0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_95b0e28bf0f0_7.office check_95b0e28bf0f0_7.task = .yes ∧
    e.recorded check_95b0e28bf0f0_7.office check_95b0e28bf0f0_7.task = .yes ∧ routeCheck check_95b0e28bf0f0_7.route e = .yes :=
  completed_iff check_95b0e28bf0f0_7 e
example : tests check_95b0e28bf0f0_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第六条（节选）　市人民代表大会财经代表小组依法参与常务委员会、财政经济委员会、财政经济工作机构（预算工作委员会）组织的财政经济工作监督活动。
指定主体实际经办的核对
-/
def check_c1a93b6a9d2c_6 : Rule :=
  ⟨"市人民代表大会财经代表小组", "市人民代表大会财经代表小组", "依法参与常务委员会、财政经济委员会、财政经济工作机构（预算工作委员会）组织的财政经济工作监督活动", .routine⟩
theorem rule_c1a93b6a9d2c_6 (e : Evidence) :
    completed check_c1a93b6a9d2c_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1a93b6a9d2c_6.scope = .yes ∧
    e.identity check_c1a93b6a9d2c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1a93b6a9d2c_6.office check_c1a93b6a9d2c_6.task = .yes ∧
    e.recorded check_c1a93b6a9d2c_6.office check_c1a93b6a9d2c_6.task = .yes ∧ routeCheck check_c1a93b6a9d2c_6.route e = .yes :=
  completed_iff check_c1a93b6a9d2c_6 e
example : tests check_c1a93b6a9d2c_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第八十一条（节选）　人民法院依法通过指派技术调查官参与专业技术性较强的知识产权案件诉讼活动等措施，提高知识产权案件的审理效率和质量。
指定主体实际经办的核对
-/
def check_00d0640f5c72_81 : Rule :=
  ⟨"人民法院", "人民法院", "依法通过指派技术调查官参与专业技术性较强的知识产权案件诉讼活动等措施，提高知识产权案件的审理效率和质量", .routine⟩
theorem rule_00d0640f5c72_81 (e : Evidence) :
    completed check_00d0640f5c72_81 e = true ↔ e.sameMatter = true ∧ e.conditions check_00d0640f5c72_81.scope = .yes ∧
    e.identity check_00d0640f5c72_81.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_00d0640f5c72_81.office check_00d0640f5c72_81.task = .yes ∧
    e.recorded check_00d0640f5c72_81.office check_00d0640f5c72_81.task = .yes ∧ routeCheck check_00d0640f5c72_81.route e = .yes :=
  completed_iff check_00d0640f5c72_81 e
example : tests check_00d0640f5c72_81 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第九条（节选）　居民委员会、村民委员会在街道办事处、乡镇人民政府的指导下，协助做好住房租赁管理和服务工作，组织制定管理规约，加强自治管理，预防和化解矛盾纠纷。
指定主体实际经办的核对
-/
def check_22d355d9b812_9 : Rule :=
  ⟨"居民委员会、村民委员会", "居民委员会、村民委员会", "在街道办事处、乡镇人民政府的指导下，协助做好住房租赁管理和服务工作，组织制定管理规约，加强自治管理，预防和化解矛盾纠纷", .routine⟩
theorem rule_22d355d9b812_9 (e : Evidence) :
    completed check_22d355d9b812_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_22d355d9b812_9.scope = .yes ∧
    e.identity check_22d355d9b812_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_22d355d9b812_9.office check_22d355d9b812_9.task = .yes ∧
    e.recorded check_22d355d9b812_9.office check_22d355d9b812_9.task = .yes ∧ routeCheck check_22d355d9b812_9.route e = .yes :=
  completed_iff check_22d355d9b812_9 e
example : tests check_22d355d9b812_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第二十四条（节选）　私营企业在市场准入、土地使用、信贷、税收、上市融资、进出口、使用外汇、参与政府采购和招标投标、高新技术企业认定、申报政府计划项目、科技奖励、取得许可证和资质等级证书以及引进人才等方面，享受与国有、集体企业同等的待遇。
指定主体实际经办的核对
-/
def check_30c186e41709_24 : Rule :=
  ⟨"私营企业", "私营企业", "在市场准入、土地使用、信贷、税收、上市融资、进出口、使用外汇、参与政府采购和招标投标、高新技术企业认定、申报政府计划项目、科技奖励、取得许可证和资质等级证书以及引进人才等方面，享受与国有、集体企业同等的待遇", .routine⟩
theorem rule_30c186e41709_24 (e : Evidence) :
    completed check_30c186e41709_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_30c186e41709_24.scope = .yes ∧
    e.identity check_30c186e41709_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30c186e41709_24.office check_30c186e41709_24.task = .yes ∧
    e.recorded check_30c186e41709_24.office check_30c186e41709_24.task = .yes ∧ routeCheck check_30c186e41709_24.route e = .yes :=
  completed_iff check_30c186e41709_24 e
example : tests check_30c186e41709_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三十条（节选）　本市各级人民代表大会及其常务委员会对人民政府、人民法院、人民检察院职责范围内的信访事项不包办代替、不直接处理。
指定主体实际经办的核对
-/
def check_dc11849470fc_30 : Rule :=
  ⟨"本市各级人民代表大会及其常务委员会", "本市各级人民代表大会及其常务委员会", "对人民政府、人民法院、人民检察院职责范围内的信访事项不包办代替、不直接处理", .routine⟩
theorem rule_dc11849470fc_30 (e : Evidence) :
    completed check_dc11849470fc_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_dc11849470fc_30.scope = .yes ∧
    e.identity check_dc11849470fc_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dc11849470fc_30.office check_dc11849470fc_30.task = .yes ∧
    e.recorded check_dc11849470fc_30.office check_dc11849470fc_30.task = .yes ∧ routeCheck check_dc11849470fc_30.route e = .yes :=
  completed_iff check_dc11849470fc_30 e
example : tests check_dc11849470fc_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第十条（节选）　农村股份合作企业经工商行政管理部门依法核准登记成立。
指定主体实际经办的核对
-/
def check_60370634f57d_10 : Rule :=
  ⟨"农村股份合作企业经工商行政管理部门", "农村股份合作企业经工商行政管理部门", "依法核准登记成立", .routine⟩
theorem rule_60370634f57d_10 (e : Evidence) :
    completed check_60370634f57d_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_60370634f57d_10.scope = .yes ∧
    e.identity check_60370634f57d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_60370634f57d_10.office check_60370634f57d_10.task = .yes ∧
    e.recorded check_60370634f57d_10.office check_60370634f57d_10.task = .yes ∧ routeCheck check_60370634f57d_10.route e = .yes :=
  completed_iff check_60370634f57d_10 e
example : tests check_60370634f57d_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第二十九条（节选）　企业设立合作股东大会、理事会、经理和监事会。
指定主体实际经办的核对
-/
def check_60370634f57d_29 : Rule :=
  ⟨"企业", "企业", "设立合作股东大会、理事会、经理和监事会", .routine⟩
theorem rule_60370634f57d_29 (e : Evidence) :
    completed check_60370634f57d_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_60370634f57d_29.scope = .yes ∧
    e.identity check_60370634f57d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_60370634f57d_29.office check_60370634f57d_29.task = .yes ∧
    e.recorded check_60370634f57d_29.office check_60370634f57d_29.task = .yes ∧ routeCheck check_60370634f57d_29.route e = .yes :=
  completed_iff check_60370634f57d_29 e
example : tests check_60370634f57d_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第十二条（节选）　乡联社、村合作社依法决定集体资产的经营方式。
指定主体实际经办的核对
-/
def check_e89f1cef2b5d_12 : Rule :=
  ⟨"乡联社、村合作社", "乡联社、村合作社", "依法决定集体资产的经营方式", .routine⟩
theorem rule_e89f1cef2b5d_12 (e : Evidence) :
    completed check_e89f1cef2b5d_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_e89f1cef2b5d_12.scope = .yes ∧
    e.identity check_e89f1cef2b5d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e89f1cef2b5d_12.office check_e89f1cef2b5d_12.task = .yes ∧
    e.recorded check_e89f1cef2b5d_12.office check_e89f1cef2b5d_12.task = .yes ∧ routeCheck check_e89f1cef2b5d_12.route e = .yes :=
  completed_iff check_e89f1cef2b5d_12 e
example : tests check_e89f1cef2b5d_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十二条（节选）　乡联社、村合作社监察委员会对本社集体资产管理进行监督，重点对财务计划、收益分配方案、专项基金的提取和使用、承包合同和其它经济合同的执行情况进行检查。
指定主体实际经办的核对
-/
def check_e89f1cef2b5d_22 : Rule :=
  ⟨"乡联社、村合作社监察委员会", "乡联社、村合作社监察委员会", "对本社集体资产管理进行监督，重点对财务计划、收益分配方案、专项基金的提取和使用、承包合同和其它经济合同的执行情况进行检查", .routine⟩
theorem rule_e89f1cef2b5d_22 (e : Evidence) :
    completed check_e89f1cef2b5d_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_e89f1cef2b5d_22.scope = .yes ∧
    e.identity check_e89f1cef2b5d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e89f1cef2b5d_22.office check_e89f1cef2b5d_22.task = .yes ∧
    e.recorded check_e89f1cef2b5d_22.office check_e89f1cef2b5d_22.task = .yes ∧ routeCheck check_e89f1cef2b5d_22.route e = .yes :=
  completed_iff check_e89f1cef2b5d_22 e
example : tests check_e89f1cef2b5d_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第七十条（节选）　市人民代表大会及其常务委员会根据京津冀协同发展需要，与天津市、河北省人民代表大会及其常务委员会建立区域协同立法工作机制，协同地方性法规制定及其他立法相关工作。
指定主体实际经办的核对
-/
def check_8d2ac0144783_70 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "根据京津冀协同发展需要，与天津市、河北省人民代表大会及其常务委员会建立区域协同立法工作机制，协同地方性法规制定及其他立法相关工作", .routine⟩
theorem rule_8d2ac0144783_70 (e : Evidence) :
    completed check_8d2ac0144783_70 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d2ac0144783_70.scope = .yes ∧
    e.identity check_8d2ac0144783_70.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d2ac0144783_70.office check_8d2ac0144783_70.task = .yes ∧
    e.recorded check_8d2ac0144783_70.office check_8d2ac0144783_70.task = .yes ∧ routeCheck check_8d2ac0144783_70.route e = .yes :=
  completed_iff check_8d2ac0144783_70 e
example : tests check_8d2ac0144783_70 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十三条（节选）　选举委员会设立办公室，办理选举的具体事务。
指定主体实际经办的核对
-/
def check_ca5e1d356da0_13 : Rule :=
  ⟨"选举委员会", "选举委员会", "设立办公室，办理选举的具体事务", .routine⟩
theorem rule_ca5e1d356da0_13 (e : Evidence) :
    completed check_ca5e1d356da0_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_ca5e1d356da0_13.scope = .yes ∧
    e.identity check_ca5e1d356da0_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ca5e1d356da0_13.office check_ca5e1d356da0_13.task = .yes ∧
    e.recorded check_ca5e1d356da0_13.office check_ca5e1d356da0_13.task = .yes ∧ routeCheck check_ca5e1d356da0_13.route e = .yes :=
  completed_iff check_ca5e1d356da0_13 e
example : tests check_ca5e1d356da0_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二十二条（节选）　区、乡、民族乡、镇人民代表大会代表名额，由本级选举委员会根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量的代表的要求进行分配。
指定主体实际经办的核对
-/
def check_ca5e1d356da0_22 : Rule :=
  ⟨"区、乡、民族乡、镇人民代表大会代表名额，由", "本级选举委员会", "根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量的代表的要求进行分配", .routine⟩
theorem rule_ca5e1d356da0_22 (e : Evidence) :
    completed check_ca5e1d356da0_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_ca5e1d356da0_22.scope = .yes ∧
    e.identity check_ca5e1d356da0_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ca5e1d356da0_22.office check_ca5e1d356da0_22.task = .yes ∧
    e.recorded check_ca5e1d356da0_22.office check_ca5e1d356da0_22.task = .yes ∧ routeCheck check_ca5e1d356da0_22.route e = .yes :=
  completed_iff check_ca5e1d356da0_22 e
example : tests check_ca5e1d356da0_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第九条（节选）　市发展改革部门按照国家确定的本市可再生能源开发利用中长期目标，结合本市可再生能源的资源调查结果和技术条件，会同各区人民政府确定各区可再生能源开发利用目标，并对目标完成情况进行评估、监测与考核。
指定主体实际经办的核对
-/
def check_b70f2588d1a3_9 : Rule :=
  ⟨"市发展改革部门", "市发展改革部门", "按照国家确定的本市可再生能源开发利用中长期目标，结合本市可再生能源的资源调查结果和技术条件，会同各区人民政府确定各区可再生能源开发利用目标，并对目标完成情况进行评估、监测与考核", .routine⟩
theorem rule_b70f2588d1a3_9 (e : Evidence) :
    completed check_b70f2588d1a3_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_b70f2588d1a3_9.scope = .yes ∧
    e.identity check_b70f2588d1a3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b70f2588d1a3_9.office check_b70f2588d1a3_9.task = .yes ∧
    e.recorded check_b70f2588d1a3_9.office check_b70f2588d1a3_9.task = .yes ∧ routeCheck check_b70f2588d1a3_9.route e = .yes :=
  completed_iff check_b70f2588d1a3_9 e
example : tests check_b70f2588d1a3_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第三十九条（节选）　从事本条例第二条第一款规定以外鉴定业务的专业机构和人员，由相关行政管理部门依照有关法律、行政法规进行管理。
指定主体实际经办的核对
-/
def check_366595abd7c7_39 : Rule :=
  ⟨"从事本条例第二条第一款规定以外鉴定业务的专业机构和人员，由", "相关行政管理部门", "依照有关法律、行政法规进行管理", .routine⟩
theorem rule_366595abd7c7_39 (e : Evidence) :
    completed check_366595abd7c7_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_366595abd7c7_39.scope = .yes ∧
    e.identity check_366595abd7c7_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_366595abd7c7_39.office check_366595abd7c7_39.task = .yes ∧
    e.recorded check_366595abd7c7_39.office check_366595abd7c7_39.task = .yes ∧ routeCheck check_366595abd7c7_39.route e = .yes :=
  completed_iff check_366595abd7c7_39 e
example : tests check_366595abd7c7_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第五条（节选）　常务委员会在本行政区域内保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威。
指定主体实际经办的核对
-/
def check_40a96db71e92_5 : Rule :=
  ⟨"常务委员会", "常务委员会", "在本行政区域内保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威", .routine⟩
theorem rule_40a96db71e92_5 (e : Evidence) :
    completed check_40a96db71e92_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_40a96db71e92_5.scope = .yes ∧
    e.identity check_40a96db71e92_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_40a96db71e92_5.office check_40a96db71e92_5.task = .yes ∧
    e.recorded check_40a96db71e92_5.office check_40a96db71e92_5.task = .yes ∧ routeCheck check_40a96db71e92_5.route e = .yes :=
  completed_iff check_40a96db71e92_5 e
example : tests check_40a96db71e92_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八条（节选）　常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_40a96db71e92_8 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_40a96db71e92_8 (e : Evidence) :
    completed check_40a96db71e92_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_40a96db71e92_8.scope = .yes ∧
    e.identity check_40a96db71e92_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_40a96db71e92_8.office check_40a96db71e92_8.task = .yes ∧
    e.recorded check_40a96db71e92_8.office check_40a96db71e92_8.task = .yes ∧ routeCheck check_40a96db71e92_8.route e = .yes :=
  completed_iff check_40a96db71e92_8 e
example : tests check_40a96db71e92_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五条（节选）　本市建立城市更新组织领导和工作协调机制。
指定主体实际经办的核对
-/
def check_491eeed24ef3_5 : Rule :=
  ⟨"本市建立城市更新组织", "本市建立城市更新组织", "领导和工作协调机制", .routine⟩
theorem rule_491eeed24ef3_5 (e : Evidence) :
    completed check_491eeed24ef3_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_491eeed24ef3_5.scope = .yes ∧
    e.identity check_491eeed24ef3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_491eeed24ef3_5.office check_491eeed24ef3_5.task = .yes ∧
    e.recorded check_491eeed24ef3_5.office check_491eeed24ef3_5.task = .yes ∧ routeCheck check_491eeed24ef3_5.route e = .yes :=
  completed_iff check_491eeed24ef3_5 e
example : tests check_491eeed24ef3_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十一条（节选）　社会力量举办的学前教育机构在教研活动、人员培训、表彰奖励等方面，与政府举办的学前教育机构享受同等待遇。
指定主体实际经办的核对
-/
def check_6d5ae69b36cc_21 : Rule :=
  ⟨"社会力量举办的学前教育机构", "社会力量举办的学前教育机构", "在教研活动、人员培训、表彰奖励等方面，与政府举办的学前教育机构享受同等待遇", .routine⟩
theorem rule_6d5ae69b36cc_21 (e : Evidence) :
    completed check_6d5ae69b36cc_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_6d5ae69b36cc_21.scope = .yes ∧
    e.identity check_6d5ae69b36cc_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6d5ae69b36cc_21.office check_6d5ae69b36cc_21.task = .yes ∧
    e.recorded check_6d5ae69b36cc_21.office check_6d5ae69b36cc_21.task = .yes ∧ routeCheck check_6d5ae69b36cc_21.route e = .yes :=
  completed_iff check_6d5ae69b36cc_21 e
example : tests check_6d5ae69b36cc_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第八条（节选）　对新兴行业、领域的安全生产监督管理职责不明确的，由市、区人民政府按照业务相近的原则确定监督管理部门。
指定主体实际经办的核对
-/
def check_714a6aeecc12_8 : Rule :=
  ⟨"对新兴行业、领域的安全生产监督管理职责不明确的，由", "市、区人民政府", "按照业务相近的原则确定监督管理部门", .routine⟩
theorem rule_714a6aeecc12_8 (e : Evidence) :
    completed check_714a6aeecc12_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_714a6aeecc12_8.scope = .yes ∧
    e.identity check_714a6aeecc12_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_714a6aeecc12_8.office check_714a6aeecc12_8.task = .yes ∧
    e.recorded check_714a6aeecc12_8.office check_714a6aeecc12_8.task = .yes ∧ routeCheck check_714a6aeecc12_8.route e = .yes :=
  completed_iff check_714a6aeecc12_8 e
example : tests check_714a6aeecc12_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第六条（节选）　本市各级人民政府和街道办事处对居民委员会的工作给予指导、支持和帮助，及时处理居民委员会提出的建议，以及居民委员会反映的居民意见和要求。
指定主体实际经办的核对
-/
def check_d951e40849cc_6 : Rule :=
  ⟨"本市各级人民政府和街道办事处", "本市各级人民政府和街道办事处", "对居民委员会的工作给予指导、支持和帮助，及时处理居民委员会提出的建议，以及居民委员会反映的居民意见和要求", .routine⟩
theorem rule_d951e40849cc_6 (e : Evidence) :
    completed check_d951e40849cc_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d951e40849cc_6.scope = .yes ∧
    e.identity check_d951e40849cc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d951e40849cc_6.office check_d951e40849cc_6.task = .yes ∧
    e.recorded check_d951e40849cc_6.office check_d951e40849cc_6.task = .yes ∧ routeCheck check_d951e40849cc_6.route e = .yes :=
  completed_iff check_d951e40849cc_6 e
example : tests check_d951e40849cc_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十三条（节选）　市、区总工会依法参与监督社会保险基金、住房公积金的管理、使用以及职工最低生活保障标准的实施。
指定主体实际经办的核对
-/
def check_b6dee3f2f244_33 : Rule :=
  ⟨"市、区总工会", "市、区总工会", "依法参与监督社会保险基金、住房公积金的管理、使用以及职工最低生活保障标准的实施", .routine⟩
theorem rule_b6dee3f2f244_33 (e : Evidence) :
    completed check_b6dee3f2f244_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_b6dee3f2f244_33.scope = .yes ∧
    e.identity check_b6dee3f2f244_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b6dee3f2f244_33.office check_b6dee3f2f244_33.task = .yes ∧
    e.recorded check_b6dee3f2f244_33.office check_b6dee3f2f244_33.task = .yes ∧ routeCheck check_b6dee3f2f244_33.route e = .yes :=
  completed_iff check_b6dee3f2f244_33 e
example : tests check_b6dee3f2f244_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十五条（节选）　工会对产业工人开展各类培训教育，支持产业工人参加继续教育，提高产业工人整体技能和素质。
指定主体实际经办的核对
-/
def check_b6dee3f2f244_35 : Rule :=
  ⟨"工会", "工会", "对产业工人开展各类培训教育，支持产业工人参加继续教育，提高产业工人整体技能和素质", .routine⟩
theorem rule_b6dee3f2f244_35 (e : Evidence) :
    completed check_b6dee3f2f244_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_b6dee3f2f244_35.scope = .yes ∧
    e.identity check_b6dee3f2f244_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b6dee3f2f244_35.office check_b6dee3f2f244_35.task = .yes ∧
    e.recorded check_b6dee3f2f244_35.office check_b6dee3f2f244_35.task = .yes ∧ routeCheck check_b6dee3f2f244_35.route e = .yes :=
  completed_iff check_b6dee3f2f244_35 e
example : tests check_b6dee3f2f244_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四十二条（节选）　工会推动企业、事业单位、社会组织建立和实行厂务公开制度，将涉及职工切身利益的规章制度和有关情况，以及生产经营管理的重大事项向职工公开，听取职工意见，接受职工监督。
指定主体实际经办的核对
-/
def check_b6dee3f2f244_42 : Rule :=
  ⟨"工会推动企业、事业单位、社会组织", "工会推动企业、事业单位、社会组织", "建立和实行厂务公开制度，将涉及职工切身利益的规章制度和有关情况，以及生产经营管理的重大事项向职工公开，听取职工意见，接受职工监督", .routine⟩
theorem rule_b6dee3f2f244_42 (e : Evidence) :
    completed check_b6dee3f2f244_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_b6dee3f2f244_42.scope = .yes ∧
    e.identity check_b6dee3f2f244_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b6dee3f2f244_42.office check_b6dee3f2f244_42.task = .yes ∧
    e.recorded check_b6dee3f2f244_42.office check_b6dee3f2f244_42.task = .yes ∧ routeCheck check_b6dee3f2f244_42.route e = .yes :=
  completed_iff check_b6dee3f2f244_42 e
example : tests check_b6dee3f2f244_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第十二条（节选）　重点收集和管理的档案的具体范围，由市或者区档案行政管理部门确定，并通知有关单位或者个人。
指定主体实际经办的核对
-/
def check_0a6927abf77a_12 : Rule :=
  ⟨"重点收集和管理的档案的具体范围，由", "市或者区档案行政管理部门", "确定，并通知有关单位或者个人", .routine⟩
theorem rule_0a6927abf77a_12 (e : Evidence) :
    completed check_0a6927abf77a_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a6927abf77a_12.scope = .yes ∧
    e.identity check_0a6927abf77a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a6927abf77a_12.office check_0a6927abf77a_12.task = .yes ∧
    e.recorded check_0a6927abf77a_12.office check_0a6927abf77a_12.task = .yes ∧ routeCheck check_0a6927abf77a_12.route e = .yes :=
  completed_iff check_0a6927abf77a_12 e
example : tests check_0a6927abf77a_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第四条（节选）　市和区矿山安全主管部门根据矿山安全监督工作的需要，配备有矿山安全生产专业知识和矿山安全工作经验的矿山安全监督人员。
指定主体实际经办的核对
-/
def check_290ebfbcc630_4 : Rule :=
  ⟨"市和区矿山安全主管部门", "市和区矿山安全主管部门", "根据矿山安全监督工作的需要，配备有矿山安全生产专业知识和矿山安全工作经验的矿山安全监督人员", .routine⟩
theorem rule_290ebfbcc630_4 (e : Evidence) :
    completed check_290ebfbcc630_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_290ebfbcc630_4.scope = .yes ∧
    e.identity check_290ebfbcc630_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_290ebfbcc630_4.office check_290ebfbcc630_4.task = .yes ∧
    e.recorded check_290ebfbcc630_4.office check_290ebfbcc630_4.task = .yes ∧ routeCheck check_290ebfbcc630_4.route e = .yes :=
  completed_iff check_290ebfbcc630_4 e
example : tests check_290ebfbcc630_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第八条（节选）　各级人民政府对红十字会工作给予支持和资助，并保障红十字会依法独立自主地开展工作。
指定主体实际经办的核对
-/
def check_660db7bdec4b_8 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对红十字会工作给予支持和资助，并保障红十字会依法独立自主地开展工作", .routine⟩
theorem rule_660db7bdec4b_8 (e : Evidence) :
    completed check_660db7bdec4b_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_660db7bdec4b_8.scope = .yes ∧
    e.identity check_660db7bdec4b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_660db7bdec4b_8.office check_660db7bdec4b_8.task = .yes ∧
    e.recorded check_660db7bdec4b_8.office check_660db7bdec4b_8.task = .yes ∧ routeCheck check_660db7bdec4b_8.route e = .yes :=
  completed_iff check_660db7bdec4b_8 e
example : tests check_660db7bdec4b_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十四条（节选）　市经济和信息化部门编制工业结构调整目录，指导用能单位对耗能过高的用能产品、设备和生产工艺实施技术改造。
指定主体实际经办的核对
-/
def check_5f0023bddd78_14 : Rule :=
  ⟨"市经济和信息化部门", "市经济和信息化部门", "编制工业结构调整目录，指导用能单位对耗能过高的用能产品、设备和生产工艺实施技术改造", .routine⟩
theorem rule_5f0023bddd78_14 (e : Evidence) :
    completed check_5f0023bddd78_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_5f0023bddd78_14.scope = .yes ∧
    e.identity check_5f0023bddd78_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5f0023bddd78_14.office check_5f0023bddd78_14.task = .yes ∧
    e.recorded check_5f0023bddd78_14.office check_5f0023bddd78_14.task = .yes ∧ routeCheck check_5f0023bddd78_14.route e = .yes :=
  completed_iff check_5f0023bddd78_14 e
example : tests check_5f0023bddd78_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第三十条（节选）　市和区人民政府设立防汛指挥机构，负责领导、组织和统一指挥本行政区域内的防汛抗洪工作。
指定主体实际经办的核对
-/
def check_48a8b1488034_30 : Rule :=
  ⟨"市和区人民政府", "市和区人民政府", "设立防汛指挥机构，负责领导、组织和统一指挥本行政区域内的防汛抗洪工作", .routine⟩
theorem rule_48a8b1488034_30 (e : Evidence) :
    completed check_48a8b1488034_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_48a8b1488034_30.scope = .yes ∧
    e.identity check_48a8b1488034_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_48a8b1488034_30.office check_48a8b1488034_30.task = .yes ∧
    e.recorded check_48a8b1488034_30.office check_48a8b1488034_30.task = .yes ∧ routeCheck check_48a8b1488034_30.route e = .yes :=
  completed_iff check_48a8b1488034_30 e
example : tests check_48a8b1488034_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第九条（节选）　食品品种目录及其相应生产加工要求由区人民政府根据本区实际情况制定。
指定主体实际经办的核对
-/
def check_02061cc0a627_9 : Rule :=
  ⟨"食品品种目录及其相应生产加工要求由", "区人民政府", "根据本区实际情况制定", .routine⟩
theorem rule_02061cc0a627_9 (e : Evidence) :
    completed check_02061cc0a627_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_02061cc0a627_9.scope = .yes ∧
    e.identity check_02061cc0a627_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_02061cc0a627_9.office check_02061cc0a627_9.task = .yes ∧
    e.recorded check_02061cc0a627_9.office check_02061cc0a627_9.task = .yes ∧ routeCheck check_02061cc0a627_9.route e = .yes :=
  completed_iff check_02061cc0a627_9 e
example : tests check_02061cc0a627_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第十九条（节选）　监理单位项目负责人对施工质量承担监理责任。
指定主体实际经办的核对
-/
def check_635dcb8af2d1_19 : Rule :=
  ⟨"监理单位项目负责人", "监理单位项目负责人", "对施工质量承担监理责任", .routine⟩
theorem rule_635dcb8af2d1_19 (e : Evidence) :
    completed check_635dcb8af2d1_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_635dcb8af2d1_19.scope = .yes ∧
    e.identity check_635dcb8af2d1_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_635dcb8af2d1_19.office check_635dcb8af2d1_19.task = .yes ∧
    e.recorded check_635dcb8af2d1_19.office check_635dcb8af2d1_19.task = .yes ∧ routeCheck check_635dcb8af2d1_19.route e = .yes :=
  completed_iff check_635dcb8af2d1_19 e
example : tests check_635dcb8af2d1_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第二十三条（节选）　电子显示装置的设置规范由市城市管理部门组织制定。
指定主体实际经办的核对
-/
def check_a7be32fafc73_23 : Rule :=
  ⟨"电子显示装置的设置规范由", "市城市管理部门", "组织制定", .routine⟩
theorem rule_a7be32fafc73_23 (e : Evidence) :
    completed check_a7be32fafc73_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_a7be32fafc73_23.scope = .yes ∧
    e.identity check_a7be32fafc73_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a7be32fafc73_23.office check_a7be32fafc73_23.task = .yes ∧
    e.recorded check_a7be32fafc73_23.office check_a7be32fafc73_23.task = .yes ∧ routeCheck check_a7be32fafc73_23.route e = .yes :=
  completed_iff check_a7be32fafc73_23 e
example : tests check_a7be32fafc73_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四十二条（节选）　房屋安全鉴定机构对根据本条例第十八条、第三十五条就附着式户外广告设施、大型固定式牌匾标识对建筑物、构筑物安全影响所作的评估结论，承担法律责任。
指定主体实际经办的核对
-/
def check_a7be32fafc73_42 : Rule :=
  ⟨"房屋安全鉴定机构", "房屋安全鉴定机构", "对根据本条例第十八条、第三十五条就附着式户外广告设施、大型固定式牌匾标识对建筑物、构筑物安全影响所作的评估结论，承担法律责任", .routine⟩
theorem rule_a7be32fafc73_42 (e : Evidence) :
    completed check_a7be32fafc73_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_a7be32fafc73_42.scope = .yes ∧
    e.identity check_a7be32fafc73_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a7be32fafc73_42.office check_a7be32fafc73_42.task = .yes ∧
    e.recorded check_a7be32fafc73_42.office check_a7be32fafc73_42.task = .yes ∧ routeCheck check_a7be32fafc73_42.route e = .yes :=
  completed_iff check_a7be32fafc73_42 e
example : tests check_a7be32fafc73_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十六条（节选）　评标由招标人依法组建的评标委员会负责。
指定主体实际经办的核对
-/
def check_2acedd4bc502_26 : Rule :=
  ⟨"评标由", "招标人依法组建的评标委员会", "负责", .routine⟩
theorem rule_2acedd4bc502_26 (e : Evidence) :
    completed check_2acedd4bc502_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_2acedd4bc502_26.scope = .yes ∧
    e.identity check_2acedd4bc502_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2acedd4bc502_26.office check_2acedd4bc502_26.task = .yes ∧
    e.recorded check_2acedd4bc502_26.office check_2acedd4bc502_26.task = .yes ∧ routeCheck check_2acedd4bc502_26.route e = .yes :=
  completed_iff check_2acedd4bc502_26 e
example : tests check_2acedd4bc502_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十二条（节选）　本市建立在京单位协调联动机制，加大诉求信息沟通和协调解决力度，将诉求人提出的属于在京中央和国家机关、国有企事业单位等职责范围内的诉求，及时向有关单位反映情况，推动诉求办理。
指定主体实际经办的核对
-/
def check_d0b8878945dc_22 : Rule :=
  ⟨"本市建立在京单位", "本市建立在京单位", "协调联动机制，加大诉求信息沟通和协调解决力度，将诉求人提出的属于在京中央和国家机关、国有企事业单位等职责范围内的诉求，及时向有关单位反映情况，推动诉求办理", .routine⟩
theorem rule_d0b8878945dc_22 (e : Evidence) :
    completed check_d0b8878945dc_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_d0b8878945dc_22.scope = .yes ∧
    e.identity check_d0b8878945dc_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d0b8878945dc_22.office check_d0b8878945dc_22.task = .yes ∧
    e.recorded check_d0b8878945dc_22.office check_d0b8878945dc_22.task = .yes ∧ routeCheck check_d0b8878945dc_22.route e = .yes :=
  completed_iff check_d0b8878945dc_22 e
example : tests check_d0b8878945dc_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第三十七条（节选）　市人民政府建立健全智慧城市建设统筹调度机制，统筹规划和推进社会治理数字化转型，建立智慧城市规划体系，通过统一的基础设施、智慧终端和共性业务支撑平台，实现城市各系统间信息资源共享和业务协同，提升城市管理和服务的智慧化水平。
指定主体实际经办的核对
-/
def check_38d40b066a52_37 : Rule :=
  ⟨"市人民政府", "市人民政府", "建立健全智慧城市建设统筹调度机制，统筹规划和推进社会治理数字化转型，建立智慧城市规划体系，通过统一的基础设施、智慧终端和共性业务支撑平台，实现城市各系统间信息资源共享和业务协同，提升城市管理和服务的智慧化水平", .routine⟩
theorem rule_38d40b066a52_37 (e : Evidence) :
    completed check_38d40b066a52_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_38d40b066a52_37.scope = .yes ∧
    e.identity check_38d40b066a52_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_38d40b066a52_37.office check_38d40b066a52_37.task = .yes ∧
    e.recorded check_38d40b066a52_37.office check_38d40b066a52_37.task = .yes ∧ routeCheck check_38d40b066a52_37.route e = .yes :=
  completed_iff check_38d40b066a52_37 e
example : tests check_38d40b066a52_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第三十五条（节选）　本市机动车停车相关行业社团组织依照章程，建立健全行业自律制度，参与停车相关政策法规、行业标准、规范的研究制订和宣传贯彻，规范指导会员经营管理，组织开展诚信建设，维护会员合法权益，组织会员开展行业服务质量评价和培训，提高停车服务质量。
指定主体实际经办的核对
-/
def check_68a446d89fc1_35 : Rule :=
  ⟨"本市机动车停车相关行业社团组织", "本市机动车停车相关行业社团组织", "依照章程，建立健全行业自律制度，参与停车相关政策法规、行业标准、规范的研究制订和宣传贯彻，规范指导会员经营管理，组织开展诚信建设，维护会员合法权益，组织会员开展行业服务质量评价和培训，提高停车服务质量", .routine⟩
theorem rule_68a446d89fc1_35 (e : Evidence) :
    completed check_68a446d89fc1_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_68a446d89fc1_35.scope = .yes ∧
    e.identity check_68a446d89fc1_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68a446d89fc1_35.office check_68a446d89fc1_35.task = .yes ∧
    e.recorded check_68a446d89fc1_35.office check_68a446d89fc1_35.task = .yes ∧ routeCheck check_68a446d89fc1_35.route e = .yes :=
  completed_iff check_68a446d89fc1_35 e
example : tests check_68a446d89fc1_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第五条（节选）　市、区生态环境部门对机动车和非道路移动机械排放污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_bb673a918136_5 : Rule :=
  ⟨"市、区生态环境部门", "市、区生态环境部门", "对机动车和非道路移动机械排放污染防治工作实施统一监督管理", .routine⟩
theorem rule_bb673a918136_5 (e : Evidence) :
    completed check_bb673a918136_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_bb673a918136_5.scope = .yes ∧
    e.identity check_bb673a918136_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bb673a918136_5.office check_bb673a918136_5.task = .yes ∧
    e.recorded check_bb673a918136_5.office check_bb673a918136_5.task = .yes ∧ routeCheck check_bb673a918136_5.route e = .yes :=
  completed_iff check_bb673a918136_5 e
example : tests check_bb673a918136_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第八条（节选）　市人民政府建立健全与相关省市的水土保持工作协作机制，推进水土保持规划、水土保持政策措施和技术标准、重点工程、监督防控的协调一致，逐步实现防治进展和监测信息共享，共同预防和治理水土流失。
指定主体实际经办的核对
-/
def check_59c897e1fced_8 : Rule :=
  ⟨"市人民政府", "市人民政府", "建立健全与相关省市的水土保持工作协作机制，推进水土保持规划、水土保持政策措施和技术标准、重点工程、监督防控的协调一致，逐步实现防治进展和监测信息共享，共同预防和治理水土流失", .routine⟩
theorem rule_59c897e1fced_8 (e : Evidence) :
    completed check_59c897e1fced_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_59c897e1fced_8.scope = .yes ∧
    e.identity check_59c897e1fced_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_59c897e1fced_8.office check_59c897e1fced_8.task = .yes ∧
    e.recorded check_59c897e1fced_8.office check_59c897e1fced_8.task = .yes ∧ routeCheck check_59c897e1fced_8.route e = .yes :=
  completed_iff check_59c897e1fced_8 e
example : tests check_59c897e1fced_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第三条（节选）　本规定由本市各级人民政府组织实施。
指定主体实际经办的核对
-/
def check_5f1c931419f0_3 : Rule :=
  ⟨"本规定由", "本市各级人民政府", "组织实施", .routine⟩
theorem rule_5f1c931419f0_3 (e : Evidence) :
    completed check_5f1c931419f0_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_5f1c931419f0_3.scope = .yes ∧
    e.identity check_5f1c931419f0_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5f1c931419f0_3.office check_5f1c931419f0_3.task = .yes ∧
    e.recorded check_5f1c931419f0_3.office check_5f1c931419f0_3.task = .yes ∧ routeCheck check_5f1c931419f0_3.route e = .yes :=
  completed_iff check_5f1c931419f0_3 e
example : tests check_5f1c931419f0_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第十一条（节选）　工会、共青团、妇联等群团组织根据章程，引导、组织有关群体积极参与献血工作。
指定主体实际经办的核对
-/
def check_04091771d681_11 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", "工会、共青团、妇联等群团组织", "根据章程，引导、组织有关群体积极参与献血工作", .routine⟩
theorem rule_04091771d681_11 (e : Evidence) :
    completed check_04091771d681_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_04091771d681_11.scope = .yes ∧
    e.identity check_04091771d681_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_04091771d681_11.office check_04091771d681_11.task = .yes ∧
    e.recorded check_04091771d681_11.office check_04091771d681_11.task = .yes ∧ routeCheck check_04091771d681_11.route e = .yes :=
  completed_iff check_04091771d681_11 e
example : tests check_04091771d681_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第十条（节选）　卫生许可证由卫生计生行政部门定期复验。
指定主体实际经办的核对
-/
def check_9760137ced04_10 : Rule :=
  ⟨"卫生许可证由", "卫生计生行政部门", "定期复验", .routine⟩
theorem rule_9760137ced04_10 (e : Evidence) :
    completed check_9760137ced04_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_9760137ced04_10.scope = .yes ∧
    e.identity check_9760137ced04_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9760137ced04_10.office check_9760137ced04_10.task = .yes ∧
    e.recorded check_9760137ced04_10.office check_9760137ced04_10.task = .yes ∧ routeCheck check_9760137ced04_10.route e = .yes :=
  completed_iff check_9760137ced04_10 e
example : tests check_9760137ced04_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第十二条（节选）　农村简易自来水，由乡、镇人民政府确定机构或者专人负责卫生管理工作。
指定主体实际经办的核对
-/
def check_9760137ced04_12 : Rule :=
  ⟨"农村简易自来水，由", "乡、镇人民政府", "确定机构或者专人负责卫生管理工作", .routine⟩
theorem rule_9760137ced04_12 (e : Evidence) :
    completed check_9760137ced04_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_9760137ced04_12.scope = .yes ∧
    e.identity check_9760137ced04_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9760137ced04_12.office check_9760137ced04_12.task = .yes ∧
    e.recorded check_9760137ced04_12.office check_9760137ced04_12.task = .yes ∧ routeCheck check_9760137ced04_12.route e = .yes :=
  completed_iff check_9760137ced04_12 e
example : tests check_9760137ced04_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十八条（节选）　市、区人民政府在做好突发公共卫生事件应对工作的前提下，统筹谋划改革、发展、稳定等各项工作，支持、服务和保障生产经营活动，促进城市平稳有序运行。
指定主体实际经办的核对
-/
def check_d0d3c410d074_38 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "在做好突发公共卫生事件应对工作的前提下，统筹谋划改革、发展、稳定等各项工作，支持、服务和保障生产经营活动，促进城市平稳有序运行", .routine⟩
theorem rule_d0d3c410d074_38 (e : Evidence) :
    completed check_d0d3c410d074_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_d0d3c410d074_38.scope = .yes ∧
    e.identity check_d0d3c410d074_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d0d3c410d074_38.office check_d0d3c410d074_38.task = .yes ∧
    e.recorded check_d0d3c410d074_38.office check_d0d3c410d074_38.task = .yes ∧ routeCheck check_d0d3c410d074_38.route e = .yes :=
  completed_iff check_d0d3c410d074_38 e
example : tests check_d0d3c410d074_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第五条（节选）　市和区、县人民政府统一组织领导本行政区域内的精神卫生工作。
指定主体实际经办的核对
-/
def check_20a816d10e6c_5 : Rule :=
  ⟨"市和区、县人民政府", "市和区、县人民政府", "统一组织领导本行政区域内的精神卫生工作", .routine⟩
theorem rule_20a816d10e6c_5 (e : Evidence) :
    completed check_20a816d10e6c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a816d10e6c_5.scope = .yes ∧
    e.identity check_20a816d10e6c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a816d10e6c_5.office check_20a816d10e6c_5.task = .yes ∧
    e.recorded check_20a816d10e6c_5.office check_20a816d10e6c_5.task = .yes ∧ routeCheck check_20a816d10e6c_5.route e = .yes :=
  completed_iff check_20a816d10e6c_5 e
example : tests check_20a816d10e6c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第九条（节选）　具体办法由市卫生行政部门另行制定。
指定主体实际经办的核对
-/
def check_20a816d10e6c_9 : Rule :=
  ⟨"具体办法由", "市卫生行政部门", "另行制定", .routine⟩
theorem rule_20a816d10e6c_9 (e : Evidence) :
    completed check_20a816d10e6c_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a816d10e6c_9.scope = .yes ∧
    e.identity check_20a816d10e6c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a816d10e6c_9.office check_20a816d10e6c_9.task = .yes ∧
    e.recorded check_20a816d10e6c_9.office check_20a816d10e6c_9.task = .yes ∧ routeCheck check_20a816d10e6c_9.route e = .yes :=
  completed_iff check_20a816d10e6c_9 e
example : tests check_20a816d10e6c_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第五条（节选）　市人民政府老龄工作领导小组负责对本市老龄事业发展中的重大问题进行调查研究，协调解决需要由有关部门共同参与解决的综合性问题，监督、检查有关维护老年人合法权益的法律、法规的实施。
指定主体共同办理的核对
-/
def check_e5aafec255f5_5 : Rule :=
  ⟨"市人民政府老龄工作领导小组负责对本市老龄事业发展中的重大问题进行调查研究，协调解决需要由", "有关部门", "共同参与解决的综合性问题，监督、检查有关维护老年人合法权益的法律、法规的实施", .coordination⟩
theorem rule_e5aafec255f5_5 (e : Evidence) :
    completed check_e5aafec255f5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e5aafec255f5_5.scope = .yes ∧
    e.identity check_e5aafec255f5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e5aafec255f5_5.office check_e5aafec255f5_5.task = .yes ∧
    e.recorded check_e5aafec255f5_5.office check_e5aafec255f5_5.task = .yes ∧ routeCheck check_e5aafec255f5_5.route e = .yes :=
  completed_iff check_e5aafec255f5_5 e
example : tests check_e5aafec255f5_5 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第八条（节选）　各级人民政府对保护老年人合法权益和敬老、养老成绩显著的单位、家庭和个人以及在从事社会劳动和公益事业中做出突出贡献的老年人予以表彰和奖励。
指定主体实际经办的核对
-/
def check_e5aafec255f5_8 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对保护老年人合法权益和敬老、养老成绩显著的单位、家庭和个人以及在从事社会劳动和公益事业中做出突出贡献的老年人予以表彰和奖励", .routine⟩
theorem rule_e5aafec255f5_8 (e : Evidence) :
    completed check_e5aafec255f5_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_e5aafec255f5_8.scope = .yes ∧
    e.identity check_e5aafec255f5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e5aafec255f5_8.office check_e5aafec255f5_8.task = .yes ∧
    e.recorded check_e5aafec255f5_8.office check_e5aafec255f5_8.task = .yes ∧ routeCheck check_e5aafec255f5_8.route e = .yes :=
  completed_iff check_e5aafec255f5_8 e
example : tests check_e5aafec255f5_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十七条（节选）　关于运营主体、运营期限、运营车辆、从业人员等道路应用试点活动的管理办法由市交通部门制定。
指定主体实际经办的核对
-/
def check_ef82b6b0f7fb_27 : Rule :=
  ⟨"关于运营主体、运营期限、运营车辆、从业人员等道路应用试点活动的管理办法由", "市交通部门", "制定", .routine⟩
theorem rule_ef82b6b0f7fb_27 (e : Evidence) :
    completed check_ef82b6b0f7fb_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef82b6b0f7fb_27.scope = .yes ∧
    e.identity check_ef82b6b0f7fb_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef82b6b0f7fb_27.office check_ef82b6b0f7fb_27.task = .yes ∧
    e.recorded check_ef82b6b0f7fb_27.office check_ef82b6b0f7fb_27.task = .yes ∧ routeCheck check_ef82b6b0f7fb_27.route e = .yes :=
  completed_iff check_ef82b6b0f7fb_27 e
example : tests check_ef82b6b0f7fb_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第二十条（节选）　打击报复见义勇为人员的，由有关机关依法处理。
指定主体实际经办的核对
-/
def check_3a47361a5cba_20 : Rule :=
  ⟨"打击报复见义勇为人员的，由", "有关机关", "依法处理", .routine⟩
theorem rule_3a47361a5cba_20 (e : Evidence) :
    completed check_3a47361a5cba_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_3a47361a5cba_20.scope = .yes ∧
    e.identity check_3a47361a5cba_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3a47361a5cba_20.office check_3a47361a5cba_20.task = .yes ∧
    e.recorded check_3a47361a5cba_20.office check_3a47361a5cba_20.task = .yes ∧ routeCheck check_3a47361a5cba_20.route e = .yes :=
  completed_iff check_3a47361a5cba_20 e
example : tests check_3a47361a5cba_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第十条（节选）　本市道路运输行业协会依照章程，建立健全行业自律制度，规范和指导会员经营行为，组织会员开展诚信建设，提高会员的服务质量，维护会员合法权益，参与道路运输相关政策法规、行业标准的研究制定和宣传贯彻。
指定主体实际经办的核对
-/
def check_80728dd05c7f_10 : Rule :=
  ⟨"本市道路运输行业协会", "本市道路运输行业协会", "依照章程，建立健全行业自律制度，规范和指导会员经营行为，组织会员开展诚信建设，提高会员的服务质量，维护会员合法权益，参与道路运输相关政策法规、行业标准的研究制定和宣传贯彻", .routine⟩
theorem rule_80728dd05c7f_10 (e : Evidence) :
    completed check_80728dd05c7f_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_80728dd05c7f_10.scope = .yes ∧
    e.identity check_80728dd05c7f_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_80728dd05c7f_10.office check_80728dd05c7f_10.task = .yes ∧
    e.recorded check_80728dd05c7f_10.office check_80728dd05c7f_10.task = .yes ∧ routeCheck check_80728dd05c7f_10.route e = .yes :=
  completed_iff check_80728dd05c7f_10 e
example : tests check_80728dd05c7f_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第十四条（节选）　开发区的企业依法享有经营决策、产品销售、机构设置、劳动用工和工资分配等经营自主权。
指定主体实际经办的核对
-/
def check_a4db9d566f2a_14 : Rule :=
  ⟨"开发区的企业", "开发区的企业", "依法享有经营决策、产品销售、机构设置、劳动用工和工资分配等经营自主权", .routine⟩
theorem rule_a4db9d566f2a_14 (e : Evidence) :
    completed check_a4db9d566f2a_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_a4db9d566f2a_14.scope = .yes ∧
    e.identity check_a4db9d566f2a_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a4db9d566f2a_14.office check_a4db9d566f2a_14.task = .yes ∧
    e.recorded check_a4db9d566f2a_14.office check_a4db9d566f2a_14.task = .yes ∧ routeCheck check_a4db9d566f2a_14.route e = .yes :=
  completed_iff check_a4db9d566f2a_14 e
example : tests check_a4db9d566f2a_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
