import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十二条（节选）　天府新区应当积极融入西部陆海新通道建设，充分利用区域全面经济伙伴关系协定等国际协定，扩大优势产品出口和优质商品进口，建设“一带一路”进出口商品集散中心。
适用语境与履行义务
-/
def check_58ca21d3338a_32 : Rule :=
  ⟨"天府新区", "天府新区", "", "积极融入西部陆海新通道建设，充分利用区域全面经济伙伴关系协定等国际协定，扩大优势产品出口和优质商品进口，建设“一带一路”进出口商品集散中心", .duty⟩
theorem rule_58ca21d3338a_32 (e : Evidence) :
    review check_58ca21d3338a_32 e = outcome check_58ca21d3338a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_58ca21d3338a_32.context = .yes ∧ e.party check_58ca21d3338a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58ca21d3338a_32.action = .yes ∧ qualification check_58ca21d3338a_32 e = .yes :=
  review_iff check_58ca21d3338a_32 e
example : tests check_58ca21d3338a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第三十条（节选）　在新建、改建公路建筑控制区内，原有建筑物、构筑物对交通安全和公路畅通无严重影响的，可维持原状，不得重建和改建。
适用语境与禁止行为
-/
def check_2767d51d3de0_30 : Rule :=
  ⟨"在新建、改建公路建筑控制区内，原有建筑物、构筑物对交通安全和公路畅通无严重影响的，可维持原状", "在新建、改建公路建筑控制区内，原有建筑物、构筑物对交通安全和公路畅通无严重影响的，可维持原状", "", "重建和改建", .ban⟩
theorem rule_2767d51d3de0_30 (e : Evidence) :
    review check_2767d51d3de0_30 e = outcome check_2767d51d3de0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2767d51d3de0_30.context = .yes ∧ e.party check_2767d51d3de0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2767d51d3de0_30.action = .yes ∧ qualification check_2767d51d3de0_30 e = .yes :=
  review_iff check_2767d51d3de0_30 e
example : tests check_2767d51d3de0_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第十七条（节选）　不具备无害化处理条件的,应当委托专业的无害化处理运营单位集中处理。
适用语境与履行义务
-/
def check_971ca9ff90e5_17 : Rule :=
  ⟨"不具备无害化处理条件的,", "不具备无害化处理条件的,", "", "委托专业的无害化处理运营单位集中处理", .duty⟩
theorem rule_971ca9ff90e5_17 (e : Evidence) :
    review check_971ca9ff90e5_17 e = outcome check_971ca9ff90e5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_971ca9ff90e5_17.context = .yes ∧ e.party check_971ca9ff90e5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_971ca9ff90e5_17.action = .yes ∧ qualification check_971ca9ff90e5_17 e = .yes :=
  review_iff check_971ca9ff90e5_17 e
example : tests check_971ca9ff90e5_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十八条（节选）　农村闲置的宅基地在符合国土空间规划、用途管制和尊重农村村民意愿的前提下，经依法办理相关手续后，可以用于发展休闲农业、乡村旅游、餐饮民宿、文化体验、创意办公、电子商务等新产业、新业态，以及农产品冷链、初加工、仓储等一二三产业融合发展项目。
适用语境与选择办理
-/
def check_151546df6503_58 : Rule :=
  ⟨"农村闲置的宅基地在符合国土空间规划、用途管制和尊重农村村民意愿的前提下，经依法办理相关手续后", "农村闲置的宅基地在符合国土空间规划、用途管制和尊重农村村民意愿的前提下，经依法办理相关手续后", "", "用于发展休闲农业、乡村旅游、餐饮民宿、文化体验、创意办公、电子商务等新产业、新业态，以及农产品冷链、初加工、仓储等一二三产业融合发展项目", .choice⟩
theorem rule_151546df6503_58 (e : Evidence) :
    review check_151546df6503_58 e = outcome check_151546df6503_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_151546df6503_58.context = .yes ∧ e.party check_151546df6503_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_151546df6503_58.action = .yes ∧ qualification check_151546df6503_58 e = .yes :=
  review_iff check_151546df6503_58 e
example : tests check_151546df6503_58 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第七条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_28a1b24ab163_7 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_28a1b24ab163_7 (e : Evidence) :
    review check_28a1b24ab163_7 e = outcome check_28a1b24ab163_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_28a1b24ab163_7.context = .yes ∧ e.party check_28a1b24ab163_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28a1b24ab163_7.action = .yes ∧ qualification check_28a1b24ab163_7 e = .yes :=
  review_iff check_28a1b24ab163_7 e
example : tests check_28a1b24ab163_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第八条（节选）　（九）协助县（市、区）人民政府及其街道办事处完成应当由居民委员会办理的其他事项。
适用语境与履行义务
-/
def check_28a1b24ab163_8 : Rule :=
  ⟨"（九）协助县（市、区）人民政府及其街道办事处完成", "（九）协助县（市、区）人民政府及其街道办事处完成", "", "由居民委员会办理的其他事项", .duty⟩
theorem rule_28a1b24ab163_8 (e : Evidence) :
    review check_28a1b24ab163_8 e = outcome check_28a1b24ab163_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_28a1b24ab163_8.context = .yes ∧ e.party check_28a1b24ab163_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28a1b24ab163_8.action = .yes ∧ qualification check_28a1b24ab163_8 e = .yes :=
  review_iff check_28a1b24ab163_8 e
example : tests check_28a1b24ab163_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十条（节选）　居民委员会每届任期五年，其成员可以连选连任。
适用语境与选择办理
-/
def check_28a1b24ab163_20 : Rule :=
  ⟨"居民委员会每届任期五年", "其成员", "", "连选连任", .choice⟩
theorem rule_28a1b24ab163_20 (e : Evidence) :
    review check_28a1b24ab163_20 e = outcome check_28a1b24ab163_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_28a1b24ab163_20.context = .yes ∧ e.party check_28a1b24ab163_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28a1b24ab163_20.action = .yes ∧ qualification check_28a1b24ab163_20 e = .yes :=
  review_iff check_28a1b24ab163_20 e
example : tests check_28a1b24ab163_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二十条（节选）　企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度，工会有权要求纠正，保障职工依法行使民主管理的权利。
适用语境与行使权利
-/
def check_77dc3832dd4d_20 : Rule :=
  ⟨"企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度", "工会", "", "要求纠正，保障职工依法行使民主管理的权利", .right⟩
theorem rule_77dc3832dd4d_20 (e : Evidence) :
    review check_77dc3832dd4d_20 e = outcome check_77dc3832dd4d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_77dc3832dd4d_20.context = .yes ∧ e.party check_77dc3832dd4d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77dc3832dd4d_20.action = .yes ∧ qualification check_77dc3832dd4d_20 e = .yes :=
  review_iff check_77dc3832dd4d_20 e
example : tests check_77dc3832dd4d_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十五条（节选）　归侨、侨眷的侨汇收入和归侨、侨眷在境外的私有财产换成外汇调入国内的，受法律保护并依法享受有关税收优惠政策，任何单位和个人不得侵占、延迟支付、强行借贷、非法冻结和没收。
适用语境与禁止行为
-/
def check_140b3322df49_15 : Rule :=
  ⟨"归侨、侨眷的侨汇收入和归侨、侨眷在境外的私有财产换成外汇调入国内的，受法律保护并依法享受有关税收优惠政策", "任何单位和个人", "", "侵占、延迟支付、强行借贷、非法冻结和没收", .ban⟩
theorem rule_140b3322df49_15 (e : Evidence) :
    review check_140b3322df49_15 e = outcome check_140b3322df49_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_140b3322df49_15.context = .yes ∧ e.party check_140b3322df49_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140b3322df49_15.action = .yes ∧ qualification check_140b3322df49_15 e = .yes :=
  review_iff check_140b3322df49_15 e
example : tests check_140b3322df49_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第五条（节选）　乡、民族乡、镇人民政府应当为村民委员会协助开展的工作提供必要的条件和资助。
适用语境与履行义务
-/
def check_e485c6895669_5 : Rule :=
  ⟨"乡、民族乡、镇人民政府", "乡、民族乡、镇人民政府", "", "为村民委员会协助开展的工作提供必要的条件和资助", .duty⟩
theorem rule_e485c6895669_5 (e : Evidence) :
    review check_e485c6895669_5 e = outcome check_e485c6895669_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e485c6895669_5.context = .yes ∧ e.party check_e485c6895669_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e485c6895669_5.action = .yes ∧ qualification check_e485c6895669_5 e = .yes :=
  review_iff check_e485c6895669_5 e
example : tests check_e485c6895669_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十一条（节选）　未经审核同意的设计方案，不得交付施工。
适用语境与禁止行为
-/
def check_d23a15aa40df_21 : Rule :=
  ⟨"未经审核同意的设计方案", "未经审核同意的设计方案", "", "交付施工", .ban⟩
theorem rule_d23a15aa40df_21 (e : Evidence) :
    review check_d23a15aa40df_21 e = outcome check_d23a15aa40df_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d23a15aa40df_21.context = .yes ∧ e.party check_d23a15aa40df_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d23a15aa40df_21.action = .yes ∧ qualification check_d23a15aa40df_21 e = .yes :=
  review_iff check_d23a15aa40df_21 e
example : tests check_d23a15aa40df_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第十六条（节选）　在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊、水库的周边和饮用水水源地保护区，土地所有权人、使用权人或者有关管理单位应当营造植物保护带。
适用语境与履行义务
-/
def check_6442fbee8fb4_16 : Rule :=
  ⟨"在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊、水库的周边和饮用水水源地保护区", "土地所有权人、使用权人或者有关管理单位", "", "营造植物保护带", .duty⟩
theorem rule_6442fbee8fb4_16 (e : Evidence) :
    review check_6442fbee8fb4_16 e = outcome check_6442fbee8fb4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6442fbee8fb4_16.context = .yes ∧ e.party check_6442fbee8fb4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6442fbee8fb4_16.action = .yes ∧ qualification check_6442fbee8fb4_16 e = .yes :=
  review_iff check_6442fbee8fb4_16 e
example : tests check_6442fbee8fb4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第十六条（节选）　车辆所有人或者管理人可以自己选择购买、安装符合国家相关标准的卫星定位装置，实行动态管理，并建立信息共享平台。
适用语境与选择办理
-/
def check_89eb25c392be_16 : Rule :=
  ⟨"车辆所有人或者管理人", "车辆所有人或者管理人", "", "自己选择购买、安装符合国家相关标准的卫星定位装置，实行动态管理，并建立信息共享平台", .choice⟩
theorem rule_89eb25c392be_16 (e : Evidence) :
    review check_89eb25c392be_16 e = outcome check_89eb25c392be_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_16.context = .yes ∧ e.party check_89eb25c392be_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_16.action = .yes ∧ qualification check_89eb25c392be_16 e = .yes :=
  review_iff check_89eb25c392be_16 e
example : tests check_89eb25c392be_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第十八条（节选）　从事该类运输的组织及其驾驶人员应当依法取得相应资质许可。
限定方式与履行义务
-/
def check_89eb25c392be_18 : Rule :=
  ⟨"从事该类运输的组织及其驾驶人员", "从事该类运输的组织及其驾驶人员", "依法", "取得相应资质许可", .duty⟩
theorem rule_89eb25c392be_18 (e : Evidence) :
    review check_89eb25c392be_18 e = outcome check_89eb25c392be_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_18.context = .yes ∧ e.party check_89eb25c392be_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_18.action = .yes ∧ qualification check_89eb25c392be_18 e = .yes :=
  review_iff check_89eb25c392be_18 e
example : tests check_89eb25c392be_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第二十一条（节选）　鼓励申请人对具备申请专利条件的发明创造申请国内、国外专利，管理专利工作的部门应当给予必要的指导。
适用语境与履行义务
-/
def check_f1f6318e690d_21 : Rule :=
  ⟨"鼓励申请人对具备申请专利条件的发明创造申请国内、国外专利", "管理专利工作的部门", "", "给予必要的指导", .duty⟩
theorem rule_f1f6318e690d_21 (e : Evidence) :
    review check_f1f6318e690d_21 e = outcome check_f1f6318e690d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1f6318e690d_21.context = .yes ∧ e.party check_f1f6318e690d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1f6318e690d_21.action = .yes ∧ qualification check_f1f6318e690d_21 e = .yes :=
  review_iff check_f1f6318e690d_21 e
example : tests check_f1f6318e690d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第三十六条（节选）　价格工作人员执行公务必须有两人以上，并出示行政执法证件。
适用语境与履行义务
-/
def check_b18bf3acba7a_36 : Rule :=
  ⟨"价格工作人员执行公务", "价格工作人员执行公务", "", "有两人以上，并出示行政执法证件", .duty⟩
theorem rule_b18bf3acba7a_36 (e : Evidence) :
    review check_b18bf3acba7a_36 e = outcome check_b18bf3acba7a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18bf3acba7a_36.context = .yes ∧ e.party check_b18bf3acba7a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18bf3acba7a_36.action = .yes ∧ qualification check_b18bf3acba7a_36 e = .yes :=
  review_iff check_b18bf3acba7a_36 e
example : tests check_b18bf3acba7a_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第四条（节选）　法律、法规和省人民政府规章规定要求企业提供人力、物力和财力，是企业应尽的义务，企业必须履行。
适用语境与履行义务
-/
def check_7cfa0f38d60f_4 : Rule :=
  ⟨"法律、法规和省人民政府规章规定要求企业提供人力、物力和财力，是企业应尽的义务", "企业", "", "履行", .duty⟩
theorem rule_7cfa0f38d60f_4 (e : Evidence) :
    review check_7cfa0f38d60f_4 e = outcome check_7cfa0f38d60f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfa0f38d60f_4.context = .yes ∧ e.party check_7cfa0f38d60f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfa0f38d60f_4.action = .yes ∧ qualification check_7cfa0f38d60f_4 e = .yes :=
  review_iff check_7cfa0f38d60f_4 e
example : tests check_7cfa0f38d60f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第十五条（节选）　国家安全机关应当会同有关部门依法采取保护措施。
适用语境与履行义务
-/
def check_32913db28e93_15 : Rule :=
  ⟨"国家安全机关", "国家安全机关", "", "会同有关部门依法采取保护措施", .duty⟩
theorem rule_32913db28e93_15 (e : Evidence) :
    review check_32913db28e93_15 e = outcome check_32913db28e93_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_32913db28e93_15.context = .yes ∧ e.party check_32913db28e93_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32913db28e93_15.action = .yes ∧ qualification check_32913db28e93_15 e = .yes :=
  review_iff check_32913db28e93_15 e
example : tests check_32913db28e93_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第二十五条（节选）　在城市、镇规划区和其他特殊区域内的古树名木以及古树群，其保护范围可以由县（市、区）人民政府古树名木主管部门根据实际情况划定。
适用语境与选择办理
-/
def check_b4d576b45b1a_25 : Rule :=
  ⟨"在城市、镇规划区和其他特殊区域内的古树名木以及古树群", "其保护范围", "", "由县（市、区）人民政府古树名木主管部门根据实际情况划定", .choice⟩
theorem rule_b4d576b45b1a_25 (e : Evidence) :
    review check_b4d576b45b1a_25 e = outcome check_b4d576b45b1a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d576b45b1a_25.context = .yes ∧ e.party check_b4d576b45b1a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d576b45b1a_25.action = .yes ∧ qualification check_b4d576b45b1a_25 e = .yes :=
  review_iff check_b4d576b45b1a_25 e
example : tests check_b4d576b45b1a_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第七条（节选）　司法鉴定机构、司法鉴定人依法独立开展司法鉴定活动受法律保护，任何组织和个人不得干涉。
适用语境与禁止行为
-/
def check_7268988f6dfc_7 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人依法独立开展司法鉴定活动受法律保护", "任何组织和个人", "", "干涉", .ban⟩
theorem rule_7268988f6dfc_7 (e : Evidence) :
    review check_7268988f6dfc_7 e = outcome check_7268988f6dfc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7268988f6dfc_7.context = .yes ∧ e.party check_7268988f6dfc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7268988f6dfc_7.action = .yes ∧ qualification check_7268988f6dfc_7 e = .yes :=
  review_iff check_7268988f6dfc_7 e
example : tests check_7268988f6dfc_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第四十二条（节选）　因生态保护、基础设施建设等公共利益的需要，确需征收、征用林地、林木的，应当依法办理审批手续，并给予公平、合理的补偿。
适用语境与履行义务
-/
def check_2776517efd7d_42 : Rule :=
  ⟨"因生态保护、基础设施建设等公共利益的需要，确需征收、征用林地、林木的", "因生态保护、基础设施建设等公共利益的需要，确需征收、征用林地、林木的", "", "依法办理审批手续，并给予公平、合理的补偿", .duty⟩
theorem rule_2776517efd7d_42 (e : Evidence) :
    review check_2776517efd7d_42 e = outcome check_2776517efd7d_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_2776517efd7d_42.context = .yes ∧ e.party check_2776517efd7d_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2776517efd7d_42.action = .yes ∧ qualification check_2776517efd7d_42 e = .yes :=
  review_iff check_2776517efd7d_42 e
example : tests check_2776517efd7d_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第六条（节选）　气象、地震、测绘等有关主管部门应当配合做好地质灾害防治有关工作。
适用语境与履行义务
-/
def check_8e7ec063d542_6 : Rule :=
  ⟨"气象、地震、测绘等有关主管部门", "气象、地震、测绘等有关主管部门", "", "配合做好地质灾害防治有关工作", .duty⟩
theorem rule_8e7ec063d542_6 (e : Evidence) :
    review check_8e7ec063d542_6 e = outcome check_8e7ec063d542_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e7ec063d542_6.context = .yes ∧ e.party check_8e7ec063d542_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e7ec063d542_6.action = .yes ∧ qualification check_8e7ec063d542_6 e = .yes :=
  review_iff check_8e7ec063d542_6 e
example : tests check_8e7ec063d542_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五条（节选）　市（州）、县（市、区）人民政府应当确定城乡环境综合治理主管部门，负责本行政区域内城乡环境综合治理和监督管理工作。
适用语境与履行义务
-/
def check_3b3cf57934b0_5 : Rule :=
  ⟨"市（州）、县（市、区）人民政府", "市（州）、县（市、区）人民政府", "", "确定城乡环境综合治理主管部门，负责本行政区域内城乡环境综合治理和监督管理工作", .duty⟩
theorem rule_3b3cf57934b0_5 (e : Evidence) :
    review check_3b3cf57934b0_5 e = outcome check_3b3cf57934b0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b3cf57934b0_5.context = .yes ∧ e.party check_3b3cf57934b0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b3cf57934b0_5.action = .yes ∧ qualification check_3b3cf57934b0_5 e = .yes :=
  review_iff check_3b3cf57934b0_5 e
example : tests check_3b3cf57934b0_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十三条（节选）　基层法律服务所的人员、财务、职能应当与司法行政部门及其派出机构分离。
适用语境与履行义务
-/
def check_fa60f12b1b44_13 : Rule :=
  ⟨"基层法律服务所的人员、财务、职能", "基层法律服务所的人员、财务、职能", "", "与司法行政部门及其派出机构分离", .duty⟩
theorem rule_fa60f12b1b44_13 (e : Evidence) :
    review check_fa60f12b1b44_13 e = outcome check_fa60f12b1b44_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa60f12b1b44_13.context = .yes ∧ e.party check_fa60f12b1b44_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa60f12b1b44_13.action = .yes ∧ qualification check_fa60f12b1b44_13 e = .yes :=
  review_iff check_fa60f12b1b44_13 e
example : tests check_fa60f12b1b44_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十三条（节选）　地方人民政府生态环境主管部门可以在机动车集中停放地、维修地、重型汽车使用地等场所对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测，交通运输等部门予以配合。
适用语境与选择办理
-/
def check_f8489137bad8_43 : Rule :=
  ⟨"地方人民政府生态环境主管部门", "地方人民政府生态环境主管部门", "", "在机动车集中停放地、维修地、重型汽车使用地等场所对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测，交通运输等部门予以配合", .choice⟩
theorem rule_f8489137bad8_43 (e : Evidence) :
    review check_f8489137bad8_43 e = outcome check_f8489137bad8_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8489137bad8_43.context = .yes ∧ e.party check_f8489137bad8_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8489137bad8_43.action = .yes ∧ qualification check_f8489137bad8_43 e = .yes :=
  review_iff check_f8489137bad8_43 e
example : tests check_f8489137bad8_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十八条（节选）　非道路移动机械进、出作业现场，其所有人或者使用人应当核实统一编码，使用登记信息与实际信息一致的机械，并完成进出场电子化台账登记。
适用语境与履行义务
-/
def check_f8489137bad8_48 : Rule :=
  ⟨"非道路移动机械进、出作业现场", "其所有人或者使用人", "", "核实统一编码，使用登记信息与实际信息一致的机械，并完成进出场电子化台账登记", .duty⟩
theorem rule_f8489137bad8_48 (e : Evidence) :
    review check_f8489137bad8_48 e = outcome check_f8489137bad8_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8489137bad8_48.context = .yes ∧ e.party check_f8489137bad8_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8489137bad8_48.action = .yes ∧ qualification check_f8489137bad8_48 e = .yes :=
  review_iff check_f8489137bad8_48 e
example : tests check_f8489137bad8_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第六十八条（节选）　企业事业单位和其他生产经营者、公民应当配合政府及其有关部门采取的重污染天气应对响应措施。
适用语境与履行义务
-/
def check_f8489137bad8_68 : Rule :=
  ⟨"企业事业单位和其他生产经营者、公民", "企业事业单位和其他生产经营者、公民", "", "配合政府及其有关部门采取的重污染天气应对响应措施", .duty⟩
theorem rule_f8489137bad8_68 (e : Evidence) :
    review check_f8489137bad8_68 e = outcome check_f8489137bad8_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8489137bad8_68.context = .yes ∧ e.party check_f8489137bad8_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8489137bad8_68.action = .yes ∧ qualification check_f8489137bad8_68 e = .yes :=
  review_iff check_f8489137bad8_68 e
example : tests check_f8489137bad8_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第三十四条（节选）　任何单位和个人对建设工程勘察、设计中的违法行为都有权投诉、举报。
适用语境与行使权利
-/
def check_0173abf23bc5_34 : Rule :=
  ⟨"任何单位和个人对建设工程勘察、设计中的违法行为都", "任何单位和个人对建设工程勘察、设计中的违法行为都", "", "投诉、举报", .right⟩
theorem rule_0173abf23bc5_34 (e : Evidence) :
    review check_0173abf23bc5_34 e = outcome check_0173abf23bc5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0173abf23bc5_34.context = .yes ∧ e.party check_0173abf23bc5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0173abf23bc5_34.action = .yes ∧ qualification check_0173abf23bc5_34 e = .yes :=
  review_iff check_0173abf23bc5_34 e
example : tests check_0173abf23bc5_34 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第六条（节选）　省人民政府推进科技创新中心建设应当发挥成都、绵阳创新主引擎的辐射带动作用，支持省域经济副中心建设特色创新高地，推动国家和省级新区、开发区提升创新能级，构建核心带动、多点支撑的区域创新格局。
适用语境与履行义务
-/
def check_9d06f69eb09e_6 : Rule :=
  ⟨"省人民政府推进科技创新中心建设", "省人民政府推进科技创新中心建设", "", "发挥成都、绵阳创新主引擎的辐射带动作用，支持省域经济副中心建设特色创新高地，推动国家和省级新区、开发区提升创新能级，构建核心带动、多点支撑的区域创新格局", .duty⟩
theorem rule_9d06f69eb09e_6 (e : Evidence) :
    review check_9d06f69eb09e_6 e = outcome check_9d06f69eb09e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d06f69eb09e_6.context = .yes ∧ e.party check_9d06f69eb09e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d06f69eb09e_6.action = .yes ∧ qualification check_9d06f69eb09e_6 e = .yes :=
  review_iff check_9d06f69eb09e_6 e
example : tests check_9d06f69eb09e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第八十一条（节选）　法律援助机构应当指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务。
适用语境与履行义务
-/
def check_fc14fff78fca_81 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务", .duty⟩
theorem rule_fc14fff78fca_81 (e : Evidence) :
    review check_fc14fff78fca_81 e = outcome check_fc14fff78fca_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_81.context = .yes ∧ e.party check_fc14fff78fca_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_81.action = .yes ∧ qualification check_fc14fff78fca_81 e = .yes :=
  review_iff check_fc14fff78fca_81 e
example : tests check_fc14fff78fca_81 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第九十三条（节选）　临时监护期间，经民政部门对家庭监护能力评估，监护人重新具备履行监护职责条件的，经监护人申请，征求未成年人意愿，民政部门或者居民委员会、村民委员会可以将未成年人送回监护人抚养。
适用语境与选择办理
-/
def check_fc14fff78fca_93 : Rule :=
  ⟨"临时监护期间，经民政部门对家庭监护能力评估，监护人重新具备履行监护职责条件的，经监护人申请，征求未成年人意愿", "民政部门或者居民委员会、村民委员会", "", "将未成年人送回监护人抚养", .choice⟩
theorem rule_fc14fff78fca_93 (e : Evidence) :
    review check_fc14fff78fca_93 e = outcome check_fc14fff78fca_93.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_93.context = .yes ∧ e.party check_fc14fff78fca_93.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_93.action = .yes ∧ qualification check_fc14fff78fca_93 e = .yes :=
  review_iff check_fc14fff78fca_93 e
example : tests check_fc14fff78fca_93 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第三十一条（节选）　各级机关应当坚持绿色低碳运行，逐步提高非化石能源资源消费比重，推进既有建筑绿色改造，推动实施能耗定额管理，倡导公务绿色出行和机关绿色办公，推广应用新能源汽车，建设新能源汽车配套设施，使用可降解可循环产品，助力碳达峰、碳中和。
适用语境与履行义务
-/
def check_95d83ec817d1_31 : Rule :=
  ⟨"各级机关", "各级机关", "", "坚持绿色低碳运行，逐步提高非化石能源资源消费比重，推进既有建筑绿色改造，推动实施能耗定额管理，倡导公务绿色出行和机关绿色办公，推广应用新能源汽车，建设新能源汽车配套设施，使用可降解可循环产品，助力碳达峰、碳中和", .duty⟩
theorem rule_95d83ec817d1_31 (e : Evidence) :
    review check_95d83ec817d1_31 e = outcome check_95d83ec817d1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_95d83ec817d1_31.context = .yes ∧ e.party check_95d83ec817d1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95d83ec817d1_31.action = .yes ∧ qualification check_95d83ec817d1_31 e = .yes :=
  review_iff check_95d83ec817d1_31 e
example : tests check_95d83ec817d1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第二条（节选）　凡在四川省行政区域内从事管理、科研、工农业生产、工程建设和服务活动的单位和个人，采用国际标准、国外先进标准，实施国家标准、行业标准，制定和实施地方标准、企业标准以及实施标准化监督管理，应当遵守本条例。
适用语境与履行义务
-/
def check_69bcf05b0150_2 : Rule :=
  ⟨"凡在四川省行政区域内从事管理、科研、工农业生产、工程建设和服务活动的单位和个人，采用国际标准、国外先进标准，实施国家标准、行业标准，制定和实施地方标准、企业标准以及实施标准化监督管理", "凡在四川省行政区域内从事管理、科研、工农业生产、工程建设和服务活动的单位和个人，采用国际标准、国外先进标准，实施国家标准、行业标准，制定和实施地方标准、企业标准以及实施标准化监督管理", "", "遵守本条例", .duty⟩
theorem rule_69bcf05b0150_2 (e : Evidence) :
    review check_69bcf05b0150_2 e = outcome check_69bcf05b0150_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_69bcf05b0150_2.context = .yes ∧ e.party check_69bcf05b0150_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69bcf05b0150_2.action = .yes ∧ qualification check_69bcf05b0150_2 e = .yes :=
  review_iff check_69bcf05b0150_2 e
example : tests check_69bcf05b0150_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第四十三条（节选）　水利工程管理范围内的水域、已经征用或者相关部门确权的土地依法归水利工程管理单位使用，任何单位和个人不得侵占。
适用语境与禁止行为
-/
def check_1ef748246169_43 : Rule :=
  ⟨"水利工程管理范围内的水域、已经征用或者相关部门确权的土地依法归水利工程管理单位使用", "任何单位和个人", "", "侵占", .ban⟩
theorem rule_1ef748246169_43 (e : Evidence) :
    review check_1ef748246169_43 e = outcome check_1ef748246169_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ef748246169_43.context = .yes ∧ e.party check_1ef748246169_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ef748246169_43.action = .yes ∧ qualification check_1ef748246169_43 e = .yes :=
  review_iff check_1ef748246169_43 e
example : tests check_1ef748246169_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第二十二条（节选）　编制重要规划、进行重点项目建设、防灾减灾、水资源管理等使用的水文监测资料应当完整、可靠、一致。
适用语境与履行义务
-/
def check_4a58e0a5b1a2_22 : Rule :=
  ⟨"编制重要规划、进行重点项目建设、防灾减灾、水资源管理等使用的水文监测资料", "编制重要规划、进行重点项目建设、防灾减灾、水资源管理等使用的水文监测资料", "", "完整、可靠、一致", .duty⟩
theorem rule_4a58e0a5b1a2_22 (e : Evidence) :
    review check_4a58e0a5b1a2_22 e = outcome check_4a58e0a5b1a2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a58e0a5b1a2_22.context = .yes ∧ e.party check_4a58e0a5b1a2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a58e0a5b1a2_22.action = .yes ∧ qualification check_4a58e0a5b1a2_22 e = .yes :=
  review_iff check_4a58e0a5b1a2_22 e
example : tests check_4a58e0a5b1a2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第二十七条（节选）　承担水文情报任务的水文测站、水利水电等水工程管理单位，应当按国家和省规定及时、准确地向县级以上地方人民政府水行政主管部门、防汛抗旱指挥机构、水文机构报送有关水文情报和水工程调度信息。
适用语境与履行义务
-/
def check_4a58e0a5b1a2_27 : Rule :=
  ⟨"承担水文情报任务的水文测站、水利水电等水工程管理单位", "承担水文情报任务的水文测站、水利水电等水工程管理单位", "", "按国家和省规定及时、准确地向县级以上地方人民政府水行政主管部门、防汛抗旱指挥机构、水文机构报送有关水文情报和水工程调度信息", .duty⟩
theorem rule_4a58e0a5b1a2_27 (e : Evidence) :
    review check_4a58e0a5b1a2_27 e = outcome check_4a58e0a5b1a2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a58e0a5b1a2_27.context = .yes ∧ e.party check_4a58e0a5b1a2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a58e0a5b1a2_27.action = .yes ∧ qualification check_4a58e0a5b1a2_27 e = .yes :=
  review_iff check_4a58e0a5b1a2_27 e
example : tests check_4a58e0a5b1a2_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第四十二条（节选）　在紧急状态下，各级人民政府有权指令辖区内的船舶承担防汛、救灾、抢险等任务。
适用语境与行使权利
-/
def check_5395ba9b949f_42 : Rule :=
  ⟨"在紧急状态下", "各级人民政府", "", "指令辖区内的船舶承担防汛、救灾、抢险等任务", .right⟩
theorem rule_5395ba9b949f_42 (e : Evidence) :
    review check_5395ba9b949f_42 e = outcome check_5395ba9b949f_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_5395ba9b949f_42.context = .yes ∧ e.party check_5395ba9b949f_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5395ba9b949f_42.action = .yes ∧ qualification check_5395ba9b949f_42 e = .yes :=
  review_iff check_5395ba9b949f_42 e
example : tests check_5395ba9b949f_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第十二条（节选）　重要湿地应当依法划入生态保护红线。
限定方式与履行义务
-/
def check_885e8e373a45_12 : Rule :=
  ⟨"重要湿地", "重要湿地", "依法", "划入生态保护红线", .duty⟩
theorem rule_885e8e373a45_12 (e : Evidence) :
    review check_885e8e373a45_12 e = outcome check_885e8e373a45_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_885e8e373a45_12.context = .yes ∧ e.party check_885e8e373a45_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_885e8e373a45_12.action = .yes ∧ qualification check_885e8e373a45_12 e = .yes :=
  review_iff check_885e8e373a45_12 e
example : tests check_885e8e373a45_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十一条（节选）　物业服务人可以就超出物业服务合同约定的服务与相关业主另行约定。
适用语境与选择办理
-/
def check_c3961b007c34_61 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "就超出物业服务合同约定的服务与相关业主另行约定", .choice⟩
theorem rule_c3961b007c34_61 (e : Evidence) :
    review check_c3961b007c34_61 e = outcome check_c3961b007c34_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3961b007c34_61.context = .yes ∧ e.party check_c3961b007c34_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3961b007c34_61.action = .yes ∧ qualification check_c3961b007c34_61 e = .yes :=
  review_iff check_c3961b007c34_61 e
example : tests check_c3961b007c34_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第八条（节选）　市（州）、县（市、区）人民政府应当保证粮食生产类现代农业园区的发展规模，稳定粮食播种面积，提高粮食综合生产能力，保障粮食安全。
适用语境与履行义务
-/
def check_2bb447e90871_8 : Rule :=
  ⟨"市（州）、县（市、区）人民政府", "市（州）、县（市、区）人民政府", "", "保证粮食生产类现代农业园区的发展规模，稳定粮食播种面积，提高粮食综合生产能力，保障粮食安全", .duty⟩
theorem rule_2bb447e90871_8 (e : Evidence) :
    review check_2bb447e90871_8 e = outcome check_2bb447e90871_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bb447e90871_8.context = .yes ∧ e.party check_2bb447e90871_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bb447e90871_8.action = .yes ∧ qualification check_2bb447e90871_8 e = .yes :=
  review_iff check_2bb447e90871_8 e
example : tests check_2bb447e90871_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第九条（节选）　加碘食盐和未加碘食盐在储存场地应当分开存放，做到防晒、防潮、安全、卫生。
适用语境与履行义务
-/
def check_1e9cd5f54d14_9 : Rule :=
  ⟨"加碘食盐和未加碘食盐在储存场地", "加碘食盐和未加碘食盐在储存场地", "", "分开存放，做到防晒、防潮、安全、卫生", .duty⟩
theorem rule_1e9cd5f54d14_9 (e : Evidence) :
    review check_1e9cd5f54d14_9 e = outcome check_1e9cd5f54d14_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e9cd5f54d14_9.context = .yes ∧ e.party check_1e9cd5f54d14_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e9cd5f54d14_9.action = .yes ∧ qualification check_1e9cd5f54d14_9 e = .yes :=
  review_iff check_1e9cd5f54d14_9 e
example : tests check_1e9cd5f54d14_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第十二条（节选）　探矿权人有权优先取得勘查作业区内新发现矿种的探矿权和矿产资源的采矿权。
适用语境与行使权利
-/
def check_0f49f4e0d995_12 : Rule :=
  ⟨"探矿权人", "探矿权人", "", "优先取得勘查作业区内新发现矿种的探矿权和矿产资源的采矿权", .right⟩
theorem rule_0f49f4e0d995_12 (e : Evidence) :
    review check_0f49f4e0d995_12 e = outcome check_0f49f4e0d995_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f49f4e0d995_12.context = .yes ∧ e.party check_0f49f4e0d995_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f49f4e0d995_12.action = .yes ∧ qualification check_0f49f4e0d995_12 e = .yes :=
  review_iff check_0f49f4e0d995_12 e
example : tests check_0f49f4e0d995_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第三条（节选）　科学技术进步工作应当服务国家高水平科技自立自强，服务经济社会高质量发展，积极融入“一带一路”建设、西部大开发、成渝地区双城经济圈建设、国家战略腹地建设等国家重大发展战略，统筹推进教育科技人才体制机制一体改革，充分发挥市场配置创新资源的决定性作用，更好发挥政府作用，加快建设科技强省。
适用语境与履行义务
-/
def check_f741a7a60715_3 : Rule :=
  ⟨"科学技术进步工作", "科学技术进步工作", "", "服务国家高水平科技自立自强，服务经济社会高质量发展，积极融入“一带一路”建设、西部大开发、成渝地区双城经济圈建设、国家战略腹地建设等国家重大发展战略，统筹推进教育科技人才体制机制一体改革，充分发挥市场配置创新资源的决定性作用，更好发挥政府作用，加快建设科技强省", .duty⟩
theorem rule_f741a7a60715_3 (e : Evidence) :
    review check_f741a7a60715_3 e = outcome check_f741a7a60715_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f741a7a60715_3.context = .yes ∧ e.party check_f741a7a60715_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f741a7a60715_3.action = .yes ∧ qualification check_f741a7a60715_3 e = .yes :=
  review_iff check_f741a7a60715_3 e
example : tests check_f741a7a60715_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第十九条（节选）　经批准的统计调查项目，在统计调查表右上角必须标明制表机关名称、表号、批准机关名称、批准号、有效期限等标志。
适用语境与履行义务
-/
def check_931a7814ace7_19 : Rule :=
  ⟨"经批准的统计调查项目", "在统计调查表右上角", "", "标明制表机关名称、表号、批准机关名称、批准号、有效期限等标志", .duty⟩
theorem rule_931a7814ace7_19 (e : Evidence) :
    review check_931a7814ace7_19 e = outcome check_931a7814ace7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_931a7814ace7_19.context = .yes ∧ e.party check_931a7814ace7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_931a7814ace7_19.action = .yes ∧ qualification check_931a7814ace7_19 e = .yes :=
  review_iff check_931a7814ace7_19 e
example : tests check_931a7814ace7_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十条（节选）　违反统计法律、法规和统计制度进行的统计调查，有关单位和个人有权拒绝提供统计资料。
适用语境与行使权利
-/
def check_931a7814ace7_20 : Rule :=
  ⟨"违反统计法律、法规和统计制度进行的统计调查", "有关单位和个人", "", "拒绝提供统计资料", .right⟩
theorem rule_931a7814ace7_20 (e : Evidence) :
    review check_931a7814ace7_20 e = outcome check_931a7814ace7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_931a7814ace7_20.context = .yes ∧ e.party check_931a7814ace7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_931a7814ace7_20.action = .yes ∧ qualification check_931a7814ace7_20 e = .yes :=
  review_iff check_931a7814ace7_20 e
example : tests check_931a7814ace7_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十二条（节选）　监护人应当按照最有利于被监护老年人的原则履行监护职责。
适用语境与履行义务
-/
def check_8a406e4094cf_22 : Rule :=
  ⟨"监护人", "监护人", "", "按照最有利于被监护老年人的原则履行监护职责", .duty⟩
theorem rule_8a406e4094cf_22 (e : Evidence) :
    review check_8a406e4094cf_22 e = outcome check_8a406e4094cf_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a406e4094cf_22.context = .yes ∧ e.party check_8a406e4094cf_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a406e4094cf_22.action = .yes ∧ qualification check_8a406e4094cf_22 e = .yes :=
  review_iff check_8a406e4094cf_22 e
example : tests check_8a406e4094cf_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十八条（节选）　老鹰水库饮用水水源保护区内的国土空间开发利用活动应当符合国土空间用途管制要求，并依法取得规划许可。
适用语境与履行义务
-/
def check_e9444439b58a_18 : Rule :=
  ⟨"老鹰水库饮用水水源保护区内的国土空间开发利用活动", "老鹰水库饮用水水源保护区内的国土空间开发利用活动", "", "符合国土空间用途管制要求，并依法取得规划许可", .duty⟩
theorem rule_e9444439b58a_18 (e : Evidence) :
    review check_e9444439b58a_18 e = outcome check_e9444439b58a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9444439b58a_18.context = .yes ∧ e.party check_e9444439b58a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9444439b58a_18.action = .yes ∧ qualification check_e9444439b58a_18 e = .yes :=
  review_iff check_e9444439b58a_18 e
example : tests check_e9444439b58a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第十二条（节选）　经家蚕品种审定委员会认定的蚕品种杂交组合型式不得更改。
适用语境与禁止行为
-/
def check_d25c6b33b03c_12 : Rule :=
  ⟨"经家蚕品种审定委员会认定的蚕品种杂交组合型式", "经家蚕品种审定委员会认定的蚕品种杂交组合型式", "", "更改", .ban⟩
theorem rule_d25c6b33b03c_12 (e : Evidence) :
    review check_d25c6b33b03c_12 e = outcome check_d25c6b33b03c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25c6b33b03c_12.context = .yes ∧ e.party check_d25c6b33b03c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25c6b33b03c_12.action = .yes ∧ qualification check_d25c6b33b03c_12 e = .yes :=
  review_iff check_d25c6b33b03c_12 e
example : tests check_d25c6b33b03c_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第十四条（节选）　经审定合格的家蚕新品种，可以实行有偿转让。
适用语境与选择办理
-/
def check_d25c6b33b03c_14 : Rule :=
  ⟨"经审定合格的家蚕新品种", "经审定合格的家蚕新品种", "", "实行有偿转让", .choice⟩
theorem rule_d25c6b33b03c_14 (e : Evidence) :
    review check_d25c6b33b03c_14 e = outcome check_d25c6b33b03c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d25c6b33b03c_14.context = .yes ∧ e.party check_d25c6b33b03c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d25c6b33b03c_14.action = .yes ∧ qualification check_d25c6b33b03c_14 e = .yes :=
  review_iff check_d25c6b33b03c_14 e
example : tests check_d25c6b33b03c_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二条（节选）　凡在四川省行政区域内建立计量标准器具，进行计量检定、校准、测试、制造、修理(含改装，下同)、安装、经营计量器具和使用计量单位，对商品服务进行计量结算，以及从事其他计量活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_1cb93e0d50bb_2 : Rule :=
  ⟨"凡在四川省行政区域内建立计量标准器具，进行计量检定、校准、测试、制造、修理(含改装，下同)、安装、经营计量器具和使用计量单位，对商品服务进行计量结算，以及从事其他计量活动的单位和个人", "凡在四川省行政区域内建立计量标准器具，进行计量检定、校准、测试、制造、修理(含改装，下同)、安装、经营计量器具和使用计量单位，对商品服务进行计量结算，以及从事其他计量活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_1cb93e0d50bb_2 (e : Evidence) :
    review check_1cb93e0d50bb_2 e = outcome check_1cb93e0d50bb_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cb93e0d50bb_2.context = .yes ∧ e.party check_1cb93e0d50bb_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cb93e0d50bb_2.action = .yes ∧ qualification check_1cb93e0d50bb_2 e = .yes :=
  review_iff check_1cb93e0d50bb_2 e
example : tests check_1cb93e0d50bb_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第二十七条（节选）　对财政、财务、会计违法行为和财会监督活动中的违法行为，任何单位和个人有权向有关部门和机关投诉举报。
适用语境与行使权利
-/
def check_5fe52c96f18d_27 : Rule :=
  ⟨"对财政、财务、会计违法行为和财会监督活动中的违法行为", "任何单位和个人", "", "向有关部门和机关投诉举报", .right⟩
theorem rule_5fe52c96f18d_27 (e : Evidence) :
    review check_5fe52c96f18d_27 e = outcome check_5fe52c96f18d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fe52c96f18d_27.context = .yes ∧ e.party check_5fe52c96f18d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fe52c96f18d_27.action = .yes ∧ qualification check_5fe52c96f18d_27 e = .yes :=
  review_iff check_5fe52c96f18d_27 e
example : tests check_5fe52c96f18d_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第四十一条（节选）　已经进行了生态环境影响评价的规划所包含的具体可能产生辐射污染的建设项目，其生态环境影响评价的内容应当根据规划的生态环境影响评价审查意见予以简化。
适用语境与履行义务
-/
def check_a693e8884dc3_41 : Rule :=
  ⟨"已经进行了生态环境影响评价的规划所包含的具体可能产生辐射污染的建设项目", "其生态环境影响评价的内容", "", "根据规划的生态环境影响评价审查意见予以简化", .duty⟩
theorem rule_a693e8884dc3_41 (e : Evidence) :
    review check_a693e8884dc3_41 e = outcome check_a693e8884dc3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a693e8884dc3_41.context = .yes ∧ e.party check_a693e8884dc3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a693e8884dc3_41.action = .yes ∧ qualification check_a693e8884dc3_41 e = .yes :=
  review_iff check_a693e8884dc3_41 e
example : tests check_a693e8884dc3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第十四条（节选）　签订集体合同的双方可以聘请有关专业人员作为平等协商的顾问。
适用语境与选择办理
-/
def check_88b13df21348_14 : Rule :=
  ⟨"签订集体合同的双方", "签订集体合同的双方", "", "聘请有关专业人员作为平等协商的顾问", .choice⟩
theorem rule_88b13df21348_14 (e : Evidence) :
    review check_88b13df21348_14 e = outcome check_88b13df21348_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_88b13df21348_14.context = .yes ∧ e.party check_88b13df21348_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88b13df21348_14.action = .yes ∧ qualification check_88b13df21348_14 e = .yes :=
  review_iff check_88b13df21348_14 e
example : tests check_88b13df21348_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第三十六条（节选）　餐饮服务提供者应当严格执行餐饮服务食品安全标准，保证食品原料、制作加工过程、经营场所、设备、设施、工具、餐具、饮具、容器、包装材料等符合规定。
适用语境与履行义务
-/
def check_d040942681ff_36 : Rule :=
  ⟨"餐饮服务提供者", "餐饮服务提供者", "", "严格执行餐饮服务食品安全标准，保证食品原料、制作加工过程、经营场所、设备、设施、工具、餐具、饮具、容器、包装材料等符合规定", .duty⟩
theorem rule_d040942681ff_36 (e : Evidence) :
    review check_d040942681ff_36 e = outcome check_d040942681ff_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d040942681ff_36.context = .yes ∧ e.party check_d040942681ff_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d040942681ff_36.action = .yes ∧ qualification check_d040942681ff_36 e = .yes :=
  review_iff check_d040942681ff_36 e
example : tests check_d040942681ff_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第二十四条（节选）　高速公路经营者应当健全制度，加强管理，提高公共服务和运营管理水平，保障服务设施完好，公开服务项目、收费标准、监督电话等事项，接受社会监督，为高速公路使用者提供优质、安全、便捷、文明的服务。
适用语境与履行义务
-/
def check_e5669cdbddaf_24 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "", "健全制度，加强管理，提高公共服务和运营管理水平，保障服务设施完好，公开服务项目、收费标准、监督电话等事项，接受社会监督，为高速公路使用者提供优质、安全、便捷、文明的服务", .duty⟩
theorem rule_e5669cdbddaf_24 (e : Evidence) :
    review check_e5669cdbddaf_24 e = outcome check_e5669cdbddaf_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5669cdbddaf_24.context = .yes ∧ e.party check_e5669cdbddaf_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5669cdbddaf_24.action = .yes ∧ qualification check_e5669cdbddaf_24 e = .yes :=
  review_iff check_e5669cdbddaf_24 e
example : tests check_e5669cdbddaf_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十六条（节选）　三江新区应当坚持高端产业引领带动，深度融入全球产业链创新链价值链，加快发展战略性新兴产业，培育未来产业，构建现代产业体系，建设创新型现代产业集聚区。
适用语境与履行义务
-/
def check_0f9fd624a703_26 : Rule :=
  ⟨"三江新区", "三江新区", "", "坚持高端产业引领带动，深度融入全球产业链创新链价值链，加快发展战略性新兴产业，培育未来产业，构建现代产业体系，建设创新型现代产业集聚区", .duty⟩
theorem rule_0f9fd624a703_26 (e : Evidence) :
    review check_0f9fd624a703_26 e = outcome check_0f9fd624a703_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9fd624a703_26.context = .yes ∧ e.party check_0f9fd624a703_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9fd624a703_26.action = .yes ∧ qualification check_0f9fd624a703_26 e = .yes :=
  review_iff check_0f9fd624a703_26 e
example : tests check_0f9fd624a703_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十五条（节选）　东部新区应当构建科技创新生态，推动技术、人才、资本等创新要素加速导入，依法设立科技成果转化基金，资助中小企业开展技术创新，布局建设概念验证中心和中试平台，打造科技成果应用场景，强化服务保障，推动科技成果在东部新区转化与应用。
适用语境与履行义务
-/
def check_422eb1c415b2_25 : Rule :=
  ⟨"东部新区", "东部新区", "", "构建科技创新生态，推动技术、人才、资本等创新要素加速导入，依法设立科技成果转化基金，资助中小企业开展技术创新，布局建设概念验证中心和中试平台，打造科技成果应用场景，强化服务保障，推动科技成果在东部新区转化与应用", .duty⟩
theorem rule_422eb1c415b2_25 (e : Evidence) :
    review check_422eb1c415b2_25 e = outcome check_422eb1c415b2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_422eb1c415b2_25.context = .yes ∧ e.party check_422eb1c415b2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_422eb1c415b2_25.action = .yes ∧ qualification check_422eb1c415b2_25 e = .yes :=
  review_iff check_422eb1c415b2_25 e
example : tests check_422eb1c415b2_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十九条（节选）　东部新区应当构建高质量现代化产业体系，遵循新型工业化道路，重点发展资源消耗少、环境影响小、科技含量高、产出效益好、发展可持续的产业，改造提升传统优势产业、培育壮大战略性新兴产业、超前布局建设未来产业，逐步形成先进制造业与现代服务业双轮驱动发展格局。
适用语境与履行义务
-/
def check_422eb1c415b2_29 : Rule :=
  ⟨"东部新区", "东部新区", "", "构建高质量现代化产业体系，遵循新型工业化道路，重点发展资源消耗少、环境影响小、科技含量高、产出效益好、发展可持续的产业，改造提升传统优势产业、培育壮大战略性新兴产业、超前布局建设未来产业，逐步形成先进制造业与现代服务业双轮驱动发展格局", .duty⟩
theorem rule_422eb1c415b2_29 (e : Evidence) :
    review check_422eb1c415b2_29 e = outcome check_422eb1c415b2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_422eb1c415b2_29.context = .yes ∧ e.party check_422eb1c415b2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_422eb1c415b2_29.action = .yes ∧ qualification check_422eb1c415b2_29 e = .yes :=
  review_iff check_422eb1c415b2_29 e
example : tests check_422eb1c415b2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
