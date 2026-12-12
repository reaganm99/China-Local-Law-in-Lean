import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第十条（节选）　市、县（市、区）城市绿化行政主管部门应当根据城市绿地系统规划编制本辖区内城市绿地建设年度计划，报同级人民政府同意后组织实施。
遵照依据核对
-/
def check_b2c5ca888163_10 : Rule := ⟨"市、县（市、区）城市绿化行政主管部门", .source, "根据", "城市绿地系统规划编制本辖区内城市绿地建设年度计划", "报同级人民政府同意后组织实施"⟩
theorem rule_b2c5ca888163_10 (e : Evidence) :
    review check_b2c5ca888163_10 e = .met ↔ fulfilled check_b2c5ca888163_10 e :=
  met_iff check_b2c5ca888163_10 e
example : tests check_b2c5ca888163_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十二条（节选）　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施，
遵照依据核对
-/
def check_0e8a7e200f7a_32 : Rule := ⟨"排放油烟污染物的餐饮服务业经营者", .source, "按照", "规定", "安装油烟净化等污染防治设施"⟩
theorem rule_0e8a7e200f7a_32 (e : Evidence) :
    review check_0e8a7e200f7a_32 e = .met ↔ fulfilled check_0e8a7e200f7a_32 e :=
  met_iff check_0e8a7e200f7a_32 e
example : tests check_0e8a7e200f7a_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当按照有关规定，对养老服务组织给予相应的建设、运营补贴。
遵照依据核对
-/
def check_640fdb30557a_36 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "有关规定", "对养老服务组织给予相应的建设、运营补贴"⟩
theorem rule_640fdb30557a_36 (e : Evidence) :
    review check_640fdb30557a_36 e = .met ↔ fulfilled check_640fdb30557a_36 e :=
  met_iff check_640fdb30557a_36 e
example : tests check_640fdb30557a_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十一条（节选）　规划编制单位在编制国土空间规划、城市防灾减灾规划时，应当结合暴雨灾害的特点和相关专项规划提出暴雨灾害防御要求，统筹安排防御设施建设空间，
结合情形核对
-/
def check_64e73dee8304_21 : Rule := ⟨"规划编制单位在编制国土空间规划、城市防灾减灾规划时，", .circumstance, "结合", "暴雨灾害的特点和相关专项规划提出暴雨灾害防御要求", "统筹安排防御设施建设空间"⟩
theorem rule_64e73dee8304_21 (e : Evidence) :
    review check_64e73dee8304_21 e = .met ↔ fulfilled check_64e73dee8304_21 e :=
  met_iff check_64e73dee8304_21 e
example : tests check_64e73dee8304_21 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第二十条（节选）　市、县（市、区）人民政府应当根据水资源状况、经济社会发展水平和节约用水要求等因素，建立促进节约用水的水价体系。
遵照依据核对
-/
def check_f8bb4b746ed3_20 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "水资源状况、经济社会发展水平和节约用水要求等因素", "建立促进节约用水的水价体系"⟩
theorem rule_f8bb4b746ed3_20 (e : Evidence) :
    review check_f8bb4b746ed3_20 e = .met ↔ fulfilled check_f8bb4b746ed3_20 e :=
  met_iff check_f8bb4b746ed3_20 e
example : tests check_f8bb4b746ed3_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第九条（节选）　农业农村、自然资源和规划等部门，应当按照最有利于全面保护、综合治理和系统修复的原则，综合考虑汶阳田开垦历史和利用现状，
遵照依据核对
-/
def check_cc68abffa4dd_9 : Rule := ⟨"农业农村、自然资源和规划等部门，", .source, "按照", "最有利于全面保护、综合治理和系统修复的原则", "综合考虑汶阳田开垦历史和利用现状"⟩
theorem rule_cc68abffa4dd_9 (e : Evidence) :
    review check_cc68abffa4dd_9 e = .met ↔ fulfilled check_cc68abffa4dd_9 e :=
  met_iff check_cc68abffa4dd_9 e
example : tests check_cc68abffa4dd_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十一条（节选）　泰山景区管委会应当根据《泰山风景名胜区总体规划》制定泰山景区生态保护实施方案，报市人民政府批准后公布实施。
遵照依据核对
-/
def check_5d28ef99fd9b_11 : Rule := ⟨"泰山景区管委会", .source, "根据", "《泰山风景名胜区总体规划》制定泰山景区生态保护实施方案", "报市人民政府批准后公布实施"⟩
theorem rule_5d28ef99fd9b_11 (e : Evidence) :
    review check_5d28ef99fd9b_11 e = .met ↔ fulfilled check_5d28ef99fd9b_11 e :=
  met_iff check_5d28ef99fd9b_11 e
example : tests check_5d28ef99fd9b_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
