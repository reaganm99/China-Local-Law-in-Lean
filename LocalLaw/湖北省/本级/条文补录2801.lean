import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第八条（节选）　省、市人民政府及其有关部门应当支持示范区人才的交流和使用。
支持职责核对
-/
def check_db4bbb9103b7_8 : Rule := ⟨"省、市人民政府及其有关部门", .assistance, "支持", "示范区人才的交流和使用"⟩
theorem rule_db4bbb9103b7_8 (e : Evidence) :
    review check_db4bbb9103b7_8 e = .met ↔ fulfilled check_db4bbb9103b7_8 e :=
  met_iff check_db4bbb9103b7_8 e
example : tests check_db4bbb9103b7_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六条（节选）　省人民政府、自贸试验区片区所在地的市人民政府（以下简称市人民政府）应当加强对自贸试验区建设的组织领导，
加强工作力度核对
-/
def check_42a3bf1a96dd_6 : Rule := ⟨"省人民政府、自贸试验区片区所在地的市人民政府（以下简称市人民政府）", .strengthen, "加强", "对自贸试验区建设的组织领导"⟩
theorem rule_42a3bf1a96dd_6 (e : Evidence) :
    review check_42a3bf1a96dd_6 e = .met ↔ fulfilled check_42a3bf1a96dd_6 e :=
  met_iff check_42a3bf1a96dd_6 e
example : tests check_42a3bf1a96dd_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十五条（节选）　自贸试验区应当加强知识产权保护工作，
加强工作力度核对
-/
def check_42a3bf1a96dd_65 : Rule := ⟨"自贸试验区", .strengthen, "加强", "知识产权保护工作"⟩
theorem rule_42a3bf1a96dd_65 (e : Evidence) :
    review check_42a3bf1a96dd_65 e = .met ↔ fulfilled check_42a3bf1a96dd_65 e :=
  met_iff check_42a3bf1a96dd_65 e
example : tests check_42a3bf1a96dd_65 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第六条（节选）　县级以上人民政府及其有关部门、学校以及新闻媒体等应当加强专利宣传教育，
加强工作力度核对
-/
def check_5516b293877e_6 : Rule := ⟨"县级以上人民政府及其有关部门、学校以及新闻媒体等", .strengthen, "加强", "专利宣传教育"⟩
theorem rule_5516b293877e_6 (e : Evidence) :
    review check_5516b293877e_6 e = .met ↔ fulfilled check_5516b293877e_6 e :=
  met_iff check_5516b293877e_6 e
example : tests check_5516b293877e_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十六条（节选）　对涉及学生利益的重要决策事项，学校应当听取家长委员会的意见。
听取职责核对
-/
def check_ff0a24b463c4_36 : Rule := ⟨"对涉及学生利益的重要决策事项，学校", .procedure, "听取", "家长委员会的意见"⟩
theorem rule_ff0a24b463c4_36 (e : Evidence) :
    review check_ff0a24b463c4_36 e = .met ↔ fulfilled check_ff0a24b463c4_36 e :=
  met_iff check_ff0a24b463c4_36 e
example : tests check_ff0a24b463c4_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第十一条（节选）　乡村振兴规划的编制和修改，应当征求乡村居民、专家以及其他利益相关方的意见，
征求职责核对
-/
def check_e980e999d395_11 : Rule := ⟨"乡村振兴规划的编制和修改，", .procedure, "征求", "乡村居民、专家以及其他利益相关方的意见"⟩
theorem rule_e980e999d395_11 (e : Evidence) :
    review check_e980e999d395_11 e = .met ↔ fulfilled check_e980e999d395_11 e :=
  met_iff check_e980e999d395_11 e
example : tests check_e980e999d395_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第四十条（节选）　县（市、区）、乡镇人民政府和街道办事处应当加强农村群众性自治组织建设，
加强工作力度核对
-/
def check_e980e999d395_40 : Rule := ⟨"县（市、区）、乡镇人民政府和街道办事处", .strengthen, "加强", "农村群众性自治组织建设"⟩
theorem rule_e980e999d395_40 (e : Evidence) :
    review check_e980e999d395_40 e = .met ↔ fulfilled check_e980e999d395_40 e :=
  met_iff check_e980e999d395_40 e
example : tests check_e980e999d395_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第六十四条（节选）　县级以上人民政府应当统筹农业农村各项土地利用活动，
统筹职责核对
-/
def check_e980e999d395_64 : Rule := ⟨"县级以上人民政府", .coordination, "统筹", "农业农村各项土地利用活动"⟩
theorem rule_e980e999d395_64 (e : Evidence) :
    review check_e980e999d395_64 e = .met ↔ fulfilled check_e980e999d395_64 e :=
  met_iff check_e980e999d395_64 e
example : tests check_e980e999d395_64 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第三十条（节选）　组成人员所在单位应当支持其依法履行职责，
支持职责核对
-/
def check_d82efa15a255_30 : Rule := ⟨"组成人员所在单位", .assistance, "支持", "其依法履行职责"⟩
theorem rule_d82efa15a255_30 (e : Evidence) :
    review check_d82efa15a255_30 e = .met ↔ fulfilled check_d82efa15a255_30 e :=
  met_iff check_d82efa15a255_30 e
example : tests check_d82efa15a255_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_52bf21deac90_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_52bf21deac90_25 (e : Evidence) :
    review check_52bf21deac90_25 e = .met ↔ fulfilled check_52bf21deac90_25 e :=
  met_iff check_52bf21deac90_25 e
example : tests check_52bf21deac90_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十七条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_52bf21deac90_37 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_52bf21deac90_37 (e : Evidence) :
    review check_52bf21deac90_37 e = .met ↔ fulfilled check_52bf21deac90_37 e :=
  met_iff check_52bf21deac90_37 e
example : tests check_52bf21deac90_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四十四条（节选）　常务委员会会议审议法规案，应当邀请有关的人民代表大会代表列席会议，
邀请职责核对
-/
def check_52bf21deac90_44 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的人民代表大会代表列席会议"⟩
theorem rule_52bf21deac90_44 (e : Evidence) :
    review check_52bf21deac90_44 e = .met ↔ fulfilled check_52bf21deac90_44 e :=
  met_iff check_52bf21deac90_44 e
example : tests check_52bf21deac90_44 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四十六条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
组织职责核对
-/
def check_52bf21deac90_46 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .coordination, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_52bf21deac90_46 (e : Evidence) :
    review check_52bf21deac90_46 e = .met ↔ fulfilled check_52bf21deac90_46 e :=
  met_iff check_52bf21deac90_46 e
example : tests check_52bf21deac90_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十九条（节选）　有关专门委员会应当听取报请批准机关的情况介绍，
听取职责核对
-/
def check_52bf21deac90_59 : Rule := ⟨"有关专门委员会", .procedure, "听取", "报请批准机关的情况介绍"⟩
theorem rule_52bf21deac90_59 (e : Evidence) :
    review check_52bf21deac90_59 e = .met ↔ fulfilled check_52bf21deac90_59 e :=
  met_iff check_52bf21deac90_59 e
example : tests check_52bf21deac90_59 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十一条（节选）　在常委会会议举行前，有关专门委员会和常委会有关工作机构应当组织调研、视察等活动，
组织职责核对
-/
def check_38997af1f283_11 : Rule := ⟨"在常委会会议举行前，有关专门委员会和常委会有关工作机构", .coordination, "组织", "调研、视察等活动"⟩
theorem rule_38997af1f283_11 (e : Evidence) :
    review check_38997af1f283_11 e = .met ↔ fulfilled check_38997af1f283_11 e :=
  met_iff check_38997af1f283_11 e
example : tests check_38997af1f283_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十七条（节选）　财政经济委员会进行初步审查时，应当邀请代表参加，
邀请职责核对
-/
def check_84590a6880d3_37 : Rule := ⟨"财政经济委员会进行初步审查时，", .procedure, "邀请", "代表参加"⟩
theorem rule_84590a6880d3_37 (e : Evidence) :
    review check_84590a6880d3_37 e = .met ↔ fulfilled check_84590a6880d3_37 e :=
  met_iff check_84590a6880d3_37 e
example : tests check_84590a6880d3_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十五条（节选）　劳务派遣单位以及用工单位工会应当组织劳务派遣职工加入工会，
组织职责核对
-/
def check_a5e0560f81e7_35 : Rule := ⟨"劳务派遣单位以及用工单位工会", .coordination, "组织", "劳务派遣职工加入工会"⟩
theorem rule_a5e0560f81e7_35 (e : Evidence) :
    review check_a5e0560f81e7_35 e = .met ↔ fulfilled check_a5e0560f81e7_35 e :=
  met_iff check_a5e0560f81e7_35 e
example : tests check_a5e0560f81e7_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第二十八条（节选）　董事会中没有职工代表的，董事会研究决定有关职工劳动报酬、劳动安全卫生和保险福利等涉及职工切身利益的事项，应当征求工会意见，
征求职责核对
-/
def check_b9e68fa0a43b_28 : Rule := ⟨"董事会中没有职工代表的，董事会研究决定有关职工劳动报酬、劳动安全卫生和保险福利等涉及职工切身利益的事项，", .procedure, "征求", "工会意见"⟩
theorem rule_b9e68fa0a43b_28 (e : Evidence) :
    review check_b9e68fa0a43b_28 e = .met ↔ fulfilled check_b9e68fa0a43b_28 e :=
  met_iff check_b9e68fa0a43b_28 e
example : tests check_b9e68fa0a43b_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第八条（节选）　报刊、广播、电视等媒体应当加强公共图书馆事业发展与服务的宣传，
加强工作力度核对
-/
def check_50741d75a530_8 : Rule := ⟨"报刊、广播、电视等媒体", .strengthen, "加强", "公共图书馆事业发展与服务的宣传"⟩
theorem rule_50741d75a530_8 (e : Evidence) :
    review check_50741d75a530_8 e = .met ↔ fulfilled check_50741d75a530_8 e :=
  met_iff check_50741d75a530_8 e
example : tests check_50741d75a530_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二十一条（节选）　公共图书馆应当加强纸质资源协调采购和数字资源联合采购，
加强工作力度核对
-/
def check_50741d75a530_21 : Rule := ⟨"公共图书馆", .strengthen, "加强", "纸质资源协调采购和数字资源联合采购"⟩
theorem rule_50741d75a530_21 (e : Evidence) :
    review check_50741d75a530_21 e = .met ↔ fulfilled check_50741d75a530_21 e :=
  met_iff check_50741d75a530_21 e
example : tests check_50741d75a530_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第三十七条（节选）　公共图书馆应当加强数字资源建设，
加强工作力度核对
-/
def check_50741d75a530_37 : Rule := ⟨"公共图书馆", .strengthen, "加强", "数字资源建设"⟩
theorem rule_50741d75a530_37 (e : Evidence) :
    review check_50741d75a530_37 e = .met ↔ fulfilled check_50741d75a530_37 e :=
  met_iff check_50741d75a530_37 e
example : tests check_50741d75a530_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当加强养老服务公益宣传，
加强工作力度核对
-/
def check_1fe3565e0c3c_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "养老服务公益宣传"⟩
theorem rule_1fe3565e0c3c_8 (e : Evidence) :
    review check_1fe3565e0c3c_8 e = .met ↔ fulfilled check_1fe3565e0c3c_8 e :=
  met_iff check_1fe3565e0c3c_8 e
example : tests check_1fe3565e0c3c_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第十九条（节选）　生态环境行政主管部门审批生态环境影响报告书、生态环境影响报告表，应当征求同级相关行政主管部门的意见。
征求职责核对
-/
def check_aefc36a52986_19 : Rule := ⟨"生态环境行政主管部门审批生态环境影响报告书、生态环境影响报告表，", .procedure, "征求", "同级相关行政主管部门的意见"⟩
theorem rule_aefc36a52986_19 (e : Evidence) :
    review check_aefc36a52986_19 e = .met ↔ fulfilled check_aefc36a52986_19 e :=
  met_iff check_aefc36a52986_19 e
example : tests check_aefc36a52986_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第四条（节选）　县级以上人民政府是本行政区域农村五保供养工作的责任主体，应当加强对农村五保供养工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_d1ef06c1e5ea_4 : Rule := ⟨"县级以上人民政府是本行政区域农村五保供养工作的责任主体，", .strengthen, "加强", "对农村五保供养工作的组织领导和统筹协调"⟩
theorem rule_d1ef06c1e5ea_4 (e : Evidence) :
    review check_d1ef06c1e5ea_4 e = .met ↔ fulfilled check_d1ef06c1e5ea_4 e :=
  met_iff check_d1ef06c1e5ea_4 e
example : tests check_d1ef06c1e5ea_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第二十七条（节选）　对规范性文件进行审查，备案审查工作机构、有关专工委应当加强调查研究，
加强工作力度核对
-/
def check_062169a98956_27 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、有关专工委", .strengthen, "加强", "调查研究"⟩
theorem rule_062169a98956_27 (e : Evidence) :
    review check_062169a98956_27 e = .met ↔ fulfilled check_062169a98956_27 e :=
  met_iff check_062169a98956_27 e
example : tests check_062169a98956_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第五条（节选）　土地利用必须统筹兼顾社会效益、环境效益、经济效益。
统筹职责核对
-/
def check_4631bcea6ac5_5 : Rule := ⟨"土地利用", .coordination, "统筹", "兼顾社会效益、环境效益、经济效益"⟩
theorem rule_4631bcea6ac5_5 (e : Evidence) :
    review check_4631bcea6ac5_5 e = .met ↔ fulfilled check_4631bcea6ac5_5 e :=
  met_iff check_4631bcea6ac5_5 e
example : tests check_4631bcea6ac5_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十九条（节选）　省会城市的城市规划应当统筹考虑省级以上国家机关用地布局和空间安排的需要。
统筹职责核对
-/
def check_8182a9dcd187_19 : Rule := ⟨"省会城市的城市规划", .coordination, "统筹", "考虑省级以上国家机关用地布局和空间安排的需要"⟩
theorem rule_8182a9dcd187_19 (e : Evidence) :
    review check_8182a9dcd187_19 e = .met ↔ fulfilled check_8182a9dcd187_19 e :=
  met_iff check_8182a9dcd187_19 e
example : tests check_8182a9dcd187_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第八条（节选）　各级人民政府及有关部门和媒体应当加强天然林保护的科普教育和生态文化宣传，
加强工作力度核对
-/
def check_a4ed74d30762_8 : Rule := ⟨"各级人民政府及有关部门和媒体", .strengthen, "加强", "天然林保护的科普教育和生态文化宣传"⟩
theorem rule_a4ed74d30762_8 (e : Evidence) :
    review check_a4ed74d30762_8 e = .met ↔ fulfilled check_a4ed74d30762_8 e :=
  met_iff check_a4ed74d30762_8 e
example : tests check_a4ed74d30762_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第十五条（节选）　其他相关人员应当配合行政执法机关开展监督检查工作。
配合职责核对
-/
def check_eb8144c73feb_15 : Rule := ⟨"其他相关人员", .assistance, "配合", "行政执法机关开展监督检查工作"⟩
theorem rule_eb8144c73feb_15 (e : Evidence) :
    review check_eb8144c73feb_15 e = .met ↔ fulfilled check_eb8144c73feb_15 e :=
  met_iff check_eb8144c73feb_15 e
example : tests check_eb8144c73feb_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第四十四条（节选）　县级以上的地方各级人民代表大会常务委员会应当统筹制定本行政区域内代表经费和补贴管理制度，
统筹职责核对
-/
def check_8ce4bcdbcd26_44 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会", .coordination, "统筹", "制定本行政区域内代表经费和补贴管理制度"⟩
theorem rule_8ce4bcdbcd26_44 (e : Evidence) :
    review check_8ce4bcdbcd26_44 e = .met ↔ fulfilled check_8ce4bcdbcd26_44 e :=
  met_iff check_8ce4bcdbcd26_44 e
example : tests check_8ce4bcdbcd26_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第八条（节选）　财政部门应当统筹各类资金，
统筹职责核对
-/
def check_a62a4bae143c_8 : Rule := ⟨"财政部门", .coordination, "统筹", "各类资金"⟩
theorem rule_a62a4bae143c_8 (e : Evidence) :
    review check_a62a4bae143c_8 e = .met ↔ fulfilled check_a62a4bae143c_8 e :=
  met_iff check_a62a4bae143c_8 e
example : tests check_a62a4bae143c_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四十九条（节选）　国家机关、社会团体、企业事业单位和基层群众性自治组织，应当加强对所属人员的国防动员教育，
加强工作力度核对
-/
def check_34a2ba448c9c_49 : Rule := ⟨"国家机关、社会团体、企业事业单位和基层群众性自治组织，", .strengthen, "加强", "对所属人员的国防动员教育"⟩
theorem rule_34a2ba448c9c_49 (e : Evidence) :
    review check_34a2ba448c9c_49 e = .met ↔ fulfilled check_34a2ba448c9c_49 e :=
  met_iff check_34a2ba448c9c_49 e
example : tests check_34a2ba448c9c_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第十一条（节选）　地方总工会应当推动平台企业、平台合作用工企业按照国家规定建立工会组织，
推动职责核对
-/
def check_6d2ca807370c_11 : Rule := ⟨"地方总工会", .promotion, "推动", "平台企业、平台合作用工企业按照国家规定建立工会组织"⟩
theorem rule_6d2ca807370c_11 (e : Evidence) :
    review check_6d2ca807370c_11 e = .met ↔ fulfilled check_6d2ca807370c_11 e :=
  met_iff check_6d2ca807370c_11 e
example : tests check_6d2ca807370c_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第十二条（节选）　任期届满未进行换届的，上级工会应当督促限期换届。
督促职责核对
-/
def check_6d2ca807370c_12 : Rule := ⟨"任期届满未进行换届的，上级工会", .procedure, "督促", "限期换届"⟩
theorem rule_6d2ca807370c_12 (e : Evidence) :
    review check_6d2ca807370c_12 e = .met ↔ fulfilled check_6d2ca807370c_12 e :=
  met_iff check_6d2ca807370c_12 e
example : tests check_6d2ca807370c_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第十七条（节选）　县级以上人民政府制定国民经济和社会发展计划中涉及职工利益的重大问题，应当听取同级工会意见。
听取职责核对
-/
def check_6d2ca807370c_17 : Rule := ⟨"县级以上人民政府制定国民经济和社会发展计划中涉及职工利益的重大问题，", .procedure, "听取", "同级工会意见"⟩
theorem rule_6d2ca807370c_17 (e : Evidence) :
    review check_6d2ca807370c_17 e = .met ↔ fulfilled check_6d2ca807370c_17 e :=
  met_iff check_6d2ca807370c_17 e
example : tests check_6d2ca807370c_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十四条（节选）　工会应当加强数字化建设，
加强工作力度核对
-/
def check_6d2ca807370c_34 : Rule := ⟨"工会", .strengthen, "加强", "数字化建设"⟩
theorem rule_6d2ca807370c_34 (e : Evidence) :
    review check_6d2ca807370c_34 e = .met ↔ fulfilled check_6d2ca807370c_34 e :=
  met_iff check_6d2ca807370c_34 e
example : tests check_6d2ca807370c_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第三十条（节选）　广播、电视、报纸、互联网等新闻媒体以及演艺团体，在其传播、创作活动中，应当强化有利于未成年人身心健康的社会责任，
加强工作力度核对
-/
def check_e363feb4d1f9_30 : Rule := ⟨"广播、电视、报纸、互联网等新闻媒体以及演艺团体，在其传播、创作活动中，", .strengthen, "强化", "有利于未成年人身心健康的社会责任"⟩
theorem rule_e363feb4d1f9_30 (e : Evidence) :
    review check_e363feb4d1f9_30 e = .met ↔ fulfilled check_e363feb4d1f9_30 e :=
  met_iff check_e363feb4d1f9_30 e
example : tests check_e363feb4d1f9_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第十六条（节选）　村民代表应当参加村民代表会议，
参加职责核对
-/
def check_d83a689ed2cf_16 : Rule := ⟨"村民代表", .procedure, "参加", "村民代表会议"⟩
theorem rule_d83a689ed2cf_16 (e : Evidence) :
    review check_d83a689ed2cf_16 e = .met ↔ fulfilled check_d83a689ed2cf_16 e :=
  met_iff check_d83a689ed2cf_16 e
example : tests check_d83a689ed2cf_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第四十条（节选）　农村社区应当加强基础设施配套建设，
加强工作力度核对
-/
def check_d83a689ed2cf_40 : Rule := ⟨"农村社区", .strengthen, "加强", "基础设施配套建设"⟩
theorem rule_d83a689ed2cf_40 (e : Evidence) :
    review check_d83a689ed2cf_40 e = .met ↔ fulfilled check_d83a689ed2cf_40 e :=
  met_iff check_d83a689ed2cf_40 e
example : tests check_d83a689ed2cf_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十七条（节选）　县级以上人民政府应当统筹生态清洁小流域建设，
统筹职责核对
-/
def check_278d154d3bcf_17 : Rule := ⟨"县级以上人民政府", .coordination, "统筹", "生态清洁小流域建设"⟩
theorem rule_278d154d3bcf_17 (e : Evidence) :
    review check_278d154d3bcf_17 e = .met ↔ fulfilled check_278d154d3bcf_17 e :=
  met_iff check_278d154d3bcf_17 e
example : tests check_278d154d3bcf_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十九条（节选）　城市市区应当加强雨水控制与利用工作，
加强工作力度核对
-/
def check_278d154d3bcf_19 : Rule := ⟨"城市市区", .strengthen, "加强", "雨水控制与利用工作"⟩
theorem rule_278d154d3bcf_19 (e : Evidence) :
    review check_278d154d3bcf_19 e = .met ↔ fulfilled check_278d154d3bcf_19 e :=
  met_iff check_278d154d3bcf_19 e
example : tests check_278d154d3bcf_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第二十三条（节选）　在有通航功能的渔业水域，交通管理部门应当会同渔业行政主管部门设置助航标志。
会同职责核对
-/
def check_0cb718d21210_23 : Rule := ⟨"在有通航功能的渔业水域，交通管理部门", .coordination, "会同", "渔业行政主管部门设置助航标志"⟩
theorem rule_0cb718d21210_23 (e : Evidence) :
    review check_0cb718d21210_23 e = .met ↔ fulfilled check_0cb718d21210_23 e :=
  met_iff check_0cb718d21210_23 e
example : tests check_0cb718d21210_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第八条（节选）　各级人民政府及其相关部门、新闻媒体、学校等应当加强节能宣传教育，
加强工作力度核对
-/
def check_60eb3371f326_8 : Rule := ⟨"各级人民政府及其相关部门、新闻媒体、学校等", .strengthen, "加强", "节能宣传教育"⟩
theorem rule_60eb3371f326_8 (e : Evidence) :
    review check_60eb3371f326_8 e = .met ↔ fulfilled check_60eb3371f326_8 e :=
  met_iff check_60eb3371f326_8 e
example : tests check_60eb3371f326_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十四条（节选）　学校、幼儿园应当会同有关单位、社区、志愿服务组织等针对特殊困境未成年人家庭教育不同特点，
会同职责核对
-/
def check_ab603a8d45d2_44 : Rule := ⟨"学校、幼儿园", .coordination, "会同", "有关单位、社区、志愿服务组织等针对特殊困境未成年人家庭教育不同特点"⟩
theorem rule_ab603a8d45d2_44 (e : Evidence) :
    review check_ab603a8d45d2_44 e = .met ↔ fulfilled check_ab603a8d45d2_44 e :=
  met_iff check_ab603a8d45d2_44 e
example : tests check_ab603a8d45d2_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十五条（节选）　公共图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、青少年活动中心、青年之家、青少年宫、妇女儿童活动中心、妇女之家、儿童之家、工人文化宫、体育场馆等公共服务设施管理单位，应当组织开展家庭教育活动。
组织开展职责核对
-/
def check_ab603a8d45d2_45 : Rule := ⟨"公共图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、青少年活动中心、青年之家、青少年宫、妇女儿童活动中心、妇女之家、儿童之家、工人文化宫、体育场馆等公共服务设施管理单位，", .combined, "组织开展", "家庭教育活动"⟩
theorem rule_ab603a8d45d2_45 (e : Evidence) :
    review check_ab603a8d45d2_45 e = .met ↔ fulfilled check_ab603a8d45d2_45 e :=
  met_iff check_ab603a8d45d2_45 e
example : tests check_ab603a8d45d2_45 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第二十一条（节选）　工会劳动法律监督委员会实施劳动法律监督应当听取职工和用人单位的意见，
听取职责核对
-/
def check_72726385ed4a_21 : Rule := ⟨"工会劳动法律监督委员会实施劳动法律监督", .procedure, "听取", "职工和用人单位的意见"⟩
theorem rule_72726385ed4a_21 (e : Evidence) :
    review check_72726385ed4a_21 e = .met ↔ fulfilled check_72726385ed4a_21 e :=
  met_iff check_72726385ed4a_21 e
example : tests check_72726385ed4a_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第七条（节选）　民族乡（镇）区划范围需要变动的，报批前应当征求省民族事务行政主管部门的意见。
征求职责核对
-/
def check_862d13e5b518_7 : Rule := ⟨"民族乡（镇）区划范围需要变动的，报批前", .procedure, "征求", "省民族事务行政主管部门的意见"⟩
theorem rule_862d13e5b518_7 (e : Evidence) :
    review check_862d13e5b518_7 e = .met ↔ fulfilled check_862d13e5b518_7 e :=
  met_iff check_862d13e5b518_7 e
example : tests check_862d13e5b518_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三十一条（节选）　航空、航运、铁路等涉及电磁环境保护的重大建设项目，其选址方案的论证、报批，应当征求省无线电管理机构和有关行业主管部门的意见。
征求职责核对
-/
def check_f4f7a9a06d81_31 : Rule := ⟨"航空、航运、铁路等涉及电磁环境保护的重大建设项目，其选址方案的论证、报批，", .procedure, "征求", "省无线电管理机构和有关行业主管部门的意见"⟩
theorem rule_f4f7a9a06d81_31 (e : Evidence) :
    review check_f4f7a9a06d81_31 e = .met ↔ fulfilled check_f4f7a9a06d81_31 e :=
  met_iff check_f4f7a9a06d81_31 e
example : tests check_f4f7a9a06d81_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第七条（节选）　各级人民政府及有关部门和媒体应当加强宣传教育，
加强工作力度核对
-/
def check_abc73e5515db_7 : Rule := ⟨"各级人民政府及有关部门和媒体", .strengthen, "加强", "宣传教育"⟩
theorem rule_abc73e5515db_7 (e : Evidence) :
    review check_abc73e5515db_7 e = .met ↔ fulfilled check_abc73e5515db_7 e :=
  met_iff check_abc73e5515db_7 e
example : tests check_abc73e5515db_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第二十八条（节选）　气象灾害应急预案启动后，气象主管机构应当组织所属气象台（站）对灾害性天气进行跟踪监测，
组织职责核对
-/
def check_8d472559ef07_28 : Rule := ⟨"气象灾害应急预案启动后，气象主管机构", .coordination, "组织", "所属气象台（站）对灾害性天气进行跟踪监测"⟩
theorem rule_8d472559ef07_28 (e : Evidence) :
    review check_8d472559ef07_28 e = .met ↔ fulfilled check_8d472559ef07_28 e :=
  met_iff check_8d472559ef07_28 e
example : tests check_8d472559ef07_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三十条（节选）　汉江流域港口、码头、装卸站和船舶修造厂所在地县级以上人民政府应当统筹规划建设船舶污染物、废弃物的接收、转运及处理处置设施，
统筹职责核对
-/
def check_c678db679fa1_30 : Rule := ⟨"汉江流域港口、码头、装卸站和船舶修造厂所在地县级以上人民政府", .coordination, "统筹", "规划建设船舶污染物、废弃物的接收、转运及处理处置设施"⟩
theorem rule_c678db679fa1_30 (e : Evidence) :
    review check_c678db679fa1_30 e = .met ↔ fulfilled check_c678db679fa1_30 e :=
  met_iff check_c678db679fa1_30 e
example : tests check_c678db679fa1_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第二十三条（节选）　各级工会应当组织已就业的流动人口加入工会，
组织职责核对
-/
def check_176346ce7c47_23 : Rule := ⟨"各级工会", .coordination, "组织", "已就业的流动人口加入工会"⟩
theorem rule_176346ce7c47_23 (e : Evidence) :
    review check_176346ce7c47_23 e = .met ↔ fulfilled check_176346ce7c47_23 e :=
  met_iff check_176346ce7c47_23 e
example : tests check_176346ce7c47_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二十条（节选）　使用各级财政资金的测绘项目和建设工程测绘项目，发展计划主管部门在批准立项、财政部门在审批资金前，应当征求同级测绘行政主管部门的意见，
征求职责核对
-/
def check_ee0d4604dfa3_20 : Rule := ⟨"使用各级财政资金的测绘项目和建设工程测绘项目，发展计划主管部门在批准立项、财政部门在审批资金前，", .procedure, "征求", "同级测绘行政主管部门的意见"⟩
theorem rule_ee0d4604dfa3_20 (e : Evidence) :
    review check_ee0d4604dfa3_20 e = .met ↔ fulfilled check_ee0d4604dfa3_20 e :=
  met_iff check_ee0d4604dfa3_20 e
example : tests check_ee0d4604dfa3_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第十三条（节选）　提出机关应当配合价格认定人员进行与价格认定工作有关的调查活动。
配合职责核对
-/
def check_b5ad06b48b6d_13 : Rule := ⟨"提出机关", .assistance, "配合", "价格认定人员进行与价格认定工作有关的调查活动"⟩
theorem rule_b5ad06b48b6d_13 (e : Evidence) :
    review check_b5ad06b48b6d_13 e = .met ↔ fulfilled check_b5ad06b48b6d_13 e :=
  met_iff check_b5ad06b48b6d_13 e
example : tests check_b5ad06b48b6d_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第十九条（节选）　爱卫会应当组织城乡结合区域内有关部门和单位加强环境卫生的治理。
组织职责核对
-/
def check_9b9720f8ac2b_19 : Rule := ⟨"爱卫会", .coordination, "组织", "城乡结合区域内有关部门和单位加强环境卫生的治理"⟩
theorem rule_9b9720f8ac2b_19 (e : Evidence) :
    review check_9b9720f8ac2b_19 e = .met ↔ fulfilled check_9b9720f8ac2b_19 e :=
  met_iff check_9b9720f8ac2b_19 e
example : tests check_9b9720f8ac2b_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二十二条（节选）　采矿权人在开采中必须加强对矿石损失、贫化的管理，
加强工作力度核对
-/
def check_5816917c217b_22 : Rule := ⟨"采矿权人在开采中", .strengthen, "加强", "对矿石损失、贫化的管理"⟩
theorem rule_5816917c217b_22 (e : Evidence) :
    review check_5816917c217b_22 e = .met ↔ fulfilled check_5816917c217b_22 e :=
  met_iff check_5816917c217b_22 e
example : tests check_5816917c217b_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第五条（节选）　县级以上人民政府农业农村、林业主管部门和科研院所、高等院校、新闻媒体等应当加强种子基础科学技术知识、种源安全形势和相关法律法规的宣传。
加强工作力度核对
-/
def check_359a14a5b043_5 : Rule := ⟨"县级以上人民政府农业农村、林业主管部门和科研院所、高等院校、新闻媒体等", .strengthen, "加强", "种子基础科学技术知识、种源安全形势和相关法律法规的宣传"⟩
theorem rule_359a14a5b043_5 (e : Evidence) :
    review check_359a14a5b043_5 e = .met ↔ fulfilled check_359a14a5b043_5 e :=
  met_iff check_359a14a5b043_5 e
example : tests check_359a14a5b043_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第九条（节选）　新闻媒体应当加强宣传报道，
加强工作力度核对
-/
def check_bdaaecb9f166_9 : Rule := ⟨"新闻媒体", .strengthen, "加强", "宣传报道"⟩
theorem rule_bdaaecb9f166_9 (e : Evidence) :
    review check_bdaaecb9f166_9 e = .met ↔ fulfilled check_bdaaecb9f166_9 e :=
  met_iff check_bdaaecb9f166_9 e
example : tests check_bdaaecb9f166_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第十二条（节选）　县级以上农业、科技、教育行政等部门及科学技术协会应当组织农业院校、农业科研院所、农业技术推广机构及其他涉农单位，
组织职责核对
-/
def check_b4ddbfb06af1_12 : Rule := ⟨"县级以上农业、科技、教育行政等部门及科学技术协会", .coordination, "组织", "农业院校、农业科研院所、农业技术推广机构及其他涉农单位"⟩
theorem rule_b4ddbfb06af1_12 (e : Evidence) :
    review check_b4ddbfb06af1_12 e = .met ↔ fulfilled check_b4ddbfb06af1_12 e :=
  met_iff check_b4ddbfb06af1_12 e
example : tests check_b4ddbfb06af1_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第十三条（节选）　县级以上人民政府科技、文化、卫生、计划生育、环境保护等有关部门，应当组织下乡服务，
组织职责核对
-/
def check_b4ddbfb06af1_13 : Rule := ⟨"县级以上人民政府科技、文化、卫生、计划生育、环境保护等有关部门，", .coordination, "组织", "下乡服务"⟩
theorem rule_b4ddbfb06af1_13 (e : Evidence) :
    review check_b4ddbfb06af1_13 e = .met ↔ fulfilled check_b4ddbfb06af1_13 e :=
  met_iff check_b4ddbfb06af1_13 e
example : tests check_b4ddbfb06af1_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第十一条（节选）　县级以上人民政府及其退役军人工作等部门、英雄烈士纪念设施保护单位和管理单位应当引导单位和个人采取庄严有序、安全文明、绿色生态的方式进行祭扫。
引导职责核对
-/
def check_ebb28f10c8a3_11 : Rule := ⟨"县级以上人民政府及其退役军人工作等部门、英雄烈士纪念设施保护单位和管理单位", .promotion, "引导", "单位和个人采取庄严有序、安全文明、绿色生态的方式进行祭扫"⟩
theorem rule_ebb28f10c8a3_11 (e : Evidence) :
    review check_ebb28f10c8a3_11 e = .met ↔ fulfilled check_ebb28f10c8a3_11 e :=
  met_iff check_ebb28f10c8a3_11 e
example : tests check_ebb28f10c8a3_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第三条（节选）　质量促进工作应当统筹质量建设和质量监管，
统筹职责核对
-/
def check_6d187b069b10_3 : Rule := ⟨"质量促进工作", .coordination, "统筹", "质量建设和质量监管"⟩
theorem rule_6d187b069b10_3 (e : Evidence) :
    review check_6d187b069b10_3 e = .met ↔ fulfilled check_6d187b069b10_3 e :=
  met_iff check_6d187b069b10_3 e
example : tests check_6d187b069b10_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十六条（节选）　对下穿铁路的涵洞，管理单位应当加强日常巡查、管理、维护，
加强工作力度核对
-/
def check_de1fa597a792_26 : Rule := ⟨"对下穿铁路的涵洞，管理单位", .strengthen, "加强", "日常巡查、管理、维护"⟩
theorem rule_de1fa597a792_26 (e : Evidence) :
    review check_de1fa597a792_26 e = .met ↔ fulfilled check_de1fa597a792_26 e :=
  met_iff check_de1fa597a792_26 e
example : tests check_de1fa597a792_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第四十七条（节选）　铁路沿线各级人民政府及其有关部门、铁路监管部门、铁路运输企业等应当加强铁路安全宣传教育，
加强工作力度核对
-/
def check_de1fa597a792_47 : Rule := ⟨"铁路沿线各级人民政府及其有关部门、铁路监管部门、铁路运输企业等", .strengthen, "加强", "铁路安全宣传教育"⟩
theorem rule_de1fa597a792_47 (e : Evidence) :
    review check_de1fa597a792_47 e = .met ↔ fulfilled check_de1fa597a792_47 e :=
  met_iff check_de1fa597a792_47 e
example : tests check_de1fa597a792_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三十六条（节选）　船舶航行、停泊、作业排放噪声造成严重污染的，市（州）、县（市、区）人民政府应当组织有关部门和单位对噪声污染情况进行调查，
组织职责核对
-/
def check_5dcb054b2bcb_36 : Rule := ⟨"船舶航行、停泊、作业排放噪声造成严重污染的，市（州）、县（市、区）人民政府", .coordination, "组织", "有关部门和单位对噪声污染情况进行调查"⟩
theorem rule_5dcb054b2bcb_36 (e : Evidence) :
    review check_5dcb054b2bcb_36 e = .met ↔ fulfilled check_5dcb054b2bcb_36 e :=
  met_iff check_5dcb054b2bcb_36 e
example : tests check_5dcb054b2bcb_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三十四条（节选）　县级以上人民政府及其地震工作主管部门和其他有关部门，应当组织地震灾害紧急救援队伍、地震灾害志愿者队伍开展培训和演练，
组织职责核对
-/
def check_2a344d7569b3_34 : Rule := ⟨"县级以上人民政府及其地震工作主管部门和其他有关部门，", .coordination, "组织", "地震灾害紧急救援队伍、地震灾害志愿者队伍开展培训和演练"⟩
theorem rule_2a344d7569b3_34 (e : Evidence) :
    review check_2a344d7569b3_34 e = .met ↔ fulfilled check_2a344d7569b3_34 e :=
  met_iff check_2a344d7569b3_34 e
example : tests check_2a344d7569b3_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第二十条（节选）　国家机关、社会、学校和家庭应当加强未成年人社会主义核心价值观教育，
加强工作力度核对
-/
def check_cfc90dae5a2f_20 : Rule := ⟨"国家机关、社会、学校和家庭", .strengthen, "加强", "未成年人社会主义核心价值观教育"⟩
theorem rule_cfc90dae5a2f_20 (e : Evidence) :
    review check_cfc90dae5a2f_20 e = .met ↔ fulfilled check_cfc90dae5a2f_20 e :=
  met_iff check_cfc90dae5a2f_20 e
example : tests check_cfc90dae5a2f_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十六条（节选）　专门学校应当统筹整合资源，
统筹职责核对
-/
def check_cfc90dae5a2f_46 : Rule := ⟨"专门学校", .coordination, "统筹", "整合资源"⟩
theorem rule_cfc90dae5a2f_46 (e : Evidence) :
    review check_cfc90dae5a2f_46 e = .met ↔ fulfilled check_cfc90dae5a2f_46 e :=
  met_iff check_cfc90dae5a2f_46 e
example : tests check_cfc90dae5a2f_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第十五条（节选）　确需在风景名胜区核心景区内安排索道、室外观光电梯、缆车工程项目的，组织编制单位应当组织专家进行专题论证，
组织职责核对
-/
def check_bb41621a16cb_15 : Rule := ⟨"确需在风景名胜区核心景区内安排索道、室外观光电梯、缆车工程项目的，组织编制单位", .coordination, "组织", "专家进行专题论证"⟩
theorem rule_bb41621a16cb_15 (e : Evidence) :
    review check_bb41621a16cb_15 e = .met ↔ fulfilled check_bb41621a16cb_15 e :=
  met_iff check_bb41621a16cb_15 e
example : tests check_bb41621a16cb_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
