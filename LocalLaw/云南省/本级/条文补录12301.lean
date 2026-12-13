import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十一条（节选）　连续经营一定年限，具备一定经济实力和生产经营规模的私营企业，其接收的大中专毕业生和专业技术人员，需要在企业所在地落户的，有关部门应当准予办理落户手续。
触发事实下的义务记录
-/
def check_0ba4a75d5e8c_21 : Rule :=
  ⟨"连续经营一定年限，具备一定经济实力和生产经营规模的私营企业，其接收的大中专毕业生和专业技术人员，需要在企业所在地落户的", "有关部门", "准予办理落户手续", .condition, .duty⟩
theorem rule_0ba4a75d5e8c_21 (e : Evidence) :
    review check_0ba4a75d5e8c_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0ba4a75d5e8c_21.condition = .yes ∧
      e.sameSubject check_0ba4a75d5e8c_21.subject = .yes ∧ stageFact check_0ba4a75d5e8c_21 e = .yes ∧
      e.occurrence check_0ba4a75d5e8c_21.action = .yes :=
  positive_iff check_0ba4a75d5e8c_21 e
example : tests check_0ba4a75d5e8c_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十五条（节选）　国家机关、企业事业单位分流、下岗人员申请开办个体工商户或者私营企业的，注册资本最低限额可以降低。
触发事实下的可选路径记录
-/
def check_0ba4a75d5e8c_25 : Rule :=
  ⟨"国家机关、企业事业单位分流、下岗人员申请开办个体工商户或者私营企业的", "注册资本最低限额", "降低", .condition, .option⟩
theorem rule_0ba4a75d5e8c_25 (e : Evidence) :
    review check_0ba4a75d5e8c_25 e = .selected ↔ e.scope = .yes ∧ e.facts check_0ba4a75d5e8c_25.condition = .yes ∧
      e.sameSubject check_0ba4a75d5e8c_25.subject = .yes ∧ stageFact check_0ba4a75d5e8c_25 e = .yes ∧
      e.occurrence check_0ba4a75d5e8c_25.action = .yes :=
  positive_iff check_0ba4a75d5e8c_25 e
example : tests check_0ba4a75d5e8c_25 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第十九条（节选）　本企业利润增长、劳动生产率提高或者当地人民政府发布的工资指导线提高的，职工方可以在协商中提出增加工资的合理要求。
触发事实下的可选路径记录
-/
def check_0cffaca70271_19 : Rule :=
  ⟨"本企业利润增长、劳动生产率提高或者当地人民政府发布的工资指导线提高的", "职工方", "在协商中提出增加工资的合理要求", .condition, .option⟩
theorem rule_0cffaca70271_19 (e : Evidence) :
    review check_0cffaca70271_19 e = .selected ↔ e.scope = .yes ∧ e.facts check_0cffaca70271_19.condition = .yes ∧
      e.sameSubject check_0cffaca70271_19.subject = .yes ∧ stageFact check_0cffaca70271_19 e = .yes ∧
      e.occurrence check_0cffaca70271_19.action = .yes :=
  positive_iff check_0cffaca70271_19 e
example : tests check_0cffaca70271_19 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第三十八条（节选）　企业工会未按照本条例规定向企业方发出协商要约书的，上级工会有权代为向企业方发出协商要约书，企业方收到协商要约书后，应当按照本条例规定与职工方进行协商。
后续时点下的义务记录
-/
def check_0cffaca70271_38 : Rule :=
  ⟨"企业工会未按照本条例规定向企业方发出协商要约书的，上级工会有权代为向企业方发出协商要约书，企业方收到协商要约书后", "", "按照本条例规定与职工方进行协商", .after, .duty⟩
theorem rule_0cffaca70271_38 (e : Evidence) :
    review check_0cffaca70271_38 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0cffaca70271_38.condition = .yes ∧
      e.sameSubject check_0cffaca70271_38.subject = .yes ∧ stageFact check_0cffaca70271_38 e = .yes ∧
      e.occurrence check_0cffaca70271_38.action = .yes :=
  positive_iff check_0cffaca70271_38 e
example : tests check_0cffaca70271_38 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第二十九条（节选）　（五）旅居国外的中华人民共和国公民选举期间在本省的，可以持中华人民共和国有效护照参加原籍地或出国前居住地或者现在工作地的选区进行登记，并参加选举。
触发事实下的可选路径记录
-/
def check_dbd3652ddcc7_29 : Rule :=
  ⟨"（五）旅居国外的中华人民共和国公民选举期间在本省的", "", "持中华人民共和国有效护照参加原籍地或出国前居住地或者现在工作地的选区进行登记，并参加选举", .condition, .option⟩
theorem rule_dbd3652ddcc7_29 (e : Evidence) :
    review check_dbd3652ddcc7_29 e = .selected ↔ e.scope = .yes ∧ e.facts check_dbd3652ddcc7_29.condition = .yes ∧
      e.sameSubject check_dbd3652ddcc7_29.subject = .yes ∧ stageFact check_dbd3652ddcc7_29 e = .yes ∧
      e.occurrence check_dbd3652ddcc7_29.action = .yes :=
  positive_iff check_dbd3652ddcc7_29 e
example : tests check_dbd3652ddcc7_29 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第四十七条（节选）　鉴定委托人或者当事人送鉴材料失实或者虚假，造成鉴定错误的，应当承担法律责任。
触发事实下的义务记录
-/
def check_1e78d0a27883_47 : Rule :=
  ⟨"鉴定委托人或者当事人送鉴材料失实或者虚假，造成鉴定错误的", "", "承担法律责任", .condition, .duty⟩
theorem rule_1e78d0a27883_47 (e : Evidence) :
    review check_1e78d0a27883_47 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1e78d0a27883_47.condition = .yes ∧
      e.sameSubject check_1e78d0a27883_47.subject = .yes ∧ stageFact check_1e78d0a27883_47 e = .yes ∧
      e.occurrence check_1e78d0a27883_47.action = .yes :=
  positive_iff check_1e78d0a27883_47 e
example : tests check_1e78d0a27883_47 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第三十一条（节选）　村民委员会、村民会议、村民代表会议及村民小组，在制定村民自治章程、村规民约或者决定农村土地承包经营、集体经济组织收益分配、土地征收征用补偿费使用、宅基地使用等方面的事项时，不得以妇女未婚、结婚、离婚、丧偶等为由，侵害妇女依法享有的与其他集体组织成员平等的权益。
办理场合下的禁令记录
-/
def check_8db231baf677_31 : Rule :=
  ⟨"村民委员会、村民会议、村民代表会议及村民小组，在制定村民自治章程、村规民约或者决定农村土地承包经营、集体经济组织收益分配、土地征收征用补偿费使用、宅基地使用等方面的事项时", "", "以妇女未婚、结婚、离婚、丧偶等为由，侵害妇女依法享有的与其他集体组织成员平等的权益", .during, .ban⟩
theorem rule_8db231baf677_31 (e : Evidence) :
    review check_8db231baf677_31 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_8db231baf677_31.condition = .yes ∧
      e.sameSubject check_8db231baf677_31.subject = .yes ∧ stageFact check_8db231baf677_31 e = .yes ∧
      e.occurrence check_8db231baf677_31.action = .yes :=
  positive_iff check_8db231baf677_31 e
example : tests check_8db231baf677_31 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .prohibitedAct, .otherStage] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第三十三条（节选）　离婚、丧偶的妇女有权处置其依法所得的财产，携带其合法财产再婚或者迁移时，任何人不得干涉。
办理场合下的禁令记录
-/
def check_8db231baf677_33 : Rule :=
  ⟨"离婚、丧偶的妇女有权处置其依法所得的财产，携带其合法财产再婚或者迁移时", "任何人", "干涉", .during, .ban⟩
theorem rule_8db231baf677_33 (e : Evidence) :
    review check_8db231baf677_33 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_8db231baf677_33.condition = .yes ∧
      e.sameSubject check_8db231baf677_33.subject = .yes ∧ stageFact check_8db231baf677_33 e = .yes ∧
      e.occurrence check_8db231baf677_33.action = .yes :=
  positive_iff check_8db231baf677_33 e
example : tests check_8db231baf677_33 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .prohibitedAct, .otherStage] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第四十一条（节选）　未成年人住所地的村（居）民委员会、妇女联合会，未成年人的父母或者其他监护人所在单位，以及学校、幼儿园等有关密切接触未成年人的单位，发现父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的，应当予以批评教育、劝诫制止，必要时督促其接受家庭教育指导。
触发事实下的义务记录
-/
def check_d0a85bb772f3_41 : Rule :=
  ⟨"未成年人住所地的村（居）民委员会、妇女联合会，未成年人的父母或者其他监护人所在单位，以及学校、幼儿园等有关密切接触未成年人的单位，发现父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的", "", "予以批评教育、劝诫制止，必要时督促其接受家庭教育指导", .condition, .duty⟩
theorem rule_d0a85bb772f3_41 (e : Evidence) :
    review check_d0a85bb772f3_41 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d0a85bb772f3_41.condition = .yes ∧
      e.sameSubject check_d0a85bb772f3_41.subject = .yes ∧ stageFact check_d0a85bb772f3_41 e = .yes ∧
      e.occurrence check_d0a85bb772f3_41.action = .yes :=
  positive_iff check_d0a85bb772f3_41 e
example : tests check_d0a85bb772f3_41 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第十条（节选）　拍卖、转让、租赁、入股、联营及中外合资、合作经营国家和集体所有的商品林林木所有权和林地使用权的，应当事先经县级以上林业行政主管部门组织进行森林资源调查、估价。
触发事实下的义务记录
-/
def check_92400f06f3dc_10 : Rule :=
  ⟨"拍卖、转让、租赁、入股、联营及中外合资、合作经营国家和集体所有的商品林林木所有权和林地使用权的", "", "事先经县级以上林业行政主管部门组织进行森林资源调查、估价", .condition, .duty⟩
theorem rule_92400f06f3dc_10 (e : Evidence) :
    review check_92400f06f3dc_10 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_92400f06f3dc_10.condition = .yes ∧
      e.sameSubject check_92400f06f3dc_10.subject = .yes ∧ stageFact check_92400f06f3dc_10 e = .yes ∧
      e.occurrence check_92400f06f3dc_10.action = .yes :=
  positive_iff check_92400f06f3dc_10 e
example : tests check_92400f06f3dc_10 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第二十二条（节选）　当事人未在强制拆除公告期限内搬离违法建筑内财物的，违法建筑处置部门或者乡（镇）人民政府应当在公证机构公证或者无利害关系的第三方见证下，将财物登记造册，运送他处存放、妥善保管，并通知当事人领取。
触发事实下的义务记录
-/
def check_4ed51133e6c5_22 : Rule :=
  ⟨"当事人未在强制拆除公告期限内搬离违法建筑内财物的", "违法建筑处置部门或者乡（镇）人民政府", "在公证机构公证或者无利害关系的第三方见证下，将财物登记造册，运送他处存放、妥善保管，并通知当事人领取", .condition, .duty⟩
theorem rule_4ed51133e6c5_22 (e : Evidence) :
    review check_4ed51133e6c5_22 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_4ed51133e6c5_22.condition = .yes ∧
      e.sameSubject check_4ed51133e6c5_22.subject = .yes ∧ stageFact check_4ed51133e6c5_22 e = .yes ∧
      e.occurrence check_4ed51133e6c5_22.action = .yes :=
  positive_iff check_4ed51133e6c5_22 e
example : tests check_4ed51133e6c5_22 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第五十二条（节选）　道路运输管理机构聘请的道路运输协管员，经培训合格后，可以协助道路运输管理机构维护道路运输市场秩序和查处道路运输违法、违规行为。
后续时点下的可选路径记录
-/
def check_6110da471c08_52 : Rule :=
  ⟨"道路运输管理机构聘请的道路运输协管员，经培训合格后", "", "协助道路运输管理机构维护道路运输市场秩序和查处道路运输违法、违规行为", .after, .option⟩
theorem rule_6110da471c08_52 (e : Evidence) :
    review check_6110da471c08_52 e = .selected ↔ e.scope = .yes ∧ e.facts check_6110da471c08_52.condition = .yes ∧
      e.sameSubject check_6110da471c08_52.subject = .yes ∧ stageFact check_6110da471c08_52 e = .yes ∧
      e.occurrence check_6110da471c08_52.action = .yes :=
  positive_iff check_6110da471c08_52 e
example : tests check_6110da471c08_52 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第二十三条（节选）　收件人或者代收人发现外包装破损，有权当面开拆验视，发现内件短少、损毁或者与运单不符时，可以拒绝签收，并在运单上注明原因、时间，签署姓名。
办理场合下的可选路径记录
-/
def check_5332dcce0624_23 : Rule :=
  ⟨"收件人或者代收人发现外包装破损，有权当面开拆验视，发现内件短少、损毁或者与运单不符时", "", "拒绝签收，并在运单上注明原因、时间，签署姓名", .during, .option⟩
theorem rule_5332dcce0624_23 (e : Evidence) :
    review check_5332dcce0624_23 e = .selected ↔ e.scope = .yes ∧ e.facts check_5332dcce0624_23.condition = .yes ∧
      e.sameSubject check_5332dcce0624_23.subject = .yes ∧ stageFact check_5332dcce0624_23 e = .yes ∧
      e.occurrence check_5332dcce0624_23.action = .yes :=
  positive_iff check_5332dcce0624_23 e
example : tests check_5332dcce0624_23 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .selected, .otherStage] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第十八条（节选）　集体合同期满前六十日内，企业职工一方或者企业方提出续签集体合同要求的，双方应当进行协商，签订新的集体合同。
触发事实下的义务记录
-/
def check_400fe869816a_18 : Rule :=
  ⟨"集体合同期满前六十日内，企业职工一方或者企业方提出续签集体合同要求的", "双方", "进行协商，签订新的集体合同", .condition, .duty⟩
theorem rule_400fe869816a_18 (e : Evidence) :
    review check_400fe869816a_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_400fe869816a_18.condition = .yes ∧
      e.sameSubject check_400fe869816a_18.subject = .yes ∧ stageFact check_400fe869816a_18 e = .yes ∧
      e.occurrence check_400fe869816a_18.action = .yes :=
  positive_iff check_400fe869816a_18 e
example : tests check_400fe869816a_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第二十九条（节选）　风景名胜区规划实施前已建成的建筑物、构筑物，因风景名胜保护需要拆除或者迁出的，风景名胜区管理机构应当依法对财产所有权人、使用权人给予补偿。
触发事实下的义务记录
-/
def check_4527826d65d0_29 : Rule :=
  ⟨"风景名胜区规划实施前已建成的建筑物、构筑物，因风景名胜保护需要拆除或者迁出的", "风景名胜区管理机构", "依法对财产所有权人、使用权人给予补偿", .condition, .duty⟩
theorem rule_4527826d65d0_29 (e : Evidence) :
    review check_4527826d65d0_29 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_4527826d65d0_29.condition = .yes ∧
      e.sameSubject check_4527826d65d0_29.subject = .yes ∧ stageFact check_4527826d65d0_29 e = .yes ∧
      e.occurrence check_4527826d65d0_29.action = .yes :=
  positive_iff check_4527826d65d0_29 e
example : tests check_4527826d65d0_29 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
