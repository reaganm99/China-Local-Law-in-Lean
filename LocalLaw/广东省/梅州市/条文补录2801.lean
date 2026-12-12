import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十一条（节选）　市、县级人民政府应当推动经营主体年度报告一次申报、数据共享制度。
推动职责核对
-/
def check_0d0b2a2cfba9_11 : Rule := ⟨"市、县级人民政府", .promotion, "推动", "经营主体年度报告一次申报、数据共享制度"⟩
theorem rule_0d0b2a2cfba9_11 (e : Evidence) :
    review check_0d0b2a2cfba9_11 e = .met ↔ fulfilled check_0d0b2a2cfba9_11 e :=
  met_iff check_0d0b2a2cfba9_11 e
example : tests check_0d0b2a2cfba9_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当支持行业领军企业、投融资机构、社会组织等参与孵化载体建设，
支持职责核对
-/
def check_ca920355f6b8_21 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "行业领军企业、投融资机构、社会组织等参与孵化载体建设"⟩
theorem rule_ca920355f6b8_21 (e : Evidence) :
    review check_ca920355f6b8_21 e = .met ↔ fulfilled check_ca920355f6b8_21 e :=
  met_iff check_ca920355f6b8_21 e
example : tests check_ca920355f6b8_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第三十条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见、回答询问。
派员职责核对
-/
def check_91a94061c1d1_30 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见、回答询问"⟩
theorem rule_91a94061c1d1_30 (e : Evidence) :
    review check_91a94061c1d1_30 e = .met ↔ fulfilled check_91a94061c1d1_30 e :=
  met_iff check_91a94061c1d1_30 e
example : tests check_91a94061c1d1_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四十九条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见、回答询问。
派员职责核对
-/
def check_91a94061c1d1_49 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见、回答询问"⟩
theorem rule_91a94061c1d1_49 (e : Evidence) :
    review check_91a94061c1d1_49 e = .met ↔ fulfilled check_91a94061c1d1_49 e :=
  met_iff check_91a94061c1d1_49 e
example : tests check_91a94061c1d1_49 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第五十二条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。
听取职责核对
-/
def check_91a94061c1d1_52 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_91a94061c1d1_52 (e : Evidence) :
    review check_91a94061c1d1_52 e = .met ↔ fulfilled check_91a94061c1d1_52 e :=
  met_iff check_91a94061c1d1_52 e
example : tests check_91a94061c1d1_52 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第三十条（节选）　市、县级人民政府应当鼓励整理、研究和利用客家围龙屋文化资源，
鼓励职责核对
-/
def check_45641bf89798_30 : Rule := ⟨"市、县级人民政府", .promotion, "鼓励", "整理、研究和利用客家围龙屋文化资源"⟩
theorem rule_45641bf89798_30 (e : Evidence) :
    review check_45641bf89798_30 e = .met ↔ fulfilled check_45641bf89798_30 e :=
  met_iff check_45641bf89798_30 e
example : tests check_45641bf89798_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第八条（节选）　市、县级人民政府及其有关部门，应当加强文明行为宣传教育，
加强工作力度核对
-/
def check_33f646c2e048_8 : Rule := ⟨"市、县级人民政府及其有关部门，", .strengthen, "加强", "文明行为宣传教育"⟩
theorem rule_33f646c2e048_8 (e : Evidence) :
    review check_33f646c2e048_8 e = .met ↔ fulfilled check_33f646c2e048_8 e :=
  met_iff check_33f646c2e048_8 e
example : tests check_33f646c2e048_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第七条（节选）　市、县级党史研究机构应当会同本级文化、退役军人事务等主管部门及时做好红色资源的调查、认定、记录、建档等工作。
会同职责核对
-/
def check_dc5c40e35aa3_7 : Rule := ⟨"市、县级党史研究机构", .coordination, "会同", "本级文化、退役军人事务等主管部门及时做好红色资源的调查、认定、记录、建档等工作"⟩
theorem rule_dc5c40e35aa3_7 (e : Evidence) :
    review check_dc5c40e35aa3_7 e = .met ↔ fulfilled check_dc5c40e35aa3_7 e :=
  met_iff check_dc5c40e35aa3_7 e
example : tests check_dc5c40e35aa3_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
