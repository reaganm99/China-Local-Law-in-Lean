import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第四十三条（节选）　公安、住房城乡建设、卫生健康、农业农村、市场监督管理、城市管理等部门应当将履行职责过程中产生的下列信息及时录入养犬管理服务信息系统：（一）养犬人被投诉举报记录；（二）犬只未免疫、扰民、伤人以及养犬人携犬出户未用犬绳（链）牵领、未清除犬只粪便等违法行为；
按共同前提逐项核对前两项归属
-/
def check_6b7c0005acd7_43 : Rule :=
  ⟨"公安、住房城乡建设、卫生健康、农业农村、市场监督管理、城市管理等部门应当将履行职责过程中产生的下列信息及时录入养犬管理服务信息系统", .member, "养犬人被投诉举报记录", "犬只未免疫、扰民、伤人以及养犬人携犬出户未用犬绳（链）牵领、未清除犬只粪便等违法行为"⟩
theorem rule_6b7c0005acd7_43 (e : Evidence) (i : Position) :
    review check_6b7c0005acd7_43 e i = .listed ↔
    e.applies check_6b7c0005acd7_43 i (words check_6b7c0005acd7_43 i) = .yes ∧
    e.fact check_6b7c0005acd7_43 i (words check_6b7c0005acd7_43 i) = .yes :=
  positive_iff check_6b7c0005acd7_43 e i
example : tests check_6b7c0005acd7_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第十八条（节选）　国土绿化建设应当达到下列标准:（一）山地绿化:宜林荒山绿化率95%以上；（二）平原农田林网建设：网格面积不得大于400亩，林网化率90%以上；
按共同前提逐项核对前两项归属
-/
def check_4eb250060ce2_18 : Rule :=
  ⟨"国土绿化建设应当达到下列标准", .member, "山地绿化:宜林荒山绿化率95%以上", "平原农田林网建设：网格面积不得大于400亩，林网化率90%以上"⟩
theorem rule_4eb250060ce2_18 (e : Evidence) (i : Position) :
    review check_4eb250060ce2_18 e i = .listed ↔
    e.applies check_4eb250060ce2_18 i (words check_4eb250060ce2_18 i) = .yes ∧
    e.fact check_4eb250060ce2_18 i (words check_4eb250060ce2_18 i) = .yes :=
  positive_iff check_4eb250060ce2_18 e i
example : tests check_4eb250060ce2_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第十四条（节选）　地方志书、地方综合年鉴出版实行分级审查批准制度:（一）《淄博市志》经山东省地方史志编纂委员会审定，报市人民政府批准后出版；（二）《淄博年鉴》由市志编纂委员会审定，报市人民政府批准后出版；
按共同前提逐项核对前两项归属
-/
def check_8b1025dee55c_14 : Rule :=
  ⟨"地方志书、地方综合年鉴出版实行分级审查批准制度", .member, "《淄博市志》经山东省地方史志编纂委员会审定，报市人民政府批准后出版", "《淄博年鉴》由市志编纂委员会审定，报市人民政府批准后出版"⟩
theorem rule_8b1025dee55c_14 (e : Evidence) (i : Position) :
    review check_8b1025dee55c_14 e i = .listed ↔
    e.applies check_8b1025dee55c_14 i (words check_8b1025dee55c_14 i) = .yes ∧
    e.fact check_8b1025dee55c_14 i (words check_8b1025dee55c_14 i) = .yes :=
  positive_iff check_8b1025dee55c_14 e i
example : tests check_8b1025dee55c_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第十五条（节选）　相关地情文献编纂出版实行备案制度:（一）市级机关、社会团体、事业单位编纂的志书、年鉴向市人民政府地方史志工作机构备案后出版；（二）区县机关、社会团体、事业单位编纂的志书、年鉴向区县人民政府地方史志工作机构备案后出版；
按共同前提逐项核对前两项归属
-/
def check_8b1025dee55c_15 : Rule :=
  ⟨"相关地情文献编纂出版实行备案制度", .member, "市级机关、社会团体、事业单位编纂的志书、年鉴向市人民政府地方史志工作机构备案后出版", "区县机关、社会团体、事业单位编纂的志书、年鉴向区县人民政府地方史志工作机构备案后出版"⟩
theorem rule_8b1025dee55c_15 (e : Evidence) (i : Position) :
    review check_8b1025dee55c_15 e i = .listed ↔
    e.applies check_8b1025dee55c_15 i (words check_8b1025dee55c_15 i) = .yes ∧
    e.fact check_8b1025dee55c_15 i (words check_8b1025dee55c_15 i) = .yes :=
  positive_iff check_8b1025dee55c_15 e i
example : tests check_8b1025dee55c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
