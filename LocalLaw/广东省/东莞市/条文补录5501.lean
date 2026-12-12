import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第二十三条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，起草单位应当依法举行论证会、听证会或者以其他方式公开听取意见，并向制定机关作出书面说明。
依法履行事项核对
-/
def check_77da23ff9927_23 : Rule := ⟨"拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，", "起草单位", .duty, "举行论证会、听证会或者以其他方式公开听取意见，并向制定机关作出书面说明"⟩
theorem rule_77da23ff9927_23 (e : Evidence) :
    review check_77da23ff9927_23 e = .confirmed ↔ verified check_77da23ff9927_23 e :=
  verified_iff check_77da23ff9927_23 e
example : tests check_77da23ff9927_23 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十四条（节选）　房屋所占土地归国家所有的，由市人民政府依法作出处理决定。
依法办理主体核对
-/
def check_6f9e7ad19338_24 : Rule := ⟨"房屋所占土地归国家所有的，", "市人民政府", .assigned, "作出处理决定"⟩
theorem rule_6f9e7ad19338_24 (e : Evidence) :
    review check_6f9e7ad19338_24 e = .confirmed ↔ verified check_6f9e7ad19338_24 e :=
  verified_iff check_6f9e7ad19338_24 e
example : tests check_6f9e7ad19338_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
