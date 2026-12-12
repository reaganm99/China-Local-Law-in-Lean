import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第五条（节选）　市人民政府设立苏州国家历史文化名城保护议事协调机构，负责保护工作的统筹、指导、协调、监督，履行下列具体职责：（一）研究保护、管理和利用的重大政策措施；（二）审查相关保护规划；
列举前两项归类核对
-/
def check_f0485f73fb01_5 : Rule :=
  ⟨"市人民政府设立苏州国家历史文化名城保护议事协调机构，负责保护工作的统筹、指导、协调、监督，履行下列具体职责", .member, "研究保护、管理和利用的重大政策措施", "审查相关保护规划"⟩
theorem rule_f0485f73fb01_5 (e : Evidence) (i : Position) :
    review check_f0485f73fb01_5 e i = .listed ↔
    e.applies check_f0485f73fb01_5 i (words check_f0485f73fb01_5 i) = .yes ∧
    e.fact check_f0485f73fb01_5 i (words check_f0485f73fb01_5 i) = .yes :=
  positive_iff check_f0485f73fb01_5 e i
example : tests check_f0485f73fb01_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第四条（节选）　其主要职责是：（一）对古树名木进行调查登记，建立档案，设立标志；（二）制定古树名木养护、管理方案，落实管护责任单位或者责任人，开展业务培训和技术指导；
列举前两项归类核对
-/
def check_1df5fb211bee_4 : Rule :=
  ⟨"其主要职责是", .member, "对古树名木进行调查登记，建立档案，设立标志", "制定古树名木养护、管理方案，落实管护责任单位或者责任人，开展业务培训和技术指导"⟩
theorem rule_1df5fb211bee_4 (e : Evidence) (i : Position) :
    review check_1df5fb211bee_4 e i = .listed ↔
    e.applies check_1df5fb211bee_4 i (words check_1df5fb211bee_4 i) = .yes ∧
    e.fact check_1df5fb211bee_4 i (words check_1df5fb211bee_4 i) = .yes :=
  positive_iff check_1df5fb211bee_4 e i
example : tests check_1df5fb211bee_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第四条（节选）　本条例所称地名包括：（一）自然地理实体地名，即山、河、湖、岛、泉等名称；（二）行政区域地名，即市、县级市（区）、镇（街道）等行政区划名称，以及社区、建制村等区域名称；
列举前两项归类核对
-/
def check_6990b51241d3_4 : Rule :=
  ⟨"本条例所称地名包括", .member, "自然地理实体地名，即山、河、湖、岛、泉等名称", "行政区域地名，即市、县级市（区）、镇（街道）等行政区划名称，以及社区、建制村等区域名称"⟩
theorem rule_6990b51241d3_4 (e : Evidence) (i : Position) :
    review check_6990b51241d3_4 e i = .listed ↔
    e.applies check_6990b51241d3_4 i (words check_6990b51241d3_4 i) = .yes ∧
    e.fact check_6990b51241d3_4 i (words check_6990b51241d3_4 i) = .yes :=
  positive_iff check_6990b51241d3_4 e i
example : tests check_6990b51241d3_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第十六条（节选）　本市大运河文化遗产包括：（一）山塘河、胥江、上塘河、平江河、环城河、古运河、江南运河等世界文化遗产河道；（二）盘门、宝带桥、山塘历史文化街区（含虎丘云岩寺塔）、平江历史文化街区（含全晋会馆）、吴江古纤道等世界文化遗产点；
列举前两项归类核对
-/
def check_f080900bd144_16 : Rule :=
  ⟨"本市大运河文化遗产包括", .member, "山塘河、胥江、上塘河、平江河、环城河、古运河、江南运河等世界文化遗产河道", "盘门、宝带桥、山塘历史文化街区（含虎丘云岩寺塔）、平江历史文化街区（含全晋会馆）、吴江古纤道等世界文化遗产点"⟩
theorem rule_f080900bd144_16 (e : Evidence) (i : Position) :
    review check_f080900bd144_16 e i = .listed ↔
    e.applies check_f080900bd144_16 i (words check_f080900bd144_16 i) = .yes ∧
    e.fact check_f080900bd144_16 i (words check_f080900bd144_16 i) = .yes :=
  positive_iff check_f080900bd144_16 e i
example : tests check_f080900bd144_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第十一条（节选）　教育督导包括下列内容：（一）对本级人民政府有关部门和下级人民政府贯彻党和国家的教育方针、政策，坚持社会主义办学方向，落实相关法律、法规、规章以及履行教育职责的督导；（二）对本行政区域内所管辖的各级各类学校和其他教育机构党的建设、依法依规办学、践行社会主义核心价值观、落实德智体美劳全面发展培养要求、实施素质教育的督导；
列举前两项归类核对
-/
def check_841d0bc83b42_11 : Rule :=
  ⟨"教育督导包括下列内容", .member, "对本级人民政府有关部门和下级人民政府贯彻党和国家的教育方针、政策，坚持社会主义办学方向，落实相关法律、法规、规章以及履行教育职责的督导", "对本行政区域内所管辖的各级各类学校和其他教育机构党的建设、依法依规办学、践行社会主义核心价值观、落实德智体美劳全面发展培养要求、实施素质教育的督导"⟩
theorem rule_841d0bc83b42_11 (e : Evidence) (i : Position) :
    review check_841d0bc83b42_11 e i = .listed ↔
    e.applies check_841d0bc83b42_11 i (words check_841d0bc83b42_11 i) = .yes ∧
    e.fact check_841d0bc83b42_11 i (words check_841d0bc83b42_11 i) = .yes :=
  positive_iff check_841d0bc83b42_11 e i
example : tests check_841d0bc83b42_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第四条（节选）　市和县级市（区）人民政府领导本行政区域内的献血工作，组织、协调有关部门和单位共同做好献血工作，并履行下列主要职责：（一）制定年度献血计划；（二）保障献血工作经费；
列举前两项归类核对
-/
def check_c99da1dd989b_4 : Rule :=
  ⟨"市和县级市（区）人民政府领导本行政区域内的献血工作，组织、协调有关部门和单位共同做好献血工作，并履行下列主要职责", .member, "制定年度献血计划", "保障献血工作经费"⟩
theorem rule_c99da1dd989b_4 (e : Evidence) (i : Position) :
    review check_c99da1dd989b_4 e i = .listed ↔
    e.applies check_c99da1dd989b_4 i (words check_c99da1dd989b_4 i) = .yes ∧
    e.fact check_c99da1dd989b_4 i (words check_c99da1dd989b_4 i) = .yes :=
  positive_iff check_c99da1dd989b_4 e i
example : tests check_c99da1dd989b_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第十九条（节选）　地铁、轻轨在建和建成线路的控制保护区范围是：（一）地下车站和隧道结构外边线外侧五十米内，其中过湖隧道结构外边线外侧一百米内；（二）地面和高架车站、地面和高架线路结构外边线外侧三十米内；
列举前两项归类核对
-/
def check_b805f67a0e0e_19 : Rule :=
  ⟨"地铁、轻轨在建和建成线路的控制保护区范围是", .member, "地下车站和隧道结构外边线外侧五十米内，其中过湖隧道结构外边线外侧一百米内", "地面和高架车站、地面和高架线路结构外边线外侧三十米内"⟩
theorem rule_b805f67a0e0e_19 (e : Evidence) (i : Position) :
    review check_b805f67a0e0e_19 e i = .listed ↔
    e.applies check_b805f67a0e0e_19 i (words check_b805f67a0e0e_19 i) = .yes ∧
    e.fact check_b805f67a0e0e_19 i (words check_b805f67a0e0e_19 i) = .yes :=
  positive_iff check_b805f67a0e0e_19 e i
example : tests check_b805f67a0e0e_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第二十条（节选）　有轨电车的控制保护区范围是：（一）以地面线路中线为基线，每侧宽度三十米内；（二）地下车站和隧道结构外边线外侧五十米内，其中过湖隧道结构外边线外侧一百米内；
列举前两项归类核对
-/
def check_b805f67a0e0e_20 : Rule :=
  ⟨"有轨电车的控制保护区范围是", .member, "以地面线路中线为基线，每侧宽度三十米内", "地下车站和隧道结构外边线外侧五十米内，其中过湖隧道结构外边线外侧一百米内"⟩
theorem rule_b805f67a0e0e_20 (e : Evidence) (i : Position) :
    review check_b805f67a0e0e_20 e i = .listed ↔
    e.applies check_b805f67a0e0e_20 i (words check_b805f67a0e0e_20 i) = .yes ∧
    e.fact check_b805f67a0e0e_20 i (words check_b805f67a0e0e_20 i) = .yes :=
  positive_iff check_b805f67a0e0e_20 e i
example : tests check_b805f67a0e0e_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
