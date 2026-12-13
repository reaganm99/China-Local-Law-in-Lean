import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十条（节选）　净月区管委会应当保护和改善野生动物、珍贵植物的生存环境，促进生长繁衍，恢复与保持生态稳定性和生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af72032b615f_20 : Rule :=
  ⟨"净月区管委会", "本分句依上下文确定的适用主体", "", "保护和改善野生动物、珍贵植物的生存环境，促进生长繁衍，恢复与保持生态稳定性和生物多样性", .duty⟩
theorem rule_af72032b615f_20 (e : Evidence) :
    review check_af72032b615f_20 e = outcome check_af72032b615f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_af72032b615f_20.context = .yes ∧ e.party check_af72032b615f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af72032b615f_20.action = .yes ∧ qualification check_af72032b615f_20 e = .yes :=
  review_iff check_af72032b615f_20 e
example : tests check_af72032b615f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十二条（节选）　净月潭风景区内属于风景名胜资源的纪念性建筑、文物古迹、历史遗址、雕塑等人文景物、景观，应当严格保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af72032b615f_22 : Rule :=
  ⟨"净月潭风景区内属于风景名胜资源的纪念性建筑、文物古迹、历史遗址、雕塑等人文景物、景观，", "本分句依上下文确定的适用主体", "", "严格保护", .duty⟩
theorem rule_af72032b615f_22 (e : Evidence) :
    review check_af72032b615f_22 e = outcome check_af72032b615f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_af72032b615f_22.context = .yes ∧ e.party check_af72032b615f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af72032b615f_22.action = .yes ∧ qualification check_af72032b615f_22 e = .yes :=
  review_iff check_af72032b615f_22 e
example : tests check_af72032b615f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十六条（节选）　市、县（市）区、乡（镇）人民政府应当推进乡镇卫生院和村卫生室标准化建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d99aee4c0f45_36 : Rule :=
  ⟨"市、县（市）区、乡（镇）人民政府", "市、县（市）区、乡（镇）人民政府", "", "推进乡镇卫生院和村卫生室标准化建设", .duty⟩
theorem rule_d99aee4c0f45_36 (e : Evidence) :
    review check_d99aee4c0f45_36 e = outcome check_d99aee4c0f45_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d99aee4c0f45_36.context = .yes ∧ e.party check_d99aee4c0f45_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d99aee4c0f45_36.action = .yes ∧ qualification check_d99aee4c0f45_36 e = .yes :=
  review_iff check_d99aee4c0f45_36 e
example : tests check_d99aee4c0f45_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第二十条（节选）　市、县（市）区人民政府应当围绕省市重大战略和重大工程，统筹做好汽车制造、轨道交通、航空航天、光电信息、现代种业、生物医药、中医中药、新材料、数字经济、新能源、文化创意、黑土地保护等重点产业、重要领域和战略性人才培养。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd0676113048_20 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "围绕省市重大战略和重大工程，统筹做好汽车制造、轨道交通、航空航天、光电信息、现代种业、生物医药、中医中药、新材料、数字经济、新能源、文化创意、黑土地保护等重点产业、重要领域和战略性人才培养", .duty⟩
theorem rule_fd0676113048_20 (e : Evidence) :
    review check_fd0676113048_20 e = outcome check_fd0676113048_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd0676113048_20.context = .yes ∧ e.party check_fd0676113048_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd0676113048_20.action = .yes ∧ qualification check_fd0676113048_20 e = .yes :=
  review_iff check_fd0676113048_20 e
example : tests check_fd0676113048_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第二十三条（节选）　人力资源和社会保障部门应当加强博士后科研流动站、科研工作站、创新实践基地的组织建设，并按照规定给予补贴。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd0676113048_23 : Rule :=
  ⟨"人力资源和社会保障部门", "人力资源和社会保障部门", "", "加强博士后科研流动站、科研工作站、创新实践基地的组织建设，并按照规定给予补贴", .duty⟩
theorem rule_fd0676113048_23 (e : Evidence) :
    review check_fd0676113048_23 e = outcome check_fd0676113048_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd0676113048_23.context = .yes ∧ e.party check_fd0676113048_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd0676113048_23.action = .yes ∧ qualification check_fd0676113048_23 e = .yes :=
  review_iff check_fd0676113048_23 e
example : tests check_fd0676113048_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十一条（节选）　市、县（市）区人民政府应当实行高层次人才服务制度，开辟高层次人才服务绿色通道，为高层次人才出入境、落户、子女教育、配偶就业、医疗保健、体育健身、文化旅游、交通出行等方面提供便捷服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd0676113048_41 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "实行高层次人才服务制度，开辟高层次人才服务绿色通道，为高层次人才出入境、落户、子女教育、配偶就业、医疗保健、体育健身、文化旅游、交通出行等方面提供便捷服务", .duty⟩
theorem rule_fd0676113048_41 (e : Evidence) :
    review check_fd0676113048_41 e = outcome check_fd0676113048_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd0676113048_41.context = .yes ∧ e.party check_fd0676113048_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd0676113048_41.action = .yes ∧ qualification check_fd0676113048_41 e = .yes :=
  review_iff check_fd0676113048_41 e
example : tests check_fd0676113048_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第三十六条（节选）　相关部门应当建立水、电、气、热、通信供应可靠性、安全性的管制措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45549668c7df_36 : Rule :=
  ⟨"相关部门", "相关部门", "", "建立水、电、气、热、通信供应可靠性、安全性的管制措施", .duty⟩
theorem rule_45549668c7df_36 (e : Evidence) :
    review check_45549668c7df_36 e = outcome check_45549668c7df_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_45549668c7df_36.context = .yes ∧ e.party check_45549668c7df_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45549668c7df_36.action = .yes ∧ qualification check_45549668c7df_36 e = .yes :=
  review_iff check_45549668c7df_36 e
example : tests check_45549668c7df_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第二十七条（节选）　二次供水贮水箱（池）的进水孔、溢流孔、排污孔必须配有防护装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b8391d0e3f8_27 : Rule :=
  ⟨"二次供水贮水箱（池）的进水孔、溢流孔、排污孔", "本分句依上下文确定的适用主体", "", "配有防护装置", .duty⟩
theorem rule_7b8391d0e3f8_27 (e : Evidence) :
    review check_7b8391d0e3f8_27 e = outcome check_7b8391d0e3f8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8391d0e3f8_27.context = .yes ∧ e.party check_7b8391d0e3f8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8391d0e3f8_27.action = .yes ∧ qualification check_7b8391d0e3f8_27 e = .yes :=
  review_iff check_7b8391d0e3f8_27 e
example : tests check_7b8391d0e3f8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第八条（节选）　各级公安、司法、卫生、文化等有关部门和工会、共青团、妇联应当各负其责，积极配合老年人工作管理部门，共同做好老年人工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80470668d3a0_8 : Rule :=
  ⟨"各级公安、司法、卫生、文化等有关部门和工会、共青团、妇联", "本分句依上下文确定的适用主体", "", "各负其责，积极配合老年人工作管理部门，共同做好老年人工作", .duty⟩
theorem rule_80470668d3a0_8 (e : Evidence) :
    review check_80470668d3a0_8 e = outcome check_80470668d3a0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_80470668d3a0_8.context = .yes ∧ e.party check_80470668d3a0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80470668d3a0_8.action = .yes ∧ qualification check_80470668d3a0_8 e = .yes :=
  review_iff check_80470668d3a0_8 e
example : tests check_80470668d3a0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第二十条（节选）　医疗卫生部门应当积极发展老年病医疗事业，开办老年病门诊、老年病床和老年家庭病床；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80470668d3a0_20 : Rule :=
  ⟨"医疗卫生部门", "医疗卫生部门", "", "积极发展老年病医疗事业，开办老年病门诊、老年病床和老年家庭病床", .duty⟩
theorem rule_80470668d3a0_20 (e : Evidence) :
    review check_80470668d3a0_20 e = outcome check_80470668d3a0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_80470668d3a0_20.context = .yes ∧ e.party check_80470668d3a0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80470668d3a0_20.action = .yes ∧ qualification check_80470668d3a0_20 e = .yes :=
  review_iff check_80470668d3a0_20 e
example : tests check_80470668d3a0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第八条（节选）　市、县（市）区人民政府及其有关部门、乡（镇）人民政府、街道办事处应当采取多种形式，加强依法、文明养犬的宣传教育，引导养犬人形成良好的养犬习惯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f608e370159b_8 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门、乡（镇）人民政府、街道办事处", "市、县（市）区人民政府及其有关部门、乡（镇）人民政府、街道办事处", "", "采取多种形式，加强依法、文明养犬的宣传教育，引导养犬人形成良好的养犬习惯", .duty⟩
theorem rule_f608e370159b_8 (e : Evidence) :
    review check_f608e370159b_8 e = outcome check_f608e370159b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f608e370159b_8.context = .yes ∧ e.party check_f608e370159b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f608e370159b_8.action = .yes ∧ qualification check_f608e370159b_8 e = .yes :=
  review_iff check_f608e370159b_8 e
example : tests check_f608e370159b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五十二条（节选）　卫生健康部门应当支持医疗机构依法设立养老机构、设置老年病专科和门诊；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f7058b70cb9_52 : Rule :=
  ⟨"卫生健康部门", "卫生健康部门", "", "支持医疗机构依法设立养老机构、设置老年病专科和门诊", .duty⟩
theorem rule_1f7058b70cb9_52 (e : Evidence) :
    review check_1f7058b70cb9_52 e = outcome check_1f7058b70cb9_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f7058b70cb9_52.context = .yes ∧ e.party check_1f7058b70cb9_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f7058b70cb9_52.action = .yes ∧ qualification check_1f7058b70cb9_52 e = .yes :=
  review_iff check_1f7058b70cb9_52 e
example : tests check_1f7058b70cb9_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第十五条（节选）　农业机械质量检验机构受技术监督部门委托，对销售的农业机械质量进行销售前检验和监督抽查，监督抽查结果应当予以公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a302beea501_15 : Rule :=
  ⟨"农业机械质量检验机构受技术监督部门委托，对销售的农业机械质量进行销售前检验和监督抽查", "监督抽查结果", "", "予以公布", .duty⟩
theorem rule_9a302beea501_15 (e : Evidence) :
    review check_9a302beea501_15 e = outcome check_9a302beea501_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a302beea501_15.context = .yes ∧ e.party check_9a302beea501_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a302beea501_15.action = .yes ∧ qualification check_9a302beea501_15 e = .yes :=
  review_iff check_9a302beea501_15 e
example : tests check_9a302beea501_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第七条（节选）　常务委员会制定和修改除应当由代表大会制定和修改以外的其他法规；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3808b0159140_7 : Rule :=
  ⟨"常务委员会制定和修改除", "本分句依上下文确定的适用主体", "", "由代表大会制定和修改以外的其他法规", .duty⟩
theorem rule_3808b0159140_7 (e : Evidence) :
    review check_3808b0159140_7 e = outcome check_3808b0159140_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3808b0159140_7.context = .yes ∧ e.party check_3808b0159140_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3808b0159140_7.action = .yes ∧ qualification check_3808b0159140_7 e = .yes :=
  review_iff check_3808b0159140_7 e
example : tests check_3808b0159140_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第四十七条（节选）　毗邻机场、雷达站、地震台（站、中心）、气象台(站)、广播电台、电视台和通讯设施的新建、扩建、改建建设工程，应当在净空、视距、传输、抗干扰等方面符合其专业控制要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5152916e18a2_47 : Rule :=
  ⟨"毗邻机场、雷达站、地震台（站、中心）、气象台(站)、广播电台、电视台和通讯设施的新建、扩建、改建建设工程，", "本分句依上下文确定的适用主体", "", "在净空、视距、传输、抗干扰等方面符合其专业控制要求", .duty⟩
theorem rule_5152916e18a2_47 (e : Evidence) :
    review check_5152916e18a2_47 e = outcome check_5152916e18a2_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_5152916e18a2_47.context = .yes ∧ e.party check_5152916e18a2_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5152916e18a2_47.action = .yes ∧ qualification check_5152916e18a2_47 e = .yes :=
  review_iff check_5152916e18a2_47 e
example : tests check_5152916e18a2_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第三十四条（节选）　培训和考核情况应当建档备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73c706626289_34 : Rule :=
  ⟨"培训和考核情况", "本分句依上下文确定的适用主体", "", "建档备查", .duty⟩
theorem rule_73c706626289_34 (e : Evidence) :
    review check_73c706626289_34 e = outcome check_73c706626289_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_73c706626289_34.context = .yes ∧ e.party check_73c706626289_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73c706626289_34.action = .yes ∧ qualification check_73c706626289_34 e = .yes :=
  review_iff check_73c706626289_34 e
example : tests check_73c706626289_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第二十七条（节选）　电子档案与传统载体档案具有同等效力，可以以电子形式作为凭证使用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36271675561a_27 : Rule :=
  ⟨"电子档案与传统载体档案具有同等效力，", "本分句依上下文确定的适用主体", "", "以电子形式作为凭证使用", .choice⟩
theorem rule_36271675561a_27 (e : Evidence) :
    review check_36271675561a_27 e = outcome check_36271675561a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_36271675561a_27.context = .yes ∧ e.party check_36271675561a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36271675561a_27.action = .yes ∧ qualification check_36271675561a_27 e = .yes :=
  review_iff check_36271675561a_27 e
example : tests check_36271675561a_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第十五条（节选）　房屋安全责任人拒不委托鉴定的，区房屋安全主管部门可以根据公共安全需要组织鉴定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9676546c285_15 : Rule :=
  ⟨"房屋安全责任人拒不委托鉴定的", "区房屋安全主管部门", "", "根据公共安全需要组织鉴定", .choice⟩
theorem rule_f9676546c285_15 (e : Evidence) :
    review check_f9676546c285_15 e = outcome check_f9676546c285_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9676546c285_15.context = .yes ∧ e.party check_f9676546c285_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9676546c285_15.action = .yes ∧ qualification check_f9676546c285_15 e = .yes :=
  review_iff check_f9676546c285_15 e
example : tests check_f9676546c285_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第二十六条（节选）　任何单位和个人不得擅自占用城市绿地；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bf7c35e6774_26 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "占用城市绿地", .ban⟩
theorem rule_6bf7c35e6774_26 (e : Evidence) :
    review check_6bf7c35e6774_26 e = outcome check_6bf7c35e6774_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bf7c35e6774_26.context = .yes ∧ e.party check_6bf7c35e6774_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bf7c35e6774_26.action = .yes ∧ qualification check_6bf7c35e6774_26 e = .yes :=
  review_iff check_6bf7c35e6774_26 e
example : tests check_6bf7c35e6774_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第三十四条（节选）　在引进新的用于城市绿化的植物品种之前，市园林绿化主管部门应当进行科学论证，防止危害生态平衡的植物传播蔓延。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bf7c35e6774_34 : Rule :=
  ⟨"在引进新的用于城市绿化的植物品种之前", "市园林绿化主管部门", "", "进行科学论证，防止危害生态平衡的植物传播蔓延", .duty⟩
theorem rule_6bf7c35e6774_34 (e : Evidence) :
    review check_6bf7c35e6774_34 e = outcome check_6bf7c35e6774_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bf7c35e6774_34.context = .yes ∧ e.party check_6bf7c35e6774_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bf7c35e6774_34.action = .yes ∧ qualification check_6bf7c35e6774_34 e = .yes :=
  review_iff check_6bf7c35e6774_34 e
example : tests check_6bf7c35e6774_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二十四条（节选）　旅店、宾馆、饭店、大型文化体育场所、商店、浴池、科研单位、学校、医疗机构、机关、部队等用水单位，必须按照有关规定安装使用节约用水设备和节水型器具。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fcab172d4a99_24 : Rule :=
  ⟨"旅店、宾馆、饭店、大型文化体育场所、商店、浴池、科研单位、学校、医疗机构、机关、部队等用水单位，", "本分句依上下文确定的适用主体", "", "按照有关规定安装使用节约用水设备和节水型器具", .duty⟩
theorem rule_fcab172d4a99_24 (e : Evidence) :
    review check_fcab172d4a99_24 e = outcome check_fcab172d4a99_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcab172d4a99_24.context = .yes ∧ e.party check_fcab172d4a99_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcab172d4a99_24.action = .yes ∧ qualification check_fcab172d4a99_24 e = .yes :=
  review_iff check_fcab172d4a99_24 e
example : tests check_fcab172d4a99_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十八条（节选）　市、县（市）区人民政府应当建立健全妇女健康服务体系，保障妇女享有基本医疗卫生服务，开展妇女常见病、多发病的预防、筛查、追踪管理和诊疗；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f45e7c83c59_18 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "建立健全妇女健康服务体系，保障妇女享有基本医疗卫生服务，开展妇女常见病、多发病的预防、筛查、追踪管理和诊疗", .duty⟩
theorem rule_9f45e7c83c59_18 (e : Evidence) :
    review check_9f45e7c83c59_18 e = outcome check_9f45e7c83c59_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f45e7c83c59_18.context = .yes ∧ e.party check_9f45e7c83c59_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f45e7c83c59_18.action = .yes ∧ qualification check_9f45e7c83c59_18 e = .yes :=
  review_iff check_9f45e7c83c59_18 e
example : tests check_9f45e7c83c59_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十四条（节选）　农村土地承包期内，妇女结婚，在新居住地未取得承包地的，发包方不得收回其原承包地；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f45e7c83c59_34 : Rule :=
  ⟨"农村土地承包期内，妇女结婚，在新居住地未取得承包地的，发包方", "本分句依上下文确定的适用主体", "", "收回其原承包地", .ban⟩
theorem rule_9f45e7c83c59_34 (e : Evidence) :
    review check_9f45e7c83c59_34 e = outcome check_9f45e7c83c59_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f45e7c83c59_34.context = .yes ∧ e.party check_9f45e7c83c59_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f45e7c83c59_34.action = .yes ∧ qualification check_9f45e7c83c59_34 e = .yes :=
  review_iff check_9f45e7c83c59_34 e
example : tests check_9f45e7c83c59_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第十四条（节选）　幼儿园的选址、建设和装修应当执行国家和省相关规定，符合抗震、避险、防雷、消防、卫生、环保、日照、通风等要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9106782bc39_14 : Rule :=
  ⟨"幼儿园的选址、建设和装修", "本分句依上下文确定的适用主体", "", "执行国家和省相关规定，符合抗震、避险、防雷、消防、卫生、环保、日照、通风等要求", .duty⟩
theorem rule_d9106782bc39_14 (e : Evidence) :
    review check_d9106782bc39_14 e = outcome check_d9106782bc39_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9106782bc39_14.context = .yes ∧ e.party check_d9106782bc39_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9106782bc39_14.action = .yes ∧ qualification check_d9106782bc39_14 e = .yes :=
  review_iff check_d9106782bc39_14 e
example : tests check_d9106782bc39_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第二十八条（节选）　危险物品的生产、经营、储存单位以及矿山、金属冶炼、建筑施工、道路运输单位的主要负责人和安全生产管理人员，应当由主管的负有安全生产监督管理职责的部门对其安全生产知识和管理能力考核合格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df78ac8642fc_28 : Rule :=
  ⟨"危险物品的生产、经营、储存单位以及矿山、金属冶炼、建筑施工、道路运输单位的主要负责人和安全生产管理人员，", "本分句依上下文确定的适用主体", "", "由主管的负有安全生产监督管理职责的部门对其安全生产知识和管理能力考核合格", .duty⟩
theorem rule_df78ac8642fc_28 (e : Evidence) :
    review check_df78ac8642fc_28 e = outcome check_df78ac8642fc_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_df78ac8642fc_28.context = .yes ∧ e.party check_df78ac8642fc_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df78ac8642fc_28.action = .yes ∧ qualification check_df78ac8642fc_28 e = .yes :=
  review_iff check_df78ac8642fc_28 e
example : tests check_df78ac8642fc_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第四十五条（节选）　生产经营单位委托其他有专业资质的单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，明确各自的安全生产职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df78ac8642fc_45 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议，明确各自的安全生产职责", .duty⟩
theorem rule_df78ac8642fc_45 (e : Evidence) :
    review check_df78ac8642fc_45 e = outcome check_df78ac8642fc_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_df78ac8642fc_45.context = .yes ∧ e.party check_df78ac8642fc_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df78ac8642fc_45.action = .yes ∧ qualification check_df78ac8642fc_45 e = .yes :=
  review_iff check_df78ac8642fc_45 e
example : tests check_df78ac8642fc_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第四十六条（节选）　生产经营单位应当将事故隐患排查治理情况向负有安全生产监督管理职责的部门报告，并向从业人员公示事故隐患的危害程度、影响范围和应急措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df78ac8642fc_46 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将事故隐患排查治理情况向负有安全生产监督管理职责的部门报告，并向从业人员公示事故隐患的危害程度、影响范围和应急措施", .duty⟩
theorem rule_df78ac8642fc_46 (e : Evidence) :
    review check_df78ac8642fc_46 e = outcome check_df78ac8642fc_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_df78ac8642fc_46.context = .yes ∧ e.party check_df78ac8642fc_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df78ac8642fc_46.action = .yes ∧ qualification check_df78ac8642fc_46 e = .yes :=
  review_iff check_df78ac8642fc_46 e
example : tests check_df78ac8642fc_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十一条（节选）　村民委员会、居民委员会（社区）发现其所在区域内存在安全生产违法行为或者事故隐患的，应当进行劝导和制止，并向所在地乡（镇）人民政府或者街道办事处报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df78ac8642fc_51 : Rule :=
  ⟨"村民委员会、居民委员会（社区）发现其所在区域内存在安全生产违法行为或者事故隐患的，", "本分句依上下文确定的适用主体", "", "进行劝导和制止，并向所在地乡（镇）人民政府或者街道办事处报告", .duty⟩
theorem rule_df78ac8642fc_51 (e : Evidence) :
    review check_df78ac8642fc_51 e = outcome check_df78ac8642fc_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_df78ac8642fc_51.context = .yes ∧ e.party check_df78ac8642fc_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df78ac8642fc_51.action = .yes ∧ qualification check_df78ac8642fc_51 e = .yes :=
  review_iff check_df78ac8642fc_51 e
example : tests check_df78ac8642fc_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第二十九条（节选）　市、县（市）、区人民政府应当采取有效措施，帮助少数民族发展医疗卫生事业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f14257b68c7_29 : Rule :=
  ⟨"市、县（市）、区人民政府", "市、县（市）、区人民政府", "", "采取有效措施，帮助少数民族发展医疗卫生事业", .duty⟩
theorem rule_0f14257b68c7_29 (e : Evidence) :
    review check_0f14257b68c7_29 e = outcome check_0f14257b68c7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f14257b68c7_29.context = .yes ∧ e.party check_0f14257b68c7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f14257b68c7_29.action = .yes ∧ qualification check_0f14257b68c7_29 e = .yes :=
  review_iff check_0f14257b68c7_29 e
example : tests check_0f14257b68c7_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十六条（节选）　凡以少数民族为主要服务对象的从事饮食品生产、加工、经营的单位和个人使用的厂名、店名、文字、图画、菜单及室内外装饰等应当规范化，符合该民族的特点、风俗习惯的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f14257b68c7_36 : Rule :=
  ⟨"凡以少数民族为主要服务对象的从事饮食品生产、加工、经营的单位和个人使用的厂名、店名、文字、图画、菜单及室内外装饰等", "本分句依上下文确定的适用主体", "", "规范化，符合该民族的特点、风俗习惯的要求", .duty⟩
theorem rule_0f14257b68c7_36 (e : Evidence) :
    review check_0f14257b68c7_36 e = outcome check_0f14257b68c7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f14257b68c7_36.context = .yes ∧ e.party check_0f14257b68c7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f14257b68c7_36.action = .yes ∧ qualification check_0f14257b68c7_36 e = .yes :=
  review_iff check_0f14257b68c7_36 e
example : tests check_0f14257b68c7_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第十二条（节选）　市容和环境卫生责任人（以下简称责任人）应当做好市容和环境卫生责任区（以下简称责任区）的市容和环境卫生工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19bd959a2791_12 : Rule :=
  ⟨"市容和环境卫生责任人（以下简称责任人）", "本分句依上下文确定的适用主体", "", "做好市容和环境卫生责任区（以下简称责任区）的市容和环境卫生工作", .duty⟩
theorem rule_19bd959a2791_12 (e : Evidence) :
    review check_19bd959a2791_12 e = outcome check_19bd959a2791_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_19bd959a2791_12.context = .yes ∧ e.party check_19bd959a2791_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19bd959a2791_12.action = .yes ∧ qualification check_19bd959a2791_12 e = .yes :=
  review_iff check_19bd959a2791_12 e
example : tests check_19bd959a2791_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十条（节选）　承担市政设施建设工程规划、勘察、设计、施工和监理的单位，应当具备相应的资质，按照资质等级承担相应的工程，并接受市政设施等主管部门的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_232aed0c9b24_10 : Rule :=
  ⟨"承担市政设施建设工程规划、勘察、设计、施工和监理的单位，", "本分句依上下文确定的适用主体", "", "具备相应的资质，按照资质等级承担相应的工程，并接受市政设施等主管部门的监督检查", .duty⟩
theorem rule_232aed0c9b24_10 (e : Evidence) :
    review check_232aed0c9b24_10 e = outcome check_232aed0c9b24_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_232aed0c9b24_10.context = .yes ∧ e.party check_232aed0c9b24_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_232aed0c9b24_10.action = .yes ∧ qualification check_232aed0c9b24_10 e = .yes :=
  review_iff check_232aed0c9b24_10 e
example : tests check_232aed0c9b24_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第五条（节选）　文物保护工作应当贯彻保护为主、抢救第一、合理利用、依法管理的方针，遵循政府主导、社会参与、属地管理的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5308d29a92f2_5 : Rule :=
  ⟨"文物保护工作", "文物保护工作", "", "贯彻保护为主、抢救第一、合理利用、依法管理的方针，遵循政府主导、社会参与、属地管理的原则", .duty⟩
theorem rule_5308d29a92f2_5 (e : Evidence) :
    review check_5308d29a92f2_5 e = outcome check_5308d29a92f2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5308d29a92f2_5.context = .yes ∧ e.party check_5308d29a92f2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5308d29a92f2_5.action = .yes ∧ qualification check_5308d29a92f2_5 e = .yes :=
  review_iff check_5308d29a92f2_5 e
example : tests check_5308d29a92f2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十三条（节选）　进行建设或者作业的单位，应当按照经批准的施工方案施工，保证文物保护单位的安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5308d29a92f2_13 : Rule :=
  ⟨"进行建设或者作业的单位，", "本分句依上下文确定的适用主体", "", "按照经批准的施工方案施工，保证文物保护单位的安全", .duty⟩
theorem rule_5308d29a92f2_13 (e : Evidence) :
    review check_5308d29a92f2_13 e = outcome check_5308d29a92f2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5308d29a92f2_13.context = .yes ∧ e.party check_5308d29a92f2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5308d29a92f2_13.action = .yes ∧ qualification check_5308d29a92f2_13 e = .yes :=
  review_iff check_5308d29a92f2_13 e
example : tests check_5308d29a92f2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第二十六条（节选）　公安、市场监督管理、海关等部门应当依法打击盗掘、走私文物的行为，取缔非法文物经营活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5308d29a92f2_26 : Rule :=
  ⟨"公安、市场监督管理、海关等部门", "公安、市场监督管理、海关等部门", "依法", "打击盗掘、走私文物的行为，取缔非法文物经营活动", .duty⟩
theorem rule_5308d29a92f2_26 (e : Evidence) :
    review check_5308d29a92f2_26 e = outcome check_5308d29a92f2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5308d29a92f2_26.context = .yes ∧ e.party check_5308d29a92f2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5308d29a92f2_26.action = .yes ∧ qualification check_5308d29a92f2_26 e = .yes :=
  review_iff check_5308d29a92f2_26 e
example : tests check_5308d29a92f2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第十三条（节选）　市畜牧兽医主管部门根据无疫区建设的需要，可以与相邻城市或者外埠动物、动物产品产地畜牧兽医主管部门建立动物卫生监督联合防控机制。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_415d0b1a74dd_13 : Rule :=
  ⟨"市畜牧兽医主管部门根据无疫区建设的需要，", "本分句依上下文确定的适用主体", "", "与相邻城市或者外埠动物、动物产品产地畜牧兽医主管部门建立动物卫生监督联合防控机制", .choice⟩
theorem rule_415d0b1a74dd_13 (e : Evidence) :
    review check_415d0b1a74dd_13 e = outcome check_415d0b1a74dd_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_415d0b1a74dd_13.context = .yes ∧ e.party check_415d0b1a74dd_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_415d0b1a74dd_13.action = .yes ∧ qualification check_415d0b1a74dd_13 e = .yes :=
  review_iff check_415d0b1a74dd_13 e
example : tests check_415d0b1a74dd_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第四十二条（节选）　市、县（市）、双阳区和九台区动物卫生监督机构，根据无疫区建设管理的需要，可以在乡（镇）设立动物卫生监督分支机构，强化基层动物卫生监督管理工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_415d0b1a74dd_42 : Rule :=
  ⟨"市、县（市）、双阳区和九台区动物卫生监督机构，根据无疫区建设管理的需要，", "本分句依上下文确定的适用主体", "", "在乡（镇）设立动物卫生监督分支机构，强化基层动物卫生监督管理工作", .choice⟩
theorem rule_415d0b1a74dd_42 (e : Evidence) :
    review check_415d0b1a74dd_42 e = outcome check_415d0b1a74dd_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_415d0b1a74dd_42.context = .yes ∧ e.party check_415d0b1a74dd_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_415d0b1a74dd_42.action = .yes ∧ qualification check_415d0b1a74dd_42 e = .yes :=
  review_iff check_415d0b1a74dd_42 e
example : tests check_415d0b1a74dd_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第十四条（节选）　区人民政府经与市公安机关交通管理部门协商后，可以将城市道路规划红线外与建筑物外缘之间的非业主所有且无土地权属争议的开放式场地，设置为临时公共停车区域。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a13915b9f595_14 : Rule :=
  ⟨"区人民政府经与市公安机关交通管理部门协商后，", "本分句依上下文确定的适用主体", "", "将城市道路规划红线外与建筑物外缘之间的非业主所有且无土地权属争议的开放式场地，设置为临时公共停车区域", .choice⟩
theorem rule_a13915b9f595_14 (e : Evidence) :
    review check_a13915b9f595_14 e = outcome check_a13915b9f595_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a13915b9f595_14.context = .yes ∧ e.party check_a13915b9f595_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a13915b9f595_14.action = .yes ∧ qualification check_a13915b9f595_14 e = .yes :=
  review_iff check_a13915b9f595_14 e
example : tests check_a13915b9f595_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第二十五条（节选）　在不影响行人、车辆通行的情况下，公安机关交通管理部门会同建设主管部门，可以根据实际交通状况在城市道路内科学施划道路停车泊位。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a13915b9f595_25 : Rule :=
  ⟨"在不影响行人、车辆通行的情况下，公安机关交通管理部门会同建设主管部门，", "本分句依上下文确定的适用主体", "", "根据实际交通状况在城市道路内科学施划道路停车泊位", .choice⟩
theorem rule_a13915b9f595_25 (e : Evidence) :
    review check_a13915b9f595_25 e = outcome check_a13915b9f595_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a13915b9f595_25.context = .yes ∧ e.party check_a13915b9f595_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a13915b9f595_25.action = .yes ∧ qualification check_a13915b9f595_25 e = .yes :=
  review_iff check_a13915b9f595_25 e
example : tests check_a13915b9f595_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第十六条（节选）　在森林防火戒严期内，县级以上人民政府应当根据需要派遣专业扑火队伍进驻重点林区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08b28a7c83e7_16 : Rule :=
  ⟨"在森林防火戒严期内", "县级以上人民政府", "", "根据需要派遣专业扑火队伍进驻重点林区", .duty⟩
theorem rule_08b28a7c83e7_16 (e : Evidence) :
    review check_08b28a7c83e7_16 e = outcome check_08b28a7c83e7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_08b28a7c83e7_16.context = .yes ∧ e.party check_08b28a7c83e7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08b28a7c83e7_16.action = .yes ∧ qualification check_08b28a7c83e7_16 e = .yes :=
  review_iff check_08b28a7c83e7_16 e
example : tests check_08b28a7c83e7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第十七条（节选）　县级以上人民政府应当建立森林防火奖励制度，奖励森林防火有功人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08b28a7c83e7_17 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立森林防火奖励制度，奖励森林防火有功人员", .duty⟩
theorem rule_08b28a7c83e7_17 (e : Evidence) :
    review check_08b28a7c83e7_17 e = outcome check_08b28a7c83e7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_08b28a7c83e7_17.context = .yes ∧ e.party check_08b28a7c83e7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08b28a7c83e7_17.action = .yes ∧ qualification check_08b28a7c83e7_17 e = .yes :=
  review_iff check_08b28a7c83e7_17 e
example : tests check_08b28a7c83e7_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第十八条（节选）　各级林业行政主管部门应当在森林病虫鼠害显露期，对受害的面积、损失程度进行实测查核，并组织除治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08b28a7c83e7_18 : Rule :=
  ⟨"各级林业行政主管部门", "各级林业行政主管部门", "", "在森林病虫鼠害显露期，对受害的面积、损失程度进行实测查核，并组织除治", .duty⟩
theorem rule_08b28a7c83e7_18 (e : Evidence) :
    review check_08b28a7c83e7_18 e = outcome check_08b28a7c83e7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_08b28a7c83e7_18.context = .yes ∧ e.party check_08b28a7c83e7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08b28a7c83e7_18.action = .yes ∧ qualification check_08b28a7c83e7_18 e = .yes :=
  review_iff check_08b28a7c83e7_18 e
example : tests check_08b28a7c83e7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十六条（节选）　雷电防护装置未经设计审核或者设计审核不合格的，不得施工；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_496f77c7568f_26 : Rule :=
  ⟨"雷电防护装置未经设计审核或者设计审核不合格的，", "本分句依上下文确定的适用主体", "", "施工", .ban⟩
theorem rule_496f77c7568f_26 (e : Evidence) :
    review check_496f77c7568f_26 e = outcome check_496f77c7568f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_496f77c7568f_26.context = .yes ∧ e.party check_496f77c7568f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_496f77c7568f_26.action = .yes ∧ qualification check_496f77c7568f_26 e = .yes :=
  review_iff check_496f77c7568f_26 e
example : tests check_496f77c7568f_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十七条（节选）　投入使用后的雷电防护装置应当根据国家有关建筑物防雷标准实行定期检测制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_496f77c7568f_27 : Rule :=
  ⟨"投入使用后的雷电防护装置", "本分句依上下文确定的适用主体", "", "根据国家有关建筑物防雷标准实行定期检测制度", .duty⟩
theorem rule_496f77c7568f_27 (e : Evidence) :
    review check_496f77c7568f_27 e = outcome check_496f77c7568f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_496f77c7568f_27.context = .yes ∧ e.party check_496f77c7568f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_496f77c7568f_27.action = .yes ∧ qualification check_496f77c7568f_27 e = .yes :=
  review_iff check_496f77c7568f_27 e
example : tests check_496f77c7568f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十八条（节选）　从事雷电防护装置检测的单位，应当依法取得国家规定的资质，按照法律、法规和相关规定开展雷电防护装置检测活动，并接受雷电防护装置检测项目所在地气象主管机构的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_496f77c7568f_28 : Rule :=
  ⟨"从事雷电防护装置检测的单位，", "本分句依上下文确定的适用主体", "依法", "取得国家规定的资质，按照法律、法规和相关规定开展雷电防护装置检测活动，并接受雷电防护装置检测项目所在地气象主管机构的监督管理", .duty⟩
theorem rule_496f77c7568f_28 (e : Evidence) :
    review check_496f77c7568f_28 e = outcome check_496f77c7568f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_496f77c7568f_28.context = .yes ∧ e.party check_496f77c7568f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_496f77c7568f_28.action = .yes ∧ qualification check_496f77c7568f_28 e = .yes :=
  review_iff check_496f77c7568f_28 e
example : tests check_496f77c7568f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十八条（节选）　发生燃气泄漏等紧急情况时，燃气经营企业需要实施入户抢险、抢修作业无法入户的，应当报请公安机关协助并通知物业企业予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_efdbfeede6b7_58 : Rule :=
  ⟨"发生燃气泄漏等紧急情况时，燃气经营企业需要实施入户抢险、抢修作业无法入户的，", "本分句依上下文确定的适用主体", "", "报请公安机关协助并通知物业企业予以配合", .duty⟩
theorem rule_efdbfeede6b7_58 (e : Evidence) :
    review check_efdbfeede6b7_58 e = outcome check_efdbfeede6b7_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_efdbfeede6b7_58.context = .yes ∧ e.party check_efdbfeede6b7_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efdbfeede6b7_58.action = .yes ∧ qualification check_efdbfeede6b7_58 e = .yes :=
  review_iff check_efdbfeede6b7_58 e
example : tests check_efdbfeede6b7_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第十七条（节选）　电梯所有权人应当依法承担电梯日常管理、维护保养、修理、改造、更新、报废、检验、检测、安全评估、保险等费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e17ad2032e30_17 : Rule :=
  ⟨"电梯所有权人", "电梯所有权人", "依法", "承担电梯日常管理、维护保养、修理、改造、更新、报废、检验、检测、安全评估、保险等费用", .duty⟩
theorem rule_e17ad2032e30_17 (e : Evidence) :
    review check_e17ad2032e30_17 e = outcome check_e17ad2032e30_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e17ad2032e30_17.context = .yes ∧ e.party check_e17ad2032e30_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e17ad2032e30_17.action = .yes ∧ qualification check_e17ad2032e30_17 e = .yes :=
  review_iff check_e17ad2032e30_17 e
example : tests check_e17ad2032e30_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第三十九条（节选）　对逾期未整改的电梯生产、使用管理、维护保养单位以及检验、检测机构，可以约谈其主要负责人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e17ad2032e30_39 : Rule :=
  ⟨"对逾期未整改的电梯生产、使用管理、维护保养单位以及检验、检测机构，", "本分句依上下文确定的适用主体", "", "约谈其主要负责人", .choice⟩
theorem rule_e17ad2032e30_39 (e : Evidence) :
    review check_e17ad2032e30_39 e = outcome check_e17ad2032e30_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e17ad2032e30_39.context = .yes ∧ e.party check_e17ad2032e30_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e17ad2032e30_39.action = .yes ∧ qualification check_e17ad2032e30_39 e = .yes :=
  review_iff check_e17ad2032e30_39 e
example : tests check_e17ad2032e30_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第十四条（节选）　评审组织在评议和表决时，出席人数不得少于评审组织全体组成人员的三分之二；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc76fff56a18_14 : Rule :=
  ⟨"评审组织在评议和表决时，出席人数", "本分句依上下文确定的适用主体", "", "少于评审组织全体组成人员的三分之二", .ban⟩
theorem rule_bc76fff56a18_14 (e : Evidence) :
    review check_bc76fff56a18_14 e = outcome check_bc76fff56a18_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc76fff56a18_14.context = .yes ∧ e.party check_bc76fff56a18_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc76fff56a18_14.action = .yes ∧ qualification check_bc76fff56a18_14 e = .yes :=
  review_iff check_bc76fff56a18_14 e
example : tests check_bc76fff56a18_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十五条（节选）　市、县（市）区残疾人联合会应当做好严重精神障碍患者的医疗救助工作，组织精神障碍患者参加康复活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8107e6000256_15 : Rule :=
  ⟨"市、县（市）区残疾人联合会", "本分句依上下文确定的适用主体", "", "做好严重精神障碍患者的医疗救助工作，组织精神障碍患者参加康复活动", .duty⟩
theorem rule_8107e6000256_15 (e : Evidence) :
    review check_8107e6000256_15 e = outcome check_8107e6000256_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8107e6000256_15.context = .yes ∧ e.party check_8107e6000256_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8107e6000256_15.action = .yes ∧ qualification check_8107e6000256_15 e = .yes :=
  review_iff check_8107e6000256_15 e
example : tests check_8107e6000256_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第三十二条（节选）　对于伴有外伤或者明显躯体疾病流浪乞讨的疑似精神障碍患者，民政部门或者公安机关应当移送相关医疗机构先行诊治，待外伤或者躯体疾病康复后再由民政部门移送精神专科医疗机构进行诊治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8107e6000256_32 : Rule :=
  ⟨"对于伴有外伤或者明显躯体疾病流浪乞讨的疑似精神障碍患者", "民政部门或者公安机关", "", "移送相关医疗机构先行诊治，待外伤或者躯体疾病康复后再由民政部门移送精神专科医疗机构进行诊治", .duty⟩
theorem rule_8107e6000256_32 (e : Evidence) :
    review check_8107e6000256_32 e = outcome check_8107e6000256_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8107e6000256_32.context = .yes ∧ e.party check_8107e6000256_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8107e6000256_32.action = .yes ∧ qualification check_8107e6000256_32 e = .yes :=
  review_iff check_8107e6000256_32 e
example : tests check_8107e6000256_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十三条（节选）　调整或者修改已公布统计数据的，应当重新公布，并就调整或者修改依据和情况作出说明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b878de13e74a_33 : Rule :=
  ⟨"调整或者修改已公布统计数据的，", "本分句依上下文确定的适用主体", "", "重新公布，并就调整或者修改依据和情况作出说明", .duty⟩
theorem rule_b878de13e74a_33 (e : Evidence) :
    review check_b878de13e74a_33 e = outcome check_b878de13e74a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b878de13e74a_33.context = .yes ∧ e.party check_b878de13e74a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b878de13e74a_33.action = .yes ∧ qualification check_b878de13e74a_33 e = .yes :=
  review_iff check_b878de13e74a_33 e
example : tests check_b878de13e74a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第八条（节选）　市场开办者应当按照法律、法规规定，设置指定区域，并定期进行检查，发现违法行为及时报告相关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d77b6c85b624_8 : Rule :=
  ⟨"市场开办者", "本分句依上下文确定的适用主体", "", "按照法律、法规规定，设置指定区域，并定期进行检查，发现违法行为及时报告相关部门", .duty⟩
theorem rule_d77b6c85b624_8 (e : Evidence) :
    review check_d77b6c85b624_8 e = outcome check_d77b6c85b624_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d77b6c85b624_8.context = .yes ∧ e.party check_d77b6c85b624_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d77b6c85b624_8.action = .yes ∧ qualification check_d77b6c85b624_8 e = .yes :=
  review_iff check_d77b6c85b624_8 e
example : tests check_d77b6c85b624_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第十一条（节选）　符合本条例第九条第一款第一项、第二项规定情形的计划用水户，应当于每年十一月份向辖区水行政主管部门报送本年度用水总结和下一年度用水计划申请。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cc866b87cd9_11 : Rule :=
  ⟨"符合本条例第九条第一款第一项、第二项规定情形的计划用水户，", "本分句依上下文确定的适用主体", "", "于每年十一月份向辖区水行政主管部门报送本年度用水总结和下一年度用水计划申请", .duty⟩
theorem rule_3cc866b87cd9_11 (e : Evidence) :
    review check_3cc866b87cd9_11 e = outcome check_3cc866b87cd9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc866b87cd9_11.context = .yes ∧ e.party check_3cc866b87cd9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc866b87cd9_11.action = .yes ∧ qualification check_3cc866b87cd9_11 e = .yes :=
  review_iff check_3cc866b87cd9_11 e
example : tests check_3cc866b87cd9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十四条（节选）　轨道交通发生突发事件,轨道交通建设单位或者运营单位应当迅速采取有效措施，进行先期处置、抢救，疏散人群，防止事故扩大，避免和减少人员伤亡、财产损失，并及时向市人民政府应急管理部门和相关主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ed894ca30c5_44 : Rule :=
  ⟨"轨道交通发生突发事件,轨道交通建设单位或者运营单位", "轨道交通发生突发事件,轨道交通建设单位或者运营单位", "", "迅速采取有效措施，进行先期处置、抢救，疏散人群，防止事故扩大，避免和减少人员伤亡、财产损失，并及时向市人民政府应急管理部门和相关主管部门报告", .duty⟩
theorem rule_2ed894ca30c5_44 (e : Evidence) :
    review check_2ed894ca30c5_44 e = outcome check_2ed894ca30c5_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ed894ca30c5_44.context = .yes ∧ e.party check_2ed894ca30c5_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ed894ca30c5_44.action = .yes ∧ qualification check_2ed894ca30c5_44 e = .yes :=
  review_iff check_2ed894ca30c5_44 e
example : tests check_2ed894ca30c5_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十五条（节选）　轨道交通发生突发事件时，市有关部门、突发事件所在地县（市）、区人民政府以及供电、供水、供气、供热、通信等单位，应当按照轨道交通突发事件应急预案，进行应急保障和抢险救援，尽快恢复轨道交通建设、运营。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ed894ca30c5_45 : Rule :=
  ⟨"轨道交通发生突发事件时，市有关部门、突发事件所在地县（市）、区人民政府以及供电、供水、供气、供热、通信等单位，", "本分句依上下文确定的适用主体", "", "按照轨道交通突发事件应急预案，进行应急保障和抢险救援，尽快恢复轨道交通建设、运营", .duty⟩
theorem rule_2ed894ca30c5_45 (e : Evidence) :
    review check_2ed894ca30c5_45 e = outcome check_2ed894ca30c5_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ed894ca30c5_45.context = .yes ∧ e.party check_2ed894ca30c5_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ed894ca30c5_45.action = .yes ∧ qualification check_2ed894ca30c5_45 e = .yes :=
  review_iff check_2ed894ca30c5_45 e
example : tests check_2ed894ca30c5_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第二十四条（节选）　市邮政管理部门以及邮政企业、快递企业应当加强安全管理，制定突发事件应急预案，建立应急管理工作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ecc38452e79c_24 : Rule :=
  ⟨"市邮政管理部门以及邮政企业、快递企业", "市邮政管理部门以及邮政企业、快递企业", "", "加强安全管理，制定突发事件应急预案，建立应急管理工作机制", .duty⟩
theorem rule_ecc38452e79c_24 (e : Evidence) :
    review check_ecc38452e79c_24 e = outcome check_ecc38452e79c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecc38452e79c_24.context = .yes ∧ e.party check_ecc38452e79c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecc38452e79c_24.action = .yes ∧ qualification check_ecc38452e79c_24 e = .yes :=
  review_iff check_ecc38452e79c_24 e
example : tests check_ecc38452e79c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第十条（节选）　市、县（市）区野生动物保护主管部门，应当依法组织或者委托有关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，建立健全野生动物及其栖息地档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c94c44f86b9_10 : Rule :=
  ⟨"市、县（市）区野生动物保护主管部门，", "本分句依上下文确定的适用主体", "依法", "组织或者委托有关科学研究机构对野生动物及其栖息地状况进行调查、监测和评估，建立健全野生动物及其栖息地档案", .duty⟩
theorem rule_0c94c44f86b9_10 (e : Evidence) :
    review check_0c94c44f86b9_10 e = outcome check_0c94c44f86b9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c94c44f86b9_10.context = .yes ∧ e.party check_0c94c44f86b9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c94c44f86b9_10.action = .yes ∧ qualification check_0c94c44f86b9_10 e = .yes :=
  review_iff check_0c94c44f86b9_10 e
example : tests check_0c94c44f86b9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第十七条（节选）　猎捕非国家重点保护野生动物的，应当依法取得狩猎证，并且服从猎捕量限额管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c94c44f86b9_17 : Rule :=
  ⟨"猎捕非国家重点保护野生动物的，", "本分句依上下文确定的适用主体", "依法", "取得狩猎证，并且服从猎捕量限额管理", .duty⟩
theorem rule_0c94c44f86b9_17 (e : Evidence) :
    review check_0c94c44f86b9_17 e = outcome check_0c94c44f86b9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c94c44f86b9_17.context = .yes ∧ e.party check_0c94c44f86b9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c94c44f86b9_17.action = .yes ∧ qualification check_0c94c44f86b9_17 e = .yes :=
  review_iff check_0c94c44f86b9_17 e
example : tests check_0c94c44f86b9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第三十八条（节选）　野生动物保护主管部门和其他有关部门应当将依法查处的违反野生动物保护法律法规的违法行为纳入信用信息共享平台或者市场主体信用信息公示系统，依法实施联合惩戒。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c94c44f86b9_38 : Rule :=
  ⟨"野生动物保护主管部门和其他有关部门", "野生动物保护主管部门和其他有关部门", "", "将依法查处的违反野生动物保护法律法规的违法行为纳入信用信息共享平台或者市场主体信用信息公示系统，依法实施联合惩戒", .duty⟩
theorem rule_0c94c44f86b9_38 (e : Evidence) :
    review check_0c94c44f86b9_38 e = outcome check_0c94c44f86b9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c94c44f86b9_38.context = .yes ∧ e.party check_0c94c44f86b9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c94c44f86b9_38.action = .yes ∧ qualification check_0c94c44f86b9_38 e = .yes :=
  review_iff check_0c94c44f86b9_38 e
example : tests check_0c94c44f86b9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十条（节选）　国土、规划、环保、公安、消防、税务、工商等部门根据工作需要，可以在汽开区设立派出机构或者分支机构，实行双重领导，依法履行各自职能。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a4f77c01dfc_10 : Rule :=
  ⟨"国土、规划、环保、公安、消防、税务、工商等部门根据工作需要，", "本分句依上下文确定的适用主体", "", "在汽开区设立派出机构或者分支机构，实行双重领导，依法履行各自职能", .choice⟩
theorem rule_9a4f77c01dfc_10 (e : Evidence) :
    review check_9a4f77c01dfc_10 e = outcome check_9a4f77c01dfc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4f77c01dfc_10.context = .yes ∧ e.party check_9a4f77c01dfc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4f77c01dfc_10.action = .yes ∧ qualification check_9a4f77c01dfc_10 e = .yes :=
  review_iff check_9a4f77c01dfc_10 e
example : tests check_9a4f77c01dfc_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十三条（节选）　汽开区内的企业、事业等单位，应当依法为其员工办理失业、养老、医疗、工伤、生育等社会保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a4f77c01dfc_23 : Rule :=
  ⟨"汽开区内的企业、事业等单位，", "本分句依上下文确定的适用主体", "依法", "为其员工办理失业、养老、医疗、工伤、生育等社会保险", .duty⟩
theorem rule_9a4f77c01dfc_23 (e : Evidence) :
    review check_9a4f77c01dfc_23 e = outcome check_9a4f77c01dfc_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4f77c01dfc_23.context = .yes ∧ e.party check_9a4f77c01dfc_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4f77c01dfc_23.action = .yes ∧ qualification check_9a4f77c01dfc_23 e = .yes :=
  review_iff check_9a4f77c01dfc_23 e
example : tests check_9a4f77c01dfc_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十七条（节选）　对符合汽车产业配套标准的入区企业，汽开区管委会应当推荐进入大型骨干汽车企业配套体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a4f77c01dfc_27 : Rule :=
  ⟨"对符合汽车产业配套标准的入区企业，汽开区管委会", "本分句依上下文确定的适用主体", "", "推荐进入大型骨干汽车企业配套体系", .duty⟩
theorem rule_9a4f77c01dfc_27 (e : Evidence) :
    review check_9a4f77c01dfc_27 e = outcome check_9a4f77c01dfc_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4f77c01dfc_27.context = .yes ∧ e.party check_9a4f77c01dfc_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4f77c01dfc_27.action = .yes ∧ qualification check_9a4f77c01dfc_27 e = .yes :=
  review_iff check_9a4f77c01dfc_27 e
example : tests check_9a4f77c01dfc_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十七条（节选）　度假区管委会根据生态环境保护的需要，可以在度假区内设置生态保护区。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1be11c7ab170_17 : Rule :=
  ⟨"度假区管委会根据生态环境保护的需要，", "本分句依上下文确定的适用主体", "", "在度假区内设置生态保护区", .choice⟩
theorem rule_1be11c7ab170_17 (e : Evidence) :
    review check_1be11c7ab170_17 e = outcome check_1be11c7ab170_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1be11c7ab170_17.context = .yes ∧ e.party check_1be11c7ab170_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1be11c7ab170_17.action = .yes ∧ qualification check_1be11c7ab170_17 e = .yes :=
  review_iff check_1be11c7ab170_17 e
example : tests check_1be11c7ab170_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
