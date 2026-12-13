import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十八条（节选）　国家机关及其工作人员有下列行为之一的，由所在单位或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）侵害企业和企业经营管理者合法权益的；（二）包庇或者纵容侵害企业和企业经营管理者合法权益行为的；
按引导语核对前两项的归属
-/
def check_7a3bfb0c86f2_18 : Rule :=
  ⟨"国家机关及其工作人员有下列行为之一的，由所在单位或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "侵害企业和企业经营管理者合法权益的", "包庇或者纵容侵害企业和企业经营管理者合法权益行为的"⟩
theorem rule_7a3bfb0c86f2_18 (e : Evidence) (i : Position) :
    review check_7a3bfb0c86f2_18 e i = .listed ↔
    e.applies check_7a3bfb0c86f2_18 i (words check_7a3bfb0c86f2_18 i) = .yes ∧
    e.fact check_7a3bfb0c86f2_18 i (words check_7a3bfb0c86f2_18 i) = .yes :=
  positive_iff check_7a3bfb0c86f2_18 e i
example : tests check_7a3bfb0c86f2_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第七条（节选）　县级以上人民政府应当采取措施，支持、引导企业开展下列技术改造，提高科技创新能力，提升技术装备水平和劳动生产率：（一）推动技术创新和科技成果转化应用；（二）实施数字化、网络化、智能化改造；
按引导语核对前两项的归属
-/
def check_df579f29d354_7 : Rule :=
  ⟨"县级以上人民政府应当采取措施，支持、引导企业开展下列技术改造，提高科技创新能力，提升技术装备水平和劳动生产率", .member, "推动技术创新和科技成果转化应用", "实施数字化、网络化、智能化改造"⟩
theorem rule_df579f29d354_7 (e : Evidence) (i : Position) :
    review check_df579f29d354_7 e i = .listed ↔
    e.applies check_df579f29d354_7 i (words check_df579f29d354_7 i) = .yes ∧
    e.fact check_df579f29d354_7 i (words check_df579f29d354_7 i) = .yes :=
  positive_iff check_df579f29d354_7 e i
example : tests check_df579f29d354_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第二十九条（节选）　县级以上地方人民政府企业负担监督管理部门和监察、审计、财政、价格、法制等有关部门及其工作人员有下列行为之一的，由所在单位或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）从企业负担监督管理工作中获取非法利益的；（二）包庇或者纵容违法增加企业负担行为的；
按引导语核对前两项的归属
-/
def check_638c84fa5d80_29 : Rule :=
  ⟨"县级以上地方人民政府企业负担监督管理部门和监察、审计、财政、价格、法制等有关部门及其工作人员有下列行为之一的，由所在单位或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "从企业负担监督管理工作中获取非法利益的", "包庇或者纵容违法增加企业负担行为的"⟩
theorem rule_638c84fa5d80_29 (e : Evidence) (i : Position) :
    review check_638c84fa5d80_29 e i = .listed ↔
    e.applies check_638c84fa5d80_29 i (words check_638c84fa5d80_29 i) = .yes ∧
    e.fact check_638c84fa5d80_29 i (words check_638c84fa5d80_29 i) = .yes :=
  positive_iff check_638c84fa5d80_29 e i
example : tests check_638c84fa5d80_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第十二条（节选）　辅警不得从事下列工作：（一）办理涉及国家秘密的事项；（二）案件调查取证、鉴定报告出具、交通事故责任认定；
按引导语核对前两项禁止事项
-/
def check_ef64308d471f_12 : Rule :=
  ⟨"辅警不得从事下列工作", .ban, "办理涉及国家秘密的事项", "案件调查取证、鉴定报告出具、交通事故责任认定"⟩
theorem rule_ef64308d471f_12 (e : Evidence) (i : Position) :
    review check_ef64308d471f_12 e i = .prohibited ↔
    e.applies check_ef64308d471f_12 i (words check_ef64308d471f_12 i) = .yes ∧
    e.fact check_ef64308d471f_12 i (words check_ef64308d471f_12 i) = .yes :=
  positive_iff check_ef64308d471f_12 e i
example : tests check_ef64308d471f_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第三十条（节选）　农产品生产企业、农民专业合作社、家庭农场以及其他农民专业合作经济组织、种植养殖大户以及从事农产品收购的单位或者个人，应当对销售的下列农产品进行包装：（一）无公害农产品、绿色食品、有机食品等认证的农产品，但鲜活畜、禽、水产品除外；（二）新鲜畜、禽、水产品的分割产品以及直接食用的茶叶、菊花、蜂蜜、新鲜果蔬等农产品。
按引导语核对前两项的归属
-/
def check_a962fe5dc407_30 : Rule :=
  ⟨"农产品生产企业、农民专业合作社、家庭农场以及其他农民专业合作经济组织、种植养殖大户以及从事农产品收购的单位或者个人，应当对销售的下列农产品进行包装", .member, "无公害农产品、绿色食品、有机食品等认证的农产品，但鲜活畜、禽、水产品除外", "新鲜畜、禽、水产品的分割产品以及直接食用的茶叶、菊花、蜂蜜、新鲜果蔬等农产品"⟩
theorem rule_a962fe5dc407_30 (e : Evidence) (i : Position) :
    review check_a962fe5dc407_30 e i = .listed ↔
    e.applies check_a962fe5dc407_30 i (words check_a962fe5dc407_30 i) = .yes ∧
    e.fact check_a962fe5dc407_30 i (words check_a962fe5dc407_30 i) = .yes :=
  positive_iff check_a962fe5dc407_30 e i
example : tests check_a962fe5dc407_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第四十三条（节选）　县级以上人民政府交通运输行政主管部门、农村公路管理机构以及乡镇人民政府有下列行为之一，尚未构成犯罪的，由本级或者上一级人民政府、上级人民政府交通运输行政主管部门责令限期改正，予以通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：（一）违法组织农村公路建设项目招标的；（二）违法实施农村公路建设项目和路政管理行政审批的；
按引导语核对前两项的归属
-/
def check_77511b143c63_43 : Rule :=
  ⟨"县级以上人民政府交通运输行政主管部门、农村公路管理机构以及乡镇人民政府有下列行为之一，尚未构成犯罪的，由本级或者上一级人民政府、上级人民政府交通运输行政主管部门责令限期改正，予以通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "违法组织农村公路建设项目招标的", "违法实施农村公路建设项目和路政管理行政审批的"⟩
theorem rule_77511b143c63_43 (e : Evidence) (i : Position) :
    review check_77511b143c63_43 e i = .listed ↔
    e.applies check_77511b143c63_43 i (words check_77511b143c63_43 i) = .yes ∧
    e.fact check_77511b143c63_43 i (words check_77511b143c63_43 i) = .yes :=
  positive_iff check_77511b143c63_43 e i
example : tests check_77511b143c63_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第八条（节选）　《六十条》实施以后，因下列原因之一变更土地界线的，按变动后的界线确定所有权：（一）行政区界变动；（二）农村集体经济组织或乡（镇）、村、村民小组、场合并、分立；
按引导语核对前两项的归属
-/
def check_a790cf29f769_8 : Rule :=
  ⟨"《六十条》实施以后，因下列原因之一变更土地界线的，按变动后的界线确定所有权", .member, "行政区界变动", "农村集体经济组织或乡（镇）、村、村民小组、场合并、分立"⟩
theorem rule_a790cf29f769_8 (e : Evidence) (i : Position) :
    review check_a790cf29f769_8 e i = .listed ↔
    e.applies check_a790cf29f769_8 i (words check_a790cf29f769_8 i) = .yes ∧
    e.fact check_a790cf29f769_8 i (words check_a790cf29f769_8 i) = .yes :=
  positive_iff check_a790cf29f769_8 e i
example : tests check_a790cf29f769_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十七条（节选）　国有土地使用权发生争议，除法律、法规另有规定外，按下列规定处理：（一）一九八二年五月十四日以前使用的，土地使用权属于现使用单位或个人；（二）一九八二年五月十四日至一九八六年十二月三十一日期间，未经批准使用的，退还原使用单位；无法退还或确需继续使用的，补办用地手续，确定使用权。
按引导语核对前两项的归属
-/
def check_a790cf29f769_17 : Rule :=
  ⟨"国有土地使用权发生争议，除法律、法规另有规定外，按下列规定处理", .member, "一九八二年五月十四日以前使用的，土地使用权属于现使用单位或个人", "一九八二年五月十四日至一九八六年十二月三十一日期间，未经批准使用的，退还原使用单位；无法退还或确需继续使用的，补办用地手续，确定使用权"⟩
theorem rule_a790cf29f769_17 (e : Evidence) (i : Position) :
    review check_a790cf29f769_17 e i = .listed ↔
    e.applies check_a790cf29f769_17 i (words check_a790cf29f769_17 i) = .yes ∧
    e.fact check_a790cf29f769_17 i (words check_a790cf29f769_17 i) = .yes :=
  positive_iff check_a790cf29f769_17 e i
example : tests check_a790cf29f769_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第二十三条（节选）　农村居民宅基地使用权发生争议，按照下列规定处理：（一）一九八二年二月十三日以前建房的，按照《办法》规定确定使用权。超标准部分，可临时使用，在村镇规划、房屋改建和分户时核减、调整；（二）一九八二年二月十三日以后建房，已办理用地批准手续的，按照《办法》规定确定使用权。
按引导语核对前两项的归属
-/
def check_a790cf29f769_23 : Rule :=
  ⟨"农村居民宅基地使用权发生争议，按照下列规定处理", .member, "一九八二年二月十三日以前建房的，按照《办法》规定确定使用权。超标准部分，可临时使用，在村镇规划、房屋改建和分户时核减、调整", "一九八二年二月十三日以后建房，已办理用地批准手续的，按照《办法》规定确定使用权"⟩
theorem rule_a790cf29f769_23 (e : Evidence) (i : Position) :
    review check_a790cf29f769_23 e i = .listed ↔
    e.applies check_a790cf29f769_23 i (words check_a790cf29f769_23 i) = .yes ∧
    e.fact check_a790cf29f769_23 i (words check_a790cf29f769_23 i) = .yes :=
  positive_iff check_a790cf29f769_23 e i
example : tests check_a790cf29f769_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第十七条（节选）　土地违法案件调查结束后，县级以上人民政府自然资源主管部门根据调查情况依法作出如下决定：（一）确有应当予以行政处罚的违法行为，违法事实清楚、证据确凿、依据正确、调查审理符合法定程序的，根据情节轻重及具体情况，作出行政处罚决定；（二）对于单位、个人非法批准农用地转用、征收、使用土地，违法违规办理规划许可的，根据情节轻重及具体情况，作出行政处理决定；
按引导语核对前两项的归属
-/
def check_6cdff15f2dab_17 : Rule :=
  ⟨"土地违法案件调查结束后，县级以上人民政府自然资源主管部门根据调查情况依法作出如下决定", .member, "确有应当予以行政处罚的违法行为，违法事实清楚、证据确凿、依据正确、调查审理符合法定程序的，根据情节轻重及具体情况，作出行政处罚决定", "对于单位、个人非法批准农用地转用、征收、使用土地，违法违规办理规划许可的，根据情节轻重及具体情况，作出行政处理决定"⟩
theorem rule_6cdff15f2dab_17 (e : Evidence) (i : Position) :
    review check_6cdff15f2dab_17 e i = .listed ↔
    e.applies check_6cdff15f2dab_17 i (words check_6cdff15f2dab_17 i) = .yes ∧
    e.fact check_6cdff15f2dab_17 i (words check_6cdff15f2dab_17 i) = .yes :=
  positive_iff check_6cdff15f2dab_17 e i
example : tests check_6cdff15f2dab_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第四十五条（节选）　本条例下列用语的含义：（一）城市公共汽车客运服务设施，是指为公共汽车客运服务的停车场、保养场、站务用房、候车亭、站台、站牌以及油汽供配电等设施。（二）城市公共汽车站点，是指供乘客上下车的，为公共汽车客运服务的首末站、途中站。
按引导语核对前两项的归属
-/
def check_6a7ae0dcc4db_45 : Rule :=
  ⟨"本条例下列用语的含义", .member, "城市公共汽车客运服务设施，是指为公共汽车客运服务的停车场、保养场、站务用房、候车亭、站台、站牌以及油汽供配电等设施", "城市公共汽车站点，是指供乘客上下车的，为公共汽车客运服务的首末站、途中站"⟩
theorem rule_6a7ae0dcc4db_45 (e : Evidence) (i : Position) :
    review check_6a7ae0dcc4db_45 e i = .listed ↔
    e.applies check_6a7ae0dcc4db_45 i (words check_6a7ae0dcc4db_45 i) = .yes ∧
    e.fact check_6a7ae0dcc4db_45 i (words check_6a7ae0dcc4db_45 i) = .yes :=
  positive_iff check_6a7ae0dcc4db_45 e i
example : tests check_6a7ae0dcc4db_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第二十四条（节选）　居民委员会主任、副主任的当选人中有妇女的，委员的当选人按得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定：（一）有妇女获得过半数赞成票的，应当首先确定得票最多的妇女当选，其他当选人按得票多少的顺序确定；（二）没有妇女获得过半数赞成票的，应当在委员的应选名额中确定一个名额另行选举妇女委员，其他当选人按得票多少的顺序确定。
按引导语核对前两项的归属
-/
def check_3dc27f4d1066_24 : Rule :=
  ⟨"居民委员会主任、副主任的当选人中有妇女的，委员的当选人按得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定", .member, "有妇女获得过半数赞成票的，应当首先确定得票最多的妇女当选，其他当选人按得票多少的顺序确定", "没有妇女获得过半数赞成票的，应当在委员的应选名额中确定一个名额另行选举妇女委员，其他当选人按得票多少的顺序确定"⟩
theorem rule_3dc27f4d1066_24 (e : Evidence) (i : Position) :
    review check_3dc27f4d1066_24 e i = .listed ↔
    e.applies check_3dc27f4d1066_24 i (words check_3dc27f4d1066_24 i) = .yes ∧
    e.fact check_3dc27f4d1066_24 i (words check_3dc27f4d1066_24 i) = .yes :=
  positive_iff check_3dc27f4d1066_24 e i
example : tests check_3dc27f4d1066_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第十条（节选）　划入基本农田保护区的耕地分为三级：（一）生产条件好、产量高、长期不得占用的耕地，划为一级基本农田；（二）生产条件较好、产量较高、十年内不得占用的耕地，划为二级基本农田；
按引导语核对前两项的归属
-/
def check_65c0a827f5db_10 : Rule :=
  ⟨"划入基本农田保护区的耕地分为三级", .member, "生产条件好、产量高、长期不得占用的耕地，划为一级基本农田", "生产条件较好、产量较高、十年内不得占用的耕地，划为二级基本农田"⟩
theorem rule_65c0a827f5db_10 (e : Evidence) (i : Position) :
    review check_65c0a827f5db_10 e i = .listed ↔
    e.applies check_65c0a827f5db_10 i (words check_65c0a827f5db_10 i) = .yes ∧
    e.fact check_65c0a827f5db_10 i (words check_65c0a827f5db_10 i) = .yes :=
  positive_iff check_65c0a827f5db_10 e i
example : tests check_65c0a827f5db_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四条（节选）　多元化解纠纷应当坚持党委领导、政府主导、综治协调、多方参与、司法推动、法治保障，坚持属地管理与权责统一相结合，并遵循下列原则：（一）公平公正；（二）不违背法律法规和国家政策，尊重公序良俗；
按引导语核对前两项义务
-/
def check_45e59abc919f_4 : Rule :=
  ⟨"多元化解纠纷应当坚持党委领导、政府主导、综治协调、多方参与、司法推动、法治保障，坚持属地管理与权责统一相结合，并遵循下列原则", .must, "公平公正", "不违背法律法规和国家政策，尊重公序良俗"⟩
theorem rule_45e59abc919f_4 (e : Evidence) (i : Position) :
    review check_45e59abc919f_4 e i = .fulfilled ↔
    e.applies check_45e59abc919f_4 i (words check_45e59abc919f_4 i) = .yes ∧
    e.fact check_45e59abc919f_4 i (words check_45e59abc919f_4 i) = .yes :=
  positive_iff check_45e59abc919f_4 e i
example : tests check_45e59abc919f_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第三条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民依法履行应尽的义务，爱护公共财产；（二）组织居民开展创建文明城市、文明小区和文明家庭等多种形式的社会主义精神文明建设活动；
按引导语核对前两项的归属
-/
def check_207c37535c43_3 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民依法履行应尽的义务，爱护公共财产", "组织居民开展创建文明城市、文明小区和文明家庭等多种形式的社会主义精神文明建设活动"⟩
theorem rule_207c37535c43_3 (e : Evidence) (i : Position) :
    review check_207c37535c43_3 e i = .listed ↔
    e.applies check_207c37535c43_3 i (words check_207c37535c43_3 i) = .yes ∧
    e.fact check_207c37535c43_3 i (words check_207c37535c43_3 i) = .yes :=
  positive_iff check_207c37535c43_3 e i
example : tests check_207c37535c43_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十二条（节选）　企业、事业单位违反劳动法律、法规规定，有下列侵犯职工劳动权益情形的，工会应当代表职工与其交涉，要求其采取措施予以改正；单位应当予以研究处理，并向工会作出书面答复；拒不改正的，工会可以请求当地人民政府依法作出处理：（一）不签订、不履行劳动合同或解除劳动合同后未依法给予职工经济补偿的；（二）克扣、拖欠职工工资或不支付加班加点工资的；
按引导语核对前两项的归属
-/
def check_62a0a78be093_22 : Rule :=
  ⟨"企业、事业单位违反劳动法律、法规规定，有下列侵犯职工劳动权益情形的，工会应当代表职工与其交涉，要求其采取措施予以改正；单位应当予以研究处理，并向工会作出书面答复；拒不改正的，工会可以请求当地人民政府依法作出处理", .member, "不签订、不履行劳动合同或解除劳动合同后未依法给予职工经济补偿的", "克扣、拖欠职工工资或不支付加班加点工资的"⟩
theorem rule_62a0a78be093_22 (e : Evidence) (i : Position) :
    review check_62a0a78be093_22 e i = .listed ↔
    e.applies check_62a0a78be093_22 i (words check_62a0a78be093_22 i) = .yes ∧
    e.fact check_62a0a78be093_22 i (words check_62a0a78be093_22 i) = .yes :=
  positive_iff check_62a0a78be093_22 e i
example : tests check_62a0a78be093_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第十三条（节选）　除法律另有规定外，招标投标、政府采购等公共资源交易不得有下列行为：（一）限定供应商、投标人的所有制形式、组织形式或者股权结构；（二）设定与项目的具体特点和实际需要不相适应或者与合同履行无关的条件；
按引导语核对前两项的归属
-/
def check_3156a40e9e32_13 : Rule :=
  ⟨"除法律另有规定外，招标投标、政府采购等公共资源交易不得有下列行为", .member, "限定供应商、投标人的所有制形式、组织形式或者股权结构", "设定与项目的具体特点和实际需要不相适应或者与合同履行无关的条件"⟩
theorem rule_3156a40e9e32_13 (e : Evidence) (i : Position) :
    review check_3156a40e9e32_13 e i = .listed ↔
    e.applies check_3156a40e9e32_13 i (words check_3156a40e9e32_13 i) = .yes ∧
    e.fact check_3156a40e9e32_13 i (words check_3156a40e9e32_13 i) = .yes :=
  positive_iff check_3156a40e9e32_13 e i
example : tests check_3156a40e9e32_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第三十四条（节选）　违反本办法第十五条第二款、第十六条规定，有下列行为之一的，由县级人民政府水行政主管部门责令其停止违法行为、限期采取补救措施，可以按照种植面积对个人处每平方米一元的罚款；对单位处每平方米五元的罚款：（一）在二十五度以上陡坡地种植经济林，未采取水土保持措施，或者采用全垦等不合理的整地种植方式的；（二）在五度以上、二十五度以下荒坡地开垦种植农作物和经济林、整地造林、抚育幼林、种植中药材等，未采取水土保持措施，或者顺坡种植的。
按引导语核对前两项的归属
-/
def check_7613982e552a_34 : Rule :=
  ⟨"违反本办法第十五条第二款、第十六条规定，有下列行为之一的，由县级人民政府水行政主管部门责令其停止违法行为、限期采取补救措施，可以按照种植面积对个人处每平方米一元的罚款；对单位处每平方米五元的罚款", .member, "在二十五度以上陡坡地种植经济林，未采取水土保持措施，或者采用全垦等不合理的整地种植方式的", "在五度以上、二十五度以下荒坡地开垦种植农作物和经济林、整地造林、抚育幼林、种植中药材等，未采取水土保持措施，或者顺坡种植的"⟩
theorem rule_7613982e552a_34 (e : Evidence) (i : Position) :
    review check_7613982e552a_34 e i = .listed ↔
    e.applies check_7613982e552a_34 i (words check_7613982e552a_34 i) = .yes ∧
    e.fact check_7613982e552a_34 i (words check_7613982e552a_34 i) = .yes :=
  positive_iff check_7613982e552a_34 e i
example : tests check_7613982e552a_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三十条（节选）　下列情形不需要申请领取取水许可证：（一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；（二）家庭生活和零星散养、圈养畜禽饮用等少量取水的；
按引导语核对前两项的归属
-/
def check_d947b7882b46_30 : Rule :=
  ⟨"下列情形不需要申请领取取水许可证", .member, "农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的", "家庭生活和零星散养、圈养畜禽饮用等少量取水的"⟩
theorem rule_d947b7882b46_30 (e : Evidence) (i : Position) :
    review check_d947b7882b46_30 e i = .listed ↔
    e.applies check_d947b7882b46_30 i (words check_d947b7882b46_30 i) = .yes ∧
    e.fact check_d947b7882b46_30 i (words check_d947b7882b46_30 i) = .yes :=
  positive_iff check_d947b7882b46_30 e i
example : tests check_d947b7882b46_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第二十二条（节选）　矿山企业职工在安全生产上有以下权利和义务：（一）有权向劳动行政主管部门和工会组织反映矿山安全状况和存在的问题；（二）有权拒绝违章指挥，对危害职工安全、健康的错误决定和行为，有权提出批评、检举和控告；
按引导语核对前两项的归属
-/
def check_f641ea2e23fc_22 : Rule :=
  ⟨"矿山企业职工在安全生产上有以下权利和义务", .member, "有权向劳动行政主管部门和工会组织反映矿山安全状况和存在的问题", "有权拒绝违章指挥，对危害职工安全、健康的错误决定和行为，有权提出批评、检举和控告"⟩
theorem rule_f641ea2e23fc_22 (e : Evidence) (i : Position) :
    review check_f641ea2e23fc_22 e i = .listed ↔
    e.applies check_f641ea2e23fc_22 i (words check_f641ea2e23fc_22 i) = .yes ∧
    e.fact check_f641ea2e23fc_22 i (words check_f641ea2e23fc_22 i) = .yes :=
  positive_iff check_f641ea2e23fc_22 e i
example : tests check_f641ea2e23fc_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第四十八条（节选）　本条例中下列用语的含义：（一）城市道路设施，是指规划红线以内道路及其地上、地下附属设施，包括车行道、人行道、道路分隔带、路肩、路边坡、路边沟、路边广场、步行街、临时占道停车位，以及与道路同步移交的挡土墙、路名牌、护栏、各类杆件、地下综合管廊等。（二）城市桥隧设施，包括跨河桥、立交桥、高架桥、人行天桥、人行地下通道、涵洞、隧道，以及桥名牌、挡土墙、桥栏杆、人行扶梯、限高限长限载标志牌、桥梁测量标志等桥隧附属设施。
按引导语核对前两项的归属
-/
def check_e721475e534e_48 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "城市道路设施，是指规划红线以内道路及其地上、地下附属设施，包括车行道、人行道、道路分隔带、路肩、路边坡、路边沟、路边广场、步行街、临时占道停车位，以及与道路同步移交的挡土墙、路名牌、护栏、各类杆件、地下综合管廊等", "城市桥隧设施，包括跨河桥、立交桥、高架桥、人行天桥、人行地下通道、涵洞、隧道，以及桥名牌、挡土墙、桥栏杆、人行扶梯、限高限长限载标志牌、桥梁测量标志等桥隧附属设施"⟩
theorem rule_e721475e534e_48 (e : Evidence) (i : Position) :
    review check_e721475e534e_48 e i = .listed ↔
    e.applies check_e721475e534e_48 i (words check_e721475e534e_48 i) = .yes ∧
    e.fact check_e721475e534e_48 i (words check_e721475e534e_48 i) = .yes :=
  positive_iff check_e721475e534e_48 e i
example : tests check_e721475e534e_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第十八条（节选）　在引江济淮工程管理范围内，禁止从事下列行为：（一）在行洪、排涝的河道和渠道内设置影响行洪、输水和航运的建筑物、障碍物或者种树及种植高秆作物；（二）倾倒、堆放、排放影响水工程安全运行和船舶通航安全的砂石、泥土、垃圾以及其他废弃物；
按引导语核对前两项禁止事项
-/
def check_69948308459d_18 : Rule :=
  ⟨"在引江济淮工程管理范围内，禁止从事下列行为", .ban, "在行洪、排涝的河道和渠道内设置影响行洪、输水和航运的建筑物、障碍物或者种树及种植高秆作物", "倾倒、堆放、排放影响水工程安全运行和船舶通航安全的砂石、泥土、垃圾以及其他废弃物"⟩
theorem rule_69948308459d_18 (e : Evidence) (i : Position) :
    review check_69948308459d_18 e i = .prohibited ↔
    e.applies check_69948308459d_18 i (words check_69948308459d_18 i) = .yes ∧
    e.fact check_69948308459d_18 i (words check_69948308459d_18 i) = .yes :=
  positive_iff check_69948308459d_18 e i
example : tests check_69948308459d_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第三十条（节选）　国家机关工作人员有下列行为之一，由其所在单位或者上级主管机关给予处分；违反《中华人民共和国治安管理处罚法》的，由公安机关给予治安处罚；构成犯罪的，依法追究刑事责任：（一）有条件组织抗旱而不作为的；（二）拒不服从抗旱水量统一调度的；
按引导语核对前两项的归属
-/
def check_38276d6bed22_30 : Rule :=
  ⟨"国家机关工作人员有下列行为之一，由其所在单位或者上级主管机关给予处分；违反《中华人民共和国治安管理处罚法》的，由公安机关给予治安处罚；构成犯罪的，依法追究刑事责任", .member, "有条件组织抗旱而不作为的", "拒不服从抗旱水量统一调度的"⟩
theorem rule_38276d6bed22_30 (e : Evidence) (i : Position) :
    review check_38276d6bed22_30 e i = .listed ↔
    e.applies check_38276d6bed22_30 i (words check_38276d6bed22_30 i) = .yes ∧
    e.fact check_38276d6bed22_30 i (words check_38276d6bed22_30 i) = .yes :=
  positive_iff check_38276d6bed22_30 e i
example : tests check_38276d6bed22_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第十三条（节选）　教育督导机构对学校实施的教育督导，包括下列事项：（一）学校党的建设、共青团建设、少先队建设以及工会建设等工作情况；（二）依法依规办学办园，提高管理水平和教育教学质量情况；
按引导语核对前两项的归属
-/
def check_96c7bb66ac1e_13 : Rule :=
  ⟨"教育督导机构对学校实施的教育督导，包括下列事项", .member, "学校党的建设、共青团建设、少先队建设以及工会建设等工作情况", "依法依规办学办园，提高管理水平和教育教学质量情况"⟩
theorem rule_96c7bb66ac1e_13 (e : Evidence) (i : Position) :
    review check_96c7bb66ac1e_13 e i = .listed ↔
    e.applies check_96c7bb66ac1e_13 i (words check_96c7bb66ac1e_13 i) = .yes ∧
    e.fact check_96c7bb66ac1e_13 i (words check_96c7bb66ac1e_13 i) = .yes :=
  positive_iff check_96c7bb66ac1e_13 e i
example : tests check_96c7bb66ac1e_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第二十四条（节选）　村民委员会主任、副主任的当选人中有妇女的，委员的当选人按得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定：（一）有妇女获得过半数赞成票的，应当首先确定得票最多的妇女当选，其他当选人按得票多少的顺序确定；（二）没有妇女获得过半数赞成票的，应当在委员的应选名额中确定一个名额另行选举妇女委员，其他当选人按得票多少的顺序确定。
按引导语核对前两项的归属
-/
def check_c9e3feb27a86_24 : Rule :=
  ⟨"村民委员会主任、副主任的当选人中有妇女的，委员的当选人按得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定", .member, "有妇女获得过半数赞成票的，应当首先确定得票最多的妇女当选，其他当选人按得票多少的顺序确定", "没有妇女获得过半数赞成票的，应当在委员的应选名额中确定一个名额另行选举妇女委员，其他当选人按得票多少的顺序确定"⟩
theorem rule_c9e3feb27a86_24 (e : Evidence) (i : Position) :
    review check_c9e3feb27a86_24 e i = .listed ↔
    e.applies check_c9e3feb27a86_24 i (words check_c9e3feb27a86_24 i) = .yes ∧
    e.fact check_c9e3feb27a86_24 i (words check_c9e3feb27a86_24 i) = .yes :=
  positive_iff check_c9e3feb27a86_24 e i
example : tests check_c9e3feb27a86_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第五条（节选）　实施林长制应当推动做好下列工作：（一）推进林业资源网格化和信息化管理，统筹推进自然保护地体系建设，加强生物多样性保护；（二）统筹城乡造林绿化，推动森林城市、森林城镇、森林乡村和森林生态廊道建设，鼓励公民参与造林绿化；
按引导语核对前两项义务
-/
def check_9cdf638a6ef6_5 : Rule :=
  ⟨"实施林长制应当推动做好下列工作", .must, "推进林业资源网格化和信息化管理，统筹推进自然保护地体系建设，加强生物多样性保护", "统筹城乡造林绿化，推动森林城市、森林城镇、森林乡村和森林生态廊道建设，鼓励公民参与造林绿化"⟩
theorem rule_9cdf638a6ef6_5 (e : Evidence) (i : Position) :
    review check_9cdf638a6ef6_5 e i = .fulfilled ↔
    e.applies check_9cdf638a6ef6_5 i (words check_9cdf638a6ef6_5 i) = .yes ∧
    e.fact check_9cdf638a6ef6_5 i (words check_9cdf638a6ef6_5 i) = .yes :=
  positive_iff check_9cdf638a6ef6_5 e i
example : tests check_9cdf638a6ef6_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第四条（节选）　各级气象主管机构的职责：（一）统一管理气象预报的制作与发布，逐步提高预报质量；（二）负责气候资源的开发、利用和保护，参与有关气象灾害防御的决策；
按引导语核对前两项义务
-/
def check_76b96af48ee4_4 : Rule :=
  ⟨"各级气象主管机构的职责", .must, "统一管理气象预报的制作与发布，逐步提高预报质量", "负责气候资源的开发、利用和保护，参与有关气象灾害防御的决策"⟩
theorem rule_76b96af48ee4_4 (e : Evidence) (i : Position) :
    review check_76b96af48ee4_4 e i = .fulfilled ↔
    e.applies check_76b96af48ee4_4 i (words check_76b96af48ee4_4 i) = .yes ∧
    e.fact check_76b96af48ee4_4 i (words check_76b96af48ee4_4 i) = .yes :=
  positive_iff check_76b96af48ee4_4 e i
example : tests check_76b96af48ee4_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第二十六条（节选）　在水工程管理范围内，禁止从事下列活动：（一）在行洪、排涝的河道和渠道内设置影响行洪和输水的建筑物、障碍物或者种植高秆作物或者在堤身种树；（二）倾倒、堆放、排放影响水工程安全运行或污染水体的废弃物；
按引导语核对前两项禁止事项
-/
def check_8c4a1da34f05_26 : Rule :=
  ⟨"在水工程管理范围内，禁止从事下列活动", .ban, "在行洪、排涝的河道和渠道内设置影响行洪和输水的建筑物、障碍物或者种植高秆作物或者在堤身种树", "倾倒、堆放、排放影响水工程安全运行或污染水体的废弃物"⟩
theorem rule_8c4a1da34f05_26 (e : Evidence) (i : Position) :
    review check_8c4a1da34f05_26 e i = .prohibited ↔
    e.applies check_8c4a1da34f05_26 i (words check_8c4a1da34f05_26 i) = .yes ∧
    e.fact check_8c4a1da34f05_26 i (words check_8c4a1da34f05_26 i) = .yes :=
  positive_iff check_8c4a1da34f05_26 e i
example : tests check_8c4a1da34f05_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第十二条（节选）　除《中华人民共和国法律援助法》规定的事项外，当事人因经济困难没有委托代理人的，可以就下列事项向法律援助机构申请法律援助：（一）依法请求行政补偿；（二）因劳动争议请求给付经济补偿、赔偿金；
按引导语核对前两项的归属
-/
def check_fedb2f4f837a_12 : Rule :=
  ⟨"除《中华人民共和国法律援助法》规定的事项外，当事人因经济困难没有委托代理人的，可以就下列事项向法律援助机构申请法律援助", .member, "依法请求行政补偿", "因劳动争议请求给付经济补偿、赔偿金"⟩
theorem rule_fedb2f4f837a_12 (e : Evidence) (i : Position) :
    review check_fedb2f4f837a_12 e i = .listed ↔
    e.applies check_fedb2f4f837a_12 i (words check_fedb2f4f837a_12 i) = .yes ∧
    e.fact check_fedb2f4f837a_12 i (words check_fedb2f4f837a_12 i) = .yes :=
  positive_iff check_fedb2f4f837a_12 e i
example : tests check_fedb2f4f837a_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第十三条（节选）　符合经济困难条件并经有关部门和单位认定的下列人员，因维护自身合法权益申请法律援助的，不受法律援助事项范围限制：（一）特困人员、最低生活保障对象；（二）无固定收入的重度残疾人；
按引导语核对前两项的归属
-/
def check_fedb2f4f837a_13 : Rule :=
  ⟨"符合经济困难条件并经有关部门和单位认定的下列人员，因维护自身合法权益申请法律援助的，不受法律援助事项范围限制", .member, "特困人员、最低生活保障对象", "无固定收入的重度残疾人"⟩
theorem rule_fedb2f4f837a_13 (e : Evidence) (i : Position) :
    review check_fedb2f4f837a_13 e i = .listed ↔
    e.applies check_fedb2f4f837a_13 i (words check_fedb2f4f837a_13 i) = .yes ∧
    e.fact check_fedb2f4f837a_13 i (words check_fedb2f4f837a_13 i) = .yes :=
  positive_iff check_fedb2f4f837a_13 e i
example : tests check_fedb2f4f837a_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第十二条（节选）　县级以上人民政府履行下列消防工作职责：（一）建立消防工作联席会议制度；（二）编制消防规划，并负责组织实施；
按引导语核对前两项义务
-/
def check_797aea3f5e44_12 : Rule :=
  ⟨"县级以上人民政府履行下列消防工作职责", .must, "建立消防工作联席会议制度", "编制消防规划，并负责组织实施"⟩
theorem rule_797aea3f5e44_12 (e : Evidence) (i : Position) :
    review check_797aea3f5e44_12 e i = .fulfilled ↔
    e.applies check_797aea3f5e44_12 i (words check_797aea3f5e44_12 i) = .yes ∧
    e.fact check_797aea3f5e44_12 i (words check_797aea3f5e44_12 i) = .yes :=
  positive_iff check_797aea3f5e44_12 e i
example : tests check_797aea3f5e44_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十四条（节选）　开采地下水时，对下列含水层应当分层开采，不得混合开采：（一）半咸水、咸水、卤水层；（二）已受污染的含水层；
按引导语核对前两项的归属
-/
def check_4cf22a455649_24 : Rule :=
  ⟨"开采地下水时，对下列含水层应当分层开采，不得混合开采", .member, "半咸水、咸水、卤水层", "已受污染的含水层"⟩
theorem rule_4cf22a455649_24 (e : Evidence) (i : Position) :
    review check_4cf22a455649_24 e i = .listed ↔
    e.applies check_4cf22a455649_24 i (words check_4cf22a455649_24 i) = .yes ∧
    e.fact check_4cf22a455649_24 i (words check_4cf22a455649_24 i) = .yes :=
  positive_iff check_4cf22a455649_24 e i
example : tests check_4cf22a455649_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四十一条（节选）　新建物业的配套建筑及设施设备符合下列条件后，建设单位方可办理物业交付手续：（一）水、电纳入城市管网，安装分户计量装置和控制装置，并对物业服务用房、共用部位、共用设施设备以及同一物业管理区域内非住宅用户配置独立的水、电计量装置；（二）在城市管道燃气、集中供热主管网覆盖的区域，完成住宅室内外燃气、供热管道的敷设且与相应管网连接，并按照规划要求安装分户计量装置和控制装置；
按引导语核对前两项的归属
-/
def check_4e5abe519af4_41 : Rule :=
  ⟨"新建物业的配套建筑及设施设备符合下列条件后，建设单位方可办理物业交付手续", .member, "水、电纳入城市管网，安装分户计量装置和控制装置，并对物业服务用房、共用部位、共用设施设备以及同一物业管理区域内非住宅用户配置独立的水、电计量装置", "在城市管道燃气、集中供热主管网覆盖的区域，完成住宅室内外燃气、供热管道的敷设且与相应管网连接，并按照规划要求安装分户计量装置和控制装置"⟩
theorem rule_4e5abe519af4_41 (e : Evidence) (i : Position) :
    review check_4e5abe519af4_41 e i = .listed ↔
    e.applies check_4e5abe519af4_41 i (words check_4e5abe519af4_41 i) = .yes ∧
    e.fact check_4e5abe519af4_41 i (words check_4e5abe519af4_41 i) = .yes :=
  positive_iff check_4e5abe519af4_41 e i
example : tests check_4e5abe519af4_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第五十七条（节选）　物业服务企业应当按照物业服务合同的约定提供物业服务，并且履行下列义务：（一）及时向业主、物业使用人告知安全、合理使用物业的注意事项；（二）听取业主的意见和建议，接受业主监督；
按引导语核对前两项的归属
-/
def check_4e5abe519af4_57 : Rule :=
  ⟨"物业服务企业应当按照物业服务合同的约定提供物业服务，并且履行下列义务", .member, "及时向业主、物业使用人告知安全、合理使用物业的注意事项", "听取业主的意见和建议，接受业主监督"⟩
theorem rule_4e5abe519af4_57 (e : Evidence) (i : Position) :
    review check_4e5abe519af4_57 e i = .listed ↔
    e.applies check_4e5abe519af4_57 i (words check_4e5abe519af4_57 i) = .yes ∧
    e.fact check_4e5abe519af4_57 i (words check_4e5abe519af4_57 i) = .yes :=
  positive_iff check_4e5abe519af4_57 e i
example : tests check_4e5abe519af4_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第二条（节选）　本条例适用于本省行政区域内以下特种行业的治安管理：（一）旅馆业；（二）典当业；
按引导语核对前两项的归属
-/
def check_87282fd196db_2 : Rule :=
  ⟨"本条例适用于本省行政区域内以下特种行业的治安管理", .member, "旅馆业", "典当业"⟩
theorem rule_87282fd196db_2 (e : Evidence) (i : Position) :
    review check_87282fd196db_2 e i = .listed ↔
    e.applies check_87282fd196db_2 i (words check_87282fd196db_2 i) = .yes ∧
    e.fact check_87282fd196db_2 i (words check_87282fd196db_2 i) = .yes :=
  positive_iff check_87282fd196db_2 e i
example : tests check_87282fd196db_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第二十二条（节选）　公安机关对特种行业履行监督检查职责时，可以依法采取下列措施：（一）实地查看经营场所治安管理条件落实情况；（二）检查从业人员身份证件；
按引导语核对前两项的归属
-/
def check_87282fd196db_22 : Rule :=
  ⟨"公安机关对特种行业履行监督检查职责时，可以依法采取下列措施", .member, "实地查看经营场所治安管理条件落实情况", "检查从业人员身份证件"⟩
theorem rule_87282fd196db_22 (e : Evidence) (i : Position) :
    review check_87282fd196db_22 e i = .listed ↔
    e.applies check_87282fd196db_22 i (words check_87282fd196db_22 i) = .yes ∧
    e.fact check_87282fd196db_22 i (words check_87282fd196db_22 i) = .yes :=
  positive_iff check_87282fd196db_22 e i
example : tests check_87282fd196db_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第三十条（节选）　生活垃圾分类处理应当遵守以下规定：（一）可回收物交由资源化利用企业进行回收利用。（二）有害垃圾按照国家和省有关规定进行无害化处理；其中属于危险废物的，按照危险废物处理。
按引导语核对前两项义务
-/
def check_10eb88f5813f_30 : Rule :=
  ⟨"生活垃圾分类处理应当遵守以下规定", .must, "可回收物交由资源化利用企业进行回收利用", "有害垃圾按照国家和省有关规定进行无害化处理；其中属于危险废物的，按照危险废物处理"⟩
theorem rule_10eb88f5813f_30 (e : Evidence) (i : Position) :
    review check_10eb88f5813f_30 e i = .fulfilled ↔
    e.applies check_10eb88f5813f_30 i (words check_10eb88f5813f_30 i) = .yes ∧
    e.fact check_10eb88f5813f_30 i (words check_10eb88f5813f_30 i) = .yes :=
  positive_iff check_10eb88f5813f_30 e i
example : tests check_10eb88f5813f_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第十七条（节选）　科协的经费来源：（一）同级人民政府的行政经费、事业经费及专项经费拨款；（二）团体会员缴纳的会费；
按引导语核对前两项的归属
-/
def check_ac090430a75e_17 : Rule :=
  ⟨"科协的经费来源", .member, "同级人民政府的行政经费、事业经费及专项经费拨款", "团体会员缴纳的会费"⟩
theorem rule_ac090430a75e_17 (e : Evidence) (i : Position) :
    review check_ac090430a75e_17 e i = .listed ↔
    e.applies check_ac090430a75e_17 i (words check_ac090430a75e_17 i) = .yes ∧
    e.fact check_ac090430a75e_17 i (words check_ac090430a75e_17 i) = .yes :=
  positive_iff check_ac090430a75e_17 e i
example : tests check_ac090430a75e_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第三十九条（节选）　本条例中下列用语的含义：（一）民用建筑，是指居住建筑、国家机关办公建筑和商业、服务业、教育、卫生、交通等其他公共建筑，包括工业用地范围内用于办公、生活服务用途的建筑。（二）装配式建筑，是指由预制部品部件在工地装配而成的建筑，包括装配式混凝土建筑、装配式钢结构建筑、装配式木结构建筑等。
按引导语核对前两项的归属
-/
def check_f0a440e9a47d_39 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "民用建筑，是指居住建筑、国家机关办公建筑和商业、服务业、教育、卫生、交通等其他公共建筑，包括工业用地范围内用于办公、生活服务用途的建筑", "装配式建筑，是指由预制部品部件在工地装配而成的建筑，包括装配式混凝土建筑、装配式钢结构建筑、装配式木结构建筑等"⟩
theorem rule_f0a440e9a47d_39 (e : Evidence) (i : Position) :
    review check_f0a440e9a47d_39 e i = .listed ↔
    e.applies check_f0a440e9a47d_39 i (words check_f0a440e9a47d_39 i) = .yes ∧
    e.fact check_f0a440e9a47d_39 i (words check_f0a440e9a47d_39 i) = .yes :=
  positive_iff check_f0a440e9a47d_39 e i
example : tests check_f0a440e9a47d_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第八条（节选）　卫生行政部门的血防职责：（一）实施有关血防工作的法律、法规，拟订血防工作的规章、政策和计划；（二）综合协调血防工作；
按引导语核对前两项义务
-/
def check_8719fa7cbd7e_8 : Rule :=
  ⟨"卫生行政部门的血防职责", .must, "实施有关血防工作的法律、法规，拟订血防工作的规章、政策和计划", "综合协调血防工作"⟩
theorem rule_8719fa7cbd7e_8 (e : Evidence) (i : Position) :
    review check_8719fa7cbd7e_8 e i = .fulfilled ↔
    e.applies check_8719fa7cbd7e_8 i (words check_8719fa7cbd7e_8 i) = .yes ∧
    e.fact check_8719fa7cbd7e_8 i (words check_8719fa7cbd7e_8 i) = .yes :=
  positive_iff check_8719fa7cbd7e_8 e i
example : tests check_8719fa7cbd7e_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十八条（节选）　急性血吸虫病暴发、流行时，当地人民政府应当组织有关部门和机构采取下列措施：（一）抢救、治疗病人；（二）对接触疫水人群进行血吸虫病调查，实施预防性治疗；
按引导语核对前两项义务
-/
def check_8719fa7cbd7e_28 : Rule :=
  ⟨"急性血吸虫病暴发、流行时，当地人民政府应当组织有关部门和机构采取下列措施", .must, "抢救、治疗病人", "对接触疫水人群进行血吸虫病调查，实施预防性治疗"⟩
theorem rule_8719fa7cbd7e_28 (e : Evidence) (i : Position) :
    review check_8719fa7cbd7e_28 e i = .fulfilled ↔
    e.applies check_8719fa7cbd7e_28 i (words check_8719fa7cbd7e_28 i) = .yes ∧
    e.fact check_8719fa7cbd7e_28 i (words check_8719fa7cbd7e_28 i) = .yes :=
  positive_iff check_8719fa7cbd7e_28 e i
example : tests check_8719fa7cbd7e_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第四十四条（节选）　违反本条例规定，有关单位、组织和个人有下列情形之一的，由县级以上人民政府或者有关部门责令限期改正，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）贪污、侵占、截留、挪用见义勇为奖励和保障专项资金或者基金会的基金及其收益的；（二）未按照要求对见义勇为人员及其亲属采取保密或者保护措施并造成严重后果的；
按引导语核对前两项的归属
-/
def check_24a5bc6495e9_44 : Rule :=
  ⟨"违反本条例规定，有关单位、组织和个人有下列情形之一的，由县级以上人民政府或者有关部门责令限期改正，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "贪污、侵占、截留、挪用见义勇为奖励和保障专项资金或者基金会的基金及其收益的", "未按照要求对见义勇为人员及其亲属采取保密或者保护措施并造成严重后果的"⟩
theorem rule_24a5bc6495e9_44 (e : Evidence) (i : Position) :
    review check_24a5bc6495e9_44 e i = .listed ↔
    e.applies check_24a5bc6495e9_44 i (words check_24a5bc6495e9_44 i) = .yes ∧
    e.fact check_24a5bc6495e9_44 i (words check_24a5bc6495e9_44 i) = .yes :=
  positive_iff check_24a5bc6495e9_44 e i
example : tests check_24a5bc6495e9_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三十条（节选）　销售的计量器具应当符合下列条件：（一）有计量检定合格印、证；（二）有中文计量器具名称、生产厂厂名和厂址；
按引导语核对前两项义务
-/
def check_e8ba5ef856ed_30 : Rule :=
  ⟨"销售的计量器具应当符合下列条件", .must, "有计量检定合格印、证", "有中文计量器具名称、生产厂厂名和厂址"⟩
theorem rule_e8ba5ef856ed_30 (e : Evidence) (i : Position) :
    review check_e8ba5ef856ed_30 e i = .fulfilled ↔
    e.applies check_e8ba5ef856ed_30 i (words check_e8ba5ef856ed_30 i) = .yes ∧
    e.fact check_e8ba5ef856ed_30 i (words check_e8ba5ef856ed_30 i) = .yes :=
  positive_iff check_e8ba5ef856ed_30 e i
example : tests check_e8ba5ef856ed_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第四十八条（节选）　计量检定人员有下列行为之一的，由其主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）出具错误数据，给送检一方造成损失的；（二）违反计量检定规程进行计量检定的；
按引导语核对前两项的归属
-/
def check_e8ba5ef856ed_48 : Rule :=
  ⟨"计量检定人员有下列行为之一的，由其主管部门给予行政处分；构成犯罪的，依法追究刑事责任", .member, "出具错误数据，给送检一方造成损失的", "违反计量检定规程进行计量检定的"⟩
theorem rule_e8ba5ef856ed_48 (e : Evidence) (i : Position) :
    review check_e8ba5ef856ed_48 e i = .listed ↔
    e.applies check_e8ba5ef856ed_48 i (words check_e8ba5ef856ed_48 i) = .yes ∧
    e.fact check_e8ba5ef856ed_48 i (words check_e8ba5ef856ed_48 i) = .yes :=
  positive_iff check_e8ba5ef856ed_48 e i
example : tests check_e8ba5ef856ed_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第二十六条（节选）　出租汽车驾驶员应当持出租汽车驾驶员客运资格证上岗，并遵守下列规定：（一）按照出租汽车里程计价表显示的金额收取运费，但与乘客另有约定的除外；（二）在许可的营运区域内营运，不得异地营运，但可以送乘客到异地并载客返程；
按引导语核对前两项的归属
-/
def check_36842c2a0965_26 : Rule :=
  ⟨"出租汽车驾驶员应当持出租汽车驾驶员客运资格证上岗，并遵守下列规定", .member, "按照出租汽车里程计价表显示的金额收取运费，但与乘客另有约定的除外", "在许可的营运区域内营运，不得异地营运，但可以送乘客到异地并载客返程"⟩
theorem rule_36842c2a0965_26 (e : Evidence) (i : Position) :
    review check_36842c2a0965_26 e i = .listed ↔
    e.applies check_36842c2a0965_26 i (words check_36842c2a0965_26 i) = .yes ∧
    e.fact check_36842c2a0965_26 i (words check_36842c2a0965_26 i) = .yes :=
  positive_iff check_36842c2a0965_26 e i
example : tests check_36842c2a0965_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十二条（节选）　除本条例第十一条规定的情形外，风景区内禁止下列活动：（一）开垦农作；（二）放牧牲畜；
按引导语核对前两项的归属
-/
def check_f60178427837_12 : Rule :=
  ⟨"除本条例第十一条规定的情形外，风景区内禁止下列活动", .member, "开垦农作", "放牧牲畜"⟩
theorem rule_f60178427837_12 (e : Evidence) (i : Position) :
    review check_f60178427837_12 e i = .listed ↔
    e.applies check_f60178427837_12 i (words check_f60178427837_12 i) = .yes ∧
    e.fact check_f60178427837_12 i (words check_f60178427837_12 i) = .yes :=
  positive_iff check_f60178427837_12 e i
example : tests check_f60178427837_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
