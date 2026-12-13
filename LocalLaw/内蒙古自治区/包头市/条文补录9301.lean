import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第九条（节选）　市人民代表大会预备会议审议决定以下事项：（一）通过市人民代表大会会议议程；（二）选举市人民代表大会主席团和秘书长；（三）决定市人民代表大会议案审查委员会组成人员；（四）决定市人民代表大会会议其他准备事项。
按项核对审议与决定事项
-/
def check_d46332588422_9 : Rule :=
  ⟨"市人民代表大会预备会议审议决定以下事项：", .agenda, ["通过市人民代表大会会议议程", "选举市人民代表大会主席团和秘书长", "决定市人民代表大会议案审查委员会组成人员", "决定市人民代表大会会议其他准备事项"]⟩
theorem rule_d46332588422_9 (i : Nat) (e : Evidence) :
    review check_d46332588422_9 i e = positive check_d46332588422_9.mode ↔
    e.scope check_d46332588422_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d46332588422_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d46332588422_9 i e
example : tests check_d46332588422_9 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第二十二条（节选）　下列地名标志应当在规定的位置设置：（一）路名标志，在城市道路的起止点及交叉处设置，相邻交叉处距离较长的，在中间增设路名标志；（二）沿街门牌应当设置在门右侧墙上、距地面二米处；（三）楼牌应当设置在楼山墙两侧、距地面四米处。
按项核对办理要求
-/
def check_be39493878b4_22 : Rule :=
  ⟨"下列地名标志应当在规定的位置设置：", .duty, ["路名标志，在城市道路的起止点及交叉处设置，相邻交叉处距离较长的，在中间增设路名标志", "沿街门牌应当设置在门右侧墙上、距地面二米处", "楼牌应当设置在楼山墙两侧、距地面四米处"]⟩
theorem rule_be39493878b4_22 (i : Nat) (e : Evidence) :
    review check_be39493878b4_22 i e = positive check_be39493878b4_22.mode ↔
    e.scope check_be39493878b4_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_be39493878b4_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_be39493878b4_22 i e
example : tests check_be39493878b4_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二十二条（节选）　编制控制性详细规划涉及下列区域的，应当进行城市设计：（一）各类城市公共中心、主要道路；（二）火车站、机场、绿地、广场周边及客运交通枢纽；（三）风景名胜区、文物保护区、历史街区；（四）城乡规划主管部门规定的其它重要区域。
按项核对办理要求
-/
def check_4bcc27febdad_22 : Rule :=
  ⟨"编制控制性详细规划涉及下列区域的，应当进行城市设计：", .duty, ["各类城市公共中心、主要道路", "火车站、机场、绿地、广场周边及客运交通枢纽", "风景名胜区、文物保护区、历史街区", "城乡规划主管部门规定的其它重要区域"]⟩
theorem rule_4bcc27febdad_22 (i : Nat) (e : Evidence) :
    review check_4bcc27febdad_22 i e = positive check_4bcc27febdad_22.mode ↔
    e.scope check_4bcc27febdad_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4bcc27febdad_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4bcc27febdad_22 i e
example : tests check_4bcc27febdad_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十九条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当按照下列规定向有关城乡规划主管部门申请核发选址意见书：（一）国家和自治区有关部门批准或者核准的建设项目，建设项目所在地的市、旗县区城乡规划主管部门，提出初审意见，并逐级上报，由自治区人民政府城乡规划主管部门核发选址意见书；（二）市、旗县区人民政府有关部门批准或者核准的建设项目，由同级人民政府城乡规划主管部门核发选址意见书。
按项核对办理要求
-/
def check_4bcc27febdad_39 : Rule :=
  ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当按照下列规定向有关城乡规划主管部门申请核发选址意见书：", .duty, ["国家和自治区有关部门批准或者核准的建设项目，建设项目所在地的市、旗县区城乡规划主管部门，提出初审意见，并逐级上报，由自治区人民政府城乡规划主管部门核发选址意见书", "市、旗县区人民政府有关部门批准或者核准的建设项目，由同级人民政府城乡规划主管部门核发选址意见书"]⟩
theorem rule_4bcc27febdad_39 (i : Nat) (e : Evidence) :
    review check_4bcc27febdad_39 i e = positive check_4bcc27febdad_39.mode ↔
    e.scope check_4bcc27febdad_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4bcc27febdad_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4bcc27febdad_39 i e
example : tests check_4bcc27febdad_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十八条（节选）　在社会公共生活中，倡导下列行为：（一）着装整洁得体，言行文明有礼；（二）等候服务依次排队，有序礼让；（三）公共设施出入口先出后进、先下后上，不拥挤；（四）乘坐公共交通工具遵守乘车秩序，主动为老、弱、病、残、孕和怀抱婴幼儿的乘客让座；（五）保护乡村自然风貌，保持房前屋后卫生整洁，优化人居环境；（六）积极保护生态环境，自觉减少废气、废水、废渣等各类污染物排放，减少使用一次性消费用品。
按项核对政策支持
-/
def check_c2caa68dc84c_18 : Rule :=
  ⟨"在社会公共生活中，倡导下列行为：", .support, ["着装整洁得体，言行文明有礼", "等候服务依次排队，有序礼让", "公共设施出入口先出后进、先下后上，不拥挤", "乘坐公共交通工具遵守乘车秩序，主动为老、弱、病、残、孕和怀抱婴幼儿的乘客让座", "保护乡村自然风貌，保持房前屋后卫生整洁，优化人居环境", "积极保护生态环境，自觉减少废气、废水、废渣等各类污染物排放，减少使用一次性消费用品"]⟩
theorem rule_c2caa68dc84c_18 (i : Nat) (e : Evidence) :
    review check_c2caa68dc84c_18 i e = positive check_c2caa68dc84c_18.mode ↔
    e.scope check_c2caa68dc84c_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2caa68dc84c_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2caa68dc84c_18 i e
example : tests check_c2caa68dc84c_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第二十四条（节选）　政府和社会应当采取下列措施，丰富残疾人精神文化生活：(一)开办电视手语节目，开办残疾人专题广播栏目；(二)在公共图书馆设立盲人读物、盲人有声读物图书室；(三)组织和扶持残疾人开展群众性文化、体育、娱乐活动；(四)文化、体育、娱乐和其他活动场所，为残疾人提供方便和照顾。
按项核对办理要求
-/
def check_b020486b7c59_24 : Rule :=
  ⟨"政府和社会应当采取下列措施，丰富残疾人精神文化生活：", .duty, ["开办电视手语节目，开办残疾人专题广播栏目", "在公共图书馆设立盲人读物、盲人有声读物图书室", "组织和扶持残疾人开展群众性文化、体育、娱乐活动", "文化、体育、娱乐和其他活动场所，为残疾人提供方便和照顾"]⟩
theorem rule_b020486b7c59_24 (i : Nat) (e : Evidence) :
    review check_b020486b7c59_24 i e = positive check_b020486b7c59_24.mode ↔
    e.scope check_b020486b7c59_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b020486b7c59_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b020486b7c59_24 i e
example : tests check_b020486b7c59_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第十二条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办下列生产建设项目，生产建设单位应当编制水土保持方案，报市和旗县区水行政主管部门审批，并按照批准的水土保持方案，采取水土流失预防和治理措施：（一）矿产和石油天然气开采以及冶炼、电力、化工、建材、输油输气管道等能源、工业项目；（二）公路、铁路、机场、市政、水利水电枢纽等基础设施项目；（三）其他可能造成水土流失的生产建设项目。
按项核对办理要求
-/
def check_c36a0377ffda_12 : Rule :=
  ⟨"在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办下列生产建设项目，生产建设单位应当编制水土保持方案，报市和旗县区水行政主管部门审批，并按照批准的水土保持方案，采取水土流失预防和治理措施：", .duty, ["矿产和石油天然气开采以及冶炼、电力、化工、建材、输油输气管道等能源、工业项目", "公路、铁路、机场、市政、水利水电枢纽等基础设施项目", "其他可能造成水土流失的生产建设项目"]⟩
theorem rule_c36a0377ffda_12 (i : Nat) (e : Evidence) :
    review check_c36a0377ffda_12 i e = positive check_c36a0377ffda_12.mode ↔
    e.scope check_c36a0377ffda_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c36a0377ffda_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c36a0377ffda_12 i e
example : tests check_c36a0377ffda_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第十三条（节选）　依法应当编制水土保持方案的生产建设项目，按照下列规定完成水土保持方案审批程序：（一）审批制项目应当在报送项目可行性研究报告前完成；（二）核准制项目应当在提交项目申请报告前完成；（三）备案制项目应当在办理备案手续后、项目开工前完成；（四）其他生产建设项目应当在项目开工前完成。
按项核对办理要求
-/
def check_c36a0377ffda_13 : Rule :=
  ⟨"依法应当编制水土保持方案的生产建设项目，按照下列规定完成水土保持方案审批程序：", .duty, ["审批制项目应当在报送项目可行性研究报告前完成", "核准制项目应当在提交项目申请报告前完成", "备案制项目应当在办理备案手续后、项目开工前完成", "其他生产建设项目应当在项目开工前完成"]⟩
theorem rule_c36a0377ffda_13 (i : Nat) (e : Evidence) :
    review check_c36a0377ffda_13 i e = positive check_c36a0377ffda_13.mode ↔
    e.scope check_c36a0377ffda_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c36a0377ffda_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c36a0377ffda_13 i e
example : tests check_c36a0377ffda_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第三十一条（节选）　市和旗县区人民政府水行政主管部门应当对辖区内下列事项，进行定期检查和不定期抽查：（一）水土保持方案落实情况；（二）水土保持设施与主体工程同时设计、同时施工、同时投产使用制度的执行情况；（三）水土保持补偿费的缴纳情况；（四）水土流失治理情况；（五）需要检查的其他事项。
按项核对办理要求
-/
def check_c36a0377ffda_31 : Rule :=
  ⟨"市和旗县区人民政府水行政主管部门应当对辖区内下列事项，进行定期检查和不定期抽查：", .duty, ["水土保持方案落实情况", "水土保持设施与主体工程同时设计、同时施工、同时投产使用制度的执行情况", "水土保持补偿费的缴纳情况", "水土流失治理情况", "需要检查的其他事项"]⟩
theorem rule_c36a0377ffda_31 (i : Nat) (e : Evidence) :
    review check_c36a0377ffda_31 i e = positive check_c36a0377ffda_31.mode ↔
    e.scope check_c36a0377ffda_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c36a0377ffda_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c36a0377ffda_31 i e
example : tests check_c36a0377ffda_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第十二条（节选）　物业管理区域的划分，应当按照有利于实施物业管理为原则，以建设用地规划许可证确定的用地范围为基础，综合考虑土地使用权属范围、建筑物规模、共用设施设备、自然界限、社区建设等因素，并符合下列要求：（一）新建住宅小区，包括分期建设的，按照小区整体规划设计范围划分为一个物业管理区域；（二）非住宅物业及单幢商住楼宇具有独立共用设施设备，能够封闭管理的，划分为一个物业管理区域；（三）地理上自然连接规模较小的住宅小区，经各自业主大会同意后，可以合并为一个物业管理区域；（四）根据城市详细规划确定整合为一个居住区或者组团的，划入一个物业管理区域。
按项核对办理要求
-/
def check_e2279b50fbf3_12 : Rule :=
  ⟨"物业管理区域的划分，应当按照有利于实施物业管理为原则，以建设用地规划许可证确定的用地范围为基础，综合考虑土地使用权属范围、建筑物规模、共用设施设备、自然界限、社区建设等因素，并符合下列要求：", .duty, ["新建住宅小区，包括分期建设的，按照小区整体规划设计范围划分为一个物业管理区域", "非住宅物业及单幢商住楼宇具有独立共用设施设备，能够封闭管理的，划分为一个物业管理区域", "地理上自然连接规模较小的住宅小区，经各自业主大会同意后，可以合并为一个物业管理区域", "根据城市详细规划确定整合为一个居住区或者组团的，划入一个物业管理区域"]⟩
theorem rule_e2279b50fbf3_12 (i : Nat) (e : Evidence) :
    review check_e2279b50fbf3_12 i e = positive check_e2279b50fbf3_12.mode ↔
    e.scope check_e2279b50fbf3_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2279b50fbf3_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2279b50fbf3_12 i e
example : tests check_e2279b50fbf3_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十六条（节选）　包头市人民政府和开发区管委会设立开发区高新技术产业发展资金和专项资金，主要用于支持下列活动：（一）开发区内高新技术企业的技术创新和科技成果转化，高新技术企业与科研机构、高等院校的合作；（二）开发区内高新技术企业与其他企业开展的技术经济合作，促进企业产品结构调整及应用新工艺、新技术改造传统产业等活动；（三）开发区内重点基础设施建设和人才培训；（四）奖励在稀土研究、开发、应用方面做出贡献的优秀人才。
按项核对政策支持
-/
def check_5fef78e1f209_26 : Rule :=
  ⟨"包头市人民政府和开发区管委会设立开发区高新技术产业发展资金和专项资金，主要用于支持下列活动：", .support, ["开发区内高新技术企业的技术创新和科技成果转化，高新技术企业与科研机构、高等院校的合作", "开发区内高新技术企业与其他企业开展的技术经济合作，促进企业产品结构调整及应用新工艺、新技术改造传统产业等活动", "开发区内重点基础设施建设和人才培训", "奖励在稀土研究、开发、应用方面做出贡献的优秀人才"]⟩
theorem rule_5fef78e1f209_26 (i : Nat) (e : Evidence) :
    review check_5fef78e1f209_26 i e = positive check_5fef78e1f209_26.mode ↔
    e.scope check_5fef78e1f209_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5fef78e1f209_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5fef78e1f209_26 i e
example : tests check_5fef78e1f209_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
