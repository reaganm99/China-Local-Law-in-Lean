import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十七条（节选）　（二）因矿产资源开发造成山体破坏的，开发企业应当依法承担生态环境治理修复和损害赔偿责任；
依法履行事项核对
-/
def check_0373655375c3_47 : Rule := ⟨"（二）因矿产资源开发造成山体破坏的，", "开发企业", .duty, "承担生态环境治理修复和损害赔偿责任"⟩
theorem rule_0373655375c3_47 (e : Evidence) :
    review check_0373655375c3_47 e = .confirmed ↔ verified check_0373655375c3_47 e :=
  verified_iff check_0373655375c3_47 e
example : tests check_0373655375c3_47 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
