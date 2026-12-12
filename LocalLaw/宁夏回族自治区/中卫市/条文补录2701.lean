import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第二十条（节选）　车站、医院、学校、商业街区、旅游集散中心、体育场馆和政务服务中心、城市广场、公园绿地等人员密集场所，应当根据实际情况设置非机动车停放点。
遵照依据核对
-/
def check_be880f346a46_20 : Rule := ⟨"车站、医院、学校、商业街区、旅游集散中心、体育场馆和政务服务中心、城市广场、公园绿地等人员密集场所，", .source, "根据", "实际情况", "设置非机动车停放点"⟩
theorem rule_be880f346a46_20 (e : Evidence) :
    review check_be880f346a46_20 e = .met ↔ fulfilled check_be880f346a46_20 e :=
  met_iff check_be880f346a46_20 e
example : tests check_be880f346a46_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第四条（节选）　饮用水水源应当根据实际情况建立保护区，
遵照依据核对
-/
def check_c4b1c1c3b9c8_4 : Rule := ⟨"饮用水水源", .source, "根据", "实际情况", "建立保护区"⟩
theorem rule_c4b1c1c3b9c8_4 (e : Evidence) :
    review check_c4b1c1c3b9c8_4 e = .met ↔ fulfilled check_c4b1c1c3b9c8_4 e :=
  met_iff check_c4b1c1c3b9c8_4 e
example : tests check_c4b1c1c3b9c8_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十六条（节选）　排放工业废水的企业应当采用清洁生产工艺和技术等有效措施，加强污染治理设施建设和运行管理，
明示途径核对
-/
def check_0c516cd0c8c6_16 : Rule := ⟨"排放工业废水的企业", .means, "采用", "清洁生产工艺和技术等有效措施", "加强污染治理设施建设和运行管理"⟩
theorem rule_0c516cd0c8c6_16 (e : Evidence) :
    review check_0c516cd0c8c6_16 e = .met ↔ fulfilled check_0c516cd0c8c6_16 e :=
  met_iff check_0c516cd0c8c6_16 e
example : tests check_0c516cd0c8c6_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第二十二条（节选）　市、县（区）人民政府自然资源主管部门和乡（镇）人民政府、相关企业应当采取措施，预防和控制人为活动对湿地的不利影响，
明示途径核对
-/
def check_cbccb66906a4_22 : Rule := ⟨"市、县（区）人民政府自然资源主管部门和乡（镇）人民政府、相关企业", .means, "采取", "措施", "预防和控制人为活动对湿地的不利影响"⟩
theorem rule_cbccb66906a4_22 (e : Evidence) :
    review check_cbccb66906a4_22 e = .met ↔ fulfilled check_cbccb66906a4_22 e :=
  met_iff check_cbccb66906a4_22 e
example : tests check_cbccb66906a4_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
