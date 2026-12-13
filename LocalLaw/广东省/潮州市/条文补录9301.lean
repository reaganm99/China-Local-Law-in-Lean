import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第十五条（节选）　市、县（区）人民政府支持和鼓励茶叶生产经营主体采取以下措施促进产业融合：（一）发展茶企牵头，农民专业合作社、茶农积极参与的茶产业联合体，加强产销衔接和利益联结；（二）引导茶叶生产经营主体和食品印刷包装企业合作改进商品茶的外观设计和包装装潢，开发、推广、使用绿色、环保的材料包装茶叶产品；（三）支持各类文化研究团体开展潮州工夫茶文化、潮州菜文化研究，促进潮州工夫茶文化和潮州饮食文化融合发展；（四）支持潮州传统工艺美术行业研究机构、工艺美术大师、企业等单位提高工艺水平，研发具有地方茶文化特色的炉具、手拉朱泥壶、陶瓷茶具等工夫茶茶器，带动传统工艺美术产业发展；（五）鼓励和支持茶叶生产经营主体利用电子商务平台，依法依规宣传、推介、销售商品茶；（六）推动茶产业文旅融合，鼓励开发“茶旅+民宿”“茶旅+研学”“茶旅＋康养”等茶文旅融合新业态，打造茶旅精品线路和特色小镇。
按项核对政策支持
-/
def check_11821b26a3c3_15 : Rule :=
  ⟨"市、县（区）人民政府支持和鼓励茶叶生产经营主体采取以下措施促进产业融合：", .support, ["发展茶企牵头，农民专业合作社、茶农积极参与的茶产业联合体，加强产销衔接和利益联结", "引导茶叶生产经营主体和食品印刷包装企业合作改进商品茶的外观设计和包装装潢，开发、推广、使用绿色、环保的材料包装茶叶产品", "支持各类文化研究团体开展潮州工夫茶文化、潮州菜文化研究，促进潮州工夫茶文化和潮州饮食文化融合发展", "支持潮州传统工艺美术行业研究机构、工艺美术大师、企业等单位提高工艺水平，研发具有地方茶文化特色的炉具、手拉朱泥壶、陶瓷茶具等工夫茶茶器，带动传统工艺美术产业发展", "鼓励和支持茶叶生产经营主体利用电子商务平台，依法依规宣传、推介、销售商品茶", "推动茶产业文旅融合，鼓励开发“茶旅+民宿”“茶旅+研学”“茶旅＋康养”等茶文旅融合新业态，打造茶旅精品线路和特色小镇"]⟩
theorem rule_11821b26a3c3_15 (i : Nat) (e : Evidence) :
    review check_11821b26a3c3_15 i e = positive check_11821b26a3c3_15.mode ↔
    e.scope check_11821b26a3c3_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11821b26a3c3_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_11821b26a3c3_15 i e
example : tests check_11821b26a3c3_15 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第二十六条（节选）　标签应当用中文标明下列事项：（一）名称、规格、净含量、生产日期；（二）成分；（三）生产者的名称、地址、联系方式；（四）保质期；（五）产品标准代号；（六）贮存条件；（七）生产许可证编号；（八）法律、法规或者食品安全标准规定应当标明的其他事项。
按项核对办理要求
-/
def check_11821b26a3c3_26 : Rule :=
  ⟨"标签应当用中文标明下列事项：", .duty, ["名称、规格、净含量、生产日期", "成分", "生产者的名称、地址、联系方式", "保质期", "产品标准代号", "贮存条件", "生产许可证编号", "法律、法规或者食品安全标准规定应当标明的其他事项"]⟩
theorem rule_11821b26a3c3_26 (i : Nat) (e : Evidence) :
    review check_11821b26a3c3_26 i e = positive check_11821b26a3c3_26.mode ↔
    e.scope check_11821b26a3c3_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11821b26a3c3_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_11821b26a3c3_26 i e
example : tests check_11821b26a3c3_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第二十三条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_03071e0ac407_23 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_03071e0ac407_23 (i : Nat) (e : Evidence) :
    review check_03071e0ac407_23 i e = positive check_03071e0ac407_23.mode ↔
    e.scope check_03071e0ac407_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_03071e0ac407_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_03071e0ac407_23 i e
example : tests check_03071e0ac407_23 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第三十九条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_03071e0ac407_39 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定由设区的市制定地方性法规的"]⟩
theorem rule_03071e0ac407_39 (i : Nat) (e : Evidence) :
    review check_03071e0ac407_39 i e = positive check_03071e0ac407_39.mode ↔
    e.scope check_03071e0ac407_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_03071e0ac407_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_03071e0ac407_39 i e
example : tests check_03071e0ac407_39 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十二条（节选）　在本市行政区域内，建成三十年以上且未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合以下情形之一的，可以由市、县（区）人民政府确定公布为历史建筑：（一）采用潮州传统营造技艺（如金漆木雕、嵌瓷工艺）或者具有典型潮州传统风貌建筑（如四点金、下山虎格局），具有建筑艺术特色和科学研究价值，且建筑构造、布局基本完整的；（二）充分反映以潮州本土传统格局为基底，融入西式柱式或者拱券、彩色玻璃、混凝土技术，形成装饰混搭、结构改良、文化兼容的侨乡建筑范式；（三）具有纪念、教育意义或者史料价值的红色革命建筑、重要人物和革命烈士故居、旧居等；（四）重大历史事件的载体，或者在潮州市城市及各行业发展史上具历史代表意义，能反映时代特点的建筑物、构筑物，且建筑构造、布局基本完整的；（五）具有代表性的行业建筑以及宗教和宗族信仰场所；（六）位于文物保护单位周边，作为与文物本体相关的环境要素的，或者与传统建筑（群落）连续成片的；（七）与非物质文化遗产保护和传承直接相关的建筑物、构筑物。
按项核对择一事由
-/
def check_c36883064121_22 : Rule :=
  ⟨"在本市行政区域内，建成三十年以上且未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合以下情形之一的，可以由市、县（区）人民政府确定公布为历史建筑：", .trigger, ["采用潮州传统营造技艺（如金漆木雕、嵌瓷工艺）或者具有典型潮州传统风貌建筑（如四点金、下山虎格局），具有建筑艺术特色和科学研究价值，且建筑构造、布局基本完整的", "充分反映以潮州本土传统格局为基底，融入西式柱式或者拱券、彩色玻璃、混凝土技术，形成装饰混搭、结构改良、文化兼容的侨乡建筑范式", "具有纪念、教育意义或者史料价值的红色革命建筑、重要人物和革命烈士故居、旧居等", "重大历史事件的载体，或者在潮州市城市及各行业发展史上具历史代表意义，能反映时代特点的建筑物、构筑物，且建筑构造、布局基本完整的", "具有代表性的行业建筑以及宗教和宗族信仰场所", "位于文物保护单位周边，作为与文物本体相关的环境要素的，或者与传统建筑（群落）连续成片的", "与非物质文化遗产保护和传承直接相关的建筑物、构筑物"]⟩
theorem rule_c36883064121_22 (i : Nat) (e : Evidence) :
    review check_c36883064121_22 i e = positive check_c36883064121_22.mode ↔
    e.scope check_c36883064121_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c36883064121_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c36883064121_22 i e
example : tests check_c36883064121_22 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十九条（节选）　鼓励市场主体依法开展下列活动：（一）研究和传承非物质文化遗产、拍摄影视作品、发展文化创意产业、设立文化研究基地；（二）发展以商、学、研、养、闲为特色的旅游新业态；（三）组织旅游演艺、艺术展览、民俗和旅游节庆活动；（四）制作和销售具有潮州特色的旅游纪念品、传统特色产品；（五）研发、收藏、展示、交易潮州特色的工艺美术作品；（六）其他能够展示潮州历史文化的活动。
按项核对政策支持
-/
def check_2b4f352f131a_19 : Rule :=
  ⟨"鼓励市场主体依法开展下列活动：", .support, ["研究和传承非物质文化遗产、拍摄影视作品、发展文化创意产业、设立文化研究基地", "发展以商、学、研、养、闲为特色的旅游新业态", "组织旅游演艺、艺术展览、民俗和旅游节庆活动", "制作和销售具有潮州特色的旅游纪念品、传统特色产品", "研发、收藏、展示、交易潮州特色的工艺美术作品", "其他能够展示潮州历史文化的活动"]⟩
theorem rule_2b4f352f131a_19 (i : Nat) (e : Evidence) :
    review check_2b4f352f131a_19 i e = positive check_2b4f352f131a_19.mode ↔
    e.scope check_2b4f352f131a_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b4f352f131a_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2b4f352f131a_19 i e
example : tests check_2b4f352f131a_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第十四条（节选）　在文明旅游方面，自觉遵守下列规定：（一）尊重当地历史文化传统、民族习俗、宗教信仰和礼仪禁忌，赴境外旅游的还应当遵守旅游目的地国家和地区的法律和文明规范；（二）服从景区引导和管理，爱护景区公共设施，保护生态环境；（三）爱护文物古迹以及其他重要历史文化遗产、风景名胜等文化旅游资源，不在文物古迹上刻划、涂画、张贴，不攀爬、损坏文物，不违反规定拍照、录像；（四）其他文明旅游行为规范。
按项核对办理规定
-/
def check_16a035487d98_14 : Rule :=
  ⟨"在文明旅游方面，自觉遵守下列规定：", .standard, ["尊重当地历史文化传统、民族习俗、宗教信仰和礼仪禁忌，赴境外旅游的还应当遵守旅游目的地国家和地区的法律和文明规范", "服从景区引导和管理，爱护景区公共设施，保护生态环境", "爱护文物古迹以及其他重要历史文化遗产、风景名胜等文化旅游资源，不在文物古迹上刻划、涂画、张贴，不攀爬、损坏文物，不违反规定拍照、录像", "其他文明旅游行为规范"]⟩
theorem rule_16a035487d98_14 (i : Nat) (e : Evidence) :
    review check_16a035487d98_14 i e = positive check_16a035487d98_14.mode ↔
    e.scope check_16a035487d98_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16a035487d98_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_16a035487d98_14 i e
example : tests check_16a035487d98_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第十六条（节选）　在维护学校秩序方面，自觉遵守下列规定：（一）学校应当坚持立德树人，培养优良校风、教风，促进师生文明行为习惯养成；（二）维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚；（三）加强法治宣传教育，防止校园欺凌，保护学生和教职工人身、财产安全，建设平安校园；（四）教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严；（五）学生应当学习践行文明礼仪礼节，尊敬教师，友爱同学；（六）其他校园文明行为规范。
按项核对办理规定
-/
def check_16a035487d98_16 : Rule :=
  ⟨"在维护学校秩序方面，自觉遵守下列规定：", .standard, ["学校应当坚持立德树人，培养优良校风、教风，促进师生文明行为习惯养成", "维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚", "加强法治宣传教育，防止校园欺凌，保护学生和教职工人身、财产安全，建设平安校园", "教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严", "学生应当学习践行文明礼仪礼节，尊敬教师，友爱同学", "其他校园文明行为规范"]⟩
theorem rule_16a035487d98_16 (i : Nat) (e : Evidence) :
    review check_16a035487d98_16 i e = positive check_16a035487d98_16.mode ↔
    e.scope check_16a035487d98_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16a035487d98_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_16a035487d98_16 i e
example : tests check_16a035487d98_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第十八条（节选）　在家庭文明建设方面，自觉遵守下列规定：（一）家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务；（二）夫妻和睦，平等相待，责任共担；（三）尊敬长辈，关心照料老年人，给予老年人精神慰藉；（四）关爱未成年人健康成长，未成年人的父母或者其他监护人教育和约束未成年人遵守法律法规和文明行为规范；（五）重视家庭教育，树立良好家风，科学教子育人；（六）其他家庭文明行为规范。
按项核对办理规定
-/
def check_16a035487d98_18 : Rule :=
  ⟨"在家庭文明建设方面，自觉遵守下列规定：", .standard, ["家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务", "夫妻和睦，平等相待，责任共担", "尊敬长辈，关心照料老年人，给予老年人精神慰藉", "关爱未成年人健康成长，未成年人的父母或者其他监护人教育和约束未成年人遵守法律法规和文明行为规范", "重视家庭教育，树立良好家风，科学教子育人", "其他家庭文明行为规范"]⟩
theorem rule_16a035487d98_18 (i : Nat) (e : Evidence) :
    review check_16a035487d98_18 i e = positive check_16a035487d98_18.mode ↔
    e.scope check_16a035487d98_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16a035487d98_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_16a035487d98_18 i e
example : tests check_16a035487d98_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第十九条（节选）　在文明经商方面，自觉遵守下列规定：（一）热情服务、礼貌待客；（二）不得对商品进行虚假或者引人误解的宣传；（三）不销售假冒伪劣商品和侵权商品；（四）未经同意不得收集、使用消费者个人信息，泄露消费者个人信息；（五）市场经营者守法经营、文明经营、诚信经营；（六）商品明码标价；（七）其他文明经商行为规范。
按项核对办理规定
-/
def check_16a035487d98_19 : Rule :=
  ⟨"在文明经商方面，自觉遵守下列规定：", .standard, ["热情服务、礼貌待客", "不得对商品进行虚假或者引人误解的宣传", "不销售假冒伪劣商品和侵权商品", "未经同意不得收集、使用消费者个人信息，泄露消费者个人信息", "市场经营者守法经营、文明经营、诚信经营", "商品明码标价", "其他文明经商行为规范"]⟩
theorem rule_16a035487d98_19 (i : Nat) (e : Evidence) :
    review check_16a035487d98_19 i e = positive check_16a035487d98_19.mode ↔
    e.scope check_16a035487d98_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16a035487d98_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_16a035487d98_19 i e
example : tests check_16a035487d98_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第三条（节选）　本条例保护传承的对象，包括下列具有历史、美学、艺术价值的潮剧表现形式以及相关的实物和场所：（一）潮剧的代表性剧目、剧本、唱腔、语言、音乐、曲谱、传统表演艺术、舞台美术等；（二）与潮剧密切相关的化妆技艺以及乐器、服装、道具、布景、盔头、头饰等制作技艺；（三）与潮剧密切相关的历史档案、文献资料、器具实物、场所设施；（四）潮剧特有的传统习俗；（五）与潮剧密切相关的其他保护传承对象。
按项核对列明范围
-/
def check_6261a15caed8_3 : Rule :=
  ⟨"本条例保护传承的对象，包括下列具有历史、美学、艺术价值的潮剧表现形式以及相关的实物和场所：", .includeItem, ["潮剧的代表性剧目、剧本、唱腔、语言、音乐、曲谱、传统表演艺术、舞台美术等", "与潮剧密切相关的化妆技艺以及乐器、服装、道具、布景、盔头、头饰等制作技艺", "与潮剧密切相关的历史档案、文献资料、器具实物、场所设施", "潮剧特有的传统习俗", "与潮剧密切相关的其他保护传承对象"]⟩
theorem rule_6261a15caed8_3 (i : Nat) (e : Evidence) :
    review check_6261a15caed8_3 i e = positive check_6261a15caed8_3.mode ↔
    e.scope check_6261a15caed8_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6261a15caed8_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6261a15caed8_3 i e
example : tests check_6261a15caed8_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
