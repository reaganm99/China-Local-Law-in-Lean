import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第十一条（节选）　公共停车场的建设用地按照下列规定的方式供应：（一）在工业、商业、旅游、娱乐等经营性用地内建设公共停车场的，应当与经营性用地一并通过招标、拍卖或者挂牌出让方式供地；（二）对新建独立占地、经营性的公共停车场用地，同一宗用地公告后只有一个意向用地者的，可以通过协议方式供地；（三）利用道路、广场、绿地等公共设施的地下空间资源建设停车场，以出让等有偿方式供地的，可以按照地表出让建设用地使用权价格的一定比例确定出让底价；（四）法律、法规规定的其他供地方式。
按项核对办理规定
-/
def check_22daafd5699d_11 : Rule :=
  ⟨"公共停车场的建设用地按照下列规定的方式供应：", .standard, ["在工业、商业、旅游、娱乐等经营性用地内建设公共停车场的，应当与经营性用地一并通过招标、拍卖或者挂牌出让方式供地", "对新建独立占地、经营性的公共停车场用地，同一宗用地公告后只有一个意向用地者的，可以通过协议方式供地", "利用道路、广场、绿地等公共设施的地下空间资源建设停车场，以出让等有偿方式供地的，可以按照地表出让建设用地使用权价格的一定比例确定出让底价", "法律、法规规定的其他供地方式"]⟩
theorem rule_22daafd5699d_11 (i : Nat) (e : Evidence) :
    review check_22daafd5699d_11 i e = positive check_22daafd5699d_11.mode ↔
    e.scope check_22daafd5699d_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_22daafd5699d_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_22daafd5699d_11 i e
example : tests check_22daafd5699d_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第十八条（节选）　任何人不得携犬进入下列区域：（一）禁止养犬区；（二）会展场所、图书馆、博物馆、美术馆、影剧院等公共场所；（三）商场、宾馆、酒楼；（四）候车（机、船）室，小型出租汽车以外的公共交通工具；（五）公园、城市广场、公共绿地、风景名胜区中明确禁止携带犬只进入的区域；（六）其他设有犬只禁入标志的场所。
按项核对明列禁止
-/
def check_858182c09009_18 : Rule :=
  ⟨"任何人不得携犬进入下列区域：", .ban, ["禁止养犬区", "会展场所、图书馆、博物馆、美术馆、影剧院等公共场所", "商场、宾馆、酒楼", "候车（机、船）室，小型出租汽车以外的公共交通工具", "公园、城市广场、公共绿地、风景名胜区中明确禁止携带犬只进入的区域", "其他设有犬只禁入标志的场所"]⟩
theorem rule_858182c09009_18 (i : Nat) (e : Evidence) :
    review check_858182c09009_18 i e = positive check_858182c09009_18.mode ↔
    e.scope check_858182c09009_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_858182c09009_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_858182c09009_18 i e
example : tests check_858182c09009_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第二十二条（节选）　城镇排水主管部门应当会同有关部门按照下列规定确定城镇排水与污水处理设施的保护范围，并向社会公布：（一）直径六百毫米（含六百毫米）以上的排水与污水管道，自管道两侧各五米以内的区域；（二）直径六百毫米以下的排水与污水管道，自管道两侧各一米以内的区域；（三）窨井、泵站、污水处理设施、污泥处理处置设施和雨水利用设施规划红线内的区域。
按项核对办理要求
-/
def check_67da9d6cf326_22 : Rule :=
  ⟨"城镇排水主管部门应当会同有关部门按照下列规定确定城镇排水与污水处理设施的保护范围，并向社会公布：", .duty, ["直径六百毫米（含六百毫米）以上的排水与污水管道，自管道两侧各五米以内的区域", "直径六百毫米以下的排水与污水管道，自管道两侧各一米以内的区域", "窨井、泵站、污水处理设施、污泥处理处置设施和雨水利用设施规划红线内的区域"]⟩
theorem rule_67da9d6cf326_22 (i : Nat) (e : Evidence) :
    review check_67da9d6cf326_22 i e = positive check_67da9d6cf326_22.mode ↔
    e.scope check_67da9d6cf326_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67da9d6cf326_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67da9d6cf326_22 i e
example : tests check_67da9d6cf326_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第三十七条（节选）　禁止在下列区域新（改、扩）建坟墓：（一）大明山国家级自然保护区；（二）龙山自治区级自然保护区大明山片区核心区及其他国有林地；（三）自然保护小区、旅游景区（点）；（四）市人民政府禁止的其他区域。
按项核对明列禁止
-/
def check_594d0714b7a3_37 : Rule :=
  ⟨"禁止在下列区域新（改、扩）建坟墓：", .ban, ["大明山国家级自然保护区", "龙山自治区级自然保护区大明山片区核心区及其他国有林地", "自然保护小区、旅游景区（点）", "市人民政府禁止的其他区域"]⟩
theorem rule_594d0714b7a3_37 (i : Nat) (e : Evidence) :
    review check_594d0714b7a3_37 i e = positive check_594d0714b7a3_37.mode ↔
    e.scope check_594d0714b7a3_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_594d0714b7a3_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_594d0714b7a3_37 i e
example : tests check_594d0714b7a3_37 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第十二条（节选）　建设控制地带应当按照下列规定进行保护：（一）新建、改建、扩建的建筑应当在建筑高度、体量、色彩、空间、格局等方面与核心保护区相协调；（二）建筑高度应当符合古镇保护规划确定的要求。
按项核对办理要求
-/
def check_7983f969d207_12 : Rule :=
  ⟨"建设控制地带应当按照下列规定进行保护：", .duty, ["新建、改建、扩建的建筑应当在建筑高度、体量、色彩、空间、格局等方面与核心保护区相协调", "建筑高度应当符合古镇保护规划确定的要求"]⟩
theorem rule_7983f969d207_12 (i : Nat) (e : Evidence) :
    review check_7983f969d207_12 i e = positive check_7983f969d207_12.mode ↔
    e.scope check_7983f969d207_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7983f969d207_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7983f969d207_12 i e
example : tests check_7983f969d207_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第十三条（节选）　环境协调区应当按照下列规定进行保护：（一）控制建设规模、建筑高度、体量、风格和造型，建筑风貌与核心保护区和自然景观相协调；（二）保护古镇与田园之间的视线通廊，不得破坏田园生态环境。
按项核对办理要求
-/
def check_7983f969d207_13 : Rule :=
  ⟨"环境协调区应当按照下列规定进行保护：", .duty, ["控制建设规模、建筑高度、体量、风格和造型，建筑风貌与核心保护区和自然景观相协调", "保护古镇与田园之间的视线通廊，不得破坏田园生态环境"]⟩
theorem rule_7983f969d207_13 (i : Nat) (e : Evidence) :
    review check_7983f969d207_13 i e = positive check_7983f969d207_13.mode ↔
    e.scope check_7983f969d207_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7983f969d207_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7983f969d207_13 i e
example : tests check_7983f969d207_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二十九条（节选）　鼓励在古镇保护范围内依法开展下列活动：（一）开办博物馆、展览馆、纪念馆等；（二）设立传统手工作坊，制作民间工艺品、传统特色食品等；（三）经营民宿、客栈等；（四）开展民间工艺品展示、交易等；（五）举办传统体育、游艺活动和民俗、民间艺术表演；（六）举办传统节庆活动；（七）其他有利于古镇保护和传统文化传承发展的相关活动。
按项核对政策支持
-/
def check_7983f969d207_29 : Rule :=
  ⟨"鼓励在古镇保护范围内依法开展下列活动：", .support, ["开办博物馆、展览馆、纪念馆等", "设立传统手工作坊，制作民间工艺品、传统特色食品等", "经营民宿、客栈等", "开展民间工艺品展示、交易等", "举办传统体育、游艺活动和民俗、民间艺术表演", "举办传统节庆活动", "其他有利于古镇保护和传统文化传承发展的相关活动"]⟩
theorem rule_7983f969d207_29 (i : Nat) (e : Evidence) :
    review check_7983f969d207_29 i e = positive check_7983f969d207_29.mode ↔
    e.scope check_7983f969d207_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7983f969d207_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7983f969d207_29 i e
example : tests check_7983f969d207_29 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第九条（节选）　水库管理机构、专职管理人员按照下列规定组建或者配备：（一）国有水库，由水库所在地市、县（区）人民政府或者有关部门负责组建或者配备；（二）农民集体所有的水库，由其所有人负责组建或者配备；（三）社会投资和多方主体投资兴建的水库，由其所有人负责组建或者配备。
按项核对办理规定
-/
def check_1577178cee66_9 : Rule :=
  ⟨"水库管理机构、专职管理人员按照下列规定组建或者配备：", .standard, ["国有水库，由水库所在地市、县（区）人民政府或者有关部门负责组建或者配备", "农民集体所有的水库，由其所有人负责组建或者配备", "社会投资和多方主体投资兴建的水库，由其所有人负责组建或者配备"]⟩
theorem rule_1577178cee66_9 (i : Nat) (e : Evidence) :
    review check_1577178cee66_9 i e = positive check_1577178cee66_9.mode ↔
    e.scope check_1577178cee66_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1577178cee66_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1577178cee66_9 i e
example : tests check_1577178cee66_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第十六条（节选）　违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施的影响：（一）取得建设工程规划许可证或者乡村建设规划许可证，但未按照许可证的要求进行建设，在限期内采取改正措施能够符合规划许可证的要求的。（二）未取得建设工程规划许可证或者乡村建设规划许可证即开工建设，但建设工程设计方案已经城乡规划行政主管部门依法审定，建设内容符合或者采取改正措施后符合经审定的建设工程设计方案要求的。（三）未取得建设工程规划许可证或者乡村建设规划许可证，且建设工程设计方案未经城乡规划行政主管部门依法审定，但建设内容符合用地规划、控制性详细规划、修建性详细规划要求且不影响公共利益和他人合法权益的。
按项核对择一事由
-/
def check_c3eb31063bae_16 : Rule :=
  ⟨"违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施的影响：", .trigger, ["取得建设工程规划许可证或者乡村建设规划许可证，但未按照许可证的要求进行建设，在限期内采取改正措施能够符合规划许可证的要求的", "未取得建设工程规划许可证或者乡村建设规划许可证即开工建设，但建设工程设计方案已经城乡规划行政主管部门依法审定，建设内容符合或者采取改正措施后符合经审定的建设工程设计方案要求的", "未取得建设工程规划许可证或者乡村建设规划许可证，且建设工程设计方案未经城乡规划行政主管部门依法审定，但建设内容符合用地规划、控制性详细规划、修建性详细规划要求且不影响公共利益和他人合法权益的"]⟩
theorem rule_c3eb31063bae_16 (i : Nat) (e : Evidence) :
    review check_c3eb31063bae_16 i e = positive check_c3eb31063bae_16.mode ↔
    e.scope check_c3eb31063bae_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3eb31063bae_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c3eb31063bae_16 i e
example : tests check_c3eb31063bae_16 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
