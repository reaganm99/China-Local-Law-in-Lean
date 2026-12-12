import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第七十一条（节选）　因撤销行政许可给当事人合法权益造成损失的，由做出行政许可的城乡规划主管部门依法给予赔偿。
依法办理主体核对
-/
def check_9bed9089730c_71 : Rule := ⟨"因撤销行政许可给当事人合法权益造成损失的，", "做出行政许可的城乡规划主管部门", .assigned, "给予赔偿"⟩
theorem rule_9bed9089730c_71 (e : Evidence) :
    review check_9bed9089730c_71 e = .confirmed ↔ verified check_9bed9089730c_71 e :=
  verified_iff check_9bed9089730c_71 e
example : tests check_9bed9089730c_71 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第十八条（节选）　市、县、乡级人民政府及相关部门应当依法严格做好水源保护、自来水生产、安全供水全过程监管，保障饮用水安全。
依法履行事项核对
-/
def check_6106e8ddad70_18 : Rule := ⟨"", "市、县、乡级人民政府及相关部门", .duty, "严格做好水源保护、自来水生产、安全供水全过程监管，保障饮用水安全"⟩
theorem rule_6106e8ddad70_18 (e : Evidence) :
    review check_6106e8ddad70_18 e = .confirmed ↔ verified check_6106e8ddad70_18 e :=
  verified_iff check_6106e8ddad70_18 e
example : tests check_6106e8ddad70_18 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
