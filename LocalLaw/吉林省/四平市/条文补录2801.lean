import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第二十二条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3315e9bdf69c_22 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3315e9bdf69c_22 (e : Evidence) :
    review check_3315e9bdf69c_22 e = .met ↔ fulfilled check_3315e9bdf69c_22 e :=
  met_iff check_3315e9bdf69c_22 e
example : tests check_3315e9bdf69c_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第六条（节选）　供热主管部门应当会同自然资源等部门依据国土空间总体规划，
会同职责核对
-/
def check_efd72403a056_6 : Rule := ⟨"供热主管部门", .coordination, "会同", "自然资源等部门依据国土空间总体规划"⟩
theorem rule_efd72403a056_6 (e : Evidence) :
    review check_efd72403a056_6 e = .met ↔ fulfilled check_efd72403a056_6 e :=
  met_iff check_efd72403a056_6 e
example : tests check_efd72403a056_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第十五条（节选）　水源地涉及的村民委员会应当协助各级人民政府及其有关部门做好水源地保护工作，
协助职责核对
-/
def check_5058bfab234b_15 : Rule := ⟨"水源地涉及的村民委员会", .assistance, "协助", "各级人民政府及其有关部门做好水源地保护工作"⟩
theorem rule_5058bfab234b_15 (e : Evidence) :
    review check_5058bfab234b_15 e = .met ↔ fulfilled check_5058bfab234b_15 e :=
  met_iff check_5058bfab234b_15 e
example : tests check_5058bfab234b_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第十条（节选）　市、县（市）区人民政府应当组织制定和实施健康教育与健康促进工作规划，
组织职责核对
-/
def check_c2289e226f3f_10 : Rule := ⟨"市、县（市）区人民政府", .coordination, "组织", "制定和实施健康教育与健康促进工作规划"⟩
theorem rule_c2289e226f3f_10 (e : Evidence) :
    review check_c2289e226f3f_10 e = .met ↔ fulfilled check_c2289e226f3f_10 e :=
  met_iff check_c2289e226f3f_10 e
example : tests check_c2289e226f3f_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第八条（节选）　辽河流域涉及的有关村（居）民委员会应当配合各级人民政府及其有关部门做好辽河流域保护工作。
配合职责核对
-/
def check_de4a95e35f95_8 : Rule := ⟨"辽河流域涉及的有关村（居）民委员会", .assistance, "配合", "各级人民政府及其有关部门做好辽河流域保护工作"⟩
theorem rule_de4a95e35f95_8 (e : Evidence) :
    review check_de4a95e35f95_8 e = .met ↔ fulfilled check_de4a95e35f95_8 e :=
  met_iff check_de4a95e35f95_8 e
example : tests check_de4a95e35f95_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
