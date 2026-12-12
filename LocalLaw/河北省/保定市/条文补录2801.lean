import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十一条（节选）　管委会应当加强政务信息公开建设，
加强工作力度核对
-/
def check_06886133f445_11 : Rule := ⟨"管委会", .strengthen, "加强", "政务信息公开建设"⟩
theorem rule_06886133f445_11 (e : Evidence) :
    review check_06886133f445_11 e = .met ↔ fulfilled check_06886133f445_11 e :=
  met_iff check_06886133f445_11 e
example : tests check_06886133f445_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十七条（节选）　市人民政府有关部门和管委会应当统筹高新区与周边地区基础设施、公共设施和其他配套设施的建设与管理，
统筹职责核对
-/
def check_06886133f445_17 : Rule := ⟨"市人民政府有关部门和管委会", .coordination, "统筹", "高新区与周边地区基础设施、公共设施和其他配套设施的建设与管理"⟩
theorem rule_06886133f445_17 (e : Evidence) :
    review check_06886133f445_17 e = .met ↔ fulfilled check_06886133f445_17 e :=
  met_iff check_06886133f445_17 e
example : tests check_06886133f445_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十三条（节选）　高新区应当强化科技资源开放和共享，
加强工作力度核对
-/
def check_06886133f445_23 : Rule := ⟨"高新区", .strengthen, "强化", "科技资源开放和共享"⟩
theorem rule_06886133f445_23 (e : Evidence) :
    review check_06886133f445_23 e = .met ↔ fulfilled check_06886133f445_23 e :=
  met_iff check_06886133f445_23 e
example : tests check_06886133f445_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三十六条（节选）　高新区应当加强知识产权保护力度，
加强工作力度核对
-/
def check_06886133f445_36 : Rule := ⟨"高新区", .strengthen, "加强", "知识产权保护力度"⟩
theorem rule_06886133f445_36 (e : Evidence) :
    review check_06886133f445_36 e = .met ↔ fulfilled check_06886133f445_36 e :=
  met_iff check_06886133f445_36 e
example : tests check_06886133f445_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第十一条（节选）　市、县级教育行政部门应当会同同级城乡规划主管部门定期对中小学校、幼儿园布局专项规划实施情况进行评估，
会同职责核对
-/
def check_8fee1b776d0f_11 : Rule := ⟨"市、县级教育行政部门", .coordination, "会同", "同级城乡规划主管部门定期对中小学校、幼儿园布局专项规划实施情况进行评估"⟩
theorem rule_8fee1b776d0f_11 (e : Evidence) :
    review check_8fee1b776d0f_11 e = .met ↔ fulfilled check_8fee1b776d0f_11 e :=
  met_iff check_8fee1b776d0f_11 e
example : tests check_8fee1b776d0f_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第八条（节选）　市、县级人民政府及其有关部门和新闻媒体应当加强对全民健身的宣传教育，
加强工作力度核对
-/
def check_1191758c33a3_8 : Rule := ⟨"市、县级人民政府及其有关部门和新闻媒体", .strengthen, "加强", "对全民健身的宣传教育"⟩
theorem rule_1191758c33a3_8 (e : Evidence) :
    review check_1191758c33a3_8 e = .met ↔ fulfilled check_1191758c33a3_8 e :=
  met_iff check_1191758c33a3_8 e
example : tests check_1191758c33a3_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第五十二条（节选）　市、县级人民政府教育行政部门应当鼓励和支持学校结合课程设置和教学计划，
鼓励支持职责核对
-/
def check_58cdca8ade8f_52 : Rule := ⟨"市、县级人民政府教育行政部门", .combined, "鼓励和支持", "学校结合课程设置和教学计划"⟩
theorem rule_58cdca8ade8f_52 (e : Evidence) :
    review check_58cdca8ade8f_52 e = .met ↔ fulfilled check_58cdca8ade8f_52 e :=
  met_iff check_58cdca8ade8f_52 e
example : tests check_58cdca8ade8f_52 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第七条（节选）　市、县级人民政府应当统筹城市发展布局、功能分区、用地配置和交通发展，
统筹职责核对
-/
def check_5d78b5f33c4b_7 : Rule := ⟨"市、县级人民政府", .coordination, "统筹", "城市发展布局、功能分区、用地配置和交通发展"⟩
theorem rule_5d78b5f33c4b_7 (e : Evidence) :
    review check_5d78b5f33c4b_7 e = .met ↔ fulfilled check_5d78b5f33c4b_7 e :=
  met_iff check_5d78b5f33c4b_7 e
example : tests check_5d78b5f33c4b_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十四条（节选）　市、县级人民政府应当推进城市公交专用道建设，
推进职责核对
-/
def check_5d78b5f33c4b_14 : Rule := ⟨"市、县级人民政府", .promotion, "推进", "城市公交专用道建设"⟩
theorem rule_5d78b5f33c4b_14 (e : Evidence) :
    review check_5d78b5f33c4b_14 e = .met ↔ fulfilled check_5d78b5f33c4b_14 e :=
  met_iff check_5d78b5f33c4b_14 e
example : tests check_5d78b5f33c4b_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三十二条（节选）　城市公园应当统筹布局、合理规划、功能齐全、设施完善，
统筹职责核对
-/
def check_c0c1300d0bb2_32 : Rule := ⟨"城市公园", .coordination, "统筹", "布局、合理规划、功能齐全、设施完善"⟩
theorem rule_c0c1300d0bb2_32 (e : Evidence) :
    review check_c0c1300d0bb2_32 e = .met ↔ fulfilled check_c0c1300d0bb2_32 e :=
  met_iff check_c0c1300d0bb2_32 e
example : tests check_c0c1300d0bb2_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第二十九条（节选）　城市环境卫生设施的产权单位，应当加强对环境卫生设施的管理，
加强工作力度核对
-/
def check_85481e54e05b_29 : Rule := ⟨"城市环境卫生设施的产权单位，", .strengthen, "加强", "对环境卫生设施的管理"⟩
theorem rule_85481e54e05b_29 (e : Evidence) :
    review check_85481e54e05b_29 e = .met ↔ fulfilled check_85481e54e05b_29 e :=
  met_iff check_85481e54e05b_29 e
example : tests check_85481e54e05b_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第十八条（节选）　在城市更新过程中物业权利人确需搬迁的，应当组织社会稳定风险评估，
组织职责核对
-/
def check_37a0abc9ece6_18 : Rule := ⟨"在城市更新过程中物业权利人确需搬迁的，", .coordination, "组织", "社会稳定风险评估"⟩
theorem rule_37a0abc9ece6_18 (e : Evidence) :
    review check_37a0abc9ece6_18 e = .met ↔ fulfilled check_37a0abc9ece6_18 e :=
  met_iff check_37a0abc9ece6_18 e
example : tests check_37a0abc9ece6_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第三十条（节选）　列入破产清算、企业改制、转让的工业遗产，处置前应当征求文物行政主管部门的意见。
征求职责核对
-/
def check_0f896e9abd33_30 : Rule := ⟨"列入破产清算、企业改制、转让的工业遗产，处置前", .procedure, "征求", "文物行政主管部门的意见"⟩
theorem rule_0f896e9abd33_30 (e : Evidence) :
    review check_0f896e9abd33_30 e = .met ↔ fulfilled check_0f896e9abd33_30 e :=
  met_iff check_0f896e9abd33_30 e
example : tests check_0f896e9abd33_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十条（节选）　市、县级精神文明建设委员会办事机构应当会同妇联、民政等单位积极开展文明家庭创建活动，
会同职责核对
-/
def check_2d968b67fcb9_30 : Rule := ⟨"市、县级精神文明建设委员会办事机构", .coordination, "会同", "妇联、民政等单位积极开展文明家庭创建活动"⟩
theorem rule_2d968b67fcb9_30 (e : Evidence) :
    review check_2d968b67fcb9_30 e = .met ↔ fulfilled check_2d968b67fcb9_30 e :=
  met_iff check_2d968b67fcb9_30 e
example : tests check_2d968b67fcb9_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第二十二条（节选）　市、县级人民政府应当推进河道内村庄迁建。
推进职责核对
-/
def check_75e68386fdae_22 : Rule := ⟨"市、县级人民政府", .promotion, "推进", "河道内村庄迁建"⟩
theorem rule_75e68386fdae_22 (e : Evidence) :
    review check_75e68386fdae_22 e = .met ↔ fulfilled check_75e68386fdae_22 e :=
  met_iff check_75e68386fdae_22 e
example : tests check_75e68386fdae_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十二条（节选）　市、县级人民政府应当推进生态环境管理智能化建设，
推进职责核对
-/
def check_78435a9a53f3_12 : Rule := ⟨"市、县级人民政府", .promotion, "推进", "生态环境管理智能化建设"⟩
theorem rule_78435a9a53f3_12 (e : Evidence) :
    review check_78435a9a53f3_12 e = .met ↔ fulfilled check_78435a9a53f3_12 e :=
  met_iff check_78435a9a53f3_12 e
example : tests check_78435a9a53f3_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二十九条（节选）　市、县级人民政府生态环境主管部门应当指导县级城镇排水与污水处理主管部门治理农村生活污水。
指导职责核对
-/
def check_78435a9a53f3_29 : Rule := ⟨"市、县级人民政府生态环境主管部门", .assistance, "指导", "县级城镇排水与污水处理主管部门治理农村生活污水"⟩
theorem rule_78435a9a53f3_29 (e : Evidence) :
    review check_78435a9a53f3_29 e = .met ↔ fulfilled check_78435a9a53f3_29 e :=
  met_iff check_78435a9a53f3_29 e
example : tests check_78435a9a53f3_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
