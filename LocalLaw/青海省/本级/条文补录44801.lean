import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第二十九条（节选）　销售动物以及动物产品实行检疫证明明示制度。经营者应当将销售的动物以及动物产品检疫证明明示，接受社会监督。
地方管理事项的主体与适用清单
-/
-- 只核对销售时经营者承担的证明公示和接受监督义务。第一项取「动物」这类主体或条件，第二项取「检疫证明明示」这类对应事项。
def listedPair_00325e101a4f_29 (scope item : String) : Bool :=
  (["动物", "动物产品"] : List String).contains scope && (["检疫证明明示", "接受社会监督"] : List String).contains item
theorem rule_00325e101a4f_29 (s i : String) :
    listedPair_00325e101a4f_29 s i = true ↔ s ∈ (["动物", "动物产品"] : List String) ∧ i ∈ (["检疫证明明示", "接受社会监督"] : List String) := by
  simp only [listedPair_00325e101a4f_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_00325e101a4f_29 "动物" "检疫证明明示" = true := by decide
example : listedPair_00325e101a4f_29 "动物产品" "接受社会监督" = true := by decide
example : listedPair_00325e101a4f_29 "动物" "未列事项" = false := by decide
example : listedPair_00325e101a4f_29 "未列对象" "接受社会监督" = false := by decide

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第二十三条（节选）　动物防疫监督机构、农（牧）场和畜产品生产加工单位应当配合疾病预防控制机构开展布鲁氏菌病的监测工作。
地方管理事项的主体与适用清单
-/
-- 只译应当配合布鲁氏菌病监测工作的责任单位及协作对象。第一项取「动物防疫监督机构」这类主体或条件，第二项取「疾病预防控制机构」这类对应事项。
def listedPair_1a5f89e11c3b_23 (scope item : String) : Bool :=
  (["动物防疫监督机构", "农（牧）场", "畜产品生产加工单位"] : List String).contains scope && (["疾病预防控制机构"] : List String).contains item
theorem rule_1a5f89e11c3b_23 (s i : String) :
    listedPair_1a5f89e11c3b_23 s i = true ↔ s ∈ (["动物防疫监督机构", "农（牧）场", "畜产品生产加工单位"] : List String) ∧ i ∈ (["疾病预防控制机构"] : List String) := by
  simp only [listedPair_1a5f89e11c3b_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1a5f89e11c3b_23 "动物防疫监督机构" "疾病预防控制机构" = true := by decide
example : listedPair_1a5f89e11c3b_23 "畜产品生产加工单位" "疾病预防控制机构" = true := by decide
example : listedPair_1a5f89e11c3b_23 "动物防疫监督机构" "未列事项" = false := by decide
example : listedPair_1a5f89e11c3b_23 "未列对象" "疾病预防控制机构" = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第二十五条（节选）　民兵、预备役人员的军事训练，由县（市、区）人民武装部、预备役部队组织实施。
地方管理事项的主体与适用清单
-/
-- 限县级人民武装部和预备役部队依本条组织实施军事训练所涉人员，职责分工另计。第一项取「民兵」这类主体或条件，第二项取「组织实施」这类对应事项。
def listedPair_36f94840e319_25 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["组织实施"] : List String).contains item
theorem rule_36f94840e319_25 (s i : String) :
    listedPair_36f94840e319_25 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["组织实施"] : List String) := by
  simp only [listedPair_36f94840e319_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_36f94840e319_25 "民兵" "组织实施" = true := by decide
example : listedPair_36f94840e319_25 "预备役人员" "组织实施" = true := by decide
example : listedPair_36f94840e319_25 "民兵" "未列事项" = false := by decide
example : listedPair_36f94840e319_25 "未列对象" "组织实施" = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第三十九条（节选）　基层人民武装部和民兵组织可以因地制宜地组织民兵、预备役人员开展以劳养武活动，其收入应用于民兵、预备役工作。
地方管理事项的主体与适用清单
-/
-- 限因地制宜组织民兵和预备役人员开展的活动，不推定义务。第一项取「基层人民武装部」这类主体或条件，第二项取「以劳养武活动」这类对应事项。
def listedPair_36f94840e319_39 (scope item : String) : Bool :=
  (["基层人民武装部", "民兵组织"] : List String).contains scope && (["以劳养武活动"] : List String).contains item
theorem rule_36f94840e319_39 (s i : String) :
    listedPair_36f94840e319_39 s i = true ↔ s ∈ (["基层人民武装部", "民兵组织"] : List String) ∧ i ∈ (["以劳养武活动"] : List String) := by
  simp only [listedPair_36f94840e319_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_36f94840e319_39 "基层人民武装部" "以劳养武活动" = true := by decide
example : listedPair_36f94840e319_39 "民兵组织" "以劳养武活动" = true := by decide
example : listedPair_36f94840e319_39 "基层人民武装部" "未列事项" = false := by decide
example : listedPair_36f94840e319_39 "未列对象" "以劳养武活动" = false := by decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四十二条（节选）　禁止在高速公路行车道、桥梁、匝道和隧道内停放、检修车辆，因车辆发生故障需要停车排除故障的，或者发生交通事故的，驾驶人应当迅速开启危险报警闪光灯，将车辆移入紧急停车带，设置警示标志；
地方管理事项的主体与适用清单
-/
-- 仅译高速公路上述部位的一般车辆禁令，先排除故障停车、事故等另有处置要求的情形。第一项取「高速公路行车道」这类主体或条件，第二项取「停放」这类对应事项。
def listedPair_32250ed8d37c_42 (scope item : String) : Bool :=
  (["高速公路行车道", "桥梁", "匝道", "隧道"] : List String).contains scope && (["停放", "检修"] : List String).contains item
theorem rule_32250ed8d37c_42 (s i : String) :
    listedPair_32250ed8d37c_42 s i = true ↔ s ∈ (["高速公路行车道", "桥梁", "匝道", "隧道"] : List String) ∧ i ∈ (["停放", "检修"] : List String) := by
  simp only [listedPair_32250ed8d37c_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_32250ed8d37c_42 "高速公路行车道" "停放" = true := by decide
example : listedPair_32250ed8d37c_42 "隧道" "检修" = true := by decide
example : listedPair_32250ed8d37c_42 "高速公路行车道" "未列事项" = false := by decide
example : listedPair_32250ed8d37c_42 "未列对象" "检修" = false := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第七条（节选）　各级疾病预防控制机构承担鼠疫疫情监测、检测、流行病学调查、预测、疫情报告以及其他预防、控制工作。
地方管理事项的主体与适用清单
-/
-- 仅列防控机构对本条疫情应承担的公共管理事项。第一项取「各级疾病预防控制机构」这类主体或条件，第二项取「流行病学调查」这类对应事项。
def listedPair_58cc30052bb3_7 (scope item : String) : Bool :=
  (["各级疾病预防控制机构"] : List String).contains scope && (["流行病学调查", "预测", "疫情报告"] : List String).contains item
theorem rule_58cc30052bb3_7 (s i : String) :
    listedPair_58cc30052bb3_7 s i = true ↔ s ∈ (["各级疾病预防控制机构"] : List String) ∧ i ∈ (["流行病学调查", "预测", "疫情报告"] : List String) := by
  simp only [listedPair_58cc30052bb3_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_58cc30052bb3_7 "各级疾病预防控制机构" "流行病学调查" = true := by decide
example : listedPair_58cc30052bb3_7 "各级疾病预防控制机构" "疫情报告" = true := by decide
example : listedPair_58cc30052bb3_7 "各级疾病预防控制机构" "未列事项" = false := by decide
example : listedPair_58cc30052bb3_7 "未列对象" "疫情报告" = false := by decide

end LocalLaw.Supplement
