import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二十五条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本条例规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_2469a33f4d6e_25 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本条例规定的程序另行提名、确定候选人"⟩
theorem rule_2469a33f4d6e_25 (e : Evidence) (choice : Selection) :
    review check_2469a33f4d6e_25 e choice = .available ↔ fitsOption check_2469a33f4d6e_25 e choice :=
  review_iff check_2469a33f4d6e_25 e choice
example : tests check_2469a33f4d6e_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第五十一条（节选）　补选出缺的代表，代表候选人的名额可以多于应选代表的名额，也可以同应选代表的名额相等。
两条可选路径核对
-/
def check_2469a33f4d6e_51 : Rule := ⟨"补选出缺的代表，代表候选人的名额", "多于应选代表的名额", "同应选代表的名额相等"⟩
theorem rule_2469a33f4d6e_51 (e : Evidence) (choice : Selection) :
    review check_2469a33f4d6e_51 e choice = .available ↔ fitsOption check_2469a33f4d6e_51 e choice :=
  review_iff check_2469a33f4d6e_51 e choice
example : tests check_2469a33f4d6e_51 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十一条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法定程序另行提名、确定候选人。
两条可选路径核对
-/
def check_d51fe30272d4_51 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照法定程序另行提名、确定候选人"⟩
theorem rule_d51fe30272d4_51 (e : Evidence) (choice : Selection) :
    review check_d51fe30272d4_51 e choice = .available ↔ fitsOption check_d51fe30272d4_51 e choice :=
  review_iff check_d51fe30272d4_51 e choice
example : tests check_d51fe30272d4_51 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十二条（节选）　补贴资金可以向农民和农业生产经营组织发放，也可以采用贴息方式支持金融机构向农民和农业生产经营组织购买先进适用的农业机械提供贷款。
两条可选路径核对
-/
def check_546193f402a3_32 : Rule := ⟨"补贴资金", "向农民和农业生产经营组织发放", "采用贴息方式支持金融机构向农民和农业生产经营组织购买先进适用的农业机械提供贷款"⟩
theorem rule_546193f402a3_32 (e : Evidence) (choice : Selection) :
    review check_546193f402a3_32 e choice = .available ↔ fitsOption check_546193f402a3_32 e choice :=
  review_iff check_546193f402a3_32 e choice
example : tests check_546193f402a3_32 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第十九条（节选）　农村集体经营性资产收益权份额可以在本农村集体经济组织成员之间转让、赠与，也可以由本农村集体经济组织赎回。
两条可选路径核对
-/
def check_10fd189dace9_19 : Rule := ⟨"农村集体经营性资产收益权份额", "在本农村集体经济组织成员之间转让、赠与", "由本农村集体经济组织赎回"⟩
theorem rule_10fd189dace9_19 (e : Evidence) (choice : Selection) :
    review check_10fd189dace9_19 e choice = .available ↔ fitsOption check_10fd189dace9_19 e choice :=
  review_iff check_10fd189dace9_19 e choice
example : tests check_10fd189dace9_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第七条（节选）　台湾同胞投资，可以举办全部或者部分由台湾同胞投资者投资的企业（以下统称台湾同胞投资企业），也可以采用法律、行政法规或者国务院规定的其他投资形式。
两条可选路径核对
-/
def check_da46986c004a_7 : Rule := ⟨"台湾同胞投资，", "举办全部或者部分由台湾同胞投资者投资的企业（以下统称台湾同胞投资企业）", "采用法律、行政法规或者国务院规定的其他投资形式"⟩
theorem rule_da46986c004a_7 (e : Evidence) (choice : Selection) :
    review check_da46986c004a_7 e choice = .available ↔ fitsOption check_da46986c004a_7 e choice :=
  review_iff check_da46986c004a_7 e choice
example : tests check_da46986c004a_7 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十五条（节选）　对补偿决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
两条可选路径核对
-/
def check_5ece454ddfa6_45 : Rule := ⟨"对补偿决定不服的，", "依法申请行政复议", "依法提起行政诉讼"⟩
theorem rule_5ece454ddfa6_45 (e : Evidence) (choice : Selection) :
    review check_5ece454ddfa6_45 e choice = .available ↔ fitsOption check_5ece454ddfa6_45 e choice :=
  review_iff check_5ece454ddfa6_45 e choice
example : tests check_5ece454ddfa6_45 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十九条（节选）　由市人民政府提出的法规案，涉及两个以上行政主管部门的，可以联合起草，也可以由市人民政府指定的部门起草。
两条可选路径核对
-/
def check_6e1533977beb_19 : Rule := ⟨"由市人民政府提出的法规案，涉及两个以上行政主管部门的，", "联合起草", "由市人民政府指定的部门起草"⟩
theorem rule_6e1533977beb_19 (e : Evidence) (choice : Selection) :
    review check_6e1533977beb_19 e choice = .available ↔ fitsOption check_6e1533977beb_19 e choice :=
  review_iff check_6e1533977beb_19 e choice
example : tests check_6e1533977beb_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第二十条（节选）　选区可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
两条可选路径核对
-/
def check_2a1150c521ab_20 : Rule := ⟨"选区", "按居住状况划分", "按生产单位、事业单位、工作单位划分"⟩
theorem rule_2a1150c521ab_20 (e : Evidence) (choice : Selection) :
    review check_2a1150c521ab_20 e choice = .available ↔ fitsOption check_2a1150c521ab_20 e choice :=
  review_iff check_2a1150c521ab_20 e choice
example : tests check_2a1150c521ab_20 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第十一条（节选）　承包农户进城落户后，其可以按照自愿有偿原则依法在本集体经济组织内转让土地承包经营权或者将承包地交回发包方，也可以流转土地经营权。
两条可选路径核对
-/
def check_209bd84f4ce5_11 : Rule := ⟨"承包农户进城落户后，其", "按照自愿有偿原则依法在本集体经济组织内转让土地承包经营权或者将承包地交回发包方", "流转土地经营权"⟩
theorem rule_209bd84f4ce5_11 (e : Evidence) (choice : Selection) :
    review check_209bd84f4ce5_11 e choice = .available ↔ fitsOption check_209bd84f4ce5_11 e choice :=
  review_iff check_209bd84f4ce5_11 e choice
example : tests check_209bd84f4ce5_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十三条（节选）　询问可以由个人单独提出，也可以由两人以上联合提出；
两条可选路径核对
-/
def check_5da8a2c44507_43 : Rule := ⟨"询问", "由个人单独提出", "由两人以上联合提出"⟩
theorem rule_5da8a2c44507_43 (e : Evidence) (choice : Selection) :
    review check_5da8a2c44507_43 e choice = .available ↔ fitsOption check_5da8a2c44507_43 e choice :=
  review_iff check_5da8a2c44507_43 e choice
example : tests check_5da8a2c44507_43 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十五条（节选）　人大常委会认为必要时，可以对人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况或者执行决议情况组织开展跟踪监督，也可以委托人大有关专门委员会或者常委会有关工作机构组织开展跟踪监督。
两条可选路径核对
-/
def check_5da8a2c44507_75 : Rule := ⟨"人大常委会认为必要时，", "对人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况或者执行决议情况组织开展跟踪监督", "委托人大有关专门委员会或者常委会有关工作机构组织开展跟踪监督"⟩
theorem rule_5da8a2c44507_75 (e : Evidence) (choice : Selection) :
    review check_5da8a2c44507_75 e choice = .available ↔ fitsOption check_5da8a2c44507_75 e choice :=
  review_iff check_5da8a2c44507_75 e choice
example : tests check_5da8a2c44507_75 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十六条（节选）　行政行为未被撤销或者被确认违法的，赔偿请求人可以向国家赔偿法规定的赔偿义务机关直接提出赔偿申请，也可以在申请行政复议或者提起行政诉讼时一并提出。
两条可选路径核对
-/
def check_c9128369c006_16 : Rule := ⟨"行政行为未被撤销或者被确认违法的，赔偿请求人", "向国家赔偿法规定的赔偿义务机关直接提出赔偿申请", "在申请行政复议或者提起行政诉讼时一并提出"⟩
theorem rule_c9128369c006_16 (e : Evidence) (choice : Selection) :
    review check_c9128369c006_16 e choice = .available ↔ fitsOption check_c9128369c006_16 e choice :=
  review_iff check_c9128369c006_16 e choice
example : tests check_c9128369c006_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第三十九条（节选）　志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生的纠纷，可以通过协商、调解、仲裁等方式解决，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_b0e86174e2ee_39 : Rule := ⟨"志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生的纠纷，", "通过协商、调解、仲裁等方式解决", "依法向人民法院提起诉讼"⟩
theorem rule_b0e86174e2ee_39 (e : Evidence) (choice : Selection) :
    review check_b0e86174e2ee_39 e choice = .available ↔ fitsOption check_b0e86174e2ee_39 e choice :=
  review_iff check_b0e86174e2ee_39 e choice
example : tests check_b0e86174e2ee_39 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第二十条（节选）　市、区县（自治县）教育督导机构可以按照行政管理权限就本条例第十四条和第十五条规定的一项或者几项事项实施专项督导，也可以就所有事项实施综合督导。
两条可选路径核对
-/
def check_c2f43f6bf354_20 : Rule := ⟨"市、区县（自治县）教育督导机构", "按照行政管理权限就本条例第十四条和第十五条规定的一项或者几项事项实施专项督导", "就所有事项实施综合督导"⟩
theorem rule_c2f43f6bf354_20 (e : Evidence) (choice : Selection) :
    review check_c2f43f6bf354_20 e choice = .available ↔ fitsOption check_c2f43f6bf354_20 e choice :=
  review_iff check_c2f43f6bf354_20 e choice
example : tests check_c2f43f6bf354_20 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第二十二条（节选）　教育督导机构根据工作需要可以联合有关职能部门实施专项督导或者综合督导，也可以聘请相关专业人员参加专项督导或者综合督导。
两条可选路径核对
-/
def check_c2f43f6bf354_22 : Rule := ⟨"教育督导机构根据工作需要", "联合有关职能部门实施专项督导或者综合督导", "聘请相关专业人员参加专项督导或者综合督导"⟩
theorem rule_c2f43f6bf354_22 (e : Evidence) (choice : Selection) :
    review check_c2f43f6bf354_22 e choice = .available ↔ fitsOption check_c2f43f6bf354_22 e choice :=
  review_iff check_c2f43f6bf354_22 e choice
example : tests check_c2f43f6bf354_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十二条（节选）　（三）对跨区域、跨部门、跨行业或者重大疑难复杂的矛盾纠纷，可以协调相关单位、组织共同化解，也可以提请共同的上级主管机关协调化解。
两条可选路径核对
-/
def check_1200e13e8daf_22 : Rule := ⟨"（三）对跨区域、跨部门、跨行业或者重大疑难复杂的矛盾纠纷，", "协调相关单位、组织共同化解", "提请共同的上级主管机关协调化解"⟩
theorem rule_1200e13e8daf_22 (e : Evidence) (choice : Selection) :
    review check_1200e13e8daf_22 e choice = .available ↔ fitsOption check_1200e13e8daf_22 e choice :=
  review_iff check_1200e13e8daf_22 e choice
example : tests check_1200e13e8daf_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十一条（节选）　捐献执行人，可以由具有完全民事行为能力的自然人担任，也可以由捐献人生前工作单位、居住地的村（居）民委员会、养老机构或者其他组织担任。
两条可选路径核对
-/
def check_68808a260b78_11 : Rule := ⟨"捐献执行人，", "由具有完全民事行为能力的自然人担任", "由捐献人生前工作单位、居住地的村（居）民委员会、养老机构或者其他组织担任"⟩
theorem rule_68808a260b78_11 (e : Evidence) (choice : Selection) :
    review check_68808a260b78_11 e choice = .available ↔ fitsOption check_68808a260b78_11 e choice :=
  review_iff check_68808a260b78_11 e choice
example : tests check_68808a260b78_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第十七条（节选）　已划给农村村民造林的自留山、责任山，可以在自愿互利的前提下实行合作造林，也可以经农村集体经济组织同意后转包他人造林。
两条可选路径核对
-/
def check_57f5748c07d4_17 : Rule := ⟨"已划给农村村民造林的自留山、责任山，", "在自愿互利的前提下实行合作造林", "经农村集体经济组织同意后转包他人造林"⟩
theorem rule_57f5748c07d4_17 (e : Evidence) (choice : Selection) :
    review check_57f5748c07d4_17 e choice = .available ↔ fitsOption check_57f5748c07d4_17 e choice :=
  review_iff check_57f5748c07d4_17 e choice
example : tests check_57f5748c07d4_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
