import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十三条（节选）　相关区人民政府应当引导建立乡村旅游专业合作组织，促进乡村旅游集约经营。
并列两项任务
-/
def check_5945dc7423fb_33 : Rule := ⟨"相关区人民政府", "引导建立乡村旅游专业合作组织", "促进乡村旅游集约经营", []⟩
theorem rule_5945dc7423fb_33 (x : Record) :
    review check_5945dc7423fb_33 x = .missing ↔ gap check_5945dc7423fb_33 x :=
  missing_iff check_5945dc7423fb_33 x
example : tests check_5945dc7423fb_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十四条（节选）　网络相关行业组织应当积极参与未成年人网络保护工作，制定未成年人网络保护的行业自律规范和团体标准，引导行业组织成员加强对未成年人的网络保护。
并列三项任务
-/
def check_e3984df81cb9_54 : Rule := ⟨"网络相关行业组织", "积极参与未成年人网络保护工作", "制定未成年人网络保护的行业自律规范和团体标准", ["引导行业组织成员加强对未成年人的网络保护"]⟩
theorem rule_e3984df81cb9_54 (x : Record) :
    review check_e3984df81cb9_54 x = .missing ↔ gap check_e3984df81cb9_54 x :=
  missing_iff check_e3984df81cb9_54 x
example : tests check_e3984df81cb9_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四条（节选）　机关、团体、企业事业单位和其他组织应当加强本单位档案工作，履行档案工作主体责任，提供必要条件，保障档案工作依法开展。
并列四项任务
-/
def check_a01d2347a516_4 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "加强本单位档案工作", "履行档案工作主体责任", ["提供必要条件", "保障档案工作依法开展"]⟩
theorem rule_a01d2347a516_4 (x : Record) :
    review check_a01d2347a516_4 x = .missing ↔ gap check_a01d2347a516_4 x :=
  missing_iff check_a01d2347a516_4 x
example : tests check_a01d2347a516_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十七条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案安全工作机制，制定安全风险管控措施和应急预案，开展风险排查和应急演练，提高档案安全应急处置能力。
并列四项任务
-/
def check_a01d2347a516_27 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "建立健全档案安全工作机制", "制定安全风险管控措施和应急预案", ["开展风险排查和应急演练", "提高档案安全应急处置能力"]⟩
theorem rule_a01d2347a516_27 (x : Record) :
    review check_a01d2347a516_27 x = .missing ↔ gap check_a01d2347a516_27 x :=
  missing_iff check_a01d2347a516_27 x
example : tests check_a01d2347a516_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第五条（节选）　市和区、县人民政府应当建立民办教育工作联席会议制度，组织有关部门研究、解决民办教育发展中的重大问题。
并列两项任务
-/
def check_34d0618c519f_5 : Rule := ⟨"市和区、县人民政府", "建立民办教育工作联席会议制度", "组织有关部门研究、解决民办教育发展中的重大问题", []⟩
theorem rule_34d0618c519f_5 (x : Record) :
    review check_34d0618c519f_5 x = .missing ↔ gap check_34d0618c519f_5 x :=
  missing_iff check_34d0618c519f_5 x
example : tests check_34d0618c519f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第二十二条（节选）　市和区人民政府及其有关部门应当统筹谋划应用场景建设和开放，加大跨部门跨区域协同研究发布重大场景力度，推动在智能制造、智慧物流、数字赋能、生物医药等领域为民营经济组织开放更多应用场景。
并列三项任务
-/
def check_faf73ea8e947_22 : Rule := ⟨"市和区人民政府及其有关部门", "统筹谋划应用场景建设和开放", "加大跨部门跨区域协同研究发布重大场景力度", ["推动在智能制造、智慧物流、数字赋能、生物医药等领域为民营经济组织开放更多应用场景"]⟩
theorem rule_faf73ea8e947_22 (x : Record) :
    review check_faf73ea8e947_22 x = .missing ↔ gap check_faf73ea8e947_22 x :=
  missing_iff check_faf73ea8e947_22 x
example : tests check_faf73ea8e947_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第二十四条（节选）　发展改革、商务、市场监管等部门应当加强与国家派驻天津的税务、海关、金融监管、外汇管理等部门在服务和监管方面的协作，维护民营经济组织及其经营者海外合法权益，支持民营经济组织提高国际竞争力。
并列三项任务
-/
def check_faf73ea8e947_24 : Rule := ⟨"发展改革、商务、市场监管等部门", "加强与国家派驻天津的税务、海关、金融监管、外汇管理等部门在服务和监管方面的协作", "维护民营经济组织及其经营者海外合法权益", ["支持民营经济组织提高国际竞争力"]⟩
theorem rule_faf73ea8e947_24 (x : Record) :
    review check_faf73ea8e947_24 x = .missing ↔ gap check_faf73ea8e947_24 x :=
  missing_iff check_faf73ea8e947_24 x
example : tests check_faf73ea8e947_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第二十七条（节选）　市和区人民政府及其有关部门应当加强与人民银行分支机构、国家金融监督管理部门派驻天津机构的协作，推动落实对金融机构向小型微型民营经济组织提供金融服务实施差异化政策的要求，督促引导金融机构合理提高民营经济组织不良贷款容忍度、增加民营经济组织融资规模和比重、建立健全民营经济组织贷款尽职免责机制和容错纠错机制。
并列三项任务
-/
def check_faf73ea8e947_27 : Rule := ⟨"市和区人民政府及其有关部门", "加强与人民银行分支机构、国家金融监督管理部门派驻天津机构的协作", "推动落实对金融机构向小型微型民营经济组织提供金融服务实施差异化政策的要求", ["督促引导金融机构合理提高民营经济组织不良贷款容忍度、增加民营经济组织融资规模和比重、建立健全民营经济组织贷款尽职免责机制和容错纠错机制"]⟩
theorem rule_faf73ea8e947_27 (x : Record) :
    review check_faf73ea8e947_27 x = .missing ↔ gap check_faf73ea8e947_27 x :=
  missing_iff check_faf73ea8e947_27 x
example : tests check_faf73ea8e947_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十二条（节选）　市和区人民政府应当统筹使用民营经济发展专项资金和各类产业发展、科技创新等政策资金，支持民营经济组织创新发展和优化升级。
并列两项任务
-/
def check_faf73ea8e947_42 : Rule := ⟨"市和区人民政府", "统筹使用民营经济发展专项资金和各类产业发展、科技创新等政策资金", "支持民营经济组织创新发展和优化升级", []⟩
theorem rule_faf73ea8e947_42 (x : Record) :
    review check_faf73ea8e947_42 x = .missing ↔ gap check_faf73ea8e947_42 x :=
  missing_iff check_faf73ea8e947_42 x
example : tests check_faf73ea8e947_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十三条（节选）　司法行政部门应当建立健全涉企行政执法诉求沟通机制，组织开展行政执法检查，加强对行政执法活动的监督，及时纠正不当行政执法行为，保护民营经济组织的合法权益。
并列五项任务
-/
def check_faf73ea8e947_73 : Rule := ⟨"司法行政部门", "建立健全涉企行政执法诉求沟通机制", "组织开展行政执法检查", ["加强对行政执法活动的监督", "及时纠正不当行政执法行为", "保护民营经济组织的合法权益"]⟩
theorem rule_faf73ea8e947_73 (x : Record) :
    review check_faf73ea8e947_73 x = .missing ↔ gap check_faf73ea8e947_73 x :=
  missing_iff check_faf73ea8e947_73 x
example : tests check_faf73ea8e947_73 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第六条（节选）　市和区、县人民政府应当鼓励开展气象灾害防御的科学技术研究，支持气象灾害防御先进技术的推广和应用，加强国内外合作与交流，提高气象灾害防御的科技水平。
并列四项任务
-/
def check_33053375771f_6 : Rule := ⟨"市和区、县人民政府", "鼓励开展气象灾害防御的科学技术研究", "支持气象灾害防御先进技术的推广和应用", ["加强国内外合作与交流", "提高气象灾害防御的科技水平"]⟩
theorem rule_33053375771f_6 (x : Record) :
    review check_33053375771f_6 x = .missing ↔ gap check_33053375771f_6 x :=
  missing_iff check_33053375771f_6 x
example : tests check_33053375771f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十条（节选）　市和区人民政府应当支持现有规模化养殖场建设配套的畜禽粪便污水无害化处理设施，实施雨污分流；
并列两项任务
-/
def check_6796228f520e_60 : Rule := ⟨"市和区人民政府", "支持现有规模化养殖场建设配套的畜禽粪便污水无害化处理设施", "实施雨污分流", []⟩
theorem rule_6796228f520e_60 (x : Record) :
    review check_6796228f520e_60 x = .missing ↔ gap check_6796228f520e_60 x :=
  missing_iff check_6796228f520e_60 x
example : tests check_6796228f520e_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十五条（节选）　监察机关、审判机关、检察机关、行政执法机关、司法行政部门应当建立典型案例公开发布和解读制度，组织开展以案释法和警示教育活动，发挥典型案例的引导、规范、预防和教育功能。
并列三项任务
-/
def check_aac27703cae1_15 : Rule := ⟨"监察机关、审判机关、检察机关、行政执法机关、司法行政部门", "建立典型案例公开发布和解读制度", "组织开展以案释法和警示教育活动", ["发挥典型案例的引导、规范、预防和教育功能"]⟩
theorem rule_aac27703cae1_15 (x : Record) :
    review check_aac27703cae1_15 x = .missing ↔ gap check_aac27703cae1_15 x :=
  missing_iff check_aac27703cae1_15 x
example : tests check_aac27703cae1_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第六条（节选）　市规划资源部门应当加强与北京市、河北省以及其他地区的自然资源部门的测绘工作交流合作，促进测绘事业区域协同发展，推动地图编制、应急保障、基础测绘、创新发展与市场监管等方面的合作，推进测绘地理信息资源共享利用。
并列四项任务
-/
def check_fdd73ddfb5d6_6 : Rule := ⟨"市规划资源部门", "加强与北京市、河北省以及其他地区的自然资源部门的测绘工作交流合作", "促进测绘事业区域协同发展", ["推动地图编制、应急保障、基础测绘、创新发展与市场监管等方面的合作", "推进测绘地理信息资源共享利用"]⟩
theorem rule_fdd73ddfb5d6_6 (x : Record) :
    review check_fdd73ddfb5d6_6 x = .missing ↔ gap check_fdd73ddfb5d6_6 x :=
  missing_iff check_fdd73ddfb5d6_6 x
example : tests check_fdd73ddfb5d6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第三十三条（节选）　行业组织应当加强行业自律管理，规范从业行为，提升服务质量，促进行业健康发展。
并列四项任务
-/
def check_cc42897975d9_33 : Rule := ⟨"行业组织", "加强行业自律管理", "规范从业行为", ["提升服务质量", "促进行业健康发展"]⟩
theorem rule_cc42897975d9_33 (x : Record) :
    review check_cc42897975d9_33 x = .missing ↔ gap check_cc42897975d9_33 x :=
  missing_iff check_cc42897975d9_33 x
example : tests check_cc42897975d9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第五十四条（节选）　城市管理部门、市公用事业管理部门应当建立健全燃气监督管理制度，督促燃气经营企业落实对燃气用户的安全服务责任，受理并及时处理有关燃气安全、燃气质量和服务质量的举报和投诉。
并列三项任务
-/
def check_df29656f29ec_54 : Rule := ⟨"城市管理部门、市公用事业管理部门", "建立健全燃气监督管理制度", "督促燃气经营企业落实对燃气用户的安全服务责任", ["受理并及时处理有关燃气安全、燃气质量和服务质量的举报和投诉"]⟩
theorem rule_df29656f29ec_54 (x : Record) :
    review check_df29656f29ec_54 x = .missing ↔ gap check_df29656f29ec_54 x :=
  missing_iff check_df29656f29ec_54 x
example : tests check_df29656f29ec_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第八条（节选）　教育、科学、文化、卫生、新闻、出版、广播电视等单位应当采取多种形式，开展爱国卫生宣传和科学卫生知识普及工作。
并列两项任务
-/
def check_cdf1fbc5e57d_8 : Rule := ⟨"教育、科学、文化、卫生、新闻、出版、广播电视等单位", "采取多种形式", "开展爱国卫生宣传和科学卫生知识普及工作", []⟩
theorem rule_cdf1fbc5e57d_8 (x : Record) :
    review check_cdf1fbc5e57d_8 x = .missing ↔ gap check_cdf1fbc5e57d_8 x :=
  missing_iff check_cdf1fbc5e57d_8 x
example : tests check_cdf1fbc5e57d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第九条（节选）　特种设备安全监督管理部门应当采取多种形式保障公众参与监督，及时处理涉及特种设备安全的举报。
并列两项任务
-/
def check_d171608ee244_9 : Rule := ⟨"特种设备安全监督管理部门", "采取多种形式保障公众参与监督", "及时处理涉及特种设备安全的举报", []⟩
theorem rule_d171608ee244_9 (x : Record) :
    review check_d171608ee244_9 x = .missing ↔ gap check_d171608ee244_9 x :=
  missing_iff check_d171608ee244_9 x
example : tests check_d171608ee244_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第八条（节选）　各级人民政府、有关部门、有关单位应当采取有效措施，加强生活垃圾源头减量、全程分类管理、资源化利用、无害化处理的宣传教育，提高单位和个人的生活垃圾分类意识，普及生活垃圾分类知识，推动形成全社会共同参与的良好氛围。
并列五项任务
-/
def check_97e8557f0368_8 : Rule := ⟨"各级人民政府、有关部门、有关单位", "采取有效措施", "加强生活垃圾源头减量、全程分类管理、资源化利用、无害化处理的宣传教育", ["提高单位和个人的生活垃圾分类意识", "普及生活垃圾分类知识", "推动形成全社会共同参与的良好氛围"]⟩
theorem rule_97e8557f0368_8 (x : Record) :
    review check_97e8557f0368_8 x = .missing ↔ gap check_97e8557f0368_8 x :=
  missing_iff check_97e8557f0368_8 x
example : tests check_97e8557f0368_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十一条（节选）　司法行政机关应当推动法律援助机构、基层法律服务所、律师事务所、公证机构、仲裁机构等参与化解矛盾纠纷，健全律师参与化解矛盾纠纷的工作制度。
并列两项任务
-/
def check_2aa8d306f41a_31 : Rule := ⟨"司法行政机关", "推动法律援助机构、基层法律服务所、律师事务所、公证机构、仲裁机构等参与化解矛盾纠纷", "健全律师参与化解矛盾纠纷的工作制度", []⟩
theorem rule_2aa8d306f41a_31 (x : Record) :
    review check_2aa8d306f41a_31 x = .missing ↔ gap check_2aa8d306f41a_31 x :=
  missing_iff check_2aa8d306f41a_31 x
example : tests check_2aa8d306f41a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十九条（节选）　行政机关应当加强行政裁决工作，完善行政裁决工作机制，提升行政裁决能力。
并列三项任务
-/
def check_2aa8d306f41a_39 : Rule := ⟨"行政机关", "加强行政裁决工作", "完善行政裁决工作机制", ["提升行政裁决能力"]⟩
theorem rule_2aa8d306f41a_39 (x : Record) :
    review check_2aa8d306f41a_39 x = .missing ↔ gap check_2aa8d306f41a_39 x :=
  missing_iff check_2aa8d306f41a_39 x
example : tests check_2aa8d306f41a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十七条（节选）　人民调解委员会等调解组织应当健全调解员聘用、培训、考评、奖惩等管理制度，完善退出机制，加强对调解员的日常管理。
并列三项任务
-/
def check_2aa8d306f41a_47 : Rule := ⟨"人民调解委员会等调解组织", "健全调解员聘用、培训、考评、奖惩等管理制度", "完善退出机制", ["加强对调解员的日常管理"]⟩
theorem rule_2aa8d306f41a_47 (x : Record) :
    review check_2aa8d306f41a_47 x = .missing ↔ gap check_2aa8d306f41a_47 x :=
  missing_iff check_2aa8d306f41a_47 x
example : tests check_2aa8d306f41a_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第十八条（节选）　规划和自然资源、农业农村部门应当鼓励、引导企业、科研机构、高等学校等申请植物新品种权，促进现代高效农业发展。
并列两项任务
-/
def check_9845eba9a994_18 : Rule := ⟨"规划和自然资源、农业农村部门", "鼓励、引导企业、科研机构、高等学校等申请植物新品种权", "促进现代高效农业发展", []⟩
theorem rule_9845eba9a994_18 (x : Record) :
    review check_9845eba9a994_18 x = .missing ↔ gap check_9845eba9a994_18 x :=
  missing_iff check_9845eba9a994_18 x
example : tests check_9845eba9a994_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第四十二条（节选）　网信、版权、公安、文化和旅游等部门应当加强对网络环境的监督，依法查处网络文学、音乐、影视、动漫、游戏、计算机软件等领域的著作权侵权行为。
并列两项任务
-/
def check_9845eba9a994_42 : Rule := ⟨"网信、版权、公安、文化和旅游等部门", "加强对网络环境的监督", "依法查处网络文学、音乐、影视、动漫、游戏、计算机软件等领域的著作权侵权行为", []⟩
theorem rule_9845eba9a994_42 (x : Record) :
    review check_9845eba9a994_42 x = .missing ↔ gap check_9845eba9a994_42 x :=
  missing_iff check_9845eba9a994_42 x
example : tests check_9845eba9a994_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第二十三条（节选）　市和区人民政府应当采取措施加强燃气基础设施规划、建设和管理，完善输送网络，加强燃气供应协调；
并列三项任务
-/
def check_c4127df071bb_23 : Rule := ⟨"市和区人民政府", "采取措施加强燃气基础设施规划、建设和管理", "完善输送网络", ["加强燃气供应协调"]⟩
theorem rule_c4127df071bb_23 (x : Record) :
    review check_c4127df071bb_23 x = .missing ↔ gap check_c4127df071bb_23 x :=
  missing_iff check_c4127df071bb_23 x
example : tests check_c4127df071bb_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第二十六条（节选）　电网企业应当加强电网建设，发展和应用智能电网、储能等技术，提高吸纳可再生能源电力的能力，支持太阳能、风能等新能源发电站和余热、余压发电站与电网并网。
并列四项任务
-/
def check_c4127df071bb_26 : Rule := ⟨"电网企业", "加强电网建设", "发展和应用智能电网、储能等技术", ["提高吸纳可再生能源电力的能力", "支持太阳能、风能等新能源发电站和余热、余压发电站与电网并网"]⟩
theorem rule_c4127df071bb_26 (x : Record) :
    review check_c4127df071bb_26 x = .missing ↔ gap check_c4127df071bb_26 x :=
  missing_iff check_c4127df071bb_26 x
example : tests check_c4127df071bb_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第二十八条（节选）　市和区人民政府应当实行有利于实现碳达峰、碳中和目标的产业政策，采取措施优化产业结构，推动冶金、化工等传统产业的高端化智能化绿色化升级。
并列三项任务
-/
def check_c4127df071bb_28 : Rule := ⟨"市和区人民政府", "实行有利于实现碳达峰、碳中和目标的产业政策", "采取措施优化产业结构", ["推动冶金、化工等传统产业的高端化智能化绿色化升级"]⟩
theorem rule_c4127df071bb_28 (x : Record) :
    review check_c4127df071bb_28 x = .missing ↔ gap check_c4127df071bb_28 x :=
  missing_iff check_c4127df071bb_28 x
example : tests check_c4127df071bb_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第十七条（节选）　利用财政资金设立的科学技术研究开发机构、高等学校应当完善科技成果转化管理制度，优化科技成果转化流程，加强科技成果转化工作的专业化建设。
并列三项任务
-/
def check_31d3ab42cd18_17 : Rule := ⟨"利用财政资金设立的科学技术研究开发机构、高等学校", "完善科技成果转化管理制度", "优化科技成果转化流程", ["加强科技成果转化工作的专业化建设"]⟩
theorem rule_31d3ab42cd18_17 (x : Record) :
    review check_31d3ab42cd18_17 x = .missing ↔ gap check_31d3ab42cd18_17 x :=
  missing_iff check_31d3ab42cd18_17 x
example : tests check_31d3ab42cd18_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十条（节选）　行业协会、商会等组织应当采取措施，引导企业开展科学研究和技术创新以及科学技术成果转化，促进科学技术进步。
并列三项任务
-/
def check_31d3ab42cd18_30 : Rule := ⟨"行业协会、商会等组织", "采取措施", "引导企业开展科学研究和技术创新以及科学技术成果转化", ["促进科学技术进步"]⟩
theorem rule_31d3ab42cd18_30 (x : Record) :
    review check_31d3ab42cd18_30 x = .missing ↔ gap check_31d3ab42cd18_30 x :=
  missing_iff check_31d3ab42cd18_30 x
example : tests check_31d3ab42cd18_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第四十六条（节选）　各级人民政府、企业事业单位和社会组织应当采取措施，完善体现知识、技术等创新要素价值的收益分配机制，优化收入结构，建立工资稳定增长机制，提高科学技术人员的工资水平；
并列五项任务
-/
def check_31d3ab42cd18_46 : Rule := ⟨"各级人民政府、企业事业单位和社会组织", "采取措施", "完善体现知识、技术等创新要素价值的收益分配机制", ["优化收入结构", "建立工资稳定增长机制", "提高科学技术人员的工资水平"]⟩
theorem rule_31d3ab42cd18_46 (x : Record) :
    review check_31d3ab42cd18_46 x = .missing ↔ gap check_31d3ab42cd18_46 x :=
  missing_iff check_31d3ab42cd18_46 x
example : tests check_31d3ab42cd18_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十一条（节选）　所有单位应当建立健全安全管理制度，定期开展危险源辨识评估，制定安全防范措施；
并列三项任务
-/
def check_17aebc376d83_21 : Rule := ⟨"所有单位", "建立健全安全管理制度", "定期开展危险源辨识评估", ["制定安全防范措施"]⟩
theorem rule_17aebc376d83_21 (x : Record) :
    review check_17aebc376d83_21 x = .missing ↔ gap check_17aebc376d83_21 x :=
  missing_iff check_17aebc376d83_21 x
example : tests check_17aebc376d83_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十九条（节选）　卫生健康部门应当采取措施加强心理健康服务体系和人才队伍建设，提升突发事件心理援助服务能力。
并列两项任务
-/
def check_17aebc376d83_59 : Rule := ⟨"卫生健康部门", "采取措施加强心理健康服务体系和人才队伍建设", "提升突发事件心理援助服务能力", []⟩
theorem rule_17aebc376d83_59 (x : Record) :
    review check_17aebc376d83_59 x = .missing ↔ gap check_17aebc376d83_59 x :=
  missing_iff check_17aebc376d83_59 x
example : tests check_17aebc376d83_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十一条（节选）　市和区人民政府、卫生健康主管部门应当加强对参加突发公共卫生事件应急工作人员的安全保障，采取有效防护措施，提供专业技术指导。
并列三项任务
-/
def check_65f63c8970f6_21 : Rule := ⟨"市和区人民政府、卫生健康主管部门", "加强对参加突发公共卫生事件应急工作人员的安全保障", "采取有效防护措施", ["提供专业技术指导"]⟩
theorem rule_65f63c8970f6_21 (x : Record) :
    review check_65f63c8970f6_21 x = .missing ↔ gap check_65f63c8970f6_21 x :=
  missing_iff check_65f63c8970f6_21 x
example : tests check_65f63c8970f6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第十七条（节选）　市和相关区人民政府应当采取综合措施提升本行政区域耕地质量，保护耕地地力。
并列两项任务
-/
def check_23a30bbbffe6_17 : Rule := ⟨"市和相关区人民政府", "采取综合措施提升本行政区域耕地质量", "保护耕地地力", []⟩
theorem rule_23a30bbbffe6_17 (x : Record) :
    review check_23a30bbbffe6_17 x = .missing ↔ gap check_23a30bbbffe6_17 x :=
  missing_iff check_23a30bbbffe6_17 x
example : tests check_23a30bbbffe6_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第七条（节选）　工会、共青团、妇联等社会团体应当发挥各自优势，配合有关部门组织开展相关红色资源保护与传承工作。
并列两项任务
-/
def check_73ae437a02ae_7 : Rule := ⟨"工会、共青团、妇联等社会团体", "发挥各自优势", "配合有关部门组织开展相关红色资源保护与传承工作", []⟩
theorem rule_73ae437a02ae_7 (x : Record) :
    review check_73ae437a02ae_7 x = .missing ↔ gap check_73ae437a02ae_7 x :=
  missing_iff check_73ae437a02ae_7 x
example : tests check_73ae437a02ae_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第十八条（节选）　市和区人民政府应当支持网络安全技术的研发和应用，支持工业互联网安全、人工智能安全、车联网安全、商用密码等领域技术创新，支持高等学校、科研院所、企业联合开展关键技术攻关，推进新技术应用网络安全共性基础平台建设，推广安全可信的网络产品和服务。
并列五项任务
-/
def check_b60a6dd5fd31_18 : Rule := ⟨"市和区人民政府", "支持网络安全技术的研发和应用", "支持工业互联网安全、人工智能安全、车联网安全、商用密码等领域技术创新", ["支持高等学校、科研院所、企业联合开展关键技术攻关", "推进新技术应用网络安全共性基础平台建设", "推广安全可信的网络产品和服务"]⟩
theorem rule_b60a6dd5fd31_18 (x : Record) :
    review check_b60a6dd5fd31_18 x = .missing ↔ gap check_b60a6dd5fd31_18 x :=
  missing_iff check_b60a6dd5fd31_18 x
example : tests check_b60a6dd5fd31_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十三条（节选）　市和区人民政府及其有关部门应当鼓励支持相关企业、科研院所、高等学校加强对集成电路、人工智能、基础软件、新一代通信技术等关键核心技术攻关，加强量子信息、脑机接口、数字孪生、低空安全等前沿信息技术布局。
并列两项任务
-/
def check_b60a6dd5fd31_33 : Rule := ⟨"市和区人民政府及其有关部门", "鼓励支持相关企业、科研院所、高等学校加强对集成电路、人工智能、基础软件、新一代通信技术等关键核心技术攻关", "加强量子信息、脑机接口、数字孪生、低空安全等前沿信息技术布局", []⟩
theorem rule_b60a6dd5fd31_33 (x : Record) :
    review check_b60a6dd5fd31_33 x = .missing ↔ gap check_b60a6dd5fd31_33 x :=
  missing_iff check_b60a6dd5fd31_33 x
example : tests check_b60a6dd5fd31_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十四条（节选）　市和区人民政府及其有关部门应当采取措施加快场景培育和开放，支持建设综合性重大场景、行业领域集成式场景、高价值小切口场景，鼓励和支持信息化领域新技术、新产品、新业态利用场景资源进行产业化应用，推动信息技术创新和成果转化。
并列四项任务
-/
def check_b60a6dd5fd31_34 : Rule := ⟨"市和区人民政府及其有关部门", "采取措施加快场景培育和开放", "支持建设综合性重大场景、行业领域集成式场景、高价值小切口场景", ["鼓励和支持信息化领域新技术、新产品、新业态利用场景资源进行产业化应用", "推动信息技术创新和成果转化"]⟩
theorem rule_b60a6dd5fd31_34 (x : Record) :
    review check_b60a6dd5fd31_34 x = .missing ↔ gap check_b60a6dd5fd31_34 x :=
  missing_iff check_b60a6dd5fd31_34 x
example : tests check_b60a6dd5fd31_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十五条（节选）　市和区人民政府及其有关部门应当制定完善促进信息产业发展的政策，统筹规划信息产业布局，鼓励企业在信息技术和产品研发、应用示范、成果转化和产业化发展方面发挥主体作用，推动新一代信息技术创新应用产业集群建设，促进电子信息产品制造、软件开发和信息技术服务等信息产业高质量发展。
并列五项任务
-/
def check_b60a6dd5fd31_35 : Rule := ⟨"市和区人民政府及其有关部门", "制定完善促进信息产业发展的政策", "统筹规划信息产业布局", ["鼓励企业在信息技术和产品研发、应用示范、成果转化和产业化发展方面发挥主体作用", "推动新一代信息技术创新应用产业集群建设", "促进电子信息产品制造、软件开发和信息技术服务等信息产业高质量发展"]⟩
theorem rule_b60a6dd5fd31_35 (x : Record) :
    review check_b60a6dd5fd31_35 x = .missing ↔ gap check_b60a6dd5fd31_35 x :=
  missing_iff check_b60a6dd5fd31_35 x
example : tests check_b60a6dd5fd31_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十七条（节选）　市和区人民政府及其有关部门应当加快农业农村信息基础设施建设，推广信息技术在农业农村生产经营、公共服务、生态保护、乡村治理等方面的应用，发展智慧农业，推进数字乡村建设。
并列四项任务
-/
def check_b60a6dd5fd31_37 : Rule := ⟨"市和区人民政府及其有关部门", "加快农业农村信息基础设施建设", "推广信息技术在农业农村生产经营、公共服务、生态保护、乡村治理等方面的应用", ["发展智慧农业", "推进数字乡村建设"]⟩
theorem rule_b60a6dd5fd31_37 (x : Record) :
    review check_b60a6dd5fd31_37 x = .missing ↔ gap check_b60a6dd5fd31_37 x :=
  missing_iff check_b60a6dd5fd31_37 x
example : tests check_b60a6dd5fd31_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第四十三条（节选）　市和区人民政府应当加大投入，统筹使用各类产业发展、科技创新等政策资金，支持网络安全和信息化相关产业和重点项目，支持网络安全和信息化技术的研究开发和应用。
并列四项任务
-/
def check_b60a6dd5fd31_43 : Rule := ⟨"市和区人民政府", "加大投入", "统筹使用各类产业发展、科技创新等政策资金", ["支持网络安全和信息化相关产业和重点项目", "支持网络安全和信息化技术的研究开发和应用"]⟩
theorem rule_b60a6dd5fd31_43 (x : Record) :
    review check_b60a6dd5fd31_43 x = .missing ↔ gap check_b60a6dd5fd31_43 x :=
  missing_iff check_b60a6dd5fd31_43 x
example : tests check_b60a6dd5fd31_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第四十五条（节选）　市和区人民政府及其有关部门应当加强网络安全和信息化相关知识产权保护，支持企业创新发展和产业转型升级。
并列两项任务
-/
def check_b60a6dd5fd31_45 : Rule := ⟨"市和区人民政府及其有关部门", "加强网络安全和信息化相关知识产权保护", "支持企业创新发展和产业转型升级", []⟩
theorem rule_b60a6dd5fd31_45 (x : Record) :
    review check_b60a6dd5fd31_45 x = .missing ↔ gap check_b60a6dd5fd31_45 x :=
  missing_iff check_b60a6dd5fd31_45 x
example : tests check_b60a6dd5fd31_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第四十七条（节选）　人力资源和社会保障部门、网信部门应当支持用人单位根据网络安全和信息化发展需要，引进实用型和创新型人才。
并列两项任务
-/
def check_b60a6dd5fd31_47 : Rule := ⟨"人力资源和社会保障部门、网信部门", "支持用人单位根据网络安全和信息化发展需要", "引进实用型和创新型人才", []⟩
theorem rule_b60a6dd5fd31_47 (x : Record) :
    review check_b60a6dd5fd31_47 x = .missing ↔ gap check_b60a6dd5fd31_47 x :=
  missing_iff check_b60a6dd5fd31_47 x
example : tests check_b60a6dd5fd31_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第十六条（节选）　人力资源和社会保障部门应当组织开展职业技能培训，支持职业学校、技工院校、公共实训中心以及企业公共实训基地等面向社会开放培训资源。
并列两项任务
-/
def check_d81165adba48_16 : Rule := ⟨"人力资源和社会保障部门", "组织开展职业技能培训", "支持职业学校、技工院校、公共实训中心以及企业公共实训基地等面向社会开放培训资源", []⟩
theorem rule_d81165adba48_16 (x : Record) :
    review check_d81165adba48_16 x = .missing ↔ gap check_d81165adba48_16 x :=
  missing_iff check_d81165adba48_16 x
example : tests check_d81165adba48_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第二十条（节选）　国有资产监督管理机构应当指导、支持所监管企业依法参与和举办职业教育，促进职业教育产教融合。
并列两项任务
-/
def check_d81165adba48_20 : Rule := ⟨"国有资产监督管理机构", "指导、支持所监管企业依法参与和举办职业教育", "促进职业教育产教融合", []⟩
theorem rule_d81165adba48_20 (x : Record) :
    review check_d81165adba48_20 x = .missing ↔ gap check_d81165adba48_20 x :=
  missing_iff check_d81165adba48_20 x
example : tests check_d81165adba48_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二十七条（节选）　以水为原料生产饮料、纯净水等产品的企业应当采取节水措施，提高水的利用率。
并列两项任务
-/
def check_4d01c3ceb63c_27 : Rule := ⟨"以水为原料生产饮料、纯净水等产品的企业", "采取节水措施", "提高水的利用率", []⟩
theorem rule_4d01c3ceb63c_27 (x : Record) :
    review check_4d01c3ceb63c_27 x = .missing ↔ gap check_4d01c3ceb63c_27 x :=
  missing_iff check_4d01c3ceb63c_27 x
example : tests check_4d01c3ceb63c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第六条（节选）　政府有关部门、轨道交通运营单位以及相关社会组织应当开展轨道交通运营安全教育，宣传文明出行、安全乘车理念和突发事件应对知识，提高公众安全意识。
并列三项任务
-/
def check_c1d7edb43805_6 : Rule := ⟨"政府有关部门、轨道交通运营单位以及相关社会组织", "开展轨道交通运营安全教育", "宣传文明出行、安全乘车理念和突发事件应对知识", ["提高公众安全意识"]⟩
theorem rule_c1d7edb43805_6 (x : Record) :
    review check_c1d7edb43805_6 x = .missing ↔ gap check_c1d7edb43805_6 x :=
  missing_iff check_c1d7edb43805_6 x
example : tests check_c1d7edb43805_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第十八条（节选）　专业运输单位和车辆较多的非专业运输单位应当配备交通安全专职人员，加强车辆运输安全管理、营运场所秩序管理。
并列两项任务
-/
def check_a97898b6f428_18 : Rule := ⟨"专业运输单位和车辆较多的非专业运输单位", "配备交通安全专职人员", "加强车辆运输安全管理、营运场所秩序管理", []⟩
theorem rule_a97898b6f428_18 (x : Record) :
    review check_a97898b6f428_18 x = .missing ↔ gap check_a97898b6f428_18 x :=
  missing_iff check_a97898b6f428_18 x
example : tests check_a97898b6f428_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第五十二条（节选）　交通运输、公安等部门应当建立联合执法机制，依法查处道路运输非法营运等行为，维护道路运输市场秩序。
并列三项任务
-/
def check_b31ded5f9ff3_52 : Rule := ⟨"交通运输、公安等部门", "建立联合执法机制", "依法查处道路运输非法营运等行为", ["维护道路运输市场秩序"]⟩
theorem rule_b31ded5f9ff3_52 (x : Record) :
    review check_b31ded5f9ff3_52 x = .missing ↔ gap check_b31ded5f9ff3_52 x :=
  missing_iff check_b31ded5f9ff3_52 x
example : tests check_b31ded5f9ff3_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第六条（节选）　各级人民政府应当加强野生动物保护的宣传教育和科学知识普及工作，鼓励和支持基层群众性自治组织、社会组织、企业事业单位、志愿者开展野生动物保护法律法规、生态保护等知识的宣传活动；
并列两项任务
-/
def check_898ca07b41fa_6 : Rule := ⟨"各级人民政府", "加强野生动物保护的宣传教育和科学知识普及工作", "鼓励和支持基层群众性自治组织、社会组织、企业事业单位、志愿者开展野生动物保护法律法规、生态保护等知识的宣传活动", []⟩
theorem rule_898ca07b41fa_6 (x : Record) :
    review check_898ca07b41fa_6 x = .missing ↔ gap check_898ca07b41fa_6 x :=
  missing_iff check_898ca07b41fa_6 x
example : tests check_898ca07b41fa_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十六条（节选）　卫生健康主管部门和院前医疗急救机构应当加强对院前医疗急救人员的培训、演练，推广新知识和先进技术，提高院前医疗急救和突发事件紧急医疗救援能力与水平。
并列三项任务
-/
def check_846e66bfed8a_26 : Rule := ⟨"卫生健康主管部门和院前医疗急救机构", "加强对院前医疗急救人员的培训、演练", "推广新知识和先进技术", ["提高院前医疗急救和突发事件紧急医疗救援能力与水平"]⟩
theorem rule_846e66bfed8a_26 (x : Record) :
    review check_846e66bfed8a_26 x = .missing ↔ gap check_846e66bfed8a_26 x :=
  missing_iff check_846e66bfed8a_26 x
example : tests check_846e66bfed8a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第二十九条（节选）　教育、人力社保、文化等行政管理部门应当支持高等学校和中等职业学校开展非物质文化遗产相关学科和专业建设，推进产学研融合；
并列两项任务
-/
def check_15cc1f10c5cf_29 : Rule := ⟨"教育、人力社保、文化等行政管理部门", "支持高等学校和中等职业学校开展非物质文化遗产相关学科和专业建设", "推进产学研融合", []⟩
theorem rule_15cc1f10c5cf_29 (x : Record) :
    review check_15cc1f10c5cf_29 x = .missing ↔ gap check_15cc1f10c5cf_29 x :=
  missing_iff check_15cc1f10c5cf_29 x
example : tests check_15cc1f10c5cf_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第十五条（节选）　学校应当配备专职心理健康教育教师，开展心理健康教育。
并列两项任务
-/
def check_7748fcb17c58_15 : Rule := ⟨"学校", "配备专职心理健康教育教师", "开展心理健康教育", []⟩
theorem rule_7748fcb17c58_15 (x : Record) :
    review check_7748fcb17c58_15 x = .missing ↔ gap check_7748fcb17c58_15 x :=
  missing_iff check_7748fcb17c58_15 x
example : tests check_7748fcb17c58_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第九条（节选）　各级人民政府、有关部门应当加强食品安全的宣传教育，普及食品安全知识，鼓励人民团体、社会组织、基层群众性自治组织、食品生产经营者开展食品安全法律、法规、规章以及食品安全标准和知识的普及工作，倡导健康饮食方式，推进分餐制和使用公筷公勺，培育健康文明科学的食品安全文化。
并列六项任务
-/
def check_19272fb95564_9 : Rule := ⟨"各级人民政府、有关部门", "加强食品安全的宣传教育", "普及食品安全知识", ["鼓励人民团体、社会组织、基层群众性自治组织、食品生产经营者开展食品安全法律、法规、规章以及食品安全标准和知识的普及工作", "倡导健康饮食方式", "推进分餐制和使用公筷公勺", "培育健康文明科学的食品安全文化"]⟩
theorem rule_19272fb95564_9 (x : Record) :
    review check_19272fb95564_9 x = .missing ↔ gap check_19272fb95564_9 x :=
  missing_iff check_19272fb95564_9 x
example : tests check_19272fb95564_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第八十二条（节选）　市和区人民政府应当完善食品安全事故应急管理机制，改善应急装备，做好应急物资储备和应急队伍建设，加强应急培训、演练。
并列四项任务
-/
def check_19272fb95564_82 : Rule := ⟨"市和区人民政府", "完善食品安全事故应急管理机制", "改善应急装备", ["做好应急物资储备和应急队伍建设", "加强应急培训、演练"]⟩
theorem rule_19272fb95564_82 (x : Record) :
    review check_19272fb95564_82 x = .missing ↔ gap check_19272fb95564_82 x :=
  missing_iff check_19272fb95564_82 x
example : tests check_19272fb95564_82 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十九条（节选）　园区内的企业必须执行国家和本市有关劳动保护、安全生产、工业卫生的规定，优化生产环境，改善劳动条件，保障劳动者合法权益。
并列四项任务
-/
def check_680d457bf860_29 : Rule := ⟨"园区内的企业", "执行国家和本市有关劳动保护、安全生产、工业卫生的规定", "优化生产环境", ["改善劳动条件", "保障劳动者合法权益"]⟩
theorem rule_680d457bf860_29 (x : Record) :
    review check_680d457bf860_29 x = .missing ↔ gap check_680d457bf860_29 x :=
  missing_iff check_680d457bf860_29 x
example : tests check_680d457bf860_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十二条（节选）　市交通运输、商务、工业和信息化、数据等有关部门应当采取措施，推进天津港口数字化转型，支持港口科技创新，鼓励新技术、新业态、新模式引进应用，促进数据信息依法开放共享，提高港口智慧化、数字化水平。
并列六项任务
-/
def check_82fe368a224f_12 : Rule := ⟨"市交通运输、商务、工业和信息化、数据等有关部门", "采取措施", "推进天津港口数字化转型", ["支持港口科技创新", "鼓励新技术、新业态、新模式引进应用", "促进数据信息依法开放共享", "提高港口智慧化、数字化水平"]⟩
theorem rule_82fe368a224f_12 (x : Record) :
    review check_82fe368a224f_12 x = .missing ↔ gap check_82fe368a224f_12 x :=
  missing_iff check_82fe368a224f_12 x
example : tests check_82fe368a224f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十三条（节选）　市交通运输、商务、发展改革、工业和信息化、文化和旅游、教育、地方金融管理等部门以及相关区人民政府应当采取措施，推动航运要素升级，提升航运服务水平。
并列三项任务
-/
def check_82fe368a224f_23 : Rule := ⟨"市交通运输、商务、发展改革、工业和信息化、文化和旅游、教育、地方金融管理等部门以及相关区人民政府", "采取措施", "推动航运要素升级", ["提升航运服务水平"]⟩
theorem rule_82fe368a224f_23 (x : Record) :
    review check_82fe368a224f_23 x = .missing ↔ gap check_82fe368a224f_23 x :=
  missing_iff check_82fe368a224f_23 x
example : tests check_82fe368a224f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十四条（节选）　滨海新区人民政府应当完善境外投资服务平台，优化权益保障、投资促进、风险预警等境外投资综合服务，提升境外投资质量效益。
并列三项任务
-/
def check_3cc4e70e5bb8_34 : Rule := ⟨"滨海新区人民政府", "完善境外投资服务平台", "优化权益保障、投资促进、风险预警等境外投资综合服务", ["提升境外投资质量效益"]⟩
theorem rule_3cc4e70e5bb8_34 (x : Record) :
    review check_3cc4e70e5bb8_34 x = .missing ↔ gap check_3cc4e70e5bb8_34 x :=
  missing_iff check_3cc4e70e5bb8_34 x
example : tests check_3cc4e70e5bb8_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
