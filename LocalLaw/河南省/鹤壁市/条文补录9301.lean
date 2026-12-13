import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十二条（节选）　村（居）民委员会应当召集村（居）民会议，将下列事项纳入村规民约、居民公约：（一）保持自家庭院、房前屋后清洁卫生；（二）生活垃圾、生活污水、农业废弃物处理和综合利用；（三）公共环境卫生保护；（四）村容村貌治理；（五）其他与农村人居环境治理有关的事项。
按项核对办理要求
-/
def check_7695cffe7983_12 : Rule :=
  ⟨"村（居）民委员会应当召集村（居）民会议，将下列事项纳入村规民约、居民公约：", .duty, ["保持自家庭院、房前屋后清洁卫生", "生活垃圾、生活污水、农业废弃物处理和综合利用", "公共环境卫生保护", "村容村貌治理", "其他与农村人居环境治理有关的事项"]⟩
theorem rule_7695cffe7983_12 (i : Nat) (e : Evidence) :
    review check_7695cffe7983_12 i e = positive check_7695cffe7983_12.mode ↔
    e.scope check_7695cffe7983_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7695cffe7983_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7695cffe7983_12 i e
example : tests check_7695cffe7983_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十四条（节选）　责任人按照下列规定确定：（一）农村的宅基地、承包地、居住地和畜禽养殖圈舍，所有人或者使用人为责任人；（二）村庄范围内的道路、坑塘、沟渠、文化广场等公共区域和公共建筑，村（居）民委员会为责任人；（三）集市、农贸市场，经营者或者管理者为责任人；（四）旅游、餐饮、娱乐、商店等经营场所，经营者或者管理者为责任人；（五）村庄范围内的办公、生产场所，单位或者生产经营者为责任人；（六）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_7695cffe7983_14 : Rule :=
  ⟨"责任人按照下列规定确定：", .standard, ["农村的宅基地、承包地、居住地和畜禽养殖圈舍，所有人或者使用人为责任人", "村庄范围内的道路、坑塘、沟渠、文化广场等公共区域和公共建筑，村（居）民委员会为责任人", "集市、农贸市场，经营者或者管理者为责任人", "旅游、餐饮、娱乐、商店等经营场所，经营者或者管理者为责任人", "村庄范围内的办公、生产场所，单位或者生产经营者为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_7695cffe7983_14 (i : Nat) (e : Evidence) :
    review check_7695cffe7983_14 i e = positive check_7695cffe7983_14.mode ↔
    e.scope check_7695cffe7983_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7695cffe7983_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7695cffe7983_14 i e
example : tests check_7695cffe7983_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第二十二条（节选）　市、县、区人民政府应当采取下列措施，推行农村无害化卫生厕所改造，推动厕所粪污资源化利用：（一）农村公共厕所应当按照便民原则科学选址、合理设计，新建、改建公共厕所应当规范化管理、定期维护；（二）乡村景区根据需要建设旅游厕所，旅游厕所管理应当符合景区管理标准；（三）农村户用厕所改造应当按照分类推进、整体提升、建管并重、长效运行原则，科学制定户用卫生厕所建设、改建标准，因地制宜推广简单实用、经济适用、村（居）民易接受的改厕模式，做到愿改尽改、应改尽改；（四）鼓励在干旱缺水山区丘陵地带推广草粉生态式户厕建设；（五）农村厕所建设和改造应当与厕所粪污处理设施建设同步实施；（六）推进农村厕所粪污治理与农村生活污水治理有机衔接；（七）鼓励农业种植大户、果蔬基地等对厕所粪污就地就近无害化处理和资源化利用。
按项核对办理要求
-/
def check_7695cffe7983_22 : Rule :=
  ⟨"市、县、区人民政府应当采取下列措施，推行农村无害化卫生厕所改造，推动厕所粪污资源化利用：", .duty, ["农村公共厕所应当按照便民原则科学选址、合理设计，新建、改建公共厕所应当规范化管理、定期维护", "乡村景区根据需要建设旅游厕所，旅游厕所管理应当符合景区管理标准", "农村户用厕所改造应当按照分类推进、整体提升、建管并重、长效运行原则，科学制定户用卫生厕所建设、改建标准，因地制宜推广简单实用、经济适用、村（居）民易接受的改厕模式，做到愿改尽改、应改尽改", "鼓励在干旱缺水山区丘陵地带推广草粉生态式户厕建设", "农村厕所建设和改造应当与厕所粪污处理设施建设同步实施", "推进农村厕所粪污治理与农村生活污水治理有机衔接", "鼓励农业种植大户、果蔬基地等对厕所粪污就地就近无害化处理和资源化利用"]⟩
theorem rule_7695cffe7983_22 (i : Nat) (e : Evidence) :
    review check_7695cffe7983_22 i e = positive check_7695cffe7983_22.mode ↔
    e.scope check_7695cffe7983_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7695cffe7983_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7695cffe7983_22 i e
example : tests check_7695cffe7983_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第二十五条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，应当征求下列有关方面的意见：（一）地方性法规草案涉及的行政相对人或者利害关系人；（二）市人民代表大会代表、本市选出的省人民代表大会代表、工作或居住在本市的全国人民代表大会代表，市政协委员；（三）市人民政府及其相关部门、市监察委员会、市中级人民法院、市人民检察院；（四）各县区人民代表大会常务委员会、各基层立法联系点；（五）市政协、市各民主党派、市有关人民团体、社会组织；（六）市人民代表大会常务委员会立法专家库成员；（七）其他需要征求意见的单位或者个人。
按项核对办理要求
-/
def check_5839faa4836e_25 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，应当征求下列有关方面的意见：", .duty, ["地方性法规草案涉及的行政相对人或者利害关系人", "市人民代表大会代表、本市选出的省人民代表大会代表、工作或居住在本市的全国人民代表大会代表，市政协委员", "市人民政府及其相关部门、市监察委员会、市中级人民法院、市人民检察院", "各县区人民代表大会常务委员会、各基层立法联系点", "市政协、市各民主党派、市有关人民团体、社会组织", "市人民代表大会常务委员会立法专家库成员", "其他需要征求意见的单位或者个人"]⟩
theorem rule_5839faa4836e_25 (i : Nat) (e : Evidence) :
    review check_5839faa4836e_25 i e = positive check_5839faa4836e_25.mode ↔
    e.scope check_5839faa4836e_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5839faa4836e_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5839faa4836e_25 i e
example : tests check_5839faa4836e_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第十二条（节选）　公民应当文明旅游，遵守以下规定：（一）爱护景区设施，服从景区管理；（二）保护名胜古迹、珍贵文物、古树名木及其他重要历史文化遗产，不刻画，不涂污，不攀爬，不违反规定拍照、摄像、触摸；（三）尊重当地文化传统、民族习俗和宗教信仰。
按项核对办理要求
-/
def check_7ba15b4c85b7_12 : Rule :=
  ⟨"公民应当文明旅游，遵守以下规定：", .duty, ["爱护景区设施，服从景区管理", "保护名胜古迹、珍贵文物、古树名木及其他重要历史文化遗产，不刻画，不涂污，不攀爬，不违反规定拍照、摄像、触摸", "尊重当地文化传统、民族习俗和宗教信仰"]⟩
theorem rule_7ba15b4c85b7_12 (i : Nat) (e : Evidence) :
    review check_7ba15b4c85b7_12 i e = positive check_7ba15b4c85b7_12.mode ↔
    e.scope check_7ba15b4c85b7_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ba15b4c85b7_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ba15b4c85b7_12 i e
example : tests check_7ba15b4c85b7_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第三十五条（节选）　市、县（区）人民政府及有关部门应当科学规划、合理布局、建设完善下列公共设施，保障文明行为促进工作的实施：（一）道路、公交站亭、停车位、交通标志标线等交通设施；（二）公共厕所、垃圾中转站、污水处理厂等环卫设施；（三）体育场（馆）、图书馆、影剧院等公共文化设施；（四）公园、广场等休闲娱乐设施；（五）广告栏、宣传栏等广告宣传设施；（六）与文明行为促进工作有关的其他设施。
按项核对办理要求
-/
def check_7ba15b4c85b7_35 : Rule :=
  ⟨"市、县（区）人民政府及有关部门应当科学规划、合理布局、建设完善下列公共设施，保障文明行为促进工作的实施：", .duty, ["道路、公交站亭、停车位、交通标志标线等交通设施", "公共厕所、垃圾中转站、污水处理厂等环卫设施", "体育场（馆）、图书馆、影剧院等公共文化设施", "公园、广场等休闲娱乐设施", "广告栏、宣传栏等广告宣传设施", "与文明行为促进工作有关的其他设施"]⟩
theorem rule_7ba15b4c85b7_35 (i : Nat) (e : Evidence) :
    review check_7ba15b4c85b7_35 i e = positive check_7ba15b4c85b7_35.mode ↔
    e.scope check_7ba15b4c85b7_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ba15b4c85b7_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ba15b4c85b7_35 i e
example : tests check_7ba15b4c85b7_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第三十五条（节选）　鼓励和支持公民、法人和其他组织合理利用古城资源，依法开展以下活动：（一）传承弘扬正月古庙会、民间社火等富有地方特色的民俗传统文化；（二）开设专题博物馆、文化展示馆、特色图书馆；（三）发展文化创意产业，开展影视、演出、摄影、书画、戏曲以及文学创作等活动；（四）开展民间工艺品和古玩字画的展示和交易；（五）制作、展示、销售泥咕咕、黄河古陶等传统手工艺品、民俗工艺品和纪念品；（六）经营民宿客栈、传统餐饮和特色小吃，开发古城文化旅游、休闲旅游；（七）其他有利于浚县古城保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_a41118621cb2_35 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织合理利用古城资源，依法开展以下活动：", .support, ["传承弘扬正月古庙会、民间社火等富有地方特色的民俗传统文化", "开设专题博物馆、文化展示馆、特色图书馆", "发展文化创意产业，开展影视、演出、摄影、书画、戏曲以及文学创作等活动", "开展民间工艺品和古玩字画的展示和交易", "制作、展示、销售泥咕咕、黄河古陶等传统手工艺品、民俗工艺品和纪念品", "经营民宿客栈、传统餐饮和特色小吃，开发古城文化旅游、休闲旅游", "其他有利于浚县古城保护和历史文化传承、传播的活动"]⟩
theorem rule_a41118621cb2_35 (i : Nat) (e : Evidence) :
    review check_a41118621cb2_35 i e = positive check_a41118621cb2_35.mode ↔
    e.scope check_a41118621cb2_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a41118621cb2_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a41118621cb2_35 i e
example : tests check_a41118621cb2_35 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第十五条（节选）　鼓励与支持保护淇河的下列行为：（一）义务植树造林；（二）捡拾垃圾，净化环境；（三）保护古迹，爱护文物；（四）爱护护栏、标牌等公共设施；（五）捐赠、捐助资金和物品；（六）其他有利于保护淇河的志愿服务和社会公益行为。
按项核对政策支持
-/
def check_b57c8a14ed80_15 : Rule :=
  ⟨"鼓励与支持保护淇河的下列行为：", .support, ["义务植树造林", "捡拾垃圾，净化环境", "保护古迹，爱护文物", "爱护护栏、标牌等公共设施", "捐赠、捐助资金和物品", "其他有利于保护淇河的志愿服务和社会公益行为"]⟩
theorem rule_b57c8a14ed80_15 (i : Nat) (e : Evidence) :
    review check_b57c8a14ed80_15 i e = positive check_b57c8a14ed80_15.mode ↔
    e.scope check_b57c8a14ed80_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b57c8a14ed80_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b57c8a14ed80_15 i e
example : tests check_b57c8a14ed80_15 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
