import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第九条（节选）　对单位和个人投诉、举报的违反市容环卫管理的行为，有关部门应当依法进行处理。
依法履行事项核对
-/
def check_de15729894bf_9 : Rule := ⟨"对单位和个人投诉、举报的违反市容环卫管理的行为，", "有关部门", .duty, "进行处理"⟩
theorem rule_de15729894bf_9 (e : Evidence) :
    review check_de15729894bf_9 e = .confirmed ↔ verified check_de15729894bf_9 e :=
  verified_iff check_de15729894bf_9 e
example : tests check_de15729894bf_9 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第二十五条（节选）　妇女联合会应当依法依章程为妇女提供咨询解答、法律援助、紧急解困、心理疏导等服务。
依法履行事项核对
-/
def check_d1d6580b7926_25 : Rule := ⟨"", "妇女联合会", .duty, "依章程为妇女提供咨询解答、法律援助、紧急解困、心理疏导等服务"⟩
theorem rule_d1d6580b7926_25 (e : Evidence) :
    review check_d1d6580b7926_25 e = .confirmed ↔ verified check_d1d6580b7926_25 e :=
  verified_iff check_d1d6580b7926_25 e
example : tests check_d1d6580b7926_25 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第七条（节选）　市人民政府、相关政府和有关部门应当依法有序推进人工智能等技术在监测预警、污染溯源、蓝藻防控、生态修复等领域中的应用，提高阳澄湖水源水质保护的科学技术水平。
依法履行事项核对
-/
def check_82c769c05924_7 : Rule := ⟨"", "市人民政府、相关政府和有关部门", .duty, "有序推进人工智能等技术在监测预警、污染溯源、蓝藻防控、生态修复等领域中的应用，提高阳澄湖水源水质保护的科学技术水平"⟩
theorem rule_82c769c05924_7 (e : Evidence) :
    review check_82c769c05924_7 e = .confirmed ↔ verified check_82c769c05924_7 e :=
  verified_iff check_82c769c05924_7 e
example : tests check_82c769c05924_7 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
