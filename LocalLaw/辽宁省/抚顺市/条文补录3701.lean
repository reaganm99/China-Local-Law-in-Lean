import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第三十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_b5313527971d_35 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_b5313527971d_35 (e : Evidence) :
    favorable (review check_b5313527971d_35 e) ↔ supported check_b5313527971d_35 e :=
  review_iff check_b5313527971d_35 e
example : tests check_b5313527971d_35 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第十九条（节选）　居民住宅区内安装电梯、水泵、变压器等共用设施设备的，建设单位应当合理设置，采取减少震动、降低噪声的措施，符合建筑环境通用规范、民用建筑隔声设计相关标准要求。
条件履责分支核对
-/
def check_eddb072bf372_19 : Rule := ⟨"居民住宅区内安装电梯、水泵、变压器等共用设施设备的", .caseFact, "建设单位", .duty, "合理设置，采取减少震动、降低噪声的措施，符合建筑环境通用规范、民用建筑隔声设计相关标准要求"⟩
theorem rule_eddb072bf372_19 (e : Evidence) :
    favorable (review check_eddb072bf372_19 e) ↔ supported check_eddb072bf372_19 e :=
  review_iff check_eddb072bf372_19 e
example : tests check_eddb072bf372_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第二十一条（节选）　在噪声敏感建筑物集中区域从事动物经营活动或者饲养宠物、家畜家禽的，应当采取有效措施，防止噪声污染。
条件履责分支核对
-/
def check_eddb072bf372_21 : Rule := ⟨"在噪声敏感建筑物集中区域从事动物经营活动或者饲养宠物、家畜家禽的", .caseFact, "", .duty, "采取有效措施，防止噪声污染"⟩
theorem rule_eddb072bf372_21 (e : Evidence) :
    favorable (review check_eddb072bf372_21 e) ↔ supported check_eddb072bf372_21 e :=
  review_iff check_eddb072bf372_21 e
example : tests check_eddb072bf372_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第二十八条（节选）　在公共交通运输工具上播放电视、广播、使用通讯工具以及机动车音响器材的，应当控制音量，防止噪声污染。
条件履责分支核对
-/
def check_eddb072bf372_28 : Rule := ⟨"在公共交通运输工具上播放电视、广播、使用通讯工具以及机动车音响器材的", .caseFact, "", .duty, "控制音量，防止噪声污染"⟩
theorem rule_eddb072bf372_28 (e : Evidence) :
    favorable (review check_eddb072bf372_28 e) ↔ supported check_eddb072bf372_28 e :=
  review_iff check_eddb072bf372_28 e
example : tests check_eddb072bf372_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第十六条（节选）　地方铁路运输的货物需要经由国家铁路运输的，地方铁路运输企业应当执行国家铁路运输计划，按照运输协议实施交接、运输。
条件履责分支核对
-/
def check_970e82d344b8_16 : Rule := ⟨"地方铁路运输的货物需要经由国家铁路运输的", .caseFact, "地方铁路运输企业", .duty, "执行国家铁路运输计划，按照运输协议实施交接、运输"⟩
theorem rule_970e82d344b8_16 (e : Evidence) :
    favorable (review check_970e82d344b8_16 e) ↔ supported check_970e82d344b8_16 e :=
  review_iff check_970e82d344b8_16 e
example : tests check_970e82d344b8_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二十九条（节选）　单独建设建筑小品、城市雕塑的，建设单位应当持土地使用权证书、现状地形图、施工图以及有关部门的批准文件等材料，向城乡规划主管部门申请办理建设工程规划许可证。
条件履责分支核对
-/
def check_65f26fa73389_29 : Rule := ⟨"单独建设建筑小品、城市雕塑的", .caseFact, "建设单位", .duty, "持土地使用权证书、现状地形图、施工图以及有关部门的批准文件等材料，向城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_65f26fa73389_29 (e : Evidence) :
    favorable (review check_65f26fa73389_29 e) ↔ supported check_65f26fa73389_29 e :=
  review_iff check_65f26fa73389_29 e
example : tests check_65f26fa73389_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第十五条（节选）　城市公共供水管网覆盖范围内，公共供水能力能够满足生活、生产和其他用水需要的，不得擅自新建、扩建或者改建供水设施。
条件禁令分支核对
-/
def check_80292d0d0b18_15 : Rule := ⟨"城市公共供水管网覆盖范围内，公共供水能力能够满足生活、生产和其他用水需要的", .caseFact, "", .ban, "擅自新建、扩建或者改建供水设施"⟩
theorem rule_80292d0d0b18_15 (e : Evidence) :
    favorable (review check_80292d0d0b18_15 e) ↔ supported check_80292d0d0b18_15 e :=
  review_iff check_80292d0d0b18_15 e
example : tests check_80292d0d0b18_15 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第七条（节选）　自然资源部门在组织编制控制性详细规划时，应当保障城市公共交通规划确定的场站等客运服务设施用地，明确其范围、功能布局和控制要求。
当时履责分支核对
-/
def check_3b5b6e0a5ba0_7 : Rule := ⟨"自然资源部门在组织编制控制性详细规划时", .atEvent, "", .duty, "保障城市公共交通规划确定的场站等客运服务设施用地，明确其范围、功能布局和控制要求"⟩
theorem rule_3b5b6e0a5ba0_7 (e : Evidence) :
    favorable (review check_3b5b6e0a5ba0_7 e) ↔ supported check_3b5b6e0a5ba0_7 e :=
  review_iff check_3b5b6e0a5ba0_7 e
example : tests check_3b5b6e0a5ba0_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十五条（节选）　道路规划红线或者现状道路边线与建（构）筑物之间承担公共交通功能的非政府性投资建设道路，符合城市道路建设标准的，产权单位可以移交县（区）城市道路管理行政部门组织养护、维修；
条件授权分支核对
-/
def check_2a502540e6cd_15 : Rule := ⟨"道路规划红线或者现状道路边线与建（构）筑物之间承担公共交通功能的非政府性投资建设道路，符合城市道路建设标准的", .caseFact, "产权单位", .permission, "移交县（区）城市道路管理行政部门组织养护、维修"⟩
theorem rule_2a502540e6cd_15 (e : Evidence) :
    favorable (review check_2a502540e6cd_15 e) ↔ supported check_2a502540e6cd_15 e :=
  review_iff check_2a502540e6cd_15 e
example : tests check_2a502540e6cd_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第三十一条（节选）　乘客投诉计价器失准的，道路运输管理机构应当与乘客、客运出租汽车经营者共同封存计价器装置，送质量技术监督部门校验。
条件履责分支核对
-/
def check_b84f5c8a54a7_31 : Rule := ⟨"乘客投诉计价器失准的", .caseFact, "道路运输管理机构", .duty, "与乘客、客运出租汽车经营者共同封存计价器装置，送质量技术监督部门校验"⟩
theorem rule_b84f5c8a54a7_31 (e : Evidence) :
    favorable (review check_b84f5c8a54a7_31 e) ↔ supported check_b84f5c8a54a7_31 e :=
  review_iff check_b84f5c8a54a7_31 e
example : tests check_b84f5c8a54a7_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第十条（节选）　技术合同订立后，当事人需要申请认定登记的，应当持真实、完整的中文书面技术合同文本原件和相关附件，向经认可的技术合同登记机构申请技术合同认定登记。
条件履责分支核对
-/
def check_c890c1d4b3fe_10 : Rule := ⟨"技术合同订立后，当事人需要申请认定登记的", .caseFact, "", .duty, "持真实、完整的中文书面技术合同文本原件和相关附件，向经认可的技术合同登记机构申请技术合同认定登记"⟩
theorem rule_c890c1d4b3fe_10 (e : Evidence) :
    favorable (review check_c890c1d4b3fe_10 e) ↔ supported check_c890c1d4b3fe_10 e :=
  review_iff check_c890c1d4b3fe_10 e
example : tests check_c890c1d4b3fe_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第五十九条（节选）　在已竣工交付使用的居民住宅楼内进行室内装饰装修的，业主应当事先告知物业服务人，遵守物业服务人提示的合理注意事项。
条件履责分支核对
-/
def check_59f22f234ef8_59 : Rule := ⟨"在已竣工交付使用的居民住宅楼内进行室内装饰装修的", .caseFact, "业主", .duty, "事先告知物业服务人，遵守物业服务人提示的合理注意事项"⟩
theorem rule_59f22f234ef8_59 (e : Evidence) :
    favorable (review check_59f22f234ef8_59 e) ↔ supported check_59f22f234ef8_59 e :=
  review_iff check_59f22f234ef8_59 e
example : tests check_59f22f234ef8_59 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十五条（节选）　因矿产资源勘查、开采、加工矿产品和工程建设等活动造成地质环境破坏或者引发地质灾害的，行为人为治理责任人，给他人造成损害的，应当赔偿损失。
条件履责分支核对
-/
def check_c77d50ab62f6_15 : Rule := ⟨"因矿产资源勘查、开采、加工矿产品和工程建设等活动造成地质环境破坏或者引发地质灾害的，行为人为治理责任人，给他人造成损害的", .caseFact, "", .duty, "赔偿损失"⟩
theorem rule_c77d50ab62f6_15 (e : Evidence) :
    favorable (review check_c77d50ab62f6_15 e) ↔ supported check_c77d50ab62f6_15 e :=
  review_iff check_c77d50ab62f6_15 e
example : tests check_c77d50ab62f6_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第十四条（节选）　非国有不可移动资源有损毁危险，所有人不具备修缮能力的，县（区）人民政府应当给予帮助。
条件履责分支核对
-/
def check_b828ce1a951d_14 : Rule := ⟨"非国有不可移动资源有损毁危险，所有人不具备修缮能力的", .caseFact, "县（区）人民政府", .duty, "给予帮助"⟩
theorem rule_b828ce1a951d_14 (e : Evidence) :
    favorable (review check_b828ce1a951d_14 e) ↔ supported check_b828ce1a951d_14 e :=
  review_iff check_b828ce1a951d_14 e
example : tests check_b828ce1a951d_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第三十五条（节选）　企业用于科学技术研究开发的仪器、设备，凡符合国家税收政策规定的，可以加速折旧。
条件授权分支核对
-/
def check_a3d245287a44_35 : Rule := ⟨"企业用于科学技术研究开发的仪器、设备，凡符合国家税收政策规定的", .caseFact, "", .permission, "加速折旧"⟩
theorem rule_a3d245287a44_35 (e : Evidence) :
    favorable (review check_a3d245287a44_35 e) ↔ supported check_a3d245287a44_35 e :=
  review_iff check_a3d245287a44_35 e
example : tests check_a3d245287a44_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
