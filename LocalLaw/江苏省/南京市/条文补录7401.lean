import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第六十七条（节选）　民生实事项目人大代表票决工作按照有关规定执行。
明列依据与办理记录核对
-/
def check_7790d977aa8b_67 : Rule :=
  ⟨"民生实事项目人大代表票决工作", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_7790d977aa8b_67 (e : Evidence) :
    review check_7790d977aa8b_67 e = .matched ↔ confirmed check_7790d977aa8b_67 e :=
  matched_iff check_7790d977aa8b_67 e
example : tests check_7790d977aa8b_67 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第四十七条（节选）　养老服务组织按照相关规定享受税收优惠。
明列依据与办理记录核对
-/
def check_bec7f38206cb_47 : Rule :=
  ⟨"养老服务组织", .record, .rule, "按照相关规定", "享受税收优惠"⟩
theorem rule_bec7f38206cb_47 (e : Evidence) :
    review check_bec7f38206cb_47 e = .matched ↔ confirmed check_bec7f38206cb_47 e :=
  matched_iff check_bec7f38206cb_47 e
example : tests check_bec7f38206cb_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十八条（节选）　地方性法规草案一般由市人民政府、专门委员会、常务委员会工作机构按照各自职责组织起草。
明列依据与办理记录核对
-/
def check_6e31a4b6b7a9_18 : Rule :=
  ⟨"地方性法规草案一般由市人民政府、专门委员会、常务委员会工作机构", .record, .division, "按照各自职责", "组织起草"⟩
theorem rule_6e31a4b6b7a9_18 (e : Evidence) :
    review check_6e31a4b6b7a9_18 e = .matched ↔ confirmed check_6e31a4b6b7a9_18 e :=
  matched_iff check_6e31a4b6b7a9_18 e
example : tests check_6e31a4b6b7a9_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十条（节选）　建立健全国土空间生态保护修复长效机制，依据生态保护和修复专项规划，对自然资源开发利用不合理的农业、生态、城镇空间统筹开展山水林田湖草一体化保护修复，
明列依据与办理记录核对
-/
def check_569a40208a01_30 : Rule :=
  ⟨"建立健全国土空间生态保护修复长效机制，", .record, .plan, "依据生态保护和修复专项规划", "对自然资源开发利用不合理的农业、生态、城镇空间统筹开展山水林田湖草一体化保护修复"⟩
theorem rule_569a40208a01_30 (e : Evidence) :
    review check_569a40208a01_30 e = .matched ↔ confirmed check_569a40208a01_30 e :=
  matched_iff check_569a40208a01_30 e
example : tests check_569a40208a01_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第十三条（节选）　更名的程序按照地名命名程序办理。
明列依据与办理记录核对
-/
def check_607306b04582_13 : Rule :=
  ⟨"更名的程序", .record, .process, "按照地名命名程序", "办理"⟩
theorem rule_607306b04582_13 (e : Evidence) :
    review check_607306b04582_13 e = .matched ↔ confirmed check_607306b04582_13 e :=
  matched_iff check_607306b04582_13 e
example : tests check_607306b04582_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第十四条（节选）　按照国家、省有关规定推进数据确权授权使用和市场化流通交易，
明列依据与办理记录核对
-/
def check_b209d5eb9e30_14 : Rule :=
  ⟨"", .record, .rule, "按照国家、省有关规定", "推进数据确权授权使用和市场化流通交易"⟩
theorem rule_b209d5eb9e30_14 (e : Evidence) :
    review check_b209d5eb9e30_14 e = .matched ↔ confirmed check_b209d5eb9e30_14 e :=
  matched_iff check_b209d5eb9e30_14 e
example : tests check_b209d5eb9e30_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第四条（节选）　镇人民政府、街道办事处按照所在地区人民政府的要求，做好大气污染防治相关工作。
明列依据与办理记录核对
-/
def check_7be9f2a3a457_4 : Rule :=
  ⟨"镇人民政府、街道办事处", .record, .requirement, "按照所在地区人民政府的要求", "做好大气污染防治相关工作"⟩
theorem rule_7be9f2a3a457_4 (e : Evidence) :
    review check_7be9f2a3a457_4 e = .matched ↔ confirmed check_7be9f2a3a457_4 e :=
  matched_iff check_7be9f2a3a457_4 e
example : tests check_7be9f2a3a457_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第五十五条（节选）　相关行政主管部门应当根据社会信用管理相关法律、法规规定，加强对市场主体全生命周期的信用监管，
明列依据与办理记录核对
-/
def check_76c6519fcf02_55 : Rule :=
  ⟨"相关行政主管部门", .duty, .rule, "根据社会信用管理相关法律、法规规定", "加强对市场主体全生命周期的信用监管"⟩
theorem rule_76c6519fcf02_55 (e : Evidence) :
    review check_76c6519fcf02_55 e = .matched ↔ confirmed check_76c6519fcf02_55 e :=
  matched_iff check_76c6519fcf02_55 e
example : tests check_76c6519fcf02_55 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十九条（节选）　对企业在女职工产假期间为其缴纳的社会保险费用，按照规定给予企业补贴。
明列依据与办理记录核对
-/
def check_b4f23f7b5c93_39 : Rule :=
  ⟨"对企业在女职工产假期间为其缴纳的社会保险费用，", .record, .rule, "按照规定", "给予企业补贴"⟩
theorem rule_b4f23f7b5c93_39 (e : Evidence) :
    review check_b4f23f7b5c93_39 e = .matched ↔ confirmed check_b4f23f7b5c93_39 e :=
  matched_iff check_b4f23f7b5c93_39 e
example : tests check_b4f23f7b5c93_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十九条（节选）　新建国家机关办公建筑和大型公共建筑，建设单位应当结合实际，统一设计、安装可再生能源利用系统。
实际情况和需要核对
-/
def check_4ac63fd6c002_19 : Rule :=
  ⟨"新建国家机关办公建筑和大型公共建筑，建设单位", .duty, .circumstance, "结合实际", "统一设计、安装可再生能源利用系统"⟩
theorem rule_4ac63fd6c002_19 (e : Evidence) :
    review check_4ac63fd6c002_19 e = .matched ↔ confirmed check_4ac63fd6c002_19 e :=
  matched_iff check_4ac63fd6c002_19 e
example : tests check_4ac63fd6c002_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第三十条（节选）　既有民用建筑节能改造应当按照经济实用、技术可行的要求，采用遮阳、保温、通风的低成本改造方法和改造用能设备等节能效果显著的措施，
明列依据与办理记录核对
-/
def check_4ac63fd6c002_30 : Rule :=
  ⟨"既有民用建筑节能改造", .duty, .requirement, "按照经济实用、技术可行的要求", "采用遮阳、保温、通风的低成本改造方法和改造用能设备等节能效果显著的措施"⟩
theorem rule_4ac63fd6c002_30 (e : Evidence) :
    review check_4ac63fd6c002_30 e = .matched ↔ confirmed check_4ac63fd6c002_30 e :=
  matched_iff check_4ac63fd6c002_30 e
example : tests check_4ac63fd6c002_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第四十七条（节选）　社会力量依法设立的科学技术研究开发机构和科学技术服务机构，按照国家和省、市有关规定，在承担科学技术计划项目、享受人才政策、获取创新资源等方面与利用财政性资金设立的科学技术研究开发机构和科学技术服务机构享有同等权利。
明列依据与办理记录核对
-/
def check_3287e27298cb_47 : Rule :=
  ⟨"社会力量依法设立的科学技术研究开发机构和科学技术服务机构，", .record, .rule, "按照国家和省、市有关规定", "在承担科学技术计划项目、享受人才政策、获取创新资源等方面与利用财政性资金设立的科学技术研究开发机构和科学技术服务机构享有同等权利"⟩
theorem rule_3287e27298cb_47 (e : Evidence) :
    review check_3287e27298cb_47 e = .matched ↔ confirmed check_3287e27298cb_47 e :=
  matched_iff check_3287e27298cb_47 e
example : tests check_3287e27298cb_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十二条（节选）　按照绿色低碳循环发展经济体系建设要求，推动沿江节能环保产业发展，
明列依据与办理记录核对
-/
def check_44474dc3f795_42 : Rule :=
  ⟨"", .record, .requirement, "按照绿色低碳循环发展经济体系建设要求", "推动沿江节能环保产业发展"⟩
theorem rule_44474dc3f795_42 (e : Evidence) :
    review check_44474dc3f795_42 e = .matched ↔ confirmed check_44474dc3f795_42 e :=
  matched_iff check_44474dc3f795_42 e
example : tests check_44474dc3f795_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第九条（节选）　根据防洪堤保护管理的需要，在防洪堤所在的一定区域划定防洪堤管理范围和保护范围。
实际情况和需要核对
-/
def check_4a06e3ccb353_9 : Rule :=
  ⟨"", .record, .need, "根据防洪堤保护管理的需要", "在防洪堤所在的一定区域划定防洪堤管理范围和保护范围"⟩
theorem rule_4a06e3ccb353_9 (e : Evidence) :
    review check_4a06e3ccb353_9 e = .matched ↔ confirmed check_4a06e3ccb353_9 e :=
  matched_iff check_4a06e3ccb353_9 e
example : tests check_4a06e3ccb353_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第八条（节选）　发展和改革、城乡建设、科技、教育、财政、人力资源和社会保障、国土资源、规划、城市管理、住房保障和房产、绿化园林、农业、商务、旅游、卫生和计划生育、体育、民族宗教事务、档案等部门按照各自职责，做好非物质文化遗产保护的相关工作。
明列依据与办理记录核对
-/
def check_d17ffa001aa2_8 : Rule :=
  ⟨"发展和改革、城乡建设、科技、教育、财政、人力资源和社会保障、国土资源、规划、城市管理、住房保障和房产、绿化园林、农业、商务、旅游、卫生和计划生育、体育、民族宗教事务、档案等部门", .record, .division, "按照各自职责", "做好非物质文化遗产保护的相关工作"⟩
theorem rule_d17ffa001aa2_8 (e : Evidence) :
    review check_d17ffa001aa2_8 e = .matched ↔ confirmed check_d17ffa001aa2_8 e :=
  matched_iff check_d17ffa001aa2_8 e
example : tests check_d17ffa001aa2_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
