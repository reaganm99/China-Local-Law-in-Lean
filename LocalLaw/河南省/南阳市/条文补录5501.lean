import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第十六条（节选）　教育、司法行政、人力资源社会保障、市场监管等部门应当依法引进和培育法律服务、知识产权、战略咨询、人力资源、职业技术培训、数据分析等第三方服务机构，为市场主体在法律、知识产权、创业、政策、人才、管理等方面提供优质服务。
依法履行事项核对
-/
def check_17ce3eecf48b_16 : Rule := ⟨"", "教育、司法行政、人力资源社会保障、市场监管等部门", .duty, "引进和培育法律服务、知识产权、战略咨询、人力资源、职业技术培训、数据分析等第三方服务机构，为市场主体在法律、知识产权、创业、政策、人才、管理等方面提供优质服务"⟩
theorem rule_17ce3eecf48b_16 (e : Evidence) :
    review check_17ce3eecf48b_16 e = .confirmed ↔ verified check_17ce3eecf48b_16 e :=
  verified_iff check_17ce3eecf48b_16 e
example : tests check_17ce3eecf48b_16 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
