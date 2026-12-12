import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第十一条（节选）　市、县级人民政府古树名木主管部门应当按照国家、本省规定的权限和程序开展古树名木及古树群的分级认定、公布工作。
遵照依据核对
-/
def check_5a1d8e80f35b_11 : Rule := ⟨"市、县级人民政府古树名木主管部门", .source, "按照", "国家、本省规定的权限和程序", "开展古树名木及古树群的分级认定、公布工作"⟩
theorem rule_5a1d8e80f35b_11 (e : Evidence) :
    review check_5a1d8e80f35b_11 e = .met ↔ fulfilled check_5a1d8e80f35b_11 e :=
  met_iff check_5a1d8e80f35b_11 e
example : tests check_5a1d8e80f35b_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第三条（节选）　本市立法应当根据本行政区域的具体情况和实际需要，突出地方特色，
遵照依据核对
-/
def check_fa1053320658_3 : Rule := ⟨"本市立法", .source, "根据", "本行政区域的具体情况和实际需要", "突出地方特色"⟩
theorem rule_fa1053320658_3 (e : Evidence) :
    review check_fa1053320658_3 e = .met ↔ fulfilled check_fa1053320658_3 e :=
  met_iff check_fa1053320658_3 e
example : tests check_fa1053320658_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十四条（节选）　收集、运输生活垃圾的单位应当根据生活垃圾分类、收集量、作业时间等因素，做好收集和运输工作。
遵照依据核对
-/
def check_46c7c08395e7_14 : Rule := ⟨"收集、运输生活垃圾的单位", .source, "根据", "生活垃圾分类、收集量、作业时间等因素", "做好收集和运输工作"⟩
theorem rule_46c7c08395e7_14 (e : Evidence) :
    review check_46c7c08395e7_14 e = .met ↔ fulfilled check_46c7c08395e7_14 e :=
  met_iff check_46c7c08395e7_14 e
example : tests check_46c7c08395e7_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第六条（节选）　市、县级人民政府应当通过多种形式宣传普及城市市容和环境卫生法律、法规和相关知识，
明示途径核对
-/
def check_b29cbe1416e3_6 : Rule := ⟨"市、县级人民政府", .means, "通过", "多种形式", "宣传普及城市市容和环境卫生法律、法规和相关知识"⟩
theorem rule_b29cbe1416e3_6 (e : Evidence) :
    review check_b29cbe1416e3_6 e = .met ↔ fulfilled check_b29cbe1416e3_6 e :=
  met_iff check_b29cbe1416e3_6 e
example : tests check_b29cbe1416e3_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三十一条（节选）　市、县级人民政府应当立足本地资源与特色，构建融合教育、健康、培训、文旅等要素的产业链条，
结合情形核对
-/
def check_bae0cf870a55_31 : Rule := ⟨"市、县级人民政府", .circumstance, "立足", "本地资源与特色", "构建融合教育、健康、培训、文旅等要素的产业链条"⟩
theorem rule_bae0cf870a55_31 (e : Evidence) :
    review check_bae0cf870a55_31 e = .met ↔ fulfilled check_bae0cf870a55_31 e :=
  met_iff check_bae0cf870a55_31 e
example : tests check_bae0cf870a55_31 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第十六条（节选）　产生扬尘的工业生产企业应当采取密闭、围挡、遮盖、清扫、洒水、绿化等抑尘措施，减少扬尘污染。
明示途径核对
-/
def check_f05aa59b9a07_16 : Rule := ⟨"产生扬尘的工业生产企业", .means, "采取", "密闭、围挡、遮盖、清扫、洒水、绿化等抑尘措施", "减少扬尘污染"⟩
theorem rule_f05aa59b9a07_16 (e : Evidence) :
    review check_f05aa59b9a07_16 e = .met ↔ fulfilled check_f05aa59b9a07_16 e :=
  met_iff check_f05aa59b9a07_16 e
example : tests check_f05aa59b9a07_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
