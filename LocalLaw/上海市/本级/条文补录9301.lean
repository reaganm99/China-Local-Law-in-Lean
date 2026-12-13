import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第二十三条（节选）　市知识产权局对专利侵权纠纷作出处理决定的，可以采用下列方式制止侵权行为：（一）对制造专利产品的，责令其停止制造，销毁或者拆解用于制造专利产品的模具、专用设备，并且不得使用、转移已经制造的专利产品或者以任何形式将该产品投放市场；（二）对使用专利方法的，责令其停止使用，并且不得使用、转移依照专利方法直接获得的产品或者以任何方式将该产品投放市场；（三）对销售专利产品或者依照专利方法直接获得的产品的，责令其停止销售，并且不得以任何形式转移尚未出售的专利产品或者依照专利方法直接获得的产品；（四）对许诺销售专利产品或者依照专利方法直接获得的产品的，责令其停止作出销售的意思表示，并且不得进行任何实际销售行为；（五）对进口专利产品或者依照专利方法直接获得的产品的，对进入本市的产品，责令侵权人不得使用或者以任何方式转移该产品。
按项核对可选方式
-/
def check_2bfa62861a85_23 : Rule :=
  ⟨"市知识产权局对专利侵权纠纷作出处理决定的，可以采用下列方式制止侵权行为：", .option, ["对制造专利产品的，责令其停止制造，销毁或者拆解用于制造专利产品的模具、专用设备，并且不得使用、转移已经制造的专利产品或者以任何形式将该产品投放市场", "对使用专利方法的，责令其停止使用，并且不得使用、转移依照专利方法直接获得的产品或者以任何方式将该产品投放市场", "对销售专利产品或者依照专利方法直接获得的产品的，责令其停止销售，并且不得以任何形式转移尚未出售的专利产品或者依照专利方法直接获得的产品", "对许诺销售专利产品或者依照专利方法直接获得的产品的，责令其停止作出销售的意思表示，并且不得进行任何实际销售行为", "对进口专利产品或者依照专利方法直接获得的产品的，对进入本市的产品，责令侵权人不得使用或者以任何方式转移该产品"]⟩
theorem rule_2bfa62861a85_23 (i : Nat) (e : Evidence) :
    review check_2bfa62861a85_23 i e = positive check_2bfa62861a85_23.mode ↔
    e.scope check_2bfa62861a85_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2bfa62861a85_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2bfa62861a85_23 i e
example : tests check_2bfa62861a85_23 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第三条（节选）　下列重大事项应当提请市人大常委会审议，并由市人大常委会作出相应的决议或者决定：（一）为保证宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定在本市遵守和执行的重大措施；（二）推进依法治市的有关重要措施；（三）涉及全市人民切身利益的改革方案；（四）本市国民经济和社会发展计划的部分变更、市级预算的调整方案和市级决算；（五）本市城市总体规划和涉及城市性质、规模、发展方向和总体布局的重大变更；（六）市级荣誉称号的授予或者撤销；（七）市人民检察院检察长因不同意检察委员会多数人的意见而报请市人大常委会决定的重大问题；（八）市人民代表大会授权市人大常委会决定的重大事项；（九）法律、法规规定应当由市人大常委会决定的其他重大事项。
按项核对办理要求
-/
def check_d5224918ca12_3 : Rule :=
  ⟨"下列重大事项应当提请市人大常委会审议，并由市人大常委会作出相应的决议或者决定：", .duty, ["为保证宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定在本市遵守和执行的重大措施", "推进依法治市的有关重要措施", "涉及全市人民切身利益的改革方案", "本市国民经济和社会发展计划的部分变更、市级预算的调整方案和市级决算", "本市城市总体规划和涉及城市性质、规模、发展方向和总体布局的重大变更", "市级荣誉称号的授予或者撤销", "市人民检察院检察长因不同意检察委员会多数人的意见而报请市人大常委会决定的重大问题", "市人民代表大会授权市人大常委会决定的重大事项", "法律、法规规定应当由市人大常委会决定的其他重大事项"]⟩
theorem rule_d5224918ca12_3 (i : Nat) (e : Evidence) :
    review check_d5224918ca12_3 i e = positive check_d5224918ca12_3.mode ↔
    e.scope check_d5224918ca12_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5224918ca12_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5224918ca12_3 i e
example : tests check_d5224918ca12_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第九条（节选）　在市人民代表大会会议举行前，市人民代表大会常务委员会负责做好下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）提出主席团常务主席、执行主席名单草案；（四）提出副秘书长名单草案；（五）决定列席会议人员名单；（六）会议的其他准备事项。
按项核对列明工作
-/
def check_7de648ef3620_9 : Rule :=
  ⟨"在市人民代表大会会议举行前，市人民代表大会常务委员会负责做好下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "提出主席团常务主席、执行主席名单草案", "提出副秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_7de648ef3620_9 (i : Nat) (e : Evidence) :
    review check_7de648ef3620_9 i e = positive check_7de648ef3620_9.mode ↔
    e.scope check_7de648ef3620_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7de648ef3620_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7de648ef3620_9 i e
example : tests check_7de648ef3620_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十六条（节选）　主席团第一次会议从主席团成员中推选常务主席若干人和每次大会全体会议的执行主席若干人，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_7de648ef3620_16 : Rule :=
  ⟨"主席团第一次会议从主席团成员中推选常务主席若干人和每次大会全体会议的执行主席若干人，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_7de648ef3620_16 (i : Nat) (e : Evidence) :
    review check_7de648ef3620_16 i e = positive check_7de648ef3620_16.mode ↔
    e.scope check_7de648ef3620_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7de648ef3620_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7de648ef3620_16 i e
example : tests check_7de648ef3620_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第三条（节选）　本市人民建议征集应当坚持以人民为中心，遵循下列原则：（一）倾听民意，广纳民智；（二）畅通渠道，便捷高效；（三）推动转化，优化治理；（四）公开透明，接受监督。
按项核对办理要求
-/
def check_0235666387e4_3 : Rule :=
  ⟨"本市人民建议征集应当坚持以人民为中心，遵循下列原则：", .duty, ["倾听民意，广纳民智", "畅通渠道，便捷高效", "推动转化，优化治理", "公开透明，接受监督"]⟩
theorem rule_0235666387e4_3 (i : Nat) (e : Evidence) :
    review check_0235666387e4_3 i e = positive check_0235666387e4_3.mode ↔
    e.scope check_0235666387e4_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0235666387e4_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0235666387e4_3 i e
example : tests check_0235666387e4_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第六条（节选）　负责人民建议征集的工作机构，按照各自职责，依法开展下列工作：（一）制定人民建议征集工作制度和工作流程；（二）征求、收集、接收、处理人民建议；（三）承办上一级和本级国家机关、相关国家机关交办或者转送的人民建议；（四）加强人民建议的分析研判，提出工作建议，促进落实转化；（五）依法应当履行的其他职责。
按项核对列明工作
-/
def check_0235666387e4_6 : Rule :=
  ⟨"负责人民建议征集的工作机构，按照各自职责，依法开展下列工作：", .task, ["制定人民建议征集工作制度和工作流程", "征求、收集、接收、处理人民建议", "承办上一级和本级国家机关、相关国家机关交办或者转送的人民建议", "加强人民建议的分析研判，提出工作建议，促进落实转化", "依法应当履行的其他职责"]⟩
theorem rule_0235666387e4_6 (i : Nat) (e : Evidence) :
    review check_0235666387e4_6 i e = positive check_0235666387e4_6.mode ↔
    e.scope check_0235666387e4_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0235666387e4_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0235666387e4_6 i e
example : tests check_0235666387e4_6 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十二条（节选）　本市各级国家机关应当通过下列方式及时反馈人民建议办理情况：（一）对于主动征求、收集到的人民建议，可以通过向社会公众发布征集情况的方式集中反馈；（二）对于日常接收到的人民建议，可以通过书面、电话、短信、网络等方式向建议人反馈；（三）其他反馈方式。
按项核对办理要求
-/
def check_0235666387e4_12 : Rule :=
  ⟨"本市各级国家机关应当通过下列方式及时反馈人民建议办理情况：", .duty, ["对于主动征求、收集到的人民建议，可以通过向社会公众发布征集情况的方式集中反馈", "对于日常接收到的人民建议，可以通过书面、电话、短信、网络等方式向建议人反馈", "其他反馈方式"]⟩
theorem rule_0235666387e4_12 (i : Nat) (e : Evidence) :
    review check_0235666387e4_12 i e = positive check_0235666387e4_12.mode ↔
    e.scope check_0235666387e4_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0235666387e4_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0235666387e4_12 i e
example : tests check_0235666387e4_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第六十八条（节选）　物业维修、更新、改造和养护的费用，按照下列规定承担：（一）专有部分的所需费用，由拥有专有部分的业主承担；（二）部分共用部分的所需费用，由拥有部分共用部分业主按照各自拥有的房屋建筑面积比例共同承担；（三）全体共用部分的所需费用，由物业管理区域内的全体业主按照各自拥有的房屋建筑面积比例共同承担。
按项核对办理规定
-/
def check_8951bc663b8b_68 : Rule :=
  ⟨"物业维修、更新、改造和养护的费用，按照下列规定承担：", .standard, ["专有部分的所需费用，由拥有专有部分的业主承担", "部分共用部分的所需费用，由拥有部分共用部分业主按照各自拥有的房屋建筑面积比例共同承担", "全体共用部分的所需费用，由物业管理区域内的全体业主按照各自拥有的房屋建筑面积比例共同承担"]⟩
theorem rule_8951bc663b8b_68 (i : Nat) (e : Evidence) :
    review check_8951bc663b8b_68 i e = positive check_8951bc663b8b_68.mode ↔
    e.scope check_8951bc663b8b_68.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8951bc663b8b_68 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8951bc663b8b_68 i e
example : tests check_8951bc663b8b_68 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十五条（节选）　行政机关依据法律法规授权，根据当事人申请，可以对下列与行政管理活动相关的民事纠纷进行行政裁决：（一）自然资源权属争议；（二）知识产权侵权纠纷和补偿争议；（三）政府采购活动争议；（四）法律法规规定的其他事项。
按项核对可选方式
-/
def check_6fc2556db1f8_35 : Rule :=
  ⟨"行政机关依据法律法规授权，根据当事人申请，可以对下列与行政管理活动相关的民事纠纷进行行政裁决：", .option, ["自然资源权属争议", "知识产权侵权纠纷和补偿争议", "政府采购活动争议", "法律法规规定的其他事项"]⟩
theorem rule_6fc2556db1f8_35 (i : Nat) (e : Evidence) :
    review check_6fc2556db1f8_35 i e = positive check_6fc2556db1f8_35.mode ↔
    e.scope check_6fc2556db1f8_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6fc2556db1f8_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6fc2556db1f8_35 i e
example : tests check_6fc2556db1f8_35 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第八条（节选）　本市优先支持下列促进电子商务发展的项目：（一）先进制造业和现代服务业等重点领域电子商务平台的建设。（二）电子支付、安全认证、信用服务、物流信息等电子商务服务体系的建设。（三）电子商务关键技术的研发和推广应用。
按项核对政策支持
-/
def check_22cbefb63cac_8 : Rule :=
  ⟨"本市优先支持下列促进电子商务发展的项目：", .support, ["先进制造业和现代服务业等重点领域电子商务平台的建设", "电子支付、安全认证、信用服务、物流信息等电子商务服务体系的建设", "电子商务关键技术的研发和推广应用"]⟩
theorem rule_22cbefb63cac_8 (i : Nat) (e : Evidence) :
    review check_22cbefb63cac_8 i e = positive check_22cbefb63cac_8.mode ↔
    e.scope check_22cbefb63cac_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_22cbefb63cac_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_22cbefb63cac_8 i e
example : tests check_22cbefb63cac_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十条（节选）　研发机构、高等院校可以通过下列方式，将科技成果作价投资：（一）以本单位名义将科技成果作价投资；（二）通过资产划拨等方式将科技成果转移至本单位独资设立的负责资产管理的法人，并以该法人名义将科技成果作价投资；（三）单位与完成、转化职务科技成果做出重要贡献的人员对科技成果作价投资所形成股份或者出资比例的分配作出事先约定的，以本单位和相关人员名义将该科技成果作价投资。
按项核对可选方式
-/
def check_b064a02fb8d5_10 : Rule :=
  ⟨"研发机构、高等院校可以通过下列方式，将科技成果作价投资：", .option, ["以本单位名义将科技成果作价投资", "通过资产划拨等方式将科技成果转移至本单位独资设立的负责资产管理的法人，并以该法人名义将科技成果作价投资", "单位与完成、转化职务科技成果做出重要贡献的人员对科技成果作价投资所形成股份或者出资比例的分配作出事先约定的，以本单位和相关人员名义将该科技成果作价投资"]⟩
theorem rule_b064a02fb8d5_10 (i : Nat) (e : Evidence) :
    review check_b064a02fb8d5_10 i e = positive check_b064a02fb8d5_10.mode ↔
    e.scope check_b064a02fb8d5_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b064a02fb8d5_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b064a02fb8d5_10 i e
example : tests check_b064a02fb8d5_10 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十九条（节选）　本市鼓励设立各类科技成果转化专业服务机构，为科技成果转化提供下列服务：（一）科技成果信息的搜集、筛选、分析、加工；（二）科技成果的交易代理；（三）科技成果的价值评估；（四）科技成果转化人才培训；（五）科技创业孵化服务；（六）科技成果转化的其他服务。
按项核对政策支持
-/
def check_b064a02fb8d5_19 : Rule :=
  ⟨"本市鼓励设立各类科技成果转化专业服务机构，为科技成果转化提供下列服务：", .support, ["科技成果信息的搜集、筛选、分析、加工", "科技成果的交易代理", "科技成果的价值评估", "科技成果转化人才培训", "科技创业孵化服务", "科技成果转化的其他服务"]⟩
theorem rule_b064a02fb8d5_19 (i : Nat) (e : Evidence) :
    review check_b064a02fb8d5_19 i e = positive check_b064a02fb8d5_19.mode ↔
    e.scope check_b064a02fb8d5_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b064a02fb8d5_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b064a02fb8d5_19 i e
example : tests check_b064a02fb8d5_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十三条（节选）　本市支持养老服务机构和其他社会专业机构为失能老年人的家庭照顾者提供下列支持服务：（一）临时或者短期的托养照顾；（二）家庭关爱服务；（三）照护知识与技能培训；（四）其他有助于提升家庭照顾能力或者改善其生活质量的相关服务。
按项核对政策支持
-/
def check_47edc0560861_43 : Rule :=
  ⟨"本市支持养老服务机构和其他社会专业机构为失能老年人的家庭照顾者提供下列支持服务：", .support, ["临时或者短期的托养照顾", "家庭关爱服务", "照护知识与技能培训", "其他有助于提升家庭照顾能力或者改善其生活质量的相关服务"]⟩
theorem rule_47edc0560861_43 (i : Nat) (e : Evidence) :
    review check_47edc0560861_43 i e = positive check_47edc0560861_43.mode ↔
    e.scope check_47edc0560861_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47edc0560861_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_47edc0560861_43 i e
example : tests check_47edc0560861_43 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第十五条（节选）　成员大会是经济合作社的权力机构，可以就下列事项作出决定：（一）制定和修改章程；（二）选举和罢免理事会、监事会成员；（三）审议理事会、监事会工作报告；（四）合并、分立以及因其他事由解散的实施方案；（五）农村集体资产发展规划、经营方式、重要规章制度、重大投资项目；（六）年度财务收支预算、决算和收益分配方案；（七）成员的增减；（八）法律、法规和章程规定的其他事项。
按项核对可选方式
-/
def check_9bb66f7a66d1_15 : Rule :=
  ⟨"成员大会是经济合作社的权力机构，可以就下列事项作出决定：", .option, ["制定和修改章程", "选举和罢免理事会、监事会成员", "审议理事会、监事会工作报告", "合并、分立以及因其他事由解散的实施方案", "农村集体资产发展规划、经营方式、重要规章制度、重大投资项目", "年度财务收支预算、决算和收益分配方案", "成员的增减", "法律、法规和章程规定的其他事项"]⟩
theorem rule_9bb66f7a66d1_15 (i : Nat) (e : Evidence) :
    review check_9bb66f7a66d1_15 i e = positive check_9bb66f7a66d1_15.mode ↔
    e.scope check_9bb66f7a66d1_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9bb66f7a66d1_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9bb66f7a66d1_15 i e
example : tests check_9bb66f7a66d1_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第十条（节选）　劳动合同应当具备以下条款：（一）劳动合同期限；（二）工作内容；（三）劳动保护和劳动条件；（四）劳动报酬；（五）劳动纪律；（六）劳动合同终止的条件；（七）违反劳动合同的责任。
按项核对办理要求
-/
def check_0c5515efa38c_10 : Rule :=
  ⟨"劳动合同应当具备以下条款：", .duty, ["劳动合同期限", "工作内容", "劳动保护和劳动条件", "劳动报酬", "劳动纪律", "劳动合同终止的条件", "违反劳动合同的责任"]⟩
theorem rule_0c5515efa38c_10 (i : Nat) (e : Evidence) :
    review check_0c5515efa38c_10 i e = positive check_0c5515efa38c_10.mode ↔
    e.scope check_0c5515efa38c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c5515efa38c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c5515efa38c_10 i e
example : tests check_0c5515efa38c_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第二十七条（节选）　应当订立书面劳动合同而未订立，但劳动者按照用人单位要求履行了劳动义务的，当事人的劳动合同关系成立，劳动者的劳动报酬和劳动条件，按照下列规定确认：（一）劳动报酬和劳动条件高于用人单位规章制度、集体合同规定或者法定劳动标准相应内容的，按照实际已经履行的内容确认；（二）劳动报酬和劳动条件低于用人单位规章制度、集体合同或者法定劳动标准的，按照有利于劳动者的原则确认。
按项核对办理要求
-/
def check_0c5515efa38c_27 : Rule :=
  ⟨"应当订立书面劳动合同而未订立，但劳动者按照用人单位要求履行了劳动义务的，当事人的劳动合同关系成立，劳动者的劳动报酬和劳动条件，按照下列规定确认：", .duty, ["劳动报酬和劳动条件高于用人单位规章制度、集体合同规定或者法定劳动标准相应内容的，按照实际已经履行的内容确认", "劳动报酬和劳动条件低于用人单位规章制度、集体合同或者法定劳动标准的，按照有利于劳动者的原则确认"]⟩
theorem rule_0c5515efa38c_27 (i : Nat) (e : Evidence) :
    review check_0c5515efa38c_27 i e = positive check_0c5515efa38c_27.mode ↔
    e.scope check_0c5515efa38c_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c5515efa38c_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c5515efa38c_27 i e
example : tests check_0c5515efa38c_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第十八条（节选）　经营者不得从事下列欺骗性有奖销售：（一）谎称有奖；（二）采取不正当手段让内定人员中奖；（三）对所设奖项的种类、中奖概率、获奖方法、开奖日期等作虚假的表示；（四）将有中奖标志的商品、奖券与没有中奖标志的商品、奖券不同时投放市场，或者将有不同中奖标志的商品、奖券不同时投放市场；（五）利用有奖销售手段推销质次价高的商品。
按项核对明列禁止
-/
def check_e8af45c92c0a_18 : Rule :=
  ⟨"经营者不得从事下列欺骗性有奖销售：", .ban, ["谎称有奖", "采取不正当手段让内定人员中奖", "对所设奖项的种类、中奖概率、获奖方法、开奖日期等作虚假的表示", "将有中奖标志的商品、奖券与没有中奖标志的商品、奖券不同时投放市场，或者将有不同中奖标志的商品、奖券不同时投放市场", "利用有奖销售手段推销质次价高的商品"]⟩
theorem rule_e8af45c92c0a_18 (i : Nat) (e : Evidence) :
    review check_e8af45c92c0a_18 i e = positive check_e8af45c92c0a_18.mode ↔
    e.scope check_e8af45c92c0a_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e8af45c92c0a_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e8af45c92c0a_18 i e
example : tests check_e8af45c92c0a_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第八条（节选）　本市对古树、名木和古树后续资源按下列规定实行分级保护：（一）名木以及树龄在三百年以上的古树为一级保护；（二）树龄在一百年以上三百年以下的古树为二级保护；（三）古树后续资源为三级保护。
按项核对办理规定
-/
def check_494cf19965a3_8 : Rule :=
  ⟨"本市对古树、名木和古树后续资源按下列规定实行分级保护：", .standard, ["名木以及树龄在三百年以上的古树为一级保护", "树龄在一百年以上三百年以下的古树为二级保护", "古树后续资源为三级保护"]⟩
theorem rule_494cf19965a3_8 (i : Nat) (e : Evidence) :
    review check_494cf19965a3_8 i e = positive check_494cf19965a3_8.mode ↔
    e.scope check_494cf19965a3_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_494cf19965a3_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_494cf19965a3_8 i e
example : tests check_494cf19965a3_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第十二条（节选）　市绿化行政管理部门应当会同市规划管理部门，按照下列规定，划定古树、名木和古树后续资源的保护区：（一）列为古树、名木的，其保护区为不小于树冠垂直投影外五米；（二）列为古树后续资源的，其保护区为不小于树冠垂直投影外二米。
按项核对办理要求
-/
def check_494cf19965a3_12 : Rule :=
  ⟨"市绿化行政管理部门应当会同市规划管理部门，按照下列规定，划定古树、名木和古树后续资源的保护区：", .duty, ["列为古树、名木的，其保护区为不小于树冠垂直投影外五米", "列为古树后续资源的，其保护区为不小于树冠垂直投影外二米"]⟩
theorem rule_494cf19965a3_12 (i : Nat) (e : Evidence) :
    review check_494cf19965a3_12 i e = positive check_494cf19965a3_12.mode ↔
    e.scope check_494cf19965a3_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_494cf19965a3_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_494cf19965a3_12 i e
example : tests check_494cf19965a3_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十三条（节选）　司法鉴定机构受理司法鉴定委托的，应当与办案机关书面确认下列事项：（一）办案机关、诉讼当事人和司法鉴定机构的基本情况；（二）委托鉴定的事项、用途、要求、时限和是否重新鉴定；（三）鉴定事项所涉及案件的基本案情；（四）办案机关提供的鉴定材料目录和数量，以及检材耗损的处理；（五）鉴定的收费项目、收费标准、收费方式、收费金额和结算方式；（六）其他需要确认的事项。
按项核对办理要求
-/
def check_48d2c42b3aa9_23 : Rule :=
  ⟨"司法鉴定机构受理司法鉴定委托的，应当与办案机关书面确认下列事项：", .duty, ["办案机关、诉讼当事人和司法鉴定机构的基本情况", "委托鉴定的事项、用途、要求、时限和是否重新鉴定", "鉴定事项所涉及案件的基本案情", "办案机关提供的鉴定材料目录和数量，以及检材耗损的处理", "鉴定的收费项目、收费标准、收费方式、收费金额和结算方式", "其他需要确认的事项"]⟩
theorem rule_48d2c42b3aa9_23 (i : Nat) (e : Evidence) :
    review check_48d2c42b3aa9_23 i e = positive check_48d2c42b3aa9_23.mode ↔
    e.scope check_48d2c42b3aa9_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48d2c42b3aa9_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48d2c42b3aa9_23 i e
example : tests check_48d2c42b3aa9_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第三十九条（节选）　市、区司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人开展经常性的监督、检查：（一）遵守司法鉴定管理法律、法规和规章的情况；（二）制定和执行司法鉴定管理制度的情况；（三）实施司法鉴定程序和执行司法鉴定标准、技术规范的情况；（四）遵守司法鉴定职业道德和执业纪律的情况；（五）开展司法鉴定业务和鉴定质量的情况；（六）法律、法规、规章规定的其他事项。
按项核对办理要求
-/
def check_48d2c42b3aa9_39 : Rule :=
  ⟨"市、区司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人开展经常性的监督、检查：", .duty, ["遵守司法鉴定管理法律、法规和规章的情况", "制定和执行司法鉴定管理制度的情况", "实施司法鉴定程序和执行司法鉴定标准、技术规范的情况", "遵守司法鉴定职业道德和执业纪律的情况", "开展司法鉴定业务和鉴定质量的情况", "法律、法规、规章规定的其他事项"]⟩
theorem rule_48d2c42b3aa9_39 (i : Nat) (e : Evidence) :
    review check_48d2c42b3aa9_39 i e = positive check_48d2c42b3aa9_39.mode ↔
    e.scope check_48d2c42b3aa9_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48d2c42b3aa9_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48d2c42b3aa9_39 i e
example : tests check_48d2c42b3aa9_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十四条（节选）　常务委员会审议专项工作报告时，重点审议下列内容：（一）贯彻执行有关法律、法规和政策的情况；（二）专项工作的成效、存在的主要问题；（三）加强和改进专项工作的措施；（四）其他与专项工作报告相关的问题。
按项核对审议与决定事项
-/
def check_c63def2813fc_24 : Rule :=
  ⟨"常务委员会审议专项工作报告时，重点审议下列内容：", .agenda, ["贯彻执行有关法律、法规和政策的情况", "专项工作的成效、存在的主要问题", "加强和改进专项工作的措施", "其他与专项工作报告相关的问题"]⟩
theorem rule_c63def2813fc_24 (i : Nat) (e : Evidence) :
    review check_c63def2813fc_24 i e = positive check_c63def2813fc_24.mode ↔
    e.scope check_c63def2813fc_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c63def2813fc_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c63def2813fc_24 i e
example : tests check_c63def2813fc_24 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）市人民政府制定的规章；（二）本级人民政府制定的规范性文件；（三）本级监察委员会制定的规范性文件；（四）本级人民法院、人民检察院制定的规范性文件；（五）下一级人民代表大会及其常务委员会作出的决议、决定；（六）依法应当向常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_c63def2813fc_49 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["市人民政府制定的规章", "本级人民政府制定的规范性文件", "本级监察委员会制定的规范性文件", "本级人民法院、人民检察院制定的规范性文件", "下一级人民代表大会及其常务委员会作出的决议、决定", "依法应当向常务委员会报送备案的其他规范性文件"]⟩
theorem rule_c63def2813fc_49 (i : Nat) (e : Evidence) :
    review check_c63def2813fc_49 i e = positive check_c63def2813fc_49.mode ↔
    e.scope check_c63def2813fc_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c63def2813fc_49 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c63def2813fc_49 i e
example : tests check_c63def2813fc_49 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三十三条（节选）　下列地名标志应当在规定的位置设置：（一）居住区名称的标志，在居住区与主要城市道路和公路连接的出入口设置；（二）集镇名称的标志，在主要城市道路和公路经过或者毗邻集镇的边缘处设置；（三）路名标志，在城市道路和公路的起止点及交叉处设置，相邻交叉处距离较长的，在中间增设路名标志。
按项核对办理要求
-/
def check_ca0bdcdcb82c_33 : Rule :=
  ⟨"下列地名标志应当在规定的位置设置：", .duty, ["居住区名称的标志，在居住区与主要城市道路和公路连接的出入口设置", "集镇名称的标志，在主要城市道路和公路经过或者毗邻集镇的边缘处设置", "路名标志，在城市道路和公路的起止点及交叉处设置，相邻交叉处距离较长的，在中间增设路名标志"]⟩
theorem rule_ca0bdcdcb82c_33 (i : Nat) (e : Evidence) :
    review check_ca0bdcdcb82c_33 i e = positive check_ca0bdcdcb82c_33.mode ↔
    e.scope check_ca0bdcdcb82c_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca0bdcdcb82c_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca0bdcdcb82c_33 i e
example : tests check_ca0bdcdcb82c_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第三十四条（节选）　下列建设项目，建设单位或者个人应当按规定申请办理建设工程规划许可证或者乡村建设规划许可证：（一）新建、改建、扩建建筑物、构筑物、道路或者管线工程；（二）需要变动主体承重结构的建筑物或者构筑物的大修工程；（三）市人民政府确定的区域内的房屋立面改造工程。
按项核对办理要求
-/
def check_f9563f9fdfd6_34 : Rule :=
  ⟨"下列建设项目，建设单位或者个人应当按规定申请办理建设工程规划许可证或者乡村建设规划许可证：", .duty, ["新建、改建、扩建建筑物、构筑物、道路或者管线工程", "需要变动主体承重结构的建筑物或者构筑物的大修工程", "市人民政府确定的区域内的房屋立面改造工程"]⟩
theorem rule_f9563f9fdfd6_34 (i : Nat) (e : Evidence) :
    review check_f9563f9fdfd6_34 i e = positive check_f9563f9fdfd6_34.mode ↔
    e.scope check_f9563f9fdfd6_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9563f9fdfd6_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9563f9fdfd6_34 i e
example : tests check_f9563f9fdfd6_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第十二条（节选）　审计机关对国有、国有资本占控股地位或者主导地位的企业的财务收支进行审计，重点审查下列内容：（一）资产、负债、损益情况；（二）对外投资、融资情况；（三）产权转让、资产处置、对外担保情况；（四）内部控制制度建立和执行情况。
按项核对审议与决定事项
-/
def check_6bc15019d46f_12 : Rule :=
  ⟨"审计机关对国有、国有资本占控股地位或者主导地位的企业的财务收支进行审计，重点审查下列内容：", .agenda, ["资产、负债、损益情况", "对外投资、融资情况", "产权转让、资产处置、对外担保情况", "内部控制制度建立和执行情况"]⟩
theorem rule_6bc15019d46f_12 (i : Nat) (e : Evidence) :
    review check_6bc15019d46f_12 i e = positive check_6bc15019d46f_12.mode ↔
    e.scope check_6bc15019d46f_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bc15019d46f_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6bc15019d46f_12 i e
example : tests check_6bc15019d46f_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第十三条（节选）　审计机关对国有、国有资本占控股地位或者主导地位的地方金融机构的财务收支进行审计，重点审查下列内容：（一）资产、负债、损益及表外业务情况；（二）经营业务合规情况；（三）风险管理情况；（四）资产质量情况；（五）内部控制制度建立和执行情况。
按项核对审议与决定事项
-/
def check_6bc15019d46f_13 : Rule :=
  ⟨"审计机关对国有、国有资本占控股地位或者主导地位的地方金融机构的财务收支进行审计，重点审查下列内容：", .agenda, ["资产、负债、损益及表外业务情况", "经营业务合规情况", "风险管理情况", "资产质量情况", "内部控制制度建立和执行情况"]⟩
theorem rule_6bc15019d46f_13 (i : Nat) (e : Evidence) :
    review check_6bc15019d46f_13 i e = positive check_6bc15019d46f_13.mode ↔
    e.scope check_6bc15019d46f_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bc15019d46f_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6bc15019d46f_13 i e
example : tests check_6bc15019d46f_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第十四条（节选）　审计机关对政府投资和以政府投资为主的建设项目的预算执行情况和决算进行审计，重点审查下列内容：（一）履行基本建设程序情况；（二）投资控制和资金管理使用情况；（三）项目建设管理情况；（四）工程成本支出情况。
按项核对审议与决定事项
-/
def check_6bc15019d46f_14 : Rule :=
  ⟨"审计机关对政府投资和以政府投资为主的建设项目的预算执行情况和决算进行审计，重点审查下列内容：", .agenda, ["履行基本建设程序情况", "投资控制和资金管理使用情况", "项目建设管理情况", "工程成本支出情况"]⟩
theorem rule_6bc15019d46f_14 (i : Nat) (e : Evidence) :
    review check_6bc15019d46f_14 i e = positive check_6bc15019d46f_14.mode ↔
    e.scope check_6bc15019d46f_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bc15019d46f_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6bc15019d46f_14 i e
example : tests check_6bc15019d46f_14 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第十五条（节选）　审计机关对本条例第十条所列事项中涉及资源保护与开发利用、污染防治、生态系统保护和生态治理工程、节能减排资金的，可以专门开展资源环境审计，重点审查下列内容：（一）资源环境保护事项相关资金的征收、分配、使用和管理情况；（二）资源环境保护政策法规贯彻执行情况；（三）资源环境保护项目的建设及运营效果。
按项核对审议与决定事项
-/
def check_6bc15019d46f_15 : Rule :=
  ⟨"审计机关对本条例第十条所列事项中涉及资源保护与开发利用、污染防治、生态系统保护和生态治理工程、节能减排资金的，可以专门开展资源环境审计，重点审查下列内容：", .agenda, ["资源环境保护事项相关资金的征收、分配、使用和管理情况", "资源环境保护政策法规贯彻执行情况", "资源环境保护项目的建设及运营效果"]⟩
theorem rule_6bc15019d46f_15 (i : Nat) (e : Evidence) :
    review check_6bc15019d46f_15 i e = positive check_6bc15019d46f_15.mode ↔
    e.scope check_6bc15019d46f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bc15019d46f_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6bc15019d46f_15 i e
example : tests check_6bc15019d46f_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第十四条（节选）　市人民政府应当将下列事项及时报市人大常委会备案：（一）市人民政府有关预算的决定和命令；（二）市级预算与区、县预算有关收入和支出项目的划分，区、县向市上解收入，市对区、县返还或者给予补助的具体办法；（三）报送国务院备案的预算收支总表；（四）市人大常委会认为应当备案的其他事项。
按项核对办理要求
-/
def check_ac82bcee2ac5_14 : Rule :=
  ⟨"市人民政府应当将下列事项及时报市人大常委会备案：", .duty, ["市人民政府有关预算的决定和命令", "市级预算与区、县预算有关收入和支出项目的划分，区、县向市上解收入，市对区、县返还或者给予补助的具体办法", "报送国务院备案的预算收支总表", "市人大常委会认为应当备案的其他事项"]⟩
theorem rule_ac82bcee2ac5_14 (i : Nat) (e : Evidence) :
    review check_ac82bcee2ac5_14 i e = positive check_ac82bcee2ac5_14.mode ↔
    e.scope check_ac82bcee2ac5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac82bcee2ac5_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ac82bcee2ac5_14 i e
example : tests check_ac82bcee2ac5_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第七条（节选）　本市下列建设工程中的建设工程材料采购，建设单位、建设工程总承包单位或者施工单位应当通过招标投标方式进行：（一）大型基础设施、公用事业等关系社会公共利益、公众安全的项目；（二）全部或者部分使用国有资金投资或者国家融资的项目；（三）使用国际组织或者外国政府贷款、援助资金的项目；（四）法律或者国务院规定的其他项目。
按项核对办理要求
-/
def check_c911e051243c_7 : Rule :=
  ⟨"本市下列建设工程中的建设工程材料采购，建设单位、建设工程总承包单位或者施工单位应当通过招标投标方式进行：", .duty, ["大型基础设施、公用事业等关系社会公共利益、公众安全的项目", "全部或者部分使用国有资金投资或者国家融资的项目", "使用国际组织或者外国政府贷款、援助资金的项目", "法律或者国务院规定的其他项目"]⟩
theorem rule_c911e051243c_7 (i : Nat) (e : Evidence) :
    review check_c911e051243c_7 i e = positive check_c911e051243c_7.mode ↔
    e.scope check_c911e051243c_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c911e051243c_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c911e051243c_7 i e
example : tests check_c911e051243c_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第十四条（节选）　下列建设工程，建设单位应当委托监理单位实行监理：（一）国家和本市重点建设工程；（二）大中型公用事业工程；（三）住宅工程；（四）利用外国政府或者国际组织贷款、援助资金的工程；（五）国家和市人民政府规定应当实行监理的其他工程。
按项核对办理要求
-/
def check_d7062fcb715b_14 : Rule :=
  ⟨"下列建设工程，建设单位应当委托监理单位实行监理：", .duty, ["国家和本市重点建设工程", "大中型公用事业工程", "住宅工程", "利用外国政府或者国际组织贷款、援助资金的工程", "国家和市人民政府规定应当实行监理的其他工程"]⟩
theorem rule_d7062fcb715b_14 (i : Nat) (e : Evidence) :
    review check_d7062fcb715b_14 i e = positive check_d7062fcb715b_14.mode ↔
    e.scope check_d7062fcb715b_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d7062fcb715b_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d7062fcb715b_14 i e
example : tests check_d7062fcb715b_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十一条（节选）　相关部门履行下列职责时，涉及不可移动文物的，应当征询同级文物行政管理部门的意见：（一）市和区、县规划土地行政管理部门组织编制城乡规划、土地利用规划或者进行土地出让前；（二）市建设行政管理部门会同相关部门和区、县人民政府确定旧城区改建范围；（三）市房屋行政管理部门确定符合其他公共利益需要征收房屋的项目；（四）其他行政管理部门需要征询意见的情况。
按项核对明列职责
-/
def check_016c7267f7f9_11 : Rule :=
  ⟨"相关部门履行下列职责时，涉及不可移动文物的，应当征询同级文物行政管理部门的意见：", .role, ["市和区、县规划土地行政管理部门组织编制城乡规划、土地利用规划或者进行土地出让前", "市建设行政管理部门会同相关部门和区、县人民政府确定旧城区改建范围", "市房屋行政管理部门确定符合其他公共利益需要征收房屋的项目", "其他行政管理部门需要征询意见的情况"]⟩
theorem rule_016c7267f7f9_11 (i : Nat) (e : Evidence) :
    review check_016c7267f7f9_11 i e = positive check_016c7267f7f9_11.mode ↔
    e.scope check_016c7267f7f9_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_016c7267f7f9_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_016c7267f7f9_11 i e
example : tests check_016c7267f7f9_11 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十五条（节选）　本市鼓励有关单位在下列与无障碍环境建设相关的活动中，邀请残疾人联合会、依法设立的老年人组织等组织以及残疾人、老年人等有无障碍需求的社会成员代表，进行意见征询、试用体验：（一）无障碍设施设计；（二）新建、改建、扩建公共服务场所、公共活动场所、商业服务场所等建设项目竣工验收；（三）信息化项目建设；（四）无障碍产品设计、研发；（五）其他与无障碍环境建设相关的活动。
按项核对政策支持
-/
def check_8ffd735b1987_65 : Rule :=
  ⟨"本市鼓励有关单位在下列与无障碍环境建设相关的活动中，邀请残疾人联合会、依法设立的老年人组织等组织以及残疾人、老年人等有无障碍需求的社会成员代表，进行意见征询、试用体验：", .support, ["无障碍设施设计", "新建、改建、扩建公共服务场所、公共活动场所、商业服务场所等建设项目竣工验收", "信息化项目建设", "无障碍产品设计、研发", "其他与无障碍环境建设相关的活动"]⟩
theorem rule_8ffd735b1987_65 (i : Nat) (e : Evidence) :
    review check_8ffd735b1987_65 i e = positive check_8ffd735b1987_65.mode ↔
    e.scope check_8ffd735b1987_65.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8ffd735b1987_65 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8ffd735b1987_65 i e
example : tests check_8ffd735b1987_65 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第十五条（节选）　建立公物仓管理制度的各级机关应当按照应纳尽纳的原则，将下列资产纳入本级公物仓管理：（一）闲置资产；（二）低效运行或者超标准配置的资产；（三）待处置资产中仍有使用价值的资产；（四）因机关撤销、合并、改制等原因腾出的资产；（五）举办重大会议、大型活动或者组建临时机构购置的资产；（六）其他可以共享共用的设备设施等资产。
按项核对办理要求
-/
def check_374ee63cd649_15 : Rule :=
  ⟨"建立公物仓管理制度的各级机关应当按照应纳尽纳的原则，将下列资产纳入本级公物仓管理：", .duty, ["闲置资产", "低效运行或者超标准配置的资产", "待处置资产中仍有使用价值的资产", "因机关撤销、合并、改制等原因腾出的资产", "举办重大会议、大型活动或者组建临时机构购置的资产", "其他可以共享共用的设备设施等资产"]⟩
theorem rule_374ee63cd649_15 (i : Nat) (e : Evidence) :
    review check_374ee63cd649_15 i e = positive check_374ee63cd649_15.mode ↔
    e.scope check_374ee63cd649_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_374ee63cd649_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_374ee63cd649_15 i e
example : tests check_374ee63cd649_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第二十八条（节选）　在机场广场、候机楼从事下列活动的，应当经机场管理机构同意：（一）散发和张贴广告、宣传品；（二）组织展览、咨询、文娱、体育等活动；（三）举办商业展销会、促销会；（四）开展募捐活动；（五）拍摄影视片。
按项核对办理要求
-/
def check_a263785f8cf4_28 : Rule :=
  ⟨"在机场广场、候机楼从事下列活动的，应当经机场管理机构同意：", .duty, ["散发和张贴广告、宣传品", "组织展览、咨询、文娱、体育等活动", "举办商业展销会、促销会", "开展募捐活动", "拍摄影视片"]⟩
theorem rule_a263785f8cf4_28 (i : Nat) (e : Evidence) :
    review check_a263785f8cf4_28 i e = positive check_a263785f8cf4_28.mode ↔
    e.scope check_a263785f8cf4_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a263785f8cf4_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a263785f8cf4_28 i e
example : tests check_a263785f8cf4_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第三十一条（节选）　对严重失信主体，行政机关应当严格依照法律、行政法规的规定，就相关联的事项采取以下惩戒措施：（一）限制进入相关市场；（二）限制进入相关行业；（三）限制相关任职资格；（四）限制开展相关金融业务；（五）限制享受相关公共政策；（六）限制获得相关荣誉称号；（七）法律、行政法规规定的其他措施。
按项核对办理要求
-/
def check_a75a1106ebe2_31 : Rule :=
  ⟨"对严重失信主体，行政机关应当严格依照法律、行政法规的规定，就相关联的事项采取以下惩戒措施：", .duty, ["限制进入相关市场", "限制进入相关行业", "限制相关任职资格", "限制开展相关金融业务", "限制享受相关公共政策", "限制获得相关荣誉称号", "法律、行政法规规定的其他措施"]⟩
theorem rule_a75a1106ebe2_31 (i : Nat) (e : Evidence) :
    review check_a75a1106ebe2_31 i e = positive check_a75a1106ebe2_31.mode ↔
    e.scope check_a75a1106ebe2_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a75a1106ebe2_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a75a1106ebe2_31 i e
example : tests check_a75a1106ebe2_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第十九条（节选）　下列绿化工程建设项目，应当按照公开、公平、公正的原则，通过招标方式确定设计、施工单位，并实行监理制度：（一）关系社会公共利益和公共安全的大型基础设施绿化工程建设项目；（二）全部或者部分使用国有资金投资或者国家融资的绿化工程建设项目；（三）使用国际组织或者外国政府贷款、援助资金的绿化工程建设项目；（四）法律或者国务院规定的其他绿化工程建设项目。
按项核对办理要求
-/
def check_56ed3d6c96c9_19 : Rule :=
  ⟨"下列绿化工程建设项目，应当按照公开、公平、公正的原则，通过招标方式确定设计、施工单位，并实行监理制度：", .duty, ["关系社会公共利益和公共安全的大型基础设施绿化工程建设项目", "全部或者部分使用国有资金投资或者国家融资的绿化工程建设项目", "使用国际组织或者外国政府贷款、援助资金的绿化工程建设项目", "法律或者国务院规定的其他绿化工程建设项目"]⟩
theorem rule_56ed3d6c96c9_19 (i : Nat) (e : Evidence) :
    review check_56ed3d6c96c9_19 i e = positive check_56ed3d6c96c9_19.mode ↔
    e.scope check_56ed3d6c96c9_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56ed3d6c96c9_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_56ed3d6c96c9_19 i e
example : tests check_56ed3d6c96c9_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第三十五条（节选）　下列事项，施工单位应当在现场设立告示牌，向社会公示：（一）迁移或者砍伐树木；（二）临时使用绿地、占用绿地；（三）建成绿地内部布局调整。
按项核对办理要求
-/
def check_56ed3d6c96c9_35 : Rule :=
  ⟨"下列事项，施工单位应当在现场设立告示牌，向社会公示：", .duty, ["迁移或者砍伐树木", "临时使用绿地、占用绿地", "建成绿地内部布局调整"]⟩
theorem rule_56ed3d6c96c9_35 (i : Nat) (e : Evidence) :
    review check_56ed3d6c96c9_35 i e = positive check_56ed3d6c96c9_35.mode ↔
    e.scope check_56ed3d6c96c9_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56ed3d6c96c9_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_56ed3d6c96c9_35 i e
example : tests check_56ed3d6c96c9_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第十一条（节选）　下列事项应当向职工代表大会报告，并由职工代表大会审议通过：（一）涉及劳动报酬、工作时间、休息休假、保险福利等事项的集体合同草案；（二）工资调整机制、女职工权益保护、劳动安全卫生等专项集体合同草案；（三）企事业单位因劳动关系变更方案引发群体性劳动纠纷，依照规定开展集体协商形成的专项集体合同草案；（四）国有、集体及其控股企业的薪酬制度，福利制度，劳动用工管理制度，职工教育培训制度，改革改制中涉及的职工安置方案，以及其他涉及职工切身利益的重要事项；（五）事业单位的职工聘任、考核奖惩办法，收益分配的原则和办法，职工生活福利制度，改革改制中涉及的职工安置方案，以及其他涉及职工切身利益的重要事项；（六）法律法规规定或者企事业单位与工会协商确定应当提交职工代表大会审议通过的其他事项。
按项核对办理要求
-/
def check_2e3e8cbd58a1_11 : Rule :=
  ⟨"下列事项应当向职工代表大会报告，并由职工代表大会审议通过：", .duty, ["涉及劳动报酬、工作时间、休息休假、保险福利等事项的集体合同草案", "工资调整机制、女职工权益保护、劳动安全卫生等专项集体合同草案", "企事业单位因劳动关系变更方案引发群体性劳动纠纷，依照规定开展集体协商形成的专项集体合同草案", "国有、集体及其控股企业的薪酬制度，福利制度，劳动用工管理制度，职工教育培训制度，改革改制中涉及的职工安置方案，以及其他涉及职工切身利益的重要事项", "事业单位的职工聘任、考核奖惩办法，收益分配的原则和办法，职工生活福利制度，改革改制中涉及的职工安置方案，以及其他涉及职工切身利益的重要事项", "法律法规规定或者企事业单位与工会协商确定应当提交职工代表大会审议通过的其他事项"]⟩
theorem rule_2e3e8cbd58a1_11 (i : Nat) (e : Evidence) :
    review check_2e3e8cbd58a1_11 i e = positive check_2e3e8cbd58a1_11.mode ↔
    e.scope check_2e3e8cbd58a1_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e3e8cbd58a1_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e3e8cbd58a1_11 i e
example : tests check_2e3e8cbd58a1_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第十二条（节选）　下列事项应当向职工代表大会报告，并接受审查监督：（一）职工代表大会提案办理情况；（二）职工代表大会审议通过的重要事项落实情况；（三）集体合同和专项集体合同履行情况；（四）劳动安全卫生标准执行、社会保险费交缴、职工教育培训经费提取使用等情况；（五）法律法规规定或者企事业单位与工会协商确定应当向职工代表大会报告并接受审查监督的其他事项。
按项核对办理要求
-/
def check_2e3e8cbd58a1_12 : Rule :=
  ⟨"下列事项应当向职工代表大会报告，并接受审查监督：", .duty, ["职工代表大会提案办理情况", "职工代表大会审议通过的重要事项落实情况", "集体合同和专项集体合同履行情况", "劳动安全卫生标准执行、社会保险费交缴、职工教育培训经费提取使用等情况", "法律法规规定或者企事业单位与工会协商确定应当向职工代表大会报告并接受审查监督的其他事项"]⟩
theorem rule_2e3e8cbd58a1_12 (i : Nat) (e : Evidence) :
    review check_2e3e8cbd58a1_12 i e = positive check_2e3e8cbd58a1_12.mode ↔
    e.scope check_2e3e8cbd58a1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e3e8cbd58a1_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e3e8cbd58a1_12 i e
example : tests check_2e3e8cbd58a1_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六十一条（节选）　本市鼓励政策性担保机构、金融机构对企业开展以下项目，优先给予担保或者授信支持：（一）获得国家或者本市财税等政策性支持的节能技术研发、节能产品生产以及节能技术改造项目；（二）得到国家或者本市相关部门表彰或者推荐，并且节能效果显著的项目。
按项核对政策支持
-/
def check_0ed908e1adff_61 : Rule :=
  ⟨"本市鼓励政策性担保机构、金融机构对企业开展以下项目，优先给予担保或者授信支持：", .support, ["获得国家或者本市财税等政策性支持的节能技术研发、节能产品生产以及节能技术改造项目", "得到国家或者本市相关部门表彰或者推荐，并且节能效果显著的项目"]⟩
theorem rule_0ed908e1adff_61 (i : Nat) (e : Evidence) :
    review check_0ed908e1adff_61 i e = positive check_0ed908e1adff_61.mode ↔
    e.scope check_0ed908e1adff_61.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ed908e1adff_61 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0ed908e1adff_61 i e
example : tests check_0ed908e1adff_61 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十六条（节选）　行业协会商会可以根据会员需求提供下列服务，引导会员发展：（一）宣传相关法律法规、政策措施；（二）开展行业研究，发布行业信息，推动行业科技成果转化；（三）引导会员完善治理结构和管理制度，组织技术交流合作、市场拓展、专业培训等活动；（四）向有关部门、单位反映侵害会员权益的行为，协助会员维护自身合法权益；（五）向有关部门、单位反映妨碍全国统一市场和公平竞争的政策措施，协助会员参与市场公平竞争；（六）法律、法规和章程规定的其他服务。
按项核对可选方式
-/
def check_3795c534d58a_26 : Rule :=
  ⟨"行业协会商会可以根据会员需求提供下列服务，引导会员发展：", .option, ["宣传相关法律法规、政策措施", "开展行业研究，发布行业信息，推动行业科技成果转化", "引导会员完善治理结构和管理制度，组织技术交流合作、市场拓展、专业培训等活动", "向有关部门、单位反映侵害会员权益的行为，协助会员维护自身合法权益", "向有关部门、单位反映妨碍全国统一市场和公平竞争的政策措施，协助会员参与市场公平竞争", "法律、法规和章程规定的其他服务"]⟩
theorem rule_3795c534d58a_26 (i : Nat) (e : Evidence) :
    review check_3795c534d58a_26 i e = positive check_3795c534d58a_26.mode ↔
    e.scope check_3795c534d58a_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3795c534d58a_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3795c534d58a_26 i e
example : tests check_3795c534d58a_26 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十八条（节选）　行业协会商会根据行业发展特点和市场需求，可以通过下列方式为会员开拓国际市场、参与国际合作提供专业化服务：（一）组织会员参加国际交流合作、展览展销以及经贸洽谈等活动，与境外行业协会商会、国际组织建立合作机制，推动标准互认、人才交流和技术合作；（二）收集和发布国际市场信息，提供境外投资政策、法律环境、市场动态以及风险预警等信息咨询；（三）协助会员应对跨境投资贸易纠纷、知识产权保护等事宜，提供跨境商事纠纷调解、法律咨询、仲裁协助等服务；（四）组织跨国经营管理、国际商事规则等培训服务，提升会员国际化经营能力；（五）代表行业参与国际标准规则制定、多边行业对话，依法开展对外交流合作。
按项核对可选方式
-/
def check_3795c534d58a_28 : Rule :=
  ⟨"行业协会商会根据行业发展特点和市场需求，可以通过下列方式为会员开拓国际市场、参与国际合作提供专业化服务：", .option, ["组织会员参加国际交流合作、展览展销以及经贸洽谈等活动，与境外行业协会商会、国际组织建立合作机制，推动标准互认、人才交流和技术合作", "收集和发布国际市场信息，提供境外投资政策、法律环境、市场动态以及风险预警等信息咨询", "协助会员应对跨境投资贸易纠纷、知识产权保护等事宜，提供跨境商事纠纷调解、法律咨询、仲裁协助等服务", "组织跨国经营管理、国际商事规则等培训服务，提升会员国际化经营能力", "代表行业参与国际标准规则制定、多边行业对话，依法开展对外交流合作"]⟩
theorem rule_3795c534d58a_28 (i : Nat) (e : Evidence) :
    review check_3795c534d58a_28 i e = positive check_3795c534d58a_28.mode ↔
    e.scope check_3795c534d58a_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3795c534d58a_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3795c534d58a_28 i e
example : tests check_3795c534d58a_28 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第八条（节选）　从事下列活动应当使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编播广播、电视节目、传输信息；（三）制作、发布广告和网页；（四）制定标准、规程等技术文件；（五）出版发行出版物；（六）印制票据、票证、账册；（七）出具计量、检测数据；（八）生产、销售商品，标注商品标识，编制产品使用说明书；（九）国家和本市规定应当使用国家法定计量单位的其他计量活动。
按项核对办理要求
-/
def check_65e3201e740e_8 : Rule :=
  ⟨"从事下列活动应当使用国家法定计量单位：", .duty, ["制发公文、公报、统计报表", "编播广播、电视节目、传输信息", "制作、发布广告和网页", "制定标准、规程等技术文件", "出版发行出版物", "印制票据、票证、账册", "出具计量、检测数据", "生产、销售商品，标注商品标识，编制产品使用说明书", "国家和本市规定应当使用国家法定计量单位的其他计量活动"]⟩
theorem rule_65e3201e740e_8 (i : Nat) (e : Evidence) :
    review check_65e3201e740e_8 i e = positive check_65e3201e740e_8.mode ↔
    e.scope check_65e3201e740e_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65e3201e740e_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65e3201e740e_8 i e
example : tests check_65e3201e740e_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第三十二条（节选）　城市快速路禁止拖拉机、非机动车、行人通行，并禁止下列机动车行驶：（一）摩托车；（二）轮式专用机械车；（三）铰接式客车；（四）全挂拖斗车；（五）拖挂施工机具的车辆；（六）专项作业车；（七）带挂车的汽车；（八）悬挂教练汽车号牌和试验用临时行驶车号牌的机动车；（九）设计最高时速低于六十公里的机动车。
按项核对明列禁止
-/
def check_6554fedcb342_32 : Rule :=
  ⟨"城市快速路禁止拖拉机、非机动车、行人通行，并禁止下列机动车行驶：", .ban, ["摩托车", "轮式专用机械车", "铰接式客车", "全挂拖斗车", "拖挂施工机具的车辆", "专项作业车", "带挂车的汽车", "悬挂教练汽车号牌和试验用临时行驶车号牌的机动车", "设计最高时速低于六十公里的机动车"]⟩
theorem rule_6554fedcb342_32 (i : Nat) (e : Evidence) :
    review check_6554fedcb342_32 i e = positive check_6554fedcb342_32.mode ↔
    e.scope check_6554fedcb342_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6554fedcb342_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6554fedcb342_32 i e
example : tests check_6554fedcb342_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第十四条（节选）　工资集体协商可以参考下列因素：（一）企业劳动生产率和经济效益；（二）企业上年度职工工资总额和平均工资水平；（三）企业及行业的人工成本水平；（四）全市及行业的职工平均工资水平；（五）企业工资增长指导线和劳动力市场工资指导价位；（六）最低工资标准；（七）城镇居民消费价格指数；（八）与工资集体协商有关的其他因素。
按项核对可选方式
-/
def check_1a6e6038a7bd_14 : Rule :=
  ⟨"工资集体协商可以参考下列因素：", .option, ["企业劳动生产率和经济效益", "企业上年度职工工资总额和平均工资水平", "企业及行业的人工成本水平", "全市及行业的职工平均工资水平", "企业工资增长指导线和劳动力市场工资指导价位", "最低工资标准", "城镇居民消费价格指数", "与工资集体协商有关的其他因素"]⟩
theorem rule_1a6e6038a7bd_14 (i : Nat) (e : Evidence) :
    review check_1a6e6038a7bd_14 i e = positive check_1a6e6038a7bd_14.mode ↔
    e.scope check_1a6e6038a7bd_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a6e6038a7bd_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a6e6038a7bd_14 i e
example : tests check_1a6e6038a7bd_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第四十一条（节选）　市、区人大常委会和乡、镇人民代表大会对本级预算调整方案，重点审查下列内容：（一）调整的理由和依据；（二）调整的项目和数额；（三）收支平衡情况；（四）与预算调整有关重要事项的说明是否清楚。
按项核对审议与决定事项
-/
def check_9b22b1f1488f_41 : Rule :=
  ⟨"市、区人大常委会和乡、镇人民代表大会对本级预算调整方案，重点审查下列内容：", .agenda, ["调整的理由和依据", "调整的项目和数额", "收支平衡情况", "与预算调整有关重要事项的说明是否清楚"]⟩
theorem rule_9b22b1f1488f_41 (i : Nat) (e : Evidence) :
    review check_9b22b1f1488f_41 i e = positive check_9b22b1f1488f_41.mode ↔
    e.scope check_9b22b1f1488f_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b22b1f1488f_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b22b1f1488f_41 i e
example : tests check_9b22b1f1488f_41 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第四十七条（节选）　市、区人大常委会和乡、镇人民代表大会对本级决算草案，重点审查下列内容：（一）预算收入情况；（二）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（三）结转资金的使用情况；（四）资金结余情况；（五）本级预算调整及执行情况；（六）财政转移支付安排执行情况；（七）经批准举借债务的规模、结构、使用、偿还等情况；（八）本级预算周转金规模和使用情况；（九）本级预备费使用情况；（十）超收收入安排情况，预算稳定调节基金的规模和使用情况；（十一）本级人民代表大会批准的预算决议落实情况；（十二）其他与决算有关的重要情况。
按项核对审议与决定事项
-/
def check_9b22b1f1488f_47 : Rule :=
  ⟨"市、区人大常委会和乡、镇人民代表大会对本级决算草案，重点审查下列内容：", .agenda, ["预算收入情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "结转资金的使用情况", "资金结余情况", "本级预算调整及执行情况", "财政转移支付安排执行情况", "经批准举借债务的规模、结构、使用、偿还等情况", "本级预算周转金规模和使用情况", "本级预备费使用情况", "超收收入安排情况，预算稳定调节基金的规模和使用情况", "本级人民代表大会批准的预算决议落实情况", "其他与决算有关的重要情况"]⟩
theorem rule_9b22b1f1488f_47 (i : Nat) (e : Evidence) :
    review check_9b22b1f1488f_47 i e = positive check_9b22b1f1488f_47.mode ↔
    e.scope check_9b22b1f1488f_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b22b1f1488f_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b22b1f1488f_47 i e
example : tests check_9b22b1f1488f_47 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十六条（节选）　自贸试验区按照国家部署采取下列措施，提升跨境金融服务水平，适应高水平贸易投资自由化便利化需要，强化金融对企业全球化经营与投资的支持能力：（一）支持银行业金融机构在符合监管规定的前提下，为诚信合规企业提供跨境资金收付便利化服务，稳步推动自贸试验区与境外之间资金的依法合规、自由便利流动；（二）探索资本项目可兑换的实施路径，完善外债管理，简化外债登记手续，支持符合监管要求的自贸试验区内非金融企业依据全口径跨境融资宏观审慎管理政策借用外债；（三）支持银行业金融机构依法合规发放非居民并购贷款，审慎放宽贷款比例、还款期限等限制；（四）扩大跨国公司本外币一体化资金池业务试点范围，优化自贸试验区全功能型资金池的跨境资金调拨管理，鼓励企业集团在自贸试验区设立跨境资金池，提升财资中心能级；（五）开展合格境外有限合伙人试点，推进试点机构依法开展对境内非上市企业股权、上市公司非公开发行股份和夹层基金、特殊资产、私募股权投资基金、创业投资基金等的投资活动。
按项核对政策支持
-/
def check_61edc11408c6_26 : Rule :=
  ⟨"自贸试验区按照国家部署采取下列措施，提升跨境金融服务水平，适应高水平贸易投资自由化便利化需要，强化金融对企业全球化经营与投资的支持能力：", .support, ["支持银行业金融机构在符合监管规定的前提下，为诚信合规企业提供跨境资金收付便利化服务，稳步推动自贸试验区与境外之间资金的依法合规、自由便利流动", "探索资本项目可兑换的实施路径，完善外债管理，简化外债登记手续，支持符合监管要求的自贸试验区内非金融企业依据全口径跨境融资宏观审慎管理政策借用外债", "支持银行业金融机构依法合规发放非居民并购贷款，审慎放宽贷款比例、还款期限等限制", "扩大跨国公司本外币一体化资金池业务试点范围，优化自贸试验区全功能型资金池的跨境资金调拨管理，鼓励企业集团在自贸试验区设立跨境资金池，提升财资中心能级", "开展合格境外有限合伙人试点，推进试点机构依法开展对境内非上市企业股权、上市公司非公开发行股份和夹层基金、特殊资产、私募股权投资基金、创业投资基金等的投资活动"]⟩
theorem rule_61edc11408c6_26 (i : Nat) (e : Evidence) :
    review check_61edc11408c6_26 i e = positive check_61edc11408c6_26.mode ↔
    e.scope check_61edc11408c6_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61edc11408c6_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_61edc11408c6_26 i e
example : tests check_61edc11408c6_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
