import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第六条（节选）　居（村）民委员会、业主委员会、物业服务人应当配合做好犬只信息登记、养犬知识宣传等工作；
配合职责核对
-/
def check_04aa9fbc68e8_6 : Rule := ⟨"居（村）民委员会、业主委员会、物业服务人", .assistance, "配合", "做好犬只信息登记、养犬知识宣传等工作"⟩
theorem rule_04aa9fbc68e8_6 (e : Evidence) :
    review check_04aa9fbc68e8_6 e = .met ↔ fulfilled check_04aa9fbc68e8_6 e :=
  met_iff check_04aa9fbc68e8_6 e
example : tests check_04aa9fbc68e8_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_cfaec50ad22c_14 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_cfaec50ad22c_14 (e : Evidence) :
    review check_cfaec50ad22c_14 e = .met ↔ fulfilled check_cfaec50ad22c_14 e :=
  met_iff check_cfaec50ad22c_14 e
example : tests check_cfaec50ad22c_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第二十四条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_cfaec50ad22c_24 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_cfaec50ad22c_24 (e : Evidence) :
    review check_cfaec50ad22c_24 e = .met ↔ fulfilled check_cfaec50ad22c_24 e :=
  met_iff check_cfaec50ad22c_24 e
example : tests check_cfaec50ad22c_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十七条（节选）　人大街道工委应当加强自身建设，
加强工作力度核对
-/
def check_896356ca6346_17 : Rule := ⟨"人大街道工委", .strengthen, "加强", "自身建设"⟩
theorem rule_896356ca6346_17 (e : Evidence) :
    review check_896356ca6346_17 e = .met ↔ fulfilled check_896356ca6346_17 e :=
  met_iff check_896356ca6346_17 e
example : tests check_896356ca6346_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十九条（节选）　街道办事处和区其他国家机关派驻街道工作机构召开重要会议，应当邀请人大街道工委主任、副主任和辖区内的人大代表参加，
邀请职责核对
-/
def check_896356ca6346_19 : Rule := ⟨"街道办事处和区其他国家机关派驻街道工作机构召开重要会议，", .procedure, "邀请", "人大街道工委主任、副主任和辖区内的人大代表参加"⟩
theorem rule_896356ca6346_19 (e : Evidence) :
    review check_896356ca6346_19 e = .met ↔ fulfilled check_896356ca6346_19 e :=
  met_iff check_896356ca6346_19 e
example : tests check_896356ca6346_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第十九条（节选）　市、区精神文明建设工作机构应当统筹组织开展精神文明创建活动，
统筹职责核对
-/
def check_f4bd6b296c9f_19 : Rule := ⟨"市、区精神文明建设工作机构", .coordination, "统筹", "组织开展精神文明创建活动"⟩
theorem rule_f4bd6b296c9f_19 (e : Evidence) :
    review check_f4bd6b296c9f_19 e = .met ↔ fulfilled check_f4bd6b296c9f_19 e :=
  met_iff check_f4bd6b296c9f_19 e
example : tests check_f4bd6b296c9f_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第八条（节选）　编制国土空间规划时，应当统筹考虑数字基础设施的空间布局安排，
统筹职责核对
-/
def check_5c48229f8231_8 : Rule := ⟨"编制国土空间规划时，", .coordination, "统筹", "考虑数字基础设施的空间布局安排"⟩
theorem rule_5c48229f8231_8 (e : Evidence) :
    review check_5c48229f8231_8 e = .met ↔ fulfilled check_5c48229f8231_8 e :=
  met_iff check_5c48229f8231_8 e
example : tests check_5c48229f8231_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十九条（节选）　市、区人民政府应当推动云计算产业园区、高新技术产业开发区、未来产业园区、农业综合开发园区等数字化建设，
推动职责核对
-/
def check_5c48229f8231_19 : Rule := ⟨"市、区人民政府", .promotion, "推动", "云计算产业园区、高新技术产业开发区、未来产业园区、农业综合开发园区等数字化建设"⟩
theorem rule_5c48229f8231_19 (e : Evidence) :
    review check_5c48229f8231_19 e = .met ↔ fulfilled check_5c48229f8231_19 e :=
  met_iff check_5c48229f8231_19 e
example : tests check_5c48229f8231_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十三条（节选）　市、区人民政府应当推动公共区域、公共场所免费无线网络全覆盖，
推动职责核对
-/
def check_5c48229f8231_23 : Rule := ⟨"市、区人民政府", .promotion, "推动", "公共区域、公共场所免费无线网络全覆盖"⟩
theorem rule_5c48229f8231_23 (e : Evidence) :
    review check_5c48229f8231_23 e = .met ↔ fulfilled check_5c48229f8231_23 e :=
  met_iff check_5c48229f8231_23 e
example : tests check_5c48229f8231_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第九条（节选）　编制公共信用信息补充目录，应当征求相关市场主体、行业协会商会、法律服务机构、专家学者和社会公众的意见。
征求职责核对
-/
def check_7d8aeb5944ad_9 : Rule := ⟨"编制公共信用信息补充目录，", .procedure, "征求", "相关市场主体、行业协会商会、法律服务机构、专家学者和社会公众的意见"⟩
theorem rule_7d8aeb5944ad_9 (e : Evidence) :
    review check_7d8aeb5944ad_9 e = .met ↔ fulfilled check_7d8aeb5944ad_9 e :=
  met_iff check_7d8aeb5944ad_9 e
example : tests check_7d8aeb5944ad_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十三条（节选）　编制本市失信惩戒措施补充清单，应当征求相关市场主体、行业协会商会、法律服务机构、专家学者和社会公众的意见。
征求职责核对
-/
def check_7d8aeb5944ad_23 : Rule := ⟨"编制本市失信惩戒措施补充清单，", .procedure, "征求", "相关市场主体、行业协会商会、法律服务机构、专家学者和社会公众的意见"⟩
theorem rule_7d8aeb5944ad_23 (e : Evidence) :
    review check_7d8aeb5944ad_23 e = .met ↔ fulfilled check_7d8aeb5944ad_23 e :=
  met_iff check_7d8aeb5944ad_23 e
example : tests check_7d8aeb5944ad_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
