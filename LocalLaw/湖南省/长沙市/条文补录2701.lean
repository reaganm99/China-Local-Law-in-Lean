import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十四条（节选）　风景名胜区内宗教场所的修缮，应当按照风景名胜区的规划和国家规定执行，
遵照依据核对
-/
def check_b07c18552faf_14 : Rule := ⟨"风景名胜区内宗教场所的修缮，", .source, "按照", "风景名胜区的规划和国家规定", "执行"⟩
theorem rule_b07c18552faf_14 (e : Evidence) :
    review check_b07c18552faf_14 e = .met ↔ fulfilled check_b07c18552faf_14 e :=
  met_iff check_b07c18552faf_14 e
example : tests check_b07c18552faf_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十五条（节选）　在历史文化风貌保护区内设置户外广告等设施，应当与历史文化风貌保护区的环境、景观相协调。
协调关系核对
-/
def check_8cd18d6a2722_15 : Rule := ⟨"在历史文化风貌保护区内设置户外广告等设施，", .relation, "与", "历史文化风貌保护区的环境、景观", "相协调"⟩
theorem rule_8cd18d6a2722_15 (e : Evidence) :
    review check_8cd18d6a2722_15 e = .met ↔ fulfilled check_8cd18d6a2722_15 e :=
  met_iff check_8cd18d6a2722_15 e
example : tests check_8cd18d6a2722_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十五条（节选）　文物保护单位辟为参观游览场所的，应当采取有效的保护措施，保证文物的完整与安全。
明示途径核对
-/
def check_8cd18d6a2722_25 : Rule := ⟨"文物保护单位辟为参观游览场所的，", .means, "采取", "有效的保护措施", "保证文物的完整与安全"⟩
theorem rule_8cd18d6a2722_25 (e : Evidence) :
    review check_8cd18d6a2722_25 e = .met ↔ fulfilled check_8cd18d6a2722_25 e :=
  met_iff check_8cd18d6a2722_25 e
example : tests check_8cd18d6a2722_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第九条（节选）　分散开发建设的住宅，必须按照批准的详细规划解决中小学校、幼儿园的增容。
遵照依据核对
-/
def check_d68ae3c5c176_9 : Rule := ⟨"分散开发建设的住宅，", .source, "按照", "批准的详细规划", "解决中小学校、幼儿园的增容"⟩
theorem rule_d68ae3c5c176_9 (e : Evidence) :
    review check_d68ae3c5c176_9 e = .met ↔ fulfilled check_d68ae3c5c176_9 e :=
  met_iff check_d68ae3c5c176_9 e
example : tests check_d68ae3c5c176_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第八条（节选）　城市公共客运发展规划应当与经济发展、城市建设、环境保护和人民生活水平相适应，
适应关系核对
-/
def check_186f49e2f736_8 : Rule := ⟨"城市公共客运发展规划", .relation, "与", "经济发展、城市建设、环境保护和人民生活水平", "相适应"⟩
theorem rule_186f49e2f736_8 (e : Evidence) :
    review check_186f49e2f736_8 e = .met ↔ fulfilled check_186f49e2f736_8 e :=
  met_iff check_186f49e2f736_8 e
example : tests check_186f49e2f736_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第十条（节选）　城市公共客运发展规划在报批前，应当采取论证会、听证会等形式，广泛征求社会各方面的意见。
明示途径核对
-/
def check_186f49e2f736_10 : Rule := ⟨"城市公共客运发展规划在报批前，", .means, "采取", "论证会、听证会等形式", "广泛征求社会各方面的意见"⟩
theorem rule_186f49e2f736_10 (e : Evidence) :
    review check_186f49e2f736_10 e = .met ↔ fulfilled check_186f49e2f736_10 e :=
  met_iff check_186f49e2f736_10 e
example : tests check_186f49e2f736_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第四十二条（节选）　活动组织单位应当采取有效措施保护周边的景观和环境，
明示途径核对
-/
def check_23dc8af0ed94_42 : Rule := ⟨"活动组织单位", .means, "采取", "有效措施", "保护周边的景观和环境"⟩
theorem rule_23dc8af0ed94_42 (e : Evidence) :
    review check_23dc8af0ed94_42 e = .met ↔ fulfilled check_23dc8af0ed94_42 e :=
  met_iff check_23dc8af0ed94_42 e
example : tests check_23dc8af0ed94_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十一条（节选）　居（村）民委员会、业主委员会等公民自治组织应当通过民主方式制定居民公约、村民公约和业主公约，
明示途径核对
-/
def check_e183ce488332_31 : Rule := ⟨"居（村）民委员会、业主委员会等公民自治组织", .means, "通过", "民主方式", "制定居民公约、村民公约和业主公约"⟩
theorem rule_e183ce488332_31 (e : Evidence) :
    review check_e183ce488332_31 e = .met ↔ fulfilled check_e183ce488332_31 e :=
  met_iff check_e183ce488332_31 e
example : tests check_e183ce488332_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十九条（节选）　在饮用水水源保护区内应当采取措施保护水源涵养林、湿地；
明示途径核对
-/
def check_4f541893adba_39 : Rule := ⟨"在饮用水水源保护区内", .means, "采取", "措施", "保护水源涵养林、湿地"⟩
theorem rule_4f541893adba_39 (e : Evidence) :
    review check_4f541893adba_39 e = .met ↔ fulfilled check_4f541893adba_39 e :=
  met_iff check_4f541893adba_39 e
example : tests check_4f541893adba_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第四十二条（节选）　燃气主管部门以及其他有关部门和单位应当根据各自职责，对燃气经营、燃气使用的安全状况等进行监督检查，
遵照依据核对
-/
def check_a17f0c8551a5_42 : Rule := ⟨"燃气主管部门以及其他有关部门和单位", .source, "根据", "各自职责", "对燃气经营、燃气使用的安全状况等进行监督检查"⟩
theorem rule_a17f0c8551a5_42 (e : Evidence) :
    review check_a17f0c8551a5_42 e = .met ↔ fulfilled check_a17f0c8551a5_42 e :=
  met_iff check_a17f0c8551a5_42 e
example : tests check_a17f0c8551a5_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十三条（节选）　市、县（市、区）人民政府及工业和信息化等相关部门应当按照鼓励创新和发展、确保质量和安全的原则，对自动驾驶汽车领域的新技术、新产业、新业态、新模式实行包容审慎监管。
遵照依据核对
-/
def check_4f34282a3343_13 : Rule := ⟨"市、县（市、区）人民政府及工业和信息化等相关部门", .source, "按照", "鼓励创新和发展、确保质量和安全的原则", "对自动驾驶汽车领域的新技术、新产业、新业态、新模式实行包容审慎监管"⟩
theorem rule_4f34282a3343_13 (e : Evidence) :
    review check_4f34282a3343_13 e = .met ↔ fulfilled check_4f34282a3343_13 e :=
  met_iff check_4f34282a3343_13 e
example : tests check_4f34282a3343_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第二十条（节选）　市、区、县（市）蔬菜行政主管部门应当根据市场需求，为蔬菜基地生产经营者提供生产、销售等信息服务；
遵照依据核对
-/
def check_3da03c6a3dc5_20 : Rule := ⟨"市、区、县（市）蔬菜行政主管部门", .source, "根据", "市场需求", "为蔬菜基地生产经营者提供生产、销售等信息服务"⟩
theorem rule_3da03c6a3dc5_20 (e : Evidence) :
    review check_3da03c6a3dc5_20 e = .met ↔ fulfilled check_3da03c6a3dc5_20 e :=
  met_iff check_3da03c6a3dc5_20 e
example : tests check_3da03c6a3dc5_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十条（节选）　按照轨道交通线网专项规划，市自然资源和规划行政主管部门应当根据轨道交通沿线经济发展、安全运营的需要，将有关用地控制要求按照程序纳入控制性详细规划，
遵照依据核对
-/
def check_22e2bec29548_10 : Rule := ⟨"按照轨道交通线网专项规划，市自然资源和规划行政主管部门", .source, "根据", "轨道交通沿线经济发展、安全运营的需要", "将有关用地控制要求按照程序纳入控制性详细规划"⟩
theorem rule_22e2bec29548_10 (e : Evidence) :
    review check_22e2bec29548_10 e = .met ↔ fulfilled check_22e2bec29548_10 e :=
  met_iff check_22e2bec29548_10 e
example : tests check_22e2bec29548_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十八条（节选）　当轨道交通客流量激增，严重影响运营秩序并可能危及运营安全时，轨道交通运营单位应当采取限制客流量等临时措施，确保运营安全。
明示途径核对
-/
def check_22e2bec29548_68 : Rule := ⟨"当轨道交通客流量激增，严重影响运营秩序并可能危及运营安全时，轨道交通运营单位", .means, "采取", "限制客流量等临时措施", "确保运营安全"⟩
theorem rule_22e2bec29548_68 (e : Evidence) :
    review check_22e2bec29548_68 e = .met ↔ fulfilled check_22e2bec29548_68 e :=
  met_iff check_22e2bec29548_68 e
example : tests check_22e2bec29548_68 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
