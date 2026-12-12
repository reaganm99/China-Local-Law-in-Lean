import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第十一条（节选）　市、旗县区人民政府应当鼓励、支持单位和个人参与流域生态保护相关活动；
鼓励支持职责核对
-/
def check_48e279dddc45_11 : Rule := ⟨"市、旗县区人民政府", .combined, "鼓励、支持", "单位和个人参与流域生态保护相关活动"⟩
theorem rule_48e279dddc45_11 (e : Evidence) :
    review check_48e279dddc45_11 e = .met ↔ fulfilled check_48e279dddc45_11 e :=
  met_iff check_48e279dddc45_11 e
example : tests check_48e279dddc45_11 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第二十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d40e41838301_20 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d40e41838301_20 (e : Evidence) :
    review check_d40e41838301_20 e = .met ↔ fulfilled check_d40e41838301_20 e :=
  met_iff check_d40e41838301_20 e
example : tests check_d40e41838301_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d40e41838301_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d40e41838301_33 (e : Evidence) :
    review check_d40e41838301_33 e = .met ↔ fulfilled check_d40e41838301_33 e :=
  met_iff check_d40e41838301_33 e
example : tests check_d40e41838301_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第八条（节选）　编制灌区水利工程规划应当统筹考虑经济社会发展水平、水土资源供需平衡、农业生产需求、灌溉排水发展需求、生态环境保护等因素。
统筹职责核对
-/
def check_846b11b91c01_8 : Rule := ⟨"编制灌区水利工程规划", .coordination, "统筹", "考虑经济社会发展水平、水土资源供需平衡、农业生产需求、灌溉排水发展需求、生态环境保护等因素"⟩
theorem rule_846b11b91c01_8 (e : Evidence) :
    review check_846b11b91c01_8 e = .met ↔ fulfilled check_846b11b91c01_8 e :=
  met_iff check_846b11b91c01_8 e
example : tests check_846b11b91c01_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第十二条（节选）　供水地旗县区人民政府应当配合用水地旗县区人民政府做好相关工作，
配合职责核对
-/
def check_53f7e8d3f7b3_12 : Rule := ⟨"供水地旗县区人民政府", .assistance, "配合", "用水地旗县区人民政府做好相关工作"⟩
theorem rule_53f7e8d3f7b3_12 (e : Evidence) :
    review check_53f7e8d3f7b3_12 e = .met ↔ fulfilled check_53f7e8d3f7b3_12 e :=
  met_iff check_53f7e8d3f7b3_12 e
example : tests check_53f7e8d3f7b3_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
