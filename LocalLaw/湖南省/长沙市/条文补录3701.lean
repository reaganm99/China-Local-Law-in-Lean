import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会立法工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_d3f3ca786257_30 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会立法工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_d3f3ca786257_30 (e : Evidence) :
    favorable (review check_d3f3ca786257_30 e) ↔ supported check_d3f3ca786257_30 e :=
  review_iff check_d3f3ca786257_30 e
example : tests check_d3f3ca786257_30 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第二十二条（节选）　缓缴住房公积金的单位，在发生合并、分立情形时，原单位应当为职工补缴缓缴的住房公积金；
当时履责分支核对
-/
def check_1d3b17c1168b_22 : Rule := ⟨"缓缴住房公积金的单位，在发生合并、分立情形时", .atEvent, "原单位", .duty, "为职工补缴缓缴的住房公积金"⟩
theorem rule_1d3b17c1168b_22 (e : Evidence) :
    favorable (review check_1d3b17c1168b_22 e) ↔ supported check_1d3b17c1168b_22 e :=
  review_iff check_1d3b17c1168b_22 e
example : tests check_1d3b17c1168b_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三十一条（节选）　职工使用住房公积金贷款购买经济适用住房、普通商品房后，享受城镇居民最低生活保障的，可以向管理中心申请住房公积金贷款利息补贴。
条件授权分支核对
-/
def check_1d3b17c1168b_31 : Rule := ⟨"职工使用住房公积金贷款购买经济适用住房、普通商品房后，享受城镇居民最低生活保障的", .caseFact, "", .permission, "向管理中心申请住房公积金贷款利息补贴"⟩
theorem rule_1d3b17c1168b_31 (e : Evidence) :
    favorable (review check_1d3b17c1168b_31 e) ↔ supported check_1d3b17c1168b_31 e :=
  review_iff check_1d3b17c1168b_31 e
example : tests check_1d3b17c1168b_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十三条（节选）　使用不可移动文物的，应当与文化行政管理部门签订保护责任书，负责建筑物及其附属物的安全、保养和维修，接受文化行政管理部门的指导和监督。
条件履责分支核对
-/
def check_8cd18d6a2722_23 : Rule := ⟨"使用不可移动文物的", .caseFact, "", .duty, "与文化行政管理部门签订保护责任书，负责建筑物及其附属物的安全、保养和维修，接受文化行政管理部门的指导和监督"⟩
theorem rule_8cd18d6a2722_23 (e : Evidence) :
    favorable (review check_8cd18d6a2722_23 e) ↔ supported check_8cd18d6a2722_23 e :=
  review_iff check_8cd18d6a2722_23 e
example : tests check_8cd18d6a2722_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第二十八条（节选）　用户违反本条例第二十七条规定无正当理由逾期不交付水费的，城市供水企业可以依照《中华人民共和国民法典》的相关规定加收违约金；
条件授权分支核对
-/
def check_d905177eea96_28 : Rule := ⟨"用户违反本条例第二十七条规定无正当理由逾期不交付水费的", .caseFact, "城市供水企业", .permission, "依照《中华人民共和国民法典》的相关规定加收违约金"⟩
theorem rule_d905177eea96_28 (e : Evidence) :
    favorable (review check_d905177eea96_28 e) ↔ supported check_d905177eea96_28 e :=
  review_iff check_d905177eea96_28 e
example : tests check_d905177eea96_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第四十三条（节选）　从事洗浴、游泳、水上娱乐等经营业务的，应当安装、使用节约用水设施、设备，提高水的利用率。
条件履责分支核对
-/
def check_d905177eea96_43 : Rule := ⟨"从事洗浴、游泳、水上娱乐等经营业务的", .caseFact, "", .duty, "安装、使用节约用水设施、设备，提高水的利用率"⟩
theorem rule_d905177eea96_43 (e : Evidence) :
    favorable (review check_d905177eea96_43 e) ↔ supported check_d905177eea96_43 e :=
  review_iff check_d905177eea96_43 e
example : tests check_d905177eea96_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第五十条（节选）　在城市供水用水活动中，违反民事法律、法规的，应当依法承担民事责任。
条件履责分支核对
-/
def check_d905177eea96_50 : Rule := ⟨"在城市供水用水活动中，违反民事法律、法规的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_d905177eea96_50 (e : Evidence) :
    favorable (review check_d905177eea96_50 e) ↔ supported check_d905177eea96_50 e :=
  review_iff check_d905177eea96_50 e
example : tests check_d905177eea96_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十三条（节选）　在地下管线工程覆土前，应当由具有相应测量资质等级的单位，按照国家、省、市有关技术标准、技术规程对地下管线进行竣工测量。
事前履责分支核对
-/
def check_d5d0d0730aab_13 : Rule := ⟨"在地下管线工程覆土前", .before, "", .duty, "由具有相应测量资质等级的单位，按照国家、省、市有关技术标准、技术规程对地下管线进行竣工测量"⟩
theorem rule_d5d0d0730aab_13 (e : Evidence) :
    favorable (review check_d5d0d0730aab_13 e) ↔ supported check_d5d0d0730aab_13 e :=
  review_iff check_d5d0d0730aab_13 e
example : tests check_d5d0d0730aab_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十七条（节选）　地下管线权属单位废弃地下管线的，应当及时处置，消除安全隐患，同时报市城乡建设主管部门备案。
条件履责分支核对
-/
def check_526bc4b7236d_27 : Rule := ⟨"地下管线权属单位废弃地下管线的", .caseFact, "", .duty, "及时处置，消除安全隐患，同时报市城乡建设主管部门备案"⟩
theorem rule_526bc4b7236d_27 (e : Evidence) :
    favorable (review check_526bc4b7236d_27 e) ↔ supported check_526bc4b7236d_27 e :=
  review_iff check_526bc4b7236d_27 e
example : tests check_526bc4b7236d_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十四条（节选）　对于已规划入廊的地下管线，在综合管廊以外的位置进行建设的，发改、自然资源和规划、建设、城管等主管部门不得办理相关手续。
条件禁令分支核对
-/
def check_526bc4b7236d_34 : Rule := ⟨"对于已规划入廊的地下管线，在综合管廊以外的位置进行建设的", .caseFact, "发改、自然资源和规划、建设、城管等主管部门", .ban, "办理相关手续"⟩
theorem rule_526bc4b7236d_34 (e : Evidence) :
    favorable (review check_526bc4b7236d_34 e) ↔ supported check_526bc4b7236d_34 e :=
  review_iff check_526bc4b7236d_34 e
example : tests check_526bc4b7236d_34 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第二十九条（节选）　处置建筑垃圾的单位在运输建筑垃圾时，应当随车携带建筑垃圾处置核准文件，按照规定的运输路线、时间运往指定的建筑垃圾消纳场地。
当时履责分支核对
-/
def check_010ccf4d1ae8_29 : Rule := ⟨"处置建筑垃圾的单位在运输建筑垃圾时", .atEvent, "", .duty, "随车携带建筑垃圾处置核准文件，按照规定的运输路线、时间运往指定的建筑垃圾消纳场地"⟩
theorem rule_010ccf4d1ae8_29 (e : Evidence) :
    favorable (review check_010ccf4d1ae8_29 e) ↔ supported check_010ccf4d1ae8_29 e :=
  review_iff check_010ccf4d1ae8_29 e
example : tests check_010ccf4d1ae8_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第八条（节选）　船舶通过城市桥梁下的水域时，应当按照桥梁航标设置、国家通航标准和船舶通行规定，结合通航水位，在限定的航道通行。
当时履责分支核对
-/
def check_96d06283357f_8 : Rule := ⟨"船舶通过城市桥梁下的水域时", .atEvent, "", .duty, "按照桥梁航标设置、国家通航标准和船舶通行规定，结合通航水位，在限定的航道通行"⟩
theorem rule_96d06283357f_8 (e : Evidence) :
    favorable (review check_96d06283357f_8 e) ↔ supported check_96d06283357f_8 e :=
  review_iff check_96d06283357f_8 e
example : tests check_96d06283357f_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第三十条（节选）　城市管理行政执法人员执行公务时，应当宣传法律法规，恪守职业道德，自觉接受社会监督。
当时履责分支核对
-/
def check_936d43f730bf_30 : Rule := ⟨"城市管理行政执法人员执行公务时", .atEvent, "", .duty, "宣传法律法规，恪守职业道德，自觉接受社会监督"⟩
theorem rule_936d43f730bf_30 (e : Evidence) :
    favorable (review check_936d43f730bf_30 e) ↔ supported check_936d43f730bf_30 e :=
  review_iff check_936d43f730bf_30 e
example : tests check_936d43f730bf_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第三十四条（节选）　经批准临时占用城市绿地的，占用单位应当在现场设立公示牌，公示占用单位、事由、期限和批准单位、时间及恢复方案等相关信息，接受公众监督。
条件履责分支核对
-/
def check_d1bb891ad64f_34 : Rule := ⟨"经批准临时占用城市绿地的", .caseFact, "占用单位", .duty, "在现场设立公示牌，公示占用单位、事由、期限和批准单位、时间及恢复方案等相关信息，接受公众监督"⟩
theorem rule_d1bb891ad64f_34 (e : Evidence) :
    favorable (review check_d1bb891ad64f_34 e) ↔ supported check_d1bb891ad64f_34 e :=
  review_iff check_d1bb891ad64f_34 e
example : tests check_d1bb891ad64f_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第十二条（节选）　县（市、区）人民政府在发布征收土地预公告、征地补偿安置公告、征收土地公告时，应当同步将拟征收房屋、其他地上附着物及青苗补偿、各项补偿费用明细以及被征地农民安置等情况，在拟征收土地所在乡（镇）、街道、村（社区）、村（居）民小组显著位置主动公示，接受群众监督。
当时履责分支核对
-/
def check_c5d8a3f74220_12 : Rule := ⟨"县（市、区）人民政府在发布征收土地预公告、征地补偿安置公告、征收土地公告时", .atEvent, "", .duty, "同步将拟征收房屋、其他地上附着物及青苗补偿、各项补偿费用明细以及被征地农民安置等情况，在拟征收土地所在乡（镇）、街道、村（社区）、村（居）民小组显著位置主动公示，接受群众监督"⟩
theorem rule_c5d8a3f74220_12 (e : Evidence) :
    favorable (review check_c5d8a3f74220_12 e) ↔ supported check_c5d8a3f74220_12 e :=
  review_iff check_c5d8a3f74220_12 e
example : tests check_c5d8a3f74220_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十五条（节选）　自动驾驶汽车因发生故障驶出规定通行的区域、道路，或者出现其他可能影响交通安全的情形时，驾驶人、安全员或者平台安全监控人员应当按照规定立即采取人工接管、开启危险警示灯、降低行驶速度并将车辆行驶至不妨碍交通的地方停放等措施降低事故风险。
当时履责分支核对
-/
def check_4f34282a3343_25 : Rule := ⟨"自动驾驶汽车因发生故障驶出规定通行的区域、道路，或者出现其他可能影响交通安全的情形时", .atEvent, "驾驶人、安全员或者平台安全监控人员", .duty, "按照规定立即采取人工接管、开启危险警示灯、降低行驶速度并将车辆行驶至不妨碍交通的地方停放等措施降低事故风险"⟩
theorem rule_4f34282a3343_25 (e : Evidence) :
    favorable (review check_4f34282a3343_25 e) ↔ supported check_4f34282a3343_25 e :=
  review_iff check_4f34282a3343_25 e
example : tests check_4f34282a3343_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
