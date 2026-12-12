import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第二十四条（节选）　市、县（区）人民政府应当支持电子信息、水饮料及食品、先进材料、机械与模具、生态旅游、现代农业等产业园区建立线上线下相结合的人才集聚平台。
支持职责核对
-/
def check_f33efc3ecf96_24 : Rule := ⟨"市、县（区）人民政府", .assistance, "支持", "电子信息、水饮料及食品、先进材料、机械与模具、生态旅游、现代农业等产业园区建立线上线下相结合的人才集聚平台"⟩
theorem rule_f33efc3ecf96_24 (e : Evidence) :
    review check_f33efc3ecf96_24 e = .met ↔ fulfilled check_f33efc3ecf96_24 e :=
  met_iff check_f33efc3ecf96_24 e
example : tests check_f33efc3ecf96_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第二十四条（节选）　市、县（区）人民政府应当鼓励和支持农产品区域公用品牌所有者将农产品气候品质评价及其结果应用纳入品牌建设，
鼓励支持职责核对
-/
def check_efb98bcf45d6_24 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励和支持", "农产品区域公用品牌所有者将农产品气候品质评价及其结果应用纳入品牌建设"⟩
theorem rule_efb98bcf45d6_24 (e : Evidence) :
    review check_efb98bcf45d6_24 e = .met ↔ fulfilled check_efb98bcf45d6_24 e :=
  met_iff check_efb98bcf45d6_24 e
example : tests check_efb98bcf45d6_24 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_e7f25b64f67b_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_e7f25b64f67b_29 (e : Evidence) :
    review check_e7f25b64f67b_29 e = .met ↔ fulfilled check_e7f25b64f67b_29 e :=
  met_iff check_e7f25b64f67b_29 e
example : tests check_e7f25b64f67b_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七十四条（节选）　市人民代表大会常务委员会应当统筹基层立法联系点的建立运行、联系协调等工作，
统筹职责核对
-/
def check_e7f25b64f67b_74 : Rule := ⟨"市人民代表大会常务委员会", .coordination, "统筹", "基层立法联系点的建立运行、联系协调等工作"⟩
theorem rule_e7f25b64f67b_74 (e : Evidence) :
    review check_e7f25b64f67b_74 e = .met ↔ fulfilled check_e7f25b64f67b_74 e :=
  met_iff check_e7f25b64f67b_74 e
example : tests check_e7f25b64f67b_74 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第十条（节选）　市、县（区）人民政府应当组织有关部门加强恐龙地质遗迹保护法律法规和科学知识的宣传教育，
组织职责核对
-/
def check_ba3344b437b2_10 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "有关部门加强恐龙地质遗迹保护法律法规和科学知识的宣传教育"⟩
theorem rule_ba3344b437b2_10 (e : Evidence) :
    review check_ba3344b437b2_10 e = .met ↔ fulfilled check_ba3344b437b2_10 e :=
  met_iff check_ba3344b437b2_10 e
example : tests check_ba3344b437b2_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第十三条（节选）　家庭应当引导未成年学生科学规范使用电子产品。
引导职责核对
-/
def check_d4e6b0b673cf_13 : Rule := ⟨"家庭", .promotion, "引导", "未成年学生科学规范使用电子产品"⟩
theorem rule_d4e6b0b673cf_13 (e : Evidence) :
    review check_d4e6b0b673cf_13 e = .met ↔ fulfilled check_d4e6b0b673cf_13 e :=
  met_iff check_d4e6b0b673cf_13 e
example : tests check_d4e6b0b673cf_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十一条（节选）　广播、电视、报刊、网络等媒体应当加强公益宣传，
加强工作力度核对
-/
def check_55b6f8f85cc9_11 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "公益宣传"⟩
theorem rule_55b6f8f85cc9_11 (e : Evidence) :
    review check_55b6f8f85cc9_11 e = .met ↔ fulfilled check_55b6f8f85cc9_11 e :=
  met_iff check_55b6f8f85cc9_11 e
example : tests check_55b6f8f85cc9_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十九条（节选）　市、相关县（区）人民政府应当协同推进乡村振兴和新型城镇化建设，
协同职责核对
-/
def check_55b6f8f85cc9_29 : Rule := ⟨"市、相关县（区）人民政府", .coordination, "协同", "推进乡村振兴和新型城镇化建设"⟩
theorem rule_55b6f8f85cc9_29 (e : Evidence) :
    review check_55b6f8f85cc9_29 e = .met ↔ fulfilled check_55b6f8f85cc9_29 e :=
  met_iff check_55b6f8f85cc9_29 e
example : tests check_55b6f8f85cc9_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第十九条（节选）　市、县（区）人民政府应当组织有关主管部门建立用电需求意向信息共享机制，
组织职责核对
-/
def check_b7c49c099cb0_19 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "有关主管部门建立用电需求意向信息共享机制"⟩
theorem rule_b7c49c099cb0_19 (e : Evidence) :
    review check_b7c49c099cb0_19 e = .met ↔ fulfilled check_b7c49c099cb0_19 e :=
  met_iff check_b7c49c099cb0_19 e
example : tests check_b7c49c099cb0_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第十七条（节选）　文化行政主管部门应当会同有关部门进行调查，
会同职责核对
-/
def check_3639ae57cd04_17 : Rule := ⟨"文化行政主管部门", .coordination, "会同有关部门", "进行调查"⟩
theorem rule_3639ae57cd04_17 (e : Evidence) :
    review check_3639ae57cd04_17 e = .met ↔ fulfilled check_3639ae57cd04_17 e :=
  met_iff check_3639ae57cd04_17 e
example : tests check_3639ae57cd04_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第三十六条（节选）　广播、电视、报刊、互联网等新闻媒体应当加强革命旧址的宣传推介，
加强工作力度核对
-/
def check_3639ae57cd04_36 : Rule := ⟨"广播、电视、报刊、互联网等新闻媒体", .strengthen, "加强", "革命旧址的宣传推介"⟩
theorem rule_3639ae57cd04_36 (e : Evidence) :
    review check_3639ae57cd04_36 e = .met ↔ fulfilled check_3639ae57cd04_36 e :=
  met_iff check_3639ae57cd04_36 e
example : tests check_3639ae57cd04_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
