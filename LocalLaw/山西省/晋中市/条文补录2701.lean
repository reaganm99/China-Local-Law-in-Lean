import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三十三条（节选）　犬只诊疗、经营机构应当采取措施，保护公共环境卫生，
明示途径核对
-/
def check_f11c667e11e8_33 : Rule := ⟨"犬只诊疗、经营机构", .means, "采取", "措施", "保护公共环境卫生"⟩
theorem rule_f11c667e11e8_33 (e : Evidence) :
    review check_f11c667e11e8_33 e = .met ↔ fulfilled check_f11c667e11e8_33 e :=
  met_iff check_f11c667e11e8_33 e
example : tests check_f11c667e11e8_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第二十二条（节选）　县（市、区）人民政府应当根据需要，统一购买设计、监理服务，
遵照依据核对
-/
def check_866070201625_22 : Rule := ⟨"县（市、区）人民政府", .source, "根据", "需要", "统一购买设计、监理服务"⟩
theorem rule_866070201625_22 (e : Evidence) :
    review check_866070201625_22 e = .met ↔ fulfilled check_866070201625_22 e :=
  met_iff check_866070201625_22 e
example : tests check_866070201625_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第七条（节选）　国家机关、社会团体、企事业单位、基层群众性自治组织、其他组织和个人，应当结合自身实际，积极参与文明行为促进工作。
结合情形核对
-/
def check_57b87593fd10_7 : Rule := ⟨"国家机关、社会团体、企事业单位、基层群众性自治组织、其他组织和个人，", .circumstance, "结合", "自身实际", "积极参与文明行为促进工作"⟩
theorem rule_57b87593fd10_7 (e : Evidence) :
    review check_57b87593fd10_7 e = .met ↔ fulfilled check_57b87593fd10_7 e :=
  met_iff check_57b87593fd10_7 e
example : tests check_57b87593fd10_7 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第二十四条（节选）　煤炭、煤矸石、煤渣、煤灰等物料堆场，应当采取防燃、全密闭抑尘措施，防止大气污染。
明示途径核对
-/
def check_dd849316cd96_24 : Rule := ⟨"煤炭、煤矸石、煤渣、煤灰等物料堆场，", .means, "采取", "防燃、全密闭抑尘措施", "防止大气污染"⟩
theorem rule_dd849316cd96_24 (e : Evidence) :
    review check_dd849316cd96_24 e = .met ↔ fulfilled check_dd849316cd96_24 e :=
  met_iff check_dd849316cd96_24 e
example : tests check_dd849316cd96_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第十条（节选）　新建、改建、扩建住宅小区、公共建筑、公共场所等建设项目，应当按照国家、山西省有关标准和规划设计条件，配套建设生活垃圾分类收集设施，
遵照依据核对
-/
def check_9dc24a9dc065_10 : Rule := ⟨"新建、改建、扩建住宅小区、公共建筑、公共场所等建设项目，", .source, "按照", "国家、山西省有关标准和规划设计条件", "配套建设生活垃圾分类收集设施"⟩
theorem rule_9dc24a9dc065_10 (e : Evidence) :
    review check_9dc24a9dc065_10 e = .met ↔ fulfilled check_9dc24a9dc065_10 e :=
  met_iff check_9dc24a9dc065_10 e
example : tests check_9dc24a9dc065_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
