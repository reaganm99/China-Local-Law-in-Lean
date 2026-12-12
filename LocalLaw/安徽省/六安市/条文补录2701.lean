import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十八条（节选）　发展改革、自然资源和规划、生态环境、住房和城乡建设等工程项目审批主管部门应当按照国家规定，分类制定审批流程图，
遵照依据核对
-/
def check_48e94eece620_18 : Rule := ⟨"发展改革、自然资源和规划、生态环境、住房和城乡建设等工程项目审批主管部门", .source, "按照", "国家规定", "分类制定审批流程图"⟩
theorem rule_48e94eece620_18 (e : Evidence) :
    review check_48e94eece620_18 e = .met ↔ fulfilled check_48e94eece620_18 e :=
  met_iff check_48e94eece620_18 e
example : tests check_48e94eece620_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第三十条（节选）　物业服务第三方评估机构应当依照法律、法规规定和合同约定提供专业服务，
遵照依据核对
-/
def check_f884e4c798b8_30 : Rule := ⟨"物业服务第三方评估机构", .source, "依照", "法律、法规规定和合同约定", "提供专业服务"⟩
theorem rule_f884e4c798b8_30 (e : Evidence) :
    review check_f884e4c798b8_30 e = .met ↔ fulfilled check_f884e4c798b8_30 e :=
  met_iff check_f884e4c798b8_30 e
example : tests check_f884e4c798b8_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第八条（节选）　县级以上人民政府应当按照国家《饮用水水源保护区划分技术规范》，提出饮用水水源保护区划定方案，
遵照依据核对
-/
def check_6db625576631_8 : Rule := ⟨"县级以上人民政府", .source, "按照", "国家《饮用水水源保护区划分技术规范》", "提出饮用水水源保护区划定方案"⟩
theorem rule_6db625576631_8 (e : Evidence) :
    review check_6db625576631_8 e = .met ↔ fulfilled check_6db625576631_8 e :=
  met_iff check_6db625576631_8 e
example : tests check_6db625576631_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
