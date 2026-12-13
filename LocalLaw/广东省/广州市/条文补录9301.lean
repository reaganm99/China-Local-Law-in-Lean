import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第八条（节选）　申领人才中介机构许可证的，按下列规定审批：（一）在市辖区设立的，报市人事行政管理部门审批；（二）中央、省属单位和外地单位在市辖区设立的，报市以上人事行政管理部门审批；（三）境外组织在市辖区设立的，按照国家有关规定执行。
按项核对办理规定
-/
def check_ae28ce52073e_8 : Rule :=
  ⟨"申领人才中介机构许可证的，按下列规定审批：", .standard, ["在市辖区设立的，报市人事行政管理部门审批", "中央、省属单位和外地单位在市辖区设立的，报市以上人事行政管理部门审批", "境外组织在市辖区设立的，按照国家有关规定执行"]⟩
theorem rule_ae28ce52073e_8 (i : Nat) (e : Evidence) :
    review check_ae28ce52073e_8 i e = positive check_ae28ce52073e_8.mode ↔
    e.scope check_ae28ce52073e_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae28ce52073e_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae28ce52073e_8 i e
example : tests check_ae28ce52073e_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第十三条（节选）　用人单位招聘人才，可按下列方式进行：（一）委托人才中介机构招聘；（二）通过新闻媒体、信息网络招聘；（三）通过人才交流会招聘；（四）法律、法规、规章允许的其他方式。
按项核对办理规定
-/
def check_ae28ce52073e_13 : Rule :=
  ⟨"用人单位招聘人才，可按下列方式进行：", .standard, ["委托人才中介机构招聘", "通过新闻媒体、信息网络招聘", "通过人才交流会招聘", "法律、法规、规章允许的其他方式"]⟩
theorem rule_ae28ce52073e_13 (i : Nat) (e : Evidence) :
    review check_ae28ce52073e_13 i e = positive check_ae28ce52073e_13.mode ↔
    e.scope check_ae28ce52073e_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae28ce52073e_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae28ce52073e_13 i e
example : tests check_ae28ce52073e_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第四条（节选）　代表议案的内容应当是属于市人民代表大会职权范围，需要提请市人民代表大会审议并且作出决议、决定的下列事项：（一）制定、修改和废止本市地方性法规；（二）有关保证宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的遵守和执行的事项；（三）有关本市行政区域内国民经济和社会发展计划、财政预算执行的重大事项；（四）有关本市行政区域内的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作的重大事项；（五）改变或者撤销市人民代表大会常务委员会不适当的决议、决定；（六）撤销市人民政府不适当的决定和命令；（七）有关保护全民所有和劳动群众集体所有的财产、公民和组织的合法财产，保障公民的人身权利、民主权利和法律规定的其他权利的重大事项；（八）宪法、法律规定的属于市人民代表大会职权范围的其他事项。
按项核对办理要求
-/
def check_9fcdfb0695fa_4 : Rule :=
  ⟨"代表议案的内容应当是属于市人民代表大会职权范围，需要提请市人民代表大会审议并且作出决议、决定的下列事项：", .duty, ["制定、修改和废止本市地方性法规", "有关保证宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的遵守和执行的事项", "有关本市行政区域内国民经济和社会发展计划、财政预算执行的重大事项", "有关本市行政区域内的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作的重大事项", "改变或者撤销市人民代表大会常务委员会不适当的决议、决定", "撤销市人民政府不适当的决定和命令", "有关保护全民所有和劳动群众集体所有的财产、公民和组织的合法财产，保障公民的人身权利、民主权利和法律规定的其他权利的重大事项", "宪法、法律规定的属于市人民代表大会职权范围的其他事项"]⟩
theorem rule_9fcdfb0695fa_4 (i : Nat) (e : Evidence) :
    review check_9fcdfb0695fa_4 i e = positive check_9fcdfb0695fa_4.mode ↔
    e.scope check_9fcdfb0695fa_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9fcdfb0695fa_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9fcdfb0695fa_4 i e
example : tests check_9fcdfb0695fa_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十六条（节选）　公共图书馆除按照本条例第三十五条规定提供基本服务外，还应当根据自身的业务能力提供下列服务：（一）为公众提供专题信息服务；（二）为国家机关决策提供信息服务；（三）为开展地方文献与地方历史文化研究提供服务。
按项核对办理要求
-/
def check_c0555304d246_36 : Rule :=
  ⟨"公共图书馆除按照本条例第三十五条规定提供基本服务外，还应当根据自身的业务能力提供下列服务：", .duty, ["为公众提供专题信息服务", "为国家机关决策提供信息服务", "为开展地方文献与地方历史文化研究提供服务"]⟩
theorem rule_c0555304d246_36 (i : Nat) (e : Evidence) :
    review check_c0555304d246_36 i e = positive check_c0555304d246_36.mode ↔
    e.scope check_c0555304d246_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0555304d246_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0555304d246_36 i e
example : tests check_c0555304d246_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十条（节选）　市、区人民政府应当按照下列规定确定历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落的保护责任人并向社会公布：（一）历史文化街区、历史风貌区所在地的街道办事处为保护责任人；（二）历史文化名镇所在地的镇人民政府、街道办事处为保护责任人；（三）历史文化名村、传统村落所在地的村民委员会、居民委员会为保护责任人；（四）市、区人民政府设立保护对象的保护管理组织的，该组织为保护责任人。
按项核对办理要求
-/
def check_f9130055c8cc_20 : Rule :=
  ⟨"市、区人民政府应当按照下列规定确定历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落的保护责任人并向社会公布：", .duty, ["历史文化街区、历史风貌区所在地的街道办事处为保护责任人", "历史文化名镇所在地的镇人民政府、街道办事处为保护责任人", "历史文化名村、传统村落所在地的村民委员会、居民委员会为保护责任人", "市、区人民政府设立保护对象的保护管理组织的，该组织为保护责任人"]⟩
theorem rule_f9130055c8cc_20 (i : Nat) (e : Evidence) :
    review check_f9130055c8cc_20 i e = positive check_f9130055c8cc_20.mode ↔
    e.scope check_f9130055c8cc_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9130055c8cc_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9130055c8cc_20 i e
example : tests check_f9130055c8cc_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十一条（节选）　餐饮服务经营者应当建立健全反餐饮浪费制度，执行国家、地方和行业有关标准，自觉遵守下列规定：（一）根据消费者需求可以提供小份、小量组合等不同规格、不同份量符合节约要求的餐品；（二）在餐饮服务场所醒目位置张贴或者摆放节约食物、文明用餐、杜绝浪费等标识标牌；（三）对服务人员进行点菜培训，在菜单上标注或者由服务人员提示餐品份量、建议消费人数等信息；（四）在订餐、点餐、加餐等环节提醒消费者适度点餐，发现消费者明显过量点餐的，主动进行提醒劝告；（五）不得误导、诱导消费者过量点餐；（六）在消费者用餐后提示消费者打包剩余饭菜，配备卫生环保的餐盒、餐袋等用具，提供打包服务；（七）明示服务项目和收费标准，不得设置最低消费额。
按项核对办理要求
-/
def check_dda2d2695802_11 : Rule :=
  ⟨"餐饮服务经营者应当建立健全反餐饮浪费制度，执行国家、地方和行业有关标准，自觉遵守下列规定：", .duty, ["根据消费者需求可以提供小份、小量组合等不同规格、不同份量符合节约要求的餐品", "在餐饮服务场所醒目位置张贴或者摆放节约食物、文明用餐、杜绝浪费等标识标牌", "对服务人员进行点菜培训，在菜单上标注或者由服务人员提示餐品份量、建议消费人数等信息", "在订餐、点餐、加餐等环节提醒消费者适度点餐，发现消费者明显过量点餐的，主动进行提醒劝告", "不得误导、诱导消费者过量点餐", "在消费者用餐后提示消费者打包剩余饭菜，配备卫生环保的餐盒、餐袋等用具，提供打包服务", "明示服务项目和收费标准，不得设置最低消费额"]⟩
theorem rule_dda2d2695802_11 (i : Nat) (e : Evidence) :
    review check_dda2d2695802_11 i e = positive check_dda2d2695802_11.mode ↔
    e.scope check_dda2d2695802_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dda2d2695802_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dda2d2695802_11 i e
example : tests check_dda2d2695802_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十条（节选）　市人民政府应当重点审核城中村改造方案的以下内容：（一）是否符合本条例第三条改造目标要求；（二）是否符合城中村改造刚性管控和控制性详细规划要求；（三）基础数据调查等现状评估工作情况；（四）改造意愿征询和方案征求意见情况；（五）改造项目资金和用地保障情况；（六）城中村产业疏解方案、产业规划和产业发展计划制定情况；（七）改造工作导则和标准规范等执行情况。
按项核对办理要求
-/
def check_b0f3d1000090_20 : Rule :=
  ⟨"市人民政府应当重点审核城中村改造方案的以下内容：", .duty, ["是否符合本条例第三条改造目标要求", "是否符合城中村改造刚性管控和控制性详细规划要求", "基础数据调查等现状评估工作情况", "改造意愿征询和方案征求意见情况", "改造项目资金和用地保障情况", "城中村产业疏解方案、产业规划和产业发展计划制定情况", "改造工作导则和标准规范等执行情况"]⟩
theorem rule_b0f3d1000090_20 (i : Nat) (e : Evidence) :
    review check_b0f3d1000090_20 i e = positive check_b0f3d1000090_20.mode ↔
    e.scope check_b0f3d1000090_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0f3d1000090_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0f3d1000090_20 i e
example : tests check_b0f3d1000090_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第三十七条（节选）　经登记的房地产他项权发生转移、变更或者依法终止的，当事人应当提交下列材料，申请转移登记、变更登记、注销登记：（一）申请书；（二）身份证明；（三）房地产他项权证；（四）证明房地产他项权发生转移、变更或者终止的文件。
按项核对办理要求
-/
def check_05334fdfe300_37 : Rule :=
  ⟨"经登记的房地产他项权发生转移、变更或者依法终止的，当事人应当提交下列材料，申请转移登记、变更登记、注销登记：", .duty, ["申请书", "身份证明", "房地产他项权证", "证明房地产他项权发生转移、变更或者终止的文件"]⟩
theorem rule_05334fdfe300_37 (i : Nat) (e : Evidence) :
    review check_05334fdfe300_37 i e = positive check_05334fdfe300_37.mode ↔
    e.scope check_05334fdfe300_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05334fdfe300_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_05334fdfe300_37 i e
example : tests check_05334fdfe300_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第八条（节选）　市、区人民政府对见义勇为人员应当根据其表现和贡献，给予下列单项或多项奖励：（一）通报嘉奖；（二）记功；（三）授予“见义勇为先进分子”称号。
按项核对办理要求
-/
def check_c3c0c3cf606d_8 : Rule :=
  ⟨"市、区人民政府对见义勇为人员应当根据其表现和贡献，给予下列单项或多项奖励：", .duty, ["通报嘉奖", "记功", "授予“见义勇为先进分子”称号"]⟩
theorem rule_c3c0c3cf606d_8 (i : Nat) (e : Evidence) :
    review check_c3c0c3cf606d_8 i e = positive check_c3c0c3cf606d_8.mode ↔
    e.scope check_c3c0c3cf606d_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3c0c3cf606d_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c3c0c3cf606d_8 i e
example : tests check_c3c0c3cf606d_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第三十三条（节选）　对乘客通过电信、互联网等方式提出的电召服务需求，巡游出租汽车驾驶员应当按照以下规定提供服务：（一）按照约定的时间和地点提供服务，因故不能履约的，应当按照相应流程取消订单并告知乘客；（二）电召接客途中应当放置或者显示“电召服务中”标志；（三）乘客未按照约定候车时，应当与乘客联系确认。
按项核对办理要求
-/
def check_78c65d315673_33 : Rule :=
  ⟨"对乘客通过电信、互联网等方式提出的电召服务需求，巡游出租汽车驾驶员应当按照以下规定提供服务：", .duty, ["按照约定的时间和地点提供服务，因故不能履约的，应当按照相应流程取消订单并告知乘客", "电召接客途中应当放置或者显示“电召服务中”标志", "乘客未按照约定候车时，应当与乘客联系确认"]⟩
theorem rule_78c65d315673_33 (i : Nat) (e : Evidence) :
    review check_78c65d315673_33 i e = positive check_78c65d315673_33.mode ↔
    e.scope check_78c65d315673_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_78c65d315673_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_78c65d315673_33 i e
example : tests check_78c65d315673_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十五条（节选）　市容环境卫生责任区的责任人应当按照下列要求，履行其责任区的市容环境卫生责任:（一）市容整洁，无乱摆设、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放；（二）环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，无蚊蝇孳生地；（三）按照规定设置环境卫生设施，并保持其整洁、完好。
按项核对办理要求
-/
def check_96bfb17d468d_15 : Rule :=
  ⟨"市容环境卫生责任区的责任人应当按照下列要求，履行其责任区的市容环境卫生责任:", .duty, ["市容整洁，无乱摆设、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放", "环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，无蚊蝇孳生地", "按照规定设置环境卫生设施，并保持其整洁、完好"]⟩
theorem rule_96bfb17d468d_15 (i : Nat) (e : Evidence) :
    review check_96bfb17d468d_15 i e = positive check_96bfb17d468d_15.mode ↔
    e.scope check_96bfb17d468d_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96bfb17d468d_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_96bfb17d468d_15 i e
example : tests check_96bfb17d468d_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四十六条（节选）　旅行社的下列行为应当事先征得旅游者书面同意：（一）将已签约的旅游者转给其他旅行社出团或者与其他旅行社联合出团的；（二）在合同约定的范围以外增加服务项目需要收取费用的；（三）变更或者调整合同约定的旅游项目和服务标准的。
按项核对办理要求
-/
def check_f7b9a5611aae_46 : Rule :=
  ⟨"旅行社的下列行为应当事先征得旅游者书面同意：", .duty, ["将已签约的旅游者转给其他旅行社出团或者与其他旅行社联合出团的", "在合同约定的范围以外增加服务项目需要收取费用的", "变更或者调整合同约定的旅游项目和服务标准的"]⟩
theorem rule_f7b9a5611aae_46 (i : Nat) (e : Evidence) :
    review check_f7b9a5611aae_46 i e = positive check_f7b9a5611aae_46.mode ↔
    e.scope check_f7b9a5611aae_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7b9a5611aae_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7b9a5611aae_46 i e
example : tests check_f7b9a5611aae_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十三条（节选）　残疾人无劳动能力、无生活来源又无法定抚养人、赡养人、扶养人，或者其法定抚养人、赡养人、扶养人无抚养、赡养、扶养能力的，按照下列规定获得救济：（一）属于城市户籍的残疾人，享受全额城镇居民最低生活保障金；（二）属于农村户籍的残疾人，由区人民政府纳入五保供养。
按项核对办理规定
-/
def check_44d37c6babfb_33 : Rule :=
  ⟨"残疾人无劳动能力、无生活来源又无法定抚养人、赡养人、扶养人，或者其法定抚养人、赡养人、扶养人无抚养、赡养、扶养能力的，按照下列规定获得救济：", .standard, ["属于城市户籍的残疾人，享受全额城镇居民最低生活保障金", "属于农村户籍的残疾人，由区人民政府纳入五保供养"]⟩
theorem rule_44d37c6babfb_33 (i : Nat) (e : Evidence) :
    review check_44d37c6babfb_33 i e = positive check_44d37c6babfb_33.mode ↔
    e.scope check_44d37c6babfb_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_44d37c6babfb_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_44d37c6babfb_33 i e
example : tests check_44d37c6babfb_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第八条（节选）　物业服务行业协会应当在房屋行政主管部门的指导和监督下，维护物业服务人的合法权益，采取下列措施促进行业规范、持续、健康发展，提升物业服务水平：（一）依法加强行业自律，建立健全物业服务人及其从业人员的自律和诚信管理制度；（二）制定物业服务标准和物业服务费市场参考价；（三）调解物业服务纠纷，维护公平竞争的市场秩序；（四）推行智慧物业服务，倡导物业服务人采用新技术、新方法推动资源节约和环境保护，提升物业服务水平；（五）组织开展物业管理相关法律法规、物业服务标准、专业服务等行业培训，提升物业服务人及其从业人员的服务水平；（六）对物业服务人及其从业人员的服务质量和行为进行监督，发现有违法行为的，应当向相关行政管理部门报告。
按项核对办理要求
-/
def check_0297df22a88d_8 : Rule :=
  ⟨"物业服务行业协会应当在房屋行政主管部门的指导和监督下，维护物业服务人的合法权益，采取下列措施促进行业规范、持续、健康发展，提升物业服务水平：", .duty, ["依法加强行业自律，建立健全物业服务人及其从业人员的自律和诚信管理制度", "制定物业服务标准和物业服务费市场参考价", "调解物业服务纠纷，维护公平竞争的市场秩序", "推行智慧物业服务，倡导物业服务人采用新技术、新方法推动资源节约和环境保护，提升物业服务水平", "组织开展物业管理相关法律法规、物业服务标准、专业服务等行业培训，提升物业服务人及其从业人员的服务水平", "对物业服务人及其从业人员的服务质量和行为进行监督，发现有违法行为的，应当向相关行政管理部门报告"]⟩
theorem rule_0297df22a88d_8 (i : Nat) (e : Evidence) :
    review check_0297df22a88d_8 i e = positive check_0297df22a88d_8.mode ↔
    e.scope check_0297df22a88d_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0297df22a88d_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0297df22a88d_8 i e
example : tests check_0297df22a88d_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第五十八条（节选）　对物业服务区域内共用部位、共用设施设备现场查验前，建设单位应当向物业服务企业移交下列资料：（一）物业的报建、批准文件，竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管线工程竣工图等竣工验收资料；（二）共用设施设备的清单、排水管网平面图、买卖合同复印件，共用设施设备的安装、使用和维护保养等技术资料；（三）共用部位、共用设施设备的质量保修文件和使用说明文件；（四）供水、排水、供电、供气、通信、有线电视等准许使用文件；（五）物业的使用、维护、管理必需的其他资料。
按项核对办理要求
-/
def check_0297df22a88d_58 : Rule :=
  ⟨"对物业服务区域内共用部位、共用设施设备现场查验前，建设单位应当向物业服务企业移交下列资料：", .duty, ["物业的报建、批准文件，竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管线工程竣工图等竣工验收资料", "共用设施设备的清单、排水管网平面图、买卖合同复印件，共用设施设备的安装、使用和维护保养等技术资料", "共用部位、共用设施设备的质量保修文件和使用说明文件", "供水、排水、供电、供气、通信、有线电视等准许使用文件", "物业的使用、维护、管理必需的其他资料"]⟩
theorem rule_0297df22a88d_58 (i : Nat) (e : Evidence) :
    review check_0297df22a88d_58 i e = positive check_0297df22a88d_58.mode ↔
    e.scope check_0297df22a88d_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0297df22a88d_58 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0297df22a88d_58 i e
example : tests check_0297df22a88d_58 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第十二条（节选）　生态公益林的区划界定后，市林业行政主管部门应当拟定国家级、省级和市级生态公益林分级方案，征求市人民政府有关部门意见，并按照下列规定报送批准后向社会公布：（一）市级生态公益林由市人民政府批准；（二）国家级和省级生态公益林经市人民政府同意后，按照国家和省有关规定报送批准。
按项核对办理要求
-/
def check_94541b94951b_12 : Rule :=
  ⟨"生态公益林的区划界定后，市林业行政主管部门应当拟定国家级、省级和市级生态公益林分级方案，征求市人民政府有关部门意见，并按照下列规定报送批准后向社会公布：", .duty, ["市级生态公益林由市人民政府批准", "国家级和省级生态公益林经市人民政府同意后，按照国家和省有关规定报送批准"]⟩
theorem rule_94541b94951b_12 (i : Nat) (e : Evidence) :
    review check_94541b94951b_12 i e = positive check_94541b94951b_12.mode ↔
    e.scope check_94541b94951b_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94541b94951b_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_94541b94951b_12 i e
example : tests check_94541b94951b_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第十条（节选）　禁止任何单位和个人实施下列非法改装、加装电动自行车的行为：（一）破解防篡改设计，改装电动机、控制器、蓄电池。（二）拆除或者改动限速装置，使最高设计时速超过强制性国家标准。（三）更换不符合国家标准、行业标准的电动机、蓄电池、控制器。（四）加装蓄电池，加装伞具、车篷、车厢等改变电动自行车外形结构影响通行安全的装置。（五）加装或者改装高强度照明装置、反光装置、高分贝喇叭、音响等影响通行安全的设备。（六）其他更改最高设计车速等原车出厂设置技术参数和影响通行安全的非法改装、加装行为。
按项核对明列禁止
-/
def check_4d4de3aad202_10 : Rule :=
  ⟨"禁止任何单位和个人实施下列非法改装、加装电动自行车的行为：", .ban, ["破解防篡改设计，改装电动机、控制器、蓄电池", "拆除或者改动限速装置，使最高设计时速超过强制性国家标准", "更换不符合国家标准、行业标准的电动机、蓄电池、控制器", "加装蓄电池，加装伞具、车篷、车厢等改变电动自行车外形结构影响通行安全的装置", "加装或者改装高强度照明装置、反光装置、高分贝喇叭、音响等影响通行安全的设备", "其他更改最高设计车速等原车出厂设置技术参数和影响通行安全的非法改装、加装行为"]⟩
theorem rule_4d4de3aad202_10 (i : Nat) (e : Evidence) :
    review check_4d4de3aad202_10 i e = positive check_4d4de3aad202_10.mode ↔
    e.scope check_4d4de3aad202_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d4de3aad202_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d4de3aad202_10 i e
example : tests check_4d4de3aad202_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第四十四条（节选）　即时配送等民生服务企业应当采取下列安全管理措施：（一）定期组织驾驶人学习道路交通安全和电动自行车法律法规。（二）督促驾驶人按照规定驾驶悬挂专用号牌电动自行车，依法驾驶并及时处理道路交通违法行为。（三）督促驾驶人规范停放电动自行车和进行安全充电。
按项核对办理要求
-/
def check_4d4de3aad202_44 : Rule :=
  ⟨"即时配送等民生服务企业应当采取下列安全管理措施：", .duty, ["定期组织驾驶人学习道路交通安全和电动自行车法律法规", "督促驾驶人按照规定驾驶悬挂专用号牌电动自行车，依法驾驶并及时处理道路交通违法行为", "督促驾驶人规范停放电动自行车和进行安全充电"]⟩
theorem rule_4d4de3aad202_44 (i : Nat) (e : Evidence) :
    review check_4d4de3aad202_44 i e = positive check_4d4de3aad202_44.mode ↔
    e.scope check_4d4de3aad202_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d4de3aad202_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d4de3aad202_44 i e
example : tests check_4d4de3aad202_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第八条（节选）　鼓励学术团体、行业协会、产业技术联盟、基金会、企业等组织和个人开展下列活动：（一）参与科技创新政策制定、规划编制、技术标准制定、科技成果转化、科学普及等；（二）为科技创新活动提供资金支持；（三）通过设立科学技术奖等方式对科技创新进行奖励；（四）提供信息、中介、研发平台、知识产权促进与保护等科技服务；（五）其他有利于科技创新的活动。
按项核对政策支持
-/
def check_ff3556877d73_8 : Rule :=
  ⟨"鼓励学术团体、行业协会、产业技术联盟、基金会、企业等组织和个人开展下列活动：", .support, ["参与科技创新政策制定、规划编制、技术标准制定、科技成果转化、科学普及等", "为科技创新活动提供资金支持", "通过设立科学技术奖等方式对科技创新进行奖励", "提供信息、中介、研发平台、知识产权促进与保护等科技服务", "其他有利于科技创新的活动"]⟩
theorem rule_ff3556877d73_8 (i : Nat) (e : Evidence) :
    review check_ff3556877d73_8 i e = positive check_ff3556877d73_8.mode ↔
    e.scope check_ff3556877d73_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff3556877d73_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff3556877d73_8 i e
example : tests check_ff3556877d73_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第八十四条（节选）　市、区相关项目主管部门应当建立以结果管理为导向的科技项目管理体制，通过部门间监督检查结果互认等方式避免对科技创新活动的行政干扰，健全科技项目立项、执行、验收等制度，按照下列要求，对科技项目进行监督管理：（一）精简科技项目申报要求，整合管理环节，对科技管理信息系统已有的材料，不得要求申报人重复提供；（二）自由探索类基础研究项目和实施周期在三年内的项目，以承担单位自我管理为主，以抽查方式实施过程检查；（三）合并财务验收和技术验收，委托项目管理专业机构进行综合评价验收。
按项核对办理要求
-/
def check_ff3556877d73_84 : Rule :=
  ⟨"市、区相关项目主管部门应当建立以结果管理为导向的科技项目管理体制，通过部门间监督检查结果互认等方式避免对科技创新活动的行政干扰，健全科技项目立项、执行、验收等制度，按照下列要求，对科技项目进行监督管理：", .duty, ["精简科技项目申报要求，整合管理环节，对科技管理信息系统已有的材料，不得要求申报人重复提供", "自由探索类基础研究项目和实施周期在三年内的项目，以承担单位自我管理为主，以抽查方式实施过程检查", "合并财务验收和技术验收，委托项目管理专业机构进行综合评价验收"]⟩
theorem rule_ff3556877d73_84 (i : Nat) (e : Evidence) :
    review check_ff3556877d73_84 i e = positive check_ff3556877d73_84.mode ↔
    e.scope check_ff3556877d73_84.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff3556877d73_84 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff3556877d73_84 i e
example : tests check_ff3556877d73_84 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第四十八条（节选）　古树名木、古树后续资源的保护和管理责任按照下列规定确定：（一）公共绿地内的古树名木、古树后续资源，由绿化行政主管部门依法确定的保护和管理责任人负责；（二）铁路、公路、河道用地范围内的古树名木、古树后续资源，分别由铁路、公路、河道管理部门负责；（三）风景名胜区内的古树名木、古树后续资源，由风景名胜区管理机构负责；（四）散生在各单位管界内以及个人自有房屋庭院内的古树名木、古树后续资源，由所在单位或者个人负责；（五）散生在居住区绿地内的古树名木、古树后续资源，由绿地保护和管理责任人负责；（六）散生在林地、房前屋后的古树名木、古树后续资源，由林地使用权人、宅基地使用权人负责。
按项核对办理规定
-/
def check_68e198947cb1_48 : Rule :=
  ⟨"古树名木、古树后续资源的保护和管理责任按照下列规定确定：", .standard, ["公共绿地内的古树名木、古树后续资源，由绿化行政主管部门依法确定的保护和管理责任人负责", "铁路、公路、河道用地范围内的古树名木、古树后续资源，分别由铁路、公路、河道管理部门负责", "风景名胜区内的古树名木、古树后续资源，由风景名胜区管理机构负责", "散生在各单位管界内以及个人自有房屋庭院内的古树名木、古树后续资源，由所在单位或者个人负责", "散生在居住区绿地内的古树名木、古树后续资源，由绿地保护和管理责任人负责", "散生在林地、房前屋后的古树名木、古树后续资源，由林地使用权人、宅基地使用权人负责"]⟩
theorem rule_68e198947cb1_48 (i : Nat) (e : Evidence) :
    review check_68e198947cb1_48 i e = positive check_68e198947cb1_48.mode ↔
    e.scope check_68e198947cb1_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68e198947cb1_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_68e198947cb1_48 i e
example : tests check_68e198947cb1_48 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第二十八条（节选）　对已建成违法建设治理具有属地管理责任的各级人民政府以及街道办事处有下列情形之一的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理：（一）不执行上级督办督察以及交办的违法建设治理事项的。（二）未按照要求及时制定辖区内违法建设治理计划和方案，或者未按照规定期限和要求完成违法建设治理任务的。（三）其他不履行或者不正确履行职责的情形。
按项核对择一事由
-/
def check_a4f4e0273283_28 : Rule :=
  ⟨"对已建成违法建设治理具有属地管理责任的各级人民政府以及街道办事处有下列情形之一的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理：", .trigger, ["不执行上级督办督察以及交办的违法建设治理事项的", "未按照要求及时制定辖区内违法建设治理计划和方案，或者未按照规定期限和要求完成违法建设治理任务的", "其他不履行或者不正确履行职责的情形"]⟩
theorem rule_a4f4e0273283_28 (i : Nat) (e : Evidence) :
    review check_a4f4e0273283_28 i e = positive check_a4f4e0273283_28.mode ↔
    e.scope check_a4f4e0273283_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a4f4e0273283_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a4f4e0273283_28 i e
example : tests check_a4f4e0273283_28 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第二十四条（节选）　市人民代表大会常务委员会和人民政府的法制工作机构应当从下列方面对现行有效和正在制定、修改的地方性法规、政府规章和其他规范性文件进行制度廉洁性评估：（一）是否存在部门利益制度化、扩大部门权力、侵害公共利益或者公民合法权益；（二）是否存在利益冲突；（三）是否存在职权与责任关系明显失衡、自由裁量权范围过大；（四）是否存在监督制约机制不完善、法律责任及问责机制缺位；（五）其他制度廉洁性风险。
按项核对办理要求
-/
def check_d5f65e098446_24 : Rule :=
  ⟨"市人民代表大会常务委员会和人民政府的法制工作机构应当从下列方面对现行有效和正在制定、修改的地方性法规、政府规章和其他规范性文件进行制度廉洁性评估：", .duty, ["是否存在部门利益制度化、扩大部门权力、侵害公共利益或者公民合法权益", "是否存在利益冲突", "是否存在职权与责任关系明显失衡、自由裁量权范围过大", "是否存在监督制约机制不完善、法律责任及问责机制缺位", "其他制度廉洁性风险"]⟩
theorem rule_d5f65e098446_24 (i : Nat) (e : Evidence) :
    review check_d5f65e098446_24 i e = positive check_d5f65e098446_24.mode ↔
    e.scope check_d5f65e098446_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5f65e098446_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5f65e098446_24 i e
example : tests check_d5f65e098446_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
