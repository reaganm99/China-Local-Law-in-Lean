import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第三十三条（节选）　专利行政主管部门依法执行公务，当事人或者有关人员应当协助调查并提供证据，不得拒绝、阻碍。
同案履行及禁止核对
-/
def check_8ba98cc32898_33 : Rule :=
  ⟨"专利行政主管部门依法执行公务，当事人或者有关人员应当", "协助调查并提供证据", "不得", "拒绝、阻碍", .mustNot⟩
theorem rule_8ba98cc32898_33 (e : Evidence) :
    review check_8ba98cc32898_33 e = .met ↔ complete check_8ba98cc32898_33 e :=
  met_iff check_8ba98cc32898_33 e
example : tests check_8ba98cc32898_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十四条（节选）　查封、扣押涉案财物应当遵守法定权限、范围、条件和程序，不得超权限、超范围、超数额、超时限查封、扣押。
同案履行及禁止核对
-/
def check_d04c90d55be5_24 : Rule :=
  ⟨"查封、扣押涉案财物应当", "遵守法定权限、范围、条件和程序", "不得", "超权限、超范围、超数额、超时限查封、扣押", .mustNot⟩
theorem rule_d04c90d55be5_24 (e : Evidence) :
    review check_d04c90d55be5_24 e = .met ↔ complete check_d04c90d55be5_24 e :=
  met_iff check_d04c90d55be5_24 e
example : tests check_d04c90d55be5_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第二十条（节选）　保健用品生产企业与经销商应当合法、诚信销售保健用品，不得以虚假宣传等方式欺骗或者误导消费者。
同案履行及禁止核对
-/
def check_ab354f853351_20 : Rule :=
  ⟨"保健用品生产企业与经销商应当", "合法、诚信销售保健用品", "不得", "以虚假宣传等方式欺骗或者误导消费者", .mustNot⟩
theorem rule_ab354f853351_20 (e : Evidence) :
    review check_ab354f853351_20 e = .met ↔ complete check_ab354f853351_20 e :=
  met_iff check_ab354f853351_20 e
example : tests check_ab354f853351_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第二十二条（节选）　保健用品的名称应当准确、科学，不得使用夸大或者容易误解的名称。
同案履行及禁止核对
-/
def check_ab354f853351_22 : Rule :=
  ⟨"保健用品的名称应当", "准确、科学", "不得", "使用夸大或者容易误解的名称", .mustNot⟩
theorem rule_ab354f853351_22 (e : Evidence) :
    review check_ab354f853351_22 e = .met ↔ complete check_ab354f853351_22 e :=
  met_iff check_ab354f853351_22 e
example : tests check_ab354f853351_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第二十五条（节选）　保健用品销售者应当持有保健用品批准证书以及产品检验报告单的复印件，并加盖原件持有人印章。
同案两步履行核对
-/
def check_ab354f853351_25 : Rule :=
  ⟨"保健用品销售者应当", "持有保健用品批准证书以及产品检验报告单的复印件", "并", "加盖原件持有人印章", .must⟩
theorem rule_ab354f853351_25 (e : Evidence) :
    review check_ab354f853351_25 e = .met ↔ complete check_ab354f853351_25 e :=
  met_iff check_ab354f853351_25 e
example : tests check_ab354f853351_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十二条（节选）　种子生产经营企业在种子生产经营许可证载明的有效区域内设立的分支机构，应当按照种子生产经营许可证确定的生产经营范围从事种子生产经营活动，不得以分支机构的名义生产、包装种子。
同案履行及禁止核对
-/
def check_77ac511e913e_32 : Rule :=
  ⟨"种子生产经营企业在种子生产经营许可证载明的有效区域内设立的分支机构，应当", "按照种子生产经营许可证确定的生产经营范围从事种子生产经营活动", "不得", "以分支机构的名义生产、包装种子", .mustNot⟩
theorem rule_77ac511e913e_32 (e : Evidence) :
    review check_77ac511e913e_32 e = .met ↔ complete check_77ac511e913e_32 e :=
  met_iff check_77ac511e913e_32 e
example : tests check_77ac511e913e_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第二十三条（节选）　用人单位知道加害人有家庭暴力情形的，应当给予批评教育、责令改正，同时做好记录。
同案两步履行核对
-/
def check_11c9488d5318_23 : Rule :=
  ⟨"用人单位知道加害人有家庭暴力情形的，应当", "给予批评教育、责令改正", "同时", "做好记录", .must⟩
theorem rule_11c9488d5318_23 (e : Evidence) :
    review check_11c9488d5318_23 e = .met ↔ complete check_11c9488d5318_23 e :=
  met_iff check_11c9488d5318_23 e
example : tests check_11c9488d5318_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十一条（节选）　运输垃圾、工程渣土以及其他散体、流体的车辆应当全覆盖或者密闭，不得遗撒、滴漏。
同案履行及禁止核对
-/
def check_fc175734a1ee_51 : Rule :=
  ⟨"运输垃圾、工程渣土以及其他散体、流体的车辆应当", "全覆盖或者密闭", "不得", "遗撒、滴漏", .mustNot⟩
theorem rule_fc175734a1ee_51 (e : Evidence) :
    review check_fc175734a1ee_51 e = .met ↔ complete check_fc175734a1ee_51 e :=
  met_iff check_fc175734a1ee_51 e
example : tests check_fc175734a1ee_51 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第四条（节选）　城镇饮用水水源保护规划应当纳入本地区国民经济与社会发展规划，并与国土空间规划、生态环境保护规划及水资源综合规划相衔接。
同案两步履行核对
-/
def check_38d11e89674b_4 : Rule :=
  ⟨"城镇饮用水水源保护规划应当", "纳入本地区国民经济与社会发展规划", "并", "与国土空间规划、生态环境保护规划及水资源综合规划相衔接", .must⟩
theorem rule_38d11e89674b_4 (e : Evidence) :
    review check_38d11e89674b_4 e = .met ↔ complete check_38d11e89674b_4 e :=
  met_iff check_38d11e89674b_4 e
example : tests check_38d11e89674b_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第十九条（节选）　运输煤炭、垃圾、渣土、砂石、土方、水泥、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_0ca52f429a69_19 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、水泥、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_0ca52f429a69_19 (e : Evidence) :
    review check_0ca52f429a69_19 e = .met ↔ complete check_0ca52f429a69_19 e :=
  met_iff check_0ca52f429a69_19 e
example : tests check_0ca52f429a69_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第二十条（节选）　废石、废渣、泥土等应当有专门存放场地，并采取施工便道硬化、围挡、设置防尘网或者防尘布等防尘措施。
同案两步履行核对
-/
def check_0ca52f429a69_20 : Rule :=
  ⟨"废石、废渣、泥土等应当", "有专门存放场地", "并", "采取施工便道硬化、围挡、设置防尘网或者防尘布等防尘措施", .must⟩
theorem rule_0ca52f429a69_20 (e : Evidence) :
    review check_0ca52f429a69_20 e = .met ↔ complete check_0ca52f429a69_20 e :=
  met_iff check_0ca52f429a69_20 e
example : tests check_0ca52f429a69_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第十条（节选）　省宗教团体对其设立的宗教院校应当履行办学主体责任，明确宗教院校的办学方向和培养目标；
并列行动分别核对
-/
def check_60fdad97aa85_10 : Rule :=
  ⟨"省宗教团体对其设立的宗教院校应当", "履行办学主体责任", "", "明确宗教院校的办学方向和培养目标", .must⟩
theorem rule_60fdad97aa85_10 (e : Evidence) :
    review check_60fdad97aa85_10 e = .met ↔ complete check_60fdad97aa85_10 e :=
  met_iff check_60fdad97aa85_10 e
example : tests check_60fdad97aa85_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第二十八条（节选）　任何组织和个人进入宗教活动场所应当尊重该宗教的信仰和习俗，遵守该场所的管理制度；
并列行动分别核对
-/
def check_60fdad97aa85_28 : Rule :=
  ⟨"任何组织和个人进入宗教活动场所应当", "尊重该宗教的信仰和习俗", "", "遵守该场所的管理制度", .must⟩
theorem rule_60fdad97aa85_28 (e : Evidence) :
    review check_60fdad97aa85_28 e = .met ↔ complete check_60fdad97aa85_28 e :=
  met_iff check_60fdad97aa85_28 e
example : tests check_60fdad97aa85_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十条（节选）　居民委员会进行工作，应当发扬民主，不得强迫命令。
同案履行及禁止核对
-/
def check_7c539404dc9a_20 : Rule :=
  ⟨"居民委员会进行工作，应当", "发扬民主", "不得", "强迫命令", .mustNot⟩
theorem rule_7c539404dc9a_20 (e : Evidence) :
    review check_7c539404dc9a_20 e = .met ↔ complete check_7c539404dc9a_20 e :=
  met_iff check_7c539404dc9a_20 e
example : tests check_7c539404dc9a_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三十四条（节选）　有关单位或者个人对水行政主管部门及其水政监督检查人员的监督检查工作应当给予配合，不得拒绝或者阻碍水政监督检查人员依法执行职务。
同案履行及禁止核对
-/
def check_417957edae3a_34 : Rule :=
  ⟨"有关单位或者个人对水行政主管部门及其水政监督检查人员的监督检查工作应当", "给予配合", "不得", "拒绝或者阻碍水政监督检查人员依法执行职务", .mustNot⟩
theorem rule_417957edae3a_34 (e : Evidence) :
    review check_417957edae3a_34 e = .met ↔ complete check_417957edae3a_34 e :=
  met_iff check_417957edae3a_34 e
example : tests check_417957edae3a_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十二条（节选）　两个以上勘察设计单位承包同一建设项目的不同单项工程勘察设计业务，或者共同承包同一单项工程的不同专业勘察设计业务时，建设单位应当分别与勘察设计单位签订合同，并确定其中一个勘察设计单位负责协调建设项目勘察设计及建设过程中的相关事宜。
同案两步履行核对
-/
def check_35b941641280_12 : Rule :=
  ⟨"两个以上勘察设计单位承包同一建设项目的不同单项工程勘察设计业务，或者共同承包同一单项工程的不同专业勘察设计业务时，建设单位应当", "分别与勘察设计单位签订合同", "并", "确定其中一个勘察设计单位负责协调建设项目勘察设计及建设过程中的相关事宜", .must⟩
theorem rule_35b941641280_12 (e : Evidence) :
    review check_35b941641280_12 e = .met ↔ complete check_35b941641280_12 e :=
  met_iff check_35b941641280_12 e
example : tests check_35b941641280_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二十六条（节选）　志愿服务活动经费的筹集、使用和管理应当公开，并依法接受有关部门和捐赠人、资助人以及志愿者的监督。
同案两步履行核对
-/
def check_00447b73b3b8_26 : Rule :=
  ⟨"志愿服务活动经费的筹集、使用和管理应当", "公开", "并", "依法接受有关部门和捐赠人、资助人以及志愿者的监督", .must⟩
theorem rule_00447b73b3b8_26 (e : Evidence) :
    review check_00447b73b3b8_26 e = .met ↔ complete check_00447b73b3b8_26 e :=
  met_iff check_00447b73b3b8_26 e
example : tests check_00447b73b3b8_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第十八条（节选）　任何单位或者个人发现文物，应当保护现场，并立即报告当地人民政府文物行政部门。
同案两步履行核对
-/
def check_79b0a8d5c013_18 : Rule :=
  ⟨"任何单位或者个人发现文物，应当", "保护现场", "并", "立即报告当地人民政府文物行政部门", .must⟩
theorem rule_79b0a8d5c013_18 (e : Evidence) :
    review check_79b0a8d5c013_18 e = .met ↔ complete check_79b0a8d5c013_18 e :=
  met_iff check_79b0a8d5c013_18 e
example : tests check_79b0a8d5c013_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十一条（节选）　村镇规划的编制，应当以县域规划、农业区划、土地利用总体规划为依据，并与交通、电力、水利等部门的专业规划相协调。
同案两步履行核对
-/
def check_19385eb33238_11 : Rule :=
  ⟨"村镇规划的编制，应当", "以县域规划、农业区划、土地利用总体规划为依据", "并", "与交通、电力、水利等部门的专业规划相协调", .must⟩
theorem rule_19385eb33238_11 (e : Evidence) :
    review check_19385eb33238_11 e = .met ↔ complete check_19385eb33238_11 e :=
  met_iff check_19385eb33238_11 e
example : tests check_19385eb33238_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二十五条（节选）　承担村镇规划区内建筑工程施工任务的单位，必须具有相应的施工资质等级证书或者资质审查证书，并按照规定的经营范围承担施工任务。
同案两步履行核对
-/
def check_19385eb33238_25 : Rule :=
  ⟨"承担村镇规划区内建筑工程施工任务的单位，必须", "具有相应的施工资质等级证书或者资质审查证书", "并", "按照规定的经营范围承担施工任务", .must⟩
theorem rule_19385eb33238_25 (e : Evidence) :
    review check_19385eb33238_25 e = .met ↔ complete check_19385eb33238_25 e :=
  met_iff check_19385eb33238_25 e
example : tests check_19385eb33238_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三十八条（节选）　从集镇收取的城市维护建设税，应当用于集镇公共设施的维护和建设，不得挪作他用。
同案履行及禁止核对
-/
def check_19385eb33238_38 : Rule :=
  ⟨"从集镇收取的城市维护建设税，应当", "用于集镇公共设施的维护和建设", "不得", "挪作他用", .mustNot⟩
theorem rule_19385eb33238_38 (e : Evidence) :
    review check_19385eb33238_38 e = .met ↔ complete check_19385eb33238_38 e :=
  met_iff check_19385eb33238_38 e
example : tests check_19385eb33238_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第十七条（节选）　林木品种审定所需工作经费，应当纳入同级财政预算，不得向申请人收取。
同案履行及禁止核对
-/
def check_5ef15016643f_17 : Rule :=
  ⟨"林木品种审定所需工作经费，应当", "纳入同级财政预算", "不得", "向申请人收取", .mustNot⟩
theorem rule_5ef15016643f_17 (e : Evidence) :
    review check_5ef15016643f_17 e = .met ↔ complete check_5ef15016643f_17 e :=
  met_iff check_5ef15016643f_17 e
example : tests check_5ef15016643f_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第二十四条（节选）　从事林木种子经营和主要林木种子生产的单位或者个人，应当依法取得林木种子生产经营许可证，并按照林木种子生产经营许可证载明的事项从事生产经营活动。
同案两步履行核对
-/
def check_5ef15016643f_24 : Rule :=
  ⟨"从事林木种子经营和主要林木种子生产的单位或者个人，应当", "依法取得林木种子生产经营许可证", "并", "按照林木种子生产经营许可证载明的事项从事生产经营活动", .must⟩
theorem rule_5ef15016643f_24 (e : Evidence) :
    review check_5ef15016643f_24 e = .met ↔ complete check_5ef15016643f_24 e :=
  met_iff check_5ef15016643f_24 e
example : tests check_5ef15016643f_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第三十四条（节选）　县级以上人民政府林业和草原主管部门依照本条例规定行使职权，当事人应当协助、配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_5ef15016643f_34 : Rule :=
  ⟨"县级以上人民政府林业和草原主管部门依照本条例规定行使职权，当事人应当", "协助、配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_5ef15016643f_34 (e : Evidence) :
    review check_5ef15016643f_34 e = .met ↔ complete check_5ef15016643f_34 e :=
  met_iff check_5ef15016643f_34 e
example : tests check_5ef15016643f_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第五十二条（节选）　行政执法活动应当避免或者尽量减少对民营经济组织正常生产经营的影响，并对其合理、合法诉求及时响应、处置。
同案两步履行核对
-/
def check_18a634f3a76b_52 : Rule :=
  ⟨"行政执法活动应当", "避免或者尽量减少对民营经济组织正常生产经营的影响", "并", "对其合理、合法诉求及时响应、处置", .must⟩
theorem rule_18a634f3a76b_52 (e : Evidence) :
    review check_18a634f3a76b_52 e = .met ↔ complete check_18a634f3a76b_52 e :=
  met_iff check_18a634f3a76b_52 e
example : tests check_18a634f3a76b_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十条（节选）　通航河流上的桥梁，应当设置桥涵标志和河段航标，并根据需要增设航行安全设施。
同案两步履行核对
-/
def check_b768892dad70_20 : Rule :=
  ⟨"通航河流上的桥梁，应当", "设置桥涵标志和河段航标", "并", "根据需要增设航行安全设施", .must⟩
theorem rule_b768892dad70_20 (e : Evidence) :
    review check_b768892dad70_20 e = .met ↔ complete check_b768892dad70_20 e :=
  met_iff check_b768892dad70_20 e
example : tests check_b768892dad70_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第十二条（节选）　已婚育龄流动人口，应当落实避孕节育措施，并接受现居住地的乡（镇）人民政府或者街道办事处避孕节育情况检查。
同案两步履行核对
-/
def check_8531d98ee642_12 : Rule :=
  ⟨"已婚育龄流动人口，应当", "落实避孕节育措施", "并", "接受现居住地的乡（镇）人民政府或者街道办事处避孕节育情况检查", .must⟩
theorem rule_8531d98ee642_12 (e : Evidence) :
    review check_8531d98ee642_12 e = .met ↔ complete check_8531d98ee642_12 e :=
  met_iff check_8531d98ee642_12 e
example : tests check_8531d98ee642_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第十九条（节选）　运输燃气必须使用符合国家和省规定的专用运输车辆，并按有关安全管理的规定进行运输服务。
同案两步履行核对
-/
def check_9211ee88d043_19 : Rule :=
  ⟨"运输燃气必须", "使用符合国家和省规定的专用运输车辆", "并", "按有关安全管理的规定进行运输服务", .must⟩
theorem rule_9211ee88d043_19 (e : Evidence) :
    review check_9211ee88d043_19 e = .met ↔ complete check_9211ee88d043_19 e :=
  met_iff check_9211ee88d043_19 e
example : tests check_9211ee88d043_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第七条（节选）　省、市（州）、县（市、区）应当建立科协，设置相应的办事机构。
并列行动分别核对
-/
def check_574836463789_7 : Rule :=
  ⟨"省、市（州）、县（市、区）应当", "建立科协", "", "设置相应的办事机构", .must⟩
theorem rule_574836463789_7 (e : Evidence) :
    review check_574836463789_7 e = .met ↔ complete check_574836463789_7 e :=
  met_iff check_574836463789_7 e
example : tests check_574836463789_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十八条（节选）　科协应当建立并巩固农村科学技术普及网络，加强农村科学技术普及工作。
并列行动分别核对
-/
def check_574836463789_18 : Rule :=
  ⟨"科协应当", "建立并巩固农村科学技术普及网络", "", "加强农村科学技术普及工作", .must⟩
theorem rule_574836463789_18 (e : Evidence) :
    review check_574836463789_18 e = .met ↔ complete check_574836463789_18 e :=
  met_iff check_574836463789_18 e
example : tests check_574836463789_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十七条（节选）　个人会员和团体会员缴纳的会费必须用于为会员提供服务以及开展与红十字运动宗旨相一致的人道救助和服务活动，不得挪作他用。
同案履行及禁止核对
-/
def check_bdbe34b4f9a2_27 : Rule :=
  ⟨"个人会员和团体会员缴纳的会费必须", "用于为会员提供服务以及开展与红十字运动宗旨相一致的人道救助和服务活动", "不得", "挪作他用", .mustNot⟩
theorem rule_bdbe34b4f9a2_27 (e : Evidence) :
    review check_bdbe34b4f9a2_27 e = .met ↔ complete check_bdbe34b4f9a2_27 e :=
  met_iff check_bdbe34b4f9a2_27 e
example : tests check_bdbe34b4f9a2_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十一条（节选）　城市建设项目中的绿化工程，应当和城市建设工程同时规划和设计，并在主体工程投入使用的一年内完成。
同案两步履行核对
-/
def check_7d0bac280339_11 : Rule :=
  ⟨"城市建设项目中的绿化工程，应当", "和城市建设工程同时规划和设计", "并", "在主体工程投入使用的一年内完成", .must⟩
theorem rule_7d0bac280339_11 (e : Evidence) :
    review check_7d0bac280339_11 e = .met ↔ complete check_7d0bac280339_11 e :=
  met_iff check_7d0bac280339_11 e
example : tests check_7d0bac280339_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第九条（节选）　财政部门对执法机关上缴的没收物品应当送至财政公物仓妥善保管，并及时委托具有公物拍卖资格的拍卖机构进行公开拍卖。
同案两步履行核对
-/
def check_f01f6b2c7517_9 : Rule :=
  ⟨"财政部门对执法机关上缴的没收物品应当", "送至财政公物仓妥善保管", "并", "及时委托具有公物拍卖资格的拍卖机构进行公开拍卖", .must⟩
theorem rule_f01f6b2c7517_9 (e : Evidence) :
    review check_f01f6b2c7517_9 e = .met ↔ complete check_f01f6b2c7517_9 e :=
  met_iff check_f01f6b2c7517_9 e
example : tests check_f01f6b2c7517_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十三条（节选）　赡养人应当尊重老年人的意愿，不得强行将老年夫妻分开赡养。
同案履行及禁止核对
-/
def check_d20e77ef9e0b_13 : Rule :=
  ⟨"赡养人应当", "尊重老年人的意愿", "不得", "强行将老年夫妻分开赡养", .mustNot⟩
theorem rule_d20e77ef9e0b_13 (e : Evidence) :
    review check_d20e77ef9e0b_13 e = .met ↔ complete check_d20e77ef9e0b_13 e :=
  met_iff check_d20e77ef9e0b_13 e
example : tests check_d20e77ef9e0b_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五十七条（节选）　人民法院和有关部门，对侵犯老年人合法权益的申诉、控告和检举，应当依法及时受理，不得推诿、拖延。
同案履行及禁止核对
-/
def check_d20e77ef9e0b_57 : Rule :=
  ⟨"人民法院和有关部门，对侵犯老年人合法权益的申诉、控告和检举，应当", "依法及时受理", "不得", "推诿、拖延", .mustNot⟩
theorem rule_d20e77ef9e0b_57 (e : Evidence) :
    review check_d20e77ef9e0b_57 e = .met ↔ complete check_d20e77ef9e0b_57 e :=
  met_iff check_d20e77ef9e0b_57 e
example : tests check_d20e77ef9e0b_57 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第三十一条（节选）　用水户的设备冷却水、空调冷却水、锅炉冷凝水应当循环使用或者回收利用，不得直接排放。
同案履行及禁止核对
-/
def check_79cf5b887d7a_31 : Rule :=
  ⟨"用水户的设备冷却水、空调冷却水、锅炉冷凝水应当", "循环使用或者回收利用", "不得", "直接排放", .mustNot⟩
theorem rule_79cf5b887d7a_31 (e : Evidence) :
    review check_79cf5b887d7a_31 e = .met ↔ complete check_79cf5b887d7a_31 e :=
  met_iff check_79cf5b887d7a_31 e
example : tests check_79cf5b887d7a_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三十九条（节选）　集体所有的草原或者依法确定给集体经济组织使用的国家所有的草原，由本集体经济组织以外的单位或个人承包经营的，必须经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并报乡（镇）人民政府批准。
同案两步履行核对
-/
def check_85509be71e2d_39 : Rule :=
  ⟨"集体所有的草原或者依法确定给集体经济组织使用的国家所有的草原，由本集体经济组织以外的单位或个人承包经营的，必须", "经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意", "并", "报乡（镇）人民政府批准", .must⟩
theorem rule_85509be71e2d_39 (e : Evidence) :
    review check_85509be71e2d_39 e = .met ↔ complete check_85509be71e2d_39 e :=
  met_iff check_85509be71e2d_39 e
example : tests check_85509be71e2d_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第五条（节选）　经营者应当配备和使用符合国家规定，并与其经营项目相适应的计量器具。
同案两步履行核对
-/
def check_b7724ec948d2_5 : Rule :=
  ⟨"经营者应当", "配备和使用符合国家规定", "并", "与其经营项目相适应的计量器具", .must⟩
theorem rule_b7724ec948d2_5 (e : Evidence) :
    review check_b7724ec948d2_5 e = .met ↔ complete check_b7724ec948d2_5 e :=
  met_iff check_b7724ec948d2_5 e
example : tests check_b7724ec948d2_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十九条（节选）　经营快递业务的企业应当将快件投递到约定的收件地址、收件人或者收件人指定的代收人，并告知收件人或者代收人当面验收。
同案两步履行核对
-/
def check_efd5e265efff_29 : Rule :=
  ⟨"经营快递业务的企业应当", "将快件投递到约定的收件地址、收件人或者收件人指定的代收人", "并", "告知收件人或者代收人当面验收", .must⟩
theorem rule_efd5e265efff_29 (e : Evidence) :
    review check_efd5e265efff_29 e = .met ↔ complete check_efd5e265efff_29 e :=
  met_iff check_efd5e265efff_29 e
example : tests check_efd5e265efff_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第六十二条（节选）　各级人民政府对审计查出问题整改不到位或者不进行整改的部门，应当给予通报批评，并相应调减或者取消部门违规使用的专项资金。
同案两步履行核对
-/
def check_18f635aab24a_62 : Rule :=
  ⟨"各级人民政府对审计查出问题整改不到位或者不进行整改的部门，应当", "给予通报批评", "并", "相应调减或者取消部门违规使用的专项资金", .must⟩
theorem rule_18f635aab24a_62 (e : Evidence) :
    review check_18f635aab24a_62 e = .met ↔ complete check_18f635aab24a_62 e :=
  met_iff check_18f635aab24a_62 e
example : tests check_18f635aab24a_62 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十条（节选）　开采矿泉水应当在水源地就近引流灌装，不得以任何方式运输至异地灌装。
同案履行及禁止核对
-/
def check_c29aecaf7aab_20 : Rule :=
  ⟨"开采矿泉水应当", "在水源地就近引流灌装", "不得", "以任何方式运输至异地灌装", .mustNot⟩
theorem rule_c29aecaf7aab_20 (e : Evidence) :
    review check_c29aecaf7aab_20 e = .met ↔ complete check_c29aecaf7aab_20 e :=
  met_iff check_c29aecaf7aab_20 e
example : tests check_c29aecaf7aab_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二十九条（节选）　在查处违法犯罪案件过程中，办案机关作为证据扣押的与高句丽王城、王陵及贵族墓葬有关的文物，应当妥善保管，并在结案后及时、无偿移交省人民政府文物行政主管部门指定的国有文物收藏单位或者合法持有人收藏。
同案两步履行核对
-/
def check_37f9f0266aea_29 : Rule :=
  ⟨"在查处违法犯罪案件过程中，办案机关作为证据扣押的与高句丽王城、王陵及贵族墓葬有关的文物，应当", "妥善保管", "并", "在结案后及时、无偿移交省人民政府文物行政主管部门指定的国有文物收藏单位或者合法持有人收藏", .must⟩
theorem rule_37f9f0266aea_29 (e : Evidence) :
    review check_37f9f0266aea_29 e = .met ↔ complete check_37f9f0266aea_29 e :=
  met_iff check_37f9f0266aea_29 e
example : tests check_37f9f0266aea_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第十二条（节选）　当高速公路存有积水或者积雪，影响高速公路运行安全，尚未达到关闭程度时，高速公路经营管理单位应当对过往车辆进行提示，并及时清除积水或者积雪。
同案两步履行核对
-/
def check_b7611b55c640_12 : Rule :=
  ⟨"当高速公路存有积水或者积雪，影响高速公路运行安全，尚未达到关闭程度时，高速公路经营管理单位应当", "对过往车辆进行提示", "并", "及时清除积水或者积雪", .must⟩
theorem rule_b7611b55c640_12 (e : Evidence) :
    review check_b7611b55c640_12 e = .met ↔ complete check_b7611b55c640_12 e :=
  met_iff check_b7611b55c640_12 e
example : tests check_b7611b55c640_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第二十四条（节选）　高速公路收费及其他网络系统由高速公路管理机构统一规划，收费单位应当按照国家规定的标准和技术规范负责建设和维护，并提供服务。
同案两步履行核对
-/
def check_b7611b55c640_24 : Rule :=
  ⟨"高速公路收费及其他网络系统由高速公路管理机构统一规划，收费单位应当", "按照国家规定的标准和技术规范负责建设和维护", "并", "提供服务", .must⟩
theorem rule_b7611b55c640_24 (e : Evidence) :
    review check_b7611b55c640_24 e = .met ↔ complete check_b7611b55c640_24 e :=
  met_iff check_b7611b55c640_24 e
example : tests check_b7611b55c640_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
