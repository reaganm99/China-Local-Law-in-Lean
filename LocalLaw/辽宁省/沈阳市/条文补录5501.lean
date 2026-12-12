import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二十条（节选）　对历史文化名城保护规划范围内违法建设的并不符合保护规划要求的建筑物、构筑物和其他设施，规划行政部门及有关部门应当依法拆除或者责令改造。
依法履行事项核对
-/
def check_cdd50cb917f6_20 : Rule := ⟨"对历史文化名城保护规划范围内违法建设的并不符合保护规划要求的建筑物、构筑物和其他设施，", "规划行政部门及有关部门", .duty, "拆除或者责令改造"⟩
theorem rule_cdd50cb917f6_20 (e : Evidence) :
    review check_cdd50cb917f6_20 e = .confirmed ↔ verified check_cdd50cb917f6_20 e :=
  verified_iff check_cdd50cb917f6_20 e
example : tests check_cdd50cb917f6_20 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第三十八条（节选）　管理中心违反财政法规的，由市财政部门依法给予行政处罚。
依法办理主体核对
-/
def check_6ea5e7686920_38 : Rule := ⟨"管理中心违反财政法规的，", "市财政部门", .assigned, "给予行政处罚"⟩
theorem rule_6ea5e7686920_38 (e : Evidence) :
    review check_6ea5e7686920_38 e = .confirmed ↔ verified check_6ea5e7686920_38 e :=
  verified_iff check_6ea5e7686920_38 e
example : tests check_6ea5e7686920_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第十五条（节选）　市和区、县（市）人民政府应当依法划定农田水利设施的管理范围和保护范围。
依法履行事项核对
-/
def check_3bf5821a4a0a_15 : Rule := ⟨"", "市和区、县（市）人民政府", .duty, "划定农田水利设施的管理范围和保护范围"⟩
theorem rule_3bf5821a4a0a_15 (e : Evidence) :
    review check_3bf5821a4a0a_15 e = .confirmed ↔ verified check_3bf5821a4a0a_15 e :=
  verified_iff check_3bf5821a4a0a_15 e
example : tests check_3bf5821a4a0a_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第十七条（节选）　邮政企业、快递企业应当依法建立并执行邮件、快件收寄验视制度。
依法履行事项核对
-/
def check_b4208d65eeef_17 : Rule := ⟨"", "邮政企业、快递企业", .duty, "建立并执行邮件、快件收寄验视制度"⟩
theorem rule_b4208d65eeef_17 (e : Evidence) :
    review check_b4208d65eeef_17 e = .confirmed ↔ verified check_b4208d65eeef_17 e :=
  verified_iff check_b4208d65eeef_17 e
example : tests check_b4208d65eeef_17 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
