import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第七条（节选）　市、县（区）人民政府应当推进儿童劳动教育、法治教育、科技体验、文化体育等公共场馆和设施建设，
推进职责核对
-/
def check_6fca230784dc_7 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "儿童劳动教育、法治教育、科技体验、文化体育等公共场馆和设施建设"⟩
theorem rule_6fca230784dc_7 (e : Evidence) :
    review check_6fca230784dc_7 e = .met ↔ fulfilled check_6fca230784dc_7 e :=
  met_iff check_6fca230784dc_7 e
example : tests check_6fca230784dc_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第八条（节选）　市、县（区）人民政府应当推进儿童友好公园建设，
推进职责核对
-/
def check_6fca230784dc_8 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "儿童友好公园建设"⟩
theorem rule_6fca230784dc_8 (e : Evidence) :
    review check_6fca230784dc_8 e = .met ↔ fulfilled check_6fca230784dc_8 e :=
  met_iff check_6fca230784dc_8 e
example : tests check_6fca230784dc_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第九条（节选）　市、县（区）、乡镇人民政府应当支持社区、行政村配备儿童阅读和活动专属空间，
支持职责核对
-/
def check_6fca230784dc_9 : Rule := ⟨"市、县（区）、乡镇人民政府", .assistance, "支持", "社区、行政村配备儿童阅读和活动专属空间"⟩
theorem rule_6fca230784dc_9 (e : Evidence) :
    review check_6fca230784dc_9 e = .met ↔ fulfilled check_6fca230784dc_9 e :=
  met_iff check_6fca230784dc_9 e
example : tests check_6fca230784dc_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十九条（节选）　市、县（区）、乡镇人民政府应当支持社区、行政村配备儿童主任。
支持职责核对
-/
def check_6fca230784dc_29 : Rule := ⟨"市、县（区）、乡镇人民政府", .assistance, "支持", "社区、行政村配备儿童主任"⟩
theorem rule_6fca230784dc_29 (e : Evidence) :
    review check_6fca230784dc_29 e = .met ↔ fulfilled check_6fca230784dc_29 e :=
  met_iff check_6fca230784dc_29 e
example : tests check_6fca230784dc_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第二十二条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fa0e2ee84748_22 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fa0e2ee84748_22 (e : Evidence) :
    review check_fa0e2ee84748_22 e = .met ↔ fulfilled check_fa0e2ee84748_22 e :=
  met_iff check_fa0e2ee84748_22 e
example : tests check_fa0e2ee84748_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第四十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fa0e2ee84748_41 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fa0e2ee84748_41 (e : Evidence) :
    review check_fa0e2ee84748_41 e = .met ↔ fulfilled check_fa0e2ee84748_41 e :=
  met_iff check_fa0e2ee84748_41 e
example : tests check_fa0e2ee84748_41 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第四十二条（节选）　法制委员会审议地方性法规案时，应当邀请有关的专门委员会成员列席会议，
邀请职责核对
-/
def check_fa0e2ee84748_42 : Rule := ⟨"法制委员会审议地方性法规案时，", .procedure, "邀请", "有关的专门委员会成员列席会议"⟩
theorem rule_fa0e2ee84748_42 (e : Evidence) :
    review check_fa0e2ee84748_42 e = .met ↔ fulfilled check_fa0e2ee84748_42 e :=
  met_iff check_fa0e2ee84748_42 e
example : tests check_fa0e2ee84748_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第九条（节选）　市人民政府农业农村、林业部门应当会同生态环境、自然资源和规划等部门以农用地为重点开展土壤污染状况详查，
会同职责核对
-/
def check_b2a94ee0afa3_9 : Rule := ⟨"市人民政府农业农村、林业部门", .coordination, "会同", "生态环境、自然资源和规划等部门以农用地为重点开展土壤污染状况详查"⟩
theorem rule_b2a94ee0afa3_9 (e : Evidence) :
    review check_b2a94ee0afa3_9 e = .met ↔ fulfilled check_b2a94ee0afa3_9 e :=
  met_iff check_b2a94ee0afa3_9 e
example : tests check_b2a94ee0afa3_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门、新闻媒体应当加强城镇容貌和环境卫生法律、法规和科学知识的宣传教育，
加强工作力度核对
-/
def check_8a8b041c14cb_7 : Rule := ⟨"市、县（区）人民政府及其有关部门、新闻媒体", .strengthen, "加强", "城镇容貌和环境卫生法律、法规和科学知识的宣传教育"⟩
theorem rule_8a8b041c14cb_7 (e : Evidence) :
    review check_8a8b041c14cb_7 e = .met ↔ fulfilled check_8a8b041c14cb_7 e :=
  met_iff check_8a8b041c14cb_7 e
example : tests check_8a8b041c14cb_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第七条（节选）　市、县（区）人民政府应当加大对旅游业的财政投入，
加强工作力度核对
-/
def check_309a301c4f9c_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "对旅游业的财政投入"⟩
theorem rule_309a301c4f9c_7 (e : Evidence) :
    review check_309a301c4f9c_7 e = .met ↔ fulfilled check_309a301c4f9c_7 e :=
  met_iff check_309a301c4f9c_7 e
example : tests check_309a301c4f9c_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第十八条（节选）　市、县（区）人民政府应当鼓励和支持发展夜间经济，
鼓励支持职责核对
-/
def check_309a301c4f9c_18 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励和支持", "发展夜间经济"⟩
theorem rule_309a301c4f9c_18 (e : Evidence) :
    review check_309a301c4f9c_18 e = .met ↔ fulfilled check_309a301c4f9c_18 e :=
  met_iff check_309a301c4f9c_18 e
example : tests check_309a301c4f9c_18 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当推动牡丹之都城市品牌建设，
推动职责核对
-/
def check_9b63ffe859fa_25 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "推动", "牡丹之都城市品牌建设"⟩
theorem rule_9b63ffe859fa_25 (e : Evidence) :
    review check_9b63ffe859fa_25 e = .met ↔ fulfilled check_9b63ffe859fa_25 e :=
  met_iff check_9b63ffe859fa_25 e
example : tests check_9b63ffe859fa_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当支持牡丹文化与黄河文化、红色文化、非遗文化、水浒文化、祖源文化等特色文化以及巨野工笔画、曹县汉服等特色产业的融合发展，
支持职责核对
-/
def check_9b63ffe859fa_29 : Rule := ⟨"市、县（区）人民政府及其有关部门", .assistance, "支持", "牡丹文化与黄河文化、红色文化、非遗文化、水浒文化、祖源文化等特色文化以及巨野工笔画、曹县汉服等特色产业的融合发展"⟩
theorem rule_9b63ffe859fa_29 (e : Evidence) :
    review check_9b63ffe859fa_29 e = .met ↔ fulfilled check_9b63ffe859fa_29 e :=
  met_iff check_9b63ffe859fa_29 e
example : tests check_9b63ffe859fa_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第五条（节选）　市、县（区）人民政府应当统筹水资源统一配置，
统筹职责核对
-/
def check_dcde4a77fc55_5 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "水资源统一配置"⟩
theorem rule_dcde4a77fc55_5 (e : Evidence) :
    review check_dcde4a77fc55_5 e = .met ↔ fulfilled check_dcde4a77fc55_5 e :=
  met_iff check_dcde4a77fc55_5 e
example : tests check_dcde4a77fc55_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第八条（节选）　市水行政主管部门应当配合市级黄河河务部门对黄河水量分配方案和黄河水资源引水计划执行情况进行监督管理。
配合职责核对
-/
def check_dcde4a77fc55_8 : Rule := ⟨"市水行政主管部门", .assistance, "配合", "市级黄河河务部门对黄河水量分配方案和黄河水资源引水计划执行情况进行监督管理"⟩
theorem rule_dcde4a77fc55_8 (e : Evidence) :
    review check_dcde4a77fc55_8 e = .met ↔ fulfilled check_dcde4a77fc55_8 e :=
  met_iff check_dcde4a77fc55_8 e
example : tests check_dcde4a77fc55_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十二条（节选）　市、县（区）人民政府应当强化服务业节水管理，
加强工作力度核对
-/
def check_dcde4a77fc55_12 : Rule := ⟨"市、县（区）人民政府", .strengthen, "强化", "服务业节水管理"⟩
theorem rule_dcde4a77fc55_12 (e : Evidence) :
    review check_dcde4a77fc55_12 e = .met ↔ fulfilled check_dcde4a77fc55_12 e :=
  met_iff check_dcde4a77fc55_12 e
example : tests check_dcde4a77fc55_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
