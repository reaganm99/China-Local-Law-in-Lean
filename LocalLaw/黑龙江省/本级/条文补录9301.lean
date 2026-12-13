import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第二十三条（节选）　专利管理部门处理专利侵权纠纷或者查处假冒他人专利、冒充专利，可以行使下列职权：（一）询问当事人和证人，制作现场笔录；（二）查阅、复制、登记保存与专利侵权、假冒他人专利、冒充专利行为有关的档案、合同、图纸、账册等资料；（三）勘验、检查与专利侵权、假冒他人专利、冒充专利行为有关的物品和场所。
按项核对明列职责
-/
def check_5798946539f6_23 : Rule :=
  ⟨"专利管理部门处理专利侵权纠纷或者查处假冒他人专利、冒充专利，可以行使下列职权：", .role, ["询问当事人和证人，制作现场笔录", "查阅、复制、登记保存与专利侵权、假冒他人专利、冒充专利行为有关的档案、合同、图纸、账册等资料", "勘验、检查与专利侵权、假冒他人专利、冒充专利行为有关的物品和场所"]⟩
theorem rule_5798946539f6_23 (i : Nat) (e : Evidence) :
    review check_5798946539f6_23 i e = positive check_5798946539f6_23.mode ↔
    e.scope check_5798946539f6_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5798946539f6_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5798946539f6_23 i e
example : tests check_5798946539f6_23 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十五条（节选）　省人民代表大会可以就下列事项制定地方性法规：（一）法律明确授权的事项；（二）本省政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等方面的重大事项；（三）省人民代表大会的工作制度；（四）常务委员会报请的事项；（五）应当由省人民代表大会规定的其他事项。
按项核对地方立法事项
-/
def check_56ec4f7d4708_15 : Rule :=
  ⟨"省人民代表大会可以就下列事项制定地方性法规：", .legislation, ["法律明确授权的事项", "本省政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等方面的重大事项", "省人民代表大会的工作制度", "常务委员会报请的事项", "应当由省人民代表大会规定的其他事项"]⟩
theorem rule_56ec4f7d4708_15 (i : Nat) (e : Evidence) :
    review check_56ec4f7d4708_15 i e = positive check_56ec4f7d4708_15.mode ↔
    e.scope check_56ec4f7d4708_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56ec4f7d4708_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_56ec4f7d4708_15 i e
example : tests check_56ec4f7d4708_15 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十六条（节选）　常务委员会可以就下列事项制定地方性法规：（一）为了实施法律、行政法规，根据本省实际，需要作出具体规定的；（二）法律授权由常务委员会规定的；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，根据本省实际，需要先行作出规定的；（四）本省的地方性事务，需要用法规加以规范和调整的；（五）规范常务委员会自身活动的；（六）应当由常务委员会规定的其他事项。
按项核对地方立法事项
-/
def check_56ec4f7d4708_16 : Rule :=
  ⟨"常务委员会可以就下列事项制定地方性法规：", .legislation, ["为了实施法律、行政法规，根据本省实际，需要作出具体规定的", "法律授权由常务委员会规定的", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，根据本省实际，需要先行作出规定的", "本省的地方性事务，需要用法规加以规范和调整的", "规范常务委员会自身活动的", "应当由常务委员会规定的其他事项"]⟩
theorem rule_56ec4f7d4708_16 (i : Nat) (e : Evidence) :
    review check_56ec4f7d4708_16 i e = positive check_56ec4f7d4708_16.mode ↔
    e.scope check_56ec4f7d4708_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56ec4f7d4708_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_56ec4f7d4708_16 i e
example : tests check_56ec4f7d4708_16 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三十四条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）省人民政府关于国有资产管理情况的报告；（五）常务委员会执法检查组提出的执法检查报告；（六）专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（七）省人民政府、省高级人民法院、省人民检察院和省人民代表大会人事委员会等关于省人民代表大会会议代表建议、批评和意见办理情况的报告；（八）常务委员会法制工作委员会关于备案审查工作情况的报告；（九）其他报告。
按项核对审议与决定事项
-/
def check_7e6495edd671_34 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于国有资产管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "省人民政府、省高级人民法院、省人民检察院和省人民代表大会人事委员会等关于省人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_7e6495edd671_34 (i : Nat) (e : Evidence) :
    review check_7e6495edd671_34 i e = positive check_7e6495edd671_34.mode ↔
    e.scope check_7e6495edd671_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7e6495edd671_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7e6495edd671_34 i e
example : tests check_7e6495edd671_34 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第十三条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列工作:（一）提出会议议程草案;（二）提出主席团和秘书长名单草案;（三）提出省人民代表大会常务委员会工作报告;（四）决定列席会议人员名单;（五）会议的其他准备事项。
按项核对列明工作
-/
def check_812790524f39_13 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列工作:", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "提出省人民代表大会常务委员会工作报告", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_812790524f39_13 (i : Nat) (e : Evidence) :
    review check_812790524f39_13 i e = positive check_812790524f39_13.mode ↔
    e.scope check_812790524f39_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_812790524f39_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_812790524f39_13 i e
example : tests check_812790524f39_13 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第十七条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选;（二）会议日程;（三）代表提出议案截止时间和表决方式;（四）需要由主席团第一次会议决定的其他事项。
按项核对审议与决定事项
-/
def check_812790524f39_17 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "代表提出议案截止时间和表决方式", "需要由主席团第一次会议决定的其他事项"]⟩
theorem rule_812790524f39_17 (i : Nat) (e : Evidence) :
    review check_812790524f39_17 i e = positive check_812790524f39_17.mode ↔
    e.scope check_812790524f39_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_812790524f39_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_812790524f39_17 i e
example : tests check_812790524f39_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第十二条（节选）　企业、事业单位公开事项应当通过下列形式：（一）召开职工大会或者职工代表大会；（二）建立公开栏、张贴公开告示；（三）利用内部的广播、电视、简报、信息网络等。
按项核对办理要求
-/
def check_ee18577bbcff_12 : Rule :=
  ⟨"企业、事业单位公开事项应当通过下列形式：", .duty, ["召开职工大会或者职工代表大会", "建立公开栏、张贴公开告示", "利用内部的广播、电视、简报、信息网络等"]⟩
theorem rule_ee18577bbcff_12 (i : Nat) (e : Evidence) :
    review check_ee18577bbcff_12 i e = positive check_ee18577bbcff_12.mode ↔
    e.scope check_ee18577bbcff_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ee18577bbcff_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ee18577bbcff_12 i e
example : tests check_ee18577bbcff_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第二十七条（节选）　使用农产品气候品质评价标识的农业生产经营主体可以在下列范围使用农产品气候品质评价标识：（一）农产品包装、标签、说明书；（二）农产品产销对接会、展览会、交易会、博览会等市场营销活动；（三）农产品广告宣传。
按项核对可选方式
-/
def check_d1fd2b37119a_27 : Rule :=
  ⟨"使用农产品气候品质评价标识的农业生产经营主体可以在下列范围使用农产品气候品质评价标识：", .option, ["农产品包装、标签、说明书", "农产品产销对接会、展览会、交易会、博览会等市场营销活动", "农产品广告宣传"]⟩
theorem rule_d1fd2b37119a_27 (i : Nat) (e : Evidence) :
    review check_d1fd2b37119a_27 i e = positive check_d1fd2b37119a_27.mode ↔
    e.scope check_d1fd2b37119a_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d1fd2b37119a_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d1fd2b37119a_27 i e
example : tests check_d1fd2b37119a_27 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十三条（节选）　金融机构对农民专业合作社给予以下金融支持：（一）扩大对农民专业合作社的信誉担保范围，凡属农业各生产经营领域和环节，均可以使用小额农业贷款；（二）简化农民专业合作社及其成员的贷款手续，在授信额度内随用随贷，一次申请，统一授信，周转使用；（三）对农民专业合作社试行流动资金贷款的信誉担保制度，逐步提高授信额度，对信用良好的农民专业合作社最高授信额度可以突破以往贷款额度限制；（四）允许农民专业合作社以自有资产作抵押或者成员联保形式办理贷款手续，建立农民专业合作社信贷抵押担保；（五）可以用出资额较大的农民专业合作社成员自有资产抵押贷款；（六）可以用农民专业合作社及其成员依法取得的林权、土地预期收益权、水域滩涂及草原承包经营权等抵押贷款；（七）对农民专业合作社贷款实行利率优惠，并根据农民专业合作社生产经营活动的实际周期和贷款用途，合理确定贷款期限，并允许贷款跨年度使用；（八）对农民专业合作社提供支付、结算等其他金融服务。
按项核对政策支持
-/
def check_6d6745983cbc_23 : Rule :=
  ⟨"金融机构对农民专业合作社给予以下金融支持：", .support, ["扩大对农民专业合作社的信誉担保范围，凡属农业各生产经营领域和环节，均可以使用小额农业贷款", "简化农民专业合作社及其成员的贷款手续，在授信额度内随用随贷，一次申请，统一授信，周转使用", "对农民专业合作社试行流动资金贷款的信誉担保制度，逐步提高授信额度，对信用良好的农民专业合作社最高授信额度可以突破以往贷款额度限制", "允许农民专业合作社以自有资产作抵押或者成员联保形式办理贷款手续，建立农民专业合作社信贷抵押担保", "可以用出资额较大的农民专业合作社成员自有资产抵押贷款", "可以用农民专业合作社及其成员依法取得的林权、土地预期收益权、水域滩涂及草原承包经营权等抵押贷款", "对农民专业合作社贷款实行利率优惠，并根据农民专业合作社生产经营活动的实际周期和贷款用途，合理确定贷款期限，并允许贷款跨年度使用", "对农民专业合作社提供支付、结算等其他金融服务"]⟩
theorem rule_6d6745983cbc_23 (i : Nat) (e : Evidence) :
    review check_6d6745983cbc_23 i e = positive check_6d6745983cbc_23.mode ↔
    e.scope check_6d6745983cbc_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6d6745983cbc_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6d6745983cbc_23 i e
example : tests check_6d6745983cbc_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第十三条（节选）　用人单位享有招用人员的自主权，可以通过下列途径招用人员：（一）委托职业中介机构；（二）举办劳动力交流洽谈活动；（三）通过大众传播媒介刊播招用信息；（四）利用互联网进行网上招聘；（五）其他合法途径。
按项核对可选方式
-/
def check_84da2867285b_13 : Rule :=
  ⟨"用人单位享有招用人员的自主权，可以通过下列途径招用人员：", .option, ["委托职业中介机构", "举办劳动力交流洽谈活动", "通过大众传播媒介刊播招用信息", "利用互联网进行网上招聘", "其他合法途径"]⟩
theorem rule_84da2867285b_13 (i : Nat) (e : Evidence) :
    review check_84da2867285b_13 i e = positive check_84da2867285b_13.mode ↔
    e.scope check_84da2867285b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84da2867285b_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_84da2867285b_13 i e
example : tests check_84da2867285b_13 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第二十四条（节选）　职业中介机构可以从事下列业务：（一）对具备就业条件的求职人员进行求职登记和对用人单位进行用工登记；（二）为用人单位提供劳动力资源信息和咨询服务，推荐合格的求职者；（三）为求职人员提供用工信息，并为其提供求职咨询和就业指导；（四）指导求职人员和用人单位签订劳动合同并到人力资源和社会保障行政部门办理有关手续；（五）组织职业招聘洽谈活动；（六）经人力资源和社会保障行政部门核准的其他服务项目。
按项核对可选方式
-/
def check_84da2867285b_24 : Rule :=
  ⟨"职业中介机构可以从事下列业务：", .option, ["对具备就业条件的求职人员进行求职登记和对用人单位进行用工登记", "为用人单位提供劳动力资源信息和咨询服务，推荐合格的求职者", "为求职人员提供用工信息，并为其提供求职咨询和就业指导", "指导求职人员和用人单位签订劳动合同并到人力资源和社会保障行政部门办理有关手续", "组织职业招聘洽谈活动", "经人力资源和社会保障行政部门核准的其他服务项目"]⟩
theorem rule_84da2867285b_24 (i : Nat) (e : Evidence) :
    review check_84da2867285b_24 i e = positive check_84da2867285b_24.mode ↔
    e.scope check_84da2867285b_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84da2867285b_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_84da2867285b_24 i e
example : tests check_84da2867285b_24 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第二十条（节选）　经营者不得从事下列有奖销售:（一）谎称有奖或者故意让内定人员中奖;（二）对所设奖项的种类、数量、中奖概率、奖品提供方法、兑奖时间等作不实的表示或者不予公示;（三）不将设有中奖标志的商品、奖券投放市场，或者不将设有不同中奖标志的商品、奖券同时投放市场;（四）利用有奖销售的方式推销质次价高的商品;（五）其他欺骗性有奖销售行为。
按项核对明列禁止
-/
def check_edfff2d48ad5_20 : Rule :=
  ⟨"经营者不得从事下列有奖销售:", .ban, ["谎称有奖或者故意让内定人员中奖", "对所设奖项的种类、数量、中奖概率、奖品提供方法、兑奖时间等作不实的表示或者不予公示", "不将设有中奖标志的商品、奖券投放市场，或者不将设有不同中奖标志的商品、奖券同时投放市场", "利用有奖销售的方式推销质次价高的商品", "其他欺骗性有奖销售行为"]⟩
theorem rule_edfff2d48ad5_20 (i : Nat) (e : Evidence) :
    review check_edfff2d48ad5_20 i e = positive check_edfff2d48ad5_20.mode ↔
    e.scope check_edfff2d48ad5_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edfff2d48ad5_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_edfff2d48ad5_20 i e
example : tests check_edfff2d48ad5_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第三十六条（节选）　省、市（地）司法行政部门应当就下列事项，对司法鉴定机构和司法鉴定人进行监督、检查：（一）遵守法律、法规和规章的情况；（二）执行司法鉴定程序、标准和技术规范的情况；（三）业务开展和鉴定质量情况；（四）遵守职业道德和执业纪律的情况；（五）制定和执行管理制度情况；（六）法律、法规规定的其他事项。
按项核对办理要求
-/
def check_a7757cac9279_36 : Rule :=
  ⟨"省、市（地）司法行政部门应当就下列事项，对司法鉴定机构和司法鉴定人进行监督、检查：", .duty, ["遵守法律、法规和规章的情况", "执行司法鉴定程序、标准和技术规范的情况", "业务开展和鉴定质量情况", "遵守职业道德和执业纪律的情况", "制定和执行管理制度情况", "法律、法规规定的其他事项"]⟩
theorem rule_a7757cac9279_36 (i : Nat) (e : Evidence) :
    review check_a7757cac9279_36 i e = positive check_a7757cac9279_36.mode ↔
    e.scope check_a7757cac9279_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7757cac9279_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7757cac9279_36 i e
example : tests check_a7757cac9279_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省、设区的市人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的规范性文件；（三）县级以上监察委员会、人民法院、人民检察院制定的规范性文件；（四）县级以上监察委员会、人民法院、人民检察院与其他国家机关联合制定的规范性文件；（五）地方性法规明确要求有关国家机关对专门事项作出的配套规定；（六）依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_f488c3c61add_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省、设区的市人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的规范性文件", "县级以上监察委员会、人民法院、人民检察院制定的规范性文件", "县级以上监察委员会、人民法院、人民检察院与其他国家机关联合制定的规范性文件", "地方性法规明确要求有关国家机关对专门事项作出的配套规定", "依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_f488c3c61add_9 (i : Nat) (e : Evidence) :
    review check_f488c3c61add_9 i e = positive check_f488c3c61add_9.mode ↔
    e.scope check_f488c3c61add_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f488c3c61add_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f488c3c61add_9 i e
example : tests check_f488c3c61add_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）人民代表大会及其常务委员会制定的规范性文件；（二）设区的市人民政府制定的规章；（三）依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_f488c3c61add_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["人民代表大会及其常务委员会制定的规范性文件", "设区的市人民政府制定的规章", "依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_f488c3c61add_10 (i : Nat) (e : Evidence) :
    review check_f488c3c61add_10 i e = positive check_f488c3c61add_10.mode ↔
    e.scope check_f488c3c61add_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f488c3c61add_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f488c3c61add_10 i e
example : tests check_f488c3c61add_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十八条（节选）　对规范性文件进行审查，应当重点审查是否存在下列情形：（一）不符合党中央的大政方针、重大决策部署和国家重大改革方向；（二）超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加其义务；（三）违反法律、法规、上级或者本级人民代表大会及其常务委员会的决议、决定规定；（四）违反法定程序；（五）采取的措施与其目的不符合比例原则；（六）违背社会主义核心价值观和公序良俗；（七）因现实情况发生重大变化而不宜继续施行；（八）其他不适当的情形。
按项核对办理要求
-/
def check_f488c3c61add_28 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查是否存在下列情形：", .duty, ["不符合党中央的大政方针、重大决策部署和国家重大改革方向", "超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加其义务", "违反法律、法规、上级或者本级人民代表大会及其常务委员会的决议、决定规定", "违反法定程序", "采取的措施与其目的不符合比例原则", "违背社会主义核心价值观和公序良俗", "因现实情况发生重大变化而不宜继续施行", "其他不适当的情形"]⟩
theorem rule_f488c3c61add_28 (i : Nat) (e : Evidence) :
    review check_f488c3c61add_28 i e = positive check_f488c3c61add_28.mode ↔
    e.scope check_f488c3c61add_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f488c3c61add_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f488c3c61add_28 i e
example : tests check_f488c3c61add_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第四条（节选）　下列事项应当提请人大常委会审议决定：（一）保证宪法、法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会决定决议执行的重大措施；（二）同级党委建议由人大常委会决定的重大事项；（三）人民代表大会授权人大常委会讨论决定的重大事项;（四）国民经济和社会发展五年规划调整方案、国民经济和社会发展年度计划调整方案；（五）城镇建设、重大改革举措、重大民生工程、重大建设项目、重大投资情况；（六）本级预算的调整方案和上一年度决算；（七）加强社会主义民主法治建设的重大措施；（八）授予或者撤销地方的荣誉称号；（九）法律、法规规定应当由人大常委会讨论决定的其他重大事项。
按项核对办理要求
-/
def check_bfd7338bf585_4 : Rule :=
  ⟨"下列事项应当提请人大常委会审议决定：", .duty, ["保证宪法、法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会决定决议执行的重大措施", "同级党委建议由人大常委会决定的重大事项", "人民代表大会授权人大常委会讨论决定的重大事项", "国民经济和社会发展五年规划调整方案、国民经济和社会发展年度计划调整方案", "城镇建设、重大改革举措、重大民生工程、重大建设项目、重大投资情况", "本级预算的调整方案和上一年度决算", "加强社会主义民主法治建设的重大措施", "授予或者撤销地方的荣誉称号", "法律、法规规定应当由人大常委会讨论决定的其他重大事项"]⟩
theorem rule_bfd7338bf585_4 (i : Nat) (e : Evidence) :
    review check_bfd7338bf585_4 i e = positive check_bfd7338bf585_4.mode ↔
    e.scope check_bfd7338bf585_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfd7338bf585_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfd7338bf585_4 i e
example : tests check_bfd7338bf585_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第十一条（节选）　新区管委会应当创新土地利用方式，按照下列规定利用土地：（一）建立基准地价体系，围绕基准地价实施差别化的地价管理；（二）保障战略性新兴产业、高新技术产业、先进制造业和现代服务业项目用地；（三）建立产业用地评估制度，委托第三方机构评估产业生命周期、投入产出效益等，依据评估结果对不同的产业确定相应的土地使用期限；（四）依法采用国有土地使用权作价出资或者入股等方式，与进驻新区的项目单位合作；（五）提出对重大产学研项目协议出让管理办法，推行土地租让结合、先租后让、弹性年期出让等新模式。
按项核对办理要求
-/
def check_f25e31399f35_11 : Rule :=
  ⟨"新区管委会应当创新土地利用方式，按照下列规定利用土地：", .duty, ["建立基准地价体系，围绕基准地价实施差别化的地价管理", "保障战略性新兴产业、高新技术产业、先进制造业和现代服务业项目用地", "建立产业用地评估制度，委托第三方机构评估产业生命周期、投入产出效益等，依据评估结果对不同的产业确定相应的土地使用期限", "依法采用国有土地使用权作价出资或者入股等方式，与进驻新区的项目单位合作", "提出对重大产学研项目协议出让管理办法，推行土地租让结合、先租后让、弹性年期出让等新模式"]⟩
theorem rule_f25e31399f35_11 (i : Nat) (e : Evidence) :
    review check_f25e31399f35_11 i e = positive check_f25e31399f35_11.mode ↔
    e.scope check_f25e31399f35_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f25e31399f35_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f25e31399f35_11 i e
example : tests check_f25e31399f35_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第四十四条（节选）　省人民政府住房和城乡建设行政主管部门应当建立建筑市场信用评价管理体系，对建筑市场主体进行分级分类监督管理，构建守信激励、失信惩戒机制，并将有下列行为的建筑市场主体列入严重失信主体名单：（一）利用虚假材料、以欺骗手段取得企业资质、人员资格的；（二）出借或者借用资质投标、串通投标、恶意压低收费的；（三）转让监理业务、转包、违法发包、违法分包的；（四）出具虚假工程造价成果文件的；（五）经人民法院判决或者仲裁机构裁决，认定为拖欠工程款，且拒不履行生效法律文书确定义务的；（六）被人民法院纳入失信被执行人名单的；（七）其他严重失信行为。
按项核对办理要求
-/
def check_ad3088d52116_44 : Rule :=
  ⟨"省人民政府住房和城乡建设行政主管部门应当建立建筑市场信用评价管理体系，对建筑市场主体进行分级分类监督管理，构建守信激励、失信惩戒机制，并将有下列行为的建筑市场主体列入严重失信主体名单：", .duty, ["利用虚假材料、以欺骗手段取得企业资质、人员资格的", "出借或者借用资质投标、串通投标、恶意压低收费的", "转让监理业务、转包、违法发包、违法分包的", "出具虚假工程造价成果文件的", "经人民法院判决或者仲裁机构裁决，认定为拖欠工程款，且拒不履行生效法律文书确定义务的", "被人民法院纳入失信被执行人名单的", "其他严重失信行为"]⟩
theorem rule_ad3088d52116_44 (i : Nat) (e : Evidence) :
    review check_ad3088d52116_44 i e = positive check_ad3088d52116_44.mode ↔
    e.scope check_ad3088d52116_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad3088d52116_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad3088d52116_44 i e
example : tests check_ad3088d52116_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第十五条（节选）　下列建设工程项目的地基基础、主体结构、重要设备安装的施工阶段，设计单位应当向施工现场派驻设计代表：（一）国家和省重点建设工程；（二）大型公共建筑、市政基础设施建设工程；（三）超限高层建设工程；（四）专业技术性较强，需要设计单位指导施工的建设工程；（五）设计单位建议采用新技术、新结构的建设工程。
按项核对办理要求
-/
def check_751d72f078e2_15 : Rule :=
  ⟨"下列建设工程项目的地基基础、主体结构、重要设备安装的施工阶段，设计单位应当向施工现场派驻设计代表：", .duty, ["国家和省重点建设工程", "大型公共建筑、市政基础设施建设工程", "超限高层建设工程", "专业技术性较强，需要设计单位指导施工的建设工程", "设计单位建议采用新技术、新结构的建设工程"]⟩
theorem rule_751d72f078e2_15 (i : Nat) (e : Evidence) :
    review check_751d72f078e2_15 i e = positive check_751d72f078e2_15.mode ↔
    e.scope check_751d72f078e2_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751d72f078e2_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751d72f078e2_15 i e
example : tests check_751d72f078e2_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第三条（节选）　教育督导应当坚持党的领导，用习近平新时代中国特色社会主义思想铸魂育人，确保教育优先发展，落实立德树人根本任务，并遵循下列原则：（一）坚持为党育人、为国育才，贯彻落实党和国家教育方针、政策；（二）坚持社会主义办学方向，培育和践行社会主义核心价值观；（三）以提高教育教学质量为中心；（四）遵循教育规律；（五）遵守教育法律、法规、规章的规定；（六）对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重，监督与指导并重；（七）实事求是、客观公正。
按项核对办理要求
-/
def check_48947e66ee34_3 : Rule :=
  ⟨"教育督导应当坚持党的领导，用习近平新时代中国特色社会主义思想铸魂育人，确保教育优先发展，落实立德树人根本任务，并遵循下列原则：", .duty, ["坚持为党育人、为国育才，贯彻落实党和国家教育方针、政策", "坚持社会主义办学方向，培育和践行社会主义核心价值观", "以提高教育教学质量为中心", "遵循教育规律", "遵守教育法律、法规、规章的规定", "对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重，监督与指导并重", "实事求是、客观公正"]⟩
theorem rule_48947e66ee34_3 (i : Nat) (e : Evidence) :
    review check_48947e66ee34_3 i e = positive check_48947e66ee34_3.mode ↔
    e.scope check_48947e66ee34_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48947e66ee34_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48947e66ee34_3 i e
example : tests check_48947e66ee34_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第十八条（节选）　学前教育还应当注重督导下列事项：（一）培养幼儿良好的生活与卫生习惯，帮助其形成正确站、坐、行走姿势与健康体态的情况；（二）培养幼儿提高生活自理能力情况；（三）杜绝超前教育和强化训练情况；（四）保教人员不体罚、变相体罚幼儿情况。
按项核对办理要求
-/
def check_48947e66ee34_18 : Rule :=
  ⟨"学前教育还应当注重督导下列事项：", .duty, ["培养幼儿良好的生活与卫生习惯，帮助其形成正确站、坐、行走姿势与健康体态的情况", "培养幼儿提高生活自理能力情况", "杜绝超前教育和强化训练情况", "保教人员不体罚、变相体罚幼儿情况"]⟩
theorem rule_48947e66ee34_18 (i : Nat) (e : Evidence) :
    review check_48947e66ee34_18 i e = positive check_48947e66ee34_18.mode ↔
    e.scope check_48947e66ee34_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48947e66ee34_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48947e66ee34_18 i e
example : tests check_48947e66ee34_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第十九条（节选）　义务教育还应当注重督导下列事项：（一）实行免试就近入学、均衡编班以及配备师资力量，杜绝违规招生、迫使学生转学退学的情况；（二）依法依规查处在职中小学教师有偿补课、收受礼金情况；（三）减轻义务教育阶段学生作业负担，提升课堂教学质量、作业设计质量、课后服务质量情况；（四）指导学生不过度使用手机，不沉迷网络游戏，不吸烟情况；（五）杜绝将竞赛成绩作为义务教育阶段入学与升学依据情况。
按项核对办理要求
-/
def check_48947e66ee34_19 : Rule :=
  ⟨"义务教育还应当注重督导下列事项：", .duty, ["实行免试就近入学、均衡编班以及配备师资力量，杜绝违规招生、迫使学生转学退学的情况", "依法依规查处在职中小学教师有偿补课、收受礼金情况", "减轻义务教育阶段学生作业负担，提升课堂教学质量、作业设计质量、课后服务质量情况", "指导学生不过度使用手机，不沉迷网络游戏，不吸烟情况", "杜绝将竞赛成绩作为义务教育阶段入学与升学依据情况"]⟩
theorem rule_48947e66ee34_19 (i : Nat) (e : Evidence) :
    review check_48947e66ee34_19 i e = positive check_48947e66ee34_19.mode ↔
    e.scope check_48947e66ee34_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48947e66ee34_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48947e66ee34_19 i e
example : tests check_48947e66ee34_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第二十条（节选）　普通高中教育还应当注重督导下列事项：（一）杜绝违规争抢生源、“掐尖”招生、跨审批区域招生、超计划招生和提前招生情况；（二）消除大班额以及清理借读生情况；（三）对学生进行心理疏导、提升学生抗挫折能力情况；（四）不得违背学生个人志愿组织要求学生普遍选考特定科目，杜绝功利化选科选考情况；（五）不给年级、班级、教师下达升学指标，不将升学率与教师评优评先以及职称晋升挂钩情况；（六）不公布、不宣传、不炒作高考“状元”和升学率情况；（七）不利用节假日组织非毕业年级集中违规补课情况。
按项核对办理要求
-/
def check_48947e66ee34_20 : Rule :=
  ⟨"普通高中教育还应当注重督导下列事项：", .duty, ["杜绝违规争抢生源、“掐尖”招生、跨审批区域招生、超计划招生和提前招生情况", "消除大班额以及清理借读生情况", "对学生进行心理疏导、提升学生抗挫折能力情况", "不得违背学生个人志愿组织要求学生普遍选考特定科目，杜绝功利化选科选考情况", "不给年级、班级、教师下达升学指标，不将升学率与教师评优评先以及职称晋升挂钩情况", "不公布、不宣传、不炒作高考“状元”和升学率情况", "不利用节假日组织非毕业年级集中违规补课情况"]⟩
theorem rule_48947e66ee34_20 (i : Nat) (e : Evidence) :
    review check_48947e66ee34_20 i e = positive check_48947e66ee34_20.mode ↔
    e.scope check_48947e66ee34_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48947e66ee34_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48947e66ee34_20 i e
example : tests check_48947e66ee34_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第二十一条（节选）　高等教育还应当注重督导下列事项：（一）促进文理农医交叉融合，培养创新型、应用型、复合型、技能型人才情况；（二）强化实践教学，支持学生参与科学研究、创新创业和服务社会的情况；（三）本科毕业论文（设计）、硕士博士学位论文质量抽检情况；（四）推进和完善学分制，实行弹性学制情况；（五）困难学生救助情况。
按项核对办理要求
-/
def check_48947e66ee34_21 : Rule :=
  ⟨"高等教育还应当注重督导下列事项：", .duty, ["促进文理农医交叉融合，培养创新型、应用型、复合型、技能型人才情况", "强化实践教学，支持学生参与科学研究、创新创业和服务社会的情况", "本科毕业论文（设计）、硕士博士学位论文质量抽检情况", "推进和完善学分制，实行弹性学制情况", "困难学生救助情况"]⟩
theorem rule_48947e66ee34_21 (i : Nat) (e : Evidence) :
    review check_48947e66ee34_21 i e = positive check_48947e66ee34_21.mode ↔
    e.scope check_48947e66ee34_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48947e66ee34_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48947e66ee34_21 i e
example : tests check_48947e66ee34_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第二十二条（节选）　职业教育还应当注重督导下列事项：（一）推进专业课程内容与职业标准衔接情况；（二）加强“双师型”教师队伍建设情况；（三）开展工学结合、校企合作、实习实训等形式的人才培养情况；（四）学生取得学历证书和职业资格证书（或者职业技能等级证书）“双证书”情况。
按项核对办理要求
-/
def check_48947e66ee34_22 : Rule :=
  ⟨"职业教育还应当注重督导下列事项：", .duty, ["推进专业课程内容与职业标准衔接情况", "加强“双师型”教师队伍建设情况", "开展工学结合、校企合作、实习实训等形式的人才培养情况", "学生取得学历证书和职业资格证书（或者职业技能等级证书）“双证书”情况"]⟩
theorem rule_48947e66ee34_22 (i : Nat) (e : Evidence) :
    review check_48947e66ee34_22 i e = positive check_48947e66ee34_22.mode ↔
    e.scope check_48947e66ee34_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48947e66ee34_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48947e66ee34_22 i e
example : tests check_48947e66ee34_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第二十三条（节选）　特殊教育还应当注重督导下列事项：（一）针对学生的特点制定个别化教育教学方案，因材施教情况；（二）注重全面发展、潜能开发、缺陷补偿，提升课堂教学的针对性和有效性情况；（三）遵循特殊学生身心发展特点和特殊教育规律予以鼓励和帮助，开展过程性评价，实施个别化、多元化评价情况；（四）与实际生活、教育教学相结合加强特殊学生针对性康复训练情况。
按项核对办理要求
-/
def check_48947e66ee34_23 : Rule :=
  ⟨"特殊教育还应当注重督导下列事项：", .duty, ["针对学生的特点制定个别化教育教学方案，因材施教情况", "注重全面发展、潜能开发、缺陷补偿，提升课堂教学的针对性和有效性情况", "遵循特殊学生身心发展特点和特殊教育规律予以鼓励和帮助，开展过程性评价，实施个别化、多元化评价情况", "与实际生活、教育教学相结合加强特殊学生针对性康复训练情况"]⟩
theorem rule_48947e66ee34_23 (i : Nat) (e : Evidence) :
    review check_48947e66ee34_23 i e = positive check_48947e66ee34_23.mode ↔
    e.scope check_48947e66ee34_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48947e66ee34_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48947e66ee34_23 i e
example : tests check_48947e66ee34_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第四十八条（节选）　各级人民政府及其有关部门应当采取措施，对下列未成年人给予特殊保护：（一）残疾未成年人；（二）弃儿、孤儿、流浪乞讨等生活无着的未成年人；（三）父母在外地务工的未成年人；（四）进城务工人员的未成年子女；（五）服刑人员的未成年子女；（六）少数民族的未成年人。
按项核对办理要求
-/
def check_8e306630cda0_48 : Rule :=
  ⟨"各级人民政府及其有关部门应当采取措施，对下列未成年人给予特殊保护：", .duty, ["残疾未成年人", "弃儿、孤儿、流浪乞讨等生活无着的未成年人", "父母在外地务工的未成年人", "进城务工人员的未成年子女", "服刑人员的未成年子女", "少数民族的未成年人"]⟩
theorem rule_8e306630cda0_48 (i : Nat) (e : Evidence) :
    review check_8e306630cda0_48 i e = positive check_8e306630cda0_48.mode ↔
    e.scope check_8e306630cda0_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8e306630cda0_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8e306630cda0_48 i e
example : tests check_8e306630cda0_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第十六条（节选）　直接形成的对国家和社会具有保存价值的下列材料，应当纳入归档范围：（一）反映机关、团体组织沿革和主要职能活动的；（二）反映国有企业事业单位主要研发、建设、生产、经营和服务活动，以及维护国有企业事业单位权益和职工权益的；（三）反映基层群众性自治组织城乡社区治理、服务活动的；（四）反映历史上各时期国家治理活动、经济科技发展、社会历史面貌、文化习俗、生态环境的；（五）法律、行政法规规定应当归档的。
按项核对办理要求
-/
def check_ed81c7c294a7_16 : Rule :=
  ⟨"直接形成的对国家和社会具有保存价值的下列材料，应当纳入归档范围：", .duty, ["反映机关、团体组织沿革和主要职能活动的", "反映国有企业事业单位主要研发、建设、生产、经营和服务活动，以及维护国有企业事业单位权益和职工权益的", "反映基层群众性自治组织城乡社区治理、服务活动的", "反映历史上各时期国家治理活动、经济科技发展、社会历史面貌、文化习俗、生态环境的", "法律、行政法规规定应当归档的"]⟩
theorem rule_ed81c7c294a7_16 (i : Nat) (e : Evidence) :
    review check_ed81c7c294a7_16 i e = positive check_ed81c7c294a7_16.mode ↔
    e.scope check_ed81c7c294a7_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ed81c7c294a7_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ed81c7c294a7_16 i e
example : tests check_ed81c7c294a7_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门对自主择业、自主创业的残疾人，应当给予下列扶持：（一）享受创业培训、小额信贷政策;（二）对从事个体经营的，依法免收行政事业性收费，并给予适当的启动资金补助;（三）对灵活就业且符合规定条件的，给予社会保险补贴;（四）国家和省规定的其他扶持政策。
按项核对办理要求
-/
def check_0c10d98d54c1_31 : Rule :=
  ⟨"县级以上人民政府及其有关部门对自主择业、自主创业的残疾人，应当给予下列扶持：", .duty, ["享受创业培训、小额信贷政策", "对从事个体经营的，依法免收行政事业性收费，并给予适当的启动资金补助", "对灵活就业且符合规定条件的，给予社会保险补贴", "国家和省规定的其他扶持政策"]⟩
theorem rule_0c10d98d54c1_31 (i : Nat) (e : Evidence) :
    review check_0c10d98d54c1_31 i e = positive check_0c10d98d54c1_31.mode ↔
    e.scope check_0c10d98d54c1_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c10d98d54c1_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c10d98d54c1_31 i e
example : tests check_0c10d98d54c1_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十条（节选）　水利工程管理范围按照下列标准划定：（一）江河堤防管理范围按《黑龙江省河道管理条例》第十四条规定划定；（二）湖泊和蓄滞洪区堤防按设计标准断面迎水坡堤脚外不小于50米，背水坡堤脚外不小于30米；（三）护岸工程从岸肩向后不小于30米；（四）水库主体工程周围，大型水库不小于500米，中型水库不小于300米，小型水库不小于100米，水库大坝上游至设计最高洪水位；（五）拦河坝（闸）上下游不小于300米，左右岸不小于100米；（六）干渠的渠坡坡脚外不小于10米，支渠的渠坡坡脚外不小于5米；（七）挡水、泄水、引水、提水设施和电站厂房等建筑物边线以外不小于50米。
按项核对办理规定
-/
def check_8db6c6f9919e_10 : Rule :=
  ⟨"水利工程管理范围按照下列标准划定：", .standard, ["江河堤防管理范围按《黑龙江省河道管理条例》第十四条规定划定", "湖泊和蓄滞洪区堤防按设计标准断面迎水坡堤脚外不小于50米，背水坡堤脚外不小于30米", "护岸工程从岸肩向后不小于30米", "水库主体工程周围，大型水库不小于500米，中型水库不小于300米，小型水库不小于100米，水库大坝上游至设计最高洪水位", "拦河坝（闸）上下游不小于300米，左右岸不小于100米", "干渠的渠坡坡脚外不小于10米，支渠的渠坡坡脚外不小于5米", "挡水、泄水、引水、提水设施和电站厂房等建筑物边线以外不小于50米"]⟩
theorem rule_8db6c6f9919e_10 (i : Nat) (e : Evidence) :
    review check_8db6c6f9919e_10 i e = positive check_8db6c6f9919e_10.mode ↔
    e.scope check_8db6c6f9919e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8db6c6f9919e_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8db6c6f9919e_10 i e
example : tests check_8db6c6f9919e_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第七条（节选）　生产、经营清真食品的单位和个人应当在醒目位置挂贴下列标志：（一）企业名称牌匾；（二）营业执照；（三）食品生产经营许可证。
按项核对办理要求
-/
def check_08b29f66ad82_7 : Rule :=
  ⟨"生产、经营清真食品的单位和个人应当在醒目位置挂贴下列标志：", .duty, ["企业名称牌匾", "营业执照", "食品生产经营许可证"]⟩
theorem rule_08b29f66ad82_7 (i : Nat) (e : Evidence) :
    review check_08b29f66ad82_7 i e = positive check_08b29f66ad82_7.mode ↔
    e.scope check_08b29f66ad82_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_08b29f66ad82_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_08b29f66ad82_7 i e
example : tests check_08b29f66ad82_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第七条（节选）　爱国卫生工作包括以下内容:（一）开展环境卫生、食品和饮水卫生，公共卫生，加强卫生基础设施建设，开展除害防病工作;（二）开展农村改水、改厕和环境综合治理工作;（三）开展企业、事业单位环境污染和各种职业性危害的防治工作;（四）开展卫生宣传和健康教育;（五）开展其他与爱国卫生工作有关的各项活动。
按项核对列明范围
-/
def check_7ef417de5629_7 : Rule :=
  ⟨"爱国卫生工作包括以下内容:", .includeItem, ["开展环境卫生、食品和饮水卫生，公共卫生，加强卫生基础设施建设，开展除害防病工作", "开展农村改水、改厕和环境综合治理工作", "开展企业、事业单位环境污染和各种职业性危害的防治工作", "开展卫生宣传和健康教育", "开展其他与爱国卫生工作有关的各项活动"]⟩
theorem rule_7ef417de5629_7 (i : Nat) (e : Evidence) :
    review check_7ef417de5629_7 i e = positive check_7ef417de5629_7.mode ↔
    e.scope check_7ef417de5629_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ef417de5629_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ef417de5629_7 i e
example : tests check_7ef417de5629_7 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第十七条（节选）　电梯使用单位按照下列规定确定：（一）新安装未移交所有权人的，项目建设单位是使用单位；（二）委托物业服务单位或者其他管理人管理电梯的，受托人是使用单位；（三）自行管理电梯的，所有权人是使用单位；（四）配有电梯的场所出租、出借的，出租、出借期间，出租、出借单位是使用单位。
按项核对办理规定
-/
def check_d706d33accc0_17 : Rule :=
  ⟨"电梯使用单位按照下列规定确定：", .standard, ["新安装未移交所有权人的，项目建设单位是使用单位", "委托物业服务单位或者其他管理人管理电梯的，受托人是使用单位", "自行管理电梯的，所有权人是使用单位", "配有电梯的场所出租、出借的，出租、出借期间，出租、出借单位是使用单位"]⟩
theorem rule_d706d33accc0_17 (i : Nat) (e : Evidence) :
    review check_d706d33accc0_17 i e = positive check_d706d33accc0_17.mode ↔
    e.scope check_d706d33accc0_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d706d33accc0_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d706d33accc0_17 i e
example : tests check_d706d33accc0_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第三十五条（节选）　矿产储量按照下列规定进行登记：（一）探明的矿产储量经批准后，探矿权人应当在规定的期限内向省人民政府地质矿产主管部门办理储量登记；（二）设立矿山企业占用的矿产储量，应当按照采矿审批权限向地质矿产主管部门申报登记；（三）建设项目压覆的矿产储量，应当按照建设项目管理权限向同级地质矿产主管部门申报登记。
按项核对办理规定
-/
def check_0ec45ceee83f_35 : Rule :=
  ⟨"矿产储量按照下列规定进行登记：", .standard, ["探明的矿产储量经批准后，探矿权人应当在规定的期限内向省人民政府地质矿产主管部门办理储量登记", "设立矿山企业占用的矿产储量，应当按照采矿审批权限向地质矿产主管部门申报登记", "建设项目压覆的矿产储量，应当按照建设项目管理权限向同级地质矿产主管部门申报登记"]⟩
theorem rule_0ec45ceee83f_35 (i : Nat) (e : Evidence) :
    review check_0ec45ceee83f_35 i e = positive check_0ec45ceee83f_35.mode ↔
    e.scope check_0ec45ceee83f_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ec45ceee83f_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0ec45ceee83f_35 i e
example : tests check_0ec45ceee83f_35 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第四十四条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织在依法开展下列活动中，应当通过信用平台查询公共信用报告，应用公共信用信息：（一）行政许可、证明事项等行政管理和公共服务；（二）政府采购、政府投资项目招标投标和公共资源交易；（三）财政性资金分配和政府政策、项目支持；（四）评先评优；（五）法律、法规和国家规定的其他活动。
按项核对办理要求
-/
def check_2d20dc786b57_44 : Rule :=
  ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织在依法开展下列活动中，应当通过信用平台查询公共信用报告，应用公共信用信息：", .duty, ["行政许可、证明事项等行政管理和公共服务", "政府采购、政府投资项目招标投标和公共资源交易", "财政性资金分配和政府政策、项目支持", "评先评优", "法律、法规和国家规定的其他活动"]⟩
theorem rule_2d20dc786b57_44 (i : Nat) (e : Evidence) :
    review check_2d20dc786b57_44 i e = positive check_2d20dc786b57_44.mode ↔
    e.scope check_2d20dc786b57_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d20dc786b57_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d20dc786b57_44 i e
example : tests check_2d20dc786b57_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第四十八条（节选）　行政机关应当综合运用公共信用综合评价和行业信用评价结果对监督管理对象进行分级分类，按照下列规定进行监督管理：（一）对信用较好、风险较低的，可以合理降低抽查比例和频次；（二）对信用风险一般的，按照常规比例和频次抽查；（三）对违法失信、风险较高的，适当提高抽查比例和频次，依法依规实行严格监督管理。
按项核对办理要求
-/
def check_2d20dc786b57_48 : Rule :=
  ⟨"行政机关应当综合运用公共信用综合评价和行业信用评价结果对监督管理对象进行分级分类，按照下列规定进行监督管理：", .duty, ["对信用较好、风险较低的，可以合理降低抽查比例和频次", "对信用风险一般的，按照常规比例和频次抽查", "对违法失信、风险较高的，适当提高抽查比例和频次，依法依规实行严格监督管理"]⟩
theorem rule_2d20dc786b57_48 (i : Nat) (e : Evidence) :
    review check_2d20dc786b57_48 i e = positive check_2d20dc786b57_48.mode ↔
    e.scope check_2d20dc786b57_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d20dc786b57_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d20dc786b57_48 i e
example : tests check_2d20dc786b57_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十五条（节选）　高等学校、国有企业和利用财政性资金设立的科学技术研究开发机构转化职务科学技术成果，按照下列情形，给予成果完成人和为职务成果转化做出重要贡献的人员相应报酬：（一）以股权投入方式实施转化的，可以享有不低于该成果所占股份百分之三十的股权；（二）以技术转让方式实施转化的，可以享有不低于技术转让净收入百分之三十五的收益；（三）自行实施转化的，自项目盈利之日起五年内，每年可以享有不低于净利润百分之五的收益。
按项核对办理规定
-/
def check_93e5f2919bfa_45 : Rule :=
  ⟨"高等学校、国有企业和利用财政性资金设立的科学技术研究开发机构转化职务科学技术成果，按照下列情形，给予成果完成人和为职务成果转化做出重要贡献的人员相应报酬：", .standard, ["以股权投入方式实施转化的，可以享有不低于该成果所占股份百分之三十的股权", "以技术转让方式实施转化的，可以享有不低于技术转让净收入百分之三十五的收益", "自行实施转化的，自项目盈利之日起五年内，每年可以享有不低于净利润百分之五的收益"]⟩
theorem rule_93e5f2919bfa_45 (i : Nat) (e : Evidence) :
    review check_93e5f2919bfa_45 i e = positive check_93e5f2919bfa_45.mode ↔
    e.scope check_93e5f2919bfa_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93e5f2919bfa_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93e5f2919bfa_45 i e
example : tests check_93e5f2919bfa_45 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五十一条（节选）　实施行政许可监督，应当重点监督以下内容：（一）实施行政许可的依据、条件、材料、程序和期限；（二）行政许可公开、评估、清理情况；（三）行政许可实行集中办理、网上办理情况；（四）行政许可的决定、案卷、收费情况；（五）行政机关履行监督责任情况；（六）行政许可实施人员资格、遵守职业道德和岗位要求情况；（七）法律、法规或者规章规定的其他内容。
按项核对审议与决定事项
-/
def check_5c0b07f7e66c_51 : Rule :=
  ⟨"实施行政许可监督，应当重点监督以下内容：", .agenda, ["实施行政许可的依据、条件、材料、程序和期限", "行政许可公开、评估、清理情况", "行政许可实行集中办理、网上办理情况", "行政许可的决定、案卷、收费情况", "行政机关履行监督责任情况", "行政许可实施人员资格、遵守职业道德和岗位要求情况", "法律、法规或者规章规定的其他内容"]⟩
theorem rule_5c0b07f7e66c_51 (i : Nat) (e : Evidence) :
    review check_5c0b07f7e66c_51 i e = positive check_5c0b07f7e66c_51.mode ↔
    e.scope check_5c0b07f7e66c_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c0b07f7e66c_51 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c0b07f7e66c_51 i e
example : tests check_5c0b07f7e66c_51 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第六十一条（节选）　道路作业车辆应当按照下列规定使用箭头指示标志灯：（一）占用左侧车道作业时，开启右箭头指示标志灯，指引后方车辆向右变更车道；（二）占用右侧车道作业时，开启左箭头指示标志灯，指引后方车辆向左变更车道；（三）占用中间车道作业时，开启左右双箭头指示标志灯，指引后方车辆向左右两侧变更车道。
按项核对办理要求
-/
def check_d3f68cd1e21b_61 : Rule :=
  ⟨"道路作业车辆应当按照下列规定使用箭头指示标志灯：", .duty, ["占用左侧车道作业时，开启右箭头指示标志灯，指引后方车辆向右变更车道", "占用右侧车道作业时，开启左箭头指示标志灯，指引后方车辆向左变更车道", "占用中间车道作业时，开启左右双箭头指示标志灯，指引后方车辆向左右两侧变更车道"]⟩
theorem rule_d3f68cd1e21b_61 (i : Nat) (e : Evidence) :
    review check_d3f68cd1e21b_61 i e = positive check_d3f68cd1e21b_61.mode ↔
    e.scope check_d3f68cd1e21b_61.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3f68cd1e21b_61 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3f68cd1e21b_61 i e
example : tests check_d3f68cd1e21b_61 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十二条（节选）　在同方向划有二条以上机动车道或者设有主路、辅路的道路上，未标示车辆行驶车道的，机动车通行应当按照下列规定分道行驶：（一）摩托车、拖拉机、低速载货汽车、三轮汽车、轮式自行机械车和实习期内的驾驶人驾驶的机动车，在慢速车道行驶；（二）在设有主路、辅路的道路上，摩托车、拖拉机、低速载货汽车、三轮汽车、轮式自行机械车，在辅路行驶；（三）校车可以在公共汽车专用车道通行。
按项核对办理要求
-/
def check_d3f68cd1e21b_72 : Rule :=
  ⟨"在同方向划有二条以上机动车道或者设有主路、辅路的道路上，未标示车辆行驶车道的，机动车通行应当按照下列规定分道行驶：", .duty, ["摩托车、拖拉机、低速载货汽车、三轮汽车、轮式自行机械车和实习期内的驾驶人驾驶的机动车，在慢速车道行驶", "在设有主路、辅路的道路上，摩托车、拖拉机、低速载货汽车、三轮汽车、轮式自行机械车，在辅路行驶", "校车可以在公共汽车专用车道通行"]⟩
theorem rule_d3f68cd1e21b_72 (i : Nat) (e : Evidence) :
    review check_d3f68cd1e21b_72 i e = positive check_d3f68cd1e21b_72.mode ↔
    e.scope check_d3f68cd1e21b_72.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3f68cd1e21b_72 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d3f68cd1e21b_72 i e
example : tests check_d3f68cd1e21b_72 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第二十三条（节选）　平等协商会议由协商双方首席代表轮流主持，并按下列程序进行：（一）宣布会议内容和纪律；（二）一方首席代表提出协商的具体内容和要求，另一方首席代表就对方的要求作出回应；（三）双方就协商事项发表意见，进行商谈；（四）双方意见达成一致的，应当形成集体合同草案。
按项核对办理规定
-/
def check_13379cd1c1cf_23 : Rule :=
  ⟨"平等协商会议由协商双方首席代表轮流主持，并按下列程序进行：", .standard, ["宣布会议内容和纪律", "一方首席代表提出协商的具体内容和要求，另一方首席代表就对方的要求作出回应", "双方就协商事项发表意见，进行商谈", "双方意见达成一致的，应当形成集体合同草案"]⟩
theorem rule_13379cd1c1cf_23 (i : Nat) (e : Evidence) :
    review check_13379cd1c1cf_23 i e = positive check_13379cd1c1cf_23.mode ↔
    e.scope check_13379cd1c1cf_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13379cd1c1cf_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_13379cd1c1cf_23 i e
example : tests check_13379cd1c1cf_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三十四条（节选）　双方协商代表可以就下列涉及本区域、本行业职工切身利益的事项通过平等协商，签订集体合同：（一）最低工资标准；（二）工资调整的幅度；（三）同类工种的劳动定额标准；（四）各工种、岗位的劳动安全和卫生标准；（五）各工种、岗位的职工培训制度；（六）需要进行平等协商的其他事项。
按项核对可选方式
-/
def check_13379cd1c1cf_34 : Rule :=
  ⟨"双方协商代表可以就下列涉及本区域、本行业职工切身利益的事项通过平等协商，签订集体合同：", .option, ["最低工资标准", "工资调整的幅度", "同类工种的劳动定额标准", "各工种、岗位的劳动安全和卫生标准", "各工种、岗位的职工培训制度", "需要进行平等协商的其他事项"]⟩
theorem rule_13379cd1c1cf_34 (i : Nat) (e : Evidence) :
    review check_13379cd1c1cf_34 i e = positive check_13379cd1c1cf_34.mode ↔
    e.scope check_13379cd1c1cf_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13379cd1c1cf_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_13379cd1c1cf_34 i e
example : tests check_13379cd1c1cf_34 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第二十五条（节选）　县级以上人民政府财政、审计、社保、国资、统计等部门和税务、人民银行等单位，应当与本级人民代表大会常务委员会预算审查监督工作机构建立预算联网或者预算数据报送机制，实现信息共享，并及时向预算审查监督工作机构报送下列预算相关资料：（一）预算管理政策的相关文件；（二）预算执行及分析；（三）预算收入征收情况及其预测；（四）政府采购情况；（五）预算信息公开情况；（六）审计工作信息；（七）社会保险基金管理情况；（八）统计方面的资料；（九）其他与预算执行相关的重要资料。
按项核对办理要求
-/
def check_8cc466d56f62_25 : Rule :=
  ⟨"县级以上人民政府财政、审计、社保、国资、统计等部门和税务、人民银行等单位，应当与本级人民代表大会常务委员会预算审查监督工作机构建立预算联网或者预算数据报送机制，实现信息共享，并及时向预算审查监督工作机构报送下列预算相关资料：", .duty, ["预算管理政策的相关文件", "预算执行及分析", "预算收入征收情况及其预测", "政府采购情况", "预算信息公开情况", "审计工作信息", "社会保险基金管理情况", "统计方面的资料", "其他与预算执行相关的重要资料"]⟩
theorem rule_8cc466d56f62_25 (i : Nat) (e : Evidence) :
    review check_8cc466d56f62_25 i e = positive check_8cc466d56f62_25.mode ↔
    e.scope check_8cc466d56f62_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cc466d56f62_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8cc466d56f62_25 i e
example : tests check_8cc466d56f62_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第三十六条（节选）　县级以上人民代表大会常务委员会对本级预算调整方案，重点审查下列内容:（一）预算调整内容是否合法、合理、可行，预算调整中新增加的支出是否有切实的资金来源;（二）增加举借债务的，是否超出政府债务限额，是否有切实可行的偿还计划和稳定的偿还资金来源;（三）债券资金用途安排是否符合规定;（四）与预算调整有关重要事项的说明是否清楚;（五）应当重点审查的其他内容。
按项核对审议与决定事项
-/
def check_8cc466d56f62_36 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对本级预算调整方案，重点审查下列内容:", .agenda, ["预算调整内容是否合法、合理、可行，预算调整中新增加的支出是否有切实的资金来源", "增加举借债务的，是否超出政府债务限额，是否有切实可行的偿还计划和稳定的偿还资金来源", "债券资金用途安排是否符合规定", "与预算调整有关重要事项的说明是否清楚", "应当重点审查的其他内容"]⟩
theorem rule_8cc466d56f62_36 (i : Nat) (e : Evidence) :
    review check_8cc466d56f62_36 i e = positive check_8cc466d56f62_36.mode ↔
    e.scope check_8cc466d56f62_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cc466d56f62_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8cc466d56f62_36 i e
example : tests check_8cc466d56f62_36 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第四十六条（节选）　审计查出问题整改情况报告应当与审计工作报告揭示的问题和提出的建议相对应，重点说明下列内容：（一）本级人民代表大会常务委员会有关决议和审议意见的落实情况；（二）审计查出问题的整改情况；（三）尚未整改到位的问题及其原因，继续整改的主要措施和整改时限；（四）审计查出问题的相关责任人的处理情况；（五）结合整改工作建立健全长效机制情况；（六）县级以上人民代表大会常务委员会要求报告的其他内容。
按项核对办理要求
-/
def check_8cc466d56f62_46 : Rule :=
  ⟨"审计查出问题整改情况报告应当与审计工作报告揭示的问题和提出的建议相对应，重点说明下列内容：", .duty, ["本级人民代表大会常务委员会有关决议和审议意见的落实情况", "审计查出问题的整改情况", "尚未整改到位的问题及其原因，继续整改的主要措施和整改时限", "审计查出问题的相关责任人的处理情况", "结合整改工作建立健全长效机制情况", "县级以上人民代表大会常务委员会要求报告的其他内容"]⟩
theorem rule_8cc466d56f62_46 (i : Nat) (e : Evidence) :
    review check_8cc466d56f62_46 i e = positive check_8cc466d56f62_46.mode ↔
    e.scope check_8cc466d56f62_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cc466d56f62_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8cc466d56f62_46 i e
example : tests check_8cc466d56f62_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
