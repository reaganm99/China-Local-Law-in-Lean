import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第四条（节选）　市或者区人民政府有关管理部门应当按照各自的职责，协同市或者区绿化行政管理部门实施本条例。
依规办理核对
-/
def check_90f9289fdf52_4 : Rule := ⟨"市或者区人民政府有关管理部门", none, .applyRule, "各自的职责",
    "各自的职责", [], some "协同市或者区绿化行政管理部门实施本条例"⟩
theorem rule_90f9289fdf52_4 (e : Evidence) :
    review check_90f9289fdf52_4 e = .unmet ↔ gap check_90f9289fdf52_4 e :=
  gap_iff check_90f9289fdf52_4 e
example : tests check_90f9289fdf52_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第六条（节选）　本市公路的建设和发展应当遵循全面规划、合理布局、确保质量、保障畅通、保护环境、保护耕地、发展绿化、建设改造与管理并重的原则。
原则适用核对
-/
def check_a738fb39af4d_6 : Rule := ⟨"本市公路的建设和发展", none, .principle, "全面规划、合理布局、确保质量、保障畅通、保护环境、保护耕地、发展绿化、建设改造与管理并重的原则",
    "全面规划、合理布局、确保质量、保障畅通、保护环境、保护耕地、发展绿化、建设改造与管理并重的原则", [], none⟩
theorem rule_a738fb39af4d_6 (e : Evidence) :
    review check_a738fb39af4d_6 e = .unmet ↔ gap check_a738fb39af4d_6 e :=
  gap_iff check_a738fb39af4d_6 e
example : tests check_a738fb39af4d_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第九十七条（节选）　财政、审计等部门应当按照各自职责和有关规定，对政府投资举办或者接受政府补贴、补助的养老服务机构的财务状况、政府补贴资金使用情况进行监督。
依规办理核对
-/
def check_47edc0560861_97 : Rule := ⟨"财政、审计等部门", none, .applyRule, "各自职责和有关规定",
    "各自职责和有关规定", [], some "对政府投资举办或者接受政府补贴、补助的养老服务机构的财务状况、政府补贴资金使用情况进行监督"⟩
theorem rule_47edc0560861_97 (e : Evidence) :
    review check_47edc0560861_97 e = .unmet ↔ gap check_47edc0560861_97 e :=
  gap_iff check_47edc0560861_97 e
example : tests check_47edc0560861_97 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_16b1c498444e_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_16b1c498444e_3 (e : Evidence) :
    review check_16b1c498444e_3 e = .unmet ↔ gap check_16b1c498444e_3 e :=
  gap_iff check_16b1c498444e_3 e
example : tests check_16b1c498444e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
原则适用核对
-/
def check_8b94bdea824c_3 : Rule := ⟨"土壤污染防治", none, .principle, "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则",
    "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则", [], none⟩
theorem rule_8b94bdea824c_3 (e : Evidence) :
    review check_8b94bdea824c_3 e = .unmet ↔ gap check_8b94bdea824c_3 e :=
  gap_iff check_8b94bdea824c_3 e
example : tests check_8b94bdea824c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第四条（节选）　地下空间开发应当遵循统筹规划、综合开发、合理利用、安全环保、公共利益优先、地下与地上相协调的原则。
原则适用核对
-/
def check_4e0a855a74b7_4 : Rule := ⟨"地下空间开发", none, .principle, "统筹规划、综合开发、合理利用、安全环保、公共利益优先、地下与地上相协调的原则",
    "统筹规划、综合开发、合理利用、安全环保、公共利益优先、地下与地上相协调的原则", [], none⟩
theorem rule_4e0a855a74b7_4 (e : Evidence) :
    review check_4e0a855a74b7_4 e = .unmet ↔ gap check_4e0a855a74b7_4 e :=
  gap_iff check_4e0a855a74b7_4 e
example : tests check_4e0a855a74b7_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第十四条（节选）　地下空间建设应当遵守国家和本市规定的建设程序。
遵守执行核对
-/
def check_4e0a855a74b7_14 : Rule := ⟨"地下空间建设", none, .observe, "国家和本市规定的建设程序",
    "国家和本市规定的建设程序", [], none⟩
theorem rule_4e0a855a74b7_14 (e : Evidence) :
    review check_4e0a855a74b7_14 e = .unmet ↔ gap check_4e0a855a74b7_14 e :=
  gap_iff check_4e0a855a74b7_14 e
example : tests check_4e0a855a74b7_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第二十七条（节选）　地名的罗马字母拼写，应当符合国家公布的《汉语拼音方案》和《中国地名汉语拼音字母拼写规则》。
符合要求核对
-/
def check_ca0bdcdcb82c_27 : Rule := ⟨"地名的罗马字母拼写，", none, .matchRule, "国家公布的《汉语拼音方案》和《中国地名汉语拼音字母拼写规则》",
    "国家公布的《汉语拼音方案》和《中国地名汉语拼音字母拼写规则》", [], none⟩
theorem rule_ca0bdcdcb82c_27 (e : Evidence) :
    review check_ca0bdcdcb82c_27 e = .unmet ↔ gap check_ca0bdcdcb82c_27 e :=
  gap_iff check_ca0bdcdcb82c_27 e
example : tests check_ca0bdcdcb82c_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第十三条（节选）　地面沉降监测设施和防治设施的新建、改建、扩建，应当符合有关布设方案的要求。
符合要求核对
-/
def check_655bb45f217c_13 : Rule := ⟨"地面沉降监测设施和防治设施的新建、改建、扩建，", none, .matchRule, "有关布设方案的要求",
    "有关布设方案的要求", [], none⟩
theorem rule_655bb45f217c_13 (e : Evidence) :
    review check_655bb45f217c_13 e = .unmet ↔ gap check_655bb45f217c_13 e :=
  gap_iff check_655bb45f217c_13 e
example : tests check_655bb45f217c_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第四十九条（节选）　修改城乡规划，应当依照本条例第二章有关规定，履行听取意见、审议、报批、备案和公开等程序。
依规办理核对
-/
def check_f9563f9fdfd6_49 : Rule := ⟨"修改城乡规划，", none, .applyRule, "本条例第二章有关规定",
    "本条例第二章有关规定", [], some "履行听取意见、审议、报批、备案和公开等程序"⟩
theorem rule_f9563f9fdfd6_49 (e : Evidence) :
    review check_f9563f9fdfd6_49 e = .unmet ↔ gap check_f9563f9fdfd6_49 e :=
  gap_iff check_f9563f9fdfd6_49 e
example : tests check_f9563f9fdfd6_49 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五十九条（节选）　植物栽种和养护作业应当符合绿化建设和养护技术规范中的扬尘污染防治要求。
符合要求核对
-/
def check_8cf39f0bccc5_59 : Rule := ⟨"植物栽种和养护作业", none, .matchRule, "绿化建设和养护技术规范中的扬尘污染防治要求",
    "绿化建设和养护技术规范中的扬尘污染防治要求", [], none⟩
theorem rule_8cf39f0bccc5_59 (e : Evidence) :
    review check_8cf39f0bccc5_59 e = .unmet ↔ gap check_8cf39f0bccc5_59 e :=
  gap_iff check_8cf39f0bccc5_59 e
example : tests check_8cf39f0bccc5_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_60170d42a2fb_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_60170d42a2fb_2 (e : Evidence) :
    review check_60170d42a2fb_2 e = .unmet ↔ gap check_60170d42a2fb_2 e :=
  gap_iff check_60170d42a2fb_2 e
example : tests check_60170d42a2fb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第二条（节选）　凡在本市行政区域内的公共道路、露天公共场所和水上举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
遵守执行核对
-/
def check_eb353d980f9d_2 : Rule := ⟨"凡在本市行政区域内的公共道路、露天公共场所和水上举行集会、游行、示威，", some "本市行政区域内", .observe, "《中华人民共和国集会游行示威法》和本办法",
    "《中华人民共和国集会游行示威法》和本办法", [], none⟩
theorem rule_eb353d980f9d_2 (e : Evidence) :
    review check_eb353d980f9d_2 e = .unmet ↔ gap check_eb353d980f9d_2 e :=
  gap_iff check_eb353d980f9d_2 e
example : tests check_eb353d980f9d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三条（节选）　家政服务业的管理应当遵循促进行业发展、监管和服务相结合、平等保护各方合法权益的原则。
原则适用核对
-/
def check_473182527b7b_3 : Rule := ⟨"家政服务业的管理", none, .principle, "促进行业发展、监管和服务相结合、平等保护各方合法权益的原则",
    "促进行业发展、监管和服务相结合、平等保护各方合法权益的原则", [], none⟩
theorem rule_473182527b7b_3 (e : Evidence) :
    review check_473182527b7b_3 e = .unmet ↔ gap check_473182527b7b_3 e :=
  gap_iff check_473182527b7b_3 e
example : tests check_473182527b7b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位以及其他组织和公民应当遵守本条例。
遵守执行核对
-/
def check_23c078f79e1b_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位以及其他组织和公民", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_23c078f79e1b_2 (e : Evidence) :
    review check_23c078f79e1b_2 e = .unmet ↔ gap check_23c078f79e1b_2 e :=
  gap_iff check_23c078f79e1b_2 e
example : tests check_23c078f79e1b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第五十二条（节选）　民营经济组织从事生产经营活动应当遵守劳动用工、安全生产、职业卫生、社会保障、生态环境、质量标准、知识产权、网络和数据安全、财政税收、金融等方面的法律、法规；
遵守执行核对
-/
def check_c452535b2b0c_52 : Rule := ⟨"民营经济组织从事生产经营活动", none, .observe, "劳动用工、安全生产、职业卫生、社会保障、生态环境、质量标准、知识产权、网络和数据安全、财政税收、金融等方面的法律、法规",
    "劳动用工、安全生产、职业卫生、社会保障、生态环境、质量标准、知识产权、网络和数据安全、财政税收、金融等方面的法律、法规", [], none⟩
theorem rule_c452535b2b0c_52 (e : Evidence) :
    review check_c452535b2b0c_52 e = .unmet ↔ gap check_c452535b2b0c_52 e :=
  gap_iff check_c452535b2b0c_52 e
example : tests check_c452535b2b0c_52 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二十三条（节选）　经营者和托运人在上海航运交易所从事水路货物运输交易，应当遵守国家对航运交易所规定的交易规则。
遵守执行核对
-/
def check_8e8be50d9280_23 : Rule := ⟨"经营者和托运人在上海航运交易所从事水路货物运输交易，", none, .observe, "国家对航运交易所规定的交易规则",
    "国家对航运交易所规定的交易规则", [], none⟩
theorem rule_8e8be50d9280_23 (e : Evidence) :
    review check_8e8be50d9280_23 e = .unmet ↔ gap check_8e8be50d9280_23 e :=
  gap_iff check_8e8be50d9280_23 e
example : tests check_8e8be50d9280_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十二条（节选）　设立清真食堂或者提供清真伙食的单位，采购、加工、制作、储运、销售清真食品，应当符合清真要求。
符合要求核对
-/
def check_75d74e810280_22 : Rule := ⟨"设立清真食堂或者提供清真伙食的单位，采购、加工、制作、储运、销售清真食品，", none, .matchRule, "清真要求",
    "清真要求", [], none⟩
theorem rule_75d74e810280_22 (e : Evidence) :
    review check_75d74e810280_22 e = .unmet ↔ gap check_75d74e810280_22 e :=
  gap_iff check_75d74e810280_22 e
example : tests check_75d74e810280_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第十八条（节选）　本市相关控制性详细规划的编制，应当符合生态保护红线的控制要求。
符合要求核对
-/
def check_5065a928fc91_18 : Rule := ⟨"本市相关控制性详细规划的编制，", none, .matchRule, "生态保护红线的控制要求",
    "生态保护红线的控制要求", [], none⟩
theorem rule_5065a928fc91_18 (e : Evidence) :
    review check_5065a928fc91_18 e = .unmet ↔ gap check_5065a928fc91_18 e :=
  gap_iff check_5065a928fc91_18 e
example : tests check_5065a928fc91_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三条（节选）　社会救助工作应当遵循公开、公平、公正、及时的原则。
原则适用核对
-/
def check_f63336d1b683_3 : Rule := ⟨"社会救助工作", none, .principle, "公开、公平、公正、及时的原则",
    "公开、公平、公正、及时的原则", [], none⟩
theorem rule_f63336d1b683_3 (e : Evidence) :
    review check_f63336d1b683_3 e = .unmet ↔ gap check_f63336d1b683_3 e :=
  gap_iff check_f63336d1b683_3 e
example : tests check_f63336d1b683_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十二条（节选）　承储政府粮食储备的企业或者其他组织应当按照国家有关规定，实行储备与商业性经营业务分开。
依规办理核对
-/
def check_184b7bdb6999_22 : Rule := ⟨"承储政府粮食储备的企业或者其他组织", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "实行储备与商业性经营业务分开"⟩
theorem rule_184b7bdb6999_22 (e : Evidence) :
    review check_184b7bdb6999_22 e = .unmet ↔ gap check_184b7bdb6999_22 e :=
  gap_iff check_184b7bdb6999_22 e
example : tests check_184b7bdb6999_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三十二条（节选）　有防汛任务的部门和单位应当结合本部门、本单位的防汛需要，组织或者落实防汛抢险队伍；
结合因素核对
-/
def check_80cb2a349fed_32 : Rule := ⟨"有防汛任务的部门和单位", none, .consider, "本部门、本单位的防汛需要",
    "本部门、本单位的防汛需要", [], some "组织或者落实防汛抢险队伍"⟩
theorem rule_80cb2a349fed_32 (e : Evidence) :
    review check_80cb2a349fed_32 e = .unmet ↔ gap check_80cb2a349fed_32 e :=
  gap_iff check_80cb2a349fed_32 e
example : tests check_80cb2a349fed_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第十一条（节选）　电动自行车生产者、进口商应当按照国家有关规定，委托经国家指定的认证机构对其生产或者进口的电动自行车进行强制性产品认证。
依规办理核对
-/
def check_6ce655c35f24_11 : Rule := ⟨"电动自行车生产者、进口商", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "委托经国家指定的认证机构对其生产或者进口的电动自行车进行强制性产品认证"⟩
theorem rule_6ce655c35f24_11 (e : Evidence) :
    review check_6ce655c35f24_11 e = .unmet ↔ gap check_6ce655c35f24_11 e :=
  gap_iff check_6ce655c35f24_11 e
example : tests check_6ce655c35f24_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三条（节选）　预算审查监督应当坚持依法实施、公开透明、全面规范、注重实效的原则。
原则适用核对
-/
def check_9b22b1f1488f_3 : Rule := ⟨"预算审查监督", none, .principle, "依法实施、公开透明、全面规范、注重实效的原则",
    "依法实施", ["公开透明", "全面规范", "注重实效"], none⟩
theorem rule_9b22b1f1488f_3 (e : Evidence) :
    review check_9b22b1f1488f_3 e = .unmet ↔ gap check_9b22b1f1488f_3 e :=
  gap_iff check_9b22b1f1488f_3 e
example : tests check_9b22b1f1488f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第二条（节选）　本市行政区域内食用农产品的生产、贮存和运输、市场销售，农业投入品的经营、使用，应当遵守本条例的有关规定。
遵守执行核对
-/
def check_aabc3adf7d85_2 : Rule := ⟨"本市行政区域内食用农产品的生产、贮存和运输、市场销售，农业投入品的经营、使用，", some "本市行政区域内", .observe, "本条例的有关规定",
    "本条例的有关规定", [], none⟩
theorem rule_aabc3adf7d85_2 (e : Evidence) :
    review check_aabc3adf7d85_2 e = .unmet ↔ gap check_aabc3adf7d85_2 e :=
  gap_iff check_aabc3adf7d85_2 e
example : tests check_aabc3adf7d85_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
