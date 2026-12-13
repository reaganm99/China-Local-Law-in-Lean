import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第四条（节选）　下列重大事项，应当提请常务委员会审议并且作出相应的决定、决议：（一）贯彻执行宪法、法律、法规和上级人大及其常务委员会以及市人民代表大会的决定、决议的重大措施；（二）根据全市总体工作安排，需要常务委员会作出相应决定、决议的事项；（三）加强社会主义民主与法治建设，推进依法治市的重要决策；（四）生态文明建设方面的重大措施；（五）教育、科技、文化、卫生、计生、民政、民族等方面的重大措施；（六）市树、市花、市徽、城市吉祥物等城市形象重要标志的确立、变更；（七）同国外城市和地区缔结友好关系；（八）市人民代表大会交由常务委员会审议并且作出决定、决议的事项；（九）法律法规规定或者常务委员会认为需要作出决定、决议的其他事项。
按项核对办理要求
-/
def check_632d27a5ca05_4 : Rule :=
  ⟨"下列重大事项，应当提请常务委员会审议并且作出相应的决定、决议：", .duty, ["贯彻执行宪法、法律、法规和上级人大及其常务委员会以及市人民代表大会的决定、决议的重大措施", "根据全市总体工作安排，需要常务委员会作出相应决定、决议的事项", "加强社会主义民主与法治建设，推进依法治市的重要决策", "生态文明建设方面的重大措施", "教育、科技、文化、卫生、计生、民政、民族等方面的重大措施", "市树、市花、市徽、城市吉祥物等城市形象重要标志的确立、变更", "同国外城市和地区缔结友好关系", "市人民代表大会交由常务委员会审议并且作出决定、决议的事项", "法律法规规定或者常务委员会认为需要作出决定、决议的其他事项"]⟩
theorem rule_632d27a5ca05_4 (i : Nat) (e : Evidence) :
    review check_632d27a5ca05_4 i e = positive check_632d27a5ca05_4.mode ↔
    e.scope check_632d27a5ca05_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_632d27a5ca05_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_632d27a5ca05_4 i e
example : tests check_632d27a5ca05_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第八条（节选）　常务委员会可以通过下列途径拓宽重大事项的来源：（一）贯彻执行法律法规过程中发现的需要通过行使重大事项决定权形式解决的重大问题；（二）在制定地方性法规、听取专项工作报告、进行执法检查、专题调研、专题询问、专项视察、质询、特定问题调查等工作中发现的重大问题；（三）常务委员会组成人员提出的比较集中的问题；（四）本级人大代表提出建议、批评和意见比较集中的问题；（五）来信来访反映的重大问题；（六）社会普遍关注的其他重大问题。
按项核对可选方式
-/
def check_632d27a5ca05_8 : Rule :=
  ⟨"常务委员会可以通过下列途径拓宽重大事项的来源：", .option, ["贯彻执行法律法规过程中发现的需要通过行使重大事项决定权形式解决的重大问题", "在制定地方性法规、听取专项工作报告、进行执法检查、专题调研、专题询问、专项视察、质询、特定问题调查等工作中发现的重大问题", "常务委员会组成人员提出的比较集中的问题", "本级人大代表提出建议、批评和意见比较集中的问题", "来信来访反映的重大问题", "社会普遍关注的其他重大问题"]⟩
theorem rule_632d27a5ca05_8 (i : Nat) (e : Evidence) :
    review check_632d27a5ca05_8 i e = positive check_632d27a5ca05_8.mode ↔
    e.scope check_632d27a5ca05_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_632d27a5ca05_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_632d27a5ca05_8 i e
example : tests check_632d27a5ca05_8 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第十六条（节选）　价格主管部门应当按照下列规定，对纳入本市政府定价和政府指导价范围的机动车停放服务收费标准实行差别定价：（一）城市中心区域收费标准高于非中心区域收费标准；（二）道路停放服务收费标准高于路外停放服务收费标准；（三）高峰时段收费标准高于非高峰时段收费标准；（四）中大型车收费标准高于小型车收费标准；（五）超大型车收费标准高于中大型车收费标准。
按项核对办理要求
-/
def check_c803c10c221d_16 : Rule :=
  ⟨"价格主管部门应当按照下列规定，对纳入本市政府定价和政府指导价范围的机动车停放服务收费标准实行差别定价：", .duty, ["城市中心区域收费标准高于非中心区域收费标准", "道路停放服务收费标准高于路外停放服务收费标准", "高峰时段收费标准高于非高峰时段收费标准", "中大型车收费标准高于小型车收费标准", "超大型车收费标准高于中大型车收费标准"]⟩
theorem rule_c803c10c221d_16 (i : Nat) (e : Evidence) :
    review check_c803c10c221d_16 i e = positive check_c803c10c221d_16.mode ↔
    e.scope check_c803c10c221d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c803c10c221d_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c803c10c221d_16 i e
example : tests check_c803c10c221d_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第十四条（节选）　地下空间开发利用涉及国有土地的，除符合划拨条件可以按照划拨方式取得地下建设用地使用权外，应当依法通过招标、拍卖或者挂牌出让等有偿使用方式取得，有下列情形之一的可以采用协议方式取得：（一）地表建设用地使用权人申请开发其建设用地范围内的地下空间；（二）附着于市政、交通等设施的公益性项目且不具备独立开发条件的地下建设项目；（三）其他依法可以协议出让的情形。
按项核对择一事由
-/
def check_6af9e89ced0c_14 : Rule :=
  ⟨"地下空间开发利用涉及国有土地的，除符合划拨条件可以按照划拨方式取得地下建设用地使用权外，应当依法通过招标、拍卖或者挂牌出让等有偿使用方式取得，有下列情形之一的可以采用协议方式取得：", .trigger, ["地表建设用地使用权人申请开发其建设用地范围内的地下空间", "附着于市政、交通等设施的公益性项目且不具备独立开发条件的地下建设项目", "其他依法可以协议出让的情形"]⟩
theorem rule_6af9e89ced0c_14 (i : Nat) (e : Evidence) :
    review check_6af9e89ced0c_14 i e = positive check_6af9e89ced0c_14.mode ↔
    e.scope check_6af9e89ced0c_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6af9e89ced0c_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6af9e89ced0c_14 i e
example : tests check_6af9e89ced0c_14 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第四条（节选）　在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面以及法律规定的其他事项范围内，市人民代表大会及其常务委员会可以从以下方面制定地方性法规：（一）为执行上位法的规定，需要本市作出具体规定的；（二）属于本市地方性事务，需要制定地方性法规的；（三）根据本市实际需要，先行制定地方性法规的。
按项核对可选方式
-/
def check_01f462d4213f_4 : Rule :=
  ⟨"在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面以及法律规定的其他事项范围内，市人民代表大会及其常务委员会可以从以下方面制定地方性法规：", .option, ["为执行上位法的规定，需要本市作出具体规定的", "属于本市地方性事务，需要制定地方性法规的", "根据本市实际需要，先行制定地方性法规的"]⟩
theorem rule_01f462d4213f_4 (i : Nat) (e : Evidence) :
    review check_01f462d4213f_4 i e = positive check_01f462d4213f_4.mode ↔
    e.scope check_01f462d4213f_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01f462d4213f_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_01f462d4213f_4 i e
example : tests check_01f462d4213f_4 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十三条（节选）　城乡规划主管部门在编制控制性详细规划的过程中，对下列区域应当进行城市设计，报本级人民政府审批后，纳入控制性详细规划管理：（一）城市主要道路、河道两侧；（二）火车站、机场、城市广场周边以及客运交通枢纽等城市重要节点；（三）文物保护区、历史街区以及重点旅游区；（四）市、县（市）人民政府规定的其他重要区域。
按项核对办理要求
-/
def check_134f0ac6503e_13 : Rule :=
  ⟨"城乡规划主管部门在编制控制性详细规划的过程中，对下列区域应当进行城市设计，报本级人民政府审批后，纳入控制性详细规划管理：", .duty, ["城市主要道路、河道两侧", "火车站、机场、城市广场周边以及客运交通枢纽等城市重要节点", "文物保护区、历史街区以及重点旅游区", "市、县（市）人民政府规定的其他重要区域"]⟩
theorem rule_134f0ac6503e_13 (i : Nat) (e : Evidence) :
    review check_134f0ac6503e_13 i e = positive check_134f0ac6503e_13.mode ↔
    e.scope check_134f0ac6503e_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_134f0ac6503e_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_134f0ac6503e_13 i e
example : tests check_134f0ac6503e_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二十二条（节选）　依法应当核发选址意见书的建设项目，由建设单位持下列材料向城乡规划主管部门申请办理：（一）选址申请书；（二）证明该建设项目属于需要有关部门批准或者核准、以划拨方式取得国有土地使用权的相关文件；（三）有关部门同意申请单位作为项目建设主体的批准文件；（四）标绘有拟用地范围的规定比例尺地形图；（五）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_134f0ac6503e_22 : Rule :=
  ⟨"依法应当核发选址意见书的建设项目，由建设单位持下列材料向城乡规划主管部门申请办理：", .duty, ["选址申请书", "证明该建设项目属于需要有关部门批准或者核准、以划拨方式取得国有土地使用权的相关文件", "有关部门同意申请单位作为项目建设主体的批准文件", "标绘有拟用地范围的规定比例尺地形图", "法律、法规规定的其他材料"]⟩
theorem rule_134f0ac6503e_22 (i : Nat) (e : Evidence) :
    review check_134f0ac6503e_22 i e = positive check_134f0ac6503e_22.mode ↔
    e.scope check_134f0ac6503e_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_134f0ac6503e_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_134f0ac6503e_22 i e
example : tests check_134f0ac6503e_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第二十条（节选）　单位、家庭和个人应当按照下列规定分类投放生活垃圾：（一）可回收物，投放至可回收物收集容器、收集站（点），或者交由再生资源回收站（点）、回收经营者等回收；（二）有害垃圾，投放至有害垃圾收集容器，或者交由有害垃圾回收站（点）回收；（三）厨余垃圾，滤出水分后投放至厨余垃圾收集容器，或者直接投放到就地处理场所；（四）其他垃圾，投放至其他垃圾收集容器。
按项核对办理要求
-/
def check_2e9920133357_20 : Rule :=
  ⟨"单位、家庭和个人应当按照下列规定分类投放生活垃圾：", .duty, ["可回收物，投放至可回收物收集容器、收集站（点），或者交由再生资源回收站（点）、回收经营者等回收", "有害垃圾，投放至有害垃圾收集容器，或者交由有害垃圾回收站（点）回收", "厨余垃圾，滤出水分后投放至厨余垃圾收集容器，或者直接投放到就地处理场所", "其他垃圾，投放至其他垃圾收集容器"]⟩
theorem rule_2e9920133357_20 (i : Nat) (e : Evidence) :
    review check_2e9920133357_20 i e = positive check_2e9920133357_20.mode ↔
    e.scope check_2e9920133357_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e9920133357_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e9920133357_20 i e
example : tests check_2e9920133357_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第十三条（节选）　下列情形应当以规范汉字为基本用字：（一）公文、证件、公务印章；（二）标语、标牌、票据、报表；（三）试卷、讲义、板书、板报；（四）电子屏幕、互联网中文网页；（五）病历、处方；（六）面向社会公众的告示；（七）说明书、宣传材料。
按项核对办理要求
-/
def check_85adbc4b9672_13 : Rule :=
  ⟨"下列情形应当以规范汉字为基本用字：", .duty, ["公文、证件、公务印章", "标语、标牌、票据、报表", "试卷、讲义、板书、板报", "电子屏幕、互联网中文网页", "病历、处方", "面向社会公众的告示", "说明书、宣传材料"]⟩
theorem rule_85adbc4b9672_13 (i : Nat) (e : Evidence) :
    review check_85adbc4b9672_13 i e = positive check_85adbc4b9672_13.mode ↔
    e.scope check_85adbc4b9672_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85adbc4b9672_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85adbc4b9672_13 i e
example : tests check_85adbc4b9672_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第十二条（节选）　制定生态文明建设目标责任制，应当突出下列内容：（一）经济社会发展约束性指标；（二）水污染防治以及水环境质量改善、水源地保护；（三）大气污染防治以及空气质量改善；（四）土壤污染防治以及耕地、林地、绿地和湿地的保护、建设和利用；（五）噪声污染防治以及声环境质量改善；（六）固体废物污染防治、综合利用与处置；（七）水利、交通、市政等基础设施以及防灾减灾体系建设；（八）重大生态修复工程以及石漠化、水土流失综合治理；（九）可再生能源占一次能源比重、碳排放强度下降指标；（十）公众反映强烈的其他生态环境问题。
按项核对办理要求
-/
def check_870b444ca203_12 : Rule :=
  ⟨"制定生态文明建设目标责任制，应当突出下列内容：", .duty, ["经济社会发展约束性指标", "水污染防治以及水环境质量改善、水源地保护", "大气污染防治以及空气质量改善", "土壤污染防治以及耕地、林地、绿地和湿地的保护、建设和利用", "噪声污染防治以及声环境质量改善", "固体废物污染防治、综合利用与处置", "水利、交通、市政等基础设施以及防灾减灾体系建设", "重大生态修复工程以及石漠化、水土流失综合治理", "可再生能源占一次能源比重、碳排放强度下降指标", "公众反映强烈的其他生态环境问题"]⟩
theorem rule_870b444ca203_12 (i : Nat) (e : Evidence) :
    review check_870b444ca203_12 i e = positive check_870b444ca203_12.mode ↔
    e.scope check_870b444ca203_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_870b444ca203_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_870b444ca203_12 i e
example : tests check_870b444ca203_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三十三条（节选）　县级以上人民政府以及有关部门应当依法主动公开有关生态文明建设的政府信息，并且重点公开下列信息：（一）生态文明城市建设规划；（二）生态功能区的范围及其规范要求；（三）生态文明建设进展情况和绩效考核结果；（四）建设项目的环境影响评价、主要污染物总量控制、节能评估、生态风险评估文件审批结果和竣工环境保护验收结果；（五）财政资金保障的生态文明建设项目及其实施情况；（六）生态文明建设资金、生态补偿资金使用、管理情况；（七）环境资源保护、规划建设的监督检查情况；（八）社会反映强烈的生态文明违法行为的查处情况。
按项核对办理要求
-/
def check_870b444ca203_33 : Rule :=
  ⟨"县级以上人民政府以及有关部门应当依法主动公开有关生态文明建设的政府信息，并且重点公开下列信息：", .duty, ["生态文明城市建设规划", "生态功能区的范围及其规范要求", "生态文明建设进展情况和绩效考核结果", "建设项目的环境影响评价、主要污染物总量控制、节能评估、生态风险评估文件审批结果和竣工环境保护验收结果", "财政资金保障的生态文明建设项目及其实施情况", "生态文明建设资金、生态补偿资金使用、管理情况", "环境资源保护、规划建设的监督检查情况", "社会反映强烈的生态文明违法行为的查处情况"]⟩
theorem rule_870b444ca203_33 (i : Nat) (e : Evidence) :
    review check_870b444ca203_33 i e = positive check_870b444ca203_33.mode ↔
    e.scope check_870b444ca203_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_870b444ca203_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_870b444ca203_33 i e
example : tests check_870b444ca203_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第六条（节选）　首期维修资金，按照下列规定计算：（一）配备共用电梯的商品房、非租赁型保障性住房、统一建设用于安置的房屋，按照本市建筑安装工程每平方米成本控制价的8%计算；（二）相关配套建筑和未配备共用电梯的商品房、非租赁型保障性住房、统一建设用于安置的房屋，按照本市建筑安装工程每平方米成本控制价的5%计算。
按项核对办理规定
-/
def check_cc57744a5e67_6 : Rule :=
  ⟨"首期维修资金，按照下列规定计算：", .standard, ["配备共用电梯的商品房、非租赁型保障性住房、统一建设用于安置的房屋，按照本市建筑安装工程每平方米成本控制价的8%计算", "相关配套建筑和未配备共用电梯的商品房、非租赁型保障性住房、统一建设用于安置的房屋，按照本市建筑安装工程每平方米成本控制价的5%计算"]⟩
theorem rule_cc57744a5e67_6 (i : Nat) (e : Evidence) :
    review check_cc57744a5e67_6 i e = positive check_cc57744a5e67_6.mode ↔
    e.scope check_cc57744a5e67_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cc57744a5e67_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cc57744a5e67_6 i e
example : tests check_cc57744a5e67_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第七条（节选）　首期维修资金，按照下列规定一次性存入维修资金专户：（一）出售的商品房、非租赁型保障性住房，由购房人按照国家有关规定交存；（二）未出售的商品房、非租赁型保障性住房，由开发建设单位作为业主在办理不动产首次登记前按照实际测量的建筑面积交存；（三）统一建设用于安置的房屋，应当在房屋交付时交存，但因征收以产权调换的房屋，由被征收人在签订产权调换协议时交存；（四）相关配套建筑，由开发建设单位在办理房屋不动产首次登记前交存。
按项核对办理规定
-/
def check_cc57744a5e67_7 : Rule :=
  ⟨"首期维修资金，按照下列规定一次性存入维修资金专户：", .standard, ["出售的商品房、非租赁型保障性住房，由购房人按照国家有关规定交存", "未出售的商品房、非租赁型保障性住房，由开发建设单位作为业主在办理不动产首次登记前按照实际测量的建筑面积交存", "统一建设用于安置的房屋，应当在房屋交付时交存，但因征收以产权调换的房屋，由被征收人在签订产权调换协议时交存", "相关配套建筑，由开发建设单位在办理房屋不动产首次登记前交存"]⟩
theorem rule_cc57744a5e67_7 (i : Nat) (e : Evidence) :
    review check_cc57744a5e67_7 i e = positive check_cc57744a5e67_7.mode ↔
    e.scope check_cc57744a5e67_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cc57744a5e67_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cc57744a5e67_7 i e
example : tests check_cc57744a5e67_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第十二条（节选）　国家机关、事业单位变更，档案按照下列规定处理：（一）撤销、终止的，向同级综合档案馆移交；（二）合并的，可以向同级综合档案馆移交，或者经同级档案管理部门同意，由合并后的单位单列全宗保管；（三）分立的，可以移交同级综合档案馆，或者经同级档案管理部门同意，由分立后承担原单位主要职能的单位单列全宗保管。
按项核对办理规定
-/
def check_aeb66d2ed47f_12 : Rule :=
  ⟨"国家机关、事业单位变更，档案按照下列规定处理：", .standard, ["撤销、终止的，向同级综合档案馆移交", "合并的，可以向同级综合档案馆移交，或者经同级档案管理部门同意，由合并后的单位单列全宗保管", "分立的，可以移交同级综合档案馆，或者经同级档案管理部门同意，由分立后承担原单位主要职能的单位单列全宗保管"]⟩
theorem rule_aeb66d2ed47f_12 (i : Nat) (e : Evidence) :
    review check_aeb66d2ed47f_12 i e = positive check_aeb66d2ed47f_12.mode ↔
    e.scope check_aeb66d2ed47f_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aeb66d2ed47f_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aeb66d2ed47f_12 i e
example : tests check_aeb66d2ed47f_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十五条（节选）　因建设需要迁移坟墓的，由建设单位纳入征地补偿方案，承担迁移补偿费用，并且按照下列方式处理：（一）在本市主要媒体刊发迁坟启事并且在当地张贴迁坟公告，通知墓主在60日内选定迁移补偿方式，认领处理；（二）对超过公告期无人认领或者不办理迁坟手续的，由建设单位绘图、摄影摄像、编号入册后起葬，土葬遗体予以火化，骨灰交殡葬服务单位寄存，两年后仍无人认领或者不办理相关手续的，由县级以上人民政府民政部门公告后，按照节地生态安葬方式安葬。
按项核对办理规定
-/
def check_db227fe0cec8_15 : Rule :=
  ⟨"因建设需要迁移坟墓的，由建设单位纳入征地补偿方案，承担迁移补偿费用，并且按照下列方式处理：", .standard, ["在本市主要媒体刊发迁坟启事并且在当地张贴迁坟公告，通知墓主在60日内选定迁移补偿方式，认领处理", "对超过公告期无人认领或者不办理迁坟手续的，由建设单位绘图、摄影摄像、编号入册后起葬，土葬遗体予以火化，骨灰交殡葬服务单位寄存，两年后仍无人认领或者不办理相关手续的，由县级以上人民政府民政部门公告后，按照节地生态安葬方式安葬"]⟩
theorem rule_db227fe0cec8_15 (i : Nat) (e : Evidence) :
    review check_db227fe0cec8_15 i e = positive check_db227fe0cec8_15.mode ↔
    e.scope check_db227fe0cec8_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db227fe0cec8_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_db227fe0cec8_15 i e
example : tests check_db227fe0cec8_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十二条（节选）　水库管理范围由县级以上人民政府按照下列规定划定：（一）库容100万立方米以上水库的管理范围为坝端外延30至50米、下游坝基外延100至200米、溢洪道和其他泄水建筑物两侧10至20米、输配水渠道外延1至3米；（二）库容10万立方米以上，不足100万立方米水库的管理范围为坝端外延10至30米、下游坝基外延50至100米、输配水渠道外延1至3米；（三）库容10万立方米以下的水库，依据实际情况确定。
按项核对办理规定
-/
def check_b13b2f2ff1ec_12 : Rule :=
  ⟨"水库管理范围由县级以上人民政府按照下列规定划定：", .standard, ["库容100万立方米以上水库的管理范围为坝端外延30至50米、下游坝基外延100至200米、溢洪道和其他泄水建筑物两侧10至20米、输配水渠道外延1至3米", "库容10万立方米以上，不足100万立方米水库的管理范围为坝端外延10至30米、下游坝基外延50至100米、输配水渠道外延1至3米", "库容10万立方米以下的水库，依据实际情况确定"]⟩
theorem rule_b13b2f2ff1ec_12 (i : Nat) (e : Evidence) :
    review check_b13b2f2ff1ec_12 i e = positive check_b13b2f2ff1ec_12.mode ↔
    e.scope check_b13b2f2ff1ec_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b13b2f2ff1ec_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b13b2f2ff1ec_12 i e
example : tests check_b13b2f2ff1ec_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第八条（节选）　业主在首次业主大会会议上的投票权，在省尚未作出具体规定前，按照下列规定享有：（一）住宅房屋一个房屋所有权证有一票投票权；（二）非住宅房屋按所有权标明的建筑面积，100平方米以下的有一票投票权，每增加100平方米增加一票投票权；（三）未售商品房屋的投票权，住宅房屋按一套房屋享有一票投票权，非住宅房屋以权属登记部门标明的建筑面积，每100平方米有一票投票权。
按项核对办理规定
-/
def check_749d199b07f2_8 : Rule :=
  ⟨"业主在首次业主大会会议上的投票权，在省尚未作出具体规定前，按照下列规定享有：", .standard, ["住宅房屋一个房屋所有权证有一票投票权", "非住宅房屋按所有权标明的建筑面积，100平方米以下的有一票投票权，每增加100平方米增加一票投票权", "未售商品房屋的投票权，住宅房屋按一套房屋享有一票投票权，非住宅房屋以权属登记部门标明的建筑面积，每100平方米有一票投票权"]⟩
theorem rule_749d199b07f2_8 (i : Nat) (e : Evidence) :
    review check_749d199b07f2_8 i e = positive check_749d199b07f2_8.mode ↔
    e.scope check_749d199b07f2_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_749d199b07f2_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_749d199b07f2_8 i e
example : tests check_749d199b07f2_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第十九条（节选）　社区议事协商组织按照以下方式开展工作：（一）召开意见收集会，走访社区居民，收集区域内社区居民、驻社区单位和社会组织的意见建议；（二）召开议题讨论会，对社区居民关注和需要办理的事项进行讨论协商，提出需要提交社区服务管理机构具体办理的事项；（三）召开议事决策会，对提出办理事项进行研究决策并且交付实施；（四）定期召开社区议事协商组织扩大会议，对社区服务管理机构、社区议事协商组织负责人进行述职评议。
按项核对办理规定
-/
def check_9eca3a134421_19 : Rule :=
  ⟨"社区议事协商组织按照以下方式开展工作：", .standard, ["召开意见收集会，走访社区居民，收集区域内社区居民、驻社区单位和社会组织的意见建议", "召开议题讨论会，对社区居民关注和需要办理的事项进行讨论协商，提出需要提交社区服务管理机构具体办理的事项", "召开议事决策会，对提出办理事项进行研究决策并且交付实施", "定期召开社区议事协商组织扩大会议，对社区服务管理机构、社区议事协商组织负责人进行述职评议"]⟩
theorem rule_9eca3a134421_19 (i : Nat) (e : Evidence) :
    review check_9eca3a134421_19 i e = positive check_9eca3a134421_19.mode ↔
    e.scope check_9eca3a134421_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9eca3a134421_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9eca3a134421_19 i e
example : tests check_9eca3a134421_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当采取措施促进下列算力产业和相关配套产业协同发展，建立完善算力产业链：（一）服务器、数据库、操作系统、电子元器件等算力基础软硬件产业；（二）互联网数据中心服务、人工智能计算、高性能计算、边缘计算等算网建设与平台产业；（三）云服务、数据利用、算力安全等算网服务与应用产业。
按项核对办理要求
-/
def check_3df7a14eb5b1_12 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当采取措施促进下列算力产业和相关配套产业协同发展，建立完善算力产业链：", .duty, ["服务器、数据库、操作系统、电子元器件等算力基础软硬件产业", "互联网数据中心服务、人工智能计算、高性能计算、边缘计算等算网建设与平台产业", "云服务、数据利用、算力安全等算网服务与应用产业"]⟩
theorem rule_3df7a14eb5b1_12 (i : Nat) (e : Evidence) :
    review check_3df7a14eb5b1_12 i e = positive check_3df7a14eb5b1_12.mode ↔
    e.scope check_3df7a14eb5b1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3df7a14eb5b1_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3df7a14eb5b1_12 i e
example : tests check_3df7a14eb5b1_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第二十二条（节选）　城镇绿化按照下列规定明确保护管理责任：（一）居住区内属于业主共有的绿地，实行物业管理的，由物业服务人依照物业服务合同的约定保护管理；（二）未实行物业管理的，由本条例第十一条第一款对应的责任人保护管理；（三）不能确定保护管理责任人的，由所在地园林绿化主管部门或者县级人民政府确定的主管部门保护管理。
按项核对办理规定
-/
def check_43158a6b936e_22 : Rule :=
  ⟨"城镇绿化按照下列规定明确保护管理责任：", .standard, ["居住区内属于业主共有的绿地，实行物业管理的，由物业服务人依照物业服务合同的约定保护管理", "未实行物业管理的，由本条例第十一条第一款对应的责任人保护管理", "不能确定保护管理责任人的，由所在地园林绿化主管部门或者县级人民政府确定的主管部门保护管理"]⟩
theorem rule_43158a6b936e_22 (i : Nat) (e : Evidence) :
    review check_43158a6b936e_22 i e = positive check_43158a6b936e_22.mode ↔
    e.scope check_43158a6b936e_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43158a6b936e_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43158a6b936e_22 i e
example : tests check_43158a6b936e_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二十三条（节选）　下列资金应当用于综保区的建设发展：（一）各级财政给予综保区的转移支付和专项补助资金；（二）综保区规划范围内土地出让收益市、区留存部分；（三）综保区规划范围内财税收入市、区留存部分；（四）综保区内利用政府投资建设的市政设施经营收益。
按项核对办理要求
-/
def check_61a23c41406f_23 : Rule :=
  ⟨"下列资金应当用于综保区的建设发展：", .duty, ["各级财政给予综保区的转移支付和专项补助资金", "综保区规划范围内土地出让收益市、区留存部分", "综保区规划范围内财税收入市、区留存部分", "综保区内利用政府投资建设的市政设施经营收益"]⟩
theorem rule_61a23c41406f_23 (i : Nat) (e : Evidence) :
    review check_61a23c41406f_23 i e = positive check_61a23c41406f_23.mode ↔
    e.scope check_61a23c41406f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61a23c41406f_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_61a23c41406f_23 i e
example : tests check_61a23c41406f_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
