import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十一条（节选）　各级人民政府应当采取措施，开展农业科学普及工作，
明示途径核对
-/
def check_0abd633ae6c7_31 : Rule := ⟨"各级人民政府", .means, "采取", "措施", "开展农业科学普及工作"⟩
theorem rule_0abd633ae6c7_31 (e : Evidence) :
    review check_0abd633ae6c7_31 e = .met ↔ fulfilled check_0abd633ae6c7_31 e :=
  met_iff check_0abd633ae6c7_31 e
example : tests check_0abd633ae6c7_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第七十一条（节选）　各级人民政府应当采取措施，建立完善农村低收入人口和欠发达地区帮扶长效机制，
明示途径核对
-/
def check_0abd633ae6c7_71 : Rule := ⟨"各级人民政府", .means, "采取", "措施", "建立完善农村低收入人口和欠发达地区帮扶长效机制"⟩
theorem rule_0abd633ae6c7_71 (e : Evidence) :
    review check_0abd633ae6c7_71 e = .met ↔ fulfilled check_0abd633ae6c7_71 e :=
  met_iff check_0abd633ae6c7_71 e
example : tests check_0abd633ae6c7_71 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十八条（节选）　乡村各类建设应当按照村庄规划确定的近期建设方案，
遵照依据核对
-/
def check_0506156c8070_48 : Rule := ⟨"乡村各类建设", .source, "按照", "村庄规划", "确定的近期建设方案"⟩
theorem rule_0506156c8070_48 (e : Evidence) :
    review check_0506156c8070_48 e = .met ↔ fulfilled check_0506156c8070_48 e :=
  met_iff check_0506156c8070_48 e
example : tests check_0506156c8070_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十一条（节选）　义务教育阶段学校应当按照国家有关学校卫生工作的要求，完善卫生设施，
遵照依据核对
-/
def check_ef1d1c65a24d_11 : Rule := ⟨"义务教育阶段学校", .source, "按照", "国家有关学校卫生工作的要求", "完善卫生设施"⟩
theorem rule_ef1d1c65a24d_11 (e : Evidence) :
    review check_ef1d1c65a24d_11 e = .met ↔ fulfilled check_ef1d1c65a24d_11 e :=
  met_iff check_ef1d1c65a24d_11 e
example : tests check_ef1d1c65a24d_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十五条（节选）　各级人民政府应当采取措施，保障和改善从事农业技术推广工作的专业科技人员的工作条件和生活条件，
明示途径核对
-/
def check_6397d64f1279_15 : Rule := ⟨"各级人民政府", .means, "采取", "措施", "保障和改善从事农业技术推广工作的专业科技人员的工作条件和生活条件"⟩
theorem rule_6397d64f1279_15 (e : Evidence) :
    review check_6397d64f1279_15 e = .met ↔ fulfilled check_6397d64f1279_15 e :=
  met_iff check_6397d64f1279_15 e
example : tests check_6397d64f1279_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第三十四条（节选）　各级人民政府应当采取措施，完善婚前保健和孕产期保健制度，
明示途径核对
-/
def check_33663d30cb0a_34 : Rule := ⟨"各级人民政府", .means, "采取", "措施", "完善婚前保健和孕产期保健制度"⟩
theorem rule_33663d30cb0a_34 (e : Evidence) :
    review check_33663d30cb0a_34 e = .met ↔ fulfilled check_33663d30cb0a_34 e :=
  met_iff check_33663d30cb0a_34 e
example : tests check_33663d30cb0a_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十六条（节选）　发生干旱灾害，县级以上人民政府防汛抗旱指挥机构应当按照抗旱预案规定的权限，启动抗旱预案，
遵照依据核对
-/
def check_3c0ff846b905_16 : Rule := ⟨"发生干旱灾害，县级以上人民政府防汛抗旱指挥机构", .source, "按照", "抗旱预案规定的权限", "启动抗旱预案"⟩
theorem rule_3c0ff846b905_16 (e : Evidence) :
    review check_3c0ff846b905_16 e = .met ↔ fulfilled check_3c0ff846b905_16 e :=
  met_iff check_3c0ff846b905_16 e
example : tests check_3c0ff846b905_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第九条（节选）　预防未成年人犯罪应当根据未成年人不同年龄的生理、心理特点，对未成年人加强社会主义核心价值观教育，
遵照依据核对
-/
def check_7fb4ee274020_9 : Rule := ⟨"预防未成年人犯罪", .source, "根据", "未成年人不同年龄的生理、心理特点", "对未成年人加强社会主义核心价值观教育"⟩
theorem rule_7fb4ee274020_9 (e : Evidence) :
    review check_7fb4ee274020_9 e = .met ↔ fulfilled check_7fb4ee274020_9 e :=
  met_iff check_7fb4ee274020_9 e
example : tests check_7fb4ee274020_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二十二条（节选）　发现有吸烟、饮酒、沉迷网络、赌博等不良行为的，还应当通过限制其开支等方式加强管教。
明示途径核对
-/
def check_7fb4ee274020_22 : Rule := ⟨"发现有吸烟、饮酒、沉迷网络、赌博等不良行为的，还", .means, "通过", "限制其开支等方式", "加强管教"⟩
theorem rule_7fb4ee274020_22 (e : Evidence) :
    review check_7fb4ee274020_22 e = .met ↔ fulfilled check_7fb4ee274020_22 e :=
  met_iff check_7fb4ee274020_22 e
example : tests check_7fb4ee274020_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第十七条（节选）　高速公路管理机构应当按照国家和自治区有关规定收集、汇总高速公路损毁及交通流量等信息，
遵照依据核对
-/
def check_a940fc36abe8_17 : Rule := ⟨"高速公路管理机构", .source, "按照", "国家和自治区有关规定", "收集、汇总高速公路损毁及交通流量等信息"⟩
theorem rule_a940fc36abe8_17 (e : Evidence) :
    review check_a940fc36abe8_17 e = .met ↔ fulfilled check_a940fc36abe8_17 e :=
  met_iff check_a940fc36abe8_17 e
example : tests check_a940fc36abe8_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
