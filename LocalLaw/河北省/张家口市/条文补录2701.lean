import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十七条（节选）　城市绿化的设计应当与地域文化相结合，
结合关系核对
-/
def check_61063d1d4b35_17 : Rule := ⟨"城市绿化的设计", .relation, "与", "地域文化", "相结合"⟩
theorem rule_61063d1d4b35_17 (e : Evidence) :
    review check_61063d1d4b35_17 e = .met ↔ fulfilled check_61063d1d4b35_17 e :=
  met_iff check_61063d1d4b35_17 e
example : tests check_61063d1d4b35_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第七条（节选）　市、县级人民政府能源、发展改革、财政、自然资源和规划、生态环境、住房城乡建设、数据和政务服务、水务、科技、农业农村、林草、文化广电和旅游、工业和信息化、城市管理、应急管理等有关部门应当按照各自职责，共同做好气候资源保护和开发利用的相关工作。
遵照依据核对
-/
def check_cdee6ecf3ff7_7 : Rule := ⟨"市、县级人民政府能源、发展改革、财政、自然资源和规划、生态环境、住房城乡建设、数据和政务服务、水务、科技、农业农村、林草、文化广电和旅游、工业和信息化、城市管理、应急管理等有关部门", .source, "按照", "各自职责", "共同做好气候资源保护和开发利用的相关工作"⟩
theorem rule_cdee6ecf3ff7_7 (e : Evidence) :
    review check_cdee6ecf3ff7_7 e = .met ↔ fulfilled check_cdee6ecf3ff7_7 e :=
  met_iff check_cdee6ecf3ff7_7 e
example : tests check_cdee6ecf3ff7_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第二十二条（节选）　对已经分类投放的生活垃圾，应当按照规定分类收集、分类运输、分类处理。
遵照依据核对
-/
def check_1f51a4a674b7_22 : Rule := ⟨"对已经分类投放的生活垃圾，", .source, "按照", "规定分类", "收集、分类运输、分类处理"⟩
theorem rule_1f51a4a674b7_22 (e : Evidence) :
    review check_1f51a4a674b7_22 e = .met ↔ fulfilled check_1f51a4a674b7_22 e :=
  met_iff check_1f51a4a674b7_22 e
example : tests check_1f51a4a674b7_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
