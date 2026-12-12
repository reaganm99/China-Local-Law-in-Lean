import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十七条（节选）　省人民政府、成都市人民政府、眉山市人民政府应当支持天府新区加快推动铁路、高速公路、市域快速路等重大交通项目建设，加快形成城市轨道交通、城市公交、慢行系统三网融合的城市低碳公共交通体系，构建综合立体交通格局，提升国际门户枢纽功能。
并列四项任务
-/
def check_58ca21d3338a_17 : Rule := ⟨"省人民政府、成都市人民政府、眉山市人民政府", "支持天府新区加快推动铁路、高速公路、市域快速路等重大交通项目建设", "加快形成城市轨道交通、城市公交、慢行系统三网融合的城市低碳公共交通体系", ["构建综合立体交通格局", "提升国际门户枢纽功能"]⟩
theorem rule_58ca21d3338a_17 (x : Record) :
    review check_58ca21d3338a_17 x = .missing ↔ gap check_58ca21d3338a_17 x :=
  missing_iff check_58ca21d3338a_17 x
example : tests check_58ca21d3338a_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十二条（节选）　省人民政府、成都市人民政府、眉山市人民政府及其有关部门应当支持天府新区开展国家气候投融资试点，支持省级气候投融资综合服务平台等绿色金融服务机构落户天府新区。
并列两项任务
-/
def check_58ca21d3338a_42 : Rule := ⟨"省人民政府、成都市人民政府、眉山市人民政府及其有关部门", "支持天府新区开展国家气候投融资试点", "支持省级气候投融资综合服务平台等绿色金融服务机构落户天府新区", []⟩
theorem rule_58ca21d3338a_42 (x : Record) :
    review check_58ca21d3338a_42 x = .missing ↔ gap check_58ca21d3338a_42 x :=
  missing_iff check_58ca21d3338a_42 x
example : tests check_58ca21d3338a_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十五条（节选）　省人民政府、成都市人民政府及其有关部门应当支持天府新区在人才引进使用等方面先行先试，支持建立与人才引进需求相适应的积分落户区域加分管理制度、住房保障机制。
并列两项任务
-/
def check_58ca21d3338a_45 : Rule := ⟨"省人民政府、成都市人民政府及其有关部门", "支持天府新区在人才引进使用等方面先行先试", "支持建立与人才引进需求相适应的积分落户区域加分管理制度、住房保障机制", []⟩
theorem rule_58ca21d3338a_45 (x : Record) :
    review check_58ca21d3338a_45 x = .missing ↔ gap check_58ca21d3338a_45 x :=
  missing_iff check_58ca21d3338a_45 x
example : tests check_58ca21d3338a_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十六条（节选）　省人民政府及其有关部门应当支持天府新区创新办学体制机制，探索公办、公益性学位供给新模式。
并列两项任务
-/
def check_58ca21d3338a_46 : Rule := ⟨"省人民政府及其有关部门", "支持天府新区创新办学体制机制", "探索公办、公益性学位供给新模式", []⟩
theorem rule_58ca21d3338a_46 (x : Record) :
    review check_58ca21d3338a_46 x = .missing ↔ gap check_58ca21d3338a_46 x :=
  missing_iff check_58ca21d3338a_46 x
example : tests check_58ca21d3338a_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十七条（节选）　县级以上地方各级人民政府主管中小企业促进工作的部门应当安排资金，组织实施中小企业经营管理、专精特新发展以及中小企业公共服务等方面的培训。
并列两项任务
-/
def check_34ba5e16deec_47 : Rule := ⟨"县级以上地方各级人民政府主管中小企业促进工作的部门", "安排资金", "组织实施中小企业经营管理、专精特新发展以及中小企业公共服务等方面的培训", []⟩
theorem rule_34ba5e16deec_47 (x : Record) :
    review check_34ba5e16deec_47 x = .missing ↔ gap check_34ba5e16deec_47 x :=
  missing_iff check_34ba5e16deec_47 x
example : tests check_34ba5e16deec_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第四十三条（节选）　地方各级人民政府、有关部门和单位应当引导、支持法律服务机构和法律服务人员依法向农户提供公共法律服务，防范化解农村土地承包经营纠纷。
并列两项任务
-/
def check_80fe59cdfa5f_43 : Rule := ⟨"地方各级人民政府、有关部门和单位", "引导、支持法律服务机构和法律服务人员依法向农户提供公共法律服务", "防范化解农村土地承包经营纠纷", []⟩
theorem rule_80fe59cdfa5f_43 (x : Record) :
    review check_80fe59cdfa5f_43 x = .missing ↔ gap check_80fe59cdfa5f_43 x :=
  missing_iff check_80fe59cdfa5f_43 x
example : tests check_80fe59cdfa5f_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第二十四条（节选）　县级以上地方人民政府商务、教育、农业农村、林业草原、粮食和储备等主管部门和供销合作社等组织应当采取措施，帮助农民专业合作社与连锁超市、电商企业、食品加工企业、餐饮服务企业、学校和其他大型企事业单位等进行农商对接、产销衔接，拓展农产品新型流通渠道。
并列三项任务
-/
def check_9c84d3cee64d_24 : Rule := ⟨"县级以上地方人民政府商务、教育、农业农村、林业草原、粮食和储备等主管部门和供销合作社等组织", "采取措施", "帮助农民专业合作社与连锁超市、电商企业、食品加工企业、餐饮服务企业、学校和其他大型企事业单位等进行农商对接、产销衔接", ["拓展农产品新型流通渠道"]⟩
theorem rule_9c84d3cee64d_24 (x : Record) :
    review check_9c84d3cee64d_24 x = .missing ↔ gap check_9c84d3cee64d_24 x :=
  missing_iff check_9c84d3cee64d_24 x
example : tests check_9c84d3cee64d_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五条（节选）　常务委员会应当扩大人民代表大会代表对监督工作的参与，充分发挥代表作用。
并列两项任务
-/
def check_c8f68368cb0a_5 : Rule := ⟨"常务委员会", "扩大人民代表大会代表对监督工作的参与", "充分发挥代表作用", []⟩
theorem rule_c8f68368cb0a_5 (x : Record) :
    review check_c8f68368cb0a_5 x = .missing ↔ gap check_c8f68368cb0a_5 x :=
  missing_iff check_c8f68368cb0a_5 x
example : tests check_c8f68368cb0a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第二十四条（节选）　城镇建设、经济开发区建设的主管部门应当建立健全土石方综合利用制度，加强区域内土石方的统一调配、管理和综合利用。
并列两项任务
-/
def check_6442fbee8fb4_24 : Rule := ⟨"城镇建设、经济开发区建设的主管部门", "建立健全土石方综合利用制度", "加强区域内土石方的统一调配、管理和综合利用", []⟩
theorem rule_6442fbee8fb4_24 (x : Record) :
    review check_6442fbee8fb4_24 x = .missing ↔ gap check_6442fbee8fb4_24 x :=
  missing_iff check_6442fbee8fb4_24 x
example : tests check_6442fbee8fb4_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第二十二条（节选）　县级以上地方人民政府交通运输主管部门应当完善交通运输能耗统计监测制度，推进能耗数据库平台建设；
并列两项任务
-/
def check_085d916a94dc_22 : Rule := ⟨"县级以上地方人民政府交通运输主管部门", "完善交通运输能耗统计监测制度", "推进能耗数据库平台建设", []⟩
theorem rule_085d916a94dc_22 (x : Record) :
    review check_085d916a94dc_22 x = .missing ↔ gap check_085d916a94dc_22 x :=
  missing_iff check_085d916a94dc_22 x
example : tests check_085d916a94dc_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第六条（节选）　人工繁育、公众展示展演、餐饮、运输、仓储、快递、广告、电子商务、交易市场等行业协会应当加强行业自律，依法制定和组织实施本行业自律规范，开展业务培训，督促会员遵守野生动物保护有关规定。
并列四项任务
-/
def check_03e2e02345c9_6 : Rule := ⟨"人工繁育、公众展示展演、餐饮、运输、仓储、快递、广告、电子商务、交易市场等行业协会", "加强行业自律", "依法制定和组织实施本行业自律规范", ["开展业务培训", "督促会员遵守野生动物保护有关规定"]⟩
theorem rule_03e2e02345c9_6 (x : Record) :
    review check_03e2e02345c9_6 x = .missing ↔ gap check_03e2e02345c9_6 x :=
  missing_iff check_03e2e02345c9_6 x
example : tests check_03e2e02345c9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第十七条（节选）　地方各级人民政府应当构建现代农业产业体系，加强产业基地建设，提高优质农产品供给能力；
并列三项任务
-/
def check_4f55605d201f_17 : Rule := ⟨"地方各级人民政府", "构建现代农业产业体系", "加强产业基地建设", ["提高优质农产品供给能力"]⟩
theorem rule_4f55605d201f_17 (x : Record) :
    review check_4f55605d201f_17 x = .missing ↔ gap check_4f55605d201f_17 x :=
  missing_iff check_4f55605d201f_17 x
example : tests check_4f55605d201f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第四十三条（节选）　县级以上地方人民政府及其有关部门应当加强农业面源污染防治和农业生态环境修复治理，推进重金属污染耕地分类管理和安全利用；
并列两项任务
-/
def check_4f55605d201f_43 : Rule := ⟨"县级以上地方人民政府及其有关部门", "加强农业面源污染防治和农业生态环境修复治理", "推进重金属污染耕地分类管理和安全利用", []⟩
theorem rule_4f55605d201f_43 (x : Record) :
    review check_4f55605d201f_43 x = .missing ↔ gap check_4f55605d201f_43 x :=
  missing_iff check_4f55605d201f_43 x
example : tests check_4f55605d201f_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第五十二条（节选）　县（市、区）、乡（镇）人民政府应当支持农村集体经济组织建设，发挥其在管理集体资产、合理开发集体资源、发展集体经济、服务集体成员等方面的作用，保障农村集体经济组织的独立运营。
并列三项任务
-/
def check_4f55605d201f_52 : Rule := ⟨"县（市、区）、乡（镇）人民政府", "支持农村集体经济组织建设", "发挥其在管理集体资产、合理开发集体资源、发展集体经济、服务集体成员等方面的作用", ["保障农村集体经济组织的独立运营"]⟩
theorem rule_4f55605d201f_52 (x : Record) :
    review check_4f55605d201f_52 x = .missing ↔ gap check_4f55605d201f_52 x :=
  missing_iff check_4f55605d201f_52 x
example : tests check_4f55605d201f_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第三十条（节选）　县级以上物价部门应当加强对行业价格管理工作的指导，督促经营者和收费单位健全价格管理制度；
并列两项任务
-/
def check_b18bf3acba7a_30 : Rule := ⟨"县级以上物价部门", "加强对行业价格管理工作的指导", "督促经营者和收费单位健全价格管理制度", []⟩
theorem rule_b18bf3acba7a_30 (x : Record) :
    review check_b18bf3acba7a_30 x = .missing ↔ gap check_b18bf3acba7a_30 x :=
  missing_iff check_b18bf3acba7a_30 x
example : tests check_b18bf3acba7a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第三十二条（节选）　市（州）、县（市、区）人民政府应当统筹安排建设用地，保障传统村落保护发展规划实施需要。
并列两项任务
-/
def check_2faf9ab3acd2_32 : Rule := ⟨"市（州）、县（市、区）人民政府", "统筹安排建设用地", "保障传统村落保护发展规划实施需要", []⟩
theorem rule_2faf9ab3acd2_32 (x : Record) :
    review check_2faf9ab3acd2_32 x = .missing ↔ gap check_2faf9ab3acd2_32 x :=
  missing_iff check_2faf9ab3acd2_32 x
example : tests check_2faf9ab3acd2_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第十四条（节选）　省、市（州）人民政府经济和信息化、农业农村、商务、文化和旅游、卫生健康、市场监管等部门应当加强川菜标准体系的规划，推动制定和完善菜品标准、食材标准等川菜生产经营相关标准，促进川菜标准体系建设。
并列三项任务
-/
def check_330e0bd7a221_14 : Rule := ⟨"省、市（州）人民政府经济和信息化、农业农村、商务、文化和旅游、卫生健康、市场监管等部门", "加强川菜标准体系的规划", "推动制定和完善菜品标准、食材标准等川菜生产经营相关标准", ["促进川菜标准体系建设"]⟩
theorem rule_330e0bd7a221_14 (x : Record) :
    review check_330e0bd7a221_14 x = .missing ↔ gap check_330e0bd7a221_14 x :=
  missing_iff check_330e0bd7a221_14 x
example : tests check_330e0bd7a221_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第四十四条（节选）　行业组织应当制定技术转移服务标准和规范，建立服务评价与信用机制，加强行业自律管理。
并列三项任务
-/
def check_f0cd6d75015f_44 : Rule := ⟨"行业组织", "制定技术转移服务标准和规范", "建立服务评价与信用机制", ["加强行业自律管理"]⟩
theorem rule_f0cd6d75015f_44 (x : Record) :
    review check_f0cd6d75015f_44 x = .missing ↔ gap check_f0cd6d75015f_44 x :=
  missing_iff check_f0cd6d75015f_44 x
example : tests check_f0cd6d75015f_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第五条（节选）　省、市（州）人民政府应当建立公共文化服务工作定期考核机制，加强对下一级人民政府公共文化服务工作的考核。
并列两项任务
-/
def check_82476df2b9e5_5 : Rule := ⟨"省、市（州）人民政府", "建立公共文化服务工作定期考核机制", "加强对下一级人民政府公共文化服务工作的考核", []⟩
theorem rule_82476df2b9e5_5 (x : Record) :
    review check_82476df2b9e5_5 x = .missing ↔ gap check_82476df2b9e5_5 x :=
  missing_iff check_82476df2b9e5_5 x
example : tests check_82476df2b9e5_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第三十条（节选）　市（州）、县（市、区）人民政府应当加强基层公共文化设施的数字化和网络建设，加大公共数字文化资源开发利用力度。
并列两项任务
-/
def check_82476df2b9e5_30 : Rule := ⟨"市（州）、县（市、区）人民政府", "加强基层公共文化设施的数字化和网络建设", "加大公共数字文化资源开发利用力度", []⟩
theorem rule_82476df2b9e5_30 (x : Record) :
    review check_82476df2b9e5_30 x = .missing ↔ gap check_82476df2b9e5_30 x :=
  missing_iff check_82476df2b9e5_30 x
example : tests check_82476df2b9e5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第九条（节选）　律师、公证、司法鉴定、仲裁等行业协会应当加强行业自律，组织、引导、支持会员参与公共法律服务。
并列两项任务
-/
def check_711c07427cd1_9 : Rule := ⟨"律师、公证、司法鉴定、仲裁等行业协会", "加强行业自律", "组织、引导、支持会员参与公共法律服务", []⟩
theorem rule_711c07427cd1_9 (x : Record) :
    review check_711c07427cd1_9 x = .missing ↔ gap check_711c07427cd1_9 x :=
  missing_iff check_711c07427cd1_9 x
example : tests check_711c07427cd1_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第二十五条（节选）　县（市、区）人民政府应当推动建立老年助餐服务网络，支持养老机构、社区养老服务设施（站点）、餐饮企业等开展老年助餐服务。
并列两项任务
-/
def check_45cf83735c66_25 : Rule := ⟨"县（市、区）人民政府", "推动建立老年助餐服务网络", "支持养老机构、社区养老服务设施（站点）、餐饮企业等开展老年助餐服务", []⟩
theorem rule_45cf83735c66_25 (x : Record) :
    review check_45cf83735c66_25 x = .missing ↔ gap check_45cf83735c66_25 x :=
  missing_iff check_45cf83735c66_25 x
example : tests check_45cf83735c66_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第十一条（节选）　省人民政府农业农村、经济和信息化、科技等部门应当推进丘陵山区农业机械中试熟化，建设区域性、多场景、规模化农业机械熟化应用试验场，加快农业机械创新产品熟化定型和规模化、产业化应用。
并列三项任务
-/
def check_bd4995be051a_11 : Rule := ⟨"省人民政府农业农村、经济和信息化、科技等部门", "推进丘陵山区农业机械中试熟化", "建设区域性、多场景、规模化农业机械熟化应用试验场", ["加快农业机械创新产品熟化定型和规模化、产业化应用"]⟩
theorem rule_bd4995be051a_11 (x : Record) :
    review check_bd4995be051a_11 x = .missing ↔ gap check_bd4995be051a_11 x :=
  missing_iff check_bd4995be051a_11 x
example : tests check_bd4995be051a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十九条（节选）　县（市、区）人民政府住房城乡建设、交通运输、农业农村等部门和乡（镇）人民政府应当统筹城乡绿化、农村人居环境改善等工作，实施农村公路路域环境综合治理，推进农村公路沿线洁化、绿化、美化。
并列三项任务
-/
def check_a98e25c936a4_49 : Rule := ⟨"县（市、区）人民政府住房城乡建设、交通运输、农业农村等部门和乡（镇）人民政府", "统筹城乡绿化、农村人居环境改善等工作", "实施农村公路路域环境综合治理", ["推进农村公路沿线洁化、绿化、美化"]⟩
theorem rule_a98e25c936a4_49 (x : Record) :
    review check_a98e25c936a4_49 x = .missing ↔ gap check_a98e25c936a4_49 x :=
  missing_iff check_a98e25c936a4_49 x
example : tests check_a98e25c936a4_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十四条（节选）　县（市、区）人民政府应当组织发展改革、交通运输、农业农村、商务、邮政等部门和供销合作社，完善县、乡、村三级物流节点，构建农村物流服务体系，促进农村生产生活资料、农副产品流通和农村经济发展。
并列四项任务
-/
def check_a98e25c936a4_54 : Rule := ⟨"县（市、区）人民政府", "组织发展改革、交通运输、农业农村、商务、邮政等部门和供销合作社", "完善县、乡、村三级物流节点", ["构建农村物流服务体系", "促进农村生产生活资料、农副产品流通和农村经济发展"]⟩
theorem rule_a98e25c936a4_54 (x : Record) :
    review check_a98e25c936a4_54 x = .missing ↔ gap check_a98e25c936a4_54 x :=
  missing_iff check_a98e25c936a4_54 x
example : tests check_a98e25c936a4_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第十八条（节选）　地方各级人民政府应当帮助扶贫对象培育成立农民专业合作社、农村社区集体经济组织、农业社会化服务组织以及农业龙头企业等新型经营主体，发展特色种植业、养殖业、手工业、农副产品加工业、乡村旅游业等新型业态；
并列两项任务
-/
def check_e3cbfb10407a_18 : Rule := ⟨"地方各级人民政府", "帮助扶贫对象培育成立农民专业合作社、农村社区集体经济组织、农业社会化服务组织以及农业龙头企业等新型经营主体", "发展特色种植业、养殖业、手工业、农副产品加工业、乡村旅游业等新型业态", []⟩
theorem rule_e3cbfb10407a_18 (x : Record) :
    review check_e3cbfb10407a_18 x = .missing ↔ gap check_e3cbfb10407a_18 x :=
  missing_iff check_e3cbfb10407a_18 x
example : tests check_e3cbfb10407a_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第二十条（节选）　县级以上地方人民政府应当推进贫困地区能力扶贫和智力扶贫，加强贫困地区基础教育、职业教育和特殊教育，完善城市教师支教制度；
并列三项任务
-/
def check_e3cbfb10407a_20 : Rule := ⟨"县级以上地方人民政府", "推进贫困地区能力扶贫和智力扶贫", "加强贫困地区基础教育、职业教育和特殊教育", ["完善城市教师支教制度"]⟩
theorem rule_e3cbfb10407a_20 (x : Record) :
    review check_e3cbfb10407a_20 x = .missing ↔ gap check_e3cbfb10407a_20 x :=
  missing_iff check_e3cbfb10407a_20 x
example : tests check_e3cbfb10407a_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第三十一条（节选）　医疗机构应当加强护理质量管理，完善并实施护理相关工作制度、技术规范和护理指南；
并列两项任务
-/
def check_c250768a7f1e_31 : Rule := ⟨"医疗机构", "加强护理质量管理", "完善并实施护理相关工作制度、技术规范和护理指南", []⟩
theorem rule_c250768a7f1e_31 (x : Record) :
    review check_c250768a7f1e_31 x = .missing ↔ gap check_c250768a7f1e_31 x :=
  missing_iff check_c250768a7f1e_31 x
example : tests check_c250768a7f1e_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第八条（节选）　行业协会、商会等组织应当加强行业自律，引导、规范会员依法竞争，配合、协助监督检查部门查处不正当竞争行为。
并列三项任务
-/
def check_4b3d5bda42de_8 : Rule := ⟨"行业协会、商会等组织", "加强行业自律", "引导、规范会员依法竞争", ["配合、协助监督检查部门查处不正当竞争行为"]⟩
theorem rule_4b3d5bda42de_8 (x : Record) :
    review check_4b3d5bda42de_8 x = .missing ↔ gap check_4b3d5bda42de_8 x :=
  missing_iff check_4b3d5bda42de_8 x
example : tests check_4b3d5bda42de_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第七条（节选）　机关、人民团体、企业事业单位和其他社会组织应当落实反间谍安全防范措施，提升反间谍安全防范能力，防范、制止间谍行为。
并列三项任务
-/
def check_32913db28e93_7 : Rule := ⟨"机关、人民团体、企业事业单位和其他社会组织", "落实反间谍安全防范措施", "提升反间谍安全防范能力", ["防范、制止间谍行为"]⟩
theorem rule_32913db28e93_7 (x : Record) :
    review check_32913db28e93_7 x = .missing ↔ gap check_32913db28e93_7 x :=
  missing_iff check_32913db28e93_7 x
example : tests check_32913db28e93_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第二十条（节选）　国家安全机关应当加强对涉及国家安全的信息网络的技术检查、检测，指导和监督落实安全防范措施；
并列两项任务
-/
def check_32913db28e93_20 : Rule := ⟨"国家安全机关", "加强对涉及国家安全的信息网络的技术检查、检测", "指导和监督落实安全防范措施", []⟩
theorem rule_32913db28e93_20 (x : Record) :
    review check_32913db28e93_20 x = .missing ↔ gap check_32913db28e93_20 x :=
  missing_iff check_32913db28e93_20 x
example : tests check_32913db28e93_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第六条（节选）　县级以上地方各级人民代表大会常务委员会应当加强对规范性文件备案审查工作的组织领导，强化备案审查制度和能力建设，推进备案审查信息化建设，建立健全备案审查统筹协调、衔接联动等工作机制。
并列四项任务
-/
def check_7247cfc6f78e_6 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会", "加强对规范性文件备案审查工作的组织领导", "强化备案审查制度和能力建设", ["推进备案审查信息化建设", "建立健全备案审查统筹协调、衔接联动等工作机制"]⟩
theorem rule_7247cfc6f78e_6 (x : Record) :
    review check_7247cfc6f78e_6 x = .missing ↔ gap check_7247cfc6f78e_6 x :=
  missing_iff check_7247cfc6f78e_6 x
example : tests check_7247cfc6f78e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第六十二条（节选）　县级以上地方各级人民代表大会常务委员会应当加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，推动有关方面提高规范性文件的制定水平和质量。
并列两项任务
-/
def check_7247cfc6f78e_62 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会", "加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督", "推动有关方面提高规范性文件的制定水平和质量", []⟩
theorem rule_7247cfc6f78e_62 (x : Record) :
    review check_7247cfc6f78e_62 x = .missing ↔ gap check_7247cfc6f78e_62 x :=
  missing_iff check_7247cfc6f78e_62 x
example : tests check_7247cfc6f78e_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十二条（节选）　涉及重金属排放的企业事业单位和其他生产经营者应当遵守排污许可管理规定，执行重金属污染物排放标准，强化清洁生产，落实重金属污染物排放总量控制制度。
并列四项任务
-/
def check_bc2c28dcaf05_22 : Rule := ⟨"涉及重金属排放的企业事业单位和其他生产经营者", "遵守排污许可管理规定", "执行重金属污染物排放标准", ["强化清洁生产", "落实重金属污染物排放总量控制制度"]⟩
theorem rule_bc2c28dcaf05_22 (x : Record) :
    review check_bc2c28dcaf05_22 x = .missing ↔ gap check_bc2c28dcaf05_22 x :=
  missing_iff check_bc2c28dcaf05_22 x
example : tests check_bc2c28dcaf05_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第六条（节选）　市（州）、县（市、区）人民政府应当加强对本行政区域内地方金融工作的领导，制定金融发展扶持政策，保障地方金融工作经费，防范化解金融风险。
并列四项任务
-/
def check_11fdf6b33132_6 : Rule := ⟨"市（州）、县（市、区）人民政府", "加强对本行政区域内地方金融工作的领导", "制定金融发展扶持政策", ["保障地方金融工作经费", "防范化解金融风险"]⟩
theorem rule_11fdf6b33132_6 (x : Record) :
    review check_11fdf6b33132_6 x = .missing ↔ gap check_11fdf6b33132_6 x :=
  missing_iff check_11fdf6b33132_6 x
example : tests check_11fdf6b33132_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第十九条（节选）　地质灾害易发区内的县（市、区）人民政府应当加强对地质灾害群测群防工作的组织领导，建立健全以乡镇人民政府（街道办事处）、村（居）民委员会、企业事业单位为基础的群测群防体系，落实防灾责任人、监测责任人、群测群防员和驻守支撑专业队伍，明确工作职责。
并列四项任务
-/
def check_8e7ec063d542_19 : Rule := ⟨"地质灾害易发区内的县（市、区）人民政府", "加强对地质灾害群测群防工作的组织领导", "建立健全以乡镇人民政府（街道办事处）、村（居）民委员会、企业事业单位为基础的群测群防体系", ["落实防灾责任人、监测责任人、群测群防员和驻守支撑专业队伍", "明确工作职责"]⟩
theorem rule_8e7ec063d542_19 (x : Record) :
    review check_8e7ec063d542_19 x = .missing ↔ gap check_8e7ec063d542_19 x :=
  missing_iff check_8e7ec063d542_19 x
example : tests check_8e7ec063d542_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十五条（节选）　县（市、区）人民政府应当组织有关部门编制避险搬迁安置方案，明确搬迁范围、安置方式、安置地点、补助标准、拆旧复垦等事项。
并列两项任务
-/
def check_8e7ec063d542_45 : Rule := ⟨"县（市、区）人民政府", "组织有关部门编制避险搬迁安置方案", "明确搬迁范围、安置方式、安置地点、补助标准、拆旧复垦等事项", []⟩
theorem rule_8e7ec063d542_45 (x : Record) :
    review check_8e7ec063d542_45 x = .missing ↔ gap check_8e7ec063d542_45 x :=
  missing_iff check_8e7ec063d542_45 x
example : tests check_8e7ec063d542_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第六条（节选）　县级人民政府应当明确乡（镇）人民政府、街道办事处城乡环境综合治理工作机构，建立职能化管理队伍。
并列两项任务
-/
def check_3b3cf57934b0_6 : Rule := ⟨"县级人民政府", "明确乡（镇）人民政府、街道办事处城乡环境综合治理工作机构", "建立职能化管理队伍", []⟩
theorem rule_3b3cf57934b0_6 (x : Record) :
    review check_3b3cf57934b0_6 x = .missing ↔ gap check_3b3cf57934b0_6 x :=
  missing_iff check_3b3cf57934b0_6 x
example : tests check_3b3cf57934b0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十三条（节选）　街道办事处、乡（镇）人民政府应当指导村（居）民委员会、村民小组建立日常卫生保洁制度，确定专人负责辖区内公共区域的清扫保洁工作。
并列两项任务
-/
def check_3b3cf57934b0_33 : Rule := ⟨"街道办事处、乡（镇）人民政府", "指导村（居）民委员会、村民小组建立日常卫生保洁制度", "确定专人负责辖区内公共区域的清扫保洁工作", []⟩
theorem rule_3b3cf57934b0_33 (x : Record) :
    review check_3b3cf57934b0_33 x = .missing ↔ gap check_3b3cf57934b0_33 x :=
  missing_iff check_3b3cf57934b0_33 x
example : tests check_3b3cf57934b0_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十五条（节选）　市（州）、县（市、区）人民政府应当建立健全城乡环境卫生作业市场机制，鼓励组建城乡环境卫生作业公司，参与城乡道路清扫、生活垃圾分类处置、公共厕所保洁、园林绿地维护等作业。
并列三项任务
-/
def check_3b3cf57934b0_35 : Rule := ⟨"市（州）、县（市、区）人民政府", "建立健全城乡环境卫生作业市场机制", "鼓励组建城乡环境卫生作业公司", ["参与城乡道路清扫、生活垃圾分类处置、公共厕所保洁、园林绿地维护等作业"]⟩
theorem rule_3b3cf57934b0_35 (x : Record) :
    review check_3b3cf57934b0_35 x = .missing ↔ gap check_3b3cf57934b0_35 x :=
  missing_iff check_3b3cf57934b0_35 x
example : tests check_3b3cf57934b0_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十六条（节选）　城市人民政府城市园林绿化行政主管部门应当建立城市古树名木的档案和标志，划定保护范围，加强养护管理。
并列三项任务
-/
def check_69c6da57150c_36 : Rule := ⟨"城市人民政府城市园林绿化行政主管部门", "建立城市古树名木的档案和标志", "划定保护范围", ["加强养护管理"]⟩
theorem rule_69c6da57150c_36 (x : Record) :
    review check_69c6da57150c_36 x = .missing ↔ gap check_69c6da57150c_36 x :=
  missing_iff check_69c6da57150c_36 x
example : tests check_69c6da57150c_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第三十七条（节选）　开展城市管理相对集中行政处罚权工作的人民政府应当建立健全协调机制，加强执法部门与相关部门之间的行政执法协调工作。
并列两项任务
-/
def check_4e3d0b87b23a_37 : Rule := ⟨"开展城市管理相对集中行政处罚权工作的人民政府", "建立健全协调机制", "加强执法部门与相关部门之间的行政执法协调工作", []⟩
theorem rule_4e3d0b87b23a_37 (x : Record) :
    review check_4e3d0b87b23a_37 x = .missing ↔ gap check_4e3d0b87b23a_37 x :=
  missing_iff check_4e3d0b87b23a_37 x
example : tests check_4e3d0b87b23a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第八条（节选）　省和相关市（州）、县（市、区）以及所辖乡（镇）的人民政府应当加强对川剧艺术表演团体的扶持和指导，培育发展重点川剧艺术表演团体，支持基层和民营川剧艺术表演团体发展。
并列三项任务
-/
def check_4f733ee067d6_8 : Rule := ⟨"省和相关市（州）、县（市、区）以及所辖乡（镇）的人民政府", "加强对川剧艺术表演团体的扶持和指导", "培育发展重点川剧艺术表演团体", ["支持基层和民营川剧艺术表演团体发展"]⟩
theorem rule_4f733ee067d6_8 (x : Record) :
    review check_4f733ee067d6_8 x = .missing ↔ gap check_4f733ee067d6_8 x :=
  missing_iff check_4f733ee067d6_8 x
example : tests check_4f733ee067d6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第十条（节选）　省和相关市（州）、县（市、区）人民政府文化和旅游主管部门应当组织开展川剧资源调查，认定、记录、收集具有历史、文学、艺术、美学价值的资料档案、口述史和实物，编制川剧保护传承目录清单并向社会公开。
并列三项任务
-/
def check_4f733ee067d6_10 : Rule := ⟨"省和相关市（州）、县（市、区）人民政府文化和旅游主管部门", "组织开展川剧资源调查", "认定、记录、收集具有历史、文学、艺术、美学价值的资料档案、口述史和实物", ["编制川剧保护传承目录清单并向社会公开"]⟩
theorem rule_4f733ee067d6_10 (x : Record) :
    review check_4f733ee067d6_10 x = .missing ↔ gap check_4f733ee067d6_10 x :=
  missing_iff check_4f733ee067d6_10 x
example : tests check_4f733ee067d6_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第十四条（节选）　省和相关市（州）、县（市、区）人民政府及其文化和旅游、教育、人力资源社会保障等主管部门应当加强川剧人才培养，完善人才培养、引进、管理、使用制度，制定人才规划和培训计划，加大对川剧领军人物、紧缺人才和后备人才的培育力度。
并列四项任务
-/
def check_4f733ee067d6_14 : Rule := ⟨"省和相关市（州）、县（市、区）人民政府及其文化和旅游、教育、人力资源社会保障等主管部门", "加强川剧人才培养", "完善人才培养、引进、管理、使用制度", ["制定人才规划和培训计划", "加大对川剧领军人物、紧缺人才和后备人才的培育力度"]⟩
theorem rule_4f733ee067d6_14 (x : Record) :
    review check_4f733ee067d6_14 x = .missing ↔ gap check_4f733ee067d6_14 x :=
  missing_iff check_4f733ee067d6_14 x
example : tests check_4f733ee067d6_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第十九条（节选）　省和相关市（州）、县（市、区）人民政府文化和旅游主管部门应当加强对川剧艺术表演团体的指导，提升川剧艺术创作水平，完善川剧创作演出评价机制；
并列三项任务
-/
def check_4f733ee067d6_19 : Rule := ⟨"省和相关市（州）、县（市、区）人民政府文化和旅游主管部门", "加强对川剧艺术表演团体的指导", "提升川剧艺术创作水平", ["完善川剧创作演出评价机制"]⟩
theorem rule_4f733ee067d6_19 (x : Record) :
    review check_4f733ee067d6_19 x = .missing ↔ gap check_4f733ee067d6_19 x :=
  missing_iff check_4f733ee067d6_19 x
example : tests check_4f733ee067d6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二十三条（节选）　省和相关市（州）、县（市、区）人民政府文化和旅游主管部门应当支持川剧艺术表演团体开拓演出市场，开展驻场演出、巡回演出、展演汇演等。
并列两项任务
-/
def check_4f733ee067d6_23 : Rule := ⟨"省和相关市（州）、县（市、区）人民政府文化和旅游主管部门", "支持川剧艺术表演团体开拓演出市场", "开展驻场演出、巡回演出、展演汇演等", []⟩
theorem rule_4f733ee067d6_23 (x : Record) :
    review check_4f733ee067d6_23 x = .missing ↔ gap check_4f733ee067d6_23 x :=
  missing_iff check_4f733ee067d6_23 x
example : tests check_4f733ee067d6_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二十四条（节选）　省和相关市（州）、县（市、区）人民政府文化和旅游、教育、广播电视等有关部门应当加大宣传力度，组织开展川剧传播推广、展示展演等活动，提高川剧文化影响力。
并列三项任务
-/
def check_4f733ee067d6_24 : Rule := ⟨"省和相关市（州）、县（市、区）人民政府文化和旅游、教育、广播电视等有关部门", "加大宣传力度", "组织开展川剧传播推广、展示展演等活动", ["提高川剧文化影响力"]⟩
theorem rule_4f733ee067d6_24 (x : Record) :
    review check_4f733ee067d6_24 x = .missing ↔ gap check_4f733ee067d6_24 x :=
  missing_iff check_4f733ee067d6_24 x
example : tests check_4f733ee067d6_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二十五条（节选）　省和相关市（州）、县（市、区）人民政府文化和旅游主管部门应当推动川剧与科技应用深度融合，加强川剧文献档案、剧目表演、声腔曲牌、影音资料等数字化建设，支持建立川剧数字博物馆、川剧资源数据库和信息共享交流网络平台，开展数字化保护与传承。
并列四项任务
-/
def check_4f733ee067d6_25 : Rule := ⟨"省和相关市（州）、县（市、区）人民政府文化和旅游主管部门", "推动川剧与科技应用深度融合", "加强川剧文献档案、剧目表演、声腔曲牌、影音资料等数字化建设", ["支持建立川剧数字博物馆、川剧资源数据库和信息共享交流网络平台", "开展数字化保护与传承"]⟩
theorem rule_4f733ee067d6_25 (x : Record) :
    review check_4f733ee067d6_25 x = .missing ↔ gap check_4f733ee067d6_25 x :=
  missing_iff check_4f733ee067d6_25 x
example : tests check_4f733ee067d6_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第十五条（节选）　常务委员会应当开展业务培训和工作交流，加强专业化建设，提高人大街道工委干部的能力水平。
并列三项任务
-/
def check_ea068b789041_15 : Rule := ⟨"常务委员会", "开展业务培训和工作交流", "加强专业化建设", ["提高人大街道工委干部的能力水平"]⟩
theorem rule_ea068b789041_15 (x : Record) :
    review check_ea068b789041_15 x = .missing ↔ gap check_ea068b789041_15 x :=
  missing_iff check_ea068b789041_15 x
example : tests check_ea068b789041_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十四条（节选）　建设单位、勘察、设计单位、建筑业企业应当建立健全质量管理和保障体系，全面落实质量责任制。
并列两项任务
-/
def check_c7d575a98049_34 : Rule := ⟨"建设单位、勘察、设计单位、建筑业企业", "建立健全质量管理和保障体系", "全面落实质量责任制", []⟩
theorem rule_c7d575a98049_34 (x : Record) :
    review check_c7d575a98049_34 x = .missing ↔ gap check_c7d575a98049_34 x :=
  missing_iff check_c7d575a98049_34 x
example : tests check_c7d575a98049_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第九条（节选）　建设工程勘察、设计相关行业组织应当加强行业自律，推动行业诚信建设，促进行业技术进步，维护市场竞争秩序，推动行业健康发展；
并列五项任务
-/
def check_0173abf23bc5_9 : Rule := ⟨"建设工程勘察、设计相关行业组织", "加强行业自律", "推动行业诚信建设", ["促进行业技术进步", "维护市场竞争秩序", "推动行业健康发展"]⟩
theorem rule_0173abf23bc5_9 (x : Record) :
    review check_0173abf23bc5_9 x = .missing ↔ gap check_0173abf23bc5_9 x :=
  missing_iff check_0173abf23bc5_9 x
example : tests check_0173abf23bc5_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十六条（节选）　建设工程勘察、设计的发包方与承包方应当签订建设工程勘察、设计合同，明确双方的权利和义务。
并列两项任务
-/
def check_0173abf23bc5_16 : Rule := ⟨"建设工程勘察、设计的发包方与承包方", "签订建设工程勘察、设计合同", "明确双方的权利和义务", []⟩
theorem rule_0173abf23bc5_16 (x : Record) :
    review check_0173abf23bc5_16 x = .missing ↔ gap check_0173abf23bc5_16 x :=
  missing_iff check_0173abf23bc5_16 x
example : tests check_0173abf23bc5_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第二十七条（节选）　县级以上地方人民政府应当促进实体经济和数字经济深度融合，推动开发区产业数字化转型，支持开发区培育壮大人工智能、云计算等数字产业；
并列三项任务
-/
def check_5a1f24bec953_27 : Rule := ⟨"县级以上地方人民政府", "促进实体经济和数字经济深度融合", "推动开发区产业数字化转型", ["支持开发区培育壮大人工智能、云计算等数字产业"]⟩
theorem rule_5a1f24bec953_27 (x : Record) :
    review check_5a1f24bec953_27 x = .missing ↔ gap check_5a1f24bec953_27 x :=
  missing_iff check_5a1f24bec953_27 x
example : tests check_5a1f24bec953_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第二十八条（节选）　县级以上地方人民政府应当加快推进开发区产业绿色低碳转型，支持开发区发展高效节能、先进环保和资源循环利用产业；
并列两项任务
-/
def check_5a1f24bec953_28 : Rule := ⟨"县级以上地方人民政府", "加快推进开发区产业绿色低碳转型", "支持开发区发展高效节能、先进环保和资源循环利用产业", []⟩
theorem rule_5a1f24bec953_28 (x : Record) :
    review check_5a1f24bec953_28 x = .missing ↔ gap check_5a1f24bec953_28 x :=
  missing_iff check_5a1f24bec953_28 x
example : tests check_5a1f24bec953_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第十九条（节选）　县级以上地方人民政府及其有关部门应当完善知识产权综合管理机制，引导各类创新主体加强科技成果知识产权确权、保护、管理和运营；
并列两项任务
-/
def check_9d06f69eb09e_19 : Rule := ⟨"县级以上地方人民政府及其有关部门", "完善知识产权综合管理机制", "引导各类创新主体加强科技成果知识产权确权、保护、管理和运营", []⟩
theorem rule_9d06f69eb09e_19 (x : Record) :
    review check_9d06f69eb09e_19 x = .missing ↔ gap check_9d06f69eb09e_19 x :=
  missing_iff check_9d06f69eb09e_19 x
example : tests check_9d06f69eb09e_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第二十条（节选）　县级以上地方人民政府及其有关部门应当建立健全科技安全风险监测预警工作机制，加强科技安全治理，强化产业链、供应链、关键技术、关键信息基础设施的安全保障；
并列三项任务
-/
def check_9d06f69eb09e_20 : Rule := ⟨"县级以上地方人民政府及其有关部门", "建立健全科技安全风险监测预警工作机制", "加强科技安全治理", ["强化产业链、供应链、关键技术、关键信息基础设施的安全保障"]⟩
theorem rule_9d06f69eb09e_20 (x : Record) :
    review check_9d06f69eb09e_20 x = .missing ↔ gap check_9d06f69eb09e_20 x :=
  missing_iff check_9d06f69eb09e_20 x
example : tests check_9d06f69eb09e_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第八条（节选）　审计机关应当建立健全政府投资建设项目审计整改检查制度，督促被审计单位和其他有关单位根据审计结果进行整改。
并列两项任务
-/
def check_cf9894ad5548_8 : Rule := ⟨"审计机关", "建立健全政府投资建设项目审计整改检查制度", "督促被审计单位和其他有关单位根据审计结果进行整改", []⟩
theorem rule_cf9894ad5548_8 (x : Record) :
    review check_cf9894ad5548_8 x = .missing ↔ gap check_cf9894ad5548_8 x :=
  missing_iff check_cf9894ad5548_8 x
example : tests check_cf9894ad5548_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第十四条（节选）　省数据管理机构应当统筹推进全省公共数据目录管理，制定统一的目录编制指南，组织编制、发布全省公共数据目录并动态更新。
并列三项任务
-/
def check_183c35c39f87_14 : Rule := ⟨"省数据管理机构", "统筹推进全省公共数据目录管理", "制定统一的目录编制指南", ["组织编制、发布全省公共数据目录并动态更新"]⟩
theorem rule_183c35c39f87_14 (x : Record) :
    review check_183c35c39f87_14 x = .missing ↔ gap check_183c35c39f87_14 x :=
  missing_iff check_183c35c39f87_14 x
example : tests check_183c35c39f87_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第三十九条（节选）　省、市（州）人民政府应当引导金融机构增设外汇兑换点，完善外币兑换和国际化信用服务。
并列两项任务
-/
def check_c49cfdfca5ba_39 : Rule := ⟨"省、市（州）人民政府", "引导金融机构增设外汇兑换点", "完善外币兑换和国际化信用服务", []⟩
theorem rule_c49cfdfca5ba_39 (x : Record) :
    review check_c49cfdfca5ba_39 x = .missing ↔ gap check_c49cfdfca5ba_39 x :=
  missing_iff check_c49cfdfca5ba_39 x
example : tests check_c49cfdfca5ba_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第六十一条（节选）　旅游经营者应当制定突发事件和旅游安全事故应急救援预案，加强对旅游场所、设施设备的日常维护保养；
并列两项任务
-/
def check_c49cfdfca5ba_61 : Rule := ⟨"旅游经营者", "制定突发事件和旅游安全事故应急救援预案", "加强对旅游场所、设施设备的日常维护保养", []⟩
theorem rule_c49cfdfca5ba_61 (x : Record) :
    review check_c49cfdfca5ba_61 x = .missing ↔ gap check_c49cfdfca5ba_61 x :=
  missing_iff check_c49cfdfca5ba_61 x
example : tests check_c49cfdfca5ba_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第六十二条（节选）　新闻出版、教育、卫生健康、文化和旅游、广播电视、网信等部门应当定期开展预防未成年人沉迷网络的宣传教育，监督检查网络产品和服务提供者履行预防未成年人沉迷网络义务的情况，指导家庭、学校、社会组织互相配合，采取科学、合理的方式对未成年人沉迷网络进行预防和干预。
并列四项任务
-/
def check_fc14fff78fca_62 : Rule := ⟨"新闻出版、教育、卫生健康、文化和旅游、广播电视、网信等部门", "定期开展预防未成年人沉迷网络的宣传教育", "监督检查网络产品和服务提供者履行预防未成年人沉迷网络义务的情况", ["指导家庭、学校、社会组织互相配合", "采取科学、合理的方式对未成年人沉迷网络进行预防和干预"]⟩
theorem rule_fc14fff78fca_62 (x : Record) :
    review check_fc14fff78fca_62 x = .missing ↔ gap check_fc14fff78fca_62 x :=
  missing_iff check_fc14fff78fca_62 x
example : tests check_fc14fff78fca_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二十三条（节选）　省人民政府及其林业草原、科技、教育、农业农村等有关部门应当健全完善育种创新机制，推进省级育种平台建设，加强生物、信息、人工智能等技术在育种中的推广应用，加强林木种子专业技术人才队伍建设，强化科研条件保障，提高林木育种创新能力。
并列六项任务
-/
def check_87c33af3c91a_23 : Rule := ⟨"省人民政府及其林业草原、科技、教育、农业农村等有关部门", "健全完善育种创新机制", "推进省级育种平台建设", ["加强生物、信息、人工智能等技术在育种中的推广应用", "加强林木种子专业技术人才队伍建设", "强化科研条件保障", "提高林木育种创新能力"]⟩
theorem rule_87c33af3c91a_23 (x : Record) :
    review check_87c33af3c91a_23 x = .missing ↔ gap check_87c33af3c91a_23 x :=
  missing_iff check_87c33af3c91a_23 x
example : tests check_87c33af3c91a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第六条（节选）　标准化行政主管部门、有关行政主管部门、新闻单位和有关社会团体、企业、事业单位应当加强标准化宣传教育工作，提高全社会的标准化意识。
并列两项任务
-/
def check_69bcf05b0150_6 : Rule := ⟨"标准化行政主管部门、有关行政主管部门、新闻单位和有关社会团体、企业、事业单位", "加强标准化宣传教育工作", "提高全社会的标准化意识", []⟩
theorem rule_69bcf05b0150_6 (x : Record) :
    review check_69bcf05b0150_6 x = .missing ↔ gap check_69bcf05b0150_6 x :=
  missing_iff check_69bcf05b0150_6 x
example : tests check_69bcf05b0150_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当制定档案安全风险管控措施和应急预案，组织应急演练，提高应急处置能力。
并列三项任务
-/
def check_0228fd29d47e_20 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "制定档案安全风险管控措施和应急预案", "组织应急演练", ["提高应急处置能力"]⟩
theorem rule_0228fd29d47e_20 (x : Record) :
    review check_0228fd29d47e_20 x = .missing ↔ gap check_0228fd29d47e_20 x :=
  missing_iff check_0228fd29d47e_20 x
example : tests check_0228fd29d47e_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十九条（节选）　县级以上地方各级档案主管部门应当加强统筹协调，推动红色档案保护和开发利用，发挥红色档案在传承红色基因、赓续红色血脉中的重要作用。
并列三项任务
-/
def check_0228fd29d47e_29 : Rule := ⟨"县级以上地方各级档案主管部门", "加强统筹协调", "推动红色档案保护和开发利用", ["发挥红色档案在传承红色基因、赓续红色血脉中的重要作用"]⟩
theorem rule_0228fd29d47e_29 (x : Record) :
    review check_0228fd29d47e_29 x = .missing ↔ gap check_0228fd29d47e_29 x :=
  missing_iff check_0228fd29d47e_29 x
example : tests check_0228fd29d47e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第六条（节选）　机关、团体、学校、企业事业单位和村（居）民委员会应当宣传殡葬改革，引导公民文明节俭办丧事。
并列两项任务
-/
def check_9ebfc8ee6000_6 : Rule := ⟨"机关、团体、学校、企业事业单位和村（居）民委员会", "宣传殡葬改革", "引导公民文明节俭办丧事", []⟩
theorem rule_9ebfc8ee6000_6 (x : Record) :
    review check_9ebfc8ee6000_6 x = .missing ↔ gap check_9ebfc8ee6000_6 x :=
  missing_iff check_9ebfc8ee6000_6 x
example : tests check_9ebfc8ee6000_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第四十六条（节选）　航务海事管理机构、航道管理机构、渔政管理机构以及乡（镇）人民政府应当加强对水上交通安全管理人员的教育培训和考核管理，提高水上交通安全管理人员的素质和业务水平。
并列两项任务
-/
def check_034771c40f9d_46 : Rule := ⟨"航务海事管理机构、航道管理机构、渔政管理机构以及乡（镇）人民政府", "加强对水上交通安全管理人员的教育培训和考核管理", "提高水上交通安全管理人员的素质和业务水平", []⟩
theorem rule_034771c40f9d_46 (x : Record) :
    review check_034771c40f9d_46 x = .missing ↔ gap check_034771c40f9d_46 x :=
  missing_iff check_034771c40f9d_46 x
example : tests check_034771c40f9d_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三十五条（节选）　省人民政府水行政主管部门应当组织开展跨区域水文工作协作，加强河湖省界水域的水量、水质、水生态联合监测与信息共享，促进跨区域水旱灾害防御、水资源管理、水生态保护协调联动。
并列三项任务
-/
def check_4a58e0a5b1a2_35 : Rule := ⟨"省人民政府水行政主管部门", "组织开展跨区域水文工作协作", "加强河湖省界水域的水量、水质、水生态联合监测与信息共享", ["促进跨区域水旱灾害防御、水资源管理、水生态保护协调联动"]⟩
theorem rule_4a58e0a5b1a2_35 (x : Record) :
    review check_4a58e0a5b1a2_35 x = .missing ↔ gap check_4a58e0a5b1a2_35 x :=
  missing_iff check_4a58e0a5b1a2_35 x
example : tests check_4a58e0a5b1a2_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第十九条（节选）　市（州）、县（市、区）人民政府应当组织实施本行政区域的水资源配置工程建设，完善渠系配套和河湖水系连通。
并列两项任务
-/
def check_f870708159c4_19 : Rule := ⟨"市（州）、县（市、区）人民政府", "组织实施本行政区域的水资源配置工程建设", "完善渠系配套和河湖水系连通", []⟩
theorem rule_f870708159c4_19 (x : Record) :
    review check_f870708159c4_19 x = .missing ↔ gap check_f870708159c4_19 x :=
  missing_iff check_f870708159c4_19 x
example : tests check_f870708159c4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十六条（节选）　工业企业应当采取循环用水、串联用水、综合利用及废水处理回用等措施，提高水资源重复利用率。
并列两项任务
-/
def check_f870708159c4_46 : Rule := ⟨"工业企业", "采取循环用水、串联用水、综合利用及废水处理回用等措施", "提高水资源重复利用率", []⟩
theorem rule_f870708159c4_46 (x : Record) :
    review check_f870708159c4_46 x = .missing ↔ gap check_f870708159c4_46 x :=
  missing_iff check_f870708159c4_46 x
example : tests check_f870708159c4_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第三十条（节选）　排污单位应当加强对污水处理设施及其配套管网、监测设备的日常巡查和定期检查维护，保障其正常运行。
并列两项任务
-/
def check_faf4e3e98b56_30 : Rule := ⟨"排污单位", "加强对污水处理设施及其配套管网、监测设备的日常巡查和定期检查维护", "保障其正常运行", []⟩
theorem rule_faf4e3e98b56_30 (x : Record) :
    review check_faf4e3e98b56_30 x = .missing ↔ gap check_faf4e3e98b56_30 x :=
  missing_iff check_faf4e3e98b56_30 x
example : tests check_faf4e3e98b56_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六条（节选）　省、自治州、县和镇人民政府应当建立泸沽湖保护激励机制，拓展公众参与途径，鼓励、引导社会力量参与保护和绿色发展等工作。
并列三项任务
-/
def check_1c156a77d699_6 : Rule := ⟨"省、自治州、县和镇人民政府", "建立泸沽湖保护激励机制", "拓展公众参与途径", ["鼓励、引导社会力量参与保护和绿色发展等工作"]⟩
theorem rule_1c156a77d699_6 (x : Record) :
    review check_1c156a77d699_6 x = .missing ↔ gap check_1c156a77d699_6 x :=
  missing_iff check_1c156a77d699_6 x
example : tests check_1c156a77d699_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第二十六条（节选）　自治州、县人民政府应当建立和完善泸沽湖生活垃圾处理机制，建设生活垃圾收集处理设施，实行生活垃圾分类收集和处置，加强农村生活垃圾收集转运处置。
并列四项任务
-/
def check_1c156a77d699_26 : Rule := ⟨"自治州、县人民政府", "建立和完善泸沽湖生活垃圾处理机制", "建设生活垃圾收集处理设施", ["实行生活垃圾分类收集和处置", "加强农村生活垃圾收集转运处置"]⟩
theorem rule_1c156a77d699_26 (x : Record) :
    review check_1c156a77d699_26 x = .missing ↔ gap check_1c156a77d699_26 x :=
  missing_iff check_1c156a77d699_26 x
example : tests check_1c156a77d699_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三十三条（节选）　县人民政府农业农村、林业和草原行政主管部门应当加强泸沽湖波叶海菜花水生植物群落、黑颈鹤、裂腹鱼等珍贵、濒危野生动植物保护，修复湖滨带和水生生态环境，促进泸沽湖生物多样性的保护。
并列三项任务
-/
def check_1c156a77d699_33 : Rule := ⟨"县人民政府农业农村、林业和草原行政主管部门", "加强泸沽湖波叶海菜花水生植物群落、黑颈鹤、裂腹鱼等珍贵、濒危野生动植物保护", "修复湖滨带和水生生态环境", ["促进泸沽湖生物多样性的保护"]⟩
theorem rule_1c156a77d699_33 (x : Record) :
    review check_1c156a77d699_33 x = .missing ↔ gap check_1c156a77d699_33 x :=
  missing_iff check_1c156a77d699_33 x
example : tests check_1c156a77d699_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三十五条（节选）　自治州、县人民政府应当建立健全协同推进泸沽湖山水林田湖草沙一体化保护和系统治理的工作机制，采取以自然恢复为主、自然恢复与人工修复相结合的方式，组织实施天然林保护、面山植被恢复、荒漠化石漠化综合治理、河道生态构建、环湖湿地修复、湖内生态修复等生态环境保护和修复工程。
并列三项任务
-/
def check_1c156a77d699_35 : Rule := ⟨"自治州、县人民政府", "建立健全协同推进泸沽湖山水林田湖草沙一体化保护和系统治理的工作机制", "采取以自然恢复为主、自然恢复与人工修复相结合的方式", ["组织实施天然林保护、面山植被恢复、荒漠化石漠化综合治理、河道生态构建、环湖湿地修复、湖内生态修复等生态环境保护和修复工程"]⟩
theorem rule_1c156a77d699_35 (x : Record) :
    review check_1c156a77d699_35 x = .missing ↔ gap check_1c156a77d699_35 x :=
  missing_iff check_1c156a77d699_35 x
example : tests check_1c156a77d699_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三十六条（节选）　县、镇人民政府应当加强入湖河道综合治理，采取截污、清淤、补水、生态修复等措施，改善水环境质量。
并列三项任务
-/
def check_1c156a77d699_36 : Rule := ⟨"县、镇人民政府", "加强入湖河道综合治理", "采取截污、清淤、补水、生态修复等措施", ["改善水环境质量"]⟩
theorem rule_1c156a77d699_36 (x : Record) :
    review check_1c156a77d699_36 x = .missing ↔ gap check_1c156a77d699_36 x :=
  missing_iff check_1c156a77d699_36 x
example : tests check_1c156a77d699_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三十九条（节选）　自治州、县人民政府应当鼓励和支持草海湿地生态保护与综合治理的研究和成果转化应用，提高科学保护草海湿地的能力和水平。
并列两项任务
-/
def check_1c156a77d699_39 : Rule := ⟨"自治州、县人民政府", "鼓励和支持草海湿地生态保护与综合治理的研究和成果转化应用", "提高科学保护草海湿地的能力和水平", []⟩
theorem rule_1c156a77d699_39 (x : Record) :
    review check_1c156a77d699_39 x = .missing ↔ gap check_1c156a77d699_39 x :=
  missing_iff check_1c156a77d699_39 x
example : tests check_1c156a77d699_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十七条（节选）　省、自治州、县人民政府应当建立健全生态产品价值实现机制和生态保护补偿制度，提升生态产品溢价。
并列两项任务
-/
def check_1c156a77d699_47 : Rule := ⟨"省、自治州、县人民政府", "建立健全生态产品价值实现机制和生态保护补偿制度", "提升生态产品溢价", []⟩
theorem rule_1c156a77d699_47 (x : Record) :
    review check_1c156a77d699_47 x = .missing ↔ gap check_1c156a77d699_47 x :=
  missing_iff check_1c156a77d699_47 x
example : tests check_1c156a77d699_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第五十条（节选）　省、自治州、县人民政府应当鼓励和支持针对泸沽湖生态环境保护与系统治理的科学技术研究和先进适用技术推广应用，提高泸沽湖生态环境保护与系统治理水平，促进泸沽湖可持续发展。
并列三项任务
-/
def check_1c156a77d699_50 : Rule := ⟨"省、自治州、县人民政府", "鼓励和支持针对泸沽湖生态环境保护与系统治理的科学技术研究和先进适用技术推广应用", "提高泸沽湖生态环境保护与系统治理水平", ["促进泸沽湖可持续发展"]⟩
theorem rule_1c156a77d699_50 (x : Record) :
    review check_1c156a77d699_50 x = .missing ↔ gap check_1c156a77d699_50 x :=
  missing_iff check_1c156a77d699_50 x
example : tests check_1c156a77d699_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十五条（节选）　供电、供气等行业单位应当推进志愿服务队伍建设，引导志愿者发挥专业优势，指导、帮助用户安全用电用气，推动志愿服务常态化、专业化。
并列四项任务
-/
def check_f0d06874fe7c_55 : Rule := ⟨"供电、供气等行业单位", "推进志愿服务队伍建设", "引导志愿者发挥专业优势", ["指导、帮助用户安全用电用气", "推动志愿服务常态化、专业化"]⟩
theorem rule_f0d06874fe7c_55 (x : Record) :
    review check_f0d06874fe7c_55 x = .missing ↔ gap check_f0d06874fe7c_55 x :=
  missing_iff check_f0d06874fe7c_55 x
example : tests check_f0d06874fe7c_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第十一条（节选）　县级以上地方人民政府及其燃气管理部门和其他负有燃气管理职责的部门、燃气行业协会、燃气企业应当采取多种形式普及燃气相关法律、法规和安全知识，提高全民燃气安全意识。
并列两项任务
-/
def check_ce5c5d4d2554_11 : Rule := ⟨"县级以上地方人民政府及其燃气管理部门和其他负有燃气管理职责的部门、燃气行业协会、燃气企业", "采取多种形式普及燃气相关法律、法规和安全知识", "提高全民燃气安全意识", []⟩
theorem rule_ce5c5d4d2554_11 (x : Record) :
    review check_ce5c5d4d2554_11 x = .missing ↔ gap check_ce5c5d4d2554_11 x :=
  missing_iff check_ce5c5d4d2554_11 x
example : tests check_ce5c5d4d2554_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第五十五条（节选）　燃气管理部门与其他负有燃气管理职责的部门应当建立健全燃气执法协作和安全信息通报机制，加强对燃气经营、燃气使用安全状况等方面的检查。
并列两项任务
-/
def check_ce5c5d4d2554_55 : Rule := ⟨"燃气管理部门与其他负有燃气管理职责的部门", "建立健全燃气执法协作和安全信息通报机制", "加强对燃气经营、燃气使用安全状况等方面的检查", []⟩
theorem rule_ce5c5d4d2554_55 (x : Record) :
    review check_ce5c5d4d2554_55 x = .missing ↔ gap check_ce5c5d4d2554_55 x :=
  missing_iff check_ce5c5d4d2554_55 x
example : tests check_ce5c5d4d2554_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会、残疾人联合会、红十字会等群团组织应当组织动员相关群体、个人，协助政府及其有关部门做好爱国卫生与健康促进相关工作。
并列两项任务
-/
def check_8e0aa98900ac_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会、科学技术协会、残疾人联合会、红十字会等群团组织", "组织动员相关群体、个人", "协助政府及其有关部门做好爱国卫生与健康促进相关工作", []⟩
theorem rule_8e0aa98900ac_8 (x : Record) :
    review check_8e0aa98900ac_8 x = .missing ↔ gap check_8e0aa98900ac_8 x :=
  missing_iff check_8e0aa98900ac_8 x
example : tests check_8e0aa98900ac_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第三十七条（节选）　县级以上地方人民政府卫生健康主管部门、疾病预防控制主管部门应当加强对病媒生物预防控制工作的规划、指导和监督，完善相关标准和规范；
并列两项任务
-/
def check_8e0aa98900ac_37 : Rule := ⟨"县级以上地方人民政府卫生健康主管部门、疾病预防控制主管部门", "加强对病媒生物预防控制工作的规划、指导和监督", "完善相关标准和规范", []⟩
theorem rule_8e0aa98900ac_37 (x : Record) :
    review check_8e0aa98900ac_37 x = .missing ↔ gap check_8e0aa98900ac_37 x :=
  missing_iff check_8e0aa98900ac_37 x
example : tests check_8e0aa98900ac_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第九十七条（节选）　县（市、区）人民政府应当建立健全人民调解、行业调解、行政调解、司法调解等相衔接的物业管理活动纠纷多元调处、化解机制，加强纠纷源头治理。
并列两项任务
-/
def check_c3961b007c34_97 : Rule := ⟨"县（市、区）人民政府", "建立健全人民调解、行业调解、行政调解、司法调解等相衔接的物业管理活动纠纷多元调处、化解机制", "加强纠纷源头治理", []⟩
theorem rule_c3961b007c34_97 (x : Record) :
    review check_c3961b007c34_97 x = .missing ↔ gap check_c3961b007c34_97 x :=
  missing_iff check_c3961b007c34_97 x
example : tests check_c3961b007c34_97 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二十条（节选）　环境保护主管部门及其他负有环境保护监督管理职责的部门、公安机关和人民检察院应当开展协作，建立线索通报、案件移送、资源共享和信息发布等工作机制。
并列两项任务
-/
def check_e344322d1fe5_20 : Rule := ⟨"环境保护主管部门及其他负有环境保护监督管理职责的部门、公安机关和人民检察院", "开展协作", "建立线索通报、案件移送、资源共享和信息发布等工作机制", []⟩
theorem rule_e344322d1fe5_20 (x : Record) :
    review check_e344322d1fe5_20 x = .missing ↔ gap check_e344322d1fe5_20 x :=
  missing_iff check_e344322d1fe5_20 x
example : tests check_e344322d1fe5_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二十七条（节选）　市（州）、县（市、区）人民政府应当建立网格化环境监督管理体系，明确责任人，制定监督管理措施。
并列三项任务
-/
def check_e344322d1fe5_27 : Rule := ⟨"市（州）、县（市、区）人民政府", "建立网格化环境监督管理体系", "明确责任人", ["制定监督管理措施"]⟩
theorem rule_e344322d1fe5_27 (x : Record) :
    review check_e344322d1fe5_27 x = .missing ↔ gap check_e344322d1fe5_27 x :=
  missing_iff check_e344322d1fe5_27 x
example : tests check_e344322d1fe5_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第三十四条（节选）　省、市（州）人民政府应当加大对重点生态功能区的转移支付力度，健全公益林、草原、湿地等生态保护补偿机制。
并列两项任务
-/
def check_e344322d1fe5_34 : Rule := ⟨"省、市（州）人民政府", "加大对重点生态功能区的转移支付力度", "健全公益林、草原、湿地等生态保护补偿机制", []⟩
theorem rule_e344322d1fe5_34 (x : Record) :
    review check_e344322d1fe5_34 x = .missing ↔ gap check_e344322d1fe5_34 x :=
  missing_iff check_e344322d1fe5_34 x
example : tests check_e344322d1fe5_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第十条（节选）　省电信管理机构、广播电视等行政主管部门应当加快推动电信网、广播电视网统筹规划和共建共享，加快推进电信网、广播电视网、互联网三网融合。
并列两项任务
-/
def check_6a83c535926b_10 : Rule := ⟨"省电信管理机构、广播电视等行政主管部门", "加快推动电信网、广播电视网统筹规划和共建共享", "加快推进电信网、广播电视网、互联网三网融合", []⟩
theorem rule_6a83c535926b_10 (x : Record) :
    review check_6a83c535926b_10 x = .missing ↔ gap check_6a83c535926b_10 x :=
  missing_iff check_6a83c535926b_10 x
example : tests check_6a83c535926b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会应当配合省电信管理机构对电信设施建设和保护工作开展监督检查，指导、督促有关单位和个人履行电信设施建设和保护义务。
并列两项任务
-/
def check_6a83c535926b_33 : Rule := ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", "配合省电信管理机构对电信设施建设和保护工作开展监督检查", "指导、督促有关单位和个人履行电信设施建设和保护义务", []⟩
theorem rule_6a83c535926b_33 (x : Record) :
    review check_6a83c535926b_33 x = .missing ↔ gap check_6a83c535926b_33 x :=
  missing_iff check_6a83c535926b_33 x
example : tests check_6a83c535926b_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第六条（节选）　电力设施产权人、管理人应当依法履行保护电力设施安全和维护正常供用电秩序的义务，接受政府有关部门和社会的监督。
并列两项任务
-/
def check_3d0f2a230e2c_6 : Rule := ⟨"电力设施产权人、管理人", "依法履行保护电力设施安全和维护正常供用电秩序的义务", "接受政府有关部门和社会的监督", []⟩
theorem rule_3d0f2a230e2c_6 (x : Record) :
    review check_3d0f2a230e2c_6 x = .missing ↔ gap check_3d0f2a230e2c_6 x :=
  missing_iff check_3d0f2a230e2c_6 x
example : tests check_3d0f2a230e2c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第十二条（节选）　电力设施产权人、管理人应当建立健全安全管理制度，配备专门人员对电力设施定期进行巡视、维护、检修，采取有效措施消除电力设施安全隐患。
并列三项任务
-/
def check_3d0f2a230e2c_12 : Rule := ⟨"电力设施产权人、管理人", "建立健全安全管理制度", "配备专门人员对电力设施定期进行巡视、维护、检修", ["采取有效措施消除电力设施安全隐患"]⟩
theorem rule_3d0f2a230e2c_12 (x : Record) :
    review check_3d0f2a230e2c_12 x = .missing ↔ gap check_3d0f2a230e2c_12 x :=
  missing_iff check_3d0f2a230e2c_12 x
example : tests check_3d0f2a230e2c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第六条（节选）　电梯的生产、经营、管理、维护保养单位和检验、检测机构应当遵守法律法规、安全技术规范以及相关标准，建立健全电梯安全责任制度，落实电梯安全主体责任。
并列三项任务
-/
def check_435a94e3f23a_6 : Rule := ⟨"电梯的生产、经营、管理、维护保养单位和检验、检测机构", "遵守法律法规、安全技术规范以及相关标准", "建立健全电梯安全责任制度", ["落实电梯安全主体责任"]⟩
theorem rule_435a94e3f23a_6 (x : Record) :
    review check_435a94e3f23a_6 x = .missing ↔ gap check_435a94e3f23a_6 x :=
  missing_iff check_435a94e3f23a_6 x
example : tests check_435a94e3f23a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第十条（节选）　知识产权服务相关行业协会应当加强行业自律，组织、引导、支持会员参与知识产权服务。
并列两项任务
-/
def check_679f42f8e08b_10 : Rule := ⟨"知识产权服务相关行业协会", "加强行业自律", "组织、引导、支持会员参与知识产权服务", []⟩
theorem rule_679f42f8e08b_10 (x : Record) :
    review check_679f42f8e08b_10 x = .missing ↔ gap check_679f42f8e08b_10 x :=
  missing_iff check_679f42f8e08b_10 x
example : tests check_679f42f8e08b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十六条（节选）　县级以上地方人民政府及其有关部门应当加强线上线下业务安全管理，采取相应技术措施和其他必要措施，加强风险监测，建立突发事件应急处置机制，做好信息、网络和数据安全工作；
并列五项任务
-/
def check_8b2d32049fc0_16 : Rule := ⟨"县级以上地方人民政府及其有关部门", "加强线上线下业务安全管理", "采取相应技术措施和其他必要措施", ["加强风险监测", "建立突发事件应急处置机制", "做好信息、网络和数据安全工作"]⟩
theorem rule_8b2d32049fc0_16 (x : Record) :
    review check_8b2d32049fc0_16 x = .missing ↔ gap check_8b2d32049fc0_16 x :=
  missing_iff check_8b2d32049fc0_16 x
example : tests check_8b2d32049fc0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第二十一条（节选）　社会信用信息采集、归集、存储、共享、公开、查询和应用单位应当加强信用信息平台安全防护和管理，建立健全安全管理制度，实行信息系统安全等级保护，保障社会信用信息安全。
并列四项任务
-/
def check_cce8bf4aba01_21 : Rule := ⟨"社会信用信息采集、归集、存储、共享、公开、查询和应用单位", "加强信用信息平台安全防护和管理", "建立健全安全管理制度", ["实行信息系统安全等级保护", "保障社会信用信息安全"]⟩
theorem rule_cce8bf4aba01_21 (x : Record) :
    review check_cce8bf4aba01_21 x = .missing ↔ gap check_cce8bf4aba01_21 x :=
  missing_iff check_cce8bf4aba01_21 x
example : tests check_cce8bf4aba01_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第十条（节选）　农业（含种植业、林业、畜牧业、渔业等）行政主管部门应当加强农业科技培训，扶持、建立农业科技实验、示范基地，促进农业先进实用技术的推广、应用和普及，提高农业科技创新和科技成果转化能力。
并列四项任务
-/
def check_25cf2ed37aa3_10 : Rule := ⟨"农业（含种植业、林业、畜牧业、渔业等）行政主管部门", "加强农业科技培训", "扶持、建立农业科技实验、示范基地", ["促进农业先进实用技术的推广、应用和普及", "提高农业科技创新和科技成果转化能力"]⟩
theorem rule_25cf2ed37aa3_10 (x : Record) :
    review check_25cf2ed37aa3_10 x = .missing ↔ gap check_25cf2ed37aa3_10 x :=
  missing_iff check_25cf2ed37aa3_10 x
example : tests check_25cf2ed37aa3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四十五条（节选）　省人民政府发展改革、科学技术、教育等部门应当建立和完善重大科技基础设施和大型科学仪器设备开放共享制度，健全大型科学仪器设备共享服务平台，提供信息查询、需求发布、预约使用等服务，推动重大科技基础设施、大型科学仪器设备的开放共享。
并列四项任务
-/
def check_f741a7a60715_45 : Rule := ⟨"省人民政府发展改革、科学技术、教育等部门", "建立和完善重大科技基础设施和大型科学仪器设备开放共享制度", "健全大型科学仪器设备共享服务平台", ["提供信息查询、需求发布、预约使用等服务", "推动重大科技基础设施、大型科学仪器设备的开放共享"]⟩
theorem rule_f741a7a60715_45 (x : Record) :
    review check_f741a7a60715_45 x = .missing ↔ gap check_f741a7a60715_45 x :=
  missing_iff check_f741a7a60715_45 x
example : tests check_f741a7a60715_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第十三条（节选）　司法行政机关应当加强公共法律服务实体平台建设，指导管理人民调解、行政调解和行业性、专业性调解工作；
并列两项任务
-/
def check_626c251a338b_13 : Rule := ⟨"司法行政机关", "加强公共法律服务实体平台建设", "指导管理人民调解、行政调解和行业性、专业性调解工作", []⟩
theorem rule_626c251a338b_13 (x : Record) :
    review check_626c251a338b_13 x = .missing ↔ gap check_626c251a338b_13 x :=
  missing_iff check_626c251a338b_13 x
example : tests check_626c251a338b_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十九条（节选）　民政、自然资源等部门应当支持红十字会建立遗体和人体器官（组织）捐献者纪念园、纪念墙等设施，开展缅怀活动。
并列两项任务
-/
def check_1228c84fcc44_19 : Rule := ⟨"民政、自然资源等部门", "支持红十字会建立遗体和人体器官（组织）捐献者纪念园、纪念墙等设施", "开展缅怀活动", []⟩
theorem rule_1228c84fcc44_19 (x : Record) :
    review check_1228c84fcc44_19 x = .missing ↔ gap check_1228c84fcc44_19 x :=
  missing_iff check_1228c84fcc44_19 x
example : tests check_1228c84fcc44_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十一条（节选）　高等院校、中等职业学校应当建立学校红十字会基层组织，组织开展与青少年特点相符合的红十字志愿服务活动。
并列两项任务
-/
def check_1228c84fcc44_21 : Rule := ⟨"高等院校、中等职业学校", "建立学校红十字会基层组织", "组织开展与青少年特点相符合的红十字志愿服务活动", []⟩
theorem rule_1228c84fcc44_21 (x : Record) :
    review check_1228c84fcc44_21 x = .missing ↔ gap check_1228c84fcc44_21 x :=
  missing_iff check_1228c84fcc44_21 x
example : tests check_1228c84fcc44_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第十六条（节选）　国家机关、社会团体、企业、事业单位和其他组织应当建立原始记录、统计台账，建立、健全统计资料的审核、签署、交接、归档等管理制度。
并列两项任务
-/
def check_931a7814ace7_16 : Rule := ⟨"国家机关、社会团体、企业、事业单位和其他组织", "建立原始记录、统计台账", "建立、健全统计资料的审核、签署、交接、归档等管理制度", []⟩
theorem rule_931a7814ace7_16 (x : Record) :
    review check_931a7814ace7_16 x = .missing ↔ gap check_931a7814ace7_16 x :=
  missing_iff check_931a7814ace7_16 x
example : tests check_931a7814ace7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五十五条（节选）　省人民政府发展改革、经济和信息化、教育、人力资源社会保障、国资监管等部门应当建立健全产教融合型企业认证制度，建设培育产教融合型企业。
并列两项任务
-/
def check_3198c03cb11b_55 : Rule := ⟨"省人民政府发展改革、经济和信息化、教育、人力资源社会保障、国资监管等部门", "建立健全产教融合型企业认证制度", "建设培育产教融合型企业", []⟩
theorem rule_3198c03cb11b_55 (x : Record) :
    review check_3198c03cb11b_55 x = .missing ↔ gap check_3198c03cb11b_55 x :=
  missing_iff check_3198c03cb11b_55 x
example : tests check_3198c03cb11b_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第六十八条（节选）　地方各级人民政府和有关部门应当采取措施，组织各类转岗、再就业、失业人员以及特殊人群等接受各种形式的职业教育；
并列两项任务
-/
def check_3198c03cb11b_68 : Rule := ⟨"地方各级人民政府和有关部门", "采取措施", "组织各类转岗、再就业、失业人员以及特殊人群等接受各种形式的职业教育", []⟩
theorem rule_3198c03cb11b_68 (x : Record) :
    review check_3198c03cb11b_68 x = .missing ↔ gap check_3198c03cb11b_68 x :=
  missing_iff check_3198c03cb11b_68 x
example : tests check_3198c03cb11b_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十二条（节选）　人民政府应当组织有关部门研究处理，采取必要的保障措施。
并列两项任务
-/
def check_ffaa3a4b6ce0_22 : Rule := ⟨"人民政府", "组织有关部门研究处理", "采取必要的保障措施", []⟩
theorem rule_ffaa3a4b6ce0_22 (x : Record) :
    review check_ffaa3a4b6ce0_22 x = .missing ↔ gap check_ffaa3a4b6ce0_22 x :=
  missing_iff check_ffaa3a4b6ce0_22 x
example : tests check_ffaa3a4b6ce0_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十一条（节选）　企、事业单位应当配备与生产、科研、经营管理相适应的计量检测设备，建立计量检测设备管理目录。
并列两项任务
-/
def check_1cb93e0d50bb_21 : Rule := ⟨"企、事业单位", "配备与生产、科研、经营管理相适应的计量检测设备", "建立计量检测设备管理目录", []⟩
theorem rule_1cb93e0d50bb_21 (x : Record) :
    review check_1cb93e0d50bb_21 x = .missing ↔ gap check_1cb93e0d50bb_21 x :=
  missing_iff check_1cb93e0d50bb_21 x
example : tests check_1cb93e0d50bb_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第七条（节选）　质量服务、检验检测、计量校准、合格评定、信用评价等第三方社会中介机构应当加强规范化和品牌化建设，发挥质量促进服务作用。
并列两项任务
-/
def check_c52b15759124_7 : Rule := ⟨"质量服务、检验检测、计量校准、合格评定、信用评价等第三方社会中介机构", "加强规范化和品牌化建设", "发挥质量促进服务作用", []⟩
theorem rule_c52b15759124_7 (x : Record) :
    review check_c52b15759124_7 x = .missing ↔ gap check_c52b15759124_7 x :=
  missing_iff check_c52b15759124_7 x
example : tests check_c52b15759124_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第十六条（节选）　县级以上地方人民政府应当支持高等院校、科研机构和企业开展质量技术基础及应用研究，实施质量重大科技专项和开展关键核心技术攻关；
并列两项任务
-/
def check_c52b15759124_16 : Rule := ⟨"县级以上地方人民政府", "支持高等院校、科研机构和企业开展质量技术基础及应用研究", "实施质量重大科技专项和开展关键核心技术攻关", []⟩
theorem rule_c52b15759124_16 (x : Record) :
    review check_c52b15759124_16 x = .missing ↔ gap check_c52b15759124_16 x :=
  missing_iff check_c52b15759124_16 x
example : tests check_c52b15759124_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第十九条（节选）　省人民政府发展改革、经济和信息化、科技、财政、国资、市场监督管理等部门应当制定、实施首台（套）重大技术装备奖励、补助政策，建立健全首台（套）重大技术装备检测评定体系，支持企业开展首台（套）重大技术装备示范运用。
并列三项任务
-/
def check_c52b15759124_19 : Rule := ⟨"省人民政府发展改革、经济和信息化、科技、财政、国资、市场监督管理等部门", "制定、实施首台（套）重大技术装备奖励、补助政策", "建立健全首台（套）重大技术装备检测评定体系", ["支持企业开展首台（套）重大技术装备示范运用"]⟩
theorem rule_c52b15759124_19 (x : Record) :
    review check_c52b15759124_19 x = .missing ↔ gap check_c52b15759124_19 x :=
  missing_iff check_c52b15759124_19 x
example : tests check_c52b15759124_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第三十五条（节选）　县级以上地方人民政府产品、工程和服务质量监管部门应当开展质量状况、质量损失率分析研究，创新质量统计方法，建立质量发展指标体系，引导市场主体科学高效利用资源能源，开展质量成本管理，提升质量效益。
并列六项任务
-/
def check_c52b15759124_35 : Rule := ⟨"县级以上地方人民政府产品、工程和服务质量监管部门", "开展质量状况、质量损失率分析研究", "创新质量统计方法", ["建立质量发展指标体系", "引导市场主体科学高效利用资源能源", "开展质量成本管理", "提升质量效益"]⟩
theorem rule_c52b15759124_35 (x : Record) :
    review check_c52b15759124_35 x = .missing ↔ gap check_c52b15759124_35 x :=
  missing_iff check_c52b15759124_35 x
example : tests check_c52b15759124_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第二十九条（节选）　赤水河流域县级以上地方人民政府应当建设废弃土石渣综合利用信息平台，加强对生产建设活动废弃土石渣收集、清运、集中堆放的管理，鼓励开展综合利用。
并列三项任务
-/
def check_f328f43bb027_29 : Rule := ⟨"赤水河流域县级以上地方人民政府", "建设废弃土石渣综合利用信息平台", "加强对生产建设活动废弃土石渣收集、清运、集中堆放的管理", ["鼓励开展综合利用"]⟩
theorem rule_f328f43bb027_29 (x : Record) :
    review check_f328f43bb027_29 x = .missing ↔ gap check_f328f43bb027_29 x :=
  missing_iff check_f328f43bb027_29 x
example : tests check_f328f43bb027_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第八条（节选）　省人民政府发展改革、商务、体育、文化和旅游等部门和相关市（州）、县（市、区）人民政府应当采取措施，推动建设航空运动体验基地和航空飞行营地，支持举办航空体育和无人飞行器等赛事活动，鼓励开展面向大众的飞行培训、航空运动、航空会展、航空文化交流等活动。
并列四项任务
-/
def check_1cce285f864f_8 : Rule := ⟨"省人民政府发展改革、商务、体育、文化和旅游等部门和相关市（州）、县（市、区）人民政府", "采取措施", "推动建设航空运动体验基地和航空飞行营地", ["支持举办航空体育和无人飞行器等赛事活动", "鼓励开展面向大众的飞行培训、航空运动、航空会展、航空文化交流等活动"]⟩
theorem rule_1cce285f864f_8 (x : Record) :
    review check_1cce285f864f_8 x = .missing ↔ gap check_1cce285f864f_8 x :=
  missing_iff check_1cce285f864f_8 x
example : tests check_1cce285f864f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第十条（节选）　省人民政府卫生健康、应急管理等部门应当促进通用航空与医疗应急救护工作融合发展，建立医疗机构与通用航空单位信息共享与协同联动机制，构建航空医疗救护相关标准及规范体系。
并列三项任务
-/
def check_1cce285f864f_10 : Rule := ⟨"省人民政府卫生健康、应急管理等部门", "促进通用航空与医疗应急救护工作融合发展", "建立医疗机构与通用航空单位信息共享与协同联动机制", ["构建航空医疗救护相关标准及规范体系"]⟩
theorem rule_1cce285f864f_10 (x : Record) :
    review check_1cce285f864f_10 x = .missing ↔ gap check_1cce285f864f_10 x :=
  missing_iff check_1cce285f864f_10 x
example : tests check_1cce285f864f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第十一条（节选）　省人民政府经济和信息化、财政、自然资源、生态环境、交通运输、农业农村、林草等部门应当支持通用航空单位开展工业、农业、林业和草原、自然资源勘查、生态环境、通信中继等生产类通用航空服务，促进通用航空在生产作业领域的应用。
并列两项任务
-/
def check_1cce285f864f_11 : Rule := ⟨"省人民政府经济和信息化、财政、自然资源、生态环境、交通运输、农业农村、林草等部门", "支持通用航空单位开展工业、农业、林业和草原、自然资源勘查、生态环境、通信中继等生产类通用航空服务", "促进通用航空在生产作业领域的应用", []⟩
theorem rule_1cce285f864f_11 (x : Record) :
    review check_1cce285f864f_11 x = .missing ↔ gap check_1cce285f864f_11 x :=
  missing_iff check_1cce285f864f_11 x
example : tests check_1cce285f864f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第二十四条（节选）　省人民政府发展改革、经济和信息化、科技等部门和相关市（州）、县（市、区）人民政府应当鼓励建立通用航空业创新平台，整合优势资源，提升科研院所、企事业单位的关键技术开发应用和关键部件的自主研发生产能力；
并列三项任务
-/
def check_1cce285f864f_24 : Rule := ⟨"省人民政府发展改革、经济和信息化、科技等部门和相关市（州）、县（市、区）人民政府", "鼓励建立通用航空业创新平台", "整合优势资源", ["提升科研院所、企事业单位的关键技术开发应用和关键部件的自主研发生产能力"]⟩
theorem rule_1cce285f864f_24 (x : Record) :
    review check_1cce285f864f_24 x = .missing ↔ gap check_1cce285f864f_24 x :=
  missing_iff check_1cce285f864f_24 x
example : tests check_1cce285f864f_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第四十一条（节选）　水利工程管理单位应当加强财务管理，建立健全财务制度，实行账务公开，并接受省人民政府水行政主管部门和财政、审计部门的监督检查。
并列四项任务
-/
def check_5cd03b01ac95_41 : Rule := ⟨"水利工程管理单位", "加强财务管理", "建立健全财务制度", ["实行账务公开", "并接受省人民政府水行政主管部门和财政、审计部门的监督检查"]⟩
theorem rule_5cd03b01ac95_41 (x : Record) :
    review check_5cd03b01ac95_41 x = .missing ↔ gap check_5cd03b01ac95_41 x :=
  missing_iff check_5cd03b01ac95_41 x
example : tests check_5cd03b01ac95_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第三十条（节选）　县级以上地方人民政府食品安全监督管理部门应当建立并公布酒类生产经营者食品安全信用档案，记录许可颁发、日常监督检查结果、违法行为查处等情况；
并列两项任务
-/
def check_c970b2b2d406_30 : Rule := ⟨"县级以上地方人民政府食品安全监督管理部门", "建立并公布酒类生产经营者食品安全信用档案", "记录许可颁发、日常监督检查结果、违法行为查处等情况", []⟩
theorem rule_c970b2b2d406_30 (x : Record) :
    review check_c970b2b2d406_30 x = .missing ↔ gap check_c970b2b2d406_30 x :=
  missing_iff check_c970b2b2d406_30 x
example : tests check_c970b2b2d406_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十八条（节选）　阆中市人民政府及相关部门应当采取有效措施，保护环境协调区内的景观、水体、林草植被、地形地貌。
并列两项任务
-/
def check_0ee331bcb530_18 : Rule := ⟨"阆中市人民政府及相关部门", "采取有效措施", "保护环境协调区内的景观、水体、林草植被、地形地貌", []⟩
theorem rule_0ee331bcb530_18 (x : Record) :
    review check_0ee331bcb530_18 x = .missing ↔ gap check_0ee331bcb530_18 x :=
  missing_iff check_0ee331bcb530_18 x
example : tests check_0ee331bcb530_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第三十条（节选）　执收单位应当建立健全财政票据申领、使用、保管等管理制度，建立健全岗位职责，确定专人负责，加强内部管理。
并列四项任务
-/
def check_9285a0a8458d_30 : Rule := ⟨"执收单位", "建立健全财政票据申领、使用、保管等管理制度", "建立健全岗位职责", ["确定专人负责", "加强内部管理"]⟩
theorem rule_9285a0a8458d_30 (x : Record) :
    review check_9285a0a8458d_30 x = .missing ↔ gap check_9285a0a8458d_30 x :=
  missing_iff check_9285a0a8458d_30 x
example : tests check_9285a0a8458d_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第七十三条（节选）　县级以上地方人民政府应当加强食品安全检验能力建设，整合食品检验资源，建立协调统一高效的食品安全检验体系；
并列三项任务
-/
def check_d040942681ff_73 : Rule := ⟨"县级以上地方人民政府", "加强食品安全检验能力建设", "整合食品检验资源", ["建立协调统一高效的食品安全检验体系"]⟩
theorem rule_d040942681ff_73 (x : Record) :
    review check_d040942681ff_73 x = .missing ↔ gap check_d040942681ff_73 x :=
  missing_iff check_d040942681ff_73 x
example : tests check_d040942681ff_73 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第二十五条（节选）　地方各级人民政府应当加强农村饮用水水源保护工作，实施农村饮用水安全工程，加强农村饮用水水源选择、水质鉴定、监测和卫生防护等工作，改善农村饮用水条件；
并列四项任务
-/
def check_9a7ad601dfb4_25 : Rule := ⟨"地方各级人民政府", "加强农村饮用水水源保护工作", "实施农村饮用水安全工程", ["加强农村饮用水水源选择、水质鉴定、监测和卫生防护等工作", "改善农村饮用水条件"]⟩
theorem rule_9a7ad601dfb4_25 (x : Record) :
    review check_9a7ad601dfb4_25 x = .missing ↔ gap check_9a7ad601dfb4_25 x :=
  missing_iff check_9a7ad601dfb4_25 x
example : tests check_9a7ad601dfb4_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第七条（节选）　县级以上地方人民政府及其有关部门、乡镇人民政府应当加强对高标准农田有关法律法规和政策的宣传，提升全社会严守耕地红线、保护耕地质量、维护粮食安全的意识。
并列两项任务
-/
def check_fb28649ae4bb_7 : Rule := ⟨"县级以上地方人民政府及其有关部门、乡镇人民政府", "加强对高标准农田有关法律法规和政策的宣传", "提升全社会严守耕地红线、保护耕地质量、维护粮食安全的意识", []⟩
theorem rule_fb28649ae4bb_7 (x : Record) :
    review check_fb28649ae4bb_7 x = .missing ↔ gap check_fb28649ae4bb_7 x :=
  missing_iff check_fb28649ae4bb_7 x
example : tests check_fb28649ae4bb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第五条（节选）　高速公路沿线乡镇人民政府应当建立健全基层交通安全协助机制，开展道路交通安全宣传，协助做好本辖区高速公路沿线交通安全工作。
并列三项任务
-/
def check_e5669cdbddaf_5 : Rule := ⟨"高速公路沿线乡镇人民政府", "建立健全基层交通安全协助机制", "开展道路交通安全宣传", ["协助做好本辖区高速公路沿线交通安全工作"]⟩
theorem rule_e5669cdbddaf_5 (x : Record) :
    review check_e5669cdbddaf_5 x = .missing ↔ gap check_e5669cdbddaf_5 x :=
  missing_iff check_e5669cdbddaf_5 x
example : tests check_e5669cdbddaf_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
