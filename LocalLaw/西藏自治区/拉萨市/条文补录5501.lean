import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第三十七条（节选）　逾期不改正的，由乡（镇）人民政府依法拆除，拆除费用由违法者承担。
依法办理主体核对
-/
def check_b75d8a82e50c_37 : Rule := ⟨"逾期不改正的，", "乡（镇）人民政府", .assigned, "拆除，拆除费用由违法者承担"⟩
theorem rule_b75d8a82e50c_37 (e : Evidence) :
    review check_b75d8a82e50c_37 e = .confirmed ↔ verified check_b75d8a82e50c_37 e :=
  verified_iff check_b75d8a82e50c_37 e
example : tests check_b75d8a82e50c_37 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第三十条（节选）　发展改革、财政、自然资源、生态环境、住房和城乡建设、水行政、交通运输、城市管理等部门应当依法履职，在建设用地规划、土地出让、建设项目设计、施工图设计审查、建设项目施工、竣工验收备案、运行维护等环节，加强对海绵城市建设的监督管理。
依法履行事项核对
-/
def check_f4b7430b8971_30 : Rule := ⟨"", "发展改革、财政、自然资源、生态环境、住房和城乡建设、水行政、交通运输、城市管理等部门", .duty, "履职，在建设用地规划、土地出让、建设项目设计、施工图设计审查、建设项目施工、竣工验收备案、运行维护等环节，加强对海绵城市建设的监督管理"⟩
theorem rule_f4b7430b8971_30 (e : Evidence) :
    review check_f4b7430b8971_30 e = .confirmed ↔ verified check_f4b7430b8971_30 e :=
  verified_iff check_f4b7430b8971_30 e
example : tests check_f4b7430b8971_30 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第三十九条（节选）　违反文物保护法律法规的，由文物保护行政主管部门依法予以处罚。
依法办理主体核对
-/
def check_f03be32c6508_39 : Rule := ⟨"违反文物保护法律法规的，", "文物保护行政主管部门", .assigned, "予以处罚"⟩
theorem rule_f03be32c6508_39 (e : Evidence) :
    review check_f03be32c6508_39 e = .confirmed ↔ verified check_f03be32c6508_39 e :=
  verified_iff check_f03be32c6508_39 e
example : tests check_f03be32c6508_39 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
