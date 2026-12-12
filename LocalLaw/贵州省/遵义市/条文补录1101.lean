import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十二条（节选）　市、县级人民政府应当加快长征国家文化公园的规划建设，落实长征国家文化公园管控保护区、主题展示区、文旅融合区和传统利用区的保护与建设要求。
并列两项任务
-/
def check_44cd8f29d895_32 : Rule := ⟨"市、县级人民政府", "加快长征国家文化公园的规划建设", "落实长征国家文化公园管控保护区、主题展示区、文旅融合区和传统利用区的保护与建设要求", []⟩
theorem rule_44cd8f29d895_32 (x : Record) :
    review check_44cd8f29d895_32 x = .missing ↔ gap check_44cd8f29d895_32 x :=
  missing_iff check_44cd8f29d895_32 x
example : tests check_44cd8f29d895_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十五条（节选）　市、县级人民政府应当组织开展专题报告会、名家讲座、公益体验等多种形式的宣传，普及历史文化名城保护知识。
并列两项任务
-/
def check_44cd8f29d895_35 : Rule := ⟨"市、县级人民政府", "组织开展专题报告会、名家讲座、公益体验等多种形式的宣传", "普及历史文化名城保护知识", []⟩
theorem rule_44cd8f29d895_35 (x : Record) :
    review check_44cd8f29d895_35 x = .missing ↔ gap check_44cd8f29d895_35 x :=
  missing_iff check_44cd8f29d895_35 x
example : tests check_44cd8f29d895_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十七条（节选）　市、县级人民政府应当调整优化历史城区和历史文化街区、名镇、名村的业态布局，明确各类业态的构成比例，鼓励开展当地传统手工业、特色产品、非物质文化遗产传承和利用等具有地方特色的生产经营活动。
并列三项任务
-/
def check_44cd8f29d895_37 : Rule := ⟨"市、县级人民政府", "调整优化历史城区和历史文化街区、名镇、名村的业态布局", "明确各类业态的构成比例", ["鼓励开展当地传统手工业、特色产品、非物质文化遗产传承和利用等具有地方特色的生产经营活动"]⟩
theorem rule_44cd8f29d895_37 (x : Record) :
    review check_44cd8f29d895_37 x = .missing ↔ gap check_44cd8f29d895_37 x :=
  missing_iff check_44cd8f29d895_37 x
example : tests check_44cd8f29d895_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第二十七条（节选）　凤凰山公园管理机构应当开展松材线虫、白蚁等林业有害生物监测和调查，加强对从外调入的松木材包装材料和绿化苗木的复检工作；
并列两项任务
-/
def check_7f17e2c29315_27 : Rule := ⟨"凤凰山公园管理机构", "开展松材线虫、白蚁等林业有害生物监测和调查", "加强对从外调入的松木材包装材料和绿化苗木的复检工作", []⟩
theorem rule_7f17e2c29315_27 (x : Record) :
    review check_7f17e2c29315_27 x = .missing ↔ gap check_7f17e2c29315_27 x :=
  missing_iff check_7f17e2c29315_27 x
example : tests check_7f17e2c29315_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第十二条（节选）　市、县级人民政府及其有关部门应当推动老年友好型社区建设，推动社区内的房屋、公厕、道路、坡道、楼梯、电梯、文体娱乐设施等与老年人生活密切相关的公共服务设施进行适老化改造和无障碍环境建设。
并列两项任务
-/
def check_512b1c21eed5_12 : Rule := ⟨"市、县级人民政府及其有关部门", "推动老年友好型社区建设", "推动社区内的房屋、公厕、道路、坡道、楼梯、电梯、文体娱乐设施等与老年人生活密切相关的公共服务设施进行适老化改造和无障碍环境建设", []⟩
theorem rule_512b1c21eed5_12 (x : Record) :
    review check_512b1c21eed5_12 x = .missing ↔ gap check_512b1c21eed5_12 x :=
  missing_iff check_512b1c21eed5_12 x
example : tests check_512b1c21eed5_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第三十条（节选）　居家养老服务组织应当建立健全安全管理制度，配备与服务规模相适应的人员、场所和设施设备，开展应急知识宣传培训，提升应急处置能力。
并列四项任务
-/
def check_512b1c21eed5_30 : Rule := ⟨"居家养老服务组织", "建立健全安全管理制度", "配备与服务规模相适应的人员、场所和设施设备", ["开展应急知识宣传培训", "提升应急处置能力"]⟩
theorem rule_512b1c21eed5_30 (x : Record) :
    review check_512b1c21eed5_30 x = .missing ↔ gap check_512b1c21eed5_30 x :=
  missing_iff check_512b1c21eed5_30 x
example : tests check_512b1c21eed5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第三十二条（节选）　市、区人民政府应当采取措施，支持海龙薅秧歌、播州杨应龙的传说等与海龙屯相关的非物质文化遗产的保护与传承，加强对非物质文化遗产相关人才的扶持和培养。
并列三项任务
-/
def check_8fba0bbacc4f_32 : Rule := ⟨"市、区人民政府", "采取措施", "支持海龙薅秧歌、播州杨应龙的传说等与海龙屯相关的非物质文化遗产的保护与传承", ["加强对非物质文化遗产相关人才的扶持和培养"]⟩
theorem rule_8fba0bbacc4f_32 (x : Record) :
    review check_8fba0bbacc4f_32 x = .missing ↔ gap check_8fba0bbacc4f_32 x :=
  missing_iff check_8fba0bbacc4f_32 x
example : tests check_8fba0bbacc4f_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十三条（节选）　市、县级人民政府应当统筹森林资源保护与集约利用，推动林下种植、林下养殖、林产品采集加工、森林景观利用等业态融合发展。
并列两项任务
-/
def check_6e353f3c5383_13 : Rule := ⟨"市、县级人民政府", "统筹森林资源保护与集约利用", "推动林下种植、林下养殖、林产品采集加工、森林景观利用等业态融合发展", []⟩
theorem rule_6e353f3c5383_13 (x : Record) :
    review check_6e353f3c5383_13 x = .missing ↔ gap check_6e353f3c5383_13 x :=
  missing_iff check_6e353f3c5383_13 x
example : tests check_6e353f3c5383_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十五条（节选）　市、县级人民政府应当健全农产品加工业发展机制，推动特色农产品由初加工向精深加工延伸升级，促进生产、加工、流通一体化发展，推进生产加工规模化、标准化、集约化，提升特色农产品质量和市场竞争力。
并列五项任务
-/
def check_6e353f3c5383_15 : Rule := ⟨"市、县级人民政府", "健全农产品加工业发展机制", "推动特色农产品由初加工向精深加工延伸升级", ["促进生产、加工、流通一体化发展", "推进生产加工规模化、标准化、集约化", "提升特色农产品质量和市场竞争力"]⟩
theorem rule_6e353f3c5383_15 (x : Record) :
    review check_6e353f3c5383_15 x = .missing ↔ gap check_6e353f3c5383_15 x :=
  missing_iff check_6e353f3c5383_15 x
example : tests check_6e353f3c5383_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十六条（节选）　市、县级人民政府应当建立健全农商融合与产销对接机制，完善县、乡、村三级物流配送体系，加强农产品批发市场、冷链物流、仓储保鲜、分拣包装等流通基础设施建设，构建联结城乡、便捷高效、安全绿色的农产品流通网络。
并列四项任务
-/
def check_6e353f3c5383_16 : Rule := ⟨"市、县级人民政府", "建立健全农商融合与产销对接机制", "完善县、乡、村三级物流配送体系", ["加强农产品批发市场、冷链物流、仓储保鲜、分拣包装等流通基础设施建设", "构建联结城乡、便捷高效、安全绿色的农产品流通网络"]⟩
theorem rule_6e353f3c5383_16 (x : Record) :
    review check_6e353f3c5383_16 x = .missing ↔ gap check_6e353f3c5383_16 x :=
  missing_iff check_6e353f3c5383_16 x
example : tests check_6e353f3c5383_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十七条（节选）　市、县级人民政府应当培育壮大农业产业化龙头企业、农民专业合作社、家庭农场等新型农业经营主体，支持农村集体经济组织规范化发展、市场化运营，发挥其示范引领与辐射带动作用。
并列三项任务
-/
def check_6e353f3c5383_17 : Rule := ⟨"市、县级人民政府", "培育壮大农业产业化龙头企业、农民专业合作社、家庭农场等新型农业经营主体", "支持农村集体经济组织规范化发展、市场化运营", ["发挥其示范引领与辐射带动作用"]⟩
theorem rule_6e353f3c5383_17 (x : Record) :
    review check_6e353f3c5383_17 x = .missing ↔ gap check_6e353f3c5383_17 x :=
  missing_iff check_6e353f3c5383_17 x
example : tests check_6e353f3c5383_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十条（节选）　市、县级人民政府应当完善农业人才引进、培养、使用、评价、激励机制，保障现代山地特色高效农业人才队伍建设投入，健全城乡联动、校地合作的人才培养交流机制。
并列三项任务
-/
def check_6e353f3c5383_20 : Rule := ⟨"市、县级人民政府", "完善农业人才引进、培养、使用、评价、激励机制", "保障现代山地特色高效农业人才队伍建设投入", ["健全城乡联动、校地合作的人才培养交流机制"]⟩
theorem rule_6e353f3c5383_20 (x : Record) :
    review check_6e353f3c5383_20 x = .missing ↔ gap check_6e353f3c5383_20 x :=
  missing_iff check_6e353f3c5383_20 x
example : tests check_6e353f3c5383_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十三条（节选）　市、县级人民政府应当推进农产品生产、加工、流通全链条标准化建设，加强农产品品牌建设，培育、推广、保护区域公用品牌、企业自主品牌和特色产品品牌，提升农产品市场影响力和核心竞争力。
并列四项任务
-/
def check_6e353f3c5383_23 : Rule := ⟨"市、县级人民政府", "推进农产品生产、加工、流通全链条标准化建设", "加强农产品品牌建设", ["培育、推广、保护区域公用品牌、企业自主品牌和特色产品品牌", "提升农产品市场影响力和核心竞争力"]⟩
theorem rule_6e353f3c5383_23 (x : Record) :
    review check_6e353f3c5383_23 x = .missing ↔ gap check_6e353f3c5383_23 x :=
  missing_iff check_6e353f3c5383_23 x
example : tests check_6e353f3c5383_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十五条（节选）　市、县级人民政府应当健全财政金融协同扶持机制，完善政府性农业信贷担保、风险分担和风险补偿机制，落实涉农贷款贴息、担保保费补助等政策。
并列三项任务
-/
def check_6e353f3c5383_25 : Rule := ⟨"市、县级人民政府", "健全财政金融协同扶持机制", "完善政府性农业信贷担保、风险分担和风险补偿机制", ["落实涉农贷款贴息、担保保费补助等政策"]⟩
theorem rule_6e353f3c5383_25 (x : Record) :
    review check_6e353f3c5383_25 x = .missing ↔ gap check_6e353f3c5383_25 x :=
  missing_iff check_6e353f3c5383_25 x
example : tests check_6e353f3c5383_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第二十一条（节选）　市、县级人民政府应当加强基础设施和生态建设，推广具有红色文化特色的旅游产品、旅游路线、旅游服务，推动红色旅游融合发展示范区建设。
并列三项任务
-/
def check_450d4ff73c7e_21 : Rule := ⟨"市、县级人民政府", "加强基础设施和生态建设", "推广具有红色文化特色的旅游产品、旅游路线、旅游服务", ["推动红色旅游融合发展示范区建设"]⟩
theorem rule_450d4ff73c7e_21 (x : Record) :
    review check_450d4ff73c7e_21 x = .missing ↔ gap check_450d4ff73c7e_21 x :=
  missing_iff check_450d4ff73c7e_21 x
example : tests check_450d4ff73c7e_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
