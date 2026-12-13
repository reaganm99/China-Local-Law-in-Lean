import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第十五条（节选）　学生不得携带与教育教学活动无关的且可能危及自身或者他人人身安全的物品进入校园，不得从事危及自身或者他人人身安全的活动。
禁令和禁令分句分别核对
-/
def check_44043b58d5e1_15 : Rule :=
  ⟨⟨"学生", .ban, "携带与教育教学活动无关的且可能危及自身或者他人人身安全的物品进入校园"⟩, ⟨"", .ban, "从事危及自身或者他人人身安全的活动"⟩⟩
theorem rule_44043b58d5e1_15 (a b : Evidence) :
    verified check_44043b58d5e1_15.first a (review check_44043b58d5e1_15 a b).1 ∧
    verified check_44043b58d5e1_15.second b (review check_44043b58d5e1_15 a b).2 :=
  verified_pair check_44043b58d5e1_15 a b
example : tests check_44043b58d5e1_15 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十二条（节选）　市、县（市）区人民政府及其有关部门应当平等对待各类市场主体，不得制定或者实施歧视性规定，依法保障不同市场主体平等使用资金、技术、人力资源、土地使用权以及其他自然资源等各类生产要素和水、电、气、热、通信等公共服务资源。
义务和禁令分句分别核对
-/
def check_b99e924cb398_12 : Rule :=
  ⟨⟨"市、县（市）区人民政府及其有关部门", .duty, "平等对待各类市场主体"⟩, ⟨"", .ban, "制定或者实施歧视性规定，依法保障不同市场主体平等使用资金、技术、人力资源、土地使用权以及其他自然资源等各类生产要素和水、电、气、热、通信等公共服务资源"⟩⟩
theorem rule_b99e924cb398_12 (a b : Evidence) :
    verified check_b99e924cb398_12.first a (review check_b99e924cb398_12 a b).1 ∧
    verified check_b99e924cb398_12.second b (review check_b99e924cb398_12 a b).2 :=
  verified_pair check_b99e924cb398_12 a b
example : tests check_b99e924cb398_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四十八条（节选）　有关单位在依法处置国有土地使用权或者未经规划核实的建设项目前，应当向城乡规划主管部门查询有关情况，城乡规划主管部门应当予以配合。
义务和义务分句分别核对
-/
def check_17f0adbb0342_48 : Rule :=
  ⟨⟨"有关单位在依法处置国有土地使用权或者未经规划核实的建设项目前，", .duty, "向城乡规划主管部门查询有关情况"⟩, ⟨"城乡规划主管部门", .duty, "予以配合"⟩⟩
theorem rule_17f0adbb0342_48 (a b : Evidence) :
    verified check_17f0adbb0342_48.first a (review check_17f0adbb0342_48 a b).1 ∧
    verified check_17f0adbb0342_48.second b (review check_17f0adbb0342_48 a b).2 :=
  verified_pair check_17f0adbb0342_48 a b
example : tests check_17f0adbb0342_48 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第十九条（节选）　在城市道路范围内和公共场地堆放物料、搭建建（构）筑物或者其他设施，应当经相关行政主管部门批准，并不得妨碍正常交通秩序、市容环境卫生和公共安全。
义务和禁令分句分别核对
-/
def check_c30e87c6a164_19 : Rule :=
  ⟨⟨"在城市道路范围内和公共场地堆放物料、搭建建（构）筑物或者其他设施，", .duty, "经相关行政主管部门批准"⟩, ⟨"并", .ban, "妨碍正常交通秩序、市容环境卫生和公共安全"⟩⟩
theorem rule_c30e87c6a164_19 (a b : Evidence) :
    verified check_c30e87c6a164_19.first a (review check_c30e87c6a164_19 a b).1 ∧
    verified check_c30e87c6a164_19.second b (review check_c30e87c6a164_19 a b).2 :=
  verified_pair check_c30e87c6a164_19 a b
example : tests check_c30e87c6a164_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第三十三条（节选）　学龄前儿童、精神障碍者，应当由其监护人或者其他完全民事行为能力人陪同乘车，城市轨道交通建设运营单位有权拒绝其单独进站。
义务和权利分句分别核对
-/
def check_e1d4b77b5a38_33 : Rule :=
  ⟨⟨"学龄前儿童、精神障碍者，", .duty, "由其监护人或者其他完全民事行为能力人陪同乘车"⟩, ⟨"城市轨道交通建设运营单位", .right, "拒绝其单独进站"⟩⟩
theorem rule_e1d4b77b5a38_33 (a b : Evidence) :
    verified check_e1d4b77b5a38_33.first a (review check_e1d4b77b5a38_33 a b).1 ∧
    verified check_e1d4b77b5a38_33.second b (review check_e1d4b77b5a38_33 a b).2 :=
  verified_pair check_e1d4b77b5a38_33 a b
example : tests check_e1d4b77b5a38_33 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第三十六条（节选）　符合条件的居家养老服务机构用水、用电、用气、用热价格应当按照居民生活类价格执行；有线电视基本收视费、电话费、宽带网络使用费应当减半收取。
义务和义务分句分别核对
-/
def check_de787ca0874e_36 : Rule :=
  ⟨⟨"符合条件的居家养老服务机构用水、用电、用气、用热价格", .duty, "按照居民生活类价格执行"⟩, ⟨"有线电视基本收视费、电话费、宽带网络使用费", .duty, "减半收取"⟩⟩
theorem rule_de787ca0874e_36 (a b : Evidence) :
    verified check_de787ca0874e_36.first a (review check_de787ca0874e_36 a b).1 ∧
    verified check_de787ca0874e_36.second b (review check_de787ca0874e_36 a b).2 :=
  verified_pair check_de787ca0874e_36 a b
example : tests check_de787ca0874e_36 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第三十一条（节选）　在公共排水设施覆盖区域内，排水户应当将雨水、污水分别排入公共雨水、污水管网及其附属设施；除楼顶公共屋面雨水排放系统外，阳台、露台排水管道应当接入污水管网。
义务和义务分句分别核对
-/
def check_9dc5c5065217_31 : Rule :=
  ⟨⟨"在公共排水设施覆盖区域内，排水户", .duty, "将雨水、污水分别排入公共雨水、污水管网及其附属设施"⟩, ⟨"除楼顶公共屋面雨水排放系统外，阳台、露台排水管道", .duty, "接入污水管网"⟩⟩
theorem rule_9dc5c5065217_31 (a b : Evidence) :
    verified check_9dc5c5065217_31.first a (review check_9dc5c5065217_31 a b).1 ∧
    verified check_9dc5c5065217_31.second b (review check_9dc5c5065217_31 a b).2 :=
  verified_pair check_9dc5c5065217_31 a b
example : tests check_9dc5c5065217_31 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十八条（节选）　兴建工程或者进行其他活动，不得污染和破坏水资源，不得损坏各种水工程和供水、取水设施。
禁令和禁令分句分别核对
-/
def check_c6737056e579_38 : Rule :=
  ⟨⟨"兴建工程或者进行其他活动，", .ban, "污染和破坏水资源"⟩, ⟨"", .ban, "损坏各种水工程和供水、取水设施"⟩⟩
theorem rule_c6737056e579_38 (a b : Evidence) :
    verified check_c6737056e579_38.first a (review check_c6737056e579_38 a b).1 ∧
    verified check_c6737056e579_38.second b (review check_c6737056e579_38 a b).2 :=
  verified_pair check_c6737056e579_38 a b
example : tests check_c6737056e579_38 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第十九条（节选）　依法不需要进行地震安全性评价的一般建设工程，应当按照国家地震动参数区划图确定抗震设防要求；在完成地震小区划的地区，应当按照地震小区划结果确定抗震设防要求。
义务和义务分句分别核对
-/
def check_4c977261ece8_19 : Rule :=
  ⟨⟨"依法不需要进行地震安全性评价的一般建设工程，", .duty, "按照国家地震动参数区划图确定抗震设防要求"⟩, ⟨"在完成地震小区划的地区，", .duty, "按照地震小区划结果确定抗震设防要求"⟩⟩
theorem rule_4c977261ece8_19 (a b : Evidence) :
    verified check_4c977261ece8_19.first a (review check_4c977261ece8_19 a b).1 ∧
    verified check_4c977261ece8_19.second b (review check_4c977261ece8_19 a b).2 :=
  verified_pair check_4c977261ece8_19 a b
example : tests check_4c977261ece8_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
