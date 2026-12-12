import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第六十四条（节选）　市人民代表大会有关的专门委员会和常务委员会工作机构应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_c3732a083d8c_64 : Rule := ⟨"市人民代表大会有关的专门委员会和常务委员会工作机构", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_c3732a083d8c_64 (e : Evidence) :
    review check_c3732a083d8c_64 e = .met ↔ fulfilled check_c3732a083d8c_64 e :=
  met_iff check_c3732a083d8c_64 e
example : tests check_c3732a083d8c_64 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十七条（节选）　精神文明建设指导机构应当依据有关规定，对文明行为促进工作进行文明程度指数测评。
遵照依据核对
-/
def check_59343dd7948c_27 : Rule := ⟨"精神文明建设指导机构", .source, "依据", "有关规定", "对文明行为促进工作进行文明程度指数测评"⟩
theorem rule_59343dd7948c_27 (e : Evidence) :
    review check_59343dd7948c_27 e = .met ↔ fulfilled check_59343dd7948c_27 e :=
  met_iff check_59343dd7948c_27 e
example : tests check_59343dd7948c_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第三十八条（节选）　车站、医院、商场、学校、展览馆、影剧院、体育场馆、公园等公共建筑、公共场所建设单位应当按照有关规定和标准，配套规划、建设电动车停车设施。
遵照依据核对
-/
def check_dd769864939c_38 : Rule := ⟨"车站、医院、商场、学校、展览馆、影剧院、体育场馆、公园等公共建筑、公共场所建设单位", .source, "按照", "有关规定和标准", "配套规划、建设电动车停车设施"⟩
theorem rule_dd769864939c_38 (e : Evidence) :
    review check_dd769864939c_38 e = .met ↔ fulfilled check_dd769864939c_38 e :=
  met_iff check_dd769864939c_38 e
example : tests check_dd769864939c_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十条（节选）　确定饮用水水源地应当与水功能区划、水环境功能区划相衔接，
衔接关系核对
-/
def check_0d34ae0a35ec_10 : Rule := ⟨"确定饮用水水源地", .relation, "与", "水功能区划、水环境功能区划", "相衔接"⟩
theorem rule_0d34ae0a35ec_10 (e : Evidence) :
    review check_0d34ae0a35ec_10 e = .met ↔ fulfilled check_0d34ae0a35ec_10 e :=
  met_iff check_0d34ae0a35ec_10 e
example : tests check_0d34ae0a35ec_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
