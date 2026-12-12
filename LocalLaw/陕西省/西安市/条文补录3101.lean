import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第二十四条（节选）　职工代表大会可以根据企业实际需要，建立职工代表大会团（组）长联席会议制度。
可选组织及规划
-/
def check_fbb1087d55a0_24 : Rule := ⟨"职工代表大会", none, some "根据企业实际需要", .organization, "建立", "职工代表大会团（组）长联席会议制度"⟩
theorem rule_fbb1087d55a0_24 (e : Evidence) (c : Claim) :
    review check_fbb1087d55a0_24 e c = .supported ↔ supported check_fbb1087d55a0_24 e c :=
  supported_iff check_fbb1087d55a0_24 e c
example : tests check_fbb1087d55a0_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第二十六条（节选）　在小型企业比较集中的区域、行业，可以联合建立区域或者行业职工代表大会。
可选组织及规划
-/
def check_fbb1087d55a0_26 : Rule := ⟨"在小型企业比较集中的区域、行业，", none, some "联合", .organization, "建立", "区域或者行业职工代表大会"⟩
theorem rule_fbb1087d55a0_26 (e : Evidence) (c : Claim) :
    review check_fbb1087d55a0_26 e c = .supported ↔ supported check_fbb1087d55a0_26 e c :=
  supported_iff check_fbb1087d55a0_26 e c
example : tests check_fbb1087d55a0_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十二条（节选）　职工和职工代表对厂务公开的事项可以提出合理化建议，
可选申请及提议
-/
def check_fbb1087d55a0_32 : Rule := ⟨"职工和职工代表对厂务公开的事项", none, none, .request, "提出", "合理化建议"⟩
theorem rule_fbb1087d55a0_32 (e : Evidence) (c : Claim) :
    review check_fbb1087d55a0_32 e c = .supported ↔ supported check_fbb1087d55a0_32 e c :=
  supported_iff check_fbb1087d55a0_32 e c
example : tests check_fbb1087d55a0_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三十条（节选）　消费者协会可以参与有关行政部门对商品和服务的质量、计量、价格、安全、卫生、规格、包装、商标、广告等进行监督检查，
可选组织及规划
-/
def check_7193f0a2cdcc_30 : Rule := ⟨"消费者协会", none, none, .organization, "参与", "有关行政部门对商品和服务的质量、计量、价格、安全、卫生、规格、包装、商标、广告等进行监督检查"⟩
theorem rule_7193f0a2cdcc_30 (e : Evidence) (c : Claim) :
    review check_7193f0a2cdcc_30 e c = .supported ↔ supported check_7193f0a2cdcc_30 e c :=
  supported_iff check_7193f0a2cdcc_30 e c
example : tests check_7193f0a2cdcc_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第十二条（节选）　在确保公共汽车客运服务设施使用功能及规模的前提下，其用地范围内的地上地下空间可以按照市场化原则实施土地综合开发利用。
可选办理方式
-/
def check_deb1de553f84_12 : Rule := ⟨"在确保公共汽车客运服务设施使用功能及规模的前提下，其用地范围内的地上地下空间", none, some "按照市场化原则", .method, "实施", "土地综合开发利用"⟩
theorem rule_deb1de553f84_12 (e : Evidence) (c : Claim) :
    review check_deb1de553f84_12 e c = .supported ↔ supported check_deb1de553f84_12 e c :=
  supported_iff check_deb1de553f84_12 e c
example : tests check_deb1de553f84_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定。
可选决策程序
-/
def check_3c64ec771c33_9 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定"⟩
theorem rule_3c64ec771c33_9 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_9 e c = .supported ↔ supported check_3c64ec771c33_9 e c :=
  supported_iff check_3c64ec771c33_9 e c
example : tests check_3c64ec771c33_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第二十条（节选）　专门委员会和常务委员会工作委员会进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_3c64ec771c33_20 : Rule := ⟨"专门委员会和常务委员会工作委员会进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_3c64ec771c33_20 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_20 e c = .supported ↔ supported check_3c64ec771c33_20 e c :=
  supported_iff check_3c64ec771c33_20 e c
example : tests check_3c64ec771c33_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_3c64ec771c33_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_3c64ec771c33_25 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_25 e c = .supported ↔ supported check_3c64ec771c33_25 e c :=
  supported_iff check_3c64ec771c33_25 e c
example : tests check_3c64ec771c33_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_3c64ec771c33_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_3c64ec771c33_27 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_27 e c = .supported ↔ supported check_3c64ec771c33_27 e c :=
  supported_iff check_3c64ec771c33_27 e c
example : tests check_3c64ec771c33_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十三条（节选）　常务委员会会议审议法规案，根据需要，可以召开联组会议或者全体会议对法规草案中的主要问题进行讨论。
可选议事与提交程序
-/
def check_3c64ec771c33_33 : Rule := ⟨"常务委员会会议审议法规案，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议对法规草案中的主要问题进行讨论"⟩
theorem rule_3c64ec771c33_33 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_33 e c = .supported ↔ supported check_3c64ec771c33_33 e c :=
  supported_iff check_3c64ec771c33_33 e c
example : tests check_3c64ec771c33_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十六条（节选）　有关的专门委员会或者常务委员会工作委员会审议、审查法规案时，可以邀请其他专门委员会成员或者有关的常务委员会工作委员会负责人列席会议，
可选委托、授权及邀请
-/
def check_3c64ec771c33_36 : Rule := ⟨"有关的专门委员会或者常务委员会工作委员会审议、审查法规案时，", none, none, .entrust, "邀请", "其他专门委员会成员或者有关的常务委员会工作委员会负责人列席会议"⟩
theorem rule_3c64ec771c33_36 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_36 e c = .supported ↔ supported check_3c64ec771c33_36 e c :=
  supported_iff check_3c64ec771c33_36 e c
example : tests check_3c64ec771c33_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第四十七条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议可以决定终止或者延期审议，
可选决策程序
-/
def check_3c64ec771c33_47 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议", none, none, .decision, "决定", "终止或者延期审议"⟩
theorem rule_3c64ec771c33_47 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_47 e c = .supported ↔ supported check_3c64ec771c33_47 e c :=
  supported_iff check_3c64ec771c33_47 e c
example : tests check_3c64ec771c33_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第四十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_3c64ec771c33_48 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_3c64ec771c33_48 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_48 e c = .supported ↔ supported check_3c64ec771c33_48 e c :=
  supported_iff check_3c64ec771c33_48 e c
example : tests check_3c64ec771c33_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五十条（节选）　常务委员会报请批准的法规，在省人民代表大会常务委员会批准前，常务委员会可以要求撤回。
可选申请及提议
-/
def check_3c64ec771c33_50 : Rule := ⟨"常务委员会报请批准的法规，在省人民代表大会常务委员会批准前，常务委员会", none, none, .request, "要求", "撤回"⟩
theorem rule_3c64ec771c33_50 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_50 e c = .supported ↔ supported check_3c64ec771c33_50 e c :=
  supported_iff check_3c64ec771c33_50 e c
example : tests check_3c64ec771c33_50 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十一条（节选）　城建档案馆可以通过社会征集、接受捐赠等方式丰富馆藏档案。
可选办理方式
-/
def check_9c186aef0df5_31 : Rule := ⟨"城建档案馆", none, none, .method, "通过", "社会征集、接受捐赠等方式丰富馆藏档案"⟩
theorem rule_9c186aef0df5_31 (e : Evidence) (c : Claim) :
    review check_9c186aef0df5_31 e c = .supported ↔ supported check_9c186aef0df5_31 e c :=
  supported_iff check_9c186aef0df5_31 e c
example : tests check_9c186aef0df5_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十二条（节选）　因城市公共供水水源不足等特殊情况，无法保障正常供水时，经同级人民政府批准，水行政主管部门可以采取临时限制措施，
可选办理方式
-/
def check_ae05c865e4a8_12 : Rule := ⟨"因城市公共供水水源不足等特殊情况，无法保障正常供水时，经同级人民政府批准，水行政主管部门", some "经同级人民政府批准", none, .method, "采取", "临时限制措施"⟩
theorem rule_ae05c865e4a8_12 (e : Evidence) (c : Claim) :
    review check_ae05c865e4a8_12 e c = .supported ↔ supported check_ae05c865e4a8_12 e c :=
  supported_iff check_ae05c865e4a8_12 e c
example : tests check_ae05c865e4a8_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第七条（节选）　企业开业或者投产一年内未建立工会的，上级工会可以派员指导、帮助企业职工组建工会，
可选委托、授权及邀请
-/
def check_8c883f548e4a_7 : Rule := ⟨"企业开业或者投产一年内未建立工会的，上级工会", none, none, .entrust, "派员", "指导、帮助企业职工组建工会"⟩
theorem rule_8c883f548e4a_7 (e : Evidence) (c : Claim) :
    review check_8c883f548e4a_7 e c = .supported ↔ supported check_8c883f548e4a_7 e c :=
  supported_iff check_8c883f548e4a_7 e c
example : tests check_8c883f548e4a_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第十八条（节选）　企业由于生产经营需要，经与工会和劳动者协商后可以延长工作时间。
可选决策程序
-/
def check_8c883f548e4a_18 : Rule := ⟨"企业由于生产经营需要，经与工会和劳动者协商后", none, none, .decision, "延长", "工作时间"⟩
theorem rule_8c883f548e4a_18 (e : Evidence) (c : Claim) :
    review check_8c883f548e4a_18 e c = .supported ↔ supported check_8c883f548e4a_18 e c :=
  supported_iff check_8c883f548e4a_18 e c
example : tests check_8c883f548e4a_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二十五条（节选）　自愿实施严于许可排放浓度和排放量且在排污许可证中载明的企业事业单位，符合条件的可以享受相关环保、资源综合利用等方面的优惠政策。
可选办理方式
-/
def check_cb6296618fdc_25 : Rule := ⟨"自愿实施严于许可排放浓度和排放量且在排污许可证中载明的企业事业单位，符合条件的", none, none, .method, "享受", "相关环保、资源综合利用等方面的优惠政策"⟩
theorem rule_cb6296618fdc_25 (e : Evidence) (c : Claim) :
    review check_cb6296618fdc_25 e c = .supported ↔ supported check_cb6296618fdc_25 e c :=
  supported_iff check_cb6296618fdc_25 e c
example : tests check_cb6296618fdc_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第三十七条（节选）　实施节能监察可以聘请第三方机构或者专家提供技术支持。
可选委托、授权及邀请
-/
def check_a705fd01a9b7_37 : Rule := ⟨"实施节能监察", none, none, .entrust, "聘请", "第三方机构或者专家提供技术支持"⟩
theorem rule_a705fd01a9b7_37 (e : Evidence) (c : Claim) :
    review check_a705fd01a9b7_37 e c = .supported ↔ supported check_a705fd01a9b7_37 e c :=
  supported_iff check_a705fd01a9b7_37 e c
example : tests check_a705fd01a9b7_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十八条（节选）　市人民政府、市中级人民法院、市人民检察院可以根据本条例的规定，制定实施办法。
可选组织及规划
-/
def check_9d14d03d1de7_28 : Rule := ⟨"市人民政府、市中级人民法院、市人民检察院", none, some "根据本条例的规定", .organization, "制定", "实施办法"⟩
theorem rule_9d14d03d1de7_28 (e : Evidence) (c : Claim) :
    review check_9d14d03d1de7_28 e c = .supported ↔ supported check_9d14d03d1de7_28 e c :=
  supported_iff check_9d14d03d1de7_28 e c
example : tests check_9d14d03d1de7_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四十六条（节选）　承担文明行为促进工作职责的有关行政管理部门和单位，可以聘请文明行为劝导员、监督员，
可选委托、授权及邀请
-/
def check_b941546247ee_46 : Rule := ⟨"承担文明行为促进工作职责的有关行政管理部门和单位，", none, none, .entrust, "聘请", "文明行为劝导员、监督员"⟩
theorem rule_b941546247ee_46 (e : Evidence) (c : Claim) :
    review check_b941546247ee_46 e c = .supported ↔ supported check_b941546247ee_46 e c :=
  supported_iff check_b941546247ee_46 e c
example : tests check_b941546247ee_46 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三十二条（节选）　单位和个人持有合法证明材料和证件，可以利用档案馆已开放的档案。
可选办理方式
-/
def check_99e3e5a0c876_32 : Rule := ⟨"单位和个人持有合法证明材料和证件，", none, none, .method, "利用", "档案馆已开放的档案"⟩
theorem rule_99e3e5a0c876_32 (e : Evidence) (c : Claim) :
    review check_99e3e5a0c876_32 e c = .supported ↔ supported check_99e3e5a0c876_32 e c :=
  supported_iff check_99e3e5a0c876_32 e c
example : tests check_99e3e5a0c876_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十八条（节选）　对污染水环境、损害社会公共利益的行为，检察机关、法律规定的其他机关和符合条件的社会组织可以依法提起环境公益诉讼。
可选申请及提议
-/
def check_13c7196527c7_28 : Rule := ⟨"对污染水环境、损害社会公共利益的行为，检察机关、法律规定的其他机关和符合条件的社会组织", none, some "依法", .request, "提起", "环境公益诉讼"⟩
theorem rule_13c7196527c7_28 (e : Evidence) (c : Claim) :
    review check_13c7196527c7_28 e c = .supported ↔ supported check_13c7196527c7_28 e c :=
  supported_iff check_13c7196527c7_28 e c
example : tests check_13c7196527c7_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第七十五条（节选）　业主、业主委员会、物业管理委员会、物业服务企业、专业经营单位、建设单位之间在物业管理服务活动中发生争议的，可以要求物业所在地街道办事处、镇人民政府或者开发区管理委员会调解，
可选申请及提议
-/
def check_299bd6a0a564_75 : Rule := ⟨"业主、业主委员会、物业管理委员会、物业服务企业、专业经营单位、建设单位之间在物业管理服务活动中发生争议的，", none, none, .request, "要求", "物业所在地街道办事处、镇人民政府或者开发区管理委员会调解"⟩
theorem rule_299bd6a0a564_75 (e : Evidence) (c : Claim) :
    review check_299bd6a0a564_75 e c = .supported ↔ supported check_299bd6a0a564_75 e c :=
  supported_iff check_299bd6a0a564_75 e c
example : tests check_299bd6a0a564_75 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第二十条（节选）　经纪人可以组建经纪人协会。
可选组织及规划
-/
def check_4aaf1f404228_20 : Rule := ⟨"经纪人", none, none, .organization, "组建", "经纪人协会"⟩
theorem rule_4aaf1f404228_20 (e : Evidence) (c : Claim) :
    review check_4aaf1f404228_20 e c = .supported ↔ supported check_4aaf1f404228_20 e c :=
  supported_iff check_4aaf1f404228_20 e c
example : tests check_4aaf1f404228_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第十条（节选）　市人大财经委员会初步审查预算草案时，可以要求市政府有关部门和单位提供预算情况，
可选申请及提议
-/
def check_e4794d8d1fb3_10 : Rule := ⟨"市人大财经委员会初步审查预算草案时，", none, none, .request, "要求", "市政府有关部门和单位提供预算情况"⟩
theorem rule_e4794d8d1fb3_10 (e : Evidence) (c : Claim) :
    review check_e4794d8d1fb3_10 e c = .supported ↔ supported check_e4794d8d1fb3_10 e c :=
  supported_iff check_e4794d8d1fb3_10 e c
example : tests check_e4794d8d1fb3_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第十六条（节选）　市人大常委会对预算执行中的重大问题可以依法组织特定问题调查委员会进行调查，
可选组织及规划
-/
def check_e4794d8d1fb3_16 : Rule := ⟨"市人大常委会对预算执行中的重大问题", none, some "依法", .organization, "组织", "特定问题调查委员会进行调查"⟩
theorem rule_e4794d8d1fb3_16 (e : Evidence) (c : Claim) :
    review check_e4794d8d1fb3_16 e c = .supported ↔ supported check_e4794d8d1fb3_16 e c :=
  supported_iff check_e4794d8d1fb3_16 e c
example : tests check_e4794d8d1fb3_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
