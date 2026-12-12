import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十三条（节选）　市、县（区）人民政府应当鼓励和支持利用海滨、山林、温泉、中药和医疗资源，
鼓励支持职责核对
-/
def check_6d8022041311_23 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励和支持", "利用海滨、山林、温泉、中药和医疗资源"⟩
theorem rule_6d8022041311_23 (e : Evidence) :
    review check_6d8022041311_23 e = .met ↔ fulfilled check_6d8022041311_23 e :=
  met_iff check_6d8022041311_23 e
example : tests check_6d8022041311_23 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第二十四条（节选）　市、县（区）人民政府应当推进文化和旅游融合发展，
推进职责核对
-/
def check_6d8022041311_24 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "文化和旅游融合发展"⟩
theorem rule_6d8022041311_24 (e : Evidence) :
    review check_6d8022041311_24 e = .met ↔ fulfilled check_6d8022041311_24 e :=
  met_iff check_6d8022041311_24 e
example : tests check_6d8022041311_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十条（节选）　市、县（区）人民政府应当鼓励和支持依托各类大型会议、博览交易、文艺演出、科技交流、文化节庆等活动，
鼓励支持职责核对
-/
def check_6d8022041311_30 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励和支持", "依托各类大型会议、博览交易、文艺演出、科技交流、文化节庆等活动"⟩
theorem rule_6d8022041311_30 (e : Evidence) :
    review check_6d8022041311_30 e = .met ↔ fulfilled check_6d8022041311_30 e :=
  met_iff check_6d8022041311_30 e
example : tests check_6d8022041311_30 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三十四条（节选）　市、县（区）人民政府应当鼓励和支持社会力量挖掘地方特色餐饮文化，
鼓励支持职责核对
-/
def check_6d8022041311_34 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励和支持", "社会力量挖掘地方特色餐饮文化"⟩
theorem rule_6d8022041311_34 (e : Evidence) :
    review check_6d8022041311_34 e = .met ↔ fulfilled check_6d8022041311_34 e :=
  met_iff check_6d8022041311_34 e
example : tests check_6d8022041311_34 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四十三条（节选）　市、县（区）人民政府文化和旅游主管部门应当鼓励和支持旅行社创新产品业态和经营模式，
鼓励支持职责核对
-/
def check_6d8022041311_43 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门", .combined, "鼓励和支持", "旅行社创新产品业态和经营模式"⟩
theorem rule_6d8022041311_43 (e : Evidence) :
    review check_6d8022041311_43 e = .met ↔ fulfilled check_6d8022041311_43 e :=
  met_iff check_6d8022041311_43 e
example : tests check_6d8022041311_43 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第二十九条（节选）　市、县（区）人民政府及其体育、文化和旅游等部门应当鼓励发展体育旅游，
鼓励职责核对
-/
def check_786d8fad970a_29 : Rule := ⟨"市、县（区）人民政府及其体育、文化和旅游等部门", .promotion, "鼓励", "发展体育旅游"⟩
theorem rule_786d8fad970a_29 (e : Evidence) :
    review check_786d8fad970a_29 e = .met ↔ fulfilled check_786d8fad970a_29 e :=
  met_iff check_786d8fad970a_29 e
example : tests check_786d8fad970a_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第三十条（节选）　市、县（区）人民政府体育、卫生健康等有关部门应当推动体卫融合的疾病管理与健康服务模式，
推动职责核对
-/
def check_786d8fad970a_30 : Rule := ⟨"市、县（区）人民政府体育、卫生健康等有关部门", .promotion, "推动", "体卫融合的疾病管理与健康服务模式"⟩
theorem rule_786d8fad970a_30 (e : Evidence) :
    review check_786d8fad970a_30 e = .met ↔ fulfilled check_786d8fad970a_30 e :=
  met_iff check_786d8fad970a_30 e
example : tests check_786d8fad970a_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_7c2358d84109_13 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_7c2358d84109_13 (e : Evidence) :
    review check_7c2358d84109_13 e = .met ↔ fulfilled check_7c2358d84109_13 e :=
  met_iff check_7c2358d84109_13 e
example : tests check_7c2358d84109_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第二十七条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_7c2358d84109_27 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_7c2358d84109_27 (e : Evidence) :
    review check_7c2358d84109_27 e = .met ↔ fulfilled check_7c2358d84109_27 e :=
  met_iff check_7c2358d84109_27 e
example : tests check_7c2358d84109_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第十八条（节选）　编制风景名胜区规划，涉及不可移动文物的，应当征求所在地文物行政部门的意见。
征求职责核对
-/
def check_02008b6a3c1d_18 : Rule := ⟨"编制风景名胜区规划，涉及不可移动文物的，", .procedure, "征求", "所在地文物行政部门的意见"⟩
theorem rule_02008b6a3c1d_18 (e : Evidence) :
    review check_02008b6a3c1d_18 e = .met ↔ fulfilled check_02008b6a3c1d_18 e :=
  met_iff check_02008b6a3c1d_18 e
example : tests check_02008b6a3c1d_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二十五条（节选）　市、县（区）人民政府农业农村主管部门应当会同市场监督管理、大数据等部门采取数字化管理手段开展溯源管理，
会同职责核对
-/
def check_c8919a5c769c_25 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", .coordination, "会同", "市场监督管理、大数据等部门采取数字化管理手段开展溯源管理"⟩
theorem rule_c8919a5c769c_25 (e : Evidence) :
    review check_c8919a5c769c_25 e = .met ↔ fulfilled check_c8919a5c769c_25 e :=
  met_iff check_c8919a5c769c_25 e
example : tests check_c8919a5c769c_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第五条（节选）　市、区人民政府应当加强对海岸带保护与利用管理工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_12cac828da32_5 : Rule := ⟨"市、区人民政府", .strengthen, "加强", "对海岸带保护与利用管理工作的组织领导和统筹协调"⟩
theorem rule_12cac828da32_5 (e : Evidence) :
    review check_12cac828da32_5 e = .met ↔ fulfilled check_12cac828da32_5 e :=
  met_iff check_12cac828da32_5 e
example : tests check_12cac828da32_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十条（节选）　市、区人民政府应当统筹海岸带开发利用，
统筹职责核对
-/
def check_12cac828da32_40 : Rule := ⟨"市、区人民政府", .coordination, "统筹", "海岸带开发利用"⟩
theorem rule_12cac828da32_40 (e : Evidence) :
    review check_12cac828da32_40 e = .met ↔ fulfilled check_12cac828da32_40 e :=
  met_iff check_12cac828da32_40 e
example : tests check_12cac828da32_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第七条（节选）　县（区）人民政府，乡镇人民政府、街道办事处应当加强农村生活垃圾分类管理工作，
加强工作力度核对
-/
def check_39147acbc030_7 : Rule := ⟨"县（区）人民政府，乡镇人民政府、街道办事处", .strengthen, "加强", "农村生活垃圾分类管理工作"⟩
theorem rule_39147acbc030_7 (e : Evidence) :
    review check_39147acbc030_7 e = .met ↔ fulfilled check_39147acbc030_7 e :=
  met_iff check_39147acbc030_7 e
example : tests check_39147acbc030_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十七条（节选）　市、县（区）人民政府应当组织水利、生态环境、综合行政执法等部门和供水单位，
组织职责核对
-/
def check_bf14dc861168_27 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "水利、生态环境、综合行政执法等部门和供水单位"⟩
theorem rule_bf14dc861168_27 (e : Evidence) :
    review check_bf14dc861168_27 e = .met ↔ fulfilled check_bf14dc861168_27 e :=
  met_iff check_bf14dc861168_27 e
example : tests check_bf14dc861168_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
