import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第三十一条（节选）　自然资源和规划、生态环境、住房城乡建设、城市管理、水利等主管部门应当依法制止城乡建设和管理中的不文明行为，及时查处破坏市容环境、违法建设、损坏公共设施、损毁绿地、污染生态环境、影响河道整洁等违法行为。
依法履行事项核对
-/
def check_73eaa93fea6d_31 : Rule := ⟨"", "自然资源和规划、生态环境、住房城乡建设、城市管理、水利等主管部门", .duty, "制止城乡建设和管理中的不文明行为，及时查处破坏市容环境、违法建设、损坏公共设施、损毁绿地、污染生态环境、影响河道整洁等违法行为"⟩
theorem rule_73eaa93fea6d_31 (e : Evidence) :
    review check_73eaa93fea6d_31 e = .confirmed ↔ verified check_73eaa93fea6d_31 e :=
  verified_iff check_73eaa93fea6d_31 e
example : tests check_73eaa93fea6d_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
