import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第十八条（节选）　停车场应当加大智能化建设力度，
加强工作力度核对
-/
def check_878f8b2750ab_18 : Rule := ⟨"停车场", .strengthen, "加大", "智能化建设力度"⟩
theorem rule_878f8b2750ab_18 (e : Evidence) :
    review check_878f8b2750ab_18 e = .met ↔ fulfilled check_878f8b2750ab_18 e :=
  met_iff check_878f8b2750ab_18 e
example : tests check_878f8b2750ab_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当加强城乡社区治理宣传报道和舆论引导，
加强工作力度核对
-/
def check_dc728825f41d_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "城乡社区治理宣传报道和舆论引导"⟩
theorem rule_dc728825f41d_9 (e : Evidence) :
    review check_dc728825f41d_9 e = .met ↔ fulfilled check_dc728825f41d_9 e :=
  met_iff check_dc728825f41d_9 e
example : tests check_dc728825f41d_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十条（节选）　市、县人民政府编制国土空间总体规划、详细规划以及有关专项规划时，应当统筹商业、教育、医疗、养老、托幼、文化、体育、市政公用等服务设施的配置，
统筹职责核对
-/
def check_dc728825f41d_10 : Rule := ⟨"市、县人民政府编制国土空间总体规划、详细规划以及有关专项规划时，", .coordination, "统筹", "商业、教育、医疗、养老、托幼、文化、体育、市政公用等服务设施的配置"⟩
theorem rule_dc728825f41d_10 (e : Evidence) :
    review check_dc728825f41d_10 e = .met ↔ fulfilled check_dc728825f41d_10 e :=
  met_iff check_dc728825f41d_10 e
example : tests check_dc728825f41d_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十六条（节选）　市、县、区人民政府及其有关部门应当指导居（村）民委员会建立完善群防群治、联防联控机制，
指导职责核对
-/
def check_dc728825f41d_36 : Rule := ⟨"市、县、区人民政府及其有关部门", .assistance, "指导", "居（村）民委员会建立完善群防群治、联防联控机制"⟩
theorem rule_dc728825f41d_36 (e : Evidence) :
    review check_dc728825f41d_36 e = .met ↔ fulfilled check_dc728825f41d_36 e :=
  met_iff check_dc728825f41d_36 e
example : tests check_dc728825f41d_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十九条（节选）　市、县、区应当加强社区工作者职业体系建设，
加强工作力度核对
-/
def check_dc728825f41d_39 : Rule := ⟨"市、县、区", .strengthen, "加强", "社区工作者职业体系建设"⟩
theorem rule_dc728825f41d_39 (e : Evidence) :
    review check_dc728825f41d_39 e = .met ↔ fulfilled check_dc728825f41d_39 e :=
  met_iff check_dc728825f41d_39 e
example : tests check_dc728825f41d_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第八条（节选）　机关、企事业单位和新闻媒体应当加强城市绿化宣传，
加强工作力度核对
-/
def check_413eaeab29a8_8 : Rule := ⟨"机关、企事业单位和新闻媒体", .strengthen, "加强", "城市绿化宣传"⟩
theorem rule_413eaeab29a8_8 (e : Evidence) :
    review check_413eaeab29a8_8 e = .met ↔ fulfilled check_413eaeab29a8_8 e :=
  met_iff check_413eaeab29a8_8 e
example : tests check_413eaeab29a8_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十条（节选）　市、县（区）人民政府应当加强不可移动红色资源周边区域的生态环境保护，
加强工作力度核对
-/
def check_9d14e8868137_20 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "不可移动红色资源周边区域的生态环境保护"⟩
theorem rule_9d14e8868137_20 (e : Evidence) :
    review check_9d14e8868137_20 e = .met ↔ fulfilled check_9d14e8868137_20 e :=
  met_iff check_9d14e8868137_20 e
example : tests check_9d14e8868137_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第二十一条（节选）　市、县人民政府应当组织制定饮用水安全突发事件应急预案。
组织职责核对
-/
def check_d080b10cadfd_21 : Rule := ⟨"市、县人民政府", .coordination, "组织", "制定饮用水安全突发事件应急预案"⟩
theorem rule_d080b10cadfd_21 (e : Evidence) :
    review check_d080b10cadfd_21 e = .met ↔ fulfilled check_d080b10cadfd_21 e :=
  met_iff check_d080b10cadfd_21 e
example : tests check_d080b10cadfd_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
