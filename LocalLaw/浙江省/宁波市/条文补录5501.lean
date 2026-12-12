import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第十五条（节选）　涉及专有部分的，由房屋使用安全责任人依法承担。
依法办理主体核对
-/
def check_2106932b6914_15 : Rule := ⟨"涉及专有部分的，", "房屋使用安全责任人", .assigned, "承担"⟩
theorem rule_2106932b6914_15 (e : Evidence) :
    review check_2106932b6914_15 e = .confirmed ↔ verified check_2106932b6914_15 e :=
  verified_iff check_2106932b6914_15 e
example : tests check_2106932b6914_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第二十八条（节选）　公共再生水利用设施的维护责任，由排水主管部门依法确定的维护运营单位承担。
依法办理主体核对
-/
def check_6ce645655e0c_28 : Rule := ⟨"公共再生水利用设施的维护责任，", "排水主管部门", .assigned, "确定的维护运营单位承担"⟩
theorem rule_6ce645655e0c_28 (e : Evidence) :
    review check_6ce645655e0c_28 e = .confirmed ↔ verified check_6ce645655e0c_28 e :=
  verified_iff check_6ce645655e0c_28 e
example : tests check_6ce645655e0c_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三十四条（节选）　因学校周边环境因素造成学校安全事故的，由有过错的当事人依法承担相应的责任。
依法办理主体核对
-/
def check_d0bbd11e06a9_34 : Rule := ⟨"因学校周边环境因素造成学校安全事故的，", "有过错的当事人", .assigned, "承担相应的责任"⟩
theorem rule_d0bbd11e06a9_34 (e : Evidence) :
    review check_d0bbd11e06a9_34 e = .confirmed ↔ verified check_d0bbd11e06a9_34 e :=
  verified_iff check_d0bbd11e06a9_34 e
example : tests check_d0bbd11e06a9_34 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第十八条（节选）　具有特殊保护价值的无居民海岛及其周围海域，由市或县（市）、区人民政府依法申报建立海洋自然保护区和海洋特别保护区。
依法办理主体核对
-/
def check_f9bcf2b6665a_18 : Rule := ⟨"具有特殊保护价值的无居民海岛及其周围海域，", "市或县（市）、区人民政府", .assigned, "申报建立海洋自然保护区和海洋特别保护区"⟩
theorem rule_f9bcf2b6665a_18 (e : Evidence) :
    review check_f9bcf2b6665a_18 e = .confirmed ↔ verified check_f9bcf2b6665a_18 e :=
  verified_iff check_f9bcf2b6665a_18 e
example : tests check_f9bcf2b6665a_18 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第二十四条（节选）　监护人应当依法履行对被监护人安全、文明使用电梯的监护义务。
依法履行事项核对
-/
def check_9d4dc449bf19_24 : Rule := ⟨"", "监护人", .duty, "履行对被监护人安全、文明使用电梯的监护义务"⟩
theorem rule_9d4dc449bf19_24 (e : Evidence) :
    review check_9d4dc449bf19_24 e = .confirmed ↔ verified check_9d4dc449bf19_24 e :=
  verified_iff check_9d4dc449bf19_24 e
example : tests check_9d4dc449bf19_24 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
