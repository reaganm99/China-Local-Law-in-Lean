import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第二十二条（节选）　侵占中小学校、幼儿园用地或擅自改变用地性质的，由国土资源主管部门依法予以处罚。
依法办理主体核对
-/
def check_913ff38b5243_22 : Rule := ⟨"侵占中小学校、幼儿园用地或擅自改变用地性质的，", "国土资源主管部门", .assigned, "予以处罚"⟩
theorem rule_913ff38b5243_22 (e : Evidence) :
    review check_913ff38b5243_22 e = .confirmed ↔ verified check_913ff38b5243_22 e :=
  verified_iff check_913ff38b5243_22 e
example : tests check_913ff38b5243_22 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十六条（节选）　在义务植树活动中成绩显著或者通过其他形式支持义务植树的，由市、县（市）区人民政府依法给予表彰或者奖励。
依法办理主体核对
-/
def check_dee6175aa738_16 : Rule := ⟨"在义务植树活动中成绩显著或者通过其他形式支持义务植树的，", "市、县（市）区人民政府", .assigned, "给予表彰或者奖励"⟩
theorem rule_dee6175aa738_16 (e : Evidence) :
    review check_dee6175aa738_16 e = .confirmed ↔ verified check_dee6175aa738_16 e :=
  verified_iff check_dee6175aa738_16 e
example : tests check_dee6175aa738_16 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第二十四条（节选）　建设单位未移交地下管线档案或者移交档案内容不准确，造成施工中损坏地下管线的，建设单位应当依法承担相应的责任。
依法履行事项核对
-/
def check_42b2fb308f78_24 : Rule := ⟨"建设单位未移交地下管线档案或者移交档案内容不准确，造成施工中损坏地下管线的，", "建设单位", .duty, "承担相应的责任"⟩
theorem rule_42b2fb308f78_24 (e : Evidence) :
    review check_42b2fb308f78_24 e = .confirmed ↔ verified check_42b2fb308f78_24 e :=
  verified_iff check_42b2fb308f78_24 e
example : tests check_42b2fb308f78_24 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十八条（节选）　无法协商一致，涉及业主共同决定事项的，由业主依法表决确定实施主体。
依法办理主体核对
-/
def check_919a965d6b6f_18 : Rule := ⟨"无法协商一致，涉及业主共同决定事项的，", "业主", .assigned, "表决确定实施主体"⟩
theorem rule_919a965d6b6f_18 (e : Evidence) :
    review check_919a965d6b6f_18 e = .confirmed ↔ verified check_919a965d6b6f_18 e :=
  verified_iff check_919a965d6b6f_18 e
example : tests check_919a965d6b6f_18 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
