import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十九条（节选）　本条例所称被征收房屋的类似房地产，是指与被征收房屋的区位、用途、权利性质、档次、新旧程度、规模、建筑结构等相同或者相似的房地产。
术语与末尾属类同一对象核对
-/
def check_8504fb5c92d5_69 : Rule :=
  ⟨"被征收房屋的类似房地产", "与被征收房屋的区位、用途、权利性质、档次、新旧程度、规模、建筑结构等相同或者相似", "房地产", none⟩
theorem rule_8504fb5c92d5_69 (e : Evidence) :
    positive (review check_8504fb5c92d5_69 e) ↔ confirmed check_8504fb5c92d5_69 e :=
  positive_iff check_8504fb5c92d5_69 e
example : tests check_8504fb5c92d5_69 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二条（节选）　本条例所称的出租汽车，是指按照乘客和用户意愿提供客运服务或者车辆租赁服务的客车。
术语与末尾属类同一对象核对
-/
def check_0c7313950453_2 : Rule :=
  ⟨"出租汽车", "按照乘客和用户意愿提供客运服务或者车辆租赁服务", "客车", none⟩
theorem rule_0c7313950453_2 (e : Evidence) :
    positive (review check_0c7313950453_2 e) ↔ confirmed check_0c7313950453_2 e :=
  positive_iff check_0c7313950453_2 e
example : tests check_0c7313950453_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第七条（节选）　土地使用权出让，是指市、县级人民政府将国有土地使用权在一定年限内让与土地使用者，并由土地使用者向政府支付土地使用权出让金的行为。
术语与末尾属类同一对象核对
-/
def check_a7efacf4f037_7 : Rule :=
  ⟨"土地使用权出让", "市、县级人民政府将国有土地使用权在一定年限内让与土地使用者，并由土地使用者向政府支付土地使用权出让金", "行为", none⟩
theorem rule_a7efacf4f037_7 (e : Evidence) :
    positive (review check_a7efacf4f037_7 e) ↔ confirmed check_a7efacf4f037_7 e :=
  positive_iff check_a7efacf4f037_7 e
example : tests check_a7efacf4f037_7 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第二十三条（节选）　国有土地租赁，是指国家将国有土地出租给土地使用者使用，由土地使用者与县级以上自然资源主管部门签订一定年期的土地租赁合同，并支付租金的行为。
术语与末尾属类同一对象核对
-/
def check_a7efacf4f037_23 : Rule :=
  ⟨"国有土地租赁", "国家将国有土地出租给土地使用者使用，由土地使用者与县级以上自然资源主管部门签订一定年期的土地租赁合同，并支付租金", "行为", none⟩
theorem rule_a7efacf4f037_23 (e : Evidence) :
    positive (review check_a7efacf4f037_23 e) ↔ confirmed check_a7efacf4f037_23 e :=
  positive_iff check_a7efacf4f037_23 e
example : tests check_a7efacf4f037_23 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第三十二条（节选）　土地使用权转让，是指土地使用者将土地使用权再转移的行为，包括出售、交换和赠与。
释义及其明列示例核对
-/
def check_a7efacf4f037_32 : Rule :=
  ⟨"土地使用权转让", "土地使用者将土地使用权再转移", "行为", some "出售、交换和赠与"⟩
theorem rule_a7efacf4f037_32 (e : Evidence) :
    positive (review check_a7efacf4f037_32 e) ↔ confirmed check_a7efacf4f037_32 e :=
  positive_iff check_a7efacf4f037_32 e
example : tests check_a7efacf4f037_32 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第三十七条（节选）　土地使用权出租，是指土地使用者通过出让或者租赁方式取得土地使用权后，出租人将土地使用权随同地上建筑物、其它附着物出租给承租人使用，由承租人向出租人支付租金的行为。
术语与末尾属类同一对象核对
-/
def check_a7efacf4f037_37 : Rule :=
  ⟨"土地使用权出租", "土地使用者通过出让或者租赁方式取得土地使用权后，出租人将土地使用权随同地上建筑物、其它附着物出租给承租人使用，由承租人向出租人支付租金", "行为", none⟩
theorem rule_a7efacf4f037_37 (e : Evidence) :
    positive (review check_a7efacf4f037_37 e) ↔ confirmed check_a7efacf4f037_37 e :=
  positive_iff check_a7efacf4f037_37 e
example : tests check_a7efacf4f037_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第四十六条（节选）　划拨土地使用权，是指土地使用者通过各种方式，依法无偿取得的国有土地使用权。
术语与末尾属类同一对象核对
-/
def check_a7efacf4f037_46 : Rule :=
  ⟨"划拨土地使用权", "土地使用者通过各种方式，依法无偿取得", "国有土地使用权", none⟩
theorem rule_a7efacf4f037_46 (e : Evidence) :
    positive (review check_a7efacf4f037_46 e) ↔ confirmed check_a7efacf4f037_46 e :=
  positive_iff check_a7efacf4f037_46 e
example : tests check_a7efacf4f037_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第三条（节选）　本条例所称市级工业遗产，是指能够反映工业发展历程，具有较高历史、社会、科技、艺术价值，经市级主管部门认定的工业遗存。
术语与末尾属类同一对象核对
-/
def check_a215fae0fbd1_3 : Rule :=
  ⟨"市级工业遗产", "能够反映工业发展历程，具有较高历史、社会、科技、艺术价值，经市级主管部门认定", "工业遗存", none⟩
theorem rule_a215fae0fbd1_3 (e : Evidence) :
    positive (review check_a215fae0fbd1_3 e) ↔ confirmed check_a215fae0fbd1_3 e :=
  positive_iff check_a215fae0fbd1_3 e
example : tests check_a215fae0fbd1_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二条（节选）　本条例所称旅游业，是指利用旅游资源和设施从事旅游经营活动或者为旅游者提供服务的综合性产业。
术语与末尾属类同一对象核对
-/
def check_ef06595ad1cd_2 : Rule :=
  ⟨"旅游业", "利用旅游资源和设施从事旅游经营活动或者为旅游者提供服务", "综合性产业", none⟩
theorem rule_ef06595ad1cd_2 (e : Evidence) :
    positive (review check_ef06595ad1cd_2 e) ↔ confirmed check_ef06595ad1cd_2 e :=
  positive_iff check_ef06595ad1cd_2 e
example : tests check_ef06595ad1cd_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二条（节选）　本条例所称档案，是指过去和现在国家机关、社会团体、企业事业单位和其他组织（以下称各单位）及个人从事各种活动直接形成的对国家和社会具有保存价值的文字、图表、声像、电子文件等不同形式的历史记录。
术语与末尾属类同一对象核对
-/
def check_b19f1ba95a1e_2 : Rule :=
  ⟨"档案", "过去和现在国家机关、社会团体、企业事业单位和其他组织（以下称各单位）及个人从事各种活动直接形成的对国家和社会具有保存价值的文字、图表、声像、电子文件等不同形式", "历史记录", none⟩
theorem rule_b19f1ba95a1e_2 (e : Evidence) :
    positive (review check_b19f1ba95a1e_2 e) ↔ confirmed check_b19f1ba95a1e_2 e :=
  positive_iff check_b19f1ba95a1e_2 e
example : tests check_b19f1ba95a1e_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第二条（节选）　本条例所称的清真食品，是指按照清真饮食习惯生产、经营的食品。
术语与末尾属类同一对象核对
-/
def check_fb00f18dead6_2 : Rule :=
  ⟨"清真食品", "按照清真饮食习惯生产、经营", "食品", none⟩
theorem rule_fb00f18dead6_2 (e : Evidence) :
    positive (review check_fb00f18dead6_2 e) ↔ confirmed check_fb00f18dead6_2 e :=
  positive_iff check_fb00f18dead6_2 e
example : tests check_fb00f18dead6_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
