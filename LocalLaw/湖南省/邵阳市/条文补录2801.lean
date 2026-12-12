import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第八条（节选）　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处、村（居）委会应当加强宣传引导，
加强工作力度核对
-/
def check_193bcf9ccfb6_8 : Rule := ⟨"市、县（市、区）人民政府、乡（镇）人民政府、街道办事处、村（居）委会", .strengthen, "加强", "宣传引导"⟩
theorem rule_193bcf9ccfb6_8 (e : Evidence) :
    review check_193bcf9ccfb6_8 e = .met ↔ fulfilled check_193bcf9ccfb6_8 e :=
  met_iff check_193bcf9ccfb6_8 e
example : tests check_193bcf9ccfb6_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第十五条（节选）　县（市、区）人民政府应当加大乡村公路的养护力度，
加强工作力度核对
-/
def check_193bcf9ccfb6_15 : Rule := ⟨"县（市、区）人民政府", .strengthen, "加大", "乡村公路的养护力度"⟩
theorem rule_193bcf9ccfb6_15 (e : Evidence) :
    review check_193bcf9ccfb6_15 e = .met ↔ fulfilled check_193bcf9ccfb6_15 e :=
  met_iff check_193bcf9ccfb6_15 e
example : tests check_193bcf9ccfb6_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第十二条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_75fba41cc3e6_12 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_75fba41cc3e6_12 (e : Evidence) :
    review check_75fba41cc3e6_12 e = .met ↔ fulfilled check_75fba41cc3e6_12 e :=
  met_iff check_75fba41cc3e6_12 e
example : tests check_75fba41cc3e6_12 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十五条（节选）　市人民代表大会常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_75fba41cc3e6_25 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_75fba41cc3e6_25 (e : Evidence) :
    review check_75fba41cc3e6_25 e = .met ↔ fulfilled check_75fba41cc3e6_25 e :=
  met_iff check_75fba41cc3e6_25 e
example : tests check_75fba41cc3e6_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十三条（节选）　市、县（市、区）人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_35b2af2797c6_33 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_35b2af2797c6_33 (e : Evidence) :
    review check_35b2af2797c6_33 e = .met ↔ fulfilled check_35b2af2797c6_33 e :=
  met_iff check_35b2af2797c6_33 e
example : tests check_35b2af2797c6_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第三条（节选）　邵水流域村（居）民委员会应当协助做好邵水保护有关工作。
协助职责核对
-/
def check_324d4842daa0_3 : Rule := ⟨"邵水流域村（居）民委员会", .assistance, "协助", "做好邵水保护有关工作"⟩
theorem rule_324d4842daa0_3 (e : Evidence) :
    review check_324d4842daa0_3 e = .met ↔ fulfilled check_324d4842daa0_3 e :=
  met_iff check_324d4842daa0_3 e
example : tests check_324d4842daa0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
