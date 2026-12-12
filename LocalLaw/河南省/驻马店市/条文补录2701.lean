import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第九条（节选）　中小学校、幼儿园专项规划应当按照国家和省有关规定，综合考虑规划居住人口容量、现有教育资源、城镇化进程、多样性需求和服务半径等因素，
遵照依据核对
-/
def check_2e9d104412a2_9 : Rule := ⟨"中小学校、幼儿园专项规划", .source, "按照", "国家和省有关规定", "综合考虑规划居住人口容量、现有教育资源、城镇化进程、多样性需求和服务半径等因素"⟩
theorem rule_2e9d104412a2_9 (e : Evidence) :
    review check_2e9d104412a2_9 e = .met ↔ fulfilled check_2e9d104412a2_9 e :=
  met_iff check_2e9d104412a2_9 e
example : tests check_2e9d104412a2_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第十四条（节选）　市、县人民政府应当结合城市道路建设情况，发展大运量快速公共汽车客运系统。
结合情形核对
-/
def check_a33f5a33cc2b_14 : Rule := ⟨"市、县人民政府", .circumstance, "结合", "城市道路建设情况", "发展大运量快速公共汽车客运系统"⟩
theorem rule_a33f5a33cc2b_14 (e : Evidence) :
    review check_a33f5a33cc2b_14 e = .met ↔ fulfilled check_a33f5a33cc2b_14 e :=
  met_iff check_a33f5a33cc2b_14 e
example : tests check_a33f5a33cc2b_14 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第十条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，
遵照依据核对
-/
def check_814908832c88_10 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护污染物排放自动监测设备"⟩
theorem rule_814908832c88_10 (e : Evidence) :
    review check_814908832c88_10 e = .met ↔ fulfilled check_814908832c88_10 e :=
  met_iff check_814908832c88_10 e
example : tests check_814908832c88_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第十四条（节选）　市、县（区）人民政府应当按照集约、集聚、环保的要求，科学合理规划工业布局。
遵照依据核对
-/
def check_814908832c88_14 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "集约、集聚、环保的要求", "科学合理规划工业布局"⟩
theorem rule_814908832c88_14 (e : Evidence) :
    review check_814908832c88_14 e = .met ↔ fulfilled check_814908832c88_14 e :=
  met_iff check_814908832c88_14 e
example : tests check_814908832c88_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第十五条（节选）　供水、供电、供气、供热、银行、邮政、通信等提供公共服务的经营者应当根据服务范围和规模，合理布局服务网点，
遵照依据核对
-/
def check_106b3a7d4343_15 : Rule := ⟨"供水、供电、供气、供热、银行、邮政、通信等提供公共服务的经营者", .source, "根据", "服务范围和规模", "合理布局服务网点"⟩
theorem rule_106b3a7d4343_15 (e : Evidence) :
    review check_106b3a7d4343_15 e = .met ↔ fulfilled check_106b3a7d4343_15 e :=
  met_iff check_106b3a7d4343_15 e
example : tests check_106b3a7d4343_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第二十七条（节选）　燃气主管、市场监管等部门和单位应当根据各自职责，对燃气经营活动进行安全监督检查，
遵照依据核对
-/
def check_7a125f218c58_27 : Rule := ⟨"燃气主管、市场监管等部门和单位", .source, "根据", "各自职责", "对燃气经营活动进行安全监督检查"⟩
theorem rule_7a125f218c58_27 (e : Evidence) :
    review check_7a125f218c58_27 e = .met ↔ fulfilled check_7a125f218c58_27 e :=
  met_iff check_7a125f218c58_27 e
example : tests check_7a125f218c58_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第十八条（节选）　学校、幼儿园、医院、车站、商场、体育场馆、展览馆、公园等公众聚集场所使用的电梯、其他场所使用频次较高的电梯以及自办理使用登记之日起使用年限超过十五年的电梯，使用单位和维护保养单位应当根据电梯运行的实际状况，增加维护保养频次和维护保养项目，
遵照依据核对
-/
def check_a070b3695fb3_18 : Rule := ⟨"学校、幼儿园、医院、车站、商场、体育场馆、展览馆、公园等公众聚集场所使用的电梯、其他场所使用频次较高的电梯以及自办理使用登记之日起使用年限超过十五年的电梯，使用单位和维护保养单位", .source, "根据", "电梯运行的实际状况", "增加维护保养频次和维护保养项目"⟩
theorem rule_a070b3695fb3_18 (e : Evidence) :
    review check_a070b3695fb3_18 e = .met ↔ fulfilled check_a070b3695fb3_18 e :=
  met_iff check_a070b3695fb3_18 e
example : tests check_a070b3695fb3_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
