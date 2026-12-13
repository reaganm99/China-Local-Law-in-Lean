import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第四十四条（节选）　本条例所称传统建筑，是指遵守传统形制、运用传统工艺、使用传统材料建造，具有一定历史、文化、科学、艺术、社会、经济等价值，能够反映特定时期建筑风貌和地方特色，未公布为不可移动文物或者历史建筑的建（构）筑物，包括民宅、祠堂、庙宇、牌坊、书院、名人故居等。
本法规术语与完整定义的双向比对
-/
def check_83b51928d353_44 : Rule :=
  ⟨"传统建筑", "遵守传统形制、运用传统工艺、使用传统材料建造，具有一定历史、文化、科学、艺术、社会、经济等价值，能够反映特定时期建筑风貌和地方特色，未公布为不可移动文物或者历史建筑的建（构）筑物，包括民宅、祠堂、庙宇、牌坊、书院、名人故居等"⟩
theorem rule_83b51928d353_44 (e : Review) :
    assess check_83b51928d353_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_83b51928d353_44.term = .yes ∧
      ((e.description check_83b51928d353_44.meaning = .yes ∧ e.usage check_83b51928d353_44.term = .no) ∨
       (e.description check_83b51928d353_44.meaning = .no ∧ e.usage check_83b51928d353_44.term = .yes)) :=
  conflict_iff check_83b51928d353_44 e
example : tests check_83b51928d353_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第三条（节选）　本条例所称义务植树，是指法定的、无报酬的在划定的场所为国家、集体植树、种花、种草或者进行其他绿化劳动。
本法规术语与完整定义的双向比对
-/
def check_79391f39f5c7_3 : Rule :=
  ⟨"义务植树", "法定的、无报酬的在划定的场所为国家、集体植树、种花、种草或者进行其他绿化劳动"⟩
theorem rule_79391f39f5c7_3 (e : Review) :
    assess check_79391f39f5c7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_79391f39f5c7_3.term = .yes ∧
      ((e.description check_79391f39f5c7_3.meaning = .yes ∧ e.usage check_79391f39f5c7_3.term = .no) ∨
       (e.description check_79391f39f5c7_3.meaning = .no ∧ e.usage check_79391f39f5c7_3.term = .yes)) :=
  conflict_iff check_79391f39f5c7_3 e
example : tests check_79391f39f5c7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第二条（节选）　本条例所称华侨捐赠是指华侨、华侨社团、华侨投资企业（以下统称捐赠人）自愿无偿向本省行政区域内依法成立的公益性社会团体和公益性非营利的事业单位（以下统称受赠人）捐赠财产，用于公益事业的行为。
本法规术语与完整定义的双向比对
-/
def check_0cd88a91fe5b_2 : Rule :=
  ⟨"华侨捐赠", "华侨、华侨社团、华侨投资企业（以下统称捐赠人）自愿无偿向本省行政区域内依法成立的公益性社会团体和公益性非营利的事业单位（以下统称受赠人）捐赠财产，用于公益事业的行为"⟩
theorem rule_0cd88a91fe5b_2 (e : Review) :
    assess check_0cd88a91fe5b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0cd88a91fe5b_2.term = .yes ∧
      ((e.description check_0cd88a91fe5b_2.meaning = .yes ∧ e.usage check_0cd88a91fe5b_2.term = .no) ∨
       (e.description check_0cd88a91fe5b_2.meaning = .no ∧ e.usage check_0cd88a91fe5b_2.term = .yes)) :=
  conflict_iff check_0cd88a91fe5b_2 e
example : tests check_0cd88a91fe5b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第五十五条（节选）　本条例所称燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。
本法规术语与完整定义的双向比对
-/
def check_5a97323663a8_55 : Rule :=
  ⟨"燃气设施", "人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等"⟩
theorem rule_5a97323663a8_55 (e : Review) :
    assess check_5a97323663a8_55 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5a97323663a8_55.term = .yes ∧
      ((e.description check_5a97323663a8_55.meaning = .yes ∧ e.usage check_5a97323663a8_55.term = .no) ∨
       (e.description check_5a97323663a8_55.meaning = .no ∧ e.usage check_5a97323663a8_55.term = .yes)) :=
  conflict_iff check_5a97323663a8_55 e
example : tests check_5a97323663a8_55 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第五十条（节选）　本办法所称中水，是指污水经处理后达到一定的水质标准，可在一定范围内重复使用的非饮用水。
本法规术语与完整定义的双向比对
-/
def check_d947b7882b46_50 : Rule :=
  ⟨"中水", "污水经处理后达到一定的水质标准，可在一定范围内重复使用的非饮用水"⟩
theorem rule_d947b7882b46_50 (e : Review) :
    assess check_d947b7882b46_50 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d947b7882b46_50.term = .yes ∧
      ((e.description check_d947b7882b46_50.meaning = .yes ∧ e.usage check_d947b7882b46_50.term = .no) ∨
       (e.description check_d947b7882b46_50.meaning = .no ∧ e.usage check_d947b7882b46_50.term = .yes)) :=
  conflict_iff check_d947b7882b46_50 e
example : tests check_d947b7882b46_50 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第三条（节选）　本办法所称烟草专卖品是指卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械。
本法规术语与完整定义的双向比对
-/
def check_88171c16cdfe_3 : Rule :=
  ⟨"烟草专卖品", "卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械"⟩
theorem rule_88171c16cdfe_3 (e : Review) :
    assess check_88171c16cdfe_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_88171c16cdfe_3.term = .yes ∧
      ((e.description check_88171c16cdfe_3.meaning = .yes ∧ e.usage check_88171c16cdfe_3.term = .no) ∨
       (e.description check_88171c16cdfe_3.meaning = .no ∧ e.usage check_88171c16cdfe_3.term = .yes)) :=
  conflict_iff check_88171c16cdfe_3 e
example : tests check_88171c16cdfe_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第八十六条（节选）　本办法所称借道通行，是指行人在没有划设人行横道的道路上通过车行道，车辆在转弯、会车、超车、掉头、停车时驶入其他道路，包括机动车变更车道、驶入非机动车道或者人行道，非机动车驶入机动车道或者人行道。
本法规术语与完整定义的双向比对
-/
def check_aef7a980b8d3_86 : Rule :=
  ⟨"借道通行", "行人在没有划设人行横道的道路上通过车行道，车辆在转弯、会车、超车、掉头、停车时驶入其他道路，包括机动车变更车道、驶入非机动车道或者人行道，非机动车驶入机动车道或者人行道"⟩
theorem rule_aef7a980b8d3_86 (e : Review) :
    assess check_aef7a980b8d3_86 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aef7a980b8d3_86.term = .yes ∧
      ((e.description check_aef7a980b8d3_86.meaning = .yes ∧ e.usage check_aef7a980b8d3_86.term = .no) ∨
       (e.description check_aef7a980b8d3_86.meaning = .no ∧ e.usage check_aef7a980b8d3_86.term = .yes)) :=
  conflict_iff check_aef7a980b8d3_86 e
example : tests check_aef7a980b8d3_86 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第四十六条（节选）　本条例所称拆一还一，是指因工程建设影响需恢复重建的建筑及专项设施，遵循“原规模、原标准、恢复原功能”的原则复建、改建。
本法规术语与完整定义的双向比对
-/
def check_69948308459d_46 : Rule :=
  ⟨"拆一还一", "因工程建设影响需恢复重建的建筑及专项设施，遵循“原规模、原标准、恢复原功能”的原则复建、改建"⟩
theorem rule_69948308459d_46 (e : Review) :
    assess check_69948308459d_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_69948308459d_46.term = .yes ∧
      ((e.description check_69948308459d_46.meaning = .yes ∧ e.usage check_69948308459d_46.term = .no) ∨
       (e.description check_69948308459d_46.meaning = .no ∧ e.usage check_69948308459d_46.term = .yes)) :=
  conflict_iff check_69948308459d_46 e
example : tests check_69948308459d_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二条（节选）　本条例所称的技术交易是指技术开发、技术转让、技术咨询、技术服务及其他技术性经营活动。
本法规术语与完整定义的双向比对
-/
def check_ddacd40fa304_2 : Rule :=
  ⟨"技术交易", "技术开发、技术转让、技术咨询、技术服务及其他技术性经营活动"⟩
theorem rule_ddacd40fa304_2 (e : Review) :
    assess check_ddacd40fa304_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ddacd40fa304_2.term = .yes ∧
      ((e.description check_ddacd40fa304_2.meaning = .yes ∧ e.usage check_ddacd40fa304_2.term = .no) ∨
       (e.description check_ddacd40fa304_2.meaning = .no ∧ e.usage check_ddacd40fa304_2.term = .yes)) :=
  conflict_iff check_ddacd40fa304_2 e
example : tests check_ddacd40fa304_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第三十四条（节选）　本条例所称水工程，是指在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程，包括河道、堤防、水库、水闸、泵站、水电站、渡槽、沟渠、塘坝、机电井等各类工程和设施。
本法规术语与完整定义的双向比对
-/
def check_8c4a1da34f05_34 : Rule :=
  ⟨"水工程", "在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程，包括河道、堤防、水库、水闸、泵站、水电站、渡槽、沟渠、塘坝、机电井等各类工程和设施"⟩
theorem rule_8c4a1da34f05_34 (e : Review) :
    assess check_8c4a1da34f05_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8c4a1da34f05_34.term = .yes ∧
      ((e.description check_8c4a1da34f05_34.meaning = .yes ∧ e.usage check_8c4a1da34f05_34.term = .no) ∨
       (e.description check_8c4a1da34f05_34.meaning = .no ∧ e.usage check_8c4a1da34f05_34.term = .yes)) :=
  conflict_iff check_8c4a1da34f05_34 e
example : tests check_8c4a1da34f05_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第二条（节选）　本条例所称的义务教育阶段乱收费，是指违反本条例规定，对实施义务教育学校和接受义务教育学生的收费。
本法规术语与完整定义的双向比对
-/
def check_6a0d08999792_2 : Rule :=
  ⟨"义务教育阶段乱收费", "违反本条例规定，对实施义务教育学校和接受义务教育学生的收费"⟩
theorem rule_6a0d08999792_2 (e : Review) :
    assess check_6a0d08999792_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6a0d08999792_2.term = .yes ∧
      ((e.description check_6a0d08999792_2.meaning = .yes ∧ e.usage check_6a0d08999792_2.term = .no) ∨
       (e.description check_6a0d08999792_2.meaning = .no ∧ e.usage check_6a0d08999792_2.term = .yes)) :=
  conflict_iff check_6a0d08999792_2 e
example : tests check_6a0d08999792_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第七十一条（节选）　本条例所称客运经营，是指为社会提供服务、具有经营性质的道路旅客运输活动，包括班线客运经营、包车客运经营、旅游客运经营和出租汽车客运经营。
本法规术语与完整定义的双向比对
-/
def check_36842c2a0965_71 : Rule :=
  ⟨"客运经营", "为社会提供服务、具有经营性质的道路旅客运输活动，包括班线客运经营、包车客运经营、旅游客运经营和出租汽车客运经营"⟩
theorem rule_36842c2a0965_71 (e : Review) :
    assess check_36842c2a0965_71 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36842c2a0965_71.term = .yes ∧
      ((e.description check_36842c2a0965_71.meaning = .yes ∧ e.usage check_36842c2a0965_71.term = .no) ∨
       (e.description check_36842c2a0965_71.meaning = .no ∧ e.usage check_36842c2a0965_71.term = .yes)) :=
  conflict_iff check_36842c2a0965_71 e
example : tests check_36842c2a0965_71 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
