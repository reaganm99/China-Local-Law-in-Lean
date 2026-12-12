import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当统筹安排建设用地指标，优先保障传统村落保护发展规划实施建设需要。
并列两项任务
-/
def check_eb7ff3bd2059_23 : Rule := ⟨"市、县（市、区）人民政府", "统筹安排建设用地指标", "优先保障传统村落保护发展规划实施建设需要", []⟩
theorem rule_eb7ff3bd2059_23 (x : Record) :
    review check_eb7ff3bd2059_23 x = .missing ↔ gap check_eb7ff3bd2059_23 x :=
  missing_iff check_eb7ff3bd2059_23 x
example : tests check_eb7ff3bd2059_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第八条（节选）　市、县（市、区）人民政府应当完善城乡融合发展机制，健全城乡要素平等交换、双向流动的政策体系，促进片区产业、人才、文化、生态、组织振兴。
并列三项任务
-/
def check_09e0775738ae_8 : Rule := ⟨"市、县（市、区）人民政府", "完善城乡融合发展机制", "健全城乡要素平等交换、双向流动的政策体系", ["促进片区产业、人才、文化、生态、组织振兴"]⟩
theorem rule_09e0775738ae_8 (x : Record) :
    review check_09e0775738ae_8 x = .missing ↔ gap check_09e0775738ae_8 x :=
  missing_iff check_09e0775738ae_8 x
example : tests check_09e0775738ae_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第十六条（节选）　市、县（市、区）人民政府应当完善涉农资金统筹整合长效机制，加强对片区组团发展的财政资金支持。
并列两项任务
-/
def check_09e0775738ae_16 : Rule := ⟨"市、县（市、区）人民政府", "完善涉农资金统筹整合长效机制", "加强对片区组团发展的财政资金支持", []⟩
theorem rule_09e0775738ae_16 (x : Record) :
    review check_09e0775738ae_16 x = .missing ↔ gap check_09e0775738ae_16 x :=
  missing_iff check_09e0775738ae_16 x
example : tests check_09e0775738ae_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立健全引导青年返乡和人才入乡激励机制，完善农创客等现代新农人扶持政策，支持和引导各类人才利用技术、资金、资源等优势参与片区组团发展。
并列三项任务
-/
def check_09e0775738ae_18 : Rule := ⟨"市、县（市、区）人民政府", "建立健全引导青年返乡和人才入乡激励机制", "完善农创客等现代新农人扶持政策", ["支持和引导各类人才利用技术、资金、资源等优势参与片区组团发展"]⟩
theorem rule_09e0775738ae_18 (x : Record) :
    review check_09e0775738ae_18 x = .missing ↔ gap check_09e0775738ae_18 x :=
  missing_iff check_09e0775738ae_18 x
example : tests check_09e0775738ae_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立健全引导乡贤回归、青年返乡和人才入乡激励机制，完善农创客扶持政策，支持和引导各类人才利用技术、资金、资源等优势参与共富工坊建设。
并列三项任务
-/
def check_b7a5371a28f7_16 : Rule := ⟨"市、县（市、区）人民政府", "建立健全引导乡贤回归、青年返乡和人才入乡激励机制", "完善农创客扶持政策", ["支持和引导各类人才利用技术、资金、资源等优势参与共富工坊建设"]⟩
theorem rule_b7a5371a28f7_16 (x : Record) :
    review check_b7a5371a28f7_16 x = .missing ↔ gap check_b7a5371a28f7_16 x :=
  missing_iff check_b7a5371a28f7_16 x
example : tests check_b7a5371a28f7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当采取多种形式开展共富工坊宣传推广工作，鼓励、支持人民团体、社会组织、企事业单位和个人等社会各方面参与共富工坊相关活动。
并列两项任务
-/
def check_b7a5371a28f7_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "采取多种形式开展共富工坊宣传推广工作", "鼓励、支持人民团体、社会组织、企事业单位和个人等社会各方面参与共富工坊相关活动", []⟩
theorem rule_b7a5371a28f7_21 (x : Record) :
    review check_b7a5371a28f7_21 x = .missing ↔ gap check_b7a5371a28f7_21 x :=
  missing_iff check_b7a5371a28f7_21 x
example : tests check_b7a5371a28f7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立健全市容和环境卫生管理协调机制，统筹、协调、指导市容和环境卫生管理工作。
并列两项任务
-/
def check_4a0e015fb313_4 : Rule := ⟨"市、县（市、区）人民政府", "建立健全市容和环境卫生管理协调机制", "统筹、协调、指导市容和环境卫生管理工作", []⟩
theorem rule_4a0e015fb313_4 (x : Record) :
    review check_4a0e015fb313_4 x = .missing ↔ gap check_4a0e015fb313_4 x :=
  missing_iff check_4a0e015fb313_4 x
example : tests check_4a0e015fb313_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立小微企业政策性融资担保费用补贴机制，加大对重点支持行业、产业小微企业融资担保的支持力度。
并列两项任务
-/
def check_bc11b548a2a2_25 : Rule := ⟨"市、县（市、区）人民政府", "建立小微企业政策性融资担保费用补贴机制", "加大对重点支持行业、产业小微企业融资担保的支持力度", []⟩
theorem rule_bc11b548a2a2_25 (x : Record) :
    review check_bc11b548a2a2_25 x = .missing ↔ gap check_bc11b548a2a2_25 x :=
  missing_iff check_bc11b548a2a2_25 x
example : tests check_bc11b548a2a2_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第二十八条（节选）　政府性融资担保机构应当优化业务流程，提高服务效率；
并列两项任务
-/
def check_bc11b548a2a2_28 : Rule := ⟨"政府性融资担保机构", "优化业务流程", "提高服务效率", []⟩
theorem rule_bc11b548a2a2_28 (x : Record) :
    review check_bc11b548a2a2_28 x = .missing ↔ gap check_bc11b548a2a2_28 x :=
  missing_iff check_bc11b548a2a2_28 x
example : tests check_bc11b548a2a2_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第十四条（节选）　人力资源和社会保障部门应当加强劳动监察，保障技术工人休息休假权利。
并列两项任务
-/
def check_027ae7662446_14 : Rule := ⟨"人力资源和社会保障部门", "加强劳动监察", "保障技术工人休息休假权利", []⟩
theorem rule_027ae7662446_14 (x : Record) :
    review check_027ae7662446_14 x = .missing ↔ gap check_027ae7662446_14 x :=
  missing_iff check_027ae7662446_14 x
example : tests check_027ae7662446_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第六条（节选）　机关企事业单位、社会组织、公民应当发挥各自优势，积极参与文明行为促进工作。
并列两项任务
-/
def check_25db63ff0069_6 : Rule := ⟨"机关企事业单位、社会组织、公民", "发挥各自优势", "积极参与文明行为促进工作", []⟩
theorem rule_25db63ff0069_6 (x : Record) :
    review check_25db63ff0069_6 x = .missing ↔ gap check_25db63ff0069_6 x :=
  missing_iff check_25db63ff0069_6 x
example : tests check_25db63ff0069_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十条（节选）　市、相关县（市、区）人民政府及其有关单位应当加强对浙东唐诗之路文化资源、文化产业、文创产品的知识产权保护，鼓励、引导将文化项目申请注册商标、申报地理标志、登记版权，开展与浙东唐诗之路文化相关的知识产权保护利用工作。
并列三项任务
-/
def check_ac19a48ff19b_20 : Rule := ⟨"市、相关县（市、区）人民政府及其有关单位", "加强对浙东唐诗之路文化资源、文化产业、文创产品的知识产权保护", "鼓励、引导将文化项目申请注册商标、申报地理标志、登记版权", ["开展与浙东唐诗之路文化相关的知识产权保护利用工作"]⟩
theorem rule_ac19a48ff19b_20 (x : Record) :
    review check_ac19a48ff19b_20 x = .missing ↔ gap check_ac19a48ff19b_20 x :=
  missing_iff check_ac19a48ff19b_20 x
example : tests check_ac19a48ff19b_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十四条（节选）　市、相关县（市、区）人民政府应当完善浙东唐诗之路沿线交通、市政公用、生活服务、公共文化体育等基础设施，建设具有唐诗文化韵味的诗路驿站、名山风景道和沿河、滨湖、环山、环岛诗路绿道。
并列两项任务
-/
def check_ac19a48ff19b_24 : Rule := ⟨"市、相关县（市、区）人民政府", "完善浙东唐诗之路沿线交通、市政公用、生活服务、公共文化体育等基础设施", "建设具有唐诗文化韵味的诗路驿站、名山风景道和沿河、滨湖、环山、环岛诗路绿道", []⟩
theorem rule_ac19a48ff19b_24 (x : Record) :
    review check_ac19a48ff19b_24 x = .missing ↔ gap check_ac19a48ff19b_24 x :=
  missing_iff check_ac19a48ff19b_24 x
example : tests check_ac19a48ff19b_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十六条（节选）　市、相关县（市、区）人民政府应当推进重点旅游景区提升工程，增加浙东唐诗之路文化内涵，建设具有国内外知名度和影响力的景区群。
并列三项任务
-/
def check_ac19a48ff19b_26 : Rule := ⟨"市、相关县（市、区）人民政府", "推进重点旅游景区提升工程", "增加浙东唐诗之路文化内涵", ["建设具有国内外知名度和影响力的景区群"]⟩
theorem rule_ac19a48ff19b_26 (x : Record) :
    review check_ac19a48ff19b_26 x = .missing ↔ gap check_ac19a48ff19b_26 x :=
  missing_iff check_ac19a48ff19b_26 x
example : tests check_ac19a48ff19b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十九条（节选）　各级博物馆、展示馆、体验馆、图书馆、文化馆、美术馆等公共文化机构应当组织开展浙东唐诗之路文化主题文学艺术作品的展览和展示，推动浙东唐诗之路文化的传承和发展。
并列两项任务
-/
def check_ac19a48ff19b_29 : Rule := ⟨"各级博物馆、展示馆、体验馆、图书馆、文化馆、美术馆等公共文化机构", "组织开展浙东唐诗之路文化主题文学艺术作品的展览和展示", "推动浙东唐诗之路文化的传承和发展", []⟩
theorem rule_ac19a48ff19b_29 (x : Record) :
    review check_ac19a48ff19b_29 x = .missing ↔ gap check_ac19a48ff19b_29 x :=
  missing_iff check_ac19a48ff19b_29 x
example : tests check_ac19a48ff19b_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十二条（节选）　市、沿海县（市、区）人民政府应当组织开展净海净滩公益行动，倡导社会团体、志愿者等参与海域和岸滩塑料废弃物清理活动，提升海域和岸滩的清洁度。
并列三项任务
-/
def check_938631de3541_12 : Rule := ⟨"市、沿海县（市、区）人民政府", "组织开展净海净滩公益行动", "倡导社会团体、志愿者等参与海域和岸滩塑料废弃物清理活动", ["提升海域和岸滩的清洁度"]⟩
theorem rule_938631de3541_12 (x : Record) :
    review check_938631de3541_12 x = .missing ↔ gap check_938631de3541_12 x :=
  missing_iff check_938631de3541_12 x
example : tests check_938631de3541_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十三条（节选）　市、沿海县（市、区）人民政府应当统筹规划建设海洋塑料废弃物等接收、转运、处理处置设施，建立相应的接收、转运、处理处置多部门联合监管制度。
并列两项任务
-/
def check_938631de3541_13 : Rule := ⟨"市、沿海县（市、区）人民政府", "统筹规划建设海洋塑料废弃物等接收、转运、处理处置设施", "建立相应的接收、转运、处理处置多部门联合监管制度", []⟩
theorem rule_938631de3541_13 (x : Record) :
    review check_938631de3541_13 x = .missing ↔ gap check_938631de3541_13 x :=
  missing_iff check_938631de3541_13 x
example : tests check_938631de3541_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当发挥高校和科研院所的作用，推动海洋塑料废弃物治理科学研究和技术开发，支持企业与高校、科研院所开展产学研合作，推进海洋塑料废弃物资源化利用技术创新和产业化应用。
并列四项任务
-/
def check_938631de3541_21 : Rule := ⟨"市、县（市、区）人民政府", "发挥高校和科研院所的作用", "推动海洋塑料废弃物治理科学研究和技术开发", ["支持企业与高校、科研院所开展产学研合作", "推进海洋塑料废弃物资源化利用技术创新和产业化应用"]⟩
theorem rule_938631de3541_21 (x : Record) :
    review check_938631de3541_21 x = .missing ↔ gap check_938631de3541_21 x :=
  missing_iff check_938631de3541_21 x
example : tests check_938631de3541_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其相关部门应当加强海洋塑料废弃物治理的宣传教育和知识普及，提高公众海洋塑料废弃物治理意识。
并列两项任务
-/
def check_938631de3541_22 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "加强海洋塑料废弃物治理的宣传教育和知识普及", "提高公众海洋塑料废弃物治理意识", []⟩
theorem rule_938631de3541_22 (x : Record) :
    review check_938631de3541_22 x = .missing ↔ gap check_938631de3541_22 x :=
  missing_iff check_938631de3541_22 x
example : tests check_938631de3541_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第七条（节选）　物业主管部门、街道办事处、乡（镇）人民政府应当完善物业管理纠纷处理机制，协调解决物业管理活动中发生的矛盾纠纷。
并列两项任务
-/
def check_2a6797460486_7 : Rule := ⟨"物业主管部门、街道办事处、乡（镇）人民政府", "完善物业管理纠纷处理机制", "协调解决物业管理活动中发生的矛盾纠纷", []⟩
theorem rule_2a6797460486_7 (x : Record) :
    review check_2a6797460486_7 x = .missing ↔ gap check_2a6797460486_7 x :=
  missing_iff check_2a6797460486_7 x
example : tests check_2a6797460486_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第三十一条（节选）　特种设备安全监督管理部门应当推进电梯应急救援机制和能力建设，加强救援信息共享和专业技能培训，推动电梯行业协会等组织提高社会互助救援能力。
并列三项任务
-/
def check_8fe19cdc3d45_31 : Rule := ⟨"特种设备安全监督管理部门", "推进电梯应急救援机制和能力建设", "加强救援信息共享和专业技能培训", ["推动电梯行业协会等组织提高社会互助救援能力"]⟩
theorem rule_8fe19cdc3d45_31 (x : Record) :
    review check_8fe19cdc3d45_31 x = .missing ↔ gap check_8fe19cdc3d45_31 x :=
  missing_iff check_8fe19cdc3d45_31 x
example : tests check_8fe19cdc3d45_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第五条（节选）　工会、共青团、妇联、残联等群团组织应当支持、引导职业学校和企业建立校企合作通道，培育供需匹配的产教融合服务组织。
并列两项任务
-/
def check_1893699d781c_5 : Rule := ⟨"工会、共青团、妇联、残联等群团组织", "支持、引导职业学校和企业建立校企合作通道", "培育供需匹配的产教融合服务组织", []⟩
theorem rule_1893699d781c_5 (x : Record) :
    review check_1893699d781c_5 x = .missing ↔ gap check_1893699d781c_5 x :=
  missing_iff check_1893699d781c_5 x
example : tests check_1893699d781c_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
