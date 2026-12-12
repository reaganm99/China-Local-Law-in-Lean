import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第十二条（节选）　规划预留的教育用地，用于举办民办义务教育的，应当采取政府购买服务或者与民办学校举办者签订协议的形式，保证普及片区内适龄儿童、少年享受公办义务教育政策的同等待遇入学。
条件履责分支核对
-/
def check_7629b2acbbe3_12 : Rule := ⟨"规划预留的教育用地，用于举办民办义务教育的", .caseFact, "", .duty, "采取政府购买服务或者与民办学校举办者签订协议的形式，保证普及片区内适龄儿童、少年享受公办义务教育政策的同等待遇入学"⟩
theorem rule_7629b2acbbe3_12 (e : Evidence) :
    favorable (review check_7629b2acbbe3_12 e) ↔ supported check_7629b2acbbe3_12 e :=
  review_iff check_7629b2acbbe3_12 e
example : tests check_7629b2acbbe3_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_b974e8d83f89_32 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_b974e8d83f89_32 (e : Evidence) :
    favorable (review check_b974e8d83f89_32 e) ↔ supported check_b974e8d83f89_32 e :=
  review_iff check_b974e8d83f89_32 e
example : tests check_b974e8d83f89_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一或者解释、修改、废止的法规案，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决。
条件授权分支核对
-/
def check_b974e8d83f89_33 : Rule := ⟨"列入常务委员会会议议程的法规案，调整事项较为单一或者解释、修改、废止的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_b974e8d83f89_33 (e : Evidence) :
    favorable (review check_b974e8d83f89_33 e) ↔ supported check_b974e8d83f89_33 e :=
  review_iff check_b974e8d83f89_33 e
example : tests check_b974e8d83f89_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十三条（节选）　市人民政府收到书面审查意见后，应当在两个月内提出是否修改或者废止的意见，并向法制委员会反馈。
事后履责分支核对
-/
def check_b974e8d83f89_63 : Rule := ⟨"市人民政府收到书面审查意见后", .after, "", .duty, "在两个月内提出是否修改或者废止的意见，并向法制委员会反馈"⟩
theorem rule_b974e8d83f89_63 (e : Evidence) :
    favorable (review check_b974e8d83f89_63 e) ↔ supported check_b974e8d83f89_63 e :=
  review_iff check_b974e8d83f89_63 e
example : tests check_b974e8d83f89_63 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第二十三条（节选）　因政府进行奇和洞遗址保护，单位和个人的合法权益受到损害，造成财产损失的，应当依法给予公平、合理的补偿。
条件履责分支核对
-/
def check_dc40a8f26159_23 : Rule := ⟨"因政府进行奇和洞遗址保护，单位和个人的合法权益受到损害，造成财产损失的", .caseFact, "", .duty, "依法给予公平、合理的补偿"⟩
theorem rule_dc40a8f26159_23 (e : Evidence) :
    favorable (review check_dc40a8f26159_23 e) ↔ supported check_dc40a8f26159_23 e :=
  review_iff check_dc40a8f26159_23 e
example : tests check_dc40a8f26159_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第三十条（节选）　在河道岸线保护范围内从事桥梁、码头、道路、渡口、管道、缆线、取水口、排污口和沿河滨江绿地、绿道、公园等工程建设活动，因施工需要建设有关临时设施或者占用河道工程及其配套设施的，施工单位应当在施工结束后或者使用期限届满前拆除，并在工程竣工验收前完成有关修复、清淤和废渣废料清理等工作，恢复河道自然形态。
条件履责分支核对
-/
def check_e2176cbef33e_30 : Rule := ⟨"在河道岸线保护范围内从事桥梁、码头、道路、渡口、管道、缆线、取水口、排污口和沿河滨江绿地、绿道、公园等工程建设活动，因施工需要建设有关临时设施或者占用河道工程及其配套设施的", .caseFact, "施工单位", .duty, "在施工结束后或者使用期限届满前拆除，并在工程竣工验收前完成有关修复、清淤和废渣废料清理等工作，恢复河道自然形态"⟩
theorem rule_e2176cbef33e_30 (e : Evidence) :
    favorable (review check_e2176cbef33e_30 e) ↔ supported check_e2176cbef33e_30 e :=
  review_iff check_e2176cbef33e_30 e
example : tests check_e2176cbef33e_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第十八条（节选）　建设项目竣工时，建设单位应当牵头组织海绵城市建设行业监管机构、勘察单位、设计单位、监理单位、施工单位以及接收管养单位共同对建设项目的海绵城市建设情况进行验收，并在竣工验收报告中载明海绵城市建设要求的落实情况，提交竣工验收备案机关备案。
当时履责分支核对
-/
def check_3b8c7ecd69cf_18 : Rule := ⟨"建设项目竣工时", .atEvent, "建设单位", .duty, "牵头组织海绵城市建设行业监管机构、勘察单位、设计单位、监理单位、施工单位以及接收管养单位共同对建设项目的海绵城市建设情况进行验收，并在竣工验收报告中载明海绵城市建设要求的落实情况，提交竣工验收备案机关备案"⟩
theorem rule_3b8c7ecd69cf_18 (e : Evidence) :
    favorable (review check_3b8c7ecd69cf_18 e) ↔ supported check_3b8c7ecd69cf_18 e :=
  review_iff check_3b8c7ecd69cf_18 e
example : tests check_3b8c7ecd69cf_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第十四条（节选）　历史文化名城保护规划、历史文化街区保护规划在按照规定批准前，应当报县人民代表大会常务委员会审议，审议意见交由县人民政府研究处理。
事前履责分支核对
-/
def check_2a2e8e301f15_14 : Rule := ⟨"历史文化名城保护规划、历史文化街区保护规划在按照规定批准前", .before, "", .duty, "报县人民代表大会常务委员会审议，审议意见交由县人民政府研究处理"⟩
theorem rule_2a2e8e301f15_14 (e : Evidence) :
    favorable (review check_2a2e8e301f15_14 e) ↔ supported check_2a2e8e301f15_14 e :=
  review_iff check_2a2e8e301f15_14 e
example : tests check_2a2e8e301f15_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理、旅游开发、水利水电开发、经济开发区建设、地质灾害防治等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制部门应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
条件履责分支核对
-/
def check_02ca895d971c_10 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理、旅游开发、水利水电开发、经济开发区建设、地质灾害防治等方面的规划，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制部门", .duty, "在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_02ca895d971c_10 (e : Evidence) :
    favorable (review check_02ca895d971c_10 e) ↔ supported check_02ca895d971c_10 e :=
  review_iff check_02ca895d971c_10 e
example : tests check_02ca895d971c_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第二十八条（节选）　对单位和个人按照水土流失区生态文明建设规划，以投资、捐资或者其他方式参与水土流失治理的，地方各级人民政府应当在资金、技术等方面给予支持和引导。
条件履责分支核对
-/
def check_02ca895d971c_28 : Rule := ⟨"对单位和个人按照水土流失区生态文明建设规划，以投资、捐资或者其他方式参与水土流失治理的", .caseFact, "地方各级人民政府", .duty, "在资金、技术等方面给予支持和引导"⟩
theorem rule_02ca895d971c_28 (e : Evidence) :
    favorable (review check_02ca895d971c_28 e) ↔ supported check_02ca895d971c_28 e :=
  review_iff check_02ca895d971c_28 e
example : tests check_02ca895d971c_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第二十条（节选）　在饮用水水源保护范围或者饮用水水源保护区内建设的项目，住房和城乡建设、自然资源和规划等主管部门在核准选址、定点手续前，应当征求生态环境主管部门的意见，依法办理相关审批手续。
事前履责分支核对
-/
def check_c2062644816b_20 : Rule := ⟨"在饮用水水源保护范围或者饮用水水源保护区内建设的项目，住房和城乡建设、自然资源和规划等主管部门在核准选址、定点手续前", .before, "", .duty, "征求生态环境主管部门的意见，依法办理相关审批手续"⟩
theorem rule_c2062644816b_20 (e : Evidence) :
    favorable (review check_c2062644816b_20 e) ↔ supported check_c2062644816b_20 e :=
  review_iff check_c2062644816b_20 e
example : tests check_c2062644816b_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
