import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第四十条（节选）　鼓励合理利用开封古城资源，从事下列有利于开封古城保护的活动：（一）研究和传承非物质文化遗产、拍摄影视作品、发展宋都文化创意产业、设立文化研究基地等；（二）发展以商、学、研、养、闲为特色的旅游新业态；（三）组织文艺活动、旅游演艺、民俗和旅游节市；（四）制作和销售旅游纪念品、传统特色产品、文化创意产品；（五）发展传统与现代娱乐业；（六）研发、收藏、展示、交易民间工艺品；（七）经营主题酒店、民俗客栈、特色餐饮；（八）其他有利于开封古城保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_fdace2a45291_40 : Rule :=
  ⟨"鼓励合理利用开封古城资源，从事下列有利于开封古城保护的活动：", .support, ["研究和传承非物质文化遗产、拍摄影视作品、发展宋都文化创意产业、设立文化研究基地等", "发展以商、学、研、养、闲为特色的旅游新业态", "组织文艺活动、旅游演艺、民俗和旅游节市", "制作和销售旅游纪念品、传统特色产品、文化创意产品", "发展传统与现代娱乐业", "研发、收藏、展示、交易民间工艺品", "经营主题酒店、民俗客栈、特色餐饮", "其他有利于开封古城保护和历史文化传承、传播的活动"]⟩
theorem rule_fdace2a45291_40 (i : Nat) (e : Evidence) :
    review check_fdace2a45291_40 i e = positive check_fdace2a45291_40.mode ↔
    e.scope check_fdace2a45291_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fdace2a45291_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fdace2a45291_40 i e
example : tests check_fdace2a45291_40 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第十五条（节选）　房屋建筑工程施工，除采取本条例第十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：（一）建筑施工外脚手架外侧设置符合标准的密目防尘安全网或者防尘布，防止产生高空飘尘；（二）从楼层、脚手架、高处平台等将具有粉尘逸散性的物料、渣土或者废弃物输送至地面或者地下楼层时，密封清运，禁止高空抛撒；（三）开挖土方时采取分区、分段作业，对已完成的作业面及时进行覆盖。
按项核对办理要求
-/
def check_c89daa6b24a1_15 : Rule :=
  ⟨"房屋建筑工程施工，除采取本条例第十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：", .duty, ["建筑施工外脚手架外侧设置符合标准的密目防尘安全网或者防尘布，防止产生高空飘尘", "从楼层、脚手架、高处平台等将具有粉尘逸散性的物料、渣土或者废弃物输送至地面或者地下楼层时，密封清运，禁止高空抛撒", "开挖土方时采取分区、分段作业，对已完成的作业面及时进行覆盖"]⟩
theorem rule_c89daa6b24a1_15 (i : Nat) (e : Evidence) :
    review check_c89daa6b24a1_15 i e = positive check_c89daa6b24a1_15.mode ↔
    e.scope check_c89daa6b24a1_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c89daa6b24a1_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c89daa6b24a1_15 i e
example : tests check_c89daa6b24a1_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第十八条（节选）　道路、桥梁、管网等市政基础设施工程施工，水利工程施工和城市规划区内河、湖、渠整治，除采取本条例第十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：（一）采取分段开挖、分段回填方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施；（二）路面切割、路面铣刨、石材切割、清扫施工等作业采取喷淋、洒水等防尘措施；（三）道路基层养护期间及时采取洒水或者覆盖等防尘措施，确保表面无浮土；（四）路面基础清扫采用人工洒水清扫或者使用高压清扫车冲刷清扫，不得采取鼓风机作业；（五）城市主要道路、桥梁等工程施工时，施工单位对同步通行机动车辆的临时道路实施硬化，采取清扫、洒水等防尘措施；（六）道路或者绿地内各类管线敷设完成后，及时恢复路面或者绿化。
按项核对办理要求
-/
def check_c89daa6b24a1_18 : Rule :=
  ⟨"道路、桥梁、管网等市政基础设施工程施工，水利工程施工和城市规划区内河、湖、渠整治，除采取本条例第十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：", .duty, ["采取分段开挖、分段回填方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施", "路面切割、路面铣刨、石材切割、清扫施工等作业采取喷淋、洒水等防尘措施", "道路基层养护期间及时采取洒水或者覆盖等防尘措施，确保表面无浮土", "路面基础清扫采用人工洒水清扫或者使用高压清扫车冲刷清扫，不得采取鼓风机作业", "城市主要道路、桥梁等工程施工时，施工单位对同步通行机动车辆的临时道路实施硬化，采取清扫、洒水等防尘措施", "道路或者绿地内各类管线敷设完成后，及时恢复路面或者绿化"]⟩
theorem rule_c89daa6b24a1_18 (i : Nat) (e : Evidence) :
    review check_c89daa6b24a1_18 i e = positive check_c89daa6b24a1_18.mode ↔
    e.scope check_c89daa6b24a1_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c89daa6b24a1_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c89daa6b24a1_18 i e
example : tests check_c89daa6b24a1_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二十五条（节选）　预拌混凝土和预拌砂浆生产企业，除采取本条例第二十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：（一）上料、配料、输送廊道、搅拌等生产过程实行封闭运行，加强对粉料仓收尘装置的维护保养；（二）骨料堆场分类加装控制扬尘的封闭式库房，骨料堆置于库房之中，进出料口采取喷淋降尘措施；（三）站内生产区域设置排水沟及沉淀池系统，用于归集、处理生产废水和清洗车辆的废水；（四）预拌混凝土罐车安装防止撒漏接料装置，干混砂浆运输车和砂浆储罐安装除尘装置。
按项核对办理要求
-/
def check_c89daa6b24a1_25 : Rule :=
  ⟨"预拌混凝土和预拌砂浆生产企业，除采取本条例第二十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：", .duty, ["上料、配料、输送廊道、搅拌等生产过程实行封闭运行，加强对粉料仓收尘装置的维护保养", "骨料堆场分类加装控制扬尘的封闭式库房，骨料堆置于库房之中，进出料口采取喷淋降尘措施", "站内生产区域设置排水沟及沉淀池系统，用于归集、处理生产废水和清洗车辆的废水", "预拌混凝土罐车安装防止撒漏接料装置，干混砂浆运输车和砂浆储罐安装除尘装置"]⟩
theorem rule_c89daa6b24a1_25 (i : Nat) (e : Evidence) :
    review check_c89daa6b24a1_25 i e = positive check_c89daa6b24a1_25.mode ↔
    e.scope check_c89daa6b24a1_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c89daa6b24a1_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c89daa6b24a1_25 i e
example : tests check_c89daa6b24a1_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十四条（节选）　学校应当加强校园文明建设，自觉遵守下列规定：（一）坚持立德树人，加强思想道德教育，培育优良校风、教风、学风；（二）弘扬中华优秀传统文化，加强学生文明行为养成教育、礼仪礼节教育和心理健康教育；（三）引导学生、家长以及其他人员尊师重教，自觉维护教育教学秩序；（四）加强师德师风建设，规范教育教学行为，禁止侮辱、谩骂、体罚学生；（五）加强家校沟通，构建良好家校关系，共育时代新人；（六）完善校园文化设施，开展形式多样的校园文化活动，培育健康向上的校园文化；（七）加强法治宣传教育，防止校园欺凌，建设平安校园；（八）开展节约教育，培养学生节俭意识；（九）净化、绿化、美化校园环境，建设美丽校园；（十）法律、法规的其他规定。
按项核对办理要求
-/
def check_5f2e532f03ce_14 : Rule :=
  ⟨"学校应当加强校园文明建设，自觉遵守下列规定：", .duty, ["坚持立德树人，加强思想道德教育，培育优良校风、教风、学风", "弘扬中华优秀传统文化，加强学生文明行为养成教育、礼仪礼节教育和心理健康教育", "引导学生、家长以及其他人员尊师重教，自觉维护教育教学秩序", "加强师德师风建设，规范教育教学行为，禁止侮辱、谩骂、体罚学生", "加强家校沟通，构建良好家校关系，共育时代新人", "完善校园文化设施，开展形式多样的校园文化活动，培育健康向上的校园文化", "加强法治宣传教育，防止校园欺凌，建设平安校园", "开展节约教育，培养学生节俭意识", "净化、绿化、美化校园环境，建设美丽校园", "法律、法规的其他规定"]⟩
theorem rule_5f2e532f03ce_14 (i : Nat) (e : Evidence) :
    review check_5f2e532f03ce_14 i e = positive check_5f2e532f03ce_14.mode ↔
    e.scope check_5f2e532f03ce_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2e532f03ce_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f2e532f03ce_14 i e
example : tests check_5f2e532f03ce_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十八条（节选）　倡导下列文明健康绿色环保生活方式：（一）文明用餐，理性消费，使用公勺公筷，践行“光盘行动”；（二）优先使用环保购物纸袋、布袋等可循环利用产品，减少或者避免使用一次性用品；（三）节约使用水、电、燃油、天然气等资源，使用节能环保电器等绿色产品；（四）优先选择步行、使用非机动车或者乘坐公共交通工具等绿色低碳出行方式；（五）其他文明健康绿色环保的生活方式。
按项核对政策支持
-/
def check_5f2e532f03ce_18 : Rule :=
  ⟨"倡导下列文明健康绿色环保生活方式：", .support, ["文明用餐，理性消费，使用公勺公筷，践行“光盘行动”", "优先使用环保购物纸袋、布袋等可循环利用产品，减少或者避免使用一次性用品", "节约使用水、电、燃油、天然气等资源，使用节能环保电器等绿色产品", "优先选择步行、使用非机动车或者乘坐公共交通工具等绿色低碳出行方式", "其他文明健康绿色环保的生活方式"]⟩
theorem rule_5f2e532f03ce_18 (i : Nat) (e : Evidence) :
    review check_5f2e532f03ce_18 i e = positive check_5f2e532f03ce_18.mode ↔
    e.scope check_5f2e532f03ce_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2e532f03ce_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f2e532f03ce_18 i e
example : tests check_5f2e532f03ce_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第二十条（节选）　市、县（区）人民政府及其水行政主管部门、城市管理、住房城乡建设等有关部门应当在保障河湖安全、农业灌溉的基础上，结合河湖工程整治促进美丽开封、美丽乡村建设，并采取下列措施拓展河湖的社会服务功能，满足城乡居民休闲、健身、娱乐、旅游等需求：（一）在城镇和其他具有人文历史的河湖发掘、保护和展示河湖历史文化和沿线历史文化遗存；（二）在具备旅游开发价值和开通水上交通条件的河湖建设水利风景区、湿地公园等，实施河湖亮化工程，设置船舶停泊、交通换乘、健身、旅游、休闲等设施；（三）在城市河湖和有条件的其他河湖沿岸开辟滨水空间，设置亲水平台，建设绿地、慢行交通设施；（四）设置体现本土文化元素的亭、廊、柱、雕塑等景观小品。
按项核对办理要求
-/
def check_f8defeea56dd_20 : Rule :=
  ⟨"市、县（区）人民政府及其水行政主管部门、城市管理、住房城乡建设等有关部门应当在保障河湖安全、农业灌溉的基础上，结合河湖工程整治促进美丽开封、美丽乡村建设，并采取下列措施拓展河湖的社会服务功能，满足城乡居民休闲、健身、娱乐、旅游等需求：", .duty, ["在城镇和其他具有人文历史的河湖发掘、保护和展示河湖历史文化和沿线历史文化遗存", "在具备旅游开发价值和开通水上交通条件的河湖建设水利风景区、湿地公园等，实施河湖亮化工程，设置船舶停泊、交通换乘、健身、旅游、休闲等设施", "在城市河湖和有条件的其他河湖沿岸开辟滨水空间，设置亲水平台，建设绿地、慢行交通设施", "设置体现本土文化元素的亭、廊、柱、雕塑等景观小品"]⟩
theorem rule_f8defeea56dd_20 (i : Nat) (e : Evidence) :
    review check_f8defeea56dd_20 i e = positive check_f8defeea56dd_20.mode ↔
    e.scope check_f8defeea56dd_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8defeea56dd_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8defeea56dd_20 i e
example : tests check_f8defeea56dd_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
