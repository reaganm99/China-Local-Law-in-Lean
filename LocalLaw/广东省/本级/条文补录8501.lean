import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二条（节选）　本条例适用于广州南沙的科技创新、产业发展、开放合作、城市发展、规则衔接、综合保障等与深化面向世界的粤港澳全面合作有关的活动。
直接适用与事项核对
-/
def check_c761efce7b55_2 : Rule :=
  ⟨none, "广州南沙的科技创新、产业发展、开放合作、城市发展、规则衔接、综合保障等与深化面向世界的粤港澳全面合作有关的活动", .direct, "本条例", false⟩
theorem rule_c761efce7b55_2 (e : Evidence) :
    review check_c761efce7b55_2 e = expected check_c761efce7b55_2 ↔ applies check_c761efce7b55_2 e :=
  conclusion_iff check_c761efce7b55_2 e
example : tests check_c761efce7b55_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第十九条（节选）　县、自治县人民代表大会常务委员会在街道设立的工作委员会参照本条例执行。
参照执行与事项核对
-/
def check_7fc7232fd51f_19 : Rule :=
  ⟨none, "县、自治县人民代表大会常务委员会在街道设立的工作委员会", .byReference, "本条例执行", false⟩
theorem rule_7fc7232fd51f_19 (e : Evidence) :
    review check_7fc7232fd51f_19 e = expected check_7fc7232fd51f_19 ↔ applies check_7fc7232fd51f_19 e :=
  conclusion_iff check_7fc7232fd51f_19 e
example : tests check_7fc7232fd51f_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第二条（节选）　建设工程不适用本条例规定。
排除适用与事项核对
-/
def check_8eac5d407c67_2 : Rule :=
  ⟨none, "建设工程", .exclude, "本条例规定", false⟩
theorem rule_8eac5d407c67_2 (e : Evidence) :
    review check_8eac5d407c67_2 e = expected check_8eac5d407c67_2 ↔ applies check_8eac5d407c67_2 e :=
  conclusion_iff check_8eac5d407c67_2 e
example : tests check_8eac5d407c67_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二条（节选）　本省行政区域内依法设立的，或者在本省行政区域内依法开展经营活动的各类企业以及企业经营者合法权益的保护工作适用本条例。
直接适用与事项核对
-/
def check_ee848b5b04cf_2 : Rule :=
  ⟨some "本省行政区域内", "依法设立的，或者在本省行政区域内依法开展经营活动的各类企业以及企业经营者合法权益的保护工作", .direct, "本条例", false⟩
theorem rule_ee848b5b04cf_2 (e : Evidence) :
    review check_ee848b5b04cf_2 e = expected check_ee848b5b04cf_2 ↔ applies check_ee848b5b04cf_2 e :=
  conclusion_iff check_ee848b5b04cf_2 e
example : tests check_ee848b5b04cf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第三十六条（节选）　农民专业合作社、实行企业化管理的事业单位和经营者以及个体工商户合法权益的保护，参照本条例执行。
参照执行与事项核对
-/
def check_ee848b5b04cf_36 : Rule :=
  ⟨none, "农民专业合作社、实行企业化管理的事业单位和经营者以及个体工商户合法权益的保护", .byReference, "本条例执行", false⟩
theorem rule_ee848b5b04cf_36 (e : Evidence) :
    review check_ee848b5b04cf_36 e = expected check_ee848b5b04cf_36 ↔ applies check_ee848b5b04cf_36 e :=
  conclusion_iff check_ee848b5b04cf_36 e
example : tests check_ee848b5b04cf_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第二条（节选）　本条例适用于本省海洋经济发展以及相关活动。
直接适用与事项核对
-/
def check_16d08a6506ba_2 : Rule :=
  ⟨none, "本省海洋经济发展以及相关活动", .direct, "本条例", false⟩
theorem rule_16d08a6506ba_2 (e : Evidence) :
    review check_16d08a6506ba_2 e = expected check_16d08a6506ba_2 ↔ applies check_16d08a6506ba_2 e :=
  conclusion_iff check_16d08a6506ba_2 e
example : tests check_16d08a6506ba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第二条（节选）　本条例适用于港澳青年在粤港澳大湾区内地九市的就业创业活动以及相关促进工作。
直接适用与事项核对
-/
def check_7f7d8a5744a6_2 : Rule :=
  ⟨none, "港澳青年在粤港澳大湾区内地九市的就业创业活动以及相关促进工作", .direct, "本条例", false⟩
theorem rule_7f7d8a5744a6_2 (e : Evidence) :
    review check_7f7d8a5744a6_2 e = expected check_7f7d8a5744a6_2 ↔ applies check_7f7d8a5744a6_2 e :=
  conclusion_iff check_7f7d8a5744a6_2 e
example : tests check_7f7d8a5744a6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第五十一条（节选）　驻粤高等学校、科学技术研究开发机构承担本省财政性资金资助项目开展科技成果转化活动的，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_2f3252d08cc9_51 : Rule :=
  ⟨none, "驻粤高等学校、科学技术研究开发机构承担本省财政性资金资助项目开展科技成果转化活动的", .byReference, "本条例有关规定执行", true⟩
theorem rule_2f3252d08cc9_51 (e : Evidence) :
    review check_2f3252d08cc9_51 e = expected check_2f3252d08cc9_51 ↔ applies check_2f3252d08cc9_51 e :=
  conclusion_iff check_2f3252d08cc9_51 e
example : tests check_2f3252d08cc9_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第三十三条（节选）　本省其他地区促进轨道交通发展的相关工作，可以参照本条例执行。
可选参照与事项核对
-/
def check_aa3c24ee55fb_33 : Rule :=
  ⟨none, "本省其他地区促进轨道交通发展的相关工作", .optional, "本条例执行", false⟩
theorem rule_aa3c24ee55fb_33 (e : Evidence) :
    review check_aa3c24ee55fb_33 e = expected check_aa3c24ee55fb_33 ↔ applies check_aa3c24ee55fb_33 e :=
  conclusion_iff check_aa3c24ee55fb_33 e
example : tests check_aa3c24ee55fb_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《广东省促进粤港澳大湾区消费者权益保护协作规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210a15f200687
原文节选
第十条（节选）　粤港澳大湾区内地九市以外的本省其他地级市与香港特别行政区、澳门特别行政区促进消费者权益保护的协作，可以参照本规定执行。
可选参照与事项核对
-/
def check_d5a8fe351d7d_10 : Rule :=
  ⟨none, "粤港澳大湾区内地九市以外的本省其他地级市与香港特别行政区、澳门特别行政区促进消费者权益保护的协作", .optional, "本规定执行", false⟩
theorem rule_d5a8fe351d7d_10 (e : Evidence) :
    review check_d5a8fe351d7d_10 e = expected check_d5a8fe351d7d_10 ↔ applies check_d5a8fe351d7d_10 e :=
  conclusion_iff check_d5a8fe351d7d_10 e
example : tests check_d5a8fe351d7d_10 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第二条（节选）　本条例适用于本省在与香港特别行政区、澳门特别行政区气象合作发展方面开展的气象观测、预报、预警、服务和科技创新等活动及相关促进工作。
直接适用与事项核对
-/
def check_4559c37c485e_2 : Rule :=
  ⟨none, "本省在与香港特别行政区、澳门特别行政区气象合作发展方面开展的气象观测、预报、预警、服务和科技创新等活动及相关促进工作", .direct, "本条例", false⟩
theorem rule_4559c37c485e_2 (e : Evidence) :
    review check_4559c37c485e_2 e = expected check_4559c37c485e_2 ↔ applies check_4559c37c485e_2 e :=
  conclusion_iff check_4559c37c485e_2 e
example : tests check_4559c37c485e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第十五条（节选）　实行企业化管理的事业单位参照本条例执行。
参照执行与事项核对
-/
def check_49e727816ee5_15 : Rule :=
  ⟨none, "实行企业化管理的事业单位", .byReference, "本条例执行", false⟩
theorem rule_49e727816ee5_15 (e : Evidence) :
    review check_49e727816ee5_15 e = expected check_49e727816ee5_15 ↔ applies check_49e727816ee5_15 e :=
  conclusion_iff check_49e727816ee5_15 e
example : tests check_49e727816ee5_15 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第四十九条（节选）　乡、民族乡、镇的人民代表大会和市辖区、不设区的市、县、自治县人民代表大会常务委员会在街道设立的工作机构开展备案审查工作，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_b392c501fc4c_49 : Rule :=
  ⟨none, "乡、民族乡、镇的人民代表大会和市辖区、不设区的市、县、自治县人民代表大会常务委员会在街道设立的工作机构开展备案审查工作", .byReference, "本条例有关规定执行", true⟩
theorem rule_b392c501fc4c_49 (e : Evidence) :
    review check_b392c501fc4c_49 e = expected check_b392c501fc4c_49 ↔ applies check_b392c501fc4c_49 e :=
  conclusion_iff check_b392c501fc4c_49 e
example : tests check_b392c501fc4c_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第二条（节选）　本规定适用于本省各级人大常委会讨论、决定本行政区域的经济建设、政治建设、文化建设、社会建设、生态文明建设中具有长远性、全局性和根本性，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项。
直接适用与事项核对
-/
def check_5feec32a7dcd_2 : Rule :=
  ⟨none, "本省各级人大常委会讨论、决定本行政区域的经济建设、政治建设、文化建设、社会建设、生态文明建设中具有长远性、全局性和根本性，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_5feec32a7dcd_2 (e : Evidence) :
    review check_5feec32a7dcd_2 e = expected check_5feec32a7dcd_2 ↔ applies check_5feec32a7dcd_2 e :=
  conclusion_iff check_5feec32a7dcd_2 e
example : tests check_5feec32a7dcd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第二条（节选）　广东省行政区域内志书、年鉴及地方史的组织编纂、管理与开发利用工作，适用本条例。
直接适用与事项核对
-/
def check_86e00acbdc40_2 : Rule :=
  ⟨none, "广东省行政区域内志书、年鉴及地方史的组织编纂、管理与开发利用工作", .direct, "本条例", false⟩
theorem rule_86e00acbdc40_2 (e : Evidence) :
    review check_86e00acbdc40_2 e = expected check_86e00acbdc40_2 ↔ applies check_86e00acbdc40_2 e :=
  conclusion_iff check_86e00acbdc40_2 e
example : tests check_86e00acbdc40_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第三十一条（节选）　本省行政区域内志书、年鉴、地方史数字出版物的编纂、管理与开发利用，参照本条例执行。
参照执行与事项核对
-/
def check_86e00acbdc40_31 : Rule :=
  ⟨some "本省行政区域内", "志书、年鉴、地方史数字出版物的编纂、管理与开发利用", .byReference, "本条例执行", false⟩
theorem rule_86e00acbdc40_31 (e : Evidence) :
    review check_86e00acbdc40_31 e = expected check_86e00acbdc40_31 ↔ applies check_86e00acbdc40_31 e :=
  conclusion_iff check_86e00acbdc40_31 e
example : tests check_86e00acbdc40_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十七条（节选）　省人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_a9ef6a47ad76_117 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_a9ef6a47ad76_117 (e : Evidence) :
    review check_a9ef6a47ad76_117 e = expected check_a9ef6a47ad76_117 ↔ applies check_a9ef6a47ad76_117 e :=
  conclusion_iff check_a9ef6a47ad76_117 e
example : tests check_a9ef6a47ad76_117 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第二条（节选）　本规定适用于本省城市规划区内国有土地上华侨房屋征收的补偿、安置工作。
直接适用与事项核对
-/
def check_f3b68abb5c63_2 : Rule :=
  ⟨some "本省城市规划区内", "国有土地上华侨房屋征收的补偿、安置工作", .direct, "本规定", false⟩
theorem rule_f3b68abb5c63_2 (e : Evidence) :
    review check_f3b68abb5c63_2 e = expected check_f3b68abb5c63_2 ↔ applies check_f3b68abb5c63_2 e :=
  conclusion_iff check_f3b68abb5c63_2 e
example : tests check_f3b68abb5c63_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第十四条（节选）　征收香港、澳门特别行政区居民、台湾同胞和外籍华人在本省的私有房屋的补偿安置，参照本规定执行。
参照执行与事项核对
-/
def check_f3b68abb5c63_14 : Rule :=
  ⟨none, "征收香港、澳门特别行政区居民、台湾同胞和外籍华人在本省的私有房屋的补偿安置", .byReference, "本规定执行", false⟩
theorem rule_f3b68abb5c63_14 (e : Evidence) :
    review check_f3b68abb5c63_14 e = expected check_f3b68abb5c63_14 ↔ applies check_f3b68abb5c63_14 e :=
  conclusion_iff check_f3b68abb5c63_14 e
example : tests check_f3b68abb5c63_14 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二十九条（节选）　本省行政区域内城镇、工矿区以外的房屋租赁可以参照本条例执行。
可选参照与事项核对
-/
def check_82befb60cb79_29 : Rule :=
  ⟨some "本省行政区域内", "城镇、工矿区以外的房屋租赁", .optional, "本条例执行", false⟩
theorem rule_82befb60cb79_29 (e : Evidence) :
    review check_82befb60cb79_29 e = expected check_82befb60cb79_29 ↔ applies check_82befb60cb79_29 e :=
  conclusion_iff check_82befb60cb79_29 e
example : tests check_82befb60cb79_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第七十三条（节选）　外籍人员子女学校、港澳台子弟学校以及学校以外的其他教育机构的安全工作，可以参照本条例执行。
可选参照与事项核对
-/
def check_1f6be3fb7d81_73 : Rule :=
  ⟨none, "外籍人员子女学校、港澳台子弟学校以及学校以外的其他教育机构的安全工作", .optional, "本条例执行", false⟩
theorem rule_1f6be3fb7d81_73 (e : Evidence) :
    review check_1f6be3fb7d81_73 e = expected check_1f6be3fb7d81_73 ↔ applies check_1f6be3fb7d81_73 e :=
  conclusion_iff check_1f6be3fb7d81_73 e
example : tests check_1f6be3fb7d81_73 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第二条（节选）　本办法适用于本省范围内生产、流通和消费等过程中进行的减量化、再利用、资源化活动。
直接适用与事项核对
-/
def check_c16cb11b4deb_2 : Rule :=
  ⟨none, "本省范围内生产、流通和消费等过程中进行的减量化、再利用、资源化活动", .direct, "本办法", false⟩
theorem rule_c16cb11b4deb_2 (e : Evidence) :
    review check_c16cb11b4deb_2 e = expected check_c16cb11b4deb_2 ↔ applies check_c16cb11b4deb_2 e :=
  conclusion_iff check_c16cb11b4deb_2 e
example : tests check_c16cb11b4deb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第二条（节选）　本办法适用于在本省行政区域内各级各类学校和其他教育机构中专门从事教育教学工作的教师。
直接适用与事项核对
-/
def check_af53c6979373_2 : Rule :=
  ⟨some "在本省行政区域内", "各级各类学校和其他教育机构中专门从事教育教学工作的教师", .direct, "本办法", false⟩
theorem rule_af53c6979373_2 (e : Evidence) :
    review check_af53c6979373_2 e = expected check_af53c6979373_2 ↔ applies check_af53c6979373_2 e :=
  conclusion_iff check_af53c6979373_2 e
example : tests check_af53c6979373_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二条（节选）　本办法适用于在本省行政区域内从事计量活动和实施计量监督管理。
直接适用与事项核对
-/
def check_ee598fe0c04e_2 : Rule :=
  ⟨some "在本省行政区域内", "从事计量活动和实施计量监督管理", .direct, "本办法", false⟩
theorem rule_ee598fe0c04e_2 (e : Evidence) :
    review check_ee598fe0c04e_2 e = expected check_ee598fe0c04e_2 ↔ applies check_ee598fe0c04e_2 e :=
  conclusion_iff check_ee598fe0c04e_2 e
example : tests check_ee598fe0c04e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第二十三条（节选）　外籍华人和港澳同胞居住在本省的眷属，可参照本实施办法执行。
可选参照与事项核对
-/
def check_a17c065ff8c9_23 : Rule :=
  ⟨none, "外籍华人和港澳同胞居住在本省的眷属", .optional, "本实施办法执行", false⟩
theorem rule_a17c065ff8c9_23 (e : Evidence) :
    review check_a17c065ff8c9_23 e = expected check_a17c065ff8c9_23 ↔ applies check_a17c065ff8c9_23 e :=
  conclusion_iff check_a17c065ff8c9_23 e
example : tests check_a17c065ff8c9_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第二条（节选）　本条例适用于在本省行政区域内从事快递业务经营、接受快递服务以及对快递业实施监督管理等活动。
直接适用与事项核对
-/
def check_cddbaa8c4725_2 : Rule :=
  ⟨some "在本省行政区域内", "从事快递业务经营、接受快递服务以及对快递业实施监督管理等活动", .direct, "本条例", false⟩
theorem rule_cddbaa8c4725_2 (e : Evidence) :
    review check_cddbaa8c4725_2 e = expected check_cddbaa8c4725_2 ↔ applies check_cddbaa8c4725_2 e :=
  conclusion_iff check_cddbaa8c4725_2 e
example : tests check_cddbaa8c4725_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第三十三条（节选）　中央驻粤相关机构依法提供政务服务，参照本条例执行。
参照执行与事项核对
-/
def check_dfc53b17879f_33 : Rule :=
  ⟨none, "中央驻粤相关机构依法提供政务服务", .byReference, "本条例执行", false⟩
theorem rule_dfc53b17879f_33 (e : Evidence) :
    review check_dfc53b17879f_33 e = expected check_dfc53b17879f_33 ↔ applies check_dfc53b17879f_33 e :=
  conclusion_iff check_dfc53b17879f_33 e
example : tests check_dfc53b17879f_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第十六条（节选）　村民小组组务、村集体经济组织的资产与财务、社区居民委员会居务等公开参照本条例规定执行。
参照执行与事项核对
-/
def check_1cfec205f617_16 : Rule :=
  ⟨none, "村民小组组务、村集体经济组织的资产与财务、社区居民委员会居务等公开", .byReference, "本条例规定执行", false⟩
theorem rule_1cfec205f617_16 (e : Evidence) :
    review check_1cfec205f617_16 e = expected check_1cfec205f617_16 ↔ applies check_1cfec205f617_16 e :=
  conclusion_iff check_1cfec205f617_16 e
example : tests check_1cfec205f617_16 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第五十条（节选）　村民代表、村务监督委员会成员的推选，以及村民小组长和副组长的选举参照本办法执行。
参照执行与事项核对
-/
def check_d7af62f10d57_50 : Rule :=
  ⟨none, "村民代表、村务监督委员会成员的推选，以及村民小组长和副组长的选举", .byReference, "本办法执行", false⟩
theorem rule_d7af62f10d57_50 (e : Evidence) :
    review check_d7af62f10d57_50 e = expected check_d7af62f10d57_50 ↔ applies check_d7af62f10d57_50 e :=
  conclusion_iff check_d7af62f10d57_50 e
example : tests check_d7af62f10d57_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第二条（节选）　本条例适用于在本省行政区域内从事与水产品质量安全有关的生产、经营和监督管理等活动。
直接适用与事项核对
-/
def check_60ca16bfb4cf_2 : Rule :=
  ⟨some "在本省行政区域内", "从事与水产品质量安全有关的生产、经营和监督管理等活动", .direct, "本条例", false⟩
theorem rule_60ca16bfb4cf_2 (e : Evidence) :
    review check_60ca16bfb4cf_2 e = expected check_60ca16bfb4cf_2 ↔ applies check_60ca16bfb4cf_2 e :=
  conclusion_iff check_60ca16bfb4cf_2 e
example : tests check_60ca16bfb4cf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第二条（节选）　本条例适用于本省行政区域内的江河湖泊、运河、渠道、水库等地表水体和地下水体的污染防治。
直接适用与事项核对
-/
def check_fa0ffd2b5a0f_2 : Rule :=
  ⟨some "本省行政区域内", "的江河湖泊、运河、渠道、水库等地表水体和地下水体的污染防治", .direct, "本条例", false⟩
theorem rule_fa0ffd2b5a0f_2 (e : Evidence) :
    review check_fa0ffd2b5a0f_2 e = expected check_fa0ffd2b5a0f_2 ↔ applies check_fa0ffd2b5a0f_2 e :=
  conclusion_iff check_fa0ffd2b5a0f_2 e
example : tests check_fa0ffd2b5a0f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第二条（节选）　在本省行政区域的河道采砂、河道管理范围内河砂运输及其管理活动，适用本条例。
直接适用与事项核对
-/
def check_bdb86caab565_2 : Rule :=
  ⟨none, "在本省行政区域的河道采砂、河道管理范围内河砂运输及其管理活动", .direct, "本条例", false⟩
theorem rule_bdb86caab565_2 (e : Evidence) :
    review check_bdb86caab565_2 e = expected check_bdb86caab565_2 ↔ applies check_bdb86caab565_2 e :=
  conclusion_iff check_bdb86caab565_2 e
example : tests check_bdb86caab565_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二条（节选）　本条例适用于本省行政区域的法治宣传教育工作。
直接适用与事项核对
-/
def check_b7dbaa5b76f6_2 : Rule :=
  ⟨none, "本省行政区域的法治宣传教育工作", .direct, "本条例", false⟩
theorem rule_b7dbaa5b76f6_2 (e : Evidence) :
    review check_b7dbaa5b76f6_2 e = expected check_b7dbaa5b76f6_2 ↔ applies check_b7dbaa5b76f6_2 e :=
  conclusion_iff check_b7dbaa5b76f6_2 e
example : tests check_b7dbaa5b76f6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第二条（节选）　本条例适用于本省行政区域及管辖水域内渔港的规划、建设、维护、经营和管理，渔业船舶的设计、制造、维修、使用和管理。
直接适用与事项核对
-/
def check_1f04223f90c3_2 : Rule :=
  ⟨none, "本省行政区域及管辖水域内渔港的规划、建设、维护、经营和管理，渔业船舶的设计、制造、维修、使用和管理", .direct, "本条例", false⟩
theorem rule_1f04223f90c3_2 (e : Evidence) :
    review check_1f04223f90c3_2 e = expected check_1f04223f90c3_2 ↔ applies check_1f04223f90c3_2 e :=
  conclusion_iff check_1f04223f90c3_2 e
example : tests check_1f04223f90c3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第二条（节选）　本条例适用于本省行政区域内燃气的规划与建设、经营、使用、设施保护与应急处置以及相关的监督管理活动。
直接适用与事项核对
-/
def check_73217265eb57_2 : Rule :=
  ⟨some "本省行政区域内", "燃气的规划与建设、经营、使用、设施保护与应急处置以及相关的监督管理活动", .direct, "本条例", false⟩
theorem rule_73217265eb57_2 (e : Evidence) :
    review check_73217265eb57_2 e = expected check_73217265eb57_2 ↔ applies check_73217265eb57_2 e :=
  conclusion_iff check_73217265eb57_2 e
example : tests check_73217265eb57_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第二条（节选）　本条例适用于在本省行政区域内开展粤菜产业资源开发、人才培养、文化传承传播等活动。
直接适用与事项核对
-/
def check_d237fbc480b7_2 : Rule :=
  ⟨some "在本省行政区域内", "开展粤菜产业资源开发、人才培养、文化传承传播等活动", .direct, "本条例", false⟩
theorem rule_d237fbc480b7_2 (e : Evidence) :
    review check_d237fbc480b7_2 e = expected check_d237fbc480b7_2 ↔ applies check_d237fbc480b7_2 e :=
  conclusion_iff check_d237fbc480b7_2 e
example : tests check_d237fbc480b7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二条（节选）　本条例适用于我省辖区沿海和内河的航道、航道设施和与通航有关的设施。
直接适用与事项核对
-/
def check_07285a1726b2_2 : Rule :=
  ⟨none, "我省辖区沿海和内河的航道、航道设施和与通航有关的设施", .direct, "本条例", false⟩
theorem rule_07285a1726b2_2 (e : Evidence) :
    review check_07285a1726b2_2 e = expected check_07285a1726b2_2 ↔ applies check_07285a1726b2_2 e :=
  conclusion_iff check_07285a1726b2_2 e
example : tests check_07285a1726b2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第四十二条（节选）　对受委托实施行政执法的组织的行政执法监督，适用本条例。
直接适用与事项核对
-/
def check_c63a87e21e80_42 : Rule :=
  ⟨none, "对受委托实施行政执法的组织的行政执法监督", .direct, "本条例", false⟩
theorem rule_c63a87e21e80_42 (e : Evidence) :
    review check_c63a87e21e80_42 e = expected check_c63a87e21e80_42 ↔ applies check_c63a87e21e80_42 e :=
  conclusion_iff check_c63a87e21e80_42 e
example : tests check_c63a87e21e80_42 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二条（节选）　本条例适用于本省各级人民政府行政机构设置、职责配置、编制核定以及对机构编制工作的监督管理。
直接适用与事项核对
-/
def check_1606ed57b61b_2 : Rule :=
  ⟨none, "本省各级人民政府行政机构设置、职责配置、编制核定以及对机构编制工作的监督管理", .direct, "本条例", false⟩
theorem rule_1606ed57b61b_2 (e : Evidence) :
    review check_1606ed57b61b_2 e = expected check_1606ed57b61b_2 ↔ applies check_1606ed57b61b_2 e :=
  conclusion_iff check_1606ed57b61b_2 e
example : tests check_1606ed57b61b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二条（节选）　本条例适用于本省行政许可的设定、实施、评价与监督检查等监督管理活动。
直接适用与事项核对
-/
def check_dcb392ab084b_2 : Rule :=
  ⟨none, "本省行政许可的设定、实施、评价与监督检查等监督管理活动", .direct, "本条例", false⟩
theorem rule_dcb392ab084b_2 (e : Evidence) :
    review check_dcb392ab084b_2 e = expected check_dcb392ab084b_2 ↔ applies check_dcb392ab084b_2 e :=
  conclusion_iff check_dcb392ab084b_2 e
example : tests check_dcb392ab084b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三十八条（节选）　本省户籍人员在本省行政区域外实施见义勇为的，适用本条例规定。
直接适用与事项核对
-/
def check_7bee37c14c0c_38 : Rule :=
  ⟨none, "本省户籍人员在本省行政区域外实施见义勇为的", .direct, "本条例规定", false⟩
theorem rule_7bee37c14c0c_38 (e : Evidence) :
    review check_7bee37c14c0c_38 e = expected check_7bee37c14c0c_38 ↔ applies check_7bee37c14c0c_38 e :=
  conclusion_iff check_7bee37c14c0c_38 e
example : tests check_7bee37c14c0c_38 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第五十条（节选）　专用铁路、铁路专用线的安全管理参照本条例的规定执行。
参照执行与事项核对
-/
def check_e0da50bc38ba_50 : Rule :=
  ⟨none, "专用铁路、铁路专用线的安全管理", .byReference, "本条例的规定执行", false⟩
theorem rule_e0da50bc38ba_50 (e : Evidence) :
    review check_e0da50bc38ba_50 e = expected check_e0da50bc38ba_50 ↔ applies check_e0da50bc38ba_50 e :=
  conclusion_iff check_e0da50bc38ba_50 e
example : tests check_e0da50bc38ba_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第五十六条（节选）　乡、民族乡、镇人民政府预算的审批监督，参照本条例执行。
参照执行与事项核对
-/
def check_591612901918_56 : Rule :=
  ⟨none, "乡、民族乡、镇人民政府预算的审批监督", .byReference, "本条例执行", false⟩
theorem rule_591612901918_56 (e : Evidence) :
    review check_591612901918_56 e = expected check_591612901918_56 ↔ applies check_591612901918_56 e :=
  conclusion_iff check_591612901918_56 e
example : tests check_591612901918_56 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第三十五条（节选）　华侨和香港、澳门、台湾同胞的公司、企业和其他经济组织或者个人在开发区内投资举办的企业，适用本条例。
直接适用与事项核对
-/
def check_9c7d64412b9d_35 : Rule :=
  ⟨none, "华侨和香港、澳门、台湾同胞的公司、企业和其他经济组织或者个人在开发区内投资举办的企业", .direct, "本条例", false⟩
theorem rule_9c7d64412b9d_35 (e : Evidence) :
    review check_9c7d64412b9d_35 e = expected check_9c7d64412b9d_35 ↔ applies check_9c7d64412b9d_35 e :=
  conclusion_iff check_9c7d64412b9d_35 e
example : tests check_9c7d64412b9d_35 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
