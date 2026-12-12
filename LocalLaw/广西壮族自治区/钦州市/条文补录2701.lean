import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第四条（节选）　制定地方性法规应当根据本行政区域的具体情况和实际需要，适应经济社会发展和全面深化改革的要求，
遵照依据核对
-/
def check_43791976b6d3_4 : Rule := ⟨"制定地方性法规", .source, "根据", "本行政区域的具体情况和实际需要", "适应经济社会发展和全面深化改革的要求"⟩
theorem rule_43791976b6d3_4 (e : Evidence) :
    review check_43791976b6d3_4 e = .met ↔ fulfilled check_43791976b6d3_4 e :=
  met_iff check_43791976b6d3_4 e
example : tests check_43791976b6d3_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第十一条（节选）　年度绩效目标应当按照项目化分解和量化计算等方式设置，
遵照依据核对
-/
def check_92d9d18e5196_11 : Rule := ⟨"年度绩效目标", .source, "按照", "项目化分解和量化计算等方式", "设置"⟩
theorem rule_92d9d18e5196_11 (e : Evidence) :
    review check_92d9d18e5196_11 e = .met ↔ fulfilled check_92d9d18e5196_11 e :=
  met_iff check_92d9d18e5196_11 e
example : tests check_92d9d18e5196_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第二十三条（节选）　青年水闸东西干渠的夜景灯光亮化，应当按照景观功能的区域要求设计建设。
遵照依据核对
-/
def check_47ceeebc13d5_23 : Rule := ⟨"青年水闸东西干渠的夜景灯光亮化，", .source, "按照", "景观功能的区域要求设计", "建设"⟩
theorem rule_47ceeebc13d5_23 (e : Evidence) :
    review check_47ceeebc13d5_23 e = .met ↔ fulfilled check_47ceeebc13d5_23 e :=
  met_iff check_47ceeebc13d5_23 e
example : tests check_47ceeebc13d5_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第二十六条（节选）　县（区）卫生主管部门应当按照相关标准，定期对农村饮水工程的水质和农村生活饮用水的水质进行监测，
遵照依据核对
-/
def check_6f5d7de4f754_26 : Rule := ⟨"县（区）卫生主管部门", .source, "按照", "相关标准", "定期对农村饮水工程的水质和农村生活饮用水的水质进行监测"⟩
theorem rule_6f5d7de4f754_26 (e : Evidence) :
    review check_6f5d7de4f754_26 e = .met ↔ fulfilled check_6f5d7de4f754_26 e :=
  met_iff check_6f5d7de4f754_26 e
example : tests check_6f5d7de4f754_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
