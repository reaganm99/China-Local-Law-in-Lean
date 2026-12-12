import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第十二条（节选）　专门委员会和常务委员会工作机构开展立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_1a654801c6bd_12 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_1a654801c6bd_12 (e : Evidence) :
    review check_1a654801c6bd_12 e = .met ↔ fulfilled check_1a654801c6bd_12 e :=
  met_iff check_1a654801c6bd_12 e
example : tests check_1a654801c6bd_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1a654801c6bd_14 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1a654801c6bd_14 (e : Evidence) :
    review check_1a654801c6bd_14 e = .met ↔ fulfilled check_1a654801c6bd_14 e :=
  met_iff check_1a654801c6bd_14 e
example : tests check_1a654801c6bd_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第三十二条（节选）　常务委员会会议分组审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1a654801c6bd_32 : Rule := ⟨"常务委员会会议分组审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1a654801c6bd_32 (e : Evidence) :
    review check_1a654801c6bd_32 e = .met ↔ fulfilled check_1a654801c6bd_32 e :=
  met_iff check_1a654801c6bd_32 e
example : tests check_1a654801c6bd_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第三十三条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的市人民代表大会代表列席会议；
邀请职责核对
-/
def check_1a654801c6bd_33 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_1a654801c6bd_33 (e : Evidence) :
    review check_1a654801c6bd_33 e = .met ↔ fulfilled check_1a654801c6bd_33 e :=
  met_iff check_1a654801c6bd_33 e
example : tests check_1a654801c6bd_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第十五条（节选）　市水行政主管部门应当会同市文化广电旅游、自然资源和规划、住房和城乡建设、农业农村等部门与相关区县人民政府组织调查，
会同职责核对
-/
def check_4757eb847b6e_15 : Rule := ⟨"市水行政主管部门", .coordination, "会同", "市文化广电旅游、自然资源和规划、住房和城乡建设、农业农村等部门与相关区县人民政府组织调查"⟩
theorem rule_4757eb847b6e_15 (e : Evidence) :
    review check_4757eb847b6e_15 e = .met ↔ fulfilled check_4757eb847b6e_15 e :=
  met_iff check_4757eb847b6e_15 e
example : tests check_4757eb847b6e_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第七条（节选）　智能网联车辆相关行业协会、联盟等应当加强行业自律，
加强工作力度核对
-/
def check_88b65eb38de8_7 : Rule := ⟨"智能网联车辆相关行业协会、联盟等", .strengthen, "加强", "行业自律"⟩
theorem rule_88b65eb38de8_7 (e : Evidence) :
    review check_88b65eb38de8_7 e = .met ↔ fulfilled check_88b65eb38de8_7 e :=
  met_iff check_88b65eb38de8_7 e
example : tests check_88b65eb38de8_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第十二条（节选）　市场监督管理部门应当指导相关检验检测、认证机构做好资质认定的申请工作。
指导职责核对
-/
def check_88b65eb38de8_12 : Rule := ⟨"市场监督管理部门", .assistance, "指导", "相关检验检测、认证机构做好资质认定的申请工作"⟩
theorem rule_88b65eb38de8_12 (e : Evidence) :
    review check_88b65eb38de8_12 e = .met ↔ fulfilled check_88b65eb38de8_12 e :=
  met_iff check_88b65eb38de8_12 e
example : tests check_88b65eb38de8_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第九条（节选）　市、区县人民政府应当指导乡镇人民政府、街道办事处加强平台建设的统筹，
指导职责核对
-/
def check_595fdbf562f6_9 : Rule := ⟨"市、区县人民政府", .assistance, "指导", "乡镇人民政府、街道办事处加强平台建设的统筹"⟩
theorem rule_595fdbf562f6_9 (e : Evidence) :
    review check_595fdbf562f6_9 e = .met ↔ fulfilled check_595fdbf562f6_9 e :=
  met_iff check_595fdbf562f6_9 e
example : tests check_595fdbf562f6_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第十一条（节选）　村民选举委员会应当组织候选人与村民见面，
组织职责核对
-/
def check_595fdbf562f6_11 : Rule := ⟨"村民选举委员会", .coordination, "组织", "候选人与村民见面"⟩
theorem rule_595fdbf562f6_11 (e : Evidence) :
    review check_595fdbf562f6_11 e = .met ↔ fulfilled check_595fdbf562f6_11 e :=
  met_iff check_595fdbf562f6_11 e
example : tests check_595fdbf562f6_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第三十五条（节选）　区县物业主管部门、街道办事处、乡镇人民政府应当加强对交接工作的监督。
加强工作力度核对
-/
def check_4b20664d0edc_35 : Rule := ⟨"区县物业主管部门、街道办事处、乡镇人民政府", .strengthen, "加强", "对交接工作的监督"⟩
theorem rule_4b20664d0edc_35 (e : Evidence) :
    review check_4b20664d0edc_35 e = .met ↔ fulfilled check_4b20664d0edc_35 e :=
  met_iff check_4b20664d0edc_35 e
example : tests check_4b20664d0edc_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第三十七条（节选）　对未成立业主组织的保障性住房、政府征收安置房小区，街道办事处、乡镇人民政府应当指导成立业主组织，
指导职责核对
-/
def check_4b20664d0edc_37 : Rule := ⟨"对未成立业主组织的保障性住房、政府征收安置房小区，街道办事处、乡镇人民政府", .assistance, "指导", "成立业主组织"⟩
theorem rule_4b20664d0edc_37 (e : Evidence) :
    review check_4b20664d0edc_37 e = .met ↔ fulfilled check_4b20664d0edc_37 e :=
  met_iff check_4b20664d0edc_37 e
example : tests check_4b20664d0edc_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第十一条（节选）　各级人民政府编制国土空间规划，应当统筹布局农业、生态、城镇等功能空间，
统筹职责核对
-/
def check_8e345b48dcf6_11 : Rule := ⟨"各级人民政府编制国土空间规划，", .coordination, "统筹", "布局农业、生态、城镇等功能空间"⟩
theorem rule_8e345b48dcf6_11 (e : Evidence) :
    review check_8e345b48dcf6_11 e = .met ↔ fulfilled check_8e345b48dcf6_11 e :=
  met_iff check_8e345b48dcf6_11 e
example : tests check_8e345b48dcf6_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十八条（节选）　市、区县人民政府应当推动生态产品价值核算结果在行政决策、规划编制、绩效考核、绿色审计、生态保护补偿以及生态环境损害赔偿、经营开发融资、生态资源权益交易等领域的应用。
推动职责核对
-/
def check_8e345b48dcf6_48 : Rule := ⟨"市、区县人民政府", .promotion, "推动", "生态产品价值核算结果在行政决策、规划编制、绩效考核、绿色审计、生态保护补偿以及生态环境损害赔偿、经营开发融资、生态资源权益交易等领域的应用"⟩
theorem rule_8e345b48dcf6_48 (e : Evidence) :
    review check_8e345b48dcf6_48 e = .met ↔ fulfilled check_8e345b48dcf6_48 e :=
  met_iff check_8e345b48dcf6_48 e
example : tests check_8e345b48dcf6_48 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第六十三条（节选）　市人民代表大会及其常务委员会、市人民政府应当推进生态文明领域立法，
推进职责核对
-/
def check_8e345b48dcf6_63 : Rule := ⟨"市人民代表大会及其常务委员会、市人民政府", .promotion, "推进", "生态文明领域立法"⟩
theorem rule_8e345b48dcf6_63 (e : Evidence) :
    review check_8e345b48dcf6_63 e = .met ↔ fulfilled check_8e345b48dcf6_63 e :=
  met_iff check_8e345b48dcf6_63 e
example : tests check_8e345b48dcf6_63 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第七十三条（节选）　市、区县人民政府及其有关部门应当推进数字基础设施建设，
推进职责核对
-/
def check_8e345b48dcf6_73 : Rule := ⟨"市、区县人民政府及其有关部门", .promotion, "推进", "数字基础设施建设"⟩
theorem rule_8e345b48dcf6_73 (e : Evidence) :
    review check_8e345b48dcf6_73 e = .met ↔ fulfilled check_8e345b48dcf6_73 e :=
  met_iff check_8e345b48dcf6_73 e
example : tests check_8e345b48dcf6_73 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三十四条（节选）　发展和改革、经济和信息化、交通运输、市场监督管理、科技等部门应当推进绿色智能船舶产业链、创新链跨区域协同，
推进职责核对
-/
def check_52f1fd04151d_34 : Rule := ⟨"发展和改革、经济和信息化、交通运输、市场监督管理、科技等部门", .promotion, "推进", "绿色智能船舶产业链、创新链跨区域协同"⟩
theorem rule_52f1fd04151d_34 (e : Evidence) :
    review check_52f1fd04151d_34 e = .met ↔ fulfilled check_52f1fd04151d_34 e :=
  met_iff check_52f1fd04151d_34 e
example : tests check_52f1fd04151d_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第七条（节选）　市、区县人民政府应当加大公共交通基础设施建设，
加强工作力度核对
-/
def check_613df14624c2_7 : Rule := ⟨"市、区县人民政府", .strengthen, "加大", "公共交通基础设施建设"⟩
theorem rule_613df14624c2_7 (e : Evidence) :
    review check_613df14624c2_7 e = .met ↔ fulfilled check_613df14624c2_7 e :=
  met_iff check_613df14624c2_7 e
example : tests check_613df14624c2_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第九条（节选）　国家机关、群团组织、企业事业单位、基层群众性自治组织等应当加强法治宣传教育，
加强工作力度核对
-/
def check_eaa655a05615_9 : Rule := ⟨"国家机关、群团组织、企业事业单位、基层群众性自治组织等", .strengthen, "加强", "法治宣传教育"⟩
theorem rule_eaa655a05615_9 (e : Evidence) :
    review check_eaa655a05615_9 e = .met ↔ fulfilled check_eaa655a05615_9 e :=
  met_iff check_eaa655a05615_9 e
example : tests check_eaa655a05615_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第二十三条（节选）　有关单位和组织应当引导当事人进行和解；
引导职责核对
-/
def check_eaa655a05615_23 : Rule := ⟨"有关单位和组织", .promotion, "引导", "当事人进行和解"⟩
theorem rule_eaa655a05615_23 (e : Evidence) :
    review check_eaa655a05615_23 e = .met ↔ fulfilled check_eaa655a05615_23 e :=
  met_iff check_eaa655a05615_23 e
example : tests check_eaa655a05615_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
