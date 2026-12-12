import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第十九条（节选）　单位和个人可以依法成立殡仪服务机构，按照有关规定从事殡仪服务活动。
依法许可事项核对
-/
def check_dad7e0fe9aa0_19 : Rule := ⟨"", "单位和个人", .permission, "成立殡仪服务机构，按照有关规定从事殡仪服务活动"⟩
theorem rule_dad7e0fe9aa0_19 (e : Evidence) :
    review check_dad7e0fe9aa0_19 e = .confirmed ↔ verified check_dad7e0fe9aa0_19 e :=
  verified_iff check_dad7e0fe9aa0_19 e
example : tests check_dad7e0fe9aa0_19 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第十六条（节选）　因水资源紧缺无法满足正常供水时，经市人民政府批准，市节约用水主管部门可以依法对用水较大的用水户发出限制用水指令。
依法许可事项核对
-/
def check_53638b5fc022_16 : Rule := ⟨"因水资源紧缺无法满足正常供水时，经市人民政府批准，", "市节约用水主管部门", .permission, "对用水较大的用水户发出限制用水指令"⟩
theorem rule_53638b5fc022_16 (e : Evidence) :
    review check_53638b5fc022_16 e = .confirmed ↔ verified check_53638b5fc022_16 e :=
  verified_iff check_53638b5fc022_16 e
example : tests check_53638b5fc022_16 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
