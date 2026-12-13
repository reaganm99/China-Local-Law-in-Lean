import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第五条（节选）　下列事项可以作为代表议案提出：（一）制定、修改、废止地方性法规，解释地方性法规的事项；（二）需要由省人民代表大会及其常务委员会决定或者批准的本行政区域内的重大事项；（三）省人民代表大会及其常务委员会职权范围内的其他事项。
列举事项的分项归属
-/
def check_e3cb0d9b003f_5 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定、修改、废止地方性法规，解释地方性法规的事项", "需要由省人民代表大会及其常务委员会决定或者批准的本行政区域内的重大事项", "省人民代表大会及其常务委员会职权范围内的其他事项"]⟩
theorem rule_e3cb0d9b003f_5 (e : Evidence) :
    confirmed check_e3cb0d9b003f_5 e = true ↔ e.sameCase = true ∧ e.common check_e3cb0d9b003f_5.head = .yes ∧
      (∃ s ∈ check_e3cb0d9b003f_5.items, matched check_e3cb0d9b003f_5 e s = true) ∧
      (requiresAll check_e3cb0d9b003f_5.mode = true → ∀ s ∈ check_e3cb0d9b003f_5.items, accounted check_e3cb0d9b003f_5 e s = true) :=
  confirmed_iff check_e3cb0d9b003f_5 e
set_option maxRecDepth 4096 in
example : tests check_e3cb0d9b003f_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第八条（节选）　下列资产属于农村集体资产：（一）依法属于村集体经济组织成员集体所有的土地和森林、山岭、草原、荒地、滩涂、水域等资源性资产；（二）村集体经济组织成员集体所有的用于生产经营的建筑物、构筑物、设施设备、库存物品、各种货币资产以及债权、股权等经营性资产；（三）村集体经济组织成员集体所有的用于教育、科学、文化、卫生、体育等公益事业的非经营性资产；（四）村集体经济组织成员集体所有的其他有形和无形资产。
列举事项的分项归属
-/
def check_5d5bd3105c82_8 : Rule :=
  ⟨"下列资产属于农村集体资产：", .candidate, ["依法属于村集体经济组织成员集体所有的土地和森林、山岭、草原、荒地、滩涂、水域等资源性资产", "村集体经济组织成员集体所有的用于生产经营的建筑物、构筑物、设施设备、库存物品、各种货币资产以及债权、股权等经营性资产", "村集体经济组织成员集体所有的用于教育、科学、文化、卫生、体育等公益事业的非经营性资产", "村集体经济组织成员集体所有的其他有形和无形资产"]⟩
theorem rule_5d5bd3105c82_8 (e : Evidence) :
    confirmed check_5d5bd3105c82_8 e = true ↔ e.sameCase = true ∧ e.common check_5d5bd3105c82_8.head = .yes ∧
      (∃ s ∈ check_5d5bd3105c82_8.items, matched check_5d5bd3105c82_8 e s = true) ∧
      (requiresAll check_5d5bd3105c82_8.mode = true → ∀ s ∈ check_5d5bd3105c82_8.items, accounted check_5d5bd3105c82_8 e s = true) :=
  confirmed_iff check_5d5bd3105c82_8 e
set_option maxRecDepth 4096 in
example : tests check_5d5bd3105c82_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第十七条（节选）　经营者不得利用技术手段，通过影响用户选择或者其他方式，实施下列妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的行为：（一）未经其他经营者同意，在其合法提供的网络产品或者服务中，插入链接、强制进行目标跳转；（二）误导、欺骗、强迫用户修改、关闭、卸载其他经营者合法提供的网络产品或者服务；（三）恶意对其他经营者合法提供的网络产品或者服务实施不兼容；（四）未经用户同意下载、安装、运行应用程序，影响其他经营者合法提供的网络产品或者服务正常运行；（五）对非基本功能的应用程序不提供卸载功能或者对应用程序卸载设置障碍，影响其他经营者合法提供的网络产品或者服务正常运行；（六）恶意对其他经营者合法提供的网络产品或者服务实施拦截、过滤、修改、关闭、卸载、下架、屏蔽链接、覆盖内容等干扰行为；（七）其他妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的行为。
列举禁令的行为命中
-/
def check_72fef06329bb_17 : Rule :=
  ⟨"经营者不得利用技术手段，通过影响用户选择或者其他方式，实施下列妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的行为：", .prohibited, ["未经其他经营者同意，在其合法提供的网络产品或者服务中，插入链接、强制进行目标跳转", "误导、欺骗、强迫用户修改、关闭、卸载其他经营者合法提供的网络产品或者服务", "恶意对其他经营者合法提供的网络产品或者服务实施不兼容", "未经用户同意下载、安装、运行应用程序，影响其他经营者合法提供的网络产品或者服务正常运行", "对非基本功能的应用程序不提供卸载功能或者对应用程序卸载设置障碍，影响其他经营者合法提供的网络产品或者服务正常运行", "恶意对其他经营者合法提供的网络产品或者服务实施拦截、过滤、修改、关闭、卸载、下架、屏蔽链接、覆盖内容等干扰行为", "其他妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的行为"]⟩
theorem rule_72fef06329bb_17 (e : Evidence) :
    confirmed check_72fef06329bb_17 e = true ↔ e.sameCase = true ∧ e.common check_72fef06329bb_17.head = .yes ∧
      (∃ s ∈ check_72fef06329bb_17.items, matched check_72fef06329bb_17 e s = true) ∧
      (requiresAll check_72fef06329bb_17.mode = true → ∀ s ∈ check_72fef06329bb_17.items, accounted check_72fef06329bb_17 e s = true) :=
  confirmed_iff check_72fef06329bb_17 e
set_option maxRecDepth 4096 in
example : tests check_72fef06329bb_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第十八条（节选）　遇有下列特殊情况的，经县级以上人民政府审计机关负责人批准，审计机关可以直接持审计通知书实施审计：（一）有证据或者迹象表明被审计单位和有关人员有转移、隐匿、篡改、毁弃财务、会计资料以及与财政收支、财务收支有关的业务、管理等资料，转移、隐匿资产或者串通提供伪证等行为的；（二）办理举报等紧急事项以及协助有关部门查证的；（三）被审计单位涉嫌严重违法、违规的；（四）有其他特殊情况的。
列举事项的分项归属
-/
def check_0c47ceb99515_18 : Rule :=
  ⟨"遇有下列特殊情况的，经县级以上人民政府审计机关负责人批准，审计机关可以直接持审计通知书实施审计：", .candidate, ["有证据或者迹象表明被审计单位和有关人员有转移、隐匿、篡改、毁弃财务、会计资料以及与财政收支、财务收支有关的业务、管理等资料，转移、隐匿资产或者串通提供伪证等行为的", "办理举报等紧急事项以及协助有关部门查证的", "被审计单位涉嫌严重违法、违规的", "有其他特殊情况的"]⟩
theorem rule_0c47ceb99515_18 (e : Evidence) :
    confirmed check_0c47ceb99515_18 e = true ↔ e.sameCase = true ∧ e.common check_0c47ceb99515_18.head = .yes ∧
      (∃ s ∈ check_0c47ceb99515_18.items, matched check_0c47ceb99515_18 e s = true) ∧
      (requiresAll check_0c47ceb99515_18.mode = true → ∀ s ∈ check_0c47ceb99515_18.items, accounted check_0c47ceb99515_18 e s = true) :=
  confirmed_iff check_0c47ceb99515_18 e
set_option maxRecDepth 4096 in
example : tests check_0c47ceb99515_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第十八条（节选）　技术合同认定登记机构对当事人所提交的合同文本和相关材料进行审查和认定，其主要事项是：（一）对是否属于技术合同进行认定；（二）进行分类登记；（三）核定技术性收入。
列举事项的分项归属
-/
def check_ab5d506e1e08_18 : Rule :=
  ⟨"技术合同认定登记机构对当事人所提交的合同文本和相关材料进行审查和认定，其主要事项是：", .candidate, ["对是否属于技术合同进行认定", "进行分类登记", "核定技术性收入"]⟩
theorem rule_ab5d506e1e08_18 (e : Evidence) :
    confirmed check_ab5d506e1e08_18 e = true ↔ e.sameCase = true ∧ e.common check_ab5d506e1e08_18.head = .yes ∧
      (∃ s ∈ check_ab5d506e1e08_18.items, matched check_ab5d506e1e08_18 e s = true) ∧
      (requiresAll check_ab5d506e1e08_18.mode = true → ∀ s ∈ check_ab5d506e1e08_18.items, accounted check_ab5d506e1e08_18 e s = true) :=
  confirmed_iff check_ab5d506e1e08_18 e
set_option maxRecDepth 4096 in
example : tests check_ab5d506e1e08_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第十四条（节选）　行政机关实施下列行为，不得因所有制形式不同设置不平等标准或者条件：（一）制定、实施各类规划和产业政策；（二）土地供应；（三）分配能耗指标；（四）制定、实施污染物排放标准；（五）制定、分配主要污染物排污权指标；（六）实施公共数据开放；（七）其他资源要素配置和行政管理行为。
列举禁令的行为命中
-/
def check_e1daa62f07b2_14 : Rule :=
  ⟨"行政机关实施下列行为，不得因所有制形式不同设置不平等标准或者条件：", .prohibited, ["制定、实施各类规划和产业政策", "土地供应", "分配能耗指标", "制定、实施污染物排放标准", "制定、分配主要污染物排污权指标", "实施公共数据开放", "其他资源要素配置和行政管理行为"]⟩
theorem rule_e1daa62f07b2_14 (e : Evidence) :
    confirmed check_e1daa62f07b2_14 e = true ↔ e.sameCase = true ∧ e.common check_e1daa62f07b2_14.head = .yes ∧
      (∃ s ∈ check_e1daa62f07b2_14.items, matched check_e1daa62f07b2_14 e s = true) ∧
      (requiresAll check_e1daa62f07b2_14.mode = true → ∀ s ∈ check_e1daa62f07b2_14.items, accounted check_e1daa62f07b2_14 e s = true) :=
  confirmed_iff check_e1daa62f07b2_14 e
set_option maxRecDepth 4096 in
example : tests check_e1daa62f07b2_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第二十七条（节选）　涉及本行业职工切身利益的下列事项可以进行行业性集体协商，签订行业性集体合同：（一）本行业的最低工资标准；（二）本行业工资调整幅度；（三）本行业同类工种的定额标准；（四）本行业各工种、岗位的劳动安全与卫生标准；（五）本行业的女职工劳动保护待遇；（六）本行业各工种、岗位的职工培训制度；（七）其他需要进行行业性集体协商的事项。
列举事项的分项归属
-/
def check_b368bf21137f_27 : Rule :=
  ⟨"涉及本行业职工切身利益的下列事项可以进行行业性集体协商，签订行业性集体合同：", .candidate, ["本行业的最低工资标准", "本行业工资调整幅度", "本行业同类工种的定额标准", "本行业各工种、岗位的劳动安全与卫生标准", "本行业的女职工劳动保护待遇", "本行业各工种、岗位的职工培训制度", "其他需要进行行业性集体协商的事项"]⟩
theorem rule_b368bf21137f_27 (e : Evidence) :
    confirmed check_b368bf21137f_27 e = true ↔ e.sameCase = true ∧ e.common check_b368bf21137f_27.head = .yes ∧
      (∃ s ∈ check_b368bf21137f_27.items, matched check_b368bf21137f_27 e s = true) ∧
      (requiresAll check_b368bf21137f_27.mode = true → ∀ s ∈ check_b368bf21137f_27.items, accounted check_b368bf21137f_27 e s = true) :=
  confirmed_iff check_b368bf21137f_27 e
set_option maxRecDepth 4096 in
example : tests check_b368bf21137f_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第二十八条（节选）　涉及本区域职工切身利益的下列事项可以进行区域性集体协商，签订区域性集体合同：（一）本区域的最低工资标准；（二）本区域工资调整幅度；（三）本区域劳动安全与卫生标准；（四）本区域的女职工劳动保护待遇；（五）其他需要进行区域性集体协商的事项。
列举事项的分项归属
-/
def check_b368bf21137f_28 : Rule :=
  ⟨"涉及本区域职工切身利益的下列事项可以进行区域性集体协商，签订区域性集体合同：", .candidate, ["本区域的最低工资标准", "本区域工资调整幅度", "本区域劳动安全与卫生标准", "本区域的女职工劳动保护待遇", "其他需要进行区域性集体协商的事项"]⟩
theorem rule_b368bf21137f_28 (e : Evidence) :
    confirmed check_b368bf21137f_28 e = true ↔ e.sameCase = true ∧ e.common check_b368bf21137f_28.head = .yes ∧
      (∃ s ∈ check_b368bf21137f_28.items, matched check_b368bf21137f_28 e s = true) ∧
      (requiresAll check_b368bf21137f_28.mode = true → ∀ s ∈ check_b368bf21137f_28.items, accounted check_b368bf21137f_28 e s = true) :=
  confirmed_iff check_b368bf21137f_28 e
set_option maxRecDepth 4096 in
example : tests check_b368bf21137f_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
