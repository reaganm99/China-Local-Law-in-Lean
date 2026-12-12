import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第十四条（节选）　镇人民政府、街道办事处和村（居）民委员会应当按照规划保障公共绿地用地，
遵照依据核对
-/
def check_cea68238e033_14 : Rule := ⟨"镇人民政府、街道办事处和村（居）民委员会", .source, "按照", "规划", "保障公共绿地用地"⟩
theorem rule_cea68238e033_14 (e : Evidence) :
    review check_cea68238e033_14 e = .met ↔ fulfilled check_cea68238e033_14 e :=
  met_iff check_cea68238e033_14 e
example : tests check_cea68238e033_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第三十五条（节选）　行政执法部门对于市场主体容易疏漏的相关事项和问题，应当通过发送提示信函等方式进行提醒，
明示途径核对
-/
def check_86e46b5115c1_35 : Rule := ⟨"行政执法部门对于市场主体容易疏漏的相关事项和问题，", .means, "通过", "发送提示信函等方式", "进行提醒"⟩
theorem rule_86e46b5115c1_35 (e : Evidence) :
    review check_86e46b5115c1_35 e = .met ↔ fulfilled check_86e46b5115c1_35 e :=
  met_iff check_86e46b5115c1_35 e
example : tests check_86e46b5115c1_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第十三条（节选）　在纪念地风貌协调区内进行建设，建设项目的整体风貌应当与纪念地景观和环境相协调。
协调关系核对
-/
def check_82a6b1e7246f_13 : Rule := ⟨"在纪念地风貌协调区内进行建设，建设项目的整体风貌", .relation, "与", "纪念地景观和环境", "相协调"⟩
theorem rule_82a6b1e7246f_13 (e : Evidence) :
    review check_82a6b1e7246f_13 e = .met ↔ fulfilled check_82a6b1e7246f_13 e :=
  met_iff check_82a6b1e7246f_13 e
example : tests check_82a6b1e7246f_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第三十条（节选）　国有不可移动文物的修缮、保养计划和工程设计方案，应当按照国有不可移动文物的级别报相应文物行政部门批准并按照批准内容实施。
遵照依据核对
-/
def check_0cf3cf18efbb_30 : Rule := ⟨"国有不可移动文物的修缮、保养计划和工程设计方案，", .source, "按照", "国有不可移动文物的级别报相应文物行政部门批准并按照批准内容", "实施"⟩
theorem rule_0cf3cf18efbb_30 (e : Evidence) :
    review check_0cf3cf18efbb_30 e = .met ↔ fulfilled check_0cf3cf18efbb_30 e :=
  met_iff check_0cf3cf18efbb_30 e
example : tests check_0cf3cf18efbb_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
