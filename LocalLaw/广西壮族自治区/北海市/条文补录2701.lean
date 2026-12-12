import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十条（节选）　从事机动车辆清洗、维修等经营活动的单位和个人，应当采取有效措施，防止废水、废油影响经营场地周围市容和环境卫生。
明示途径核对
-/
def check_1a2c3b94b74e_30 : Rule := ⟨"从事机动车辆清洗、维修等经营活动的单位和个人，", .means, "采取", "有效措施", "防止废水、废油影响经营场地周围市容和环境卫生"⟩
theorem rule_1a2c3b94b74e_30 (e : Evidence) :
    review check_1a2c3b94b74e_30 e = .met ↔ fulfilled check_1a2c3b94b74e_30 e :=
  met_iff check_1a2c3b94b74e_30 e
example : tests check_1a2c3b94b74e_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十五条（节选）　探矿权人、采矿权人应当按照规定填报矿产资源勘查开采年度信息并按要求公示，
遵照依据核对
-/
def check_acc68d3d4573_15 : Rule := ⟨"探矿权人、采矿权人", .source, "按照", "规定填报矿产资源勘查开采年度信息并按要求", "公示"⟩
theorem rule_acc68d3d4573_15 (e : Evidence) :
    review check_acc68d3d4573_15 e = .met ↔ fulfilled check_acc68d3d4573_15 e :=
  met_iff check_acc68d3d4573_15 e
example : tests check_acc68d3d4573_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第六十七条（节选）　对地方性法规、规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_321b9ca12ad7_67 : Rule := ⟨"对地方性法规、规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_321b9ca12ad7_67 (e : Evidence) :
    review check_321b9ca12ad7_67 e = .met ↔ fulfilled check_321b9ca12ad7_67 e :=
  met_iff check_321b9ca12ad7_67 e
example : tests check_321b9ca12ad7_67 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第九条（节选）　网格员数量应当与网格人口、地域面积、网格内单位数量相匹配。
匹配关系核对
-/
def check_bd1c3c02e585_9 : Rule := ⟨"网格员数量", .relation, "与", "网格人口、地域面积、网格内单位数量", "相匹配"⟩
theorem rule_bd1c3c02e585_9 (e : Evidence) :
    review check_bd1c3c02e585_9 e = .met ↔ fulfilled check_bd1c3c02e585_9 e :=
  met_iff check_bd1c3c02e585_9 e
example : tests check_bd1c3c02e585_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十三条（节选）　对受众较为广泛、活态传承基础较好的代表性项目，应当通过培养后继人才、提供必要场所和资金、加强宣传推广等方式，实行传承性保护。
明示途径核对
-/
def check_167d3175d0d2_13 : Rule := ⟨"对受众较为广泛、活态传承基础较好的代表性项目，", .means, "通过", "培养后继人才、提供必要场所和资金、加强宣传推广等方式", "实行传承性保护"⟩
theorem rule_167d3175d0d2_13 (e : Evidence) :
    review check_167d3175d0d2_13 e = .met ↔ fulfilled check_167d3175d0d2_13 e :=
  met_iff check_167d3175d0d2_13 e
example : tests check_167d3175d0d2_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
