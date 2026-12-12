import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十三条（节选）　区县人民政府有关部门、乡镇人民政府、街道办事处应当按照乡村建设和自然环境有机融合的要求，充分利用闲置土地在道路两侧、河道沿岸、农田林网等公共区域开展植树造林、湿地恢复等绿化工程，
遵照依据核对
-/
def check_e94d9ca5beb4_23 : Rule := ⟨"区县人民政府有关部门、乡镇人民政府、街道办事处", .source, "按照", "乡村建设和自然环境有机融合的要求", "充分利用闲置土地在道路两侧、河道沿岸、农田林网等公共区域开展植树造林、湿地恢复等绿化工程"⟩
theorem rule_e94d9ca5beb4_23 (e : Evidence) :
    review check_e94d9ca5beb4_23 e = .met ↔ fulfilled check_e94d9ca5beb4_23 e :=
  met_iff check_e94d9ca5beb4_23 e
example : tests check_e94d9ca5beb4_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第四条（节选）　地方立法应当根据本市经济建设、社会发展状况的具体情况和实际需要，体现地方特色。
遵照依据核对
-/
def check_6fd0924362eb_4 : Rule := ⟨"地方立法", .source, "根据", "本市经济建设、社会发展状况的具体情况和实际需要", "体现地方特色"⟩
theorem rule_6fd0924362eb_4 (e : Evidence) :
    review check_6fd0924362eb_4 e = .met ↔ fulfilled check_6fd0924362eb_4 e :=
  met_iff check_6fd0924362eb_4 e
example : tests check_6fd0924362eb_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十六条（节选）　预拌混凝土（砂浆）搅拌站、城市建成区内的施工工地应当按照规定安装扬尘在线监测系统，
遵照依据核对
-/
def check_5ab7482024a3_26 : Rule := ⟨"预拌混凝土（砂浆）搅拌站、城市建成区内的施工工地", .source, "按照", "规定", "安装扬尘在线监测系统"⟩
theorem rule_5ab7482024a3_26 (e : Evidence) :
    review check_5ab7482024a3_26 e = .met ↔ fulfilled check_5ab7482024a3_26 e :=
  met_iff check_5ab7482024a3_26 e
example : tests check_5ab7482024a3_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第三十四条（节选）　建设单位应当依据相关法律、法规和项目实际拟定前期物业服务合同，制定临时管理规约。
遵照依据核对
-/
def check_f8d46ccd85fa_34 : Rule := ⟨"建设单位", .source, "依据", "相关法律、法规和项目实际拟定前期物业服务合同", "制定临时管理规约"⟩
theorem rule_f8d46ccd85fa_34 (e : Evidence) :
    review check_f8d46ccd85fa_34 e = .met ↔ fulfilled check_f8d46ccd85fa_34 e :=
  met_iff check_f8d46ccd85fa_34 e
example : tests check_f8d46ccd85fa_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第二十四条（节选）　在未划定为集中式饮用水水源保护区的水源地进行生产经营、开发建设和其他活动的，应当采取有效的污染防治措施，做好水质保护工作。
明示途径核对
-/
def check_004236776583_24 : Rule := ⟨"在未划定为集中式饮用水水源保护区的水源地进行生产经营、开发建设和其他活动的，", .means, "采取", "有效的污染防治措施", "做好水质保护工作"⟩
theorem rule_004236776583_24 (e : Evidence) :
    review check_004236776583_24 e = .met ↔ fulfilled check_004236776583_24 e :=
  met_iff check_004236776583_24 e
example : tests check_004236776583_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
