import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第三十六条（节选）　（一）专名是指地名中表示地理实体个体属性的名称部分；
分项释义同一对象核对
-/
def check_9eac690d36ba_36 : Rule :=
  ⟨"专名", "地名中表示地理实体个体属性", "名称部分", none⟩
theorem rule_9eac690d36ba_36 (e : Evidence) :
    positive (review check_9eac690d36ba_36 e) ↔ confirmed check_9eac690d36ba_36 e :=
  positive_iff check_9eac690d36ba_36 e
example : tests check_9eac690d36ba_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第六十七条（节选）　本条例所称分质分类供水，是指城市供水企业根据供水的不同品质为用水户提供多种结构的用水。
术语与末尾属类同一对象核对
-/
def check_b3d531296679_67 : Rule :=
  ⟨"分质分类供水", "城市供水企业根据供水的不同品质为用水户提供多种结构", "用水", none⟩
theorem rule_b3d531296679_67 (e : Evidence) :
    positive (review check_b3d531296679_67 e) ↔ confirmed check_b3d531296679_67 e :=
  positive_iff check_b3d531296679_67 e
example : tests check_b3d531296679_67 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第二十四条（节选）　本条例所称房地产中介服务，是指在房地产投资、开发、转让、抵押、租赁等活动中提供房地产咨询、房地产价格评估、房地产经纪的有偿服务行为。
术语与末尾属类同一对象核对
-/
def check_fc7e751185bc_24 : Rule :=
  ⟨"房地产中介服务", "在房地产投资、开发、转让、抵押、租赁等活动中提供房地产咨询、房地产价格评估、房地产经纪", "有偿服务行为", none⟩
theorem rule_fc7e751185bc_24 (e : Evidence) :
    positive (review check_fc7e751185bc_24 e) ↔ confirmed check_fc7e751185bc_24 e :=
  positive_iff check_fc7e751185bc_24 e
example : tests check_fc7e751185bc_24 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第五十八条（节选）　（一）燃气工程，是指燃气设施和燃气供气站点的建设工程；
分项释义同一对象核对
-/
def check_88d370355f8e_58 : Rule :=
  ⟨"燃气工程", "燃气设施和燃气供气站点", "建设工程", none⟩
theorem rule_88d370355f8e_58 (e : Evidence) :
    positive (review check_88d370355f8e_58 e) ↔ confirmed check_88d370355f8e_58 e :=
  positive_iff check_88d370355f8e_58 e
example : tests check_88d370355f8e_58 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第二条（节选）　本条例所称文化轴带，是指以草原丝绸之路公园为中心，向北延伸至北垣东街，南至银河北街，东至白云巷，西至丁香路，由公共文化设施、艺术作品、景观大道和公园绿地等共同构成的城市公共文化空间。
术语与末尾属类同一对象核对
-/
def check_81a747b44da5_2 : Rule :=
  ⟨"文化轴带", "以草原丝绸之路公园为中心，向北延伸至北垣东街，南至银河北街，东至白云巷，西至丁香路，由公共文化设施、艺术作品、景观大道和公园绿地等共同构成", "城市公共文化空间", none⟩
theorem rule_81a747b44da5_2 (e : Evidence) :
    positive (review check_81a747b44da5_2 e) ↔ confirmed check_81a747b44da5_2 e :=
  positive_iff check_81a747b44da5_2 e
example : tests check_81a747b44da5_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
