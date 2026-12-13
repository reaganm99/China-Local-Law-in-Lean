import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三条（节选）　本条例所称的农业生态环境，是指农业生物赖以生存和繁衍的各种天然的和经过人工改造的环境因素的总体，包括土壤、水、大气和生物等。
地方用语在完整释义下的个案归类
-/
def check_65d92ce3a959_3 : Rule :=
  ⟨"农业生态环境", "农业生物赖以生存和繁衍的各种天然的和经过人工改造的环境因素的总体，包括土壤、水、大气和生物等"⟩
theorem rule_65d92ce3a959_3 (e : Review) :
    assess check_65d92ce3a959_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_65d92ce3a959_3.term = .yes ∧
      ((e.description check_65d92ce3a959_3.meaning = .yes ∧ e.usage check_65d92ce3a959_3.term = .no) ∨
       (e.description check_65d92ce3a959_3.meaning = .no ∧ e.usage check_65d92ce3a959_3.term = .yes)) :=
  conflict_iff check_65d92ce3a959_3 e
example : tests check_65d92ce3a959_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第二条（节选）　本条例所称的华侨捐赠，是指华侨、华侨社团、华侨投资企业（下称捐赠人）自愿向本省行政区域内依法成立的公益性社会团体和公益性非营利的事业单位（下称受赠人）捐赠财产，用于教育、科学、文化、卫生、体育和环境保护、公共设施建设、赈灾救难济贫、社会福利等公益事业的行为和活动。
地方用语在完整释义下的个案归类
-/
def check_920ea95cbe14_2 : Rule :=
  ⟨"华侨捐赠", "华侨、华侨社团、华侨投资企业（下称捐赠人）自愿向本省行政区域内依法成立的公益性社会团体和公益性非营利的事业单位（下称受赠人）捐赠财产，用于教育、科学、文化、卫生、体育和环境保护、公共设施建设、赈灾救难济贫、社会福利等公益事业的行为和活动"⟩
theorem rule_920ea95cbe14_2 (e : Review) :
    assess check_920ea95cbe14_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_920ea95cbe14_2.term = .yes ∧
      ((e.description check_920ea95cbe14_2.meaning = .yes ∧ e.usage check_920ea95cbe14_2.term = .no) ∨
       (e.description check_920ea95cbe14_2.meaning = .no ∧ e.usage check_920ea95cbe14_2.term = .yes)) :=
  conflict_iff check_920ea95cbe14_2 e
example : tests check_920ea95cbe14_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第六十一条（节选）　本条例所称工资是指用人单位根据国家规定或者劳动合同的约定，依法以货币形式支付给劳动者的劳动报酬，包括计时工资、计件工资、奖金、津贴和补贴、加班加点工资以及特殊情况下支付的工资等，不包括用人单位承担的社会保险费、住房公积金、劳动保护、职工福利和职工教育费用。
地方用语在完整释义下的个案归类
-/
def check_3a48a7636af6_61 : Rule :=
  ⟨"工资", "用人单位根据国家规定或者劳动合同的约定，依法以货币形式支付给劳动者的劳动报酬，包括计时工资、计件工资、奖金、津贴和补贴、加班加点工资以及特殊情况下支付的工资等，不包括用人单位承担的社会保险费、住房公积金、劳动保护、职工福利和职工教育费用"⟩
theorem rule_3a48a7636af6_61 (e : Review) :
    assess check_3a48a7636af6_61 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a48a7636af6_61.term = .yes ∧
      ((e.description check_3a48a7636af6_61.meaning = .yes ∧ e.usage check_3a48a7636af6_61.term = .no) ∨
       (e.description check_3a48a7636af6_61.meaning = .no ∧ e.usage check_3a48a7636af6_61.term = .yes)) :=
  conflict_iff check_3a48a7636af6_61 e
example : tests check_3a48a7636af6_61 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第五十三条（节选）　本条例所称公共视听载体，是指固定在广场、建筑物（构筑物）内外以及公共交通工具内，向公众日常播放节目的视听显示装置，仅发布广告的户外广告设施除外。
地方用语在完整释义下的个案归类
-/
def check_5d84512d94fc_53 : Rule :=
  ⟨"公共视听载体", "固定在广场、建筑物（构筑物）内外以及公共交通工具内，向公众日常播放节目的视听显示装置，仅发布广告的户外广告设施除外"⟩
theorem rule_5d84512d94fc_53 (e : Review) :
    assess check_5d84512d94fc_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5d84512d94fc_53.term = .yes ∧
      ((e.description check_5d84512d94fc_53.meaning = .yes ∧ e.usage check_5d84512d94fc_53.term = .no) ∨
       (e.description check_5d84512d94fc_53.meaning = .no ∧ e.usage check_5d84512d94fc_53.term = .yes)) :=
  conflict_iff check_5d84512d94fc_53 e
example : tests check_5d84512d94fc_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第二条（节选）　本规定所称长三角区域社会保障卡居民服务一卡通（以下简称长三角一卡通），是指在长三角区域内，以社会保障卡作为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域实现一卡多用、跨省通用。
地方用语在完整释义下的个案归类
-/
def check_a0f37e75dc86_2 : Rule :=
  ⟨"长三角区域社会保障卡居民服务一卡通（以下简称长三角一卡通）", "在长三角区域内，以社会保障卡作为载体，在交通出行、旅游观光、文化体验、社会保障、医疗卫生、金融服务等领域实现一卡多用、跨省通用"⟩
theorem rule_a0f37e75dc86_2 (e : Review) :
    assess check_a0f37e75dc86_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a0f37e75dc86_2.term = .yes ∧
      ((e.description check_a0f37e75dc86_2.meaning = .yes ∧ e.usage check_a0f37e75dc86_2.term = .no) ∨
       (e.description check_a0f37e75dc86_2.meaning = .no ∧ e.usage check_a0f37e75dc86_2.term = .yes)) :=
  conflict_iff check_a0f37e75dc86_2 e
example : tests check_a0f37e75dc86_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第四十四条（节选）　本条例所称水库，是指通过人工建造大坝为主要挡水建筑物所形成的，蓄水量在十万立方米以上的，以拦蓄地表径流为主要目的的调洪、蓄水工程，包括集水、挡水、泄水、输水、提水、水力发电、溢洪河道等工程设施，测报、监测、通讯、动力等管理设施，以及库区水域、岛屿和设计洪水位以下河床、滩地等组成的工程体系。
地方用语在完整释义下的个案归类
-/
def check_d62f180aa3a4_44 : Rule :=
  ⟨"水库", "通过人工建造大坝为主要挡水建筑物所形成的，蓄水量在十万立方米以上的，以拦蓄地表径流为主要目的的调洪、蓄水工程，包括集水、挡水、泄水、输水、提水、水力发电、溢洪河道等工程设施，测报、监测、通讯、动力等管理设施，以及库区水域、岛屿和设计洪水位以下河床、滩地等组成的工程体系"⟩
theorem rule_d62f180aa3a4_44 (e : Review) :
    assess check_d62f180aa3a4_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d62f180aa3a4_44.term = .yes ∧
      ((e.description check_d62f180aa3a4_44.meaning = .yes ∧ e.usage check_d62f180aa3a4_44.term = .no) ∨
       (e.description check_d62f180aa3a4_44.meaning = .no ∧ e.usage check_d62f180aa3a4_44.term = .yes)) :=
  conflict_iff check_d62f180aa3a4_44 e
example : tests check_d62f180aa3a4_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普），是指用公众容易理解和接受的方式，传播推广科学技术知识、科学思想和科学方法的行为。
地方用语在完整释义下的个案归类
-/
def check_612dcd9a0340_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "用公众容易理解和接受的方式，传播推广科学技术知识、科学思想和科学方法的行为"⟩
theorem rule_612dcd9a0340_2 (e : Review) :
    assess check_612dcd9a0340_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_612dcd9a0340_2.term = .yes ∧
      ((e.description check_612dcd9a0340_2.meaning = .yes ∧ e.usage check_612dcd9a0340_2.term = .no) ∨
       (e.description check_612dcd9a0340_2.meaning = .no ∧ e.usage check_612dcd9a0340_2.term = .yes)) :=
  conflict_iff check_612dcd9a0340_2 e
example : tests check_612dcd9a0340_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第六十一条（节选）　本条例所称政策性粮食，是指政府指定或者委托粮食经营主体购买、储存、加工、销售，并给予财政、金融等政策性支持的粮食。
地方用语在完整释义下的个案归类
-/
def check_41ab8e815aa6_61 : Rule :=
  ⟨"政策性粮食", "政府指定或者委托粮食经营主体购买、储存、加工、销售，并给予财政、金融等政策性支持的粮食"⟩
theorem rule_41ab8e815aa6_61 (e : Review) :
    assess check_41ab8e815aa6_61 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_41ab8e815aa6_61.term = .yes ∧
      ((e.description check_41ab8e815aa6_61.meaning = .yes ∧ e.usage check_41ab8e815aa6_61.term = .no) ∨
       (e.description check_41ab8e815aa6_61.meaning = .no ∧ e.usage check_41ab8e815aa6_61.term = .yes)) :=
  conflict_iff check_41ab8e815aa6_61 e
example : tests check_41ab8e815aa6_61 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
