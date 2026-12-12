import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第八条（节选）　控制性详细规划应当与九江市历史文化名城保护规划相衔接，
衔接关系核对
-/
def check_dc5044daa8a9_8 : Rule := ⟨"控制性详细规划", .relation, "与", "九江市历史文化名城保护规划", "相衔接"⟩
theorem rule_dc5044daa8a9_8 (e : Evidence) :
    review check_dc5044daa8a9_8 e = .met ↔ fulfilled check_dc5044daa8a9_8 e :=
  met_iff check_dc5044daa8a9_8 e
example : tests check_dc5044daa8a9_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十一条（节选）　城市居住区教育配套设施应当结合学龄人口的分布状况和义务教育均衡发展的要求，合理规划设置。
结合情形核对
-/
def check_dc5044daa8a9_11 : Rule := ⟨"城市居住区教育配套设施", .circumstance, "结合", "学龄人口的分布状况和义务教育均衡发展的要求", "合理规划设置"⟩
theorem rule_dc5044daa8a9_11 (e : Evidence) :
    review check_dc5044daa8a9_11 e = .met ↔ fulfilled check_dc5044daa8a9_11 e :=
  met_iff check_dc5044daa8a9_11 e
example : tests check_dc5044daa8a9_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第二十六条（节选）　城市居住区配套设施应当按照规划设计用途使用，
遵照依据核对
-/
def check_dc5044daa8a9_26 : Rule := ⟨"城市居住区配套设施", .source, "按照", "规划设计用途", "使用"⟩
theorem rule_dc5044daa8a9_26 (e : Evidence) :
    review check_dc5044daa8a9_26 e = .met ↔ fulfilled check_dc5044daa8a9_26 e :=
  met_iff check_dc5044daa8a9_26 e
example : tests check_dc5044daa8a9_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第十六条（节选）　城市中心区、重要功能地段、重点景观区域的主要街道两侧建筑物的用途应当与市容环境相协调，
协调关系核对
-/
def check_61f000019b6e_16 : Rule := ⟨"城市中心区、重要功能地段、重点景观区域的主要街道两侧建筑物的用途", .relation, "与", "市容环境", "相协调"⟩
theorem rule_61f000019b6e_16 (e : Evidence) :
    review check_61f000019b6e_16 e = .met ↔ fulfilled check_61f000019b6e_16 e :=
  met_iff check_61f000019b6e_16 e
example : tests check_61f000019b6e_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第三十九条（节选）　水面码头和水上运动、娱乐等设施应当与河湖景观相协调，
协调关系核对
-/
def check_61f000019b6e_39 : Rule := ⟨"水面码头和水上运动、娱乐等设施", .relation, "与", "河湖景观", "相协调"⟩
theorem rule_61f000019b6e_39 (e : Evidence) :
    review check_61f000019b6e_39 e = .met ↔ fulfilled check_61f000019b6e_39 e :=
  met_iff check_61f000019b6e_39 e
example : tests check_61f000019b6e_39 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第十条（节选）　城市新建、改建、扩建工程项目，绿化用地面积与总用地面积的比例应当按照国家、省有关规定执行。
遵照依据核对
-/
def check_f39c8fc309c3_10 : Rule := ⟨"城市新建、改建、扩建工程项目，绿化用地面积与总用地面积的比例", .source, "按照", "国家、省有关规定", "执行"⟩
theorem rule_f39c8fc309c3_10 (e : Evidence) :
    review check_f39c8fc309c3_10 e = .met ↔ fulfilled check_f39c8fc309c3_10 e :=
  met_iff check_f39c8fc309c3_10 e
example : tests check_f39c8fc309c3_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第二十四条（节选）　野生动物保护主管部门、市场监督管理及其他有关部门应当依照职责分工，加强对非法交易和食用野生动物的执法。
遵照依据核对
-/
def check_d3719e2a9378_24 : Rule := ⟨"野生动物保护主管部门、市场监督管理及其他有关部门", .source, "依照", "职责分工", "加强对非法交易和食用野生动物的执法"⟩
theorem rule_d3719e2a9378_24 (e : Evidence) :
    review check_d3719e2a9378_24 e = .met ↔ fulfilled check_d3719e2a9378_24 e :=
  met_iff check_d3719e2a9378_24 e
example : tests check_d3719e2a9378_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第九条（节选）　年度立法计划应当与立法规划项目库相衔接，
衔接关系核对
-/
def check_ea03e2b1a720_9 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划项目库", "相衔接"⟩
theorem rule_ea03e2b1a720_9 (e : Evidence) :
    review check_ea03e2b1a720_9 e = .met ↔ fulfilled check_ea03e2b1a720_9 e :=
  met_iff check_ea03e2b1a720_9 e
example : tests check_ea03e2b1a720_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
