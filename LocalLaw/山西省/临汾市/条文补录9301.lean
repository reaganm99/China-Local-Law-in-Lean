import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第九条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）提出市人民代表大会常务委员会工作报告；（四）决定列席会议人员名单；（五）会议的其他准备事项。
按项核对列明工作
-/
def check_b6a7b4277352_9 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "提出市人民代表大会常务委员会工作报告", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_b6a7b4277352_9 (i : Nat) (e : Evidence) :
    review check_b6a7b4277352_9 i e = positive check_b6a7b4277352_9.mode ↔
    e.scope check_b6a7b4277352_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6a7b4277352_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6a7b4277352_9 i e
example : tests check_b6a7b4277352_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第二十六条（节选）　农村生活污水按照以下规定处理：（一）距离城镇污水处理设施较近的村庄，应当将污水排入其管网集中处理；（二）人口比较集中、经济条件较好的村庄，应当建设集中污水处理设施；（三）居住分散、地形条件复杂、人口较少或者不具备管网建设条件的村庄，鼓励采用以户或者联户为单位建设小型设施、建设人工湿地、氧化塘等分散式污水处理设施处理污水，或者拉运至就近污水处理厂处理。
按项核对办理规定
-/
def check_d2161f2e7789_26 : Rule :=
  ⟨"农村生活污水按照以下规定处理：", .standard, ["距离城镇污水处理设施较近的村庄，应当将污水排入其管网集中处理", "人口比较集中、经济条件较好的村庄，应当建设集中污水处理设施", "居住分散、地形条件复杂、人口较少或者不具备管网建设条件的村庄，鼓励采用以户或者联户为单位建设小型设施、建设人工湿地、氧化塘等分散式污水处理设施处理污水，或者拉运至就近污水处理厂处理"]⟩
theorem rule_d2161f2e7789_26 (i : Nat) (e : Evidence) :
    review check_d2161f2e7789_26 i e = positive check_d2161f2e7789_26.mode ↔
    e.scope check_d2161f2e7789_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2161f2e7789_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d2161f2e7789_26 i e
example : tests check_d2161f2e7789_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第四十七条（节选）　任何单位和个人不得从事影响村容村貌的下列行为：（一）违规搭建生产生活用房和畜禽水产养殖棚圈；（二）乱堆粪便、垃圾、柴草；（三）侵占、损毁公共绿地、广场、道路及其配套设施；（四）在农村道路、建筑物、构筑物、树木及其他设施上随意涂写、刻画，擅自喷涂、张贴广告、墙报等宣传品；（五）乱停乱放车辆；（六）其他影响村容村貌的行为。
按项核对明列禁止
-/
def check_d2161f2e7789_47 : Rule :=
  ⟨"任何单位和个人不得从事影响村容村貌的下列行为：", .ban, ["违规搭建生产生活用房和畜禽水产养殖棚圈", "乱堆粪便、垃圾、柴草", "侵占、损毁公共绿地、广场、道路及其配套设施", "在农村道路、建筑物、构筑物、树木及其他设施上随意涂写、刻画，擅自喷涂、张贴广告、墙报等宣传品", "乱停乱放车辆", "其他影响村容村貌的行为"]⟩
theorem rule_d2161f2e7789_47 (i : Nat) (e : Evidence) :
    review check_d2161f2e7789_47 i e = positive check_d2161f2e7789_47.mode ↔
    e.scope check_d2161f2e7789_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2161f2e7789_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d2161f2e7789_47 i e
example : tests check_d2161f2e7789_47 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第十二条（节选）　在地方立法权限内，下列事项应当由市人民代表大会制定地方性法规：（一）法律规定，由市人民代表大会制定法规的事项；（二）本市行政区域内城乡建设与管理、生态文明建设、历史文化保护、基层治理等四方面工作中涉及全局且需要制定法规的特别重大事项；（三）规范市人民代表大会自身活动，需要制定法规的事项；（四）对市人民代表大会代表履职的问题，需要通过立法作出具体规定的事项。
按项核对地方立法事项
-/
def check_832ca0ef4d41_12 : Rule :=
  ⟨"在地方立法权限内，下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["法律规定，由市人民代表大会制定法规的事项", "本市行政区域内城乡建设与管理、生态文明建设、历史文化保护、基层治理等四方面工作中涉及全局且需要制定法规的特别重大事项", "规范市人民代表大会自身活动，需要制定法规的事项", "对市人民代表大会代表履职的问题，需要通过立法作出具体规定的事项"]⟩
theorem rule_832ca0ef4d41_12 (i : Nat) (e : Evidence) :
    review check_832ca0ef4d41_12 i e = positive check_832ca0ef4d41_12.mode ↔
    e.scope check_832ca0ef4d41_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_832ca0ef4d41_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_832ca0ef4d41_12 i e
example : tests check_832ca0ef4d41_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四十二条（节选）　市、县（市、区）有关行政主管部门应当按照下列规定履行扬尘污染防治职责：（一）生态环境主管部门负责对企业事业单位物料堆场（仓库）扬尘污染防治的监督管理工作；（二）住房城乡建设主管部门负责城市房屋建筑及其附属设施建设、市政基础设施建设和拆除工程等施工活动的扬尘污染防治的监督管理工作；（三）城市管理部门负责城市道路清扫保洁、城市道路运输、城市绿化作业、建筑垃圾消纳场、建筑渣土资源综合利用处理场的扬尘污染防治的监督管理工作；（四）交通运输主管部门负责对公路建设和拆除工程等施工活动、公路保洁和绿化作业、公路运输、交通运输工程建设用地、违反公路管理建（构）筑物拆除的扬尘污染防治的监督管理工作；（五）水行政主管部门负责对水利设施建设和拆除工程等施工活动，河道管理范围内砂场以及水利工程建设用地、违反水资源管理的建（构）筑物拆除等的扬尘污染防治的监督管理工作；（六）煤炭经营监督管理部门负责对煤炭经营企业扬尘污染防治的监督管理工作；（七）自然资源主管部门负责对征收、征用、收购的未履行供地手续的建设用地的扬尘污染防治的监督管理工作；（八）其他部门根据本级人民政府确定的职责，对扬尘污染防治实施监督管理。
按项核对办理要求
-/
def check_d442be7e0010_42 : Rule :=
  ⟨"市、县（市、区）有关行政主管部门应当按照下列规定履行扬尘污染防治职责：", .duty, ["生态环境主管部门负责对企业事业单位物料堆场（仓库）扬尘污染防治的监督管理工作", "住房城乡建设主管部门负责城市房屋建筑及其附属设施建设、市政基础设施建设和拆除工程等施工活动的扬尘污染防治的监督管理工作", "城市管理部门负责城市道路清扫保洁、城市道路运输、城市绿化作业、建筑垃圾消纳场、建筑渣土资源综合利用处理场的扬尘污染防治的监督管理工作", "交通运输主管部门负责对公路建设和拆除工程等施工活动、公路保洁和绿化作业、公路运输、交通运输工程建设用地、违反公路管理建（构）筑物拆除的扬尘污染防治的监督管理工作", "水行政主管部门负责对水利设施建设和拆除工程等施工活动，河道管理范围内砂场以及水利工程建设用地、违反水资源管理的建（构）筑物拆除等的扬尘污染防治的监督管理工作", "煤炭经营监督管理部门负责对煤炭经营企业扬尘污染防治的监督管理工作", "自然资源主管部门负责对征收、征用、收购的未履行供地手续的建设用地的扬尘污染防治的监督管理工作", "其他部门根据本级人民政府确定的职责，对扬尘污染防治实施监督管理"]⟩
theorem rule_d442be7e0010_42 (i : Nat) (e : Evidence) :
    review check_d442be7e0010_42 i e = positive check_d442be7e0010_42.mode ↔
    e.scope check_d442be7e0010_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d442be7e0010_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d442be7e0010_42 i e
example : tests check_d442be7e0010_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第二十六条（节选）　鼓励公民积极践行社会公德，倡导下列文明行为：（一）鼓励公民积极参与扶贫济困、扶老救孤、恤病助残、助医助学、生态保护等社会公益活动；（二）鼓励和支持公民采取合法、适当的方式实施见义勇为行为；（三）鼓励文明健康绿色生活方式，绿色出行，低碳生活，减少一次性消耗品使用，提倡使用环保物品；（四）倡导全民阅读，建设书香社会。
按项核对政策支持
-/
def check_f2d790909ac1_26 : Rule :=
  ⟨"鼓励公民积极践行社会公德，倡导下列文明行为：", .support, ["鼓励公民积极参与扶贫济困、扶老救孤、恤病助残、助医助学、生态保护等社会公益活动", "鼓励和支持公民采取合法、适当的方式实施见义勇为行为", "鼓励文明健康绿色生活方式，绿色出行，低碳生活，减少一次性消耗品使用，提倡使用环保物品", "倡导全民阅读，建设书香社会"]⟩
theorem rule_f2d790909ac1_26 (i : Nat) (e : Evidence) :
    review check_f2d790909ac1_26 i e = positive check_f2d790909ac1_26.mode ↔
    e.scope check_f2d790909ac1_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f2d790909ac1_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f2d790909ac1_26 i e
example : tests check_f2d790909ac1_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第二十七条（节选）　鼓励公民节约粮食，制止餐饮浪费，倡导下列文明餐饮行为：（一）鼓励公民文明就餐，使用公筷公勺，按需点餐，杜绝浪费；（二）鼓励餐饮经营者创新经营方式，推行分餐制，引导消费者养成勤俭节约的文明习惯；（三）新闻媒体应当开展制止餐饮浪费公益性宣传，营造厉行节约、反对浪费的舆论氛围。
按项核对政策支持
-/
def check_f2d790909ac1_27 : Rule :=
  ⟨"鼓励公民节约粮食，制止餐饮浪费，倡导下列文明餐饮行为：", .support, ["鼓励公民文明就餐，使用公筷公勺，按需点餐，杜绝浪费", "鼓励餐饮经营者创新经营方式，推行分餐制，引导消费者养成勤俭节约的文明习惯", "新闻媒体应当开展制止餐饮浪费公益性宣传，营造厉行节约、反对浪费的舆论氛围"]⟩
theorem rule_f2d790909ac1_27 (i : Nat) (e : Evidence) :
    review check_f2d790909ac1_27 i e = positive check_f2d790909ac1_27.mode ↔
    e.scope check_f2d790909ac1_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f2d790909ac1_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f2d790909ac1_27 i e
example : tests check_f2d790909ac1_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
