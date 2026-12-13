import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第三十三条（节选）　违反本条例第十八条规定，为侵犯他人专利权、假冒专利提供制造、销售、使用便利条件的，由专利管理部门责令改正，
责令改正事项核对
-/
def check_eff5ff5e8164_33 : Rule :=
  ⟨"违反本条例第十八条规定，为侵犯他人专利权、假冒专利提供制造、销售、使用便利条件的", "专利管理部门", "改正", .unspecified⟩
theorem rule_eff5ff5e8164_33 (e : Evidence) :
    review check_eff5ff5e8164_33 e = .matched ↔ confirmed check_eff5ff5e8164_33 e :=
  matched_iff check_eff5ff5e8164_33 e
example : tests check_eff5ff5e8164_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第五十二条（节选）　违反本条例第三十五条第三项规定，出借、出租人力资源服务许可证的，由登记地的设区的市或者县级人民政府人力资源社会保障行政部门责令改正；
责令改正事项核对
-/
def check_9384ca51bc0b_52 : Rule :=
  ⟨"违反本条例第三十五条第三项规定，出借、出租人力资源服务许可证的", "登记地的设区的市或者县级人民政府人力资源社会保障行政部门", "改正", .unspecified⟩
theorem rule_9384ca51bc0b_52 (e : Evidence) :
    review check_9384ca51bc0b_52 e = .matched ↔ confirmed check_9384ca51bc0b_52 e :=
  matched_iff check_9384ca51bc0b_52 e
example : tests check_9384ca51bc0b_52 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第二十条（节选）　违反本条例第十四条规定，擅自改变体育场地使用性质的，由体育行政主管部门会同土地管理部门和城市规划部门责令限期改正，
责令限期改正事项核对
-/
def check_ad8573023733_20 : Rule :=
  ⟨"违反本条例第十四条规定，擅自改变体育场地使用性质的", "体育行政主管部门会同土地管理部门和城市规划部门", "改正", .deadline⟩
theorem rule_ad8573023733_20 (e : Evidence) :
    review check_ad8573023733_20 e = .matched ↔ confirmed check_ad8573023733_20 e :=
  matched_iff check_ad8573023733_20 e
example : tests check_ad8573023733_20 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十条（节选）　违反本条例第三十五条第二款规定，城市公共汽车客运经营者未按照协议约定组织运营，擅自停止或者改变客运线路运营服务的，由设区的市、县（市）人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构责令其改正，
责令改正事项核对
-/
def check_b794883fe0ab_50 : Rule :=
  ⟨"违反本条例第三十五条第二款规定，城市公共汽车客运经营者未按照协议约定组织运营，擅自停止或者改变客运线路运营服务的", "设区的市、县（市）人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构", "其改正", .unspecified⟩
theorem rule_b794883fe0ab_50 (e : Evidence) :
    review check_b794883fe0ab_50 e = .matched ↔ confirmed check_b794883fe0ab_50 e :=
  matched_iff check_b794883fe0ab_50 e
example : tests check_b794883fe0ab_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第三十条（节选）　违反本条例第七条第一款、第二款规定，合同提供方未在其经营、服务场所或者网站公示含有格式条款的合同文本的，或者未按照规定将含有格式条款的通知、须知、声明、说明、店堂告示、数据电文、凭证、单据等设置或者张贴于经营、服务场所显著位置的，由市场监督管理部门责令限期改正；
责令限期改正事项核对
-/
def check_27510068e21b_30 : Rule :=
  ⟨"违反本条例第七条第一款、第二款规定，合同提供方未在其经营、服务场所或者网站公示含有格式条款的合同文本的，或者未按照规定将含有格式条款的通知、须知、声明、说明、店堂告示、数据电文、凭证、单据等设置或者张贴于经营、服务场所显著位置的", "市场监督管理部门", "改正", .deadline⟩
theorem rule_27510068e21b_30 (e : Evidence) :
    review check_27510068e21b_30 e = .matched ↔ confirmed check_27510068e21b_30 e :=
  matched_iff check_27510068e21b_30 e
example : tests check_27510068e21b_30 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十八条（节选）　违反本条例第三十三条第一款规定，城镇污水处理设施维护运营单位、污泥处理单位未执行污泥转移联单制度，或者未如实填写污泥转移联单中相关信息，导致污泥流向、用途、用量等不可跟踪的，由县级人民政府城镇排水主管部门责令改正，
责令改正事项核对
-/
def check_1bb91f5e4999_58 : Rule :=
  ⟨"违反本条例第三十三条第一款规定，城镇污水处理设施维护运营单位、污泥处理单位未执行污泥转移联单制度，或者未如实填写污泥转移联单中相关信息，导致污泥流向、用途、用量等不可跟踪的", "县级人民政府城镇排水主管部门", "改正", .unspecified⟩
theorem rule_1bb91f5e4999_58 (e : Evidence) :
    review check_1bb91f5e4999_58 e = .matched ↔ confirmed check_1bb91f5e4999_58 e :=
  matched_iff check_1bb91f5e4999_58 e
example : tests check_1bb91f5e4999_58 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第四十二条（节选）　违反本办法规定，侵害妇女文化教育权益、劳动和社会保障权益、人身和财产权益以及婚姻家庭权益的，由其所在单位、主管部门或者上级机关责令改正，
责令改正事项核对
-/
def check_33663d30cb0a_42 : Rule :=
  ⟨"违反本办法规定，侵害妇女文化教育权益、劳动和社会保障权益、人身和财产权益以及婚姻家庭权益的", "其所在单位、主管部门或者上级机关", "改正", .unspecified⟩
theorem rule_33663d30cb0a_42 (e : Evidence) :
    review check_33663d30cb0a_42 e = .matched ↔ confirmed check_33663d30cb0a_42 e :=
  matched_iff check_33663d30cb0a_42 e
example : tests check_33663d30cb0a_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十八条（节选）　违反本条例第十二条第一款规定，擅自从事互联网视听节目服务的，由县级以上广播电视行政主管部门责令改正，
责令改正事项核对
-/
def check_8980488282e3_28 : Rule :=
  ⟨"违反本条例第十二条第一款规定，擅自从事互联网视听节目服务的", "县级以上广播电视行政主管部门", "改正", .unspecified⟩
theorem rule_8980488282e3_28 (e : Evidence) :
    review check_8980488282e3_28 e = .matched ↔ confirmed check_8980488282e3_28 e :=
  matched_iff check_8980488282e3_28 e
example : tests check_8980488282e3_28 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十九条（节选）　违反本条例第十三条规定，未按照许可证载明或者备案的事项从事互联网视听节目服务的，或者违反规定播出时政类视听新闻节目的，由县级以上人民政府广播电视行政主管部门责令改正，
责令改正事项核对
-/
def check_8980488282e3_29 : Rule :=
  ⟨"违反本条例第十三条规定，未按照许可证载明或者备案的事项从事互联网视听节目服务的，或者违反规定播出时政类视听新闻节目的", "县级以上人民政府广播电视行政主管部门", "改正", .unspecified⟩
theorem rule_8980488282e3_29 (e : Evidence) :
    review check_8980488282e3_29 e = .matched ↔ confirmed check_8980488282e3_29 e :=
  matched_iff check_8980488282e3_29 e
example : tests check_8980488282e3_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十九条（节选）　供水、供电、供气、通信、排水与污水处理等公用企事业单位违反本条例规定，损害投资者合法权益的，由有关主管部门责令改正，
责令改正事项核对
-/
def check_589507efeda6_49 : Rule :=
  ⟨"供水、供电、供气、通信、排水与污水处理等公用企事业单位违反本条例规定，损害投资者合法权益的", "有关主管部门", "改正", .unspecified⟩
theorem rule_589507efeda6_49 (e : Evidence) :
    review check_589507efeda6_49 e = .matched ↔ confirmed check_589507efeda6_49 e :=
  matched_iff check_589507efeda6_49 e
example : tests check_589507efeda6_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十七条（节选）　违反本条例第十三条、第三十条第一款规定，未及时拆除可能造成无居民海岛地形地貌、自然资源、生态环境破坏的用岛设施和构筑物的，由沿海县级以上人民政府海洋主管部门责令限期拆除，
责令限期改正事项核对
-/
def check_33235bf33820_37 : Rule :=
  ⟨"违反本条例第十三条、第三十条第一款规定，未及时拆除可能造成无居民海岛地形地貌、自然资源、生态环境破坏的用岛设施和构筑物的", "沿海县级以上人民政府海洋主管部门", "拆除", .deadline⟩
theorem rule_33235bf33820_37 (e : Evidence) :
    review check_33235bf33820_37 e = .matched ↔ confirmed check_33235bf33820_37 e :=
  matched_iff check_33235bf33820_37 e
example : tests check_33235bf33820_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十九条（节选）　违反本规定第十八条规定，未经河道主管机关对其工程建设方案审查同意或者未按照有关河道主管机关审查批准的位置、界限，在河道管理范围内从事工程设施建设活动，或者未经河道主管机关参加验收或者验收不合格的建设项目就投入使用的，由河道主管机关责令停止违法行为；
责令停止事项核对
-/
def check_43bbf5a33ccd_39 : Rule :=
  ⟨"违反本规定第十八条规定，未经河道主管机关对其工程建设方案审查同意或者未按照有关河道主管机关审查批准的位置、界限，在河道管理范围内从事工程设施建设活动，或者未经河道主管机关参加验收或者验收不合格的建设项目就投入使用的", "河道主管机关", "停止违法行为", .unspecified⟩
theorem rule_43bbf5a33ccd_39 (e : Evidence) :
    review check_43bbf5a33ccd_39 e = .matched ↔ confirmed check_43bbf5a33ccd_39 e :=
  matched_iff check_43bbf5a33ccd_39 e
example : tests check_43bbf5a33ccd_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十六条（节选）　违反本条例第二十三条第一项规定，不按照河道采砂许可证的规定采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，
责令停止事项核对
-/
def check_ef0837f3a3ad_36 : Rule :=
  ⟨"违反本条例第二十三条第一项规定，不按照河道采砂许可证的规定采砂的", "县级以上人民政府水行政主管部门", "停止违法行为", .unspecified⟩
theorem rule_ef0837f3a3ad_36 (e : Evidence) :
    review check_ef0837f3a3ad_36 e = .matched ↔ confirmed check_ef0837f3a3ad_36 e :=
  matched_iff check_ef0837f3a3ad_36 e
example : tests check_ef0837f3a3ad_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十七条（节选）　违反本条例第二十三条第六项规定，未及时清运砂石、平整弃料堆体或者采砂坑槽的，由县级以上人民政府水行政主管部门责令限期整改，
责令限期改正事项核对
-/
def check_ef0837f3a3ad_37 : Rule :=
  ⟨"违反本条例第二十三条第六项规定，未及时清运砂石、平整弃料堆体或者采砂坑槽的", "县级以上人民政府水行政主管部门", "整改", .deadline⟩
theorem rule_ef0837f3a3ad_37 (e : Evidence) :
    review check_ef0837f3a3ad_37 e = .matched ↔ confirmed check_ef0837f3a3ad_37 e :=
  matched_iff check_ef0837f3a3ad_37 e
example : tests check_ef0837f3a3ad_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第四十一条（节选）　违反本条例第三十一条第三款规定，海域使用权终止后，原海域使用权人未拆除可能造成海洋环境污染或者影响其他用海项目的用海设施和构筑物的，由县级以上人民政府海洋行政主管部门责令限期拆除；
责令限期改正事项核对
-/
def check_ed6d36e39005_41 : Rule :=
  ⟨"违反本条例第三十一条第三款规定，海域使用权终止后，原海域使用权人未拆除可能造成海洋环境污染或者影响其他用海项目的用海设施和构筑物的", "县级以上人民政府海洋行政主管部门", "拆除", .deadline⟩
theorem rule_ed6d36e39005_41 (e : Evidence) :
    review check_ed6d36e39005_41 e = .matched ↔ confirmed check_ed6d36e39005_41 e :=
  matched_iff check_ed6d36e39005_41 e
example : tests check_ed6d36e39005_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百条（节选）　违反本条例第四十四条第二款规定，建设单位与物业服务人签订背离招投标文件实质性内容和前期物业服务合同的补充协议的，由物业所在地的县级以上人民政府住房城乡建设主管部门责令改正，
责令改正事项核对
-/
def check_d2c63f5fc350_100 : Rule :=
  ⟨"违反本条例第四十四条第二款规定，建设单位与物业服务人签订背离招投标文件实质性内容和前期物业服务合同的补充协议的", "物业所在地的县级以上人民政府住房城乡建设主管部门", "改正", .unspecified⟩
theorem rule_d2c63f5fc350_100 (e : Evidence) :
    review check_d2c63f5fc350_100 e = .matched ↔ confirmed check_d2c63f5fc350_100 e :=
  matched_iff check_d2c63f5fc350_100 e
example : tests check_d2c63f5fc350_100 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十五条（节选）　违反本条例第五十条第二款规定，建筑土方、建筑垃圾、渣土和散装物料以及灰浆等流体物料未采用密闭方式运送或者未采取其他措施防止物料遗撒，或者未按照规定路线行驶的，由县级以上人民政府城市管理部门责令改正，
责令改正事项核对
-/
def check_bb557d6e4999_65 : Rule :=
  ⟨"违反本条例第五十条第二款规定，建筑土方、建筑垃圾、渣土和散装物料以及灰浆等流体物料未采用密闭方式运送或者未采取其他措施防止物料遗撒，或者未按照规定路线行驶的", "县级以上人民政府城市管理部门", "改正", .unspecified⟩
theorem rule_bb557d6e4999_65 (e : Evidence) :
    review check_bb557d6e4999_65 e = .matched ↔ confirmed check_bb557d6e4999_65 e :=
  matched_iff check_bb557d6e4999_65 e
example : tests check_bb557d6e4999_65 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四十四条（节选）　探矿权人、采矿权人和其他有关人员不按照本条例第三十五条规定如实报告有关情况、提供有关资料或者拒绝接受监督检查的，由地质矿产主管部门责令限期改正；
责令限期改正事项核对
-/
def check_965f39e06827_44 : Rule :=
  ⟨"探矿权人、采矿权人和其他有关人员不按照本条例第三十五条规定如实报告有关情况、提供有关资料或者拒绝接受监督检查的", "地质矿产主管部门", "改正", .deadline⟩
theorem rule_965f39e06827_44 (e : Evidence) :
    review check_965f39e06827_44 e = .matched ↔ confirmed check_965f39e06827_44 e :=
  matched_iff check_965f39e06827_44 e
example : tests check_965f39e06827_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第二十三条（节选）　擅自将政府财政投资建设的科普场馆、设施改作商业经营以及其他非科普活动用途的，由有关主管部门责令限期改正，
责令限期改正事项核对
-/
def check_a2780e125de7_23 : Rule :=
  ⟨"擅自将政府财政投资建设的科普场馆、设施改作商业经营以及其他非科普活动用途的", "有关主管部门", "改正", .deadline⟩
theorem rule_a2780e125de7_23 (e : Evidence) :
    review check_a2780e125de7_23 e = .matched ↔ confirmed check_a2780e125de7_23 e :=
  matched_iff check_a2780e125de7_23 e
example : tests check_a2780e125de7_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十三条（节选）　违反本条例第十八条第一款规定，商品小蚕生产经营者使用禁止生产、经营和推广的蚕品种的蚕种的，或者使用本条例第十七条禁止销售的蚕种的，或者使用未取得蚕种生产、经营许可证的生产经营者提供的蚕种的，由县级以上人民政府农业农村主管部门责令停止违法行为，
责令停止事项核对
-/
def check_8917d8171631_33 : Rule :=
  ⟨"违反本条例第十八条第一款规定，商品小蚕生产经营者使用禁止生产、经营和推广的蚕品种的蚕种的，或者使用本条例第十七条禁止销售的蚕种的，或者使用未取得蚕种生产、经营许可证的生产经营者提供的蚕种的", "县级以上人民政府农业农村主管部门", "停止违法行为", .unspecified⟩
theorem rule_8917d8171631_33 (e : Evidence) :
    review check_8917d8171631_33 e = .matched ↔ confirmed check_8917d8171631_33 e :=
  matched_iff check_8917d8171631_33 e
example : tests check_8917d8171631_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十五条（节选）　违反本条例第二十二条第一款规定，蚕种和商品小蚕生产经营者对不合格蚕种、病死蚕以及蚕沙等废弃物未进行销毁或者无害化处理的，由县级以上人民政府农业农村主管部门责令限期改正，
责令限期改正事项核对
-/
def check_8917d8171631_35 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，蚕种和商品小蚕生产经营者对不合格蚕种、病死蚕以及蚕沙等废弃物未进行销毁或者无害化处理的", "县级以上人民政府农业农村主管部门", "改正", .deadline⟩
theorem rule_8917d8171631_35 (e : Evidence) :
    review check_8917d8171631_35 e = .matched ↔ confirmed check_8917d8171631_35 e :=
  matched_iff check_8917d8171631_35 e
example : tests check_8917d8171631_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十八条（节选）　违反本条例第八条规定，侵占风景名胜资源的，由风景名胜区行政主管部门责令停止违法行为，
责令停止事项核对
-/
def check_ad85c9b891b0_38 : Rule :=
  ⟨"违反本条例第八条规定，侵占风景名胜资源的", "风景名胜区行政主管部门", "停止违法行为", .unspecified⟩
theorem rule_ad85c9b891b0_38 (e : Evidence) :
    review check_ad85c9b891b0_38 e = .matched ↔ confirmed check_ad85c9b891b0_38 e :=
  matched_iff check_ad85c9b891b0_38 e
example : tests check_ad85c9b891b0_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十条（节选）　违反本条例第二十条规定，擅自改变风景名胜区规划的，由风景名胜区行政主管部门责令改正，
责令改正事项核对
-/
def check_ad85c9b891b0_40 : Rule :=
  ⟨"违反本条例第二十条规定，擅自改变风景名胜区规划的", "风景名胜区行政主管部门", "改正", .unspecified⟩
theorem rule_ad85c9b891b0_40 (e : Evidence) :
    review check_ad85c9b891b0_40 e = .matched ↔ confirmed check_ad85c9b891b0_40 e :=
  matched_iff check_ad85c9b891b0_40 e
example : tests check_ad85c9b891b0_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十一条（节选）　违反本条例第二十二条、第二十三条规定，建设房屋、构筑物或者其他项目的，由风景名胜区行政主管部门责令限期拆除，
责令限期改正事项核对
-/
def check_ad85c9b891b0_41 : Rule :=
  ⟨"违反本条例第二十二条、第二十三条规定，建设房屋、构筑物或者其他项目的", "风景名胜区行政主管部门", "拆除", .deadline⟩
theorem rule_ad85c9b891b0_41 (e : Evidence) :
    review check_ad85c9b891b0_41 e = .matched ↔ confirmed check_ad85c9b891b0_41 e :=
  matched_iff check_ad85c9b891b0_41 e
example : tests check_ad85c9b891b0_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
