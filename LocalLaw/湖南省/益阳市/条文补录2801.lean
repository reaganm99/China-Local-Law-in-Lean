import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第九条（节选）　专门委员会和常务委员会工作机构进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_239aa8b2b51d_9 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_239aa8b2b51d_9 (e : Evidence) :
    review check_239aa8b2b51d_9 e = .met ↔ fulfilled check_239aa8b2b51d_9 e :=
  met_iff check_239aa8b2b51d_9 e
example : tests check_239aa8b2b51d_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_239aa8b2b51d_10 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_239aa8b2b51d_10 (e : Evidence) :
    review check_239aa8b2b51d_10 e = .met ↔ fulfilled check_239aa8b2b51d_10 e :=
  met_iff check_239aa8b2b51d_10 e
example : tests check_239aa8b2b51d_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第二十四条（节选）　市人民代表大会常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_239aa8b2b51d_24 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_239aa8b2b51d_24 (e : Evidence) :
    review check_239aa8b2b51d_24 e = .met ↔ fulfilled check_239aa8b2b51d_24 e :=
  met_iff check_239aa8b2b51d_24 e
example : tests check_239aa8b2b51d_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第四条（节选）　村民委员会应当协助乡镇人民政府做好本村区域内村民住房建设管理和服务工作。
协助职责核对
-/
def check_22518f8f11f9_4 : Rule := ⟨"村民委员会", .assistance, "协助", "乡镇人民政府做好本村区域内村民住房建设管理和服务工作"⟩
theorem rule_22518f8f11f9_4 (e : Evidence) :
    review check_22518f8f11f9_4 e = .met ↔ fulfilled check_22518f8f11f9_4 e :=
  met_iff check_22518f8f11f9_4 e
example : tests check_22518f8f11f9_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第二十二条（节选）　市、有关县（区）人民政府应当推进安化黑茶的国际互认、品牌评价体系建设，
推进职责核对
-/
def check_7b9782f5cf34_22 : Rule := ⟨"市、有关县（区）人民政府", .promotion, "推进", "安化黑茶的国际互认、品牌评价体系建设"⟩
theorem rule_7b9782f5cf34_22 (e : Evidence) :
    review check_7b9782f5cf34_22 e = .met ↔ fulfilled check_7b9782f5cf34_22 e :=
  met_iff check_7b9782f5cf34_22 e
example : tests check_7b9782f5cf34_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第十条（节选）　畜牧业发展规划和养殖水域滩涂规划应当统筹考虑环境承载能力以及畜禽、水产养殖污染防治要求，
统筹职责核对
-/
def check_dde632f7bb66_10 : Rule := ⟨"畜牧业发展规划和养殖水域滩涂规划", .coordination, "统筹", "考虑环境承载能力以及畜禽、水产养殖污染防治要求"⟩
theorem rule_dde632f7bb66_10 (e : Evidence) :
    review check_dde632f7bb66_10 e = .met ↔ fulfilled check_dde632f7bb66_10 e :=
  met_iff check_dde632f7bb66_10 e
example : tests check_dde632f7bb66_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第十五条（节选）　市、资江流域县（区）人民政府应当组织有关部门采取控源截污、垃圾清理、生态修复等措施加强黑臭水体治理。
组织职责核对
-/
def check_3903067399c5_15 : Rule := ⟨"市、资江流域县（区）人民政府", .coordination, "组织", "有关部门采取控源截污、垃圾清理、生态修复等措施加强黑臭水体治理"⟩
theorem rule_3903067399c5_15 (e : Evidence) :
    review check_3903067399c5_15 e = .met ↔ fulfilled check_3903067399c5_15 e :=
  met_iff check_3903067399c5_15 e
example : tests check_3903067399c5_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三十五条（节选）　市、资江流域县（区）人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_3903067399c5_35 : Rule := ⟨"市、资江流域县（区）人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_3903067399c5_35 (e : Evidence) :
    review check_3903067399c5_35 e = .met ↔ fulfilled check_3903067399c5_35 e :=
  met_iff check_3903067399c5_35 e
example : tests check_3903067399c5_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
