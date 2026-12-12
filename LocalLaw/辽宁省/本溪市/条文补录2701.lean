import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第三条（节选）　市、自治县（区）人民政府应当根据法律、法规和国家有关方针政策，将中小企业发展纳入本地区国民经济和社会发展规划，
遵照依据核对
-/
def check_3f46e00aabba_3 : Rule := ⟨"市、自治县（区）人民政府", .source, "根据", "法律、法规和国家有关方针政策", "将中小企业发展纳入本地区国民经济和社会发展规划"⟩
theorem rule_3f46e00aabba_3 (e : Evidence) :
    review check_3f46e00aabba_3 e = .met ↔ fulfilled check_3f46e00aabba_3 e :=
  met_iff check_3f46e00aabba_3 e
example : tests check_3f46e00aabba_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第十四条（节选）　城市中的市政公用设施，应当与周围环境相协调，
协调关系核对
-/
def check_706c2240a204_14 : Rule := ⟨"城市中的市政公用设施，", .relation, "与", "周围环境", "相协调"⟩
theorem rule_706c2240a204_14 (e : Evidence) :
    review check_706c2240a204_14 e = .met ↔ fulfilled check_706c2240a204_14 e :=
  met_iff check_706c2240a204_14 e
example : tests check_706c2240a204_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十八条（节选）　城市绿化行政主管部门应当按照实际情况，制定处置、保护措施并进行监督。
遵照依据核对
-/
def check_ccc165c7283c_18 : Rule := ⟨"城市绿化行政主管部门", .source, "按照", "实际情况", "制定处置、保护措施并进行监督"⟩
theorem rule_ccc165c7283c_18 (e : Evidence) :
    review check_ccc165c7283c_18 e = .met ↔ fulfilled check_ccc165c7283c_18 e :=
  met_iff check_ccc165c7283c_18 e
example : tests check_ccc165c7283c_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第九条（节选）　市水行政主管部门应当根据城市总体规划和防洪规划会同有关部门组织编制太子河景区专项规划，报市人民政府批准后实施。
遵照依据核对
-/
def check_a96037fe70b4_9 : Rule := ⟨"市水行政主管部门", .source, "根据", "城市总体规划和防洪规划会同有关部门组织编制太子河景区专项规划", "报市人民政府批准后实施"⟩
theorem rule_a96037fe70b4_9 (e : Evidence) :
    review check_a96037fe70b4_9 e = .met ↔ fulfilled check_a96037fe70b4_9 e :=
  met_iff check_a96037fe70b4_9 e
example : tests check_a96037fe70b4_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第十二条（节选）　太子河景区应当根据景区专项规划设置景区界限地理标志。
遵照依据核对
-/
def check_a96037fe70b4_12 : Rule := ⟨"太子河景区", .source, "根据", "景区专项规划", "设置景区界限地理标志"⟩
theorem rule_a96037fe70b4_12 (e : Evidence) :
    review check_a96037fe70b4_12 e = .met ↔ fulfilled check_a96037fe70b4_12 e :=
  met_iff check_a96037fe70b4_12 e
example : tests check_a96037fe70b4_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第三条（节选）　市、自治县、区人民政府及其有关部门应当按照重点保障和特殊扶持的原则，切实保障残疾人基本生活，
遵照依据核对
-/
def check_c08150552c65_3 : Rule := ⟨"市、自治县、区人民政府及其有关部门", .source, "按照", "重点保障和特殊扶持的原则", "切实保障残疾人基本生活"⟩
theorem rule_c08150552c65_3 (e : Evidence) :
    review check_c08150552c65_3 e = .met ↔ fulfilled check_c08150552c65_3 e :=
  met_iff check_c08150552c65_3 e
example : tests check_c08150552c65_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十条（节选）　市规划建设、水行政、国土资源等有关部门编制的城市建设、水土保持、河道整治等有关专项规划应当与水污染防治规划相协调。
协调关系核对
-/
def check_cc71a3922a2c_10 : Rule := ⟨"市规划建设、水行政、国土资源等有关部门编制的城市建设、水土保持、河道整治等有关专项规划", .relation, "与", "水污染防治规划", "相协调"⟩
theorem rule_cc71a3922a2c_10 (e : Evidence) :
    review check_cc71a3922a2c_10 e = .met ↔ fulfilled check_cc71a3922a2c_10 e :=
  met_iff check_cc71a3922a2c_10 e
example : tests check_cc71a3922a2c_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十二条（节选）　河流和湖泊上的控制性水利工程，应当按照规定标准和工农业生产及人民群众生活需要，保证最小生态流量和下游饮用水水源用水量。
遵照依据核对
-/
def check_cc71a3922a2c_32 : Rule := ⟨"河流和湖泊上的控制性水利工程，", .source, "按照", "规定标准和工农业生产及人民群众生活需要", "保证最小生态流量和下游饮用水水源用水量"⟩
theorem rule_cc71a3922a2c_32 (e : Evidence) :
    review check_cc71a3922a2c_32 e = .met ↔ fulfilled check_cc71a3922a2c_32 e :=
  met_iff check_cc71a3922a2c_32 e
example : tests check_cc71a3922a2c_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第十三条（节选）　产生厨余垃圾的经营者应当按照环境保护的有关规定，处理后投放；
遵照依据核对
-/
def check_b347e2929cd9_13 : Rule := ⟨"产生厨余垃圾的经营者", .source, "按照", "环境保护的有关规定", "处理后投放"⟩
theorem rule_b347e2929cd9_13 (e : Evidence) :
    review check_b347e2929cd9_13 e = .met ↔ fulfilled check_b347e2929cd9_13 e :=
  met_iff check_b347e2929cd9_13 e
example : tests check_b347e2929cd9_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第十二条（节选）　矿业权人从事矿产资源勘查、开采活动，应当采取必要的措施减少对原生地理地貌、动植物、地面径流和地下水等生态系统的影响。
明示途径核对
-/
def check_04824f619835_12 : Rule := ⟨"矿业权人从事矿产资源勘查、开采活动，", .means, "采取", "必要的措施", "减少对原生地理地貌、动植物、地面径流和地下水等生态系统的影响"⟩
theorem rule_04824f619835_12 (e : Evidence) :
    review check_04824f619835_12 e = .met ↔ fulfilled check_04824f619835_12 e :=
  met_iff check_04824f619835_12 e
example : tests check_04824f619835_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第十二条（节选）　市人民政府制定本溪湖工业遗产群保护规划应当与城市总体规划相衔接，
衔接关系核对
-/
def check_316188302870_12 : Rule := ⟨"市人民政府制定本溪湖工业遗产群保护规划", .relation, "与", "城市总体规划", "相衔接"⟩
theorem rule_316188302870_12 (e : Evidence) :
    review check_316188302870_12 e = .met ↔ fulfilled check_316188302870_12 e :=
  met_iff check_316188302870_12 e
example : tests check_316188302870_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
