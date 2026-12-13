import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第五条（节选）　村民委员会、农村集体经济组织等应当在乡镇（街道）党（工）委和村党组织的领导下，做好本村实施“千万工程”工作的民主决策、推进落实和保障服务，组织引导农村居民做好实施“千万工程”相关工作。
适用语境与履行义务
-/
def check_d8a1775960fc_5 : Rule :=
  ⟨"村民委员会、农村集体经济组织等", "村民委员会、农村集体经济组织等", "", "在乡镇（街道）党（工）委和村党组织的领导下，做好本村实施“千万工程”工作的民主决策、推进落实和保障服务，组织引导农村居民做好实施“千万工程”相关工作", .duty⟩
theorem rule_d8a1775960fc_5 (e : Evidence) :
    review check_d8a1775960fc_5 e = outcome check_d8a1775960fc_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a1775960fc_5.context = .yes ∧ e.party check_d8a1775960fc_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a1775960fc_5.action = .yes ∧ qualification check_d8a1775960fc_5 e = .yes :=
  review_iff check_d8a1775960fc_5 e
example : tests check_d8a1775960fc_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第七条（节选）　实施“千万工程”工作，应当坚持和运用其蕴含的发展理念、工作方法和推进机制。
适用语境与履行义务
-/
def check_d8a1775960fc_7 : Rule :=
  ⟨"实施“千万工程”工作", "实施“千万工程”工作", "", "坚持和运用其蕴含的发展理念、工作方法和推进机制", .duty⟩
theorem rule_d8a1775960fc_7 (e : Evidence) :
    review check_d8a1775960fc_7 e = outcome check_d8a1775960fc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a1775960fc_7.context = .yes ∧ e.party check_d8a1775960fc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a1775960fc_7.action = .yes ∧ qualification check_d8a1775960fc_7 e = .yes :=
  review_iff check_d8a1775960fc_7 e
example : tests check_d8a1775960fc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第十六条（节选）　实施“千万工程”工作，应当遵循绿水青山就是金山银山理念，统筹考虑自然、人文要素，推进农村生活环境、生产环境和生态环境改善一体谋划，推动县域、片区、乡镇（街道）、村庄、庭院联动建设，建立长效管理制度，提升乡村风貌的整体性和协调性，促进人与自然和谐共生。
适用语境与履行义务
-/
def check_d8a1775960fc_16 : Rule :=
  ⟨"实施“千万工程”工作", "实施“千万工程”工作", "", "遵循绿水青山就是金山银山理念，统筹考虑自然、人文要素，推进农村生活环境、生产环境和生态环境改善一体谋划，推动县域、片区、乡镇（街道）、村庄、庭院联动建设，建立长效管理制度，提升乡村风貌的整体性和协调性，促进人与自然和谐共生", .duty⟩
theorem rule_d8a1775960fc_16 (e : Evidence) :
    review check_d8a1775960fc_16 e = outcome check_d8a1775960fc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a1775960fc_16.context = .yes ∧ e.party check_d8a1775960fc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a1775960fc_16.action = .yes ∧ qualification check_d8a1775960fc_16 e = .yes :=
  review_iff check_d8a1775960fc_16 e
example : tests check_d8a1775960fc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第三十八条（节选）　实施“千万工程”工作，应当优化城乡公共基础设施布局，推动县域公共基础设施统一规划、建设和管理，加强新型数字基础设施建设，推进城乡基本公共服务均衡可及、优质共享。
适用语境与履行义务
-/
def check_d8a1775960fc_38 : Rule :=
  ⟨"实施“千万工程”工作", "实施“千万工程”工作", "", "优化城乡公共基础设施布局，推动县域公共基础设施统一规划、建设和管理，加强新型数字基础设施建设，推进城乡基本公共服务均衡可及、优质共享", .duty⟩
theorem rule_d8a1775960fc_38 (e : Evidence) :
    review check_d8a1775960fc_38 e = outcome check_d8a1775960fc_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a1775960fc_38.context = .yes ∧ e.party check_d8a1775960fc_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a1775960fc_38.action = .yes ∧ qualification check_d8a1775960fc_38 e = .yes :=
  review_iff check_d8a1775960fc_38 e
example : tests check_d8a1775960fc_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第四十七条（节选）　实施“千万工程”工作，应当践行社会主义核心价值观，加强农村精神文明建设，健全乡村公共文化服务体系，丰富乡村文化活动，发展乡村文化产业，培育具有地域特色的乡村文化品牌，促进乡村优秀传统文化与现代文明要素有机结合、创新发展。
适用语境与履行义务
-/
def check_d8a1775960fc_47 : Rule :=
  ⟨"实施“千万工程”工作", "实施“千万工程”工作", "", "践行社会主义核心价值观，加强农村精神文明建设，健全乡村公共文化服务体系，丰富乡村文化活动，发展乡村文化产业，培育具有地域特色的乡村文化品牌，促进乡村优秀传统文化与现代文明要素有机结合、创新发展", .duty⟩
theorem rule_d8a1775960fc_47 (e : Evidence) :
    review check_d8a1775960fc_47 e = outcome check_d8a1775960fc_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a1775960fc_47.context = .yes ∧ e.party check_d8a1775960fc_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a1775960fc_47.action = .yes ∧ qualification check_d8a1775960fc_47 e = .yes :=
  review_iff check_d8a1775960fc_47 e
example : tests check_d8a1775960fc_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第五十二条（节选）　实施“千万工程”工作，应当完善自治、法治、德治相结合的乡村社会治理体系，构建网格化管理、精细化服务、信息化支撑、开放共享的基层治理平台，提高乡村治理社会化、法治化、智能化、专业化水平。
适用语境与履行义务
-/
def check_d8a1775960fc_52 : Rule :=
  ⟨"实施“千万工程”工作", "实施“千万工程”工作", "", "完善自治、法治、德治相结合的乡村社会治理体系，构建网格化管理、精细化服务、信息化支撑、开放共享的基层治理平台，提高乡村治理社会化、法治化、智能化、专业化水平", .duty⟩
theorem rule_d8a1775960fc_52 (e : Evidence) :
    review check_d8a1775960fc_52 e = outcome check_d8a1775960fc_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a1775960fc_52.context = .yes ∧ e.party check_d8a1775960fc_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a1775960fc_52.action = .yes ∧ qualification check_d8a1775960fc_52 e = .yes :=
  review_iff check_d8a1775960fc_52 e
example : tests check_d8a1775960fc_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三十一条（节选）　对生产者专门用于生产本条例第八条第（二）项规定的产品的原辅材料、包装物、生产工具，应当予以没收。
适用语境与履行义务
-/
def check_1987789056d3_31 : Rule :=
  ⟨"对生产者专门用于生产本条例第八条第（二）项规定的产品的原辅材料、包装物、生产工具", "对生产者专门用于生产本条例第八条第（二）项规定的产品的原辅材料、包装物、生产工具", "", "予以没收", .duty⟩
theorem rule_1987789056d3_31 (e : Evidence) :
    review check_1987789056d3_31 e = outcome check_1987789056d3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1987789056d3_31.context = .yes ∧ e.party check_1987789056d3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1987789056d3_31.action = .yes ∧ qualification check_1987789056d3_31 e = .yes :=
  review_iff check_1987789056d3_31 e
example : tests check_1987789056d3_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第二十一条（节选）　实施避孕节育手术，应当保证受术者的安全。
适用语境与履行义务
-/
def check_d62b7261030a_21 : Rule :=
  ⟨"实施避孕节育手术", "实施避孕节育手术", "", "保证受术者的安全", .duty⟩
theorem rule_d62b7261030a_21 (e : Evidence) :
    review check_d62b7261030a_21 e = outcome check_d62b7261030a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d62b7261030a_21.context = .yes ∧ e.party check_d62b7261030a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d62b7261030a_21.action = .yes ∧ qualification check_d62b7261030a_21 e = .yes :=
  review_iff check_d62b7261030a_21 e
example : tests check_d62b7261030a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第十七条（节选）　散装水泥、预拌混凝土和预拌砂浆专用车辆应当安装符合国家标准的卫星定位系统，配备右转弯和倒车的安全提醒设备或者可视设备。
适用语境与履行义务
-/
def check_dfafabc849dc_17 : Rule :=
  ⟨"散装水泥、预拌混凝土和预拌砂浆专用车辆", "散装水泥、预拌混凝土和预拌砂浆专用车辆", "", "安装符合国家标准的卫星定位系统，配备右转弯和倒车的安全提醒设备或者可视设备", .duty⟩
theorem rule_dfafabc849dc_17 (e : Evidence) :
    review check_dfafabc849dc_17 e = outcome check_dfafabc849dc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfafabc849dc_17.context = .yes ∧ e.party check_dfafabc849dc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfafabc849dc_17.action = .yes ∧ qualification check_dfafabc849dc_17 e = .yes :=
  review_iff check_dfafabc849dc_17 e
example : tests check_dfafabc849dc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第二十八条（节选）　从事国民体质测定的单位，应当具备国家规定的条件。
适用语境与履行义务
-/
def check_b7d210d21da6_28 : Rule :=
  ⟨"从事国民体质测定的单位", "从事国民体质测定的单位", "", "具备国家规定的条件", .duty⟩
theorem rule_b7d210d21da6_28 (e : Evidence) :
    review check_b7d210d21da6_28 e = outcome check_b7d210d21da6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d210d21da6_28.context = .yes ∧ e.party check_b7d210d21da6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d210d21da6_28.action = .yes ∧ qualification check_b7d210d21da6_28 e = .yes :=
  review_iff check_b7d210d21da6_28 e
example : tests check_b7d210d21da6_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十四条（节选）　国家机关决定将信息主体列入严重失信名单的，应当制作决定书。
适用语境与履行义务
-/
def check_9254a041d75b_24 : Rule :=
  ⟨"国家机关决定将信息主体列入严重失信名单的", "国家机关决定将信息主体列入严重失信名单的", "", "制作决定书", .duty⟩
theorem rule_9254a041d75b_24 (e : Evidence) :
    review check_9254a041d75b_24 e = outcome check_9254a041d75b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9254a041d75b_24.context = .yes ∧ e.party check_9254a041d75b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9254a041d75b_24.action = .yes ∧ qualification check_9254a041d75b_24 e = .yes :=
  review_iff check_9254a041d75b_24 e
example : tests check_9254a041d75b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第三十四条（节选）　鼓励逐步提高大病保险资金支付比例，统筹地区可以根据当地实际提高生活困难家庭成员等的大病保险待遇。
适用语境与选择办理
-/
def check_52971fd3a364_34 : Rule :=
  ⟨"鼓励逐步提高大病保险资金支付比例", "统筹地区", "", "根据当地实际提高生活困难家庭成员等的大病保险待遇", .choice⟩
theorem rule_52971fd3a364_34 (e : Evidence) :
    review check_52971fd3a364_34 e = outcome check_52971fd3a364_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_52971fd3a364_34.context = .yes ∧ e.party check_52971fd3a364_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52971fd3a364_34.action = .yes ∧ qualification check_52971fd3a364_34 e = .yes :=
  review_iff check_52971fd3a364_34 e
example : tests check_52971fd3a364_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第二十四条（节选）　选区可以划分若干选民小组。
适用语境与选择办理
-/
def check_9ec180083ac7_24 : Rule :=
  ⟨"选区", "选区", "", "划分若干选民小组", .choice⟩
theorem rule_9ec180083ac7_24 (e : Evidence) :
    review check_9ec180083ac7_24 e = outcome check_9ec180083ac7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ec180083ac7_24.context = .yes ∧ e.party check_9ec180083ac7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ec180083ac7_24.action = .yes ∧ qualification check_9ec180083ac7_24 e = .yes :=
  review_iff check_9ec180083ac7_24 e
example : tests check_9ec180083ac7_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第十六条（节选）　经营者不得编造、传播或者指使他人编造、传播虚假信息或者误导性信息，对竞争对手的商品质量、商品价格、交易条件、企业形象、生产经营状况以及竞争对手法定代表人、控股股东、实际控制人、董事、监事或者高级管理人员的健康状况、信用状况、能力、品质等进行诋毁，损害竞争对手的商业信誉、商品声誉。
适用语境与禁止行为
-/
def check_72fef06329bb_16 : Rule :=
  ⟨"经营者", "经营者", "", "编造、传播或者指使他人编造、传播虚假信息或者误导性信息，对竞争对手的商品质量、商品价格、交易条件、企业形象、生产经营状况以及竞争对手法定代表人、控股股东、实际控制人、董事、监事或者高级管理人员的健康状况、信用状况、能力、品质等进行诋毁，损害竞争对手的商业信誉、商品声誉", .ban⟩
theorem rule_72fef06329bb_16 (e : Evidence) :
    review check_72fef06329bb_16 e = outcome check_72fef06329bb_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_72fef06329bb_16.context = .yes ∧ e.party check_72fef06329bb_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72fef06329bb_16.action = .yes ∧ qualification check_72fef06329bb_16 e = .yes :=
  review_iff check_72fef06329bb_16 e
example : tests check_72fef06329bb_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第六条（节选）　村（居）民委员会以及从事港口码头经营、船舶拆解、固体废物处理、成品油经营的单位应当配合做好反走私综合治理工作。
适用语境与履行义务
-/
def check_c5e39e511937_6 : Rule :=
  ⟨"村（居）民委员会以及从事港口码头经营、船舶拆解、固体废物处理、成品油经营的单位", "村（居）民委员会以及从事港口码头经营、船舶拆解、固体废物处理、成品油经营的单位", "", "配合做好反走私综合治理工作", .duty⟩
theorem rule_c5e39e511937_6 (e : Evidence) :
    review check_c5e39e511937_6 e = outcome check_c5e39e511937_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5e39e511937_6.context = .yes ∧ e.party check_c5e39e511937_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5e39e511937_6.action = .yes ∧ qualification check_c5e39e511937_6 e = .yes :=
  review_iff check_c5e39e511937_6 e
example : tests check_c5e39e511937_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第三条（节选）　哲学社会科学工作应当以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，坚持为人民服务、为社会主义服务方向和百花齐放、百家争鸣方针，坚持围绕中心、服务大局，立足浙江、彰显特色，与时俱进、守正创新，为构建中国特色哲学社会科学学科体系、学术体系、话语体系作出浙江贡献。
适用语境与履行义务
-/
def check_847150fa57fb_3 : Rule :=
  ⟨"哲学社会科学工作", "哲学社会科学工作", "", "以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，坚持为人民服务、为社会主义服务方向和百花齐放、百家争鸣方针，坚持围绕中心、服务大局，立足浙江、彰显特色，与时俱进、守正创新，为构建中国特色哲学社会科学学科体系、学术体系、话语体系作出浙江贡献", .duty⟩
theorem rule_847150fa57fb_3 (e : Evidence) :
    review check_847150fa57fb_3 e = outcome check_847150fa57fb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_847150fa57fb_3.context = .yes ∧ e.party check_847150fa57fb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847150fa57fb_3.action = .yes ∧ qualification check_847150fa57fb_3 e = .yes :=
  review_iff check_847150fa57fb_3 e
example : tests check_847150fa57fb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第四条（节选）　任何单位和个人都应当增强生态环境保护意识，履行生态环境保护义务，采取有效措施，减少固体废物产生量，促进固体废物综合利用，降低固体废物危害性，防止或者减少固体废物污染，对所造成的污染依法承担责任。
适用语境与履行义务
-/
def check_309bb9be6370_4 : Rule :=
  ⟨"任何单位和个人都", "任何单位和个人都", "", "增强生态环境保护意识，履行生态环境保护义务，采取有效措施，减少固体废物产生量，促进固体废物综合利用，降低固体废物危害性，防止或者减少固体废物污染，对所造成的污染依法承担责任", .duty⟩
theorem rule_309bb9be6370_4 (e : Evidence) :
    review check_309bb9be6370_4 e = outcome check_309bb9be6370_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_309bb9be6370_4.context = .yes ∧ e.party check_309bb9be6370_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_309bb9be6370_4.action = .yes ∧ qualification check_309bb9be6370_4 e = .yes :=
  review_iff check_309bb9be6370_4 e
example : tests check_309bb9be6370_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第二十八条（节选）　各级人民政府及有关部门应当根据永久基本农田、生态保护红线、城镇开发边界的严格管控要求，加强对耕地和永久基本农田、生态保护区、生态控制区、城镇重要功能区、重大基础设施廊道、地质灾害防治区、洪涝灾害风险控制区、重要历史文化资源保护区、城乡风貌控制区、海洋功能区等空间区域的具体管控，并依据国土空间规划实施区内空间的优化和融合。
适用语境与履行义务
-/
def check_60cad60d0f0b_28 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "根据永久基本农田、生态保护红线、城镇开发边界的严格管控要求，加强对耕地和永久基本农田、生态保护区、生态控制区、城镇重要功能区、重大基础设施廊道、地质灾害防治区、洪涝灾害风险控制区、重要历史文化资源保护区、城乡风貌控制区、海洋功能区等空间区域的具体管控，并依据国土空间规划实施区内空间的优化和融合", .duty⟩
theorem rule_60cad60d0f0b_28 (e : Evidence) :
    review check_60cad60d0f0b_28 e = outcome check_60cad60d0f0b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_60cad60d0f0b_28.context = .yes ∧ e.party check_60cad60d0f0b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60cad60d0f0b_28.action = .yes ∧ qualification check_60cad60d0f0b_28 e = .yes :=
  review_iff check_60cad60d0f0b_28 e
example : tests check_60cad60d0f0b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第十五条（节选）　对被征收房屋价值的补偿，不得低于房屋征收决定公告之日被征收房屋类似房地产的市场价格。
适用语境与禁止行为
-/
def check_384a6841e707_15 : Rule :=
  ⟨"对被征收房屋价值的补偿", "对被征收房屋价值的补偿", "", "低于房屋征收决定公告之日被征收房屋类似房地产的市场价格", .ban⟩
theorem rule_384a6841e707_15 (e : Evidence) :
    review check_384a6841e707_15 e = outcome check_384a6841e707_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_384a6841e707_15.context = .yes ∧ e.party check_384a6841e707_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_384a6841e707_15.action = .yes ∧ qualification check_384a6841e707_15 e = .yes :=
  review_iff check_384a6841e707_15 e
example : tests check_384a6841e707_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第二十八条（节选）　对长期在偏远地区、条件艰苦地区工作的幼儿园教师，在技术职称评定、福利待遇等方面应当予以照顾。
适用语境与履行义务
-/
def check_0c1cdcfae74b_28 : Rule :=
  ⟨"对长期在偏远地区、条件艰苦地区工作的幼儿园教师", "在技术职称评定、福利待遇等方面", "", "予以照顾", .duty⟩
theorem rule_0c1cdcfae74b_28 (e : Evidence) :
    review check_0c1cdcfae74b_28 e = outcome check_0c1cdcfae74b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c1cdcfae74b_28.context = .yes ∧ e.party check_0c1cdcfae74b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c1cdcfae74b_28.action = .yes ∧ qualification check_0c1cdcfae74b_28 e = .yes :=
  review_iff check_0c1cdcfae74b_28 e
example : tests check_0c1cdcfae74b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_b5167ffa0dff_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_b5167ffa0dff_3 (e : Evidence) :
    review check_b5167ffa0dff_3 e = outcome check_b5167ffa0dff_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5167ffa0dff_3.context = .yes ∧ e.party check_b5167ffa0dff_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5167ffa0dff_3.action = .yes ∧ qualification check_b5167ffa0dff_3 e = .yes :=
  review_iff check_b5167ffa0dff_3 e
example : tests check_b5167ffa0dff_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第十九条（节选）　承包林地或者通过招标、拍卖、公开协商等方式取得承包地的，该承包人死亡，在承包期内，其继承人可以继续承包。
适用语境与选择办理
-/
def check_368ae3638870_19 : Rule :=
  ⟨"承包林地或者通过招标、拍卖、公开协商等方式取得承包地的，该承包人死亡，在承包期内", "其继承人", "", "继续承包", .choice⟩
theorem rule_368ae3638870_19 (e : Evidence) :
    review check_368ae3638870_19 e = outcome check_368ae3638870_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_368ae3638870_19.context = .yes ∧ e.party check_368ae3638870_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_368ae3638870_19.action = .yes ∧ qualification check_368ae3638870_19 e = .yes :=
  review_iff check_368ae3638870_19 e
example : tests check_368ae3638870_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十一条（节选）　职工依法向人民法院提起诉讼的，工会应当给予支持和帮助。
适用语境与履行义务
-/
def check_685ed0246023_21 : Rule :=
  ⟨"职工依法向人民法院提起诉讼的", "工会", "", "给予支持和帮助", .duty⟩
theorem rule_685ed0246023_21 (e : Evidence) :
    review check_685ed0246023_21 e = outcome check_685ed0246023_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_685ed0246023_21.context = .yes ∧ e.party check_685ed0246023_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685ed0246023_21.action = .yes ∧ qualification check_685ed0246023_21 e = .yes :=
  review_iff check_685ed0246023_21 e
example : tests check_685ed0246023_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十二条（节选）　归侨可以凭省侨务主管部门颁发的《归侨证》，侨眷凭其户口所在地的县级以上人民政府侨务主管部门出具的侨眷证明，提出出境探亲访友申请。
适用语境与选择办理
-/
def check_964c4b0f9b44_22 : Rule :=
  ⟨"归侨", "归侨", "", "凭省侨务主管部门颁发的《归侨证》，侨眷凭其户口所在地的县级以上人民政府侨务主管部门出具的侨眷证明，提出出境探亲访友申请", .choice⟩
theorem rule_964c4b0f9b44_22 (e : Evidence) :
    review check_964c4b0f9b44_22 e = outcome check_964c4b0f9b44_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_964c4b0f9b44_22.context = .yes ∧ e.party check_964c4b0f9b44_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_964c4b0f9b44_22.action = .yes ∧ qualification check_964c4b0f9b44_22 e = .yes :=
  review_iff check_964c4b0f9b44_22 e
example : tests check_964c4b0f9b44_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第七条（节选）　经营者及其工作人员应当依法履行保护消费者个人信息的义务。
限定方式与履行义务
-/
def check_6e24f15f4f76_7 : Rule :=
  ⟨"经营者及其工作人员", "经营者及其工作人员", "依法", "履行保护消费者个人信息的义务", .duty⟩
theorem rule_6e24f15f4f76_7 (e : Evidence) :
    review check_6e24f15f4f76_7 e = outcome check_6e24f15f4f76_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e24f15f4f76_7.context = .yes ∧ e.party check_6e24f15f4f76_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e24f15f4f76_7.action = .yes ∧ qualification check_6e24f15f4f76_7 e = .yes :=
  review_iff check_6e24f15f4f76_7 e
example : tests check_6e24f15f4f76_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第十三条（节选）　机动车所有人或者管理人应当保持行驶记录仪的正常运行。
适用语境与履行义务
-/
def check_8466f6c8c5a3_13 : Rule :=
  ⟨"机动车所有人或者管理人", "机动车所有人或者管理人", "", "保持行驶记录仪的正常运行", .duty⟩
theorem rule_8466f6c8c5a3_13 (e : Evidence) :
    review check_8466f6c8c5a3_13 e = outcome check_8466f6c8c5a3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_13.context = .yes ∧ e.party check_8466f6c8c5a3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_13.action = .yes ∧ qualification check_8466f6c8c5a3_13 e = .yes :=
  review_iff check_8466f6c8c5a3_13 e
example : tests check_8466f6c8c5a3_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第十五条（节选）　特种车辆使用凭证应当随车携带。
适用语境与履行义务
-/
def check_8466f6c8c5a3_15 : Rule :=
  ⟨"特种车辆使用凭证", "特种车辆使用凭证", "", "随车携带", .duty⟩
theorem rule_8466f6c8c5a3_15 (e : Evidence) :
    review check_8466f6c8c5a3_15 e = outcome check_8466f6c8c5a3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_15.context = .yes ∧ e.party check_8466f6c8c5a3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_15.action = .yes ∧ qualification check_8466f6c8c5a3_15 e = .yes :=
  review_iff check_8466f6c8c5a3_15 e
example : tests check_8466f6c8c5a3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第三十五条（节选）　其他任何单位和个人不得设置、占用、撤除道路停车泊位。
适用语境与禁止行为
-/
def check_8466f6c8c5a3_35 : Rule :=
  ⟨"其他任何单位和个人", "其他任何单位和个人", "", "设置、占用、撤除道路停车泊位", .ban⟩
theorem rule_8466f6c8c5a3_35 (e : Evidence) :
    review check_8466f6c8c5a3_35 e = outcome check_8466f6c8c5a3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_35.context = .yes ∧ e.party check_8466f6c8c5a3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_35.action = .yes ∧ qualification check_8466f6c8c5a3_35 e = .yes :=
  review_iff check_8466f6c8c5a3_35 e
example : tests check_8466f6c8c5a3_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第四十三条（节选）　机动车在道路上行驶不得超过限速标志、标线标明的速度。
适用语境与禁止行为
-/
def check_8466f6c8c5a3_43 : Rule :=
  ⟨"机动车在道路上行驶", "机动车在道路上行驶", "", "超过限速标志、标线标明的速度", .ban⟩
theorem rule_8466f6c8c5a3_43 (e : Evidence) :
    review check_8466f6c8c5a3_43 e = outcome check_8466f6c8c5a3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_43.context = .yes ∧ e.party check_8466f6c8c5a3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_43.action = .yes ∧ qualification check_8466f6c8c5a3_43 e = .yes :=
  review_iff check_8466f6c8c5a3_43 e
example : tests check_8466f6c8c5a3_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第九条（节选）　未取得施工许可证，业主不得指令施工。
适用语境与禁止行为
-/
def check_f1f575bc8621_9 : Rule :=
  ⟨"未取得施工许可证", "业主", "", "指令施工", .ban⟩
theorem rule_f1f575bc8621_9 (e : Evidence) :
    review check_f1f575bc8621_9 e = outcome check_f1f575bc8621_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1f575bc8621_9.context = .yes ∧ e.party check_f1f575bc8621_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1f575bc8621_9.action = .yes ∧ qualification check_f1f575bc8621_9 e = .yes :=
  review_iff check_f1f575bc8621_9 e
example : tests check_f1f575bc8621_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三十三条（节选）　建设工程的业主和使用者，有权就建设工程质量缺陷向工程质量监督管理部门或有关社会监督机构投诉，接到投诉的单位应及时调查处理。
适用语境与行使权利
-/
def check_8ef5f872e704_33 : Rule :=
  ⟨"建设工程的业主和使用者", "建设工程的业主和使用者", "", "就建设工程质量缺陷向工程质量监督管理部门或有关社会监督机构投诉，接到投诉的单位应及时调查处理", .right⟩
theorem rule_8ef5f872e704_33 (e : Evidence) :
    review check_8ef5f872e704_33 e = outcome check_8ef5f872e704_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ef5f872e704_33.context = .yes ∧ e.party check_8ef5f872e704_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ef5f872e704_33.action = .yes ∧ qualification check_8ef5f872e704_33 e = .yes :=
  review_iff check_8ef5f872e704_33 e
example : tests check_8ef5f872e704_33 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第五十六条（节选）　处理结果应当以适当方式告知相关单位和人员。
适用语境与履行义务
-/
def check_ccccba7c81f0_56 : Rule :=
  ⟨"处理结果", "处理结果", "", "以适当方式告知相关单位和人员", .duty⟩
theorem rule_ccccba7c81f0_56 (e : Evidence) :
    review check_ccccba7c81f0_56 e = outcome check_ccccba7c81f0_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccccba7c81f0_56.context = .yes ∧ e.party check_ccccba7c81f0_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccccba7c81f0_56.action = .yes ∧ qualification check_ccccba7c81f0_56 e = .yes :=
  review_iff check_ccccba7c81f0_56 e
example : tests check_ccccba7c81f0_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第二条（节选）　在本省行政区域以及国家规定由本省管辖的海域（以下统称管辖区域）内从事气象探测、预报、服务和气象信息传播、气象灾害防御、气候资源开发利用、气象科学技术研究等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_7934e130489a_2 : Rule :=
  ⟨"在本省行政区域以及国家规定由本省管辖的海域（以下统称管辖区域）内从事气象探测、预报、服务和气象信息传播、气象灾害防御、气候资源开发利用、气象科学技术研究等活动", "在本省行政区域以及国家规定由本省管辖的海域（以下统称管辖区域）内从事气象探测、预报、服务和气象信息传播、气象灾害防御、气候资源开发利用、气象科学技术研究等活动", "", "遵守本条例", .duty⟩
theorem rule_7934e130489a_2 (e : Evidence) :
    review check_7934e130489a_2 e = outcome check_7934e130489a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_7934e130489a_2.context = .yes ∧ e.party check_7934e130489a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7934e130489a_2.action = .yes ∧ qualification check_7934e130489a_2 e = .yes :=
  review_iff check_7934e130489a_2 e
example : tests check_7934e130489a_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第十九条（节选）　依法划定的保护区应当向社会公布。
适用语境与履行义务
-/
def check_f995474ca4e9_19 : Rule :=
  ⟨"依法划定的保护区", "依法划定的保护区", "", "向社会公布", .duty⟩
theorem rule_f995474ca4e9_19 (e : Evidence) :
    review check_f995474ca4e9_19 e = outcome check_f995474ca4e9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f995474ca4e9_19.context = .yes ∧ e.party check_f995474ca4e9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f995474ca4e9_19.action = .yes ∧ qualification check_f995474ca4e9_19 e = .yes :=
  review_iff check_f995474ca4e9_19 e
example : tests check_f995474ca4e9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第十三条（节选）　海域使用权期限不得超过海域使用管理法和国家规定的最高期限。
适用语境与禁止行为
-/
def check_9f30a973ea2c_13 : Rule :=
  ⟨"海域使用权期限", "海域使用权期限", "", "超过海域使用管理法和国家规定的最高期限", .ban⟩
theorem rule_9f30a973ea2c_13 (e : Evidence) :
    review check_9f30a973ea2c_13 e = outcome check_9f30a973ea2c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f30a973ea2c_13.context = .yes ∧ e.party check_9f30a973ea2c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f30a973ea2c_13.action = .yes ∧ qualification check_9f30a973ea2c_13 e = .yes :=
  review_iff check_9f30a973ea2c_13 e
example : tests check_9f30a973ea2c_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四十四条（节选）　县级以上人民政府渔业行政主管部门可以根据需要，采取封涂护苗、封岩礁护贝等保护措施。
适用语境与选择办理
-/
def check_1ff1733f35b3_44 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "县级以上人民政府渔业行政主管部门", "", "根据需要，采取封涂护苗、封岩礁护贝等保护措施", .choice⟩
theorem rule_1ff1733f35b3_44 (e : Evidence) :
    review check_1ff1733f35b3_44 e = outcome check_1ff1733f35b3_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff1733f35b3_44.context = .yes ∧ e.party check_1ff1733f35b3_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff1733f35b3_44.action = .yes ∧ qualification check_1ff1733f35b3_44 e = .yes :=
  review_iff check_1ff1733f35b3_44 e
example : tests check_1ff1733f35b3_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第十一条（节选）　地方储备粮承储企业应当优先与粮食生产功能区的粮食生产主体签订粮食订单，用于地方储备粮轮换补库。
适用语境与履行义务
-/
def check_eb63b04da706_11 : Rule :=
  ⟨"地方储备粮承储企业", "地方储备粮承储企业", "", "优先与粮食生产功能区的粮食生产主体签订粮食订单，用于地方储备粮轮换补库", .duty⟩
theorem rule_eb63b04da706_11 (e : Evidence) :
    review check_eb63b04da706_11 e = outcome check_eb63b04da706_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb63b04da706_11.context = .yes ∧ e.party check_eb63b04da706_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb63b04da706_11.action = .yes ∧ qualification check_eb63b04da706_11 e = .yes :=
  review_iff check_eb63b04da706_11 e
example : tests check_eb63b04da706_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第三十八条（节选）　为红十字事业发展做出较大贡献的个人，本人或者其家庭生活遇到困难时，红十字会可以在同等条件下优先给予人道救助。
适用语境与选择办理
-/
def check_2f95ac4c9517_38 : Rule :=
  ⟨"为红十字事业发展做出较大贡献的个人，本人或者其家庭生活遇到困难时", "红十字会", "", "在同等条件下优先给予人道救助", .choice⟩
theorem rule_2f95ac4c9517_38 (e : Evidence) :
    review check_2f95ac4c9517_38 e = outcome check_2f95ac4c9517_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f95ac4c9517_38.context = .yes ∧ e.party check_2f95ac4c9517_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f95ac4c9517_38.action = .yes ∧ qualification check_2f95ac4c9517_38 e = .yes :=
  review_iff check_2f95ac4c9517_38 e
example : tests check_2f95ac4c9517_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第四十二条（节选）　道路运输经营者安全评价未达到规定等级的，在评价周期内不得新增运力或者扩大经营范围。
适用语境与禁止行为
-/
def check_d5b278273081_42 : Rule :=
  ⟨"道路运输经营者安全评价未达到规定等级的", "在评价周期内", "", "新增运力或者扩大经营范围", .ban⟩
theorem rule_d5b278273081_42 (e : Evidence) :
    review check_d5b278273081_42 e = outcome check_d5b278273081_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5b278273081_42.context = .yes ∧ e.party check_d5b278273081_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5b278273081_42.action = .yes ∧ qualification check_d5b278273081_42 e = .yes :=
  review_iff check_d5b278273081_42 e
example : tests check_d5b278273081_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第八条（节选）　示范区建设应当坚持社会主义基本经济制度，立足新发展阶段、贯彻新发展理念、构建新发展格局，着力转变发展方式、优化经济结构、转换增长动力，培育和发展新质生产力，落实长三角一体化发展、长江经济带发展等国家战略，推动数字经济创新提质、营商环境优化提升、对外开放提能升级，促进经济高质量发展，夯实共同富裕物质基础。
适用语境与履行义务
-/
def check_968e59c30dc9_8 : Rule :=
  ⟨"示范区建设", "示范区建设", "", "坚持社会主义基本经济制度，立足新发展阶段、贯彻新发展理念、构建新发展格局，着力转变发展方式、优化经济结构、转换增长动力，培育和发展新质生产力，落实长三角一体化发展、长江经济带发展等国家战略，推动数字经济创新提质、营商环境优化提升、对外开放提能升级，促进经济高质量发展，夯实共同富裕物质基础", .duty⟩
theorem rule_968e59c30dc9_8 (e : Evidence) :
    review check_968e59c30dc9_8 e = outcome check_968e59c30dc9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_968e59c30dc9_8.context = .yes ∧ e.party check_968e59c30dc9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968e59c30dc9_8.action = .yes ∧ qualification check_968e59c30dc9_8 e = .yes :=
  review_iff check_968e59c30dc9_8 e
example : tests check_968e59c30dc9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第五十二条（节选）　示范区建设应当以社会主义核心价值观为引领，发展以浙江精神为主题的社会主义先进文化，弘扬以红色根脉为核心的革命文化，保护和传承宋韵文化、阳明文化、和合文化等具有浙江辨识度的优秀传统文化，厚植共同富裕价值理念，推进文化自信自强，促进思想道德素质、科学文化素质全面提升，推动精神富有和人的全面发展。
适用语境与履行义务
-/
def check_968e59c30dc9_52 : Rule :=
  ⟨"示范区建设", "示范区建设", "", "以社会主义核心价值观为引领，发展以浙江精神为主题的社会主义先进文化，弘扬以红色根脉为核心的革命文化，保护和传承宋韵文化、阳明文化、和合文化等具有浙江辨识度的优秀传统文化，厚植共同富裕价值理念，推进文化自信自强，促进思想道德素质、科学文化素质全面提升，推动精神富有和人的全面发展", .duty⟩
theorem rule_968e59c30dc9_52 (e : Evidence) :
    review check_968e59c30dc9_52 e = outcome check_968e59c30dc9_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_968e59c30dc9_52.context = .yes ∧ e.party check_968e59c30dc9_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968e59c30dc9_52.action = .yes ∧ qualification check_968e59c30dc9_52 e = .yes :=
  review_iff check_968e59c30dc9_52 e
example : tests check_968e59c30dc9_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
