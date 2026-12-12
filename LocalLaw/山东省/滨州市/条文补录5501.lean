import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第四十一条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，按照规定的方式、时间和地点，将生活垃圾分类投放至指定地点或者指定收集容器、设施。
依法履行事项核对
-/
def check_2db1b8a357d7_41 : Rule := ⟨"", "产生生活垃圾的单位、家庭和个人", .duty, "履行生活垃圾源头减量和分类投放义务，按照规定的方式、时间和地点，将生活垃圾分类投放至指定地点或者指定收集容器、设施"⟩
theorem rule_2db1b8a357d7_41 (e : Evidence) :
    review check_2db1b8a357d7_41 e = .confirmed ↔ verified check_2db1b8a357d7_41 e :=
  verified_iff check_2db1b8a357d7_41 e
example : tests check_2db1b8a357d7_41 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十八条（节选）　国家机关、企事业单位和社会组织应当依法对本单位在文明行为方面表现特别突出的工作人员予以表彰奖励。
依法履行事项核对
-/
def check_381d90849260_28 : Rule := ⟨"", "国家机关、企事业单位和社会组织", .duty, "对本单位在文明行为方面表现特别突出的工作人员予以表彰奖励"⟩
theorem rule_381d90849260_28 (e : Evidence) :
    review check_381d90849260_28 e = .confirmed ↔ verified check_381d90849260_28 e :=
  verified_iff check_381d90849260_28 e
example : tests check_381d90849260_28 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
