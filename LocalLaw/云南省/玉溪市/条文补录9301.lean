import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二十一条（节选）　农村厕所粪污应当按照以下模式分类处置：（一）化粪池的尾水接入农村生活污水处理系统或者乡镇污水处理设施进行处理；（二）未纳入生活污水处理系统的，通过三格式化粪池处理后，其出水可以排入农田、林地、山地等消纳吸收利用；（三）不能及时无害化处理或者资源化利用的，有关部门应当指导村民规范建设化粪池并定期组织村民清掏，确保不堵不漏。
按项核对办理要求
-/
def check_2d4b794c1475_21 : Rule :=
  ⟨"农村厕所粪污应当按照以下模式分类处置：", .duty, ["化粪池的尾水接入农村生活污水处理系统或者乡镇污水处理设施进行处理", "未纳入生活污水处理系统的，通过三格式化粪池处理后，其出水可以排入农田、林地、山地等消纳吸收利用", "不能及时无害化处理或者资源化利用的，有关部门应当指导村民规范建设化粪池并定期组织村民清掏，确保不堵不漏"]⟩
theorem rule_2d4b794c1475_21 (i : Nat) (e : Evidence) :
    review check_2d4b794c1475_21 i e = positive check_2d4b794c1475_21.mode ↔
    e.scope check_2d4b794c1475_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d4b794c1475_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d4b794c1475_21 i e
example : tests check_2d4b794c1475_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二十六条（节选）　责任人按照下列规定确定：（一）村（居）民的宅基地和居住地，村（居）民或者使用人为责任人；（二）农村承包地，承包者或者经营者为责任人；（三）村范围内的道路、沟渠、堰塘等公共区域，村（居）民委员会为责任人；（四）集市、农贸市场，管理者或者经营者为责任人；（五）景区（景点）、餐饮、娱乐、商店、广场、公共绿地等场所，管理者或者经营者为责任人；（六）村范围内的机关、企业事业单位、社会团体以及其他组织的工作、生产经营场所，该单位为责任人；（七）节庆、文体、喜庆、丧葬等活动产生的垃圾，活动组织者或者实施者为责任人；（八）施工现场，建设业主或者施工主体为责任人。
按项核对办理规定
-/
def check_2d4b794c1475_26 : Rule :=
  ⟨"责任人按照下列规定确定：", .standard, ["村（居）民的宅基地和居住地，村（居）民或者使用人为责任人", "农村承包地，承包者或者经营者为责任人", "村范围内的道路、沟渠、堰塘等公共区域，村（居）民委员会为责任人", "集市、农贸市场，管理者或者经营者为责任人", "景区（景点）、餐饮、娱乐、商店、广场、公共绿地等场所，管理者或者经营者为责任人", "村范围内的机关、企业事业单位、社会团体以及其他组织的工作、生产经营场所，该单位为责任人", "节庆、文体、喜庆、丧葬等活动产生的垃圾，活动组织者或者实施者为责任人", "施工现场，建设业主或者施工主体为责任人"]⟩
theorem rule_2d4b794c1475_26 (i : Nat) (e : Evidence) :
    review check_2d4b794c1475_26 i e = positive check_2d4b794c1475_26.mode ↔
    e.scope check_2d4b794c1475_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d4b794c1475_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d4b794c1475_26 i e
example : tests check_2d4b794c1475_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十五条（节选）　文明旅游，遵守下列行为规范：（一）爱护文物古迹、风景名胜等人文自然资源；（二）尊重当地社会风俗、文化传统和民族生活习惯；（三）遵守景区秩序，服从景区管理，爱护景区环境卫生。
按项核对办理规定
-/
def check_ebc49b155cab_15 : Rule :=
  ⟨"文明旅游，遵守下列行为规范：", .standard, ["爱护文物古迹、风景名胜等人文自然资源", "尊重当地社会风俗、文化传统和民族生活习惯", "遵守景区秩序，服从景区管理，爱护景区环境卫生"]⟩
theorem rule_ebc49b155cab_15 (i : Nat) (e : Evidence) :
    review check_ebc49b155cab_15 i e = positive check_ebc49b155cab_15.mode ↔
    e.scope check_ebc49b155cab_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ebc49b155cab_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ebc49b155cab_15 i e
example : tests check_ebc49b155cab_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十六条（节选）　文明经营，遵守下列行为规范：（一）依法经营、诚实守信、公平竞争、文明服务，履行法定和约定义务；（二）维护市场竞争秩序，不作虚假或者引人误解的宣传，不销售假冒伪劣商品和侵权商品；（三）保持经营场所门前整洁卫生，不占用经营场所门店外区域及人行道等公共区域经营；（四）依法依规摆摊设点；（五）网络交易经营者应当全面、真实、准确、及时地披露商品或者服务信息，保障消费者的知情权和选择权，不欺骗、误导消费者；（六）依法保护商业秘密和个人信息。
按项核对办理规定
-/
def check_ebc49b155cab_16 : Rule :=
  ⟨"文明经营，遵守下列行为规范：", .standard, ["依法经营、诚实守信、公平竞争、文明服务，履行法定和约定义务", "维护市场竞争秩序，不作虚假或者引人误解的宣传，不销售假冒伪劣商品和侵权商品", "保持经营场所门前整洁卫生，不占用经营场所门店外区域及人行道等公共区域经营", "依法依规摆摊设点", "网络交易经营者应当全面、真实、准确、及时地披露商品或者服务信息，保障消费者的知情权和选择权，不欺骗、误导消费者", "依法保护商业秘密和个人信息"]⟩
theorem rule_ebc49b155cab_16 (i : Nat) (e : Evidence) :
    review check_ebc49b155cab_16 i e = positive check_ebc49b155cab_16.mode ↔
    e.scope check_ebc49b155cab_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ebc49b155cab_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ebc49b155cab_16 i e
example : tests check_ebc49b155cab_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十八条（节选）　维护校园文明，遵守下列行为规范：（一）坚持立德树人，培养优良校风、教风、学风，促进文明习惯的养成；（二）遵守教师职业道德规范，不歧视、侮辱、体罚学生；（三）遵守学生守则，尊敬师长，不欺凌同学；（四）维护校园安宁，不聚众滋事，不扰乱教学秩序。
按项核对办理规定
-/
def check_ebc49b155cab_18 : Rule :=
  ⟨"维护校园文明，遵守下列行为规范：", .standard, ["坚持立德树人，培养优良校风、教风、学风，促进文明习惯的养成", "遵守教师职业道德规范，不歧视、侮辱、体罚学生", "遵守学生守则，尊敬师长，不欺凌同学", "维护校园安宁，不聚众滋事，不扰乱教学秩序"]⟩
theorem rule_ebc49b155cab_18 (i : Nat) (e : Evidence) :
    review check_ebc49b155cab_18 i e = positive check_ebc49b155cab_18.mode ↔
    e.scope check_ebc49b155cab_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ebc49b155cab_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ebc49b155cab_18 i e
example : tests check_ebc49b155cab_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第二十一条（节选）　维护乡风文明，遵守下列行为规范：（一）遵守村规民约，邻里和谐互助；（二）保持村庄和房前屋后卫生、整洁，不随意堆放土石、柴草等杂物；（三）圈养家畜家禽，及时清理畜禽粪便；（四）按照规定处理生产生活垃圾和污水。
按项核对办理规定
-/
def check_ebc49b155cab_21 : Rule :=
  ⟨"维护乡风文明，遵守下列行为规范：", .standard, ["遵守村规民约，邻里和谐互助", "保持村庄和房前屋后卫生、整洁，不随意堆放土石、柴草等杂物", "圈养家畜家禽，及时清理畜禽粪便", "按照规定处理生产生活垃圾和污水"]⟩
theorem rule_ebc49b155cab_21 (i : Nat) (e : Evidence) :
    review check_ebc49b155cab_21 i e = positive check_ebc49b155cab_21.mode ↔
    e.scope check_ebc49b155cab_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ebc49b155cab_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ebc49b155cab_21 i e
example : tests check_ebc49b155cab_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第二十五条（节选）　崇尚绿色环保、文明健康生活，倡导下列文明行为：（一）低碳生活，节约水、电、油、气等公共资源；（二）绿色出行，优先选择步行、骑车或者乘坐公共交通工具；（三）节约粮食，适量点餐、取餐，使用公筷公勺，推行分餐制；（四）分类投放垃圾，参与垃圾减量，减少垃圾生成，支持垃圾资源化利用；（五）减少使用塑料袋、一次性餐具、一次性洗浴用品；（六）参与全民健身、全民阅读等活动；（七）反对封建迷信、抵制邪教；（八）文明节俭操办婚丧祭贺等事宜。
按项核对政策支持
-/
def check_ebc49b155cab_25 : Rule :=
  ⟨"崇尚绿色环保、文明健康生活，倡导下列文明行为：", .support, ["低碳生活，节约水、电、油、气等公共资源", "绿色出行，优先选择步行、骑车或者乘坐公共交通工具", "节约粮食，适量点餐、取餐，使用公筷公勺，推行分餐制", "分类投放垃圾，参与垃圾减量，减少垃圾生成，支持垃圾资源化利用", "减少使用塑料袋、一次性餐具、一次性洗浴用品", "参与全民健身、全民阅读等活动", "反对封建迷信、抵制邪教", "文明节俭操办婚丧祭贺等事宜"]⟩
theorem rule_ebc49b155cab_25 (i : Nat) (e : Evidence) :
    review check_ebc49b155cab_25 i e = positive check_ebc49b155cab_25.mode ↔
    e.scope check_ebc49b155cab_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ebc49b155cab_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ebc49b155cab_25 i e
example : tests check_ebc49b155cab_25 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第九条（节选）　鼓励和支持利用工业遗产开展下列活动：（一）加强对工业遗产的宣传报道和传播推广，综合利用互联网、大数据、云计算等信息技术，开展工业文艺作品创作、展览、科普和爱国主义教育等活动，挖掘、诠释、展示、宣传易门铜矿工业文化价值，促进工业文化繁荣发展；（二）培育工业文化研学实践基地（营地）、科普基地、学校思政课实践教学基地，开展工业文化教育实践活动；（三）建设工业博物馆、工业文化产业园区、特色小镇、创新创业基地、影视基地、康养基地、露营地、文化体育旅游消费场所等，开发新产业、新业态、新模式；（四）开发具有生产流程体验、历史人文与科普教育、美丽乡村休闲、特色产品推广等功能的工业旅游项目和线路，打造工业旅游目的地；（五）开展工业遗产学术研究，提升工业遗产保护和利用水平；（六）其他有利于工业遗产保护和利用的活动。
按项核对政策支持
-/
def check_b6de7b4ee791_9 : Rule :=
  ⟨"鼓励和支持利用工业遗产开展下列活动：", .support, ["加强对工业遗产的宣传报道和传播推广，综合利用互联网、大数据、云计算等信息技术，开展工业文艺作品创作、展览、科普和爱国主义教育等活动，挖掘、诠释、展示、宣传易门铜矿工业文化价值，促进工业文化繁荣发展", "培育工业文化研学实践基地（营地）、科普基地、学校思政课实践教学基地，开展工业文化教育实践活动", "建设工业博物馆、工业文化产业园区、特色小镇、创新创业基地、影视基地、康养基地、露营地、文化体育旅游消费场所等，开发新产业、新业态、新模式", "开发具有生产流程体验、历史人文与科普教育、美丽乡村休闲、特色产品推广等功能的工业旅游项目和线路，打造工业旅游目的地", "开展工业遗产学术研究，提升工业遗产保护和利用水平", "其他有利于工业遗产保护和利用的活动"]⟩
theorem rule_b6de7b4ee791_9 (i : Nat) (e : Evidence) :
    review check_b6de7b4ee791_9 i e = positive check_b6de7b4ee791_9.mode ↔
    e.scope check_b6de7b4ee791_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6de7b4ee791_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6de7b4ee791_9 i e
example : tests check_b6de7b4ee791_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第二十四条（节选）　支持、鼓励单位和个人开展下列活动：（一）挖掘“礼乐名邦”、楹联等历史文化，开展文化创意、文化体验等活动；（二）传承银饰锻制、传统木构建筑维修和营造、木雕、石雕等传统手工技艺，开发、制作、展示、推广传统手工艺品和文创产品；（三）设立民俗传习馆（所），开展对洞经音乐（妙善学女子洞经音乐）、抬阁（通海高台）等非物质文化遗产的挖掘和展演；（四）开设传统手工作坊，传承以炊锅、豆末糖、甜白酒、通海酱油等为代表的特色饮食文化；（五）组织开展与名城保护相关的学术研究、实践创新、文化宣传和教育活动，挖掘、研究名城文化，推进文化交流、技术创新和专业人才培养。
按项核对政策支持
-/
def check_6b0a80e7f27c_24 : Rule :=
  ⟨"支持、鼓励单位和个人开展下列活动：", .support, ["挖掘“礼乐名邦”、楹联等历史文化，开展文化创意、文化体验等活动", "传承银饰锻制、传统木构建筑维修和营造、木雕、石雕等传统手工技艺，开发、制作、展示、推广传统手工艺品和文创产品", "设立民俗传习馆（所），开展对洞经音乐（妙善学女子洞经音乐）、抬阁（通海高台）等非物质文化遗产的挖掘和展演", "开设传统手工作坊，传承以炊锅、豆末糖、甜白酒、通海酱油等为代表的特色饮食文化", "组织开展与名城保护相关的学术研究、实践创新、文化宣传和教育活动，挖掘、研究名城文化，推进文化交流、技术创新和专业人才培养"]⟩
theorem rule_6b0a80e7f27c_24 (i : Nat) (e : Evidence) :
    review check_6b0a80e7f27c_24 i e = positive check_6b0a80e7f27c_24.mode ↔
    e.scope check_6b0a80e7f27c_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b0a80e7f27c_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6b0a80e7f27c_24 i e
example : tests check_6b0a80e7f27c_24 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二十五条（节选）　革命遗址实行保护责任人制度，并按照下列规定确定保护责任人：（一）国家所有的，其使用人或者管理人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）个人所有的，其所有人和使用人为保护责任人；（四）权属不明确的，所在地乡（镇）人民政府、街道办事处为保护责任人。
按项核对办理规定
-/
def check_5db6512e4cd0_25 : Rule :=
  ⟨"革命遗址实行保护责任人制度，并按照下列规定确定保护责任人：", .standard, ["国家所有的，其使用人或者管理人为保护责任人", "集体所有的，该集体组织为保护责任人", "个人所有的，其所有人和使用人为保护责任人", "权属不明确的，所在地乡（镇）人民政府、街道办事处为保护责任人"]⟩
theorem rule_5db6512e4cd0_25 (i : Nat) (e : Evidence) :
    review check_5db6512e4cd0_25 i e = positive check_5db6512e4cd0_25.mode ↔
    e.scope check_5db6512e4cd0_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5db6512e4cd0_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5db6512e4cd0_25 i e
example : tests check_5db6512e4cd0_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
