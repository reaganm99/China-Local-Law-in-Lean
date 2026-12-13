import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第三十三条（节选）　人民银行西安分行营业管理部应当对受委托银行承办住房公积金金融业务进行监管。
义务限定核对·所涉对象
-/
def check_aa3fb0c3dd9d_33 : Rule :=
  ⟨"人民银行西安分行营业管理部应当", .target, "对受委托银行承办住房公积金金融业务进行监管"⟩
theorem rule_aa3fb0c3dd9d_33 (e : Evidence) :
    (review check_aa3fb0c3dd9d_33 e = .matched ↔
      e.scope check_aa3fb0c3dd9d_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_aa3fb0c3dd9d_33.conduct = .yes ∧ e.qualification check_aa3fb0c3dd9d_33.aspect check_aa3fb0c3dd9d_33.conduct = .yes) ∧
    (review check_aa3fb0c3dd9d_33 e = .wrongQualification ↔
      e.scope check_aa3fb0c3dd9d_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_aa3fb0c3dd9d_33.conduct = .yes ∧ e.qualification check_aa3fb0c3dd9d_33.aspect check_aa3fb0c3dd9d_33.conduct = .no) :=
  outcomes check_aa3fb0c3dd9d_33 e
example : tests check_aa3fb0c3dd9d_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第三十五条（节选）　管理中心应当在结算年度终了后两个月内，将包括住房公积金资产负债、损益、增值收益分配等内容的财务报告在新闻媒体上公布，接受社会和公众监督。
义务限定核对·时间地点或场合
-/
def check_aa3fb0c3dd9d_35 : Rule :=
  ⟨"管理中心应当", .occasion, "在结算年度终了后两个月内，将包括住房公积金资产负债、损益、增值收益分配等内容的财务报告在新闻媒体上公布，接受社会和公众监督"⟩
theorem rule_aa3fb0c3dd9d_35 (e : Evidence) :
    (review check_aa3fb0c3dd9d_35 e = .matched ↔
      e.scope check_aa3fb0c3dd9d_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_aa3fb0c3dd9d_35.conduct = .yes ∧ e.qualification check_aa3fb0c3dd9d_35.aspect check_aa3fb0c3dd9d_35.conduct = .yes) ∧
    (review check_aa3fb0c3dd9d_35 e = .wrongQualification ↔
      e.scope check_aa3fb0c3dd9d_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_aa3fb0c3dd9d_35.conduct = .yes ∧ e.qualification check_aa3fb0c3dd9d_35.aspect check_aa3fb0c3dd9d_35.conduct = .no) :=
  outcomes check_aa3fb0c3dd9d_35 e
example : tests check_aa3fb0c3dd9d_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第十三条（节选）　出租汽车企业服务质量信誉考核结果应当作为配置出租汽车经营权指标或者延续出租汽车企业经营许可的重要依据。
义务限定核对·用途限定
-/
def check_64a2967834fa_13 : Rule :=
  ⟨"出租汽车企业服务质量信誉考核结果应当", .purpose, "作为配置出租汽车经营权指标或者延续出租汽车企业经营许可的重要依据"⟩
theorem rule_64a2967834fa_13 (e : Evidence) :
    (review check_64a2967834fa_13 e = .matched ↔
      e.scope check_64a2967834fa_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_64a2967834fa_13.conduct = .yes ∧ e.qualification check_64a2967834fa_13.aspect check_64a2967834fa_13.conduct = .yes) ∧
    (review check_64a2967834fa_13 e = .wrongQualification ↔
      e.scope check_64a2967834fa_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_64a2967834fa_13.conduct = .yes ∧ e.qualification check_64a2967834fa_13.aspect check_64a2967834fa_13.conduct = .no) :=
  outcomes check_64a2967834fa_13 e
example : tests check_64a2967834fa_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第十三条（节选）　用于商业、旅游、娱乐、商品住宅等各类经营性项目的土地，必须采取招标、拍卖或者挂牌方式出让。
义务限定核对·行为方式
-/
def check_24c136789d16_13 : Rule :=
  ⟨"用于商业、旅游、娱乐、商品住宅等各类经营性项目的土地，必须", .means, "采取招标、拍卖或者挂牌方式出让"⟩
theorem rule_24c136789d16_13 (e : Evidence) :
    (review check_24c136789d16_13 e = .matched ↔
      e.scope check_24c136789d16_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_24c136789d16_13.conduct = .yes ∧ e.qualification check_24c136789d16_13.aspect check_24c136789d16_13.conduct = .yes) ∧
    (review check_24c136789d16_13 e = .wrongQualification ↔
      e.scope check_24c136789d16_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_24c136789d16_13.conduct = .yes ∧ e.qualification check_24c136789d16_13.aspect check_24c136789d16_13.conduct = .no) :=
  outcomes check_24c136789d16_13 e
example : tests check_24c136789d16_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办事机构应当在会议举行的七日前将法规草案发给常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_3c64ec771c33_32 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办事机构应当", .occasion, "在会议举行的七日前将法规草案发给常务委员会组成人员"⟩
theorem rule_3c64ec771c33_32 (e : Evidence) :
    (review check_3c64ec771c33_32 e = .matched ↔
      e.scope check_3c64ec771c33_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_3c64ec771c33_32.conduct = .yes ∧ e.qualification check_3c64ec771c33_32.aspect check_3c64ec771c33_32.conduct = .yes) ∧
    (review check_3c64ec771c33_32 e = .wrongQualification ↔
      e.scope check_3c64ec771c33_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_3c64ec771c33_32.conduct = .yes ∧ e.qualification check_3c64ec771c33_32.aspect check_3c64ec771c33_32.conduct = .no) :=
  outcomes check_3c64ec771c33_32 e
example : tests check_3c64ec771c33_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第四十七条（节选）　经规划行政管理部门批准在文物保护单位、历史街区、风景名胜区周边进行的建设工程，其体量、造型、风格和色彩应当符合文物保护和园林规划等有关法律、法规的规定。
义务限定核对·依据或标准
-/
def check_c9ea1e6622f2_47 : Rule :=
  ⟨"经规划行政管理部门批准在文物保护单位、历史街区、风景名胜区周边进行的建设工程，其体量、造型、风格和色彩应当", .basis, "符合文物保护和园林规划等有关法律、法规的规定"⟩
theorem rule_c9ea1e6622f2_47 (e : Evidence) :
    (review check_c9ea1e6622f2_47 e = .matched ↔
      e.scope check_c9ea1e6622f2_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9ea1e6622f2_47.conduct = .yes ∧ e.qualification check_c9ea1e6622f2_47.aspect check_c9ea1e6622f2_47.conduct = .yes) ∧
    (review check_c9ea1e6622f2_47 e = .wrongQualification ↔
      e.scope check_c9ea1e6622f2_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_c9ea1e6622f2_47.conduct = .yes ∧ e.qualification check_c9ea1e6622f2_47.aspect check_c9ea1e6622f2_47.conduct = .no) :=
  outcomes check_c9ea1e6622f2_47 e
example : tests check_c9ea1e6622f2_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三十五条（节选）　五平方米以上的户外广告设施，设置权人应当在设施上标明《户外广告设置许可证》号。
义务限定核对·时间地点或场合
-/
def check_99a294d7202d_35 : Rule :=
  ⟨"五平方米以上的户外广告设施，设置权人应当", .occasion, "在设施上标明《户外广告设置许可证》号"⟩
theorem rule_99a294d7202d_35 (e : Evidence) :
    (review check_99a294d7202d_35 e = .matched ↔
      e.scope check_99a294d7202d_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_99a294d7202d_35.conduct = .yes ∧ e.qualification check_99a294d7202d_35.aspect check_99a294d7202d_35.conduct = .yes) ∧
    (review check_99a294d7202d_35 e = .wrongQualification ↔
      e.scope check_99a294d7202d_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_99a294d7202d_35.conduct = .yes ∧ e.qualification check_99a294d7202d_35.aspect check_99a294d7202d_35.conduct = .no) :=
  outcomes check_99a294d7202d_35 e
example : tests check_99a294d7202d_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第五十三条（节选）　机动车应当在规定地点停放。
义务限定核对·时间地点或场合
-/
def check_e298ba20766e_53 : Rule :=
  ⟨"机动车应当", .occasion, "在规定地点停放"⟩
theorem rule_e298ba20766e_53 (e : Evidence) :
    (review check_e298ba20766e_53 e = .matched ↔
      e.scope check_e298ba20766e_53.context = .yes ∧ e.linked = .yes ∧
      e.action check_e298ba20766e_53.conduct = .yes ∧ e.qualification check_e298ba20766e_53.aspect check_e298ba20766e_53.conduct = .yes) ∧
    (review check_e298ba20766e_53 e = .wrongQualification ↔
      e.scope check_e298ba20766e_53.context = .yes ∧ e.linked = .yes ∧
      e.action check_e298ba20766e_53.conduct = .yes ∧ e.qualification check_e298ba20766e_53.aspect check_e298ba20766e_53.conduct = .no) :=
  outcomes check_e298ba20766e_53 e
example : tests check_e298ba20766e_53 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第二十九条（节选）　既有民用建筑节能改造应当根据建筑物的能耗、使用年限等状况，结合改造效益进行科学论证，制定节能改造方案。
义务限定核对·依据或标准
-/
def check_954c46650cc6_29 : Rule :=
  ⟨"既有民用建筑节能改造应当", .basis, "根据建筑物的能耗、使用年限等状况，结合改造效益进行科学论证，制定节能改造方案"⟩
theorem rule_954c46650cc6_29 (e : Evidence) :
    (review check_954c46650cc6_29 e = .matched ↔
      e.scope check_954c46650cc6_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_954c46650cc6_29.conduct = .yes ∧ e.qualification check_954c46650cc6_29.aspect check_954c46650cc6_29.conduct = .yes) ∧
    (review check_954c46650cc6_29 e = .wrongQualification ↔
      e.scope check_954c46650cc6_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_954c46650cc6_29.conduct = .yes ∧ e.qualification check_954c46650cc6_29.aspect check_954c46650cc6_29.conduct = .no) :=
  outcomes check_954c46650cc6_29 e
example : tests check_954c46650cc6_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十四条（节选）　新建民用建筑中的居住建筑及有热水供应需求的公共建筑，生活热水供应应当采用太阳能热水系统，并与民用建筑主体工程统一规划、同步设计、同步施工、同步验收。
义务限定核对·行为方式
-/
def check_954c46650cc6_44 : Rule :=
  ⟨"新建民用建筑中的居住建筑及有热水供应需求的公共建筑，生活热水供应应当", .means, "采用太阳能热水系统，并与民用建筑主体工程统一规划、同步设计、同步施工、同步验收"⟩
theorem rule_954c46650cc6_44 (e : Evidence) :
    (review check_954c46650cc6_44 e = .matched ↔
      e.scope check_954c46650cc6_44.context = .yes ∧ e.linked = .yes ∧
      e.action check_954c46650cc6_44.conduct = .yes ∧ e.qualification check_954c46650cc6_44.aspect check_954c46650cc6_44.conduct = .yes) ∧
    (review check_954c46650cc6_44 e = .wrongQualification ↔
      e.scope check_954c46650cc6_44.context = .yes ∧ e.linked = .yes ∧
      e.action check_954c46650cc6_44.conduct = .yes ∧ e.qualification check_954c46650cc6_44.aspect check_954c46650cc6_44.conduct = .no) :=
  outcomes check_954c46650cc6_44 e
example : tests check_954c46650cc6_44 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第三十七条（节选）　湿地利用应当根据湿地资源的不同功能定位和自然特性，采取科普教育、生态旅游等方式进行。
义务限定核对·依据或标准
-/
def check_216763adea20_37 : Rule :=
  ⟨"湿地利用应当", .basis, "根据湿地资源的不同功能定位和自然特性，采取科普教育、生态旅游等方式进行"⟩
theorem rule_216763adea20_37 (e : Evidence) :
    (review check_216763adea20_37 e = .matched ↔
      e.scope check_216763adea20_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_216763adea20_37.conduct = .yes ∧ e.qualification check_216763adea20_37.aspect check_216763adea20_37.conduct = .yes) ∧
    (review check_216763adea20_37 e = .wrongQualification ↔
      e.scope check_216763adea20_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_216763adea20_37.conduct = .yes ∧ e.qualification check_216763adea20_37.aspect check_216763adea20_37.conduct = .no) :=
  outcomes check_216763adea20_37 e
example : tests check_216763adea20_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第二十一条（节选）　居民住宅空调器的室外机组应当按照规范合理安装使用，防止噪声干扰周围生活环境。
义务限定核对·依据或标准
-/
def check_0ca721803c3d_21 : Rule :=
  ⟨"居民住宅空调器的室外机组应当", .basis, "按照规范合理安装使用，防止噪声干扰周围生活环境"⟩
theorem rule_0ca721803c3d_21 (e : Evidence) :
    (review check_0ca721803c3d_21 e = .matched ↔
      e.scope check_0ca721803c3d_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ca721803c3d_21.conduct = .yes ∧ e.qualification check_0ca721803c3d_21.aspect check_0ca721803c3d_21.conduct = .yes) ∧
    (review check_0ca721803c3d_21 e = .wrongQualification ↔
      e.scope check_0ca721803c3d_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ca721803c3d_21.conduct = .yes ∧ e.qualification check_0ca721803c3d_21.aspect check_0ca721803c3d_21.conduct = .no) :=
  outcomes check_0ca721803c3d_21 e
example : tests check_0ca721803c3d_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第三十三条（节选）　生活垃圾分类服务单位等应当将可回收物和废旧家具、电器等大件废弃物运输至可回收物分拣和大件垃圾拆分中心进行拆解、分拣和利用，经拆解分拣仍不能再利用的生活垃圾，作为其他垃圾处理。
义务限定核对·处置对象
-/
def check_bd90f033091b_33 : Rule :=
  ⟨"生活垃圾分类服务单位等应当", .subjectMatter, "将可回收物和废旧家具、电器等大件废弃物运输至可回收物分拣和大件垃圾拆分中心进行拆解、分拣和利用，经拆解分拣仍不能再利用的生活垃圾，作为其他垃圾处理"⟩
theorem rule_bd90f033091b_33 (e : Evidence) :
    (review check_bd90f033091b_33 e = .matched ↔
      e.scope check_bd90f033091b_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd90f033091b_33.conduct = .yes ∧ e.qualification check_bd90f033091b_33.aspect check_bd90f033091b_33.conduct = .yes) ∧
    (review check_bd90f033091b_33 e = .wrongQualification ↔
      e.scope check_bd90f033091b_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd90f033091b_33.conduct = .yes ∧ e.qualification check_bd90f033091b_33.aspect check_bd90f033091b_33.conduct = .no) :=
  outcomes check_bd90f033091b_33 e
example : tests check_bd90f033091b_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二条（节选）　本市行政区域内蔬菜基地的建设、管理，征用、占用蔬菜基地，以及在蔬菜基地内从事生产经营活动的单位、个人，均应当遵守本条例。
义务限定核对·依据或标准
-/
def check_3b62a3db8c7f_2 : Rule :=
  ⟨"本市行政区域内蔬菜基地的建设、管理，征用、占用蔬菜基地，以及在蔬菜基地内从事生产经营活动的单位、个人，均应当", .basis, "遵守本条例"⟩
theorem rule_3b62a3db8c7f_2 (e : Evidence) :
    (review check_3b62a3db8c7f_2 e = .matched ↔
      e.scope check_3b62a3db8c7f_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_3b62a3db8c7f_2.conduct = .yes ∧ e.qualification check_3b62a3db8c7f_2.aspect check_3b62a3db8c7f_2.conduct = .yes) ∧
    (review check_3b62a3db8c7f_2 e = .wrongQualification ↔
      e.scope check_3b62a3db8c7f_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_3b62a3db8c7f_2.conduct = .yes ∧ e.qualification check_3b62a3db8c7f_2.aspect check_3b62a3db8c7f_2.conduct = .no) :=
  outcomes check_3b62a3db8c7f_2 e
example : tests check_3b62a3db8c7f_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第十条（节选）　网上中介服务平台应当向委托人、中介服务机构免费开放，支持和鼓励通过平台开展中介服务活动。
义务限定核对·接收方
-/
def check_9e51e4e5653c_10 : Rule :=
  ⟨"网上中介服务平台应当", .recipient, "向委托人、中介服务机构免费开放，支持和鼓励通过平台开展中介服务活动"⟩
theorem rule_9e51e4e5653c_10 (e : Evidence) :
    (review check_9e51e4e5653c_10 e = .matched ↔
      e.scope check_9e51e4e5653c_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_9e51e4e5653c_10.conduct = .yes ∧ e.qualification check_9e51e4e5653c_10.aspect check_9e51e4e5653c_10.conduct = .yes) ∧
    (review check_9e51e4e5653c_10 e = .wrongQualification ↔
      e.scope check_9e51e4e5653c_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_9e51e4e5653c_10.conduct = .yes ∧ e.qualification check_9e51e4e5653c_10.aspect check_9e51e4e5653c_10.conduct = .no) :=
  outcomes check_9e51e4e5653c_10 e
example : tests check_9e51e4e5653c_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第二十八条（节选）　供热企业和用户应当在集中供热期前依法签订供用热合同。
义务限定核对·时间地点或场合
-/
def check_e4c0864c3966_28 : Rule :=
  ⟨"供热企业和用户应当", .occasion, "在集中供热期前依法签订供用热合同"⟩
theorem rule_e4c0864c3966_28 (e : Evidence) :
    (review check_e4c0864c3966_28 e = .matched ↔
      e.scope check_e4c0864c3966_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_e4c0864c3966_28.conduct = .yes ∧ e.qualification check_e4c0864c3966_28.aspect check_e4c0864c3966_28.conduct = .yes) ∧
    (review check_e4c0864c3966_28 e = .wrongQualification ↔
      e.scope check_e4c0864c3966_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_e4c0864c3966_28.conduct = .yes ∧ e.qualification check_e4c0864c3966_28.aspect check_e4c0864c3966_28.conduct = .no) :=
  outcomes check_e4c0864c3966_28 e
example : tests check_e4c0864c3966_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第四十八条（节选）　实行供热一体化经营管理的，用户应当按照供用热合同约定，及时、足额向供热企业交纳热费。
义务限定核对·依据或标准
-/
def check_e4c0864c3966_48 : Rule :=
  ⟨"实行供热一体化经营管理的，用户应当", .basis, "按照供用热合同约定，及时、足额向供热企业交纳热费"⟩
theorem rule_e4c0864c3966_48 (e : Evidence) :
    (review check_e4c0864c3966_48 e = .matched ↔
      e.scope check_e4c0864c3966_48.context = .yes ∧ e.linked = .yes ∧
      e.action check_e4c0864c3966_48.conduct = .yes ∧ e.qualification check_e4c0864c3966_48.aspect check_e4c0864c3966_48.conduct = .yes) ∧
    (review check_e4c0864c3966_48 e = .wrongQualification ↔
      e.scope check_e4c0864c3966_48.context = .yes ∧ e.linked = .yes ∧
      e.action check_e4c0864c3966_48.conduct = .yes ∧ e.qualification check_e4c0864c3966_48.aspect check_e4c0864c3966_48.conduct = .no) :=
  outcomes check_e4c0864c3966_48 e
example : tests check_e4c0864c3966_48 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
