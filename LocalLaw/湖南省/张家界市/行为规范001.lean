import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
-/
/- 原文节选　第五条　县（区）人民政府应当建立污染治理机制，实行属地管理、行业主管、部门验收的分类治理制度。 -/
def norm_a98499dcb083_5 : Norm := ⟨"县（区）人民政府", "建立污染治理机制，实行属地管理、行业主管、部门验收的分类治理制度", .require⟩
theorem cases_a98499dcb083_5 : Cases norm_a98499dcb083_5 .aligned .opposed := obligation _ _

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用,注重提高立法质量。 -/
def norm_97552dd6ac9a_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用,注重提高立法质量", .require⟩
theorem cases_97552dd6ac9a_6 : Cases norm_97552dd6ac9a_6 .aligned .opposed := obligation _ _

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
-/
/- 原文节选　第七条　旅游主管部门应当会同有关单位建立旅游志愿服务体系，指导开展旅游志愿服务。 -/
def norm_3511dabcf897_7 : Norm := ⟨"旅游主管部门", "会同有关单位建立旅游志愿服务体系，指导开展旅游志愿服务", .require⟩
theorem cases_3511dabcf897_7 : Cases norm_3511dabcf897_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当将乡村旅游纳入小城镇建设体系，促进乡村旅游设施建设与乡村振兴、城镇建设、城乡一体化建设相配套，依法使用相关建设项目资金开发乡村旅游项目。 -/
def norm_3511dabcf897_28 : Norm := ⟨"各级人民政府", "将乡村旅游纳入小城镇建设体系，促进乡村旅游设施建设与乡村振兴、城镇建设、城乡一体化建设相配套，依法使用相关建设项目资金开发乡村旅游项目", .require⟩
theorem cases_3511dabcf897_28 : Cases norm_3511dabcf897_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当结合实际，开发地域文化浓郁、生态环境良好、具有旅游价值的古村落、古民居和民俗节庆等旅游资源，建设个性化景观旅游村寨。 -/
def norm_3511dabcf897_29 : Norm := ⟨"各级人民政府", "结合实际，开发地域文化浓郁、生态环境良好、具有旅游价值的古村落、古民居和民俗节庆等旅游资源，建设个性化景观旅游村寨", .require⟩
theorem cases_3511dabcf897_29 : Cases norm_3511dabcf897_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　旅游主管部门应当建立旅游经营者、从业者的信用评价制度，完善旅游经营者、从业者诚信记录，建立失信者惩戒机制，依法公开监督管理情况。 -/
def norm_3511dabcf897_44 : Norm := ⟨"旅游主管部门", "建立旅游经营者、从业者的信用评价制度，完善旅游经营者、从业者诚信记录，建立失信者惩戒机制，依法公开监督管理情况", .require⟩
theorem cases_3511dabcf897_44 : Cases norm_3511dabcf897_44 .aligned .opposed := obligation _ _

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
-/
/- 原文节选　第八条　住房和城乡建设主管部门应当会同自然资源和规划、农业农村等部门联合编制、修订农村村民住房建筑设计示范图集。 -/
def norm_0116f0dbdeb8_8 : Norm := ⟨"住房和城乡建设主管部门", "会同自然资源和规划、农业农村等部门联合编制、修订农村村民住房建筑设计示范图集", .require⟩
theorem cases_0116f0dbdeb8_8 : Cases norm_0116f0dbdeb8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　乡（镇）人民政府应当建立农村村民住房规划建设动态巡查制度，及时发现和查处违法行为。 -/
def norm_0116f0dbdeb8_18 : Norm := ⟨"乡（镇）人民政府", "建立农村村民住房规划建设动态巡查制度，及时发现和查处违法行为", .require⟩
theorem cases_0116f0dbdeb8_18 : Cases norm_0116f0dbdeb8_18 .aligned .opposed := obligation _ _

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
-/
/- 原文节选　第十九条　任何单位和个人不得擅自移植古树名木。 -/
def norm_2a9fef91f002_19 : Norm := ⟨"任何单位和个人", "擅自移植古树名木", .forbid⟩
theorem cases_2a9fef91f002_19 : Cases norm_2a9fef91f002_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　市人民政府应当根据本条例制定实施细则。 -/
def norm_2a9fef91f002_28 : Norm := ⟨"市人民政府", "根据本条例制定实施细则", .require⟩
theorem cases_2a9fef91f002_28 : Cases norm_2a9fef91f002_28 .aligned .opposed := obligation _ _

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
-/
/- 原文节选　第十七条　住房和城乡建设部门应当加强对乡村建筑工匠的管理，建立信用评价制度，落实质量安全责任，会同人力资源和社会保障部门加强职业技能培训。 -/
def norm_bad13381ab3a_17 : Norm := ⟨"住房和城乡建设部门", "加强对乡村建筑工匠的管理，建立信用评价制度，落实质量安全责任，会同人力资源和社会保障部门加强职业技能培训", .require⟩
theorem cases_bad13381ab3a_17 : Cases norm_bad13381ab3a_17 .aligned .opposed := obligation _ _

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
-/
/- 原文节选　第八条　任何单位和个人不得擅自改变城镇绿化规划和绿地性质、用途。 -/
def norm_2a96f01a021d_8 : Norm := ⟨"任何单位和个人", "擅自改变城镇绿化规划和绿地性质、用途", .forbid⟩
theorem cases_2a96f01a021d_8 : Cases norm_2a96f01a021d_8 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　城乡规划主管部门应当按照规定对相关绿化工程面积和位置是否符合规划条件予以核实。 -/
def norm_2a96f01a021d_13 : Norm := ⟨"城乡规划主管部门", "按照规定对相关绿化工程面积和位置是否符合规划条件予以核实", .require⟩
theorem cases_2a96f01a021d_13 : Cases norm_2a96f01a021d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得擅自占用城镇绿地。 -/
def norm_2a96f01a021d_17 : Norm := ⟨"任何单位和个人", "擅自占用城镇绿地", .forbid⟩
theorem cases_2a96f01a021d_17 : Cases norm_2a96f01a021d_17 .opposed .aligned := prohibition _ _

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
-/
/- 原文节选　第六条　广告行业组织应当完善行业自律机制，加强行业规范引导，推动户外广告行业诚信经营、健康发展。 -/
def norm_e14654e20914_6 : Norm := ⟨"广告行业组织", "完善行业自律机制，加强行业规范引导，推动户外广告行业诚信经营、健康发展", .require⟩
theorem cases_e14654e20914_6 : Cases norm_e14654e20914_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市管理部门应当根据国家行业标准以及户外广告和招牌设置专项规划，会同有关部门编制招牌设置导则。 -/
def norm_e14654e20914_9 : Norm := ⟨"城市管理部门", "根据国家行业标准以及户外广告和招牌设置专项规划，会同有关部门编制招牌设置导则", .require⟩
theorem cases_e14654e20914_9 : Cases norm_e14654e20914_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（区）城市管理部门应当在人流密集区设置适当数量的公共信息栏，供市民依法免费发布信息，并负责日常管理和保持整洁。 -/
def norm_e14654e20914_21 : Norm := ⟨"县（区）城市管理部门", "在人流密集区设置适当数量的公共信息栏，供市民依法免费发布信息，并负责日常管理和保持整洁", .require⟩
theorem cases_e14654e20914_21 : Cases norm_e14654e20914_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市管理部门应当加大对户外广告和招牌设置行为的监督检查力度，建立健全行政执法公示、执法全过程记录、重大执法决定法制审核、监督检查等制度。 -/
def norm_e14654e20914_28 : Norm := ⟨"城市管理部门", "加大对户外广告和招牌设置行为的监督检查力度，建立健全行政执法公示、执法全过程记录、重大执法决定法制审核、监督检查等制度", .require⟩
theorem cases_e14654e20914_28 : Cases norm_e14654e20914_28 .aligned .opposed := obligation _ _

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
-/
/- 原文节选　第八条　工程施工单位应当承担工程施工期间的扬尘污染防治责任，落实施工现场扬尘污染防治方案。 -/
def norm_9cc4ad6b4b80_8 : Norm := ⟨"工程施工单位", "承担工程施工期间的扬尘污染防治责任，落实施工现场扬尘污染防治方案", .require⟩
theorem cases_9cc4ad6b4b80_8 : Cases norm_9cc4ad6b4b80_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当规划、建设专用的建筑垃圾和工程渣土处置场，规范处置行为，推进资源综合利用。 -/
def norm_9cc4ad6b4b80_19 : Norm := ⟨"各级人民政府", "规划、建设专用的建筑垃圾和工程渣土处置场，规范处置行为，推进资源综合利用", .require⟩
theorem cases_9cc4ad6b4b80_19 : Cases norm_9cc4ad6b4b80_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府生态环境主管部门及其派出机构应当会同有关主管部门确定并公布本年度辖区重点扬尘污染源。 -/
def norm_9cc4ad6b4b80_30 : Norm := ⟨"市人民政府生态环境主管部门及其派出机构", "会同有关主管部门确定并公布本年度辖区重点扬尘污染源", .require⟩
theorem cases_9cc4ad6b4b80_30 : Cases norm_9cc4ad6b4b80_30 .aligned .opposed := obligation _ _

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
-/
/- 原文节选　第七条　公民应当遵守宪法和法律，热爱祖国，拥护社会主义制度，维护国家统一、安全、荣誉和利益，爱护国旗、国徽，尊重国歌。 -/
def norm_6ec67b33b8f9_7 : Norm := ⟨"公民", "遵守宪法和法律，热爱祖国，拥护社会主义制度，维护国家统一、安全、荣誉和利益，爱护国旗、国徽，尊重国歌", .require⟩
theorem cases_6ec67b33b8f9_7 : Cases norm_6ec67b33b8f9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公民应当文明使用互联网，不编造、散布虚假信息，不以发帖、跟帖评论等方式侮辱或者诽谤他人，不播发、转发淫秽、色情、赌博、迷信、恐怖、暴力或者伤害公民情感的文字、照片、视频，不允许未成年人进入互联网上网服务营业场所。 -/
def norm_6ec67b33b8f9_15 : Norm := ⟨"公民", "文明使用互联网，不编造、散布虚假信息，不以发帖、跟帖评论等方式侮辱或者诽谤他人，不播发、转发淫秽、色情、赌博、迷信、恐怖、暴力或者伤害公民情感的文字、照片、视频，不允许未成年人进入互联网上网服务营业场所", .require⟩
theorem cases_6ec67b33b8f9_15 : Cases norm_6ec67b33b8f9_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　行政执法部门应当加强文明行为促进法律法规的普法宣传教育，提高执法人员文明执法能力和水平，及时处理投诉、举报，制止不文明行为，依法查处违法行为。 -/
def norm_6ec67b33b8f9_38 : Norm := ⟨"行政执法部门", "加强文明行为促进法律法规的普法宣传教育，提高执法人员文明执法能力和水平，及时处理投诉、举报，制止不文明行为，依法查处违法行为", .require⟩
theorem cases_6ec67b33b8f9_38 : Cases norm_6ec67b33b8f9_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　教育行政主管部门和各类教育机构应当将文明行为纳入教育、教学内容，鼓励和表彰文明行为，组织开展学校与家庭、社会的文明共建活动。 -/
def norm_6ec67b33b8f9_39 : Norm := ⟨"教育行政主管部门和各类教育机构", "将文明行为纳入教育、教学内容，鼓励和表彰文明行为，组织开展学校与家庭、社会的文明共建活动", .require⟩
theorem cases_6ec67b33b8f9_39 : Cases norm_6ec67b33b8f9_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　旅游行政主管部门应当健全文明旅游工作机制，加强旅游行业文明旅游教育培训，推进文明旅游宣传引导，提升旅游从业人员、旅游者的文明素质。 -/
def norm_6ec67b33b8f9_40 : Norm := ⟨"旅游行政主管部门", "健全文明旅游工作机制，加强旅游行业文明旅游教育培训，推进文明旅游宣传引导，提升旅游从业人员、旅游者的文明素质", .require⟩
theorem cases_6ec67b33b8f9_40 : Cases norm_6ec67b33b8f9_40 .aligned .opposed := obligation _ _

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
-/
/- 原文节选　第五条　旅游行业协会等组织应当加强行业自律的制度体系建设，建立旅游行业质量标准、竞争秩序、服务规范等行业经营行为公约和自律制度。 -/
def norm_a99f6600d799_5 : Norm := ⟨"旅游行业协会等组织", "加强行业自律的制度体系建设，建立旅游行业质量标准、竞争秩序、服务规范等行业经营行为公约和自律制度", .require⟩
theorem cases_a99f6600d799_5 : Cases norm_a99f6600d799_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　旅游经营者应当服从行业管理和自律规定，积极支持和参与当地政府及有关部门为推进数字旅游体系建设、规范和优化旅游市场环境、促进和引领旅游业健康发展所推行的改革，使用旅游电子合同和电子行程单，为旅游者提供优质服务。 -/
def norm_a99f6600d799_8 : Norm := ⟨"旅游经营者", "服从行业管理和自律规定，积极支持和参与当地政府及有关部门为推进数字旅游体系建设、规范和优化旅游市场环境、促进和引领旅游业健康发展所推行的改革，使用旅游电子合同和电子行程单，为旅游者提供优质服务", .require⟩
theorem cases_a99f6600d799_8 : Cases norm_a99f6600d799_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　旅游团队购物经营者不得组织开展包厢式购物活动。 -/
def norm_a99f6600d799_14 : Norm := ⟨"旅游团队购物经营者", "组织开展包厢式购物活动", .forbid⟩
theorem cases_a99f6600d799_14 : Cases norm_a99f6600d799_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　旅游经营者应当考量残疾人、老年人、孕妇、儿童等多种主体的旅游需求，按照国家和地方标准，提供安全保障和优质服务。 -/
def norm_a99f6600d799_17 : Norm := ⟨"旅游经营者", "考量残疾人、老年人、孕妇、儿童等多种主体的旅游需求，按照国家和地方标准，提供安全保障和优质服务", .require⟩
theorem cases_a99f6600d799_17 : Cases norm_a99f6600d799_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旅游主管部门应当配合发展改革等有关部门加强旅游市场信用管理，组织开展信息采集、归集、公开和共享以及信用承诺、信用评价、守信激励和失信惩戒、信用修复等工作，推动旅游诚信文化建设。 -/
def norm_a99f6600d799_18 : Norm := ⟨"旅游主管部门", "配合发展改革等有关部门加强旅游市场信用管理，组织开展信息采集、归集、公开和共享以及信用承诺、信用评价、守信激励和失信惩戒、信用修复等工作，推动旅游诚信文化建设", .require⟩
theorem cases_a99f6600d799_18 : Cases norm_a99f6600d799_18 .aligned .opposed := obligation _ _

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
-/
/- 原文节选　第十三条　任何单位和个人不得损坏、非法占用景区无障碍设施或者擅自改变其用途。 -/
def norm_50eba88030dc_13 : Norm := ⟨"任何单位和个人", "损坏、非法占用景区无障碍设施或者擅自改变其用途", .forbid⟩
theorem cases_50eba88030dc_13 : Cases norm_50eba88030dc_13 .opposed .aligned := prohibition _ _

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
-/
/- 原文节选　第十七条　专用停车场管理者应当制定并落实车辆停放管理制度。 -/
def norm_ccf69c6c2aaf_17 : Norm := ⟨"专用停车场管理者", "制定并落实车辆停放管理制度", .require⟩
theorem cases_ccf69c6c2aaf_17 : Cases norm_ccf69c6c2aaf_17 .aligned .opposed := obligation _ _

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
-/
/- 原文节选　第二十九条　景区景点管理机构应当加强景区、景点的公共卫生设施的规划和建设，建立卫生管理制度，宣传旅游环境卫生知识，做好垃圾、粪便和污水的无害化处理，保持景区、景点环境卫生。 -/
def norm_ee65727510aa_29 : Norm := ⟨"景区景点管理机构", "加强景区、景点的公共卫生设施的规划和建设，建立卫生管理制度，宣传旅游环境卫生知识，做好垃圾、粪便和污水的无害化处理，保持景区、景点环境卫生", .require⟩
theorem cases_ee65727510aa_29 : Cases norm_ee65727510aa_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　卫生健康主管部门应当根据老鼠、苍蝇、蚊子、蟑螂等病媒生物活动规律和预防控制工作的需要，采取综合防治措施，组织开展病媒生物预防控制工作。 -/
def norm_ee65727510aa_30 : Norm := ⟨"卫生健康主管部门", "根据老鼠、苍蝇、蚊子、蟑螂等病媒生物活动规律和预防控制工作的需要，采取综合防治措施，组织开展病媒生物预防控制工作", .require⟩
theorem cases_ee65727510aa_30 : Cases norm_ee65727510aa_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　卫生健康主管部门应当对在本辖区从事病媒生物预防控制服务单位进行监督管理。 -/
def norm_ee65727510aa_33 : Norm := ⟨"卫生健康主管部门", "对在本辖区从事病媒生物预防控制服务单位进行监督管理", .require⟩
theorem cases_ee65727510aa_33 : Cases norm_ee65727510aa_33 .aligned .opposed := obligation _ _

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
-/
/- 原文节选　第九条　城市管理部门应当会同有关部门制定符合国家、省相关规定的生活垃圾分类设施和收集容器设置规范，报本级人民政府批准后公布实施。 -/
def norm_c0c05191171b_9 : Norm := ⟨"城市管理部门", "会同有关部门制定符合国家、省相关规定的生活垃圾分类设施和收集容器设置规范，报本级人民政府批准后公布实施", .require⟩
theorem cases_c0c05191171b_9 : Cases norm_c0c05191171b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　产生生活垃圾的单位和个人应当将生活垃圾分类投放。 -/
def norm_c0c05191171b_10 : Norm := ⟨"产生生活垃圾的单位和个人", "将生活垃圾分类投放", .require⟩
theorem cases_c0c05191171b_10 : Cases norm_c0c05191171b_10 .aligned .opposed := obligation _ _

end LocalLaw.Duty
