import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第五条（节选）　步行街区所属街道办事处应当配合街区管理机构做好步行街区相关工作。
适用语境与履行义务
-/
def check_e068ee31c40a_5 : Rule :=
  ⟨"步行街区所属街道办事处", "步行街区所属街道办事处", "", "配合街区管理机构做好步行街区相关工作", .duty⟩
theorem rule_e068ee31c40a_5 (e : Evidence) :
    review check_e068ee31c40a_5 e = outcome check_e068ee31c40a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e068ee31c40a_5.context = .yes ∧ e.party check_e068ee31c40a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e068ee31c40a_5.action = .yes ∧ qualification check_e068ee31c40a_5 e = .yes :=
  review_iff check_e068ee31c40a_5 e
example : tests check_e068ee31c40a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第十八条（节选）　对事实清楚、证据确凿、且情节较轻的违反劳动保障法律、法规或者规章的行为，劳动保障监察人员可以当场处理。
适用语境与选择办理
-/
def check_0827004afcca_18 : Rule :=
  ⟨"对事实清楚、证据确凿、且情节较轻的违反劳动保障法律、法规或者规章的行为", "劳动保障监察人员", "", "当场处理", .choice⟩
theorem rule_0827004afcca_18 (e : Evidence) :
    review check_0827004afcca_18 e = outcome check_0827004afcca_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0827004afcca_18.context = .yes ∧ e.party check_0827004afcca_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0827004afcca_18.action = .yes ∧ qualification check_0827004afcca_18 e = .yes :=
  review_iff check_0827004afcca_18 e
example : tests check_0827004afcca_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第六十条（节选）　社会资本参与国有历史建筑保护利用的，在不改变国有历史建筑所有权的前提下，投资人可以享有一定的使用权和收益权，并通过合同约定双方有关国有历史建筑保护的权利与义务。
适用语境与选择办理
-/
def check_826390397154_60 : Rule :=
  ⟨"社会资本参与国有历史建筑保护利用的，在不改变国有历史建筑所有权的前提下", "投资人", "", "享有一定的使用权和收益权，并通过合同约定双方有关国有历史建筑保护的权利与义务", .choice⟩
theorem rule_826390397154_60 (e : Evidence) :
    review check_826390397154_60 e = outcome check_826390397154_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_826390397154_60.context = .yes ∧ e.party check_826390397154_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_826390397154_60.action = .yes ∧ qualification check_826390397154_60 e = .yes :=
  review_iff check_826390397154_60 e
example : tests check_826390397154_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第二十七条（节选）　建设项目选址应当节约、集约利用土地，合理、集中布局，控制拆除在合理使用寿命内的建筑物。
适用语境与履行义务
-/
def check_74a9f6ad62ef_27 : Rule :=
  ⟨"建设项目选址", "建设项目选址", "", "节约、集约利用土地，合理、集中布局，控制拆除在合理使用寿命内的建筑物", .duty⟩
theorem rule_74a9f6ad62ef_27 (e : Evidence) :
    review check_74a9f6ad62ef_27 e = outcome check_74a9f6ad62ef_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_74a9f6ad62ef_27.context = .yes ∧ e.party check_74a9f6ad62ef_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74a9f6ad62ef_27.action = .yes ∧ qualification check_74a9f6ad62ef_27 e = .yes :=
  review_iff check_74a9f6ad62ef_27 e
example : tests check_74a9f6ad62ef_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四十条（节选）　对已经制定城市、镇控制性详细规划尚未进行建设的区域，市、县（市）人民政府应当根据城市、镇的发展进程，兼顾规划实施和农村发展的实际需要，制定专项控制规划，合理确定控制范围、控制时限和控制方式。
适用语境与履行义务
-/
def check_74a9f6ad62ef_40 : Rule :=
  ⟨"对已经制定城市、镇控制性详细规划尚未进行建设的区域", "市、县（市）人民政府", "", "根据城市、镇的发展进程，兼顾规划实施和农村发展的实际需要，制定专项控制规划，合理确定控制范围、控制时限和控制方式", .duty⟩
theorem rule_74a9f6ad62ef_40 (e : Evidence) :
    review check_74a9f6ad62ef_40 e = outcome check_74a9f6ad62ef_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_74a9f6ad62ef_40.context = .yes ∧ e.party check_74a9f6ad62ef_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74a9f6ad62ef_40.action = .yes ∧ qualification check_74a9f6ad62ef_40 e = .yes :=
  review_iff check_74a9f6ad62ef_40 e
example : tests check_74a9f6ad62ef_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二十条（节选）　产生的噪声、振动不得超过国家规定的排放标准。
适用语境与禁止行为
-/
def check_bc0254bd9d34_20 : Rule :=
  ⟨"产生的噪声、振动", "产生的噪声、振动", "", "超过国家规定的排放标准", .ban⟩
theorem rule_bc0254bd9d34_20 (e : Evidence) :
    review check_bc0254bd9d34_20 e = outcome check_bc0254bd9d34_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc0254bd9d34_20.context = .yes ∧ e.party check_bc0254bd9d34_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc0254bd9d34_20.action = .yes ∧ qualification check_bc0254bd9d34_20 e = .yes :=
  review_iff check_bc0254bd9d34_20 e
example : tests check_bc0254bd9d34_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第七条（节选）　广播、电视、报刊等媒体应当开展环境卫生方面的公益性宣传，倡导公众尊重环卫作业人员的劳动成果。
适用语境与履行义务
-/
def check_9f4c47e96ee3_7 : Rule :=
  ⟨"广播、电视、报刊等媒体", "广播、电视、报刊等媒体", "", "开展环境卫生方面的公益性宣传，倡导公众尊重环卫作业人员的劳动成果", .duty⟩
theorem rule_9f4c47e96ee3_7 (e : Evidence) :
    review check_9f4c47e96ee3_7 e = outcome check_9f4c47e96ee3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f4c47e96ee3_7.context = .yes ∧ e.party check_9f4c47e96ee3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f4c47e96ee3_7.action = .yes ∧ qualification check_9f4c47e96ee3_7 e = .yes :=
  review_iff check_9f4c47e96ee3_7 e
example : tests check_9f4c47e96ee3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第五十三条（节选）　绿地占用、挖掘赔偿费及树木赔偿费标准应当由发展和改革、财政、城市绿化主管部门共同拟定，报市人民政府批准。
适用语境与履行义务
-/
def check_89070957948b_53 : Rule :=
  ⟨"绿地占用、挖掘赔偿费及树木赔偿费标准", "绿地占用、挖掘赔偿费及树木赔偿费标准", "", "由发展和改革、财政、城市绿化主管部门共同拟定，报市人民政府批准", .duty⟩
theorem rule_89070957948b_53 (e : Evidence) :
    review check_89070957948b_53 e = outcome check_89070957948b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_89070957948b_53.context = .yes ∧ e.party check_89070957948b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89070957948b_53.action = .yes ∧ qualification check_89070957948b_53 e = .yes :=
  review_iff check_89070957948b_53 e
example : tests check_89070957948b_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第三条（节选）　交通运输、市场监管等管理部门应当按照职责做好摩托车的相关管理工作。
适用语境与履行义务
-/
def check_f3464ab0702f_3 : Rule :=
  ⟨"交通运输、市场监管等管理部门", "交通运输、市场监管等管理部门", "", "按照职责做好摩托车的相关管理工作", .duty⟩
theorem rule_f3464ab0702f_3 (e : Evidence) :
    review check_f3464ab0702f_3 e = outcome check_f3464ab0702f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3464ab0702f_3.context = .yes ∧ e.party check_f3464ab0702f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3464ab0702f_3.action = .yes ∧ qualification check_f3464ab0702f_3 e = .yes :=
  review_iff check_f3464ab0702f_3 e
example : tests check_f3464ab0702f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第五条（节选）　驾驶摩托车应当持有准许驾驶该类型机动车驾驶证。
适用语境与履行义务
-/
def check_f3464ab0702f_5 : Rule :=
  ⟨"驾驶摩托车", "驾驶摩托车", "", "持有准许驾驶该类型机动车驾驶证", .duty⟩
theorem rule_f3464ab0702f_5 (e : Evidence) :
    review check_f3464ab0702f_5 e = outcome check_f3464ab0702f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3464ab0702f_5.context = .yes ∧ e.party check_f3464ab0702f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3464ab0702f_5.action = .yes ∧ qualification check_f3464ab0702f_5 e = .yes :=
  review_iff check_f3464ab0702f_5 e
example : tests check_f3464ab0702f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第七条（节选）　快递等企业使用的载运货物三轮摩托车应当符合国家机动车强制标准并进行机动车登记。
适用语境与履行义务
-/
def check_f3464ab0702f_7 : Rule :=
  ⟨"快递等企业使用的载运货物三轮摩托车", "快递等企业使用的载运货物三轮摩托车", "", "符合国家机动车强制标准并进行机动车登记", .duty⟩
theorem rule_f3464ab0702f_7 (e : Evidence) :
    review check_f3464ab0702f_7 e = outcome check_f3464ab0702f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3464ab0702f_7.context = .yes ∧ e.party check_f3464ab0702f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3464ab0702f_7.action = .yes ∧ qualification check_f3464ab0702f_7 e = .yes :=
  review_iff check_f3464ab0702f_7 e
example : tests check_f3464ab0702f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十三条（节选）　市人民政府和沿江区、县人民政府应当依托革命旧址、遗址和纪念设施，打造沿江红色旅游产品，推广沿江红色旅游精品线路，彰显哈尔滨为中国革命和建设作出的贡献，传承红色基因，赓续红色血脉。
适用语境与履行义务
-/
def check_f97717d27600_13 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府", "市人民政府和沿江区、县人民政府", "", "依托革命旧址、遗址和纪念设施，打造沿江红色旅游产品，推广沿江红色旅游精品线路，彰显哈尔滨为中国革命和建设作出的贡献，传承红色基因，赓续红色血脉", .duty⟩
theorem rule_f97717d27600_13 (e : Evidence) :
    review check_f97717d27600_13 e = outcome check_f97717d27600_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97717d27600_13.context = .yes ∧ e.party check_f97717d27600_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97717d27600_13.action = .yes ∧ qualification check_f97717d27600_13 e = .yes :=
  review_iff check_f97717d27600_13 e
example : tests check_f97717d27600_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第九条（节选）　河道整治应当严格按照规划实施，依据河道监测资料对整治方案进行科学论证。
适用语境与履行义务
-/
def check_1011717703fe_9 : Rule :=
  ⟨"河道整治", "河道整治", "", "严格按照规划实施，依据河道监测资料对整治方案进行科学论证", .duty⟩
theorem rule_1011717703fe_9 (e : Evidence) :
    review check_1011717703fe_9 e = outcome check_1011717703fe_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1011717703fe_9.context = .yes ∧ e.party check_1011717703fe_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1011717703fe_9.action = .yes ∧ qualification check_1011717703fe_9 e = .yes :=
  review_iff check_1011717703fe_9 e
example : tests check_1011717703fe_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第三十七条（节选）　对未经听证会质证、辩论的证据材料、书面陈述，应当在听证记录中予以说明。
适用语境与履行义务
-/
def check_38db80434386_37 : Rule :=
  ⟨"对未经听证会质证、辩论的证据材料、书面陈述", "对未经听证会质证、辩论的证据材料、书面陈述", "", "在听证记录中予以说明", .duty⟩
theorem rule_38db80434386_37 (e : Evidence) :
    review check_38db80434386_37 e = outcome check_38db80434386_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_38db80434386_37.context = .yes ∧ e.party check_38db80434386_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38db80434386_37.action = .yes ∧ qualification check_38db80434386_37 e = .yes :=
  review_iff check_38db80434386_37 e
example : tests check_38db80434386_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第三条（节选）　开放促进工作应当解放思想、改革创新、真抓实干、久久为功，以国内大循环促进对外开放，构建立足东北亚、对接俄罗斯、联通东南亚、辐射欧美非的开放合作网络。
适用语境与履行义务
-/
def check_d11c90ac11e8_3 : Rule :=
  ⟨"开放促进工作", "开放促进工作", "", "解放思想、改革创新、真抓实干、久久为功，以国内大循环促进对外开放，构建立足东北亚、对接俄罗斯、联通东南亚、辐射欧美非的开放合作网络", .duty⟩
theorem rule_d11c90ac11e8_3 (e : Evidence) :
    review check_d11c90ac11e8_3 e = outcome check_d11c90ac11e8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d11c90ac11e8_3.context = .yes ∧ e.party check_d11c90ac11e8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d11c90ac11e8_3.action = .yes ∧ qualification check_d11c90ac11e8_3 e = .yes :=
  review_iff check_d11c90ac11e8_3 e
example : tests check_d11c90ac11e8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
