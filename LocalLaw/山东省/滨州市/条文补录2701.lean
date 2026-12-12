import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三十一条（节选）　产业园区管理运营单位应当根据需要设立企业综合服务受理点，
遵照依据核对
-/
def check_fa8180bf238a_31 : Rule := ⟨"产业园区管理运营单位", .source, "根据", "需要", "设立企业综合服务受理点"⟩
theorem rule_fa8180bf238a_31 (e : Evidence) :
    review check_fa8180bf238a_31 e = .met ↔ fulfilled check_fa8180bf238a_31 e :=
  met_iff check_fa8180bf238a_31 e
example : tests check_fa8180bf238a_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第四十三条（节选）　热用户室内温度达不到规定标准属供热企业责任的，供热企业应当采取措施，保证供热温度达到规定标准。
明示途径核对
-/
def check_5d7cb166ef77_43 : Rule := ⟨"热用户室内温度达不到规定标准属供热企业责任的，供热企业", .means, "采取", "措施", "保证供热温度达到规定标准"⟩
theorem rule_5d7cb166ef77_43 (e : Evidence) :
    review check_5d7cb166ef77_43 e = .met ↔ fulfilled check_5d7cb166ef77_43 e :=
  met_iff check_5d7cb166ef77_43 e
example : tests check_5d7cb166ef77_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第三条（节选）　制定和实施城乡规划，应当与国民经济和社会发展规划、土地利用总体规划、生态环境保护规划等相适应，
适应关系核对
-/
def check_0c9ba6bfcf7f_3 : Rule := ⟨"制定和实施城乡规划，", .relation, "与", "国民经济和社会发展规划、土地利用总体规划、生态环境保护规划等", "相适应"⟩
theorem rule_0c9ba6bfcf7f_3 (e : Evidence) :
    review check_0c9ba6bfcf7f_3 e = .met ↔ fulfilled check_0c9ba6bfcf7f_3 e :=
  met_iff check_0c9ba6bfcf7f_3 e
example : tests check_0c9ba6bfcf7f_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十四条（节选）　编制总体城市设计，应当结合城市实际，将城市天际线、城市色彩、建筑风格、街道界面、景观照明、慢行系统、城市雕塑等要素作为重点内容。
结合情形核对
-/
def check_6b1adc7dcc75_14 : Rule := ⟨"编制总体城市设计，", .circumstance, "结合", "城市实际", "将城市天际线、城市色彩、建筑风格、街道界面、景观照明、慢行系统、城市雕塑等要素作为重点内容"⟩
theorem rule_6b1adc7dcc75_14 (e : Evidence) :
    review check_6b1adc7dcc75_14 e = .met ↔ fulfilled check_6b1adc7dcc75_14 e :=
  met_iff check_6b1adc7dcc75_14 e
example : tests check_6b1adc7dcc75_14 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第三十条（节选）　城市地标、门户节点、轴线廊道、重要街道等重点地区的建筑，应当根据城市景观风貌控制和引导要求，严格控制高度、体量、色彩和顶部形式等，
遵照依据核对
-/
def check_6b1adc7dcc75_30 : Rule := ⟨"城市地标、门户节点、轴线廊道、重要街道等重点地区的建筑，", .source, "根据", "城市景观风貌控制和引导要求", "严格控制高度、体量、色彩和顶部形式等"⟩
theorem rule_6b1adc7dcc75_30 (e : Evidence) :
    review check_6b1adc7dcc75_30 e = .met ↔ fulfilled check_6b1adc7dcc75_30 e :=
  met_iff check_6b1adc7dcc75_30 e
example : tests check_6b1adc7dcc75_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第二十条（节选）　公共场所和道路保洁应当采取除尘抑尘措施，防止二次扬尘污染。
明示途径核对
-/
def check_1135f33da792_20 : Rule := ⟨"公共场所和道路保洁", .means, "采取", "除尘抑尘措施", "防止二次扬尘污染"⟩
theorem rule_1135f33da792_20 (e : Evidence) :
    review check_1135f33da792_20 e = .met ↔ fulfilled check_1135f33da792_20 e :=
  met_iff check_1135f33da792_20 e
example : tests check_1135f33da792_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第八条（节选）　餐饮服务经营者应当采取多种方式进行引导和劝导。
明示途径核对
-/
def check_381d90849260_8 : Rule := ⟨"餐饮服务经营者", .means, "采取", "多种方式", "进行引导和劝导"⟩
theorem rule_381d90849260_8 (e : Evidence) :
    review check_381d90849260_8 e = .met ↔ fulfilled check_381d90849260_8 e :=
  met_iff check_381d90849260_8 e
example : tests check_381d90849260_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第三十一条（节选）　海岸带内的产业园区开发建设，应当与生态环境相协调，
协调关系核对
-/
def check_f21cdff5701b_31 : Rule := ⟨"海岸带内的产业园区开发建设，", .relation, "与", "生态环境", "相协调"⟩
theorem rule_f21cdff5701b_31 (e : Evidence) :
    review check_f21cdff5701b_31 e = .met ↔ fulfilled check_f21cdff5701b_31 e :=
  met_iff check_f21cdff5701b_31 e
example : tests check_f21cdff5701b_31 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
