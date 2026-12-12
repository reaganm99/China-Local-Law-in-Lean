import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第十二条（节选）　发展改革、自然资源、生态环境、交通运输等部门在编制相关专项规划时，应当征求同级旅游主管部门意见，
征求职责核对
-/
def check_3a54d505a63c_12 : Rule := ⟨"发展改革、自然资源、生态环境、交通运输等部门在编制相关专项规划时，", .procedure, "征求", "同级旅游主管部门意见"⟩
theorem rule_3a54d505a63c_12 (e : Evidence) :
    review check_3a54d505a63c_12 e = .met ↔ fulfilled check_3a54d505a63c_12 e :=
  met_iff check_3a54d505a63c_12 e
example : tests check_3a54d505a63c_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第十五条（节选）　市、县（市、区）人民政府应当鼓励和支持依托壮乡风情资源优势，
鼓励支持职责核对
-/
def check_3a54d505a63c_15 : Rule := ⟨"市、县（市、区）人民政府", .combined, "鼓励和支持", "依托壮乡风情资源优势"⟩
theorem rule_3a54d505a63c_15 (e : Evidence) :
    review check_3a54d505a63c_15 e = .met ↔ fulfilled check_3a54d505a63c_15 e :=
  met_iff check_3a54d505a63c_15 e
example : tests check_3a54d505a63c_15 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第十七条（节选）　市、县（市、区）人民政府应当鼓励和支持利用生态资源、民族医药和医疗产业资源，
鼓励支持职责核对
-/
def check_3a54d505a63c_17 : Rule := ⟨"市、县（市、区）人民政府", .combined, "鼓励和支持", "利用生态资源、民族医药和医疗产业资源"⟩
theorem rule_3a54d505a63c_17 (e : Evidence) :
    review check_3a54d505a63c_17 e = .met ↔ fulfilled check_3a54d505a63c_17 e :=
  met_iff check_3a54d505a63c_17 e
example : tests check_3a54d505a63c_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当推动自驾旅游服务保障体系建设，
推动职责核对
-/
def check_3a54d505a63c_36 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "自驾旅游服务保障体系建设"⟩
theorem rule_3a54d505a63c_36 (e : Evidence) :
    review check_3a54d505a63c_36 e = .met ↔ fulfilled check_3a54d505a63c_36 e :=
  met_iff check_3a54d505a63c_36 e
example : tests check_3a54d505a63c_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第四条（节选）　市、县（区）人民政府应当加强对管廊管理工作的组织领导和统筹协调。
加强工作力度核对
-/
def check_a61a62e2ed06_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "对管廊管理工作的组织领导和统筹协调"⟩
theorem rule_a61a62e2ed06_4 (e : Evidence) :
    review check_a61a62e2ed06_4 e = .met ↔ fulfilled check_a61a62e2ed06_4 e :=
  met_iff check_a61a62e2ed06_4 e
example : tests check_a61a62e2ed06_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十一条（节选）　专门委员会审议法规案时，应当邀请提案人列席会议，
邀请职责核对
-/
def check_1cf7b48db569_21 : Rule := ⟨"专门委员会审议法规案时，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_1cf7b48db569_21 (e : Evidence) :
    review check_1cf7b48db569_21 e = .met ↔ fulfilled check_1cf7b48db569_21 e :=
  met_iff check_1cf7b48db569_21 e
example : tests check_1cf7b48db569_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1cf7b48db569_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1cf7b48db569_25 (e : Evidence) :
    review check_1cf7b48db569_25 e = .met ↔ fulfilled check_1cf7b48db569_25 e :=
  met_iff check_1cf7b48db569_25 e
example : tests check_1cf7b48db569_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三十三条（节选）　专门委员会审议法规案时，应当邀请提案人列席会议，
邀请职责核对
-/
def check_1cf7b48db569_33 : Rule := ⟨"专门委员会审议法规案时，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_1cf7b48db569_33 (e : Evidence) :
    review check_1cf7b48db569_33 e = .met ↔ fulfilled check_1cf7b48db569_33 e :=
  met_iff check_1cf7b48db569_33 e
example : tests check_1cf7b48db569_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第四十六条（节选）　拟提请常务委员会会议审议通过的法规案，法制委员会应当组织有关的专门委员会、常务委员会法制工作机构、政府有关部门、专家等召开会议研究修改。
组织职责核对
-/
def check_1cf7b48db569_46 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，法制委员会", .coordination, "组织", "有关的专门委员会、常务委员会法制工作机构、政府有关部门、专家等召开会议研究修改"⟩
theorem rule_1cf7b48db569_46 (e : Evidence) :
    review check_1cf7b48db569_46 e = .met ↔ fulfilled check_1cf7b48db569_46 e :=
  met_iff check_1cf7b48db569_46 e
example : tests check_1cf7b48db569_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第四十二条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民制定村规民约，
指导职责核对
-/
def check_51533e75f860_42 : Rule := ⟨"乡（镇）人民政府、街道办事处", .assistance, "指导", "村（居）民制定村规民约"⟩
theorem rule_51533e75f860_42 (e : Evidence) :
    review check_51533e75f860_42 e = .met ↔ fulfilled check_51533e75f860_42 e :=
  met_iff check_51533e75f860_42 e
example : tests check_51533e75f860_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十七条（节选）　市、县（市、区）人民政府应当推进老年助餐服务业发展，
推进职责核对
-/
def check_ee41caa27c41_17 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "老年助餐服务业发展"⟩
theorem rule_ee41caa27c41_17 (e : Evidence) :
    review check_ee41caa27c41_17 e = .met ↔ fulfilled check_ee41caa27c41_17 e :=
  met_iff check_ee41caa27c41_17 e
example : tests check_ee41caa27c41_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十七条（节选）　市、县人民政府应当支持民族中等职业学校开展勤工俭学、办好校办产业和实习基地，
支持职责核对
-/
def check_e5cc2164df2d_17 : Rule := ⟨"市、县人民政府", .assistance, "支持", "民族中等职业学校开展勤工俭学、办好校办产业和实习基地"⟩
theorem rule_e5cc2164df2d_17 (e : Evidence) :
    review check_e5cc2164df2d_17 e = .met ↔ fulfilled check_e5cc2164df2d_17 e :=
  met_iff check_e5cc2164df2d_17 e
example : tests check_e5cc2164df2d_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第三十八条（节选）　市、县（区）人民政府的教育、财政、发展改革和审计等部门，对民族教育专项资金的划拨、使用和效益应当加强监督、检查和审计。
加强工作力度核对
-/
def check_e5cc2164df2d_38 : Rule := ⟨"市、县（区）人民政府的教育、财政、发展改革和审计等部门，对民族教育专项资金的划拨、使用和效益", .strengthen, "加强", "监督、检查和审计"⟩
theorem rule_e5cc2164df2d_38 (e : Evidence) :
    review check_e5cc2164df2d_38 e = .met ↔ fulfilled check_e5cc2164df2d_38 e :=
  met_iff check_e5cc2164df2d_38 e
example : tests check_e5cc2164df2d_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第八条（节选）　爱卫会应当加强爱国卫生信息化建设，
加强工作力度核对
-/
def check_5c3f6b84805c_8 : Rule := ⟨"爱卫会", .strengthen, "加强", "爱国卫生信息化建设"⟩
theorem rule_5c3f6b84805c_8 (e : Evidence) :
    review check_5c3f6b84805c_8 e = .met ↔ fulfilled check_5c3f6b84805c_8 e :=
  met_iff check_5c3f6b84805c_8 e
example : tests check_5c3f6b84805c_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第二十六条（节选）　爱卫会应当组织开展健康村、健康社区、健康单位、健康学校、健康家庭等建设，
组织开展职责核对
-/
def check_5c3f6b84805c_26 : Rule := ⟨"爱卫会", .combined, "组织开展", "健康村、健康社区、健康单位、健康学校、健康家庭等建设"⟩
theorem rule_5c3f6b84805c_26 (e : Evidence) :
    review check_5c3f6b84805c_26 e = .met ↔ fulfilled check_5c3f6b84805c_26 e :=
  met_iff check_5c3f6b84805c_26 e
example : tests check_5c3f6b84805c_26 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第五条（节选）　市、城区人民政府应当加强对违法建设查处工作的组织领导和监督检查。
加强工作力度核对
-/
def check_c3eb31063bae_5 : Rule := ⟨"市、城区人民政府", .strengthen, "加强", "对违法建设查处工作的组织领导和监督检查"⟩
theorem rule_c3eb31063bae_5 (e : Evidence) :
    review check_c3eb31063bae_5 e = .met ↔ fulfilled check_c3eb31063bae_5 e :=
  met_iff check_c3eb31063bae_5 e
example : tests check_c3eb31063bae_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第四十七条（节选）　发生道路交通拥堵时，道路周边单位、住宅小区应当配合交通警察疏导交通，
配合职责核对
-/
def check_c0ea741b3101_47 : Rule := ⟨"发生道路交通拥堵时，道路周边单位、住宅小区", .assistance, "配合", "交通警察疏导交通"⟩
theorem rule_c0ea741b3101_47 (e : Evidence) :
    review check_c0ea741b3101_47 e = .met ↔ fulfilled check_c0ea741b3101_47 e :=
  met_iff check_c0ea741b3101_47 e
example : tests check_c0ea741b3101_47 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
