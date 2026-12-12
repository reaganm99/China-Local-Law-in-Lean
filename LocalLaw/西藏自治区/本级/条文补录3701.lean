import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二十条（节选）　在本届自治区人大常委会任期内，两次提请审议未获通过的，不得再提名为同一职务的人选。
条件禁令分支核对
-/
def check_6075cdd2f89f_20 : Rule := ⟨"在本届自治区人大常委会任期内，两次提请审议未获通过的", .caseFact, "", .ban, "再提名为同一职务的人选"⟩
theorem rule_6075cdd2f89f_20 (e : Evidence) :
    favorable (review check_6075cdd2f89f_20 e) ↔ supported check_6075cdd2f89f_20 e :=
  review_iff check_6075cdd2f89f_20 e
example : tests check_6075cdd2f89f_20 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第十七条（节选）　常委会组成人员同时担任自治区人民代表大会专门委员会组成人员的，应当积极从事专门委员会的工作，遵守专门委员会的工作规则和制度。
条件履责分支核对
-/
def check_ab20a864266f_17 : Rule := ⟨"常委会组成人员同时担任自治区人民代表大会专门委员会组成人员的", .caseFact, "", .duty, "积极从事专门委员会的工作，遵守专门委员会的工作规则和制度"⟩
theorem rule_ab20a864266f_17 (e : Evidence) :
    favorable (review check_ab20a864266f_17 e) ↔ supported check_ab20a864266f_17 e :=
  review_iff check_ab20a864266f_17 e
example : tests check_ab20a864266f_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十六条（节选）　常务委员会举行会议时，应当使用国家通用语言文字，同时使用藏语言文字。
当时履责分支核对
-/
def check_fa0928595963_16 : Rule := ⟨"常务委员会举行会议时", .atEvent, "", .duty, "使用国家通用语言文字，同时使用藏语言文字"⟩
theorem rule_fa0928595963_16 (e : Evidence) :
    favorable (review check_fa0928595963_16 e) ↔ supported check_fa0928595963_16 e :=
  review_iff check_fa0928595963_16 e
example : tests check_fa0928595963_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十三条（节选）　人民调解组织在调解前，应当核实当事人身份，告知当事人人民调解的性质、原则和效力，以及当事人在调解活动中的权利和义务。
事前履责分支核对
-/
def check_396b79cd5006_33 : Rule := ⟨"人民调解组织在调解前", .before, "", .duty, "核实当事人身份，告知当事人人民调解的性质、原则和效力，以及当事人在调解活动中的权利和义务"⟩
theorem rule_396b79cd5006_33 (e : Evidence) :
    favorable (review check_396b79cd5006_33 e) ↔ supported check_396b79cd5006_33 e :=
  review_iff check_396b79cd5006_33 e
example : tests check_396b79cd5006_33 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第十一条（节选）　规划建设铁路、河道、渡槽、管线等各类设施需要上跨、下穿或者并行于规划公路的，应当征得交通主管部门的同意，符合公路工程技术标准规定的几何尺寸和净空要求。
条件履责分支核对
-/
def check_e82a8b2dd0b1_11 : Rule := ⟨"规划建设铁路、河道、渡槽、管线等各类设施需要上跨、下穿或者并行于规划公路的", .caseFact, "", .duty, "征得交通主管部门的同意，符合公路工程技术标准规定的几何尺寸和净空要求"⟩
theorem rule_e82a8b2dd0b1_11 (e : Evidence) :
    favorable (review check_e82a8b2dd0b1_11 e) ↔ supported check_e82a8b2dd0b1_11 e :=
  review_iff check_e82a8b2dd0b1_11 e
example : tests check_e82a8b2dd0b1_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第十六条（节选）　自治区人民政府在三江源、羌塘、珠穆朗玛峰、冈仁波齐、雅鲁藏布大峡谷、高黎贡山（伯舒拉岭）等自然保护地建设过程中，应当开展冰川与周边生态系统的协同保护，保持重要自然生态系统原真性和完整性，维持有利于冰川保护的自然生态环境。
期间履责分支核对
-/
def check_3f3efb4dc3c9_16 : Rule := ⟨"自治区人民政府在三江源、羌塘、珠穆朗玛峰、冈仁波齐、雅鲁藏布大峡谷、高黎贡山（伯舒拉岭）等自然保护地建设过程中", .during, "", .duty, "开展冰川与周边生态系统的协同保护，保持重要自然生态系统原真性和完整性，维持有利于冰川保护的自然生态环境"⟩
theorem rule_3f3efb4dc3c9_16 (e : Evidence) :
    favorable (review check_3f3efb4dc3c9_16 e) ↔ supported check_3f3efb4dc3c9_16 e :=
  review_iff check_3f3efb4dc3c9_16 e
example : tests check_3f3efb4dc3c9_16 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第十六条（节选）　公民因协助反间谍工作，本人或者其近亲属的人身安全面临危险的，可以向国家安全机关请求予以保护。
条件授权分支核对
-/
def check_2e27e3878e01_16 : Rule := ⟨"公民因协助反间谍工作，本人或者其近亲属的人身安全面临危险的", .caseFact, "", .permission, "向国家安全机关请求予以保护"⟩
theorem rule_2e27e3878e01_16 (e : Evidence) :
    favorable (review check_2e27e3878e01_16 e) ↔ supported check_2e27e3878e01_16 e :=
  review_iff check_2e27e3878e01_16 e
example : tests check_2e27e3878e01_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第十二条（节选）　司法鉴定机构或者司法鉴定人书面申请变更登记事项的，应当依照本条例第十一条规定的程序办理。
条件履责分支核对
-/
def check_81acc089d611_12 : Rule := ⟨"司法鉴定机构或者司法鉴定人书面申请变更登记事项的", .caseFact, "", .duty, "依照本条例第十一条规定的程序办理"⟩
theorem rule_81acc089d611_12 (e : Evidence) :
    favorable (review check_81acc089d611_12 e) ↔ supported check_81acc089d611_12 e :=
  review_iff check_81acc089d611_12 e
example : tests check_81acc089d611_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第二十九条（节选）　运输水泥、砂石、垃圾、渣土、煤炭、泥浆等散装、流体物料易撒漏扬散物质的，应当采取密闭或者其他措施防止物料遗撒造成沙（扬）尘污染，并按照规定路线、时间行驶。
条件履责分支核对
-/
def check_1c5e40ec8ca9_29 : Rule := ⟨"运输水泥、砂石、垃圾、渣土、煤炭、泥浆等散装、流体物料易撒漏扬散物质的", .caseFact, "", .duty, "采取密闭或者其他措施防止物料遗撒造成沙（扬）尘污染，并按照规定路线、时间行驶"⟩
theorem rule_1c5e40ec8ca9_29 (e : Evidence) :
    favorable (review check_1c5e40ec8ca9_29 e) ↔ supported check_1c5e40ec8ca9_29 e :=
  review_iff check_1c5e40ec8ca9_29 e
example : tests check_1c5e40ec8ca9_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三十八条（节选）　在用重型柴油车、非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的，应当加装或者更换符合要求的污染控制装置。
条件履责分支核对
-/
def check_1c5e40ec8ca9_38 : Rule := ⟨"在用重型柴油车、非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的", .caseFact, "", .duty, "加装或者更换符合要求的污染控制装置"⟩
theorem rule_1c5e40ec8ca9_38 (e : Evidence) :
    favorable (review check_1c5e40ec8ca9_38 e) ↔ supported check_1c5e40ec8ca9_38 e :=
  review_iff check_1c5e40ec8ca9_38 e
example : tests check_1c5e40ec8ca9_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第四十三条（节选）　编制工业园区、开发区、区域产业和发展等规划时，应当考虑可能对大气环境造成的污染，依法开展环境影响评价。
当时履责分支核对
-/
def check_1c5e40ec8ca9_43 : Rule := ⟨"编制工业园区、开发区、区域产业和发展等规划时", .atEvent, "", .duty, "考虑可能对大气环境造成的污染，依法开展环境影响评价"⟩
theorem rule_1c5e40ec8ca9_43 (e : Evidence) :
    favorable (review check_1c5e40ec8ca9_43 e) ↔ supported check_1c5e40ec8ca9_43 e :=
  review_iff check_1c5e40ec8ca9_43 e
example : tests check_1c5e40ec8ca9_43 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第十九条（节选）　人口数不足选出一名代表的，可以按照行业划分，或者按照相邻单位联合划分。
条件授权分支核对
-/
def check_758e72528b0c_19 : Rule := ⟨"人口数不足选出一名代表的", .caseFact, "", .permission, "按照行业划分，或者按照相邻单位联合划分"⟩
theorem rule_758e72528b0c_19 (e : Evidence) :
    favorable (review check_758e72528b0c_19 e) ↔ supported check_758e72528b0c_19 e :=
  review_iff check_758e72528b0c_19 e
example : tests check_758e72528b0c_19 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二十六条（节选）　自治区旅居国外的中华人民共和国公民，在市辖区、县、乡、民族乡、镇人民代表大会代表选举期间在国内的，可以在原籍地或者出国前居住地的选区进行选民登记。
条件授权分支核对
-/
def check_758e72528b0c_26 : Rule := ⟨"自治区旅居国外的中华人民共和国公民，在市辖区、县、乡、民族乡、镇人民代表大会代表选举期间在国内的", .caseFact, "", .permission, "在原籍地或者出国前居住地的选区进行选民登记"⟩
theorem rule_758e72528b0c_26 (e : Evidence) :
    favorable (review check_758e72528b0c_26 e) ↔ supported check_758e72528b0c_26 e :=
  review_iff check_758e72528b0c_26 e
example : tests check_758e72528b0c_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二十八条（节选）　选民名单公布后，于选举前选民变更住址或者单位的，可以持原选举委员会发放的选民证和迁移、调动证明，在新居住地或者单位所在地的选区进行变更登记。
条件授权分支核对
-/
def check_758e72528b0c_28 : Rule := ⟨"选民名单公布后，于选举前选民变更住址或者单位的", .caseFact, "", .permission, "持原选举委员会发放的选民证和迁移、调动证明，在新居住地或者单位所在地的选区进行变更登记"⟩
theorem rule_758e72528b0c_28 (e : Evidence) :
    favorable (review check_758e72528b0c_28 e) ↔ supported check_758e72528b0c_28 e :=
  review_iff check_758e72528b0c_28 e
example : tests check_758e72528b0c_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三十七条（节选）　自治区、设区的市（地）、市辖区、县的单位工作人员，被推荐到基层选区作代表候选人时，应当由推荐者如实介绍情况，广泛听取群众意见，并推荐到选民比较了解的选区。
当时履责分支核对
-/
def check_758e72528b0c_37 : Rule := ⟨"自治区、设区的市（地）、市辖区、县的单位工作人员，被推荐到基层选区作代表候选人时", .atEvent, "", .duty, "由推荐者如实介绍情况，广泛听取群众意见，并推荐到选民比较了解的选区"⟩
theorem rule_758e72528b0c_37 (e : Evidence) :
    favorable (review check_758e72528b0c_37 e) ↔ supported check_758e72528b0c_37 e :=
  review_iff check_758e72528b0c_37 e
example : tests check_758e72528b0c_37 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第十六条（节选）　章程未作规定的，向理事长或者理事会提出申请，经成员大会或者成员代表大会表决通过后，可以转让给本社其他成员。
事后授权分支核对
-/
def check_d65b11640eb8_16 : Rule := ⟨"章程未作规定的，向理事长或者理事会提出申请，经成员大会或者成员代表大会表决通过后", .after, "", .permission, "转让给本社其他成员"⟩
theorem rule_d65b11640eb8_16 (e : Evidence) :
    favorable (review check_d65b11640eb8_16 e) ↔ supported check_d65b11640eb8_16 e :=
  review_iff check_d65b11640eb8_16 e
example : tests check_d65b11640eb8_16 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二十九条（节选）　执法检查前，人大有关专门委员会或者常委会有关工作机构可以对重点问题开展专题调查研究，提出执法检查的重点。
事前授权分支核对
-/
def check_f88e84215aea_29 : Rule := ⟨"执法检查前", .before, "人大有关专门委员会或者常委会有关工作机构", .permission, "对重点问题开展专题调查研究，提出执法检查的重点"⟩
theorem rule_f88e84215aea_29 (e : Evidence) :
    favorable (review check_f88e84215aea_29 e) ↔ supported check_f88e84215aea_29 e :=
  review_iff check_f88e84215aea_29 e
example : tests check_f88e84215aea_29 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第十条（节选）　村（居）民会议或者村（居）民代表会议，在讨论决定涉及妇女权益事项时，应当征求本级妇女组织的意见。
当时履责分支核对
-/
def check_c06d4353a3e2_10 : Rule := ⟨"村（居）民会议或者村（居）民代表会议，在讨论决定涉及妇女权益事项时", .atEvent, "", .duty, "征求本级妇女组织的意见"⟩
theorem rule_c06d4353a3e2_10 (e : Evidence) :
    favorable (review check_c06d4353a3e2_10 e) ↔ supported check_c06d4353a3e2_10 e :=
  review_iff check_c06d4353a3e2_10 e
example : tests check_c06d4353a3e2_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第二十二条（节选）　县级以上人民政府在安排政府投资和确定建设项目时，应当把增加就业岗位作为评审投资项目的重要指标，吸纳一定比例的当地劳动力参加项目建设。
当时履责分支核对
-/
def check_c2c340bb3ca0_22 : Rule := ⟨"县级以上人民政府在安排政府投资和确定建设项目时", .atEvent, "", .duty, "把增加就业岗位作为评审投资项目的重要指标，吸纳一定比例的当地劳动力参加项目建设"⟩
theorem rule_c2c340bb3ca0_22 (e : Evidence) :
    favorable (review check_c2c340bb3ca0_22 e) ↔ supported check_c2c340bb3ca0_22 e :=
  review_iff check_c2c340bb3ca0_22 e
example : tests check_c2c340bb3ca0_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第六十四条（节选）　未成年人的父母或者其他监护人不依法履行监护职责或者严重侵犯未成年人合法权益的，人民法院可以根据有关人员或者单位的申请，依法作出人身安全保护令或者撤销监护人资格。
条件授权分支核对
-/
def check_4bf38e4a815f_64 : Rule := ⟨"未成年人的父母或者其他监护人不依法履行监护职责或者严重侵犯未成年人合法权益的", .caseFact, "人民法院", .permission, "根据有关人员或者单位的申请，依法作出人身安全保护令或者撤销监护人资格"⟩
theorem rule_4bf38e4a815f_64 (e : Evidence) :
    favorable (review check_4bf38e4a815f_64 e) ↔ supported check_4bf38e4a815f_64 e :=
  review_iff check_4bf38e4a815f_64 e
example : tests check_4bf38e4a815f_64 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第十五条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等方面的规划，以及重大产业和工程布局等实施方案，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
条件履责分支核对
-/
def check_e236ca883642_15 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等方面的规划，以及重大产业和工程布局等实施方案，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制机关", .duty, "在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_e236ca883642_15 (e : Evidence) :
    favorable (review check_e236ca883642_15 e) ↔ supported check_e236ca883642_15 e :=
  review_iff check_e236ca883642_15 e
example : tests check_e236ca883642_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第三十五条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的，应当缴纳水土保持补偿费，专项用于水土流失预防和治理。
条件履责分支核对
-/
def check_e236ca883642_35 : Rule := ⟨"在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的", .caseFact, "", .duty, "缴纳水土保持补偿费，专项用于水土流失预防和治理"⟩
theorem rule_e236ca883642_35 (e : Evidence) :
    favorable (review check_e236ca883642_35 e) ↔ supported check_e236ca883642_35 e :=
  review_iff check_e236ca883642_35 e
example : tests check_e236ca883642_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第四十条（节选）　开采矿藏或者建设地下工程，可能导致地下水位下降、水体污染、水源枯竭或者地面塌陷的，采矿单位或者建设单位应当采取预防和补救措施。
条件履责分支核对
-/
def check_2a384ddce6c1_40 : Rule := ⟨"开采矿藏或者建设地下工程，可能导致地下水位下降、水体污染、水源枯竭或者地面塌陷的", .caseFact, "采矿单位或者建设单位", .duty, "采取预防和补救措施"⟩
theorem rule_2a384ddce6c1_40 (e : Evidence) :
    favorable (review check_2a384ddce6c1_40 e) ↔ supported check_2a384ddce6c1_40 e :=
  review_iff check_2a384ddce6c1_40 e
example : tests check_2a384ddce6c1_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第四十五条（节选）　水政监督检查人员在履行监督检查职责时，应当出示行政执法证件，依法进行监督检查。
当时履责分支核对
-/
def check_2a384ddce6c1_45 : Rule := ⟨"水政监督检查人员在履行监督检查职责时", .atEvent, "", .duty, "出示行政执法证件，依法进行监督检查"⟩
theorem rule_2a384ddce6c1_45 (e : Evidence) :
    favorable (review check_2a384ddce6c1_45 e) ↔ supported check_2a384ddce6c1_45 e :=
  review_iff check_2a384ddce6c1_45 e
example : tests check_2a384ddce6c1_45 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十二条（节选）　确需占用种质资源库、种质资源保护区或者种质资源保护地的，应当经原设立机关同意，并对涉及的种质资源妥善保护，制定恢复或者补救方案。
条件履责分支核对
-/
def check_ff32757226c4_12 : Rule := ⟨"确需占用种质资源库、种质资源保护区或者种质资源保护地的", .caseFact, "", .duty, "经原设立机关同意，并对涉及的种质资源妥善保护，制定恢复或者补救方案"⟩
theorem rule_ff32757226c4_12 (e : Evidence) :
    favorable (review check_ff32757226c4_12 e) ↔ supported check_ff32757226c4_12 e :=
  review_iff check_ff32757226c4_12 e
example : tests check_ff32757226c4_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第二十二条（节选）　引种备案的农作物、林木、草品种在使用过程中，出现不可克服的严重缺陷或者被撤销审定、登记、认定的，自治区人民政府农业农村、林业和草原主管部门应当发布撤销引种备案公告，向社会提示种植风险。
条件履责分支核对
-/
def check_ff32757226c4_22 : Rule := ⟨"引种备案的农作物、林木、草品种在使用过程中，出现不可克服的严重缺陷或者被撤销审定、登记、认定的", .caseFact, "自治区人民政府农业农村、林业和草原主管部门", .duty, "发布撤销引种备案公告，向社会提示种植风险"⟩
theorem rule_ff32757226c4_22 (e : Evidence) :
    favorable (review check_ff32757226c4_22 e) ↔ supported check_ff32757226c4_22 e :=
  review_iff check_ff32757226c4_22 e
example : tests check_ff32757226c4_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第二十条（节选）　公民、法人和其他组织认为某项非物质文化遗产体现优秀传统文化，具有历史、文学、艺术、科学价值的，可以向县级以上人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的申请或者建议。
条件授权分支核对
-/
def check_2f78473c90f6_20 : Rule := ⟨"公民、法人和其他组织认为某项非物质文化遗产体现优秀传统文化，具有历史、文学、艺术、科学价值的", .caseFact, "", .permission, "向县级以上人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的申请或者建议"⟩
theorem rule_2f78473c90f6_20 (e : Evidence) :
    favorable (review check_2f78473c90f6_20 e) ↔ supported check_2f78473c90f6_20 e :=
  review_iff check_2f78473c90f6_20 e
example : tests check_2f78473c90f6_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第二十一条（节选）　相同的非物质文化遗产项目，其形式和内涵在两个以上市（地）、县（市、区）均保持完整的，可以同时列入上一级非物质文化遗产代表性项目名录。
条件授权分支核对
-/
def check_2f78473c90f6_21 : Rule := ⟨"相同的非物质文化遗产项目，其形式和内涵在两个以上市（地）、县（市、区）均保持完整的", .caseFact, "", .permission, "同时列入上一级非物质文化遗产代表性项目名录"⟩
theorem rule_2f78473c90f6_21 (e : Evidence) :
    favorable (review check_2f78473c90f6_21 e) ↔ supported check_2f78473c90f6_21 e :=
  review_iff check_2f78473c90f6_21 e
example : tests check_2f78473c90f6_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十二条（节选）　父母或者其他监护人拒不探视或者不配合教育矫治的，所在单位、乡镇人民政府（街道办事处）、村（居）民委员会应当批评教育，要求其改正。
条件履责分支核对
-/
def check_b7d1c1323c52_32 : Rule := ⟨"父母或者其他监护人拒不探视或者不配合教育矫治的", .caseFact, "所在单位、乡镇人民政府（街道办事处）、村（居）民委员会", .duty, "批评教育，要求其改正"⟩
theorem rule_b7d1c1323c52_32 (e : Evidence) :
    favorable (review check_b7d1c1323c52_32 e) ↔ supported check_b7d1c1323c52_32 e :=
  review_iff check_b7d1c1323c52_32 e
example : tests check_b7d1c1323c52_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第十三条（节选）　建筑工程依法实行招标发包，对不属于法定招标范围的，可以直接发包。
条件授权分支核对
-/
def check_06ac4c5cfcec_13 : Rule := ⟨"建筑工程依法实行招标发包，对不属于法定招标范围的", .caseFact, "", .permission, "直接发包"⟩
theorem rule_06ac4c5cfcec_13 (e : Evidence) :
    favorable (review check_06ac4c5cfcec_13 e) ↔ supported check_06ac4c5cfcec_13 e :=
  review_iff check_06ac4c5cfcec_13 e
example : tests check_06ac4c5cfcec_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第十六条（节选）　建筑工程项目实行项目法人负责制，工程建设单位在向项目审批部门报送有关招标范围、招标方式以及招标组织形式等内容时，应当确立项目法人。
当时履责分支核对
-/
def check_06ac4c5cfcec_16 : Rule := ⟨"建筑工程项目实行项目法人负责制，工程建设单位在向项目审批部门报送有关招标范围、招标方式以及招标组织形式等内容时", .atEvent, "", .duty, "确立项目法人"⟩
theorem rule_06ac4c5cfcec_16 (e : Evidence) :
    favorable (review check_06ac4c5cfcec_16 e) ↔ supported check_06ac4c5cfcec_16 e :=
  review_iff check_06ac4c5cfcec_16 e
example : tests check_06ac4c5cfcec_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第十五条（节选）　建设工程主体和承重结构需要变动的，建设单位应当委托原设计单位或者具有相应资质条件的设计单位提出变动方案，并依据变动方案，对原有的施工图进行调整。
条件履责分支核对
-/
def check_0fc350cb0dbe_15 : Rule := ⟨"建设工程主体和承重结构需要变动的", .caseFact, "建设单位", .duty, "委托原设计单位或者具有相应资质条件的设计单位提出变动方案，并依据变动方案，对原有的施工图进行调整"⟩
theorem rule_0fc350cb0dbe_15 (e : Evidence) :
    favorable (review check_0fc350cb0dbe_15 e) ↔ supported check_0fc350cb0dbe_15 e :=
  review_iff check_0fc350cb0dbe_15 e
example : tests check_0fc350cb0dbe_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十八条（节选）　旱情缓解后，各级人民政府、有关主管部门应当帮助受灾群众恢复生产和灾后自救，及时采取措施做好相关善后工作，防止发生次生、衍生灾害。
事后履责分支核对
-/
def check_cc96109000b4_28 : Rule := ⟨"旱情缓解后", .after, "各级人民政府、有关主管部门", .duty, "帮助受灾群众恢复生产和灾后自救，及时采取措施做好相关善后工作，防止发生次生、衍生灾害"⟩
theorem rule_cc96109000b4_28 (e : Evidence) :
    favorable (review check_cc96109000b4_28 e) ↔ supported check_cc96109000b4_28 e :=
  review_iff check_cc96109000b4_28 e
example : tests check_cc96109000b4_28 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第三十二条（节选）　对进入其经营场所的消费者，在无法确认是否已成年时，应当要求出示身份证或者其他有效证件。
当时履责分支核对
-/
def check_b62d991f8e76_32 : Rule := ⟨"对进入其经营场所的消费者，在无法确认是否已成年时", .atEvent, "", .duty, "要求出示身份证或者其他有效证件"⟩
theorem rule_b62d991f8e76_32 (e : Evidence) :
    favorable (review check_b62d991f8e76_32 e) ↔ supported check_b62d991f8e76_32 e :=
  review_iff check_b62d991f8e76_32 e
example : tests check_b62d991f8e76_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第四十九条（节选）　导游人员上岗时，应当佩戴导游证，携带委派旅行社的团队行程单；
当时履责分支核对
-/
def check_88912db05c36_49 : Rule := ⟨"导游人员上岗时", .atEvent, "", .duty, "佩戴导游证，携带委派旅行社的团队行程单"⟩
theorem rule_88912db05c36_49 (e : Evidence) :
    favorable (review check_88912db05c36_49 e) ↔ supported check_88912db05c36_49 e :=
  review_iff check_88912db05c36_49 e
example : tests check_88912db05c36_49 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第五十一条（节选）　导游人员、专职讲解人员提供讲解服务时，应当尊重历史和事实，维护国家统一和民族团结；
当时履责分支核对
-/
def check_88912db05c36_51 : Rule := ⟨"导游人员、专职讲解人员提供讲解服务时", .atEvent, "", .duty, "尊重历史和事实，维护国家统一和民族团结"⟩
theorem rule_88912db05c36_51 (e : Evidence) :
    favorable (review check_88912db05c36_51 e) ↔ supported check_88912db05c36_51 e :=
  review_iff check_88912db05c36_51 e
example : tests check_88912db05c36_51 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十四条（节选）　无线电台执照注销或者被依法吊销的，无线电台（站）的设置、使用单位或者个人应当交回无线电台执照，及时拆除无线电台（站）的天线、电缆及其他附属设施。
条件履责分支核对
-/
def check_0bb85db506d1_24 : Rule := ⟨"无线电台执照注销或者被依法吊销的", .caseFact, "无线电台（站）的设置、使用单位或者个人", .duty, "交回无线电台执照，及时拆除无线电台（站）的天线、电缆及其他附属设施"⟩
theorem rule_0bb85db506d1_24 (e : Evidence) :
    favorable (review check_0bb85db506d1_24 e) ↔ supported check_0bb85db506d1_24 e :=
  review_iff check_0bb85db506d1_24 e
example : tests check_0bb85db506d1_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十七条（节选）　因被罢免、辞职或者其他原因，村民委员会成员变动时，应当报乡、民族乡、镇人民政府和县(市、区)民政部门备案。
当时履责分支核对
-/
def check_86caae73d734_37 : Rule := ⟨"因被罢免、辞职或者其他原因，村民委员会成员变动时", .atEvent, "", .duty, "报乡、民族乡、镇人民政府和县(市、区)民政部门备案"⟩
theorem rule_86caae73d734_37 (e : Evidence) :
    favorable (review check_86caae73d734_37 e) ↔ supported check_86caae73d734_37 e :=
  review_iff check_86caae73d734_37 e
example : tests check_86caae73d734_37 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五十二条（节选）　民用机场电磁环境受到严重干扰时，民航管理机构、无线电管理机构等主管部门应当启动应急预案，采取应急措施。
当时履责分支核对
-/
def check_655d09f74285_52 : Rule := ⟨"民用机场电磁环境受到严重干扰时", .atEvent, "民航管理机构、无线电管理机构等主管部门", .duty, "启动应急预案，采取应急措施"⟩
theorem rule_655d09f74285_52 (e : Evidence) :
    favorable (review check_655d09f74285_52 e) ↔ supported check_655d09f74285_52 e :=
  review_iff check_655d09f74285_52 e
example : tests check_655d09f74285_52 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第六十四条（节选）　驾驶车辆进入机场的，应当服从民航管理机构的管理，遵守机场管理秩序，按照规定的路线、规则行驶或者停放。
条件履责分支核对
-/
def check_655d09f74285_64 : Rule := ⟨"驾驶车辆进入机场的", .caseFact, "", .duty, "服从民航管理机构的管理，遵守机场管理秩序，按照规定的路线、规则行驶或者停放"⟩
theorem rule_655d09f74285_64 (e : Evidence) :
    favorable (review check_655d09f74285_64 e) ↔ supported check_655d09f74285_64 e :=
  review_iff check_655d09f74285_64 e
example : tests check_655d09f74285_64 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第十五条（节选）　未达到水生态环境保护规划确定的水环境质量改善目标要求的有关地（市）行署（人民政府）、县（区、市）人民政府，在每年向本级人民代表大会或者其常务委员会报告环境质量状况和环境保护目标完成情况时，应当报告水环境质量限期达标规划执行情况，并向社会公开。
当时履责分支核对
-/
def check_1b3607fc53e0_15 : Rule := ⟨"未达到水生态环境保护规划确定的水环境质量改善目标要求的有关地（市）行署（人民政府）、县（区、市）人民政府，在每年向本级人民代表大会或者其常务委员会报告环境质量状况和环境保护目标完成情况时", .atEvent, "", .duty, "报告水环境质量限期达标规划执行情况，并向社会公开"⟩
theorem rule_1b3607fc53e0_15 (e : Evidence) :
    favorable (review check_1b3607fc53e0_15 e) ↔ supported check_1b3607fc53e0_15 e :=
  review_iff check_1b3607fc53e0_15 e
example : tests check_1b3607fc53e0_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_53969ad9ee78_35 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_53969ad9ee78_35 (e : Evidence) :
    favorable (review check_53969ad9ee78_35 e) ↔ supported check_53969ad9ee78_35 e :=
  review_iff check_53969ad9ee78_35 e
example : tests check_53969ad9ee78_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案，在自治区人民代表大会法制委员会提出审议结果的报告前，其他专门委员会和常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_53969ad9ee78_44 : Rule := ⟨"列入常务委员会会议议程的法规案，在自治区人民代表大会法制委员会提出审议结果的报告前", .before, "其他专门委员会和常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_53969ad9ee78_44 (e : Evidence) :
    favorable (review check_53969ad9ee78_44 e) ↔ supported check_53969ad9ee78_44 e :=
  review_iff check_53969ad9ee78_44 e
example : tests check_53969ad9ee78_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十二条（节选）　因不可抗力或者其他特殊原因暂时停止办理或者限制办理邮政普遍服务业务的，邮政企业应当及时公告，采取补救措施，并向自治区邮政管理机构报告。
条件履责分支核对
-/
def check_0d2d1d5d9e34_32 : Rule := ⟨"因不可抗力或者其他特殊原因暂时停止办理或者限制办理邮政普遍服务业务的", .caseFact, "邮政企业", .duty, "及时公告，采取补救措施，并向自治区邮政管理机构报告"⟩
theorem rule_0d2d1d5d9e34_32 (e : Evidence) :
    favorable (review check_0d2d1d5d9e34_32 e) ↔ supported check_0d2d1d5d9e34_32 e :=
  review_iff check_0d2d1d5d9e34_32 e
example : tests check_0d2d1d5d9e34_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十六条（节选）　带有邮政专用标志并用于提供邮政普遍服务的运邮车辆在运递邮件途中，通过检查站、桥梁、隧道时，应当优先放行。
当时履责分支核对
-/
def check_0d2d1d5d9e34_36 : Rule := ⟨"带有邮政专用标志并用于提供邮政普遍服务的运邮车辆在运递邮件途中，通过检查站、桥梁、隧道时", .atEvent, "", .duty, "优先放行"⟩
theorem rule_0d2d1d5d9e34_36 (e : Evidence) :
    favorable (review check_0d2d1d5d9e34_36 e) ↔ supported check_0d2d1d5d9e34_36 e :=
  review_iff check_0d2d1d5d9e34_36 e
example : tests check_0d2d1d5d9e34_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第四十一条（节选）　经营快递业务的企业，如需在自治区范围内设立、合并分支机构或者撤销营业网点的，应当向自治区邮政管理机构备案。
条件履责分支核对
-/
def check_0d2d1d5d9e34_41 : Rule := ⟨"经营快递业务的企业，如需在自治区范围内设立、合并分支机构或者撤销营业网点的", .caseFact, "", .duty, "向自治区邮政管理机构备案"⟩
theorem rule_0d2d1d5d9e34_41 (e : Evidence) :
    favorable (review check_0d2d1d5d9e34_41 e) ↔ supported check_0d2d1d5d9e34_41 e :=
  review_iff check_0d2d1d5d9e34_41 e
example : tests check_0d2d1d5d9e34_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十二条（节选）　发生自然灾害或突发事故等紧急情况时，邮电部门可以修剪危及电信线路安全的林木，确保通信安全。
当时授权分支核对
-/
def check_c351da1cef2c_32 : Rule := ⟨"发生自然灾害或突发事故等紧急情况时", .atEvent, "邮电部门", .permission, "修剪危及电信线路安全的林木，确保通信安全"⟩
theorem rule_c351da1cef2c_32 (e : Evidence) :
    favorable (review check_c351da1cef2c_32 e) ↔ supported check_c351da1cef2c_32 e :=
  review_iff check_c351da1cef2c_32 e
example : tests check_c351da1cef2c_32 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十八条（节选）　邮件增多，超出运输计划时，邮电部门可以向承运单位办理加运手续；
当时授权分支核对
-/
def check_c351da1cef2c_38 : Rule := ⟨"邮件增多，超出运输计划时", .atEvent, "邮电部门", .permission, "向承运单位办理加运手续"⟩
theorem rule_c351da1cef2c_38 (e : Evidence) :
    favorable (review check_c351da1cef2c_38 e) ↔ supported check_c351da1cef2c_38 e :=
  review_iff check_c351da1cef2c_38 e
example : tests check_c351da1cef2c_38 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
