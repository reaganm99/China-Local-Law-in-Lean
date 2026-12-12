import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第七条（节选）　专业技术人员可以参加本单位、本系统组织的学习培训和有计划、有考核的自学，
可选议事与提交程序
-/
def check_2a212e78adea_7 : Rule := ⟨"专业技术人员", none, none, .convene, "参加", "本单位、本系统组织的学习培训和有计划、有考核的自学"⟩
theorem rule_2a212e78adea_7 (e : Evidence) (c : Claim) :
    review check_2a212e78adea_7 e c = .supported ↔ supported check_2a212e78adea_7 e c :=
  supported_iff check_2a212e78adea_7 e c
example : tests check_2a212e78adea_7 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第十四条（节选）　执法检查中发现的突出问题，常务委员会可以依法组织调查，
可选组织及规划
-/
def check_b3983d5759e7_14 : Rule := ⟨"执法检查中发现的突出问题，常务委员会", none, some "依法", .organization, "组织", "调查"⟩
theorem rule_b3983d5759e7_14 (e : Evidence) (c : Claim) :
    review check_b3983d5759e7_14 e c = .supported ↔ supported check_b3983d5759e7_14 e c :=
  supported_iff check_b3983d5759e7_14 e c
example : tests check_b3983d5759e7_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十六条（节选）　拒不卸载的，公路管理机构可以组织代为卸载，
可选组织及规划
-/
def check_730129860432_26 : Rule := ⟨"拒不卸载的，公路管理机构", none, none, .organization, "组织", "代为卸载"⟩
theorem rule_730129860432_26 (e : Evidence) (c : Claim) :
    review check_730129860432_26 e c = .supported ↔ supported check_730129860432_26 e c :=
  supported_iff check_730129860432_26 e c
example : tests check_730129860432_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二十条（节选）　市人民代表大会代表联名或者常务委员会组成人员联名提出地方性法规案的，可以自行起草地方性法规，
可选组织及规划
-/
def check_7b2fa61a8f39_20 : Rule := ⟨"市人民代表大会代表联名或者常务委员会组成人员联名提出地方性法规案的，", none, some "自行", .organization, "起草", "地方性法规"⟩
theorem rule_7b2fa61a8f39_20 (e : Evidence) (c : Claim) :
    review check_7b2fa61a8f39_20 e c = .supported ↔ supported check_7b2fa61a8f39_20 e c :=
  supported_iff check_7b2fa61a8f39_20 e c
example : tests check_7b2fa61a8f39_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第三十七条（节选）　有关的专门委员会、常务委员会工作机构审议或者审查地方性法规案时，根据需要，可以要求有关机关、组织的负责人到会说明情况，
可选申请及提议
-/
def check_7b2fa61a8f39_37 : Rule := ⟨"有关的专门委员会、常务委员会工作机构审议或者审查地方性法规案时，根据需要，", some "根据需要", none, .request, "要求", "有关机关、组织的负责人到会说明情况"⟩
theorem rule_7b2fa61a8f39_37 (e : Evidence) (c : Claim) :
    review check_7b2fa61a8f39_37 e c = .supported ↔ supported check_7b2fa61a8f39_37 e c :=
  supported_iff check_7b2fa61a8f39_37 e c
example : tests check_7b2fa61a8f39_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第四十九条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_7b2fa61a8f39_49 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_7b2fa61a8f39_49 (e : Evidence) (c : Claim) :
    review check_7b2fa61a8f39_49 e c = .supported ↔ supported check_7b2fa61a8f39_49 e c :=
  supported_iff check_7b2fa61a8f39_49 e c
example : tests check_7b2fa61a8f39_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第五十条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_7b2fa61a8f39_50 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_7b2fa61a8f39_50 (e : Evidence) (c : Claim) :
    review check_7b2fa61a8f39_50 e c = .supported ↔ supported check_7b2fa61a8f39_50 e c :=
  supported_iff check_7b2fa61a8f39_50 e c
example : tests check_7b2fa61a8f39_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第六十九条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂、存在重大意见分歧或者涉及利益关系重大调整的地方性法规草案，可以开展立法协商，
可选组织及规划
-/
def check_7b2fa61a8f39_69 : Rule := ⟨"编制立法规划、立法计划，起草、修改法律关系复杂、存在重大意见分歧或者涉及利益关系重大调整的地方性法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_7b2fa61a8f39_69 (e : Evidence) (c : Claim) :
    review check_7b2fa61a8f39_69 e c = .supported ↔ supported check_7b2fa61a8f39_69 e c :=
  supported_iff check_7b2fa61a8f39_69 e c
example : tests check_7b2fa61a8f39_69 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第九条（节选）　古建筑比较集中的街道、镇和村可以建立保护组织，
可选组织及规划
-/
def check_f7da12695197_9 : Rule := ⟨"古建筑比较集中的街道、镇和村", none, none, .organization, "建立", "保护组织"⟩
theorem rule_f7da12695197_9 (e : Evidence) (c : Claim) :
    review check_f7da12695197_9 e c = .supported ↔ supported check_f7da12695197_9 e c :=
  supported_iff check_f7da12695197_9 e c
example : tests check_f7da12695197_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三十一条（节选）　无法满足现行规范、标准的，在保障建筑结构安全、有利于保护利用的前提下，可以组织专家论证，
可选组织及规划
-/
def check_58fa8103b34b_31 : Rule := ⟨"无法满足现行规范、标准的，在保障建筑结构安全、有利于保护利用的前提下，", none, none, .organization, "组织", "专家论证"⟩
theorem rule_58fa8103b34b_31 (e : Evidence) (c : Claim) :
    review check_58fa8103b34b_31 e c = .supported ↔ supported check_58fa8103b34b_31 e c :=
  supported_iff check_58fa8103b34b_31 e c
example : tests check_58fa8103b34b_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第九条（节选）　有条件的县级市（区）妇女联合会可以建立社会性别平等评估机制。
可选组织及规划
-/
def check_d1d6580b7926_9 : Rule := ⟨"有条件的县级市（区）妇女联合会", none, none, .organization, "建立", "社会性别平等评估机制"⟩
theorem rule_d1d6580b7926_9 (e : Evidence) (c : Claim) :
    review check_d1d6580b7926_9 e c = .supported ↔ supported check_d1d6580b7926_9 e c :=
  supported_iff check_d1d6580b7926_9 e c
example : tests check_d1d6580b7926_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第二十七条（节选）　有条件的地区可以通过政府投资或者鼓励社会出资、捐助等方式单独设立妇女庇护场所。
可选办理方式
-/
def check_d1d6580b7926_27 : Rule := ⟨"有条件的地区", none, none, .method, "通过", "政府投资或者鼓励社会出资、捐助等方式单独设立妇女庇护场所"⟩
theorem rule_d1d6580b7926_27 (e : Evidence) (c : Claim) :
    review check_d1d6580b7926_27 e c = .supported ↔ supported check_d1d6580b7926_27 e c :=
  supported_iff check_d1d6580b7926_27 e c
example : tests check_d1d6580b7926_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第二十六条（节选）　县级市（区）人民政府可以利用闲置空地、未开通道路等作为智能网联汽车测试区（场），
可选办理方式
-/
def check_e722230d3549_26 : Rule := ⟨"县级市（区）人民政府", none, none, .method, "利用", "闲置空地、未开通道路等作为智能网联汽车测试区（场）"⟩
theorem rule_e722230d3549_26 (e : Evidence) (c : Claim) :
    review check_e722230d3549_26 e c = .supported ↔ supported check_e722230d3549_26 e c :=
  supported_iff check_e722230d3549_26 e c
example : tests check_e722230d3549_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十六条（节选）　档案馆可以通过报纸、刊物、图书、电台、电视台、网站等媒介或者采取陈列、展览等形式向社会公布档案。
可选办理方式
-/
def check_3bcc3d766935_36 : Rule := ⟨"档案馆", none, none, .method, "通过", "报纸、刊物、图书、电台、电视台、网站等媒介或者采取陈列、展览等形式向社会公布档案"⟩
theorem rule_3bcc3d766935_36 (e : Evidence) (c : Claim) :
    review check_3bcc3d766935_36 e c = .supported ↔ supported check_3bcc3d766935_36 e c :=
  supported_iff check_3bcc3d766935_36 e c
example : tests check_3bcc3d766935_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第三十条（节选）　因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的，市、县级市（区）人民政府可以采取资金补偿、人才培训、购买生态产品和服务等多种方式给予补偿。
可选办理方式
-/
def check_e1a12cb1528a_30 : Rule := ⟨"因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的，市、县级市（区）人民政府", none, none, .method, "采取", "资金补偿、人才培训、购买生态产品和服务等多种方式给予补偿"⟩
theorem rule_e1a12cb1528a_30 (e : Evidence) (c : Claim) :
    review check_e1a12cb1528a_30 e c = .supported ↔ supported check_e1a12cb1528a_30 e c :=
  supported_iff check_e1a12cb1528a_30 e c
example : tests check_e1a12cb1528a_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三条（节选）　既往无献血反应、符合健康检查要求的多次献血者，自愿献血的年龄可以延长至六十周岁。
可选决策程序
-/
def check_c99da1dd989b_3 : Rule := ⟨"既往无献血反应、符合健康检查要求的多次献血者，自愿献血的年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_c99da1dd989b_3 (e : Evidence) (c : Claim) :
    review check_c99da1dd989b_3 e c = .supported ↔ supported check_c99da1dd989b_3 e c :=
  supported_iff check_c99da1dd989b_3 e c
example : tests check_c99da1dd989b_3 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第十八条（节选）　项目承担者可以通过自行投资实施转化、向他人转让、联合他人共同实施转化、许可他人使用或者作价投资等形式进行转化。
可选办理方式
-/
def check_89dce6e46fe9_18 : Rule := ⟨"项目承担者", none, none, .method, "通过", "自行投资实施转化、向他人转让、联合他人共同实施转化、许可他人使用或者作价投资等形式进行转化"⟩
theorem rule_89dce6e46fe9_18 (e : Evidence) (c : Claim) :
    review check_89dce6e46fe9_18 e c = .supported ↔ supported check_89dce6e46fe9_18 e c :=
  supported_iff check_89dce6e46fe9_18 e c
example : tests check_89dce6e46fe9_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第二十六条（节选）　有条件的用人单位，可以设置适当的场所，
可选组织及规划
-/
def check_d5bf01dbb330_26 : Rule := ⟨"有条件的用人单位，", none, none, .organization, "设置", "适当的场所"⟩
theorem rule_d5bf01dbb330_26 (e : Evidence) (c : Claim) :
    review check_d5bf01dbb330_26 e c = .supported ↔ supported check_d5bf01dbb330_26 e c :=
  supported_iff check_d5bf01dbb330_26 e c
example : tests check_d5bf01dbb330_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十三条（节选）　根据非物质文化遗产项目的特点和现状，可以采取抢救性保护、记忆性保护、生产性保护和区域性整体保护等方法实行分类保护。
可选办理方式
-/
def check_188240b1d970_13 : Rule := ⟨"根据非物质文化遗产项目的特点和现状，", none, none, .method, "采取", "抢救性保护、记忆性保护、生产性保护和区域性整体保护等方法实行分类保护"⟩
theorem rule_188240b1d970_13 (e : Evidence) (c : Claim) :
    review check_188240b1d970_13 e c = .supported ↔ supported check_188240b1d970_13 e c :=
  supported_iff check_188240b1d970_13 e c
example : tests check_188240b1d970_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
