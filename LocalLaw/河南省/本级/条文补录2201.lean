import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第十四条（节选）　具体考核和执业细则由省中医药主管部门制定。
制定编制主体
-/
def check_43f39eac41b4_14 : Rule := ⟨"具体考核和执业细则", "省中医药主管部门", .prepare, "制定", false, false⟩
theorem rule_43f39eac41b4_14 (e : Evidence) :
    review check_43f39eac41b4_14 e = .missing ↔ gap check_43f39eac41b4_14 e :=
  gap_iff check_43f39eac41b4_14 e
example : tests check_43f39eac41b4_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文节选
第五条（节选）　中原科技城总体规划由郑州市人民政府组织编制，
组织实施主体
-/
def check_118ab34e5335_5 : Rule := ⟨"中原科技城总体规划", "郑州市人民政府", .organize, "组织编制", false, false⟩
theorem rule_118ab34e5335_5 (e : Evidence) :
    review check_118ab34e5335_5 e = .missing ↔ gap check_118ab34e5335_5 e :=
  gap_iff check_118ab34e5335_5 e
example : tests check_118ab34e5335_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第十一条（节选）　林权所有单位确有困难的，由县级以上人民政府统筹安排解决。
组织实施主体
-/
def check_cc9f9c34a959_11 : Rule := ⟨"林权所有单位确有困难的，", "县级以上人民政府", .organize, "统筹安排解决", false, false⟩
theorem rule_cc9f9c34a959_11 (e : Evidence) :
    review check_cc9f9c34a959_11 e = .missing ↔ gap check_cc9f9c34a959_11 e :=
  gap_iff check_cc9f9c34a959_11 e
example : tests check_cc9f9c34a959_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第十四条（节选）　义务栽植的树木，由林权所有单位负责管护。
办理管理主体
-/
def check_cc9f9c34a959_14 : Rule := ⟨"义务栽植的树木，", "林权所有单位", .administer, "负责管护", false, false⟩
theorem rule_cc9f9c34a959_14 (e : Evidence) :
    review check_cc9f9c34a959_14 e = .missing ↔ gap check_cc9f9c34a959_14 e :=
  gap_iff check_cc9f9c34a959_14 e
example : tests check_cc9f9c34a959_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第十八条（节选）　新就业形态劳动者权益保障的具体办法，由省人民政府制定。
制定编制主体
-/
def check_60274f72c4ac_18 : Rule := ⟨"新就业形态劳动者权益保障的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_60274f72c4ac_18 (e : Evidence) :
    review check_60274f72c4ac_18 e = .missing ↔ gap check_60274f72c4ac_18 e :=
  gap_iff check_60274f72c4ac_18 e
example : tests check_60274f72c4ac_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二十五条（节选）　省人大常委会主任会议确定重点办理的代表建议、批评和意见，由省人大有关专门委员会和省人大常委会有关工作机构负责督办，
办理管理主体
-/
def check_399f28a2a29b_25 : Rule := ⟨"省人大常委会主任会议确定重点办理的代表建议、批评和意见，", "省人大有关专门委员会和省人大常委会有关工作机构", .administer, "负责督办", false, false⟩
theorem rule_399f28a2a29b_25 (e : Evidence) :
    review check_399f28a2a29b_25 e = .missing ↔ gap check_399f28a2a29b_25 e :=
  gap_iff check_399f28a2a29b_25 e
example : tests check_399f28a2a29b_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十六条（节选）　决定代理检察长后，由省人民检察院报最高人民检察院转报全国人民代表大会常务委员会备案。
办理管理主体
-/
def check_a3d9d05d8c08_26 : Rule := ⟨"决定代理检察长后，", "省人民检察院报最高人民检察院转报全国人民代表大会常务委员会", .administer, "备案", false, false⟩
theorem rule_a3d9d05d8c08_26 (e : Evidence) :
    review check_a3d9d05d8c08_26 e = .missing ↔ gap check_a3d9d05d8c08_26 e :=
  gap_iff check_a3d9d05d8c08_26 e
example : tests check_a3d9d05d8c08_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十九条（节选）　设区的市、济源市人大常委会决定的市人民检察院代理检察长，由市人民检察院报省人民检察院转报省人大常委会备案。
办理管理主体
-/
def check_a3d9d05d8c08_29 : Rule := ⟨"设区的市、济源市人大常委会决定的市人民检察院代理检察长，", "市人民检察院报省人民检察院转报省人大常委会", .administer, "备案", false, false⟩
theorem rule_a3d9d05d8c08_29 (e : Evidence) :
    review check_a3d9d05d8c08_29 e = .missing ↔ gap check_a3d9d05d8c08_29 e :=
  gap_iff check_a3d9d05d8c08_29 e
example : tests check_a3d9d05d8c08_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十二条（节选）　经省人大常委会任免的地方国家机关工作人员名单，由省人大常委会公布并发文通知提请单位。
公告发布主体
-/
def check_a3d9d05d8c08_42 : Rule := ⟨"经省人大常委会任免的地方国家机关工作人员名单，", "省人大常委会", .publish, "公布并发文通知提请单位", false, false⟩
theorem rule_a3d9d05d8c08_42 (e : Evidence) :
    review check_a3d9d05d8c08_42 e = .missing ↔ gap check_a3d9d05d8c08_42 e :=
  gap_iff check_a3d9d05d8c08_42 e
example : tests check_a3d9d05d8c08_42 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十三条（节选）　省人大常委会任命和决定任命的地方国家机关工作人员，由省人大常委会颁发主任签署的任命书。
办理管理主体
-/
def check_a3d9d05d8c08_43 : Rule := ⟨"省人大常委会任命和决定任命的地方国家机关工作人员，", "省人大常委会", .administer, "颁发主任签署的任命书", false, false⟩
theorem rule_a3d9d05d8c08_43 (e : Evidence) :
    review check_a3d9d05d8c08_43 e = .missing ↔ gap check_a3d9d05d8c08_43 e :=
  gap_iff check_a3d9d05d8c08_43 e
example : tests check_a3d9d05d8c08_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第九条（节选）　对代表多次提出而未解决的建议、批评和意见，承办单位要向省人大常委会主任会议作出专题报告，由主任会议提出处理意见。
制定编制主体
-/
def check_a88871655d06_9 : Rule := ⟨"对代表多次提出而未解决的建议、批评和意见，承办单位要向省人大常委会主任会议作出专题报告，", "主任会议", .prepare, "提出处理意见", false, false⟩
theorem rule_a88871655d06_9 (e : Evidence) :
    review check_a88871655d06_9 e = .missing ↔ gap check_a88871655d06_9 e :=
  gap_iff check_a88871655d06_9 e
example : tests check_a88871655d06_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第二十一条（节选）　省人大专门委员会和省人大常委会工作机构、办事机构在规定时间内未能审议、办结重大事项议案、报告的，由省人大常委会责令改正；
责令改正主体
-/
def check_3f32698cdd79_21 : Rule := ⟨"省人大专门委员会和省人大常委会工作机构、办事机构在规定时间内未能审议、办结重大事项议案、报告的，", "省人大常委会", .orderCorrection, "责令改正", false, false⟩
theorem rule_3f32698cdd79_21 (e : Evidence) :
    review check_3f32698cdd79_21 e = .missing ↔ gap check_3f32698cdd79_21 e :=
  gap_iff check_3f32698cdd79_21 e
example : tests check_3f32698cdd79_21 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十四条（节选）　设区的市人民代表大会及其常务委员会的地方性法规报省人大常委会批准，由法制委员会审查并提出意见，
决定审批主体
-/
def check_eeb93629a5ec_24 : Rule := ⟨"设区的市人民代表大会及其常务委员会的地方性法规报省人大常委会批准，", "法制委员会", .decide, "审查并提出意见", false, false⟩
theorem rule_eeb93629a5ec_24 (e : Evidence) :
    review check_eeb93629a5ec_24 e = .missing ↔ gap check_eeb93629a5ec_24 e :=
  gap_iff check_eeb93629a5ec_24 e
example : tests check_eeb93629a5ec_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十三条（节选）　列入省人大常委会会议议程的议案经审议后，需要交付表决的，由主任会议决定提请省人大常委会全体会议表决。
决定审批主体
-/
def check_eeb93629a5ec_43 : Rule := ⟨"列入省人大常委会会议议程的议案经审议后，需要交付表决的，", "主任会议", .decide, "决定提请省人大常委会全体会议表决", false, false⟩
theorem rule_eeb93629a5ec_43 (e : Evidence) :
    review check_eeb93629a5ec_43 e = .missing ↔ gap check_eeb93629a5ec_43 e :=
  gap_iff check_eeb93629a5ec_43 e
example : tests check_eeb93629a5ec_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十七条（节选）　省人大常委会通过的地方性法规和修改、废止、解释地方性法规的决定，由省人大常委会发布公告予以公布。
公告发布主体
-/
def check_eeb93629a5ec_47 : Rule := ⟨"省人大常委会通过的地方性法规和修改、废止、解释地方性法规的决定，", "省人大常委会", .publish, "发布公告予以公布", false, false⟩
theorem rule_eeb93629a5ec_47 (e : Evidence) :
    review check_eeb93629a5ec_47 e = .missing ↔ gap check_eeb93629a5ec_47 e :=
  gap_iff check_eeb93629a5ec_47 e
example : tests check_eeb93629a5ec_47 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六条（节选）　会议召开的日期由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_f58f26040028_6 : Rule := ⟨"会议召开的日期", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_f58f26040028_6 (e : Evidence) :
    review check_f58f26040028_6 e = .missing ↔ gap check_f58f26040028_6 e :=
  gap_iff check_f58f26040028_6 e
example : tests check_f58f26040028_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第十九条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_f58f26040028_19 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_f58f26040028_19 (e : Evidence) :
    review check_f58f26040028_19 e = .missing ↔ gap check_f58f26040028_19 e :=
  gap_iff check_f58f26040028_19 e
example : tests check_f58f26040028_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十四条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_f58f26040028_54 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_f58f26040028_54 (e : Evidence) :
    review check_f58f26040028_54 e = .missing ↔ gap check_f58f26040028_54 e :=
  gap_iff check_f58f26040028_54 e
example : tests check_f58f26040028_54 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第七十四条（节选）　省人民代表大会通过的地方性法规，由主席团以省人民代表大会公告形式予以公布。
公告发布主体
-/
def check_f58f26040028_74 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团以省人民代表大会", .publish, "公告形式予以公布", false, false⟩
theorem rule_f58f26040028_74 (e : Evidence) :
    review check_f58f26040028_74 e = .missing ↔ gap check_f58f26040028_74 e :=
  gap_iff check_f58f26040028_74 e
example : tests check_f58f26040028_74 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第三十五条（节选）　打击报复集体协商代表的，由劳动行政部门责令限期改正；
责令改正主体
-/
def check_7badb2e6bccf_35 : Rule := ⟨"打击报复集体协商代表的，", "劳动行政部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_7badb2e6bccf_35 (e : Evidence) :
    review check_7badb2e6bccf_35 e = .missing ↔ gap check_7badb2e6bccf_35 e :=
  gap_iff check_7badb2e6bccf_35 e
example : tests check_7badb2e6bccf_35 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第二十九条（节选）　市、县综合运动会由当地体育行政部门管理。
办理管理主体
-/
def check_4568346432a9_29 : Rule := ⟨"市、县综合运动会", "当地体育行政部门", .administer, "管理", false, false⟩
theorem rule_4568346432a9_29 (e : Evidence) :
    review check_4568346432a9_29 e = .missing ↔ gap check_4568346432a9_29 e :=
  gap_iff check_4568346432a9_29 e
example : tests check_4568346432a9_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第二十六条（节选）　从事电子信息产品制造、软件开发、信息服务的，享受有关优惠政策，具体办法由省人民政府制定。
制定编制主体
-/
def check_87e005b3f4a7_26 : Rule := ⟨"从事电子信息产品制造、软件开发、信息服务的，享受有关优惠政策，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_87e005b3f4a7_26 (e : Evidence) :
    review check_87e005b3f4a7_26 e = .missing ↔ gap check_87e005b3f4a7_26 e :=
  gap_iff check_87e005b3f4a7_26 e
example : tests check_87e005b3f4a7_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十三条（节选）　公路建设的征地、拆迁、安置工作，由公路沿线各级人民政府组织实施。
组织实施主体
-/
def check_23b4da955db5_13 : Rule := ⟨"公路建设的征地、拆迁、安置工作，", "公路沿线各级人民政府", .organize, "组织实施", false, false⟩
theorem rule_23b4da955db5_13 (e : Evidence) :
    review check_23b4da955db5_13 e = .missing ↔ gap check_23b4da955db5_13 e :=
  gap_iff check_23b4da955db5_13 e
example : tests check_23b4da955db5_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十九条（节选）　国道、省道、县道的养护由县级以上交通运输主管部门组织实施。
组织实施主体
-/
def check_23b4da955db5_19 : Rule := ⟨"国道、省道、县道的养护", "县级以上交通运输主管部门", .organize, "组织实施", false, false⟩
theorem rule_23b4da955db5_19 (e : Evidence) :
    review check_23b4da955db5_19 e = .missing ↔ gap check_23b4da955db5_19 e :=
  gap_iff check_23b4da955db5_19 e
example : tests check_23b4da955db5_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第二十三条（节选）　公路绿化由交通运输主管部门统筹规划并组织实施。
组织实施主体
-/
def check_23b4da955db5_23 : Rule := ⟨"公路绿化", "交通运输主管部门", .organize, "统筹规划并组织实施", false, false⟩
theorem rule_23b4da955db5_23 (e : Evidence) :
    review check_23b4da955db5_23 e = .missing ↔ gap check_23b4da955db5_23 e :=
  gap_iff check_23b4da955db5_23 e
example : tests check_23b4da955db5_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十九条（节选）　项目初步设计、施工图设计由同级交通运输主管部门负责审批。
办理管理主体
-/
def check_35f68b6191dd_19 : Rule := ⟨"项目初步设计、施工图设计", "同级交通运输主管部门", .administer, "负责审批", false, false⟩
theorem rule_35f68b6191dd_19 (e : Evidence) :
    review check_35f68b6191dd_19 e = .missing ↔ gap check_35f68b6191dd_19 e :=
  gap_iff check_35f68b6191dd_19 e
example : tests check_35f68b6191dd_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十三条（节选）　干线航道的养护由省人民政府交通运输主管部门所属的港航机构组织实施；
组织实施主体
-/
def check_35f68b6191dd_23 : Rule := ⟨"干线航道的养护", "省人民政府交通运输主管部门所属的港航机构", .organize, "组织实施", false, false⟩
theorem rule_35f68b6191dd_23 (e : Evidence) :
    review check_35f68b6191dd_23 e = .missing ↔ gap check_35f68b6191dd_23 e :=
  gap_iff check_35f68b6191dd_23 e
example : tests check_35f68b6191dd_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第四十五条（节选）　船舶过闸费的收取办法，由省人民政府制定。
制定编制主体
-/
def check_35f68b6191dd_45 : Rule := ⟨"船舶过闸费的收取办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_35f68b6191dd_45 (e : Evidence) :
    review check_35f68b6191dd_45 e = .missing ↔ gap check_35f68b6191dd_45 e :=
  gap_iff check_35f68b6191dd_45 e
example : tests check_35f68b6191dd_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十三条（节选）　义务教育阶段，符合国家和本省有关教育优待条件的军人子女，由县（市、区）人民政府教育部门协调安排到教育质量优质的学校就读。
组织实施主体
-/
def check_8de74ae6bae2_33 : Rule := ⟨"义务教育阶段，符合国家和本省有关教育优待条件的军人子女，", "县（市、区）人民政府教育部门", .organize, "协调安排到教育质量优质的学校就读", false, false⟩
theorem rule_8de74ae6bae2_33 (e : Evidence) :
    review check_8de74ae6bae2_33 e = .missing ↔ gap check_8de74ae6bae2_33 e :=
  gap_iff check_8de74ae6bae2_33 e
example : tests check_8de74ae6bae2_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十八条（节选）　具体办法由设区的市人民政府制定。
制定编制主体
-/
def check_8de74ae6bae2_38 : Rule := ⟨"具体办法", "设区的市人民政府", .prepare, "制定", false, false⟩
theorem rule_8de74ae6bae2_38 (e : Evidence) :
    review check_8de74ae6bae2_38 e = .missing ↔ gap check_8de74ae6bae2_38 e :=
  gap_iff check_8de74ae6bae2_38 e
example : tests check_8de74ae6bae2_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第二十六条（节选）　农业机械安全监督管理的具体办法由省人民政府制定。
制定编制主体
-/
def check_479d8f8e07ee_26 : Rule := ⟨"农业机械安全监督管理的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_479d8f8e07ee_26 (e : Evidence) :
    review check_479d8f8e07ee_26 e = .missing ↔ gap check_479d8f8e07ee_26 e :=
  gap_iff check_479d8f8e07ee_26 e
example : tests check_479d8f8e07ee_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第二十七条（节选）　农村公路因养护需要用地、挖砂、采石、取土、取水的，由县级人民政府统筹协调解决，
组织实施主体
-/
def check_9104310cc12f_27 : Rule := ⟨"农村公路因养护需要用地、挖砂、采石、取土、取水的，", "县级人民政府", .organize, "统筹协调解决", false, false⟩
theorem rule_9104310cc12f_27 (e : Evidence) :
    review check_9104310cc12f_27 e = .missing ↔ gap check_9104310cc12f_27 e :=
  gap_iff check_9104310cc12f_27 e
example : tests check_9104310cc12f_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第二十四条（节选）　南水北调工程管理范围由工程管理单位负责管理。
办理管理主体
-/
def check_8c4887704ab6_24 : Rule := ⟨"南水北调工程管理范围", "工程管理单位", .administer, "负责管理", false, false⟩
theorem rule_8c4887704ab6_24 (e : Evidence) :
    review check_8c4887704ab6_24 e = .missing ↔ gap check_8c4887704ab6_24 e :=
  gap_iff check_8c4887704ab6_24 e
example : tests check_8c4887704ab6_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第八条（节选）　发展规划根据同级党委关于制定发展规划的建议和决策部署，由县级以上人民政府组织编制，
组织实施主体
-/
def check_d8803f276de1_8 : Rule := ⟨"发展规划根据同级党委关于制定发展规划的建议和决策部署，", "县级以上人民政府", .organize, "组织编制", false, false⟩
theorem rule_d8803f276de1_8 (e : Evidence) :
    review check_d8803f276de1_8 e = .missing ↔ gap check_d8803f276de1_8 e :=
  gap_iff check_d8803f276de1_8 e
example : tests check_d8803f276de1_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第七条（节选）　司法鉴定工作委员会由同级人民政府负责组建，
办理管理主体
-/
def check_d3a4547c00b5_7 : Rule := ⟨"司法鉴定工作委员会", "同级人民政府", .administer, "负责组建", false, false⟩
theorem rule_d3a4547c00b5_7 (e : Evidence) :
    review check_d3a4547c00b5_7 e = .missing ↔ gap check_d3a4547c00b5_7 e :=
  gap_iff check_d3a4547c00b5_7 e
example : tests check_d3a4547c00b5_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第三十三条（节选）　鉴定费收取办法和标准，由省财政、物价部门另行规定。
制定编制主体
-/
def check_d3a4547c00b5_33 : Rule := ⟨"鉴定费收取办法和标准，", "省财政、物价部门", .prepare, "规定", false, true⟩
theorem rule_d3a4547c00b5_33 (e : Evidence) :
    review check_d3a4547c00b5_33 e = .missing ↔ gap check_d3a4547c00b5_33 e :=
  gap_iff check_d3a4547c00b5_33 e
example : tests check_d3a4547c00b5_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十四条（节选）　集中视察或专题视察时，县级以上的各级代表如需约见本级或下级有关国家机关负责人，由当地人民代表大会常务委员会负责安排；
办理管理主体
-/
def check_79487aff9e8d_14 : Rule := ⟨"集中视察或专题视察时，县级以上的各级代表如需约见本级或下级有关国家机关负责人，", "当地人民代表大会常务委员会", .administer, "负责安排", false, false⟩
theorem rule_79487aff9e8d_14 (e : Evidence) :
    review check_79487aff9e8d_14 e = .missing ↔ gap check_79487aff9e8d_14 e :=
  gap_iff check_79487aff9e8d_14 e
example : tests check_79487aff9e8d_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第十一条（节选）　两个以上机关联合制定的规范性文件，由发文字号所属机关负责报送备案。
办理管理主体
-/
def check_d76a9909748f_11 : Rule := ⟨"两个以上机关联合制定的规范性文件，", "发文字号所属机关", .administer, "负责报送备案", false, false⟩
theorem rule_d76a9909748f_11 (e : Evidence) :
    review check_d76a9909748f_11 e = .missing ↔ gap check_d76a9909748f_11 e :=
  gap_iff check_d76a9909748f_11 e
example : tests check_d76a9909748f_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d4546a37067f
原文节选
第四条（节选）　宣誓仪式由大会主席团组织。
组织实施主体
-/
def check_31696aa1c56c_4 : Rule := ⟨"宣誓仪式", "大会主席团", .organize, "组织", false, false⟩
theorem rule_31696aa1c56c_4 (e : Evidence) :
    review check_31696aa1c56c_4 e = .missing ↔ gap check_31696aa1c56c_4 e :=
  gap_iff check_31696aa1c56c_4 e
example : tests check_31696aa1c56c_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d4546a37067f
原文节选
第五条（节选）　宣誓仪式由省人大常委会主任会议组织。
组织实施主体
-/
def check_31696aa1c56c_5 : Rule := ⟨"宣誓仪式", "省人大常委会主任会议", .organize, "组织", false, false⟩
theorem rule_31696aa1c56c_5 (e : Evidence) :
    review check_31696aa1c56c_5 e = .missing ↔ gap check_31696aa1c56c_5 e :=
  gap_iff check_31696aa1c56c_5 e
example : tests check_31696aa1c56c_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d4546a37067f
原文节选
第七条（节选）　省人民政府、省监察委员会、省高级人民法院和省人民检察院任命的国家工作人员，在就职时进行宪法宣誓，宣誓仪式由任命机关组织。
组织实施主体
-/
def check_31696aa1c56c_7 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院和省人民检察院任命的国家工作人员，在就职时进行宪法宣誓，宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_31696aa1c56c_7 (e : Evidence) :
    review check_31696aa1c56c_7 e = .missing ↔ gap check_31696aa1c56c_7 e :=
  gap_iff check_31696aa1c56c_7 e
example : tests check_31696aa1c56c_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第五十二条（节选）　土地使用权已经被县级以上人民政府收回，土壤污染责任人为原土地使用权人的，由收回土地使用权的人民政府组织实施土壤污染风险管控和修复。
组织实施主体
-/
def check_e299141fd178_52 : Rule := ⟨"土地使用权已经被县级以上人民政府收回，土壤污染责任人为原土地使用权人的，", "收回土地使用权的人民政府", .organize, "组织实施土壤污染风险管控和修复", false, false⟩
theorem rule_e299141fd178_52 (e : Evidence) :
    review check_e299141fd178_52 e = .missing ↔ gap check_e299141fd178_52 e :=
  gap_iff check_e299141fd178_52 e
example : tests check_e299141fd178_52 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第十六条（节选）　立法计划的项目需要个别调整的，由常务委员会主任会议决定。
决定审批主体
-/
def check_8f72b9c1c125_16 : Rule := ⟨"立法计划的项目需要个别调整的，", "常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_8f72b9c1c125_16 (e : Evidence) :
    review check_8f72b9c1c125_16 e = .missing ↔ gap check_8f72b9c1c125_16 e :=
  gap_iff check_8f72b9c1c125_16 e
example : tests check_8f72b9c1c125_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十六条（节选）　省人民代表大会通过的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_8f72b9c1c125_56 : Rule := ⟨"省人民代表大会通过的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_8f72b9c1c125_56 (e : Evidence) :
    review check_8f72b9c1c125_56 e = .missing ↔ gap check_8f72b9c1c125_56 e :=
  gap_iff check_8f72b9c1c125_56 e
example : tests check_8f72b9c1c125_56 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八十一条（节选）　省人民代表大会常务委员会法制工作委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_8f72b9c1c125_81 : Rule := ⟨"省人民代表大会常务委员会法制工作委员会研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_8f72b9c1c125_81 (e : Evidence) :
    review check_8f72b9c1c125_81 e = .missing ↔ gap check_8f72b9c1c125_81 e :=
  gap_iff check_8f72b9c1c125_81 e
example : tests check_8f72b9c1c125_81 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十七条（节选）　地方性法规的汇编工作由省人民代表大会常务委员会法制工作委员会负责。
办理管理主体
-/
def check_8f72b9c1c125_97 : Rule := ⟨"地方性法规的汇编工作", "省人民代表大会常务委员会法制工作委员会", .administer, "负责", false, false⟩
theorem rule_8f72b9c1c125_97 (e : Evidence) :
    review check_8f72b9c1c125_97 e = .missing ↔ gap check_8f72b9c1c125_97 e :=
  gap_iff check_8f72b9c1c125_97 e
example : tests check_8f72b9c1c125_97 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第十七条（节选）　旅客列车的开行和停运，客货营业站的开办和关闭，由地方铁路运输企业提出申请，
制定编制主体
-/
def check_0a94fb1f6351_17 : Rule := ⟨"旅客列车的开行和停运，客货营业站的开办和关闭，", "地方铁路运输企业", .prepare, "提出申请", false, false⟩
theorem rule_0a94fb1f6351_17 (e : Evidence) :
    review check_0a94fb1f6351_17 e = .missing ↔ gap check_0a94fb1f6351_17 e :=
  gap_iff check_0a94fb1f6351_17 e
example : tests check_0a94fb1f6351_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二十二条（节选）　地方铁路车站内的货物、行包装卸、搬运由地方铁路运输企业管理。
办理管理主体
-/
def check_0a94fb1f6351_22 : Rule := ⟨"地方铁路车站内的货物、行包装卸、搬运", "地方铁路运输企业", .administer, "管理", false, false⟩
theorem rule_0a94fb1f6351_22 (e : Evidence) :
    review check_0a94fb1f6351_22 e = .missing ↔ gap check_0a94fb1f6351_22 e :=
  gap_iff check_0a94fb1f6351_22 e
example : tests check_0a94fb1f6351_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第十八条（节选）　不能确定责任人的，由矿山所在地县级人民政府组织恢复治理。
组织实施主体
-/
def check_c9dd69faef50_18 : Rule := ⟨"不能确定责任人的，", "矿山所在地县级人民政府", .organize, "组织恢复治理", false, false⟩
theorem rule_c9dd69faef50_18 (e : Evidence) :
    review check_c9dd69faef50_18 e = .missing ↔ gap check_c9dd69faef50_18 e :=
  gap_iff check_c9dd69faef50_18 e
example : tests check_c9dd69faef50_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第二十九条（节选）　因自然因素形成的地质灾害，在县级以上人民政府领导下，由本级人民政府自然资源主管部门组织治理。
组织实施主体
-/
def check_c9dd69faef50_29 : Rule := ⟨"因自然因素形成的地质灾害，在县级以上人民政府领导下，", "本级人民政府自然资源主管部门", .organize, "组织治理", false, false⟩
theorem rule_c9dd69faef50_29 (e : Evidence) :
    review check_c9dd69faef50_29 e = .missing ↔ gap check_c9dd69faef50_29 e :=
  gap_iff check_c9dd69faef50_29 e
example : tests check_c9dd69faef50_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第十条（节选）　土地使用权出让，由县级以上人民政府统一管理，
办理管理主体
-/
def check_169e13b00238_10 : Rule := ⟨"土地使用权出让，", "县级以上人民政府", .administer, "统一管理", false, false⟩
theorem rule_169e13b00238_10 (e : Evidence) :
    review check_169e13b00238_10 e = .missing ↔ gap check_169e13b00238_10 e :=
  gap_iff check_169e13b00238_10 e
example : tests check_169e13b00238_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第十六条（节选）　土地基准地价由县级以上人民政府组织有关部门拟定，
组织实施主体
-/
def check_169e13b00238_16 : Rule := ⟨"土地基准地价", "县级以上人民政府", .organize, "组织有关部门拟定", false, false⟩
theorem rule_169e13b00238_16 (e : Evidence) :
    review check_169e13b00238_16 e = .missing ↔ gap check_169e13b00238_16 e :=
  gap_iff check_169e13b00238_16 e
example : tests check_169e13b00238_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十二条（节选）　利用划拨土地从事出租房屋等经营性活动的管理办法，由省人民政府另行制定。
制定编制主体
-/
def check_169e13b00238_42 : Rule := ⟨"利用划拨土地从事出租房屋等经营性活动的管理办法，", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_169e13b00238_42 (e : Evidence) :
    review check_169e13b00238_42 e = .missing ↔ gap check_169e13b00238_42 e :=
  gap_iff check_169e13b00238_42 e
example : tests check_169e13b00238_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十七条（节选）　区人民政府实施本规定的权限，由省辖市人民政府确定。
决定审批主体
-/
def check_169e13b00238_57 : Rule := ⟨"区人民政府实施本规定的权限，", "省辖市人民政府", .decide, "确定", false, false⟩
theorem rule_169e13b00238_57 (e : Evidence) :
    review check_169e13b00238_57 e = .missing ↔ gap check_169e13b00238_57 e :=
  gap_iff check_169e13b00238_57 e
example : tests check_169e13b00238_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十八条（节选）　本规定执行中的具体问题由省人民政府土地管理部门负责解释。
办理管理主体
-/
def check_169e13b00238_58 : Rule := ⟨"本规定执行中的具体问题", "省人民政府土地管理部门", .administer, "负责解释", false, false⟩
theorem rule_169e13b00238_58 (e : Evidence) :
    review check_169e13b00238_58 e = .missing ↔ gap check_169e13b00238_58 e :=
  gap_iff check_169e13b00238_58 e
example : tests check_169e13b00238_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二十五条（节选）　基本农田保护区耕地开垦费由省人民政府土地行政主管部门负责征收。
办理管理主体
-/
def check_f35c2731f1ab_25 : Rule := ⟨"基本农田保护区耕地开垦费", "省人民政府土地行政主管部门", .administer, "负责征收", false, false⟩
theorem rule_f35c2731f1ab_25 (e : Evidence) :
    review check_f35c2731f1ab_25 e = .missing ↔ gap check_f35c2731f1ab_25 e :=
  gap_iff check_f35c2731f1ab_25 e
example : tests check_f35c2731f1ab_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第二十条（节选）　基本医疗服务由医疗卫生机构提供，
办理管理主体
-/
def check_d03b0556b916_20 : Rule := ⟨"基本医疗服务", "医疗卫生机构", .administer, "提供", false, false⟩
theorem rule_d03b0556b916_20 (e : Evidence) :
    review check_d03b0556b916_20 e = .missing ↔ gap check_d03b0556b916_20 e :=
  gap_iff check_d03b0556b916_20 e
example : tests check_d03b0556b916_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第十三条（节选）　本省寺观教堂和其他固定宗教活动处所的区分标准，由省人民政府宗教事务部门制定，
制定编制主体
-/
def check_8ac7202f8442_13 : Rule := ⟨"本省寺观教堂和其他固定宗教活动处所的区分标准，", "省人民政府宗教事务部门", .prepare, "制定", false, false⟩
theorem rule_8ac7202f8442_13 (e : Evidence) :
    review check_8ac7202f8442_13 e = .missing ↔ gap check_8ac7202f8442_13 e :=
  gap_iff check_8ac7202f8442_13 e
example : tests check_8ac7202f8442_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六十五条（节选）　经批准筹备设立的宗教活动场所，在筹备设立期对外开放的，由人民政府宗教事务部门责令改正；
责令改正主体
-/
def check_8ac7202f8442_65 : Rule := ⟨"经批准筹备设立的宗教活动场所，在筹备设立期对外开放的，", "人民政府宗教事务部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_8ac7202f8442_65 (e : Evidence) :
    review check_8ac7202f8442_65 e = .missing ↔ gap check_8ac7202f8442_65 e :=
  gap_iff check_8ac7202f8442_65 e
example : tests check_8ac7202f8442_65 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第三十二条（节选）　本办法的具体应用问题，由省农业行政部门负责解释。
办理管理主体
-/
def check_961dcc051eac_32 : Rule := ⟨"本办法的具体应用问题，", "省农业行政部门", .administer, "负责解释", false, false⟩
theorem rule_961dcc051eac_32 (e : Evidence) :
    review check_961dcc051eac_32 e = .missing ↔ gap check_961dcc051eac_32 e :=
  gap_iff check_961dcc051eac_32 e
example : tests check_961dcc051eac_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第十一条（节选）　省国土空间规划由省人民政府组织编制，
组织实施主体
-/
def check_c587b7d92cc5_11 : Rule := ⟨"省国土空间规划", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_c587b7d92cc5_11 (e : Evidence) :
    review check_c587b7d92cc5_11 e = .missing ↔ gap check_c587b7d92cc5_11 e :=
  gap_iff check_c587b7d92cc5_11 e
example : tests check_c587b7d92cc5_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第十二条（节选）　城镇开发边界内的详细规划，由设区的市、县（市）人民政府自然资源主管部门组织编制，
组织实施主体
-/
def check_c587b7d92cc5_12 : Rule := ⟨"城镇开发边界内的详细规划，", "设区的市、县（市）人民政府自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_c587b7d92cc5_12 (e : Evidence) :
    review check_c587b7d92cc5_12 e = .missing ↔ gap check_c587b7d92cc5_12 e :=
  gap_iff check_c587b7d92cc5_12 e
example : tests check_c587b7d92cc5_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十六条（节选）　其他镇的总体规划由镇人民政府组织编制，
组织实施主体
-/
def check_dfa23be1148e_16 : Rule := ⟨"其他镇的总体规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_dfa23be1148e_16 (e : Evidence) :
    review check_dfa23be1148e_16 e = .missing ↔ gap check_dfa23be1148e_16 e :=
  gap_iff check_dfa23be1148e_16 e
example : tests check_dfa23be1148e_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第六十三条（节选）　城乡规划督察员制度的具体规定由省人民政府另行制定。
制定编制主体
-/
def check_dfa23be1148e_63 : Rule := ⟨"城乡规划督察员制度的具体规定", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_dfa23be1148e_63 (e : Evidence) :
    review check_dfa23be1148e_63 e = .missing ↔ gap check_dfa23be1148e_63 e :=
  gap_iff check_dfa23be1148e_63 e
example : tests check_dfa23be1148e_63 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第七十六条（节选）　建设工程未取得规划核实合格手续，建设单位组织竣工验收的，由县级以上人民政府城乡规划主管部门责令改正；
责令改正主体
-/
def check_dfa23be1148e_76 : Rule := ⟨"建设工程未取得规划核实合格手续，建设单位组织竣工验收的，", "县级以上人民政府城乡规划主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_dfa23be1148e_76 (e : Evidence) :
    review check_dfa23be1148e_76 e = .missing ↔ gap check_dfa23be1148e_76 e :=
  gap_iff check_dfa23be1148e_76 e
example : tests check_dfa23be1148e_76 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十七条（节选）　从事各类工程建设项目招标代理业务的招标代理机构的资格，由省以上建设行政主管部门认定。
决定审批主体
-/
def check_25a91bd07b24_17 : Rule := ⟨"从事各类工程建设项目招标代理业务的招标代理机构的资格，", "省以上建设行政主管部门", .decide, "认定", false, false⟩
theorem rule_25a91bd07b24_17 (e : Evidence) :
    review check_25a91bd07b24_17 e = .missing ↔ gap check_25a91bd07b24_17 e :=
  gap_iff check_25a91bd07b24_17 e
example : tests check_25a91bd07b24_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第八条（节选）　有关主管部门委托省教育行政部门认定的，由省教育行政部门认定。
决定审批主体
-/
def check_4b1068a9293d_8 : Rule := ⟨"有关主管部门委托省教育行政部门认定的，", "省教育行政部门", .decide, "认定", false, false⟩
theorem rule_4b1068a9293d_8 (e : Evidence) :
    review check_4b1068a9293d_8 e = .missing ↔ gap check_4b1068a9293d_8 e :=
  gap_iff check_4b1068a9293d_8 e
example : tests check_4b1068a9293d_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第三十五条（节选）　本办法的具体应用问题，由省人民政府负责解释。
办理管理主体
-/
def check_4b1068a9293d_35 : Rule := ⟨"本办法的具体应用问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_4b1068a9293d_35 (e : Evidence) :
    review check_4b1068a9293d_35 e = .missing ↔ gap check_4b1068a9293d_35 e :=
  gap_iff check_4b1068a9293d_35 e
example : tests check_4b1068a9293d_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三十条（节选）　地下文物面临破坏危险，确需进行抢救性发掘的，由省文物行政部门组织发掘，
组织实施主体
-/
def check_25ba3f7da0ea_30 : Rule := ⟨"地下文物面临破坏危险，确需进行抢救性发掘的，", "省文物行政部门", .organize, "组织发掘", false, false⟩
theorem rule_25ba3f7da0ea_30 (e : Evidence) :
    review check_25ba3f7da0ea_30 e = .missing ↔ gap check_25ba3f7da0ea_30 e :=
  gap_iff check_25ba3f7da0ea_30 e
example : tests check_25ba3f7da0ea_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第十八条（节选）　具体保护管理办法由省人民政府制定。
制定编制主体
-/
def check_e22dfacb51db_18 : Rule := ⟨"具体保护管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_e22dfacb51db_18 (e : Evidence) :
    review check_e22dfacb51db_18 e = .missing ↔ gap check_e22dfacb51db_18 e :=
  gap_iff check_e22dfacb51db_18 e
example : tests check_e22dfacb51db_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十六条（节选）　协商不成的，由村民委员会协调解决。
组织实施主体
-/
def check_e22dfacb51db_36 : Rule := ⟨"协商不成的，", "村民委员会", .organize, "协调解决", false, false⟩
theorem rule_e22dfacb51db_36 (e : Evidence) :
    review check_e22dfacb51db_36 e = .missing ↔ gap check_e22dfacb51db_36 e :=
  gap_iff check_e22dfacb51db_36 e
example : tests check_e22dfacb51db_36 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第八条（节选）　防洪、治涝、灌溉、航运、供水、水力发电、渔业、水资源保护、水土保持、水文、节约用水等专业规划，由县级以上人民政府有关部门编制，
制定编制主体
-/
def check_3241d34b8d9a_8 : Rule := ⟨"防洪、治涝、灌溉、航运、供水、水力发电、渔业、水资源保护、水土保持、水文、节约用水等专业规划，", "县级以上人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_3241d34b8d9a_8 (e : Evidence) :
    review check_3241d34b8d9a_8 e = .missing ↔ gap check_3241d34b8d9a_8 e :=
  gap_iff check_3241d34b8d9a_8 e
example : tests check_3241d34b8d9a_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三十五条（节选）　协商、调解不成的，由共同的上一级人民政府或其水行政主管部门处理。
办理管理主体
-/
def check_3241d34b8d9a_35 : Rule := ⟨"协商、调解不成的，", "共同的上一级人民政府或其水行政主管部门", .administer, "处理", false, false⟩
theorem rule_3241d34b8d9a_35 (e : Evidence) :
    review check_3241d34b8d9a_35 e = .missing ↔ gap check_3241d34b8d9a_35 e :=
  gap_iff check_3241d34b8d9a_35 e
example : tests check_3241d34b8d9a_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十七条（节选）　事故调查组由管理矿山企业的主管部门、劳动行政主管部门、监察部门、人民检察院和工会组织共同参加。
组织实施主体
-/
def check_6ecc53321c72_37 : Rule := ⟨"事故调查组", "管理矿山企业的主管部门、劳动行政主管部门、监察部门、人民检察院和工会", .organize, "组织共同参加", false, false⟩
theorem rule_6ecc53321c72_37 (e : Evidence) :
    review check_6ecc53321c72_37 e = .missing ↔ gap check_6ecc53321c72_37 e :=
  gap_iff check_6ecc53321c72_37 e
example : tests check_6ecc53321c72_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第三十九条（节选）　事故调查组由管理矿山企业的主管部门负责组织。
办理管理主体
-/
def check_6ecc53321c72_39 : Rule := ⟨"事故调查组", "管理矿山企业的主管部门", .administer, "负责组织", false, false⟩
theorem rule_6ecc53321c72_39 (e : Evidence) :
    review check_6ecc53321c72_39 e = .missing ↔ gap check_6ecc53321c72_39 e :=
  gap_iff check_6ecc53321c72_39 e
example : tests check_6ecc53321c72_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第五十二条（节选）　本办法的具体应用问题，由省劳动行政主管部门负责解释。
办理管理主体
-/
def check_6ecc53321c72_52 : Rule := ⟨"本办法的具体应用问题，", "省劳动行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_6ecc53321c72_52 (e : Evidence) :
    review check_6ecc53321c72_52 e = .missing ↔ gap check_6ecc53321c72_52 e :=
  gap_iff check_6ecc53321c72_52 e
example : tests check_6ecc53321c72_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第七条（节选）　全省治涝规划由省水行政主管部门制定。
制定编制主体
-/
def check_2c856d295ec0_7 : Rule := ⟨"全省治涝规划", "省水行政主管部门", .prepare, "制定", false, false⟩
theorem rule_2c856d295ec0_7 (e : Evidence) :
    review check_2c856d295ec0_7 e = .missing ↔ gap check_2c856d295ec0_7 e :=
  gap_iff check_2c856d295ec0_7 e
example : tests check_2c856d295ec0_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第十条（节选）　省确定的主要河道、跨省辖市河道及大型水库下游河道的规划治导线，由省水行政主管部门拟定，
制定编制主体
-/
def check_2c856d295ec0_10 : Rule := ⟨"省确定的主要河道、跨省辖市河道及大型水库下游河道的规划治导线，", "省水行政主管部门", .prepare, "拟定", false, false⟩
theorem rule_2c856d295ec0_10 (e : Evidence) :
    review check_2c856d295ec0_10 e = .missing ↔ gap check_2c856d295ec0_10 e :=
  gap_iff check_2c856d295ec0_10 e
example : tests check_2c856d295ec0_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第十一条（节选）　河道、水库管理范围内的土地，属国家所有的，由河道、水库管理单位依法管理使用。
办理管理主体
-/
def check_2c856d295ec0_11 : Rule := ⟨"河道、水库管理范围内的土地，属国家所有的，", "河道、水库管理单位", .administer, "管理使用", true, false⟩
theorem rule_2c856d295ec0_11 (e : Evidence) :
    review check_2c856d295ec0_11 e = .missing ↔ gap check_2c856d295ec0_11 e :=
  gap_iff check_2c856d295ec0_11 e
example : tests check_2c856d295ec0_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第十九条（节选）　编制洪水影响评价报告的具体办法由省水行政主管部门制定。
制定编制主体
-/
def check_2c856d295ec0_19 : Rule := ⟨"编制洪水影响评价报告的具体办法", "省水行政主管部门", .prepare, "制定", false, false⟩
theorem rule_2c856d295ec0_19 (e : Evidence) :
    review check_2c856d295ec0_19 e = .missing ↔ gap check_2c856d295ec0_19 e :=
  gap_iff check_2c856d295ec0_19 e
example : tests check_2c856d295ec0_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第二十条（节选）　对经依法批准建设的国家、省重点防洪工程，在施工中与群众发生纠纷的，由当地县级人民政府负责做好协调工作，
办理管理主体
-/
def check_2c856d295ec0_20 : Rule := ⟨"对经依法批准建设的国家、省重点防洪工程，在施工中与群众发生纠纷的，", "当地县级人民政府", .administer, "负责做好协调工作", false, false⟩
theorem rule_2c856d295ec0_20 (e : Evidence) :
    review check_2c856d295ec0_20 e = .missing ↔ gap check_2c856d295ec0_20 e :=
  gap_iff check_2c856d295ec0_20 e
example : tests check_2c856d295ec0_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第二十六条（节选）　大型水库及重点中型水库的汛期调度运用计划，由省防汛指挥机构组织拟定，
组织实施主体
-/
def check_2c856d295ec0_26 : Rule := ⟨"大型水库及重点中型水库的汛期调度运用计划，", "省防汛指挥机构", .organize, "组织拟定", false, false⟩
theorem rule_2c856d295ec0_26 (e : Evidence) :
    review check_2c856d295ec0_26 e = .missing ↔ gap check_2c856d295ec0_26 e :=
  gap_iff check_2c856d295ec0_26 e
example : tests check_2c856d295ec0_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第二十八条（节选）　逾期不清除的，由防汛指挥机构组织强行清除，
组织实施主体
-/
def check_2c856d295ec0_28 : Rule := ⟨"逾期不清除的，", "防汛指挥机构", .organize, "组织强行清除", false, false⟩
theorem rule_2c856d295ec0_28 (e : Evidence) :
    review check_2c856d295ec0_28 e = .missing ↔ gap check_2c856d295ec0_28 e :=
  gap_iff check_2c856d295ec0_28 e
example : tests check_2c856d295ec0_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第二十九条（节选）　其他蓄滞洪区的调度运用，由省防汛指挥机构负责。
办理管理主体
-/
def check_2c856d295ec0_29 : Rule := ⟨"其他蓄滞洪区的调度运用，", "省防汛指挥机构", .administer, "负责", false, false⟩
theorem rule_2c856d295ec0_29 (e : Evidence) :
    review check_2c856d295ec0_29 e = .missing ↔ gap check_2c856d295ec0_29 e :=
  gap_iff check_2c856d295ec0_29 e
example : tests check_2c856d295ec0_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十条（节选）　黄河干支流未划定水利工程管理范围和保护范围的，由县级以上人民政府组织有关部门和机构依法划定，
组织实施主体
-/
def check_4cc19201a494_30 : Rule := ⟨"黄河干支流未划定水利工程管理范围和保护范围的，", "县级以上人民政府", .organize, "组织有关部门和机构依法划定", false, false⟩
theorem rule_4cc19201a494_30 (e : Evidence) :
    review check_4cc19201a494_30 e = .missing ↔ gap check_4cc19201a494_30 e :=
  gap_iff check_4cc19201a494_30 e
example : tests check_4cc19201a494_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第五十五条（节选）　黄河干流的水量由省黄河河务部门负责调度；
办理管理主体
-/
def check_4cc19201a494_55 : Rule := ⟨"黄河干流的水量", "省黄河河务部门", .administer, "负责调度", false, false⟩
theorem rule_4cc19201a494_55 (e : Evidence) :
    review check_4cc19201a494_55 e = .missing ↔ gap check_4cc19201a494_55 e :=
  gap_iff check_4cc19201a494_55 e
example : tests check_4cc19201a494_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二十三条（节选）　小型和零星分散的矿产储量规模的划分标准，由省矿产储量审批机构规定。
制定编制主体
-/
def check_82a48a07c49f_23 : Rule := ⟨"小型和零星分散的矿产储量规模的划分标准，", "省矿产储量审批机构", .prepare, "规定", false, false⟩
theorem rule_82a48a07c49f_23 (e : Evidence) :
    review check_82a48a07c49f_23 e = .missing ↔ gap check_82a48a07c49f_23 e :=
  gap_iff check_82a48a07c49f_23 e
example : tests check_82a48a07c49f_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二十四条（节选）　允许个体采挖的零星分散矿产资源的标准和矿种，由省地质矿产主管部门公布。
公告发布主体
-/
def check_82a48a07c49f_24 : Rule := ⟨"允许个体采挖的零星分散矿产资源的标准和矿种，", "省地质矿产主管部门", .publish, "公布", false, false⟩
theorem rule_82a48a07c49f_24 (e : Evidence) :
    review check_82a48a07c49f_24 e = .missing ↔ gap check_82a48a07c49f_24 e :=
  gap_iff check_82a48a07c49f_24 e
example : tests check_82a48a07c49f_24 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二十五条（节选）　省辖市、县（市、区）地质矿产管理部门发放采矿许可证的情况，由省辖市地质矿产管理部门定期汇总向省地质矿产主管部门备案。
办理管理主体
-/
def check_82a48a07c49f_25 : Rule := ⟨"省辖市、县（市、区）地质矿产管理部门发放采矿许可证的情况，", "省辖市地质矿产管理部门定期汇总向省地质矿产主管部门", .administer, "备案", false, false⟩
theorem rule_82a48a07c49f_25 (e : Evidence) :
    review check_82a48a07c49f_25 e = .missing ↔ gap check_82a48a07c49f_25 e :=
  gap_iff check_82a48a07c49f_25 e
example : tests check_82a48a07c49f_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十六条（节选）　保留与用人单位劳动关系的，由用人单位安排适当工作。
办理管理主体
-/
def check_8c347c7af640_36 : Rule := ⟨"保留与用人单位劳动关系的，", "用人单位", .administer, "安排适当工作", false, false⟩
theorem rule_8c347c7af640_36 (e : Evidence) :
    review check_8c347c7af640_36 e = .missing ↔ gap check_8c347c7af640_36 e :=
  gap_iff check_8c347c7af640_36 e
example : tests check_8c347c7af640_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十六条（节选）　因用人单位缴纳工伤保险费基数不实造成工伤职工工伤保险待遇降低的，由用人单位承担责任，
办理管理主体
-/
def check_8c347c7af640_46 : Rule := ⟨"因用人单位缴纳工伤保险费基数不实造成工伤职工工伤保险待遇降低的，", "用人单位", .administer, "承担责任", false, false⟩
theorem rule_8c347c7af640_46 (e : Evidence) :
    review check_8c347c7af640_46 e = .missing ↔ gap check_8c347c7af640_46 e :=
  gap_iff check_8c347c7af640_46 e
example : tests check_8c347c7af640_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十二条（节选）　开办广播电台、电视台由当地广播电视行政部门报同级人民政府同意，
决定审批主体
-/
def check_ea0cb3dc4372_12 : Rule := ⟨"开办广播电台、电视台", "当地广播电视行政部门报同级人民政府", .decide, "同意", false, false⟩
theorem rule_ea0cb3dc4372_12 (e : Evidence) :
    review check_ea0cb3dc4372_12 e = .missing ↔ gap check_ea0cb3dc4372_12 e :=
  gap_iff check_ea0cb3dc4372_12 e
example : tests check_ea0cb3dc4372_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三十七条（节选）　实行总承包的建设工程，其保修工作由总承包单位负责；
办理管理主体
-/
def check_904001405ac8_37 : Rule := ⟨"实行总承包的建设工程，其保修工作", "总承包单位", .administer, "负责", false, false⟩
theorem rule_904001405ac8_37 (e : Evidence) :
    review check_904001405ac8_37 e = .missing ↔ gap check_904001405ac8_37 e :=
  gap_iff check_904001405ac8_37 e
example : tests check_904001405ac8_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三十三条（节选）　省级开发区拟升级为国家级开发区的，由设区的市人民政府向省人民政府提出申请，
制定编制主体
-/
def check_1674a4dea68b_33 : Rule := ⟨"省级开发区拟升级为国家级开发区的，", "设区的市人民政府向省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_1674a4dea68b_33 (e : Evidence) :
    review check_1674a4dea68b_33 e = .missing ↔ gap check_1674a4dea68b_33 e :=
  gap_iff check_1674a4dea68b_33 e
example : tests check_1674a4dea68b_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第三十四条（节选）　根据国家和省重大战略布局需要新设立省级开发区的，由设区的市人民政府向省人民政府提出申请，
制定编制主体
-/
def check_1674a4dea68b_34 : Rule := ⟨"根据国家和省重大战略布局需要新设立省级开发区的，", "设区的市人民政府向省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_1674a4dea68b_34 (e : Evidence) :
    review check_1674a4dea68b_34 e = .missing ↔ gap check_1674a4dea68b_34 e :=
  gap_iff check_1674a4dea68b_34 e
example : tests check_1674a4dea68b_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第八条（节选）　扶贫标准和扶贫范围由省人民政府确定。
决定审批主体
-/
def check_67d22869f36d_8 : Rule := ⟨"扶贫标准和扶贫范围", "省人民政府", .decide, "确定", false, false⟩
theorem rule_67d22869f36d_8 (e : Evidence) :
    review check_67d22869f36d_8 e = .missing ↔ gap check_67d22869f36d_8 e :=
  gap_iff check_67d22869f36d_8 e
example : tests check_67d22869f36d_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第五十三条（节选）　财政专项扶贫资金项目按照目标、任务、资金和权责到县的原则，资金使用、项目审批由县级人民政府负责。
办理管理主体
-/
def check_67d22869f36d_53 : Rule := ⟨"财政专项扶贫资金项目按照目标、任务、资金和权责到县的原则，资金使用、项目审批", "县级人民政府", .administer, "负责", false, false⟩
theorem rule_67d22869f36d_53 (e : Evidence) :
    review check_67d22869f36d_53 e = .missing ↔ gap check_67d22869f36d_53 e :=
  gap_iff check_67d22869f36d_53 e
example : tests check_67d22869f36d_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二十三条（节选）　政府非税收入退付由缴款义务人向征收单位提出申请，
制定编制主体
-/
def check_f9862573d194_23 : Rule := ⟨"政府非税收入退付", "缴款义务人向征收单位", .prepare, "提出申请", false, false⟩
theorem rule_f9862573d194_23 (e : Evidence) :
    review check_f9862573d194_23 e = .missing ↔ gap check_f9862573d194_23 e :=
  gap_iff check_f9862573d194_23 e
example : tests check_f9862573d194_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第四十二条（节选）　代收银行不按照规定收纳、清算、划转政府非税收入的，由财政部门责令改正；
责令改正主体
-/
def check_f9862573d194_42 : Rule := ⟨"代收银行不按照规定收纳、清算、划转政府非税收入的，", "财政部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_f9862573d194_42 (e : Evidence) :
    review check_f9862573d194_42 e = .missing ↔ gap check_f9862573d194_42 e :=
  gap_iff check_f9862573d194_42 e
example : tests check_f9862573d194_42 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第二十九条（节选）　纳入统一保障范围的机关，由机关事务管理部门统筹制定保障年度计划，
组织实施主体
-/
def check_adac27b83a11_29 : Rule := ⟨"纳入统一保障范围的机关，", "机关事务管理部门", .organize, "统筹制定保障年度计划", false, false⟩
theorem rule_adac27b83a11_29 (e : Evidence) :
    review check_adac27b83a11_29 e = .missing ↔ gap check_adac27b83a11_29 e :=
  gap_iff check_adac27b83a11_29 e
example : tests check_adac27b83a11_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第四十四条（节选）　省、设区的市人民政府有关行政主管部门在标准制定、实施过程中出现争议的，由同级标准化行政主管部门组织协商；
组织实施主体
-/
def check_e1751eec006a_44 : Rule := ⟨"省、设区的市人民政府有关行政主管部门在标准制定、实施过程中出现争议的，", "同级标准化行政主管部门", .organize, "组织协商", false, false⟩
theorem rule_e1751eec006a_44 (e : Evidence) :
    review check_e1751eec006a_44 e = .missing ↔ gap check_e1751eec006a_44 e :=
  gap_iff check_e1751eec006a_44 e
example : tests check_e1751eec006a_44 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十八条（节选）　合法建造的坟墓迁移费由用地单位支付。
办理管理主体
-/
def check_64bafba1d763_28 : Rule := ⟨"合法建造的坟墓迁移费", "用地单位", .administer, "支付", false, false⟩
theorem rule_64bafba1d763_28 (e : Evidence) :
    review check_64bafba1d763_28 e = .missing ↔ gap check_64bafba1d763_28 e :=
  gap_iff check_64bafba1d763_28 e
example : tests check_64bafba1d763_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第十条（节选）　减免办法由当地人民政府制定。
制定编制主体
-/
def check_e2026acef7d8_10 : Rule := ⟨"减免办法", "当地人民政府", .prepare, "制定", false, false⟩
theorem rule_e2026acef7d8_10 (e : Evidence) :
    review check_e2026acef7d8_10 e = .missing ↔ gap check_e2026acef7d8_10 e :=
  gap_iff check_e2026acef7d8_10 e
example : tests check_e2026acef7d8_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第十八条（节选）　其他小型水利工程，由乡镇人民政府、街道办事处负责管理。
办理管理主体
-/
def check_f39e607db339_18 : Rule := ⟨"其他小型水利工程，", "乡镇人民政府、街道办事处", .administer, "负责管理", false, false⟩
theorem rule_f39e607db339_18 (e : Evidence) :
    review check_f39e607db339_18 e = .missing ↔ gap check_f39e607db339_18 e :=
  gap_iff check_f39e607db339_18 e
example : tests check_f39e607db339_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第九条（节选）　水文测站的设立、迁移、改级、裁撤，由省水文机构报省人民政府水行政主管部门批准。
决定审批主体
-/
def check_458597ad7836_9 : Rule := ⟨"水文测站的设立、迁移、改级、裁撤，", "省水文机构报省人民政府水行政主管部门", .decide, "批准", false, false⟩
theorem rule_458597ad7836_9 (e : Evidence) :
    review check_458597ad7836_9 e = .missing ↔ gap check_458597ad7836_9 e :=
  gap_iff check_458597ad7836_9 e
example : tests check_458597ad7836_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十七条（节选）　水文分析计算由取得相应资质的单位实施。
组织实施主体
-/
def check_458597ad7836_17 : Rule := ⟨"水文分析计算", "取得相应资质的单位", .organize, "实施", false, false⟩
theorem rule_458597ad7836_17 (e : Evidence) :
    review check_458597ad7836_17 e = .missing ↔ gap check_458597ad7836_17 e :=
  gap_iff check_458597ad7836_17 e
example : tests check_458597ad7836_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十一条（节选）　其他确需建立相对独立平面坐标系统的，由省人民政府测绘地理信息主管部门批准。
决定审批主体
-/
def check_8d56befcd458_11 : Rule := ⟨"其他确需建立相对独立平面坐标系统的，", "省人民政府测绘地理信息主管部门", .decide, "批准", false, false⟩
theorem rule_8d56befcd458_11 (e : Evidence) :
    review check_8d56befcd458_11 e = .missing ↔ gap check_8d56befcd458_11 e :=
  gap_iff check_8d56befcd458_11 e
example : tests check_8d56befcd458_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十六条（节选）　所需迁建费用由工程建设单位承担。
办理管理主体
-/
def check_8d56befcd458_16 : Rule := ⟨"所需迁建费用", "工程建设单位", .administer, "承担", false, false⟩
theorem rule_8d56befcd458_16 (e : Evidence) :
    review check_8d56befcd458_16 e = .missing ↔ gap check_8d56befcd458_16 e :=
  gap_iff check_8d56befcd458_16 e
example : tests check_8d56befcd458_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十四条（节选）　县级以上消费者协会实行理事会制度，理事由有关部门、人民团体、消费者协会组织推举的理事和消费者代表组成。
组织实施主体
-/
def check_c45a9b0f604d_34 : Rule := ⟨"县级以上消费者协会实行理事会制度，理事", "有关部门、人民团体、消费者协会", .organize, "组织推举的理事和消费者代表组成", false, false⟩
theorem rule_c45a9b0f604d_34 (e : Evidence) :
    review check_c45a9b0f604d_34 e = .missing ↔ gap check_c45a9b0f604d_34 e :=
  gap_iff check_c45a9b0f604d_34 e
example : tests check_c45a9b0f604d_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第三十四条（节选）　县级以上人民政府财政部门负责对符合处置条件并需要按照规定上缴国库的涉案财物统一处置，具体办法由省人民政府制定。
制定编制主体
-/
def check_7a7a9e3bc31f_34 : Rule := ⟨"县级以上人民政府财政部门负责对符合处置条件并需要按照规定上缴国库的涉案财物统一处置，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_7a7a9e3bc31f_34 (e : Evidence) :
    review check_7a7a9e3bc31f_34 e = .missing ↔ gap check_7a7a9e3bc31f_34 e :=
  gap_iff check_7a7a9e3bc31f_34 e
example : tests check_7a7a9e3bc31f_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第十条（节选）　烟叶优良品种由当地烟草公司组织供应。
组织实施主体
-/
def check_c80d7d012819_10 : Rule := ⟨"烟叶优良品种", "当地烟草公司", .organize, "组织供应", false, false⟩
theorem rule_c80d7d012819_10 (e : Evidence) :
    review check_c80d7d012819_10 e = .missing ↔ gap check_c80d7d012819_10 e :=
  gap_iff check_c80d7d012819_10 e
example : tests check_c80d7d012819_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第五十八条（节选）　农村燃气管理的具体办法由省人民政府制定。
制定编制主体
-/
def check_1132a22bf4fd_58 : Rule := ⟨"农村燃气管理的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_1132a22bf4fd_58 (e : Evidence) :
    review check_1132a22bf4fd_58 e = .missing ↔ gap check_1132a22bf4fd_58 e :=
  gap_iff check_1132a22bf4fd_58 e
example : tests check_1132a22bf4fd_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第五条（节选）　办公室的设置，由本级人民政府确定。
决定审批主体
-/
def check_7c426a115fcb_5 : Rule := ⟨"办公室的设置，", "本级人民政府", .decide, "确定", false, false⟩
theorem rule_7c426a115fcb_5 (e : Evidence) :
    review check_7c426a115fcb_5 e = .missing ↔ gap check_7c426a115fcb_5 e :=
  gap_iff check_7c426a115fcb_5 e
example : tests check_7c426a115fcb_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第十七条（节选）　限制养犬的具体管理办法由省人民政府另行规定。
制定编制主体
-/
def check_7c426a115fcb_17 : Rule := ⟨"限制养犬的具体管理办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_7c426a115fcb_17 (e : Evidence) :
    review check_7c426a115fcb_17 e = .missing ↔ gap check_7c426a115fcb_17 e :=
  gap_iff check_7c426a115fcb_17 e
example : tests check_7c426a115fcb_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第二十七条（节选）　业主委员会逾期仍不召开的，由街道办事处、乡镇人民政府负责召集。
办理管理主体
-/
def check_f97e84ca3def_27 : Rule := ⟨"业主委员会逾期仍不召开的，", "街道办事处、乡镇人民政府", .administer, "负责召集", false, false⟩
theorem rule_f97e84ca3def_27 (e : Evidence) :
    review check_f97e84ca3def_27 e = .missing ↔ gap check_f97e84ca3def_27 e :=
  gap_iff check_f97e84ca3def_27 e
example : tests check_f97e84ca3def_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二十条（节选）　其他工业用盐由省盐业行政主管部门统一管理，
办理管理主体
-/
def check_8dffd0848354_20 : Rule := ⟨"其他工业用盐", "省盐业行政主管部门", .administer, "统一管理", false, false⟩
theorem rule_8dffd0848354_20 (e : Evidence) :
    review check_8dffd0848354_20 e = .missing ↔ gap check_8dffd0848354_20 e :=
  gap_iff check_8dffd0848354_20 e
example : tests check_8dffd0848354_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第十条（节选）　公共信用信息和市场信用信息归集、报送办法由省人民政府制定。
制定编制主体
-/
def check_d26d6050f7b1_10 : Rule := ⟨"公共信用信息和市场信用信息归集、报送办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d26d6050f7b1_10 (e : Evidence) :
    review check_d26d6050f7b1_10 e = .missing ↔ gap check_d26d6050f7b1_10 e :=
  gap_iff check_d26d6050f7b1_10 e
example : tests check_d26d6050f7b1_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第三条（节选）　名录由省人民政府制定并及时向社会公布。
制定编制主体
-/
def check_ac3f254e8c13_3 : Rule := ⟨"名录", "省人民政府", .prepare, "制定并及时向社会公布", false, false⟩
theorem rule_ac3f254e8c13_3 (e : Evidence) :
    review check_ac3f254e8c13_3 e = .missing ↔ gap check_ac3f254e8c13_3 e :=
  gap_iff check_ac3f254e8c13_3 e
example : tests check_ac3f254e8c13_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第二十八条（节选）　实施八十周岁以上老年人高龄津贴制度，发放高龄津贴的具体办法和标准由省辖市人民政府制定。
制定编制主体
-/
def check_74d5716a033c_28 : Rule := ⟨"实施八十周岁以上老年人高龄津贴制度，发放高龄津贴的具体办法和标准", "省辖市人民政府", .prepare, "制定", false, false⟩
theorem rule_74d5716a033c_28 (e : Evidence) :
    review check_74d5716a033c_28 e = .missing ↔ gap check_74d5716a033c_28 e :=
  gap_iff check_74d5716a033c_28 e
example : tests check_74d5716a033c_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第二十六条（节选）　职业技能鉴定实行职业资格目录清单管理制度，由职业技能鉴定机构实施。
组织实施主体
-/
def check_04015588d653_26 : Rule := ⟨"职业技能鉴定实行职业资格目录清单管理制度，", "职业技能鉴定机构", .organize, "实施", false, false⟩
theorem rule_04015588d653_26 (e : Evidence) :
    review check_04015588d653_26 e = .missing ↔ gap check_04015588d653_26 e :=
  gap_iff check_04015588d653_26 e
example : tests check_04015588d653_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第十一条（节选）　高等职业学校教育由专科、本科及以上教育层次的高等职业学校和普通高等学校实施。
组织实施主体
-/
def check_c0c90a627d25_11 : Rule := ⟨"高等职业学校教育", "专科、本科及以上教育层次的高等职业学校和普通高等学校", .organize, "实施", false, false⟩
theorem rule_c0c90a627d25_11 (e : Evidence) :
    review check_c0c90a627d25_11 e = .missing ↔ gap check_c0c90a627d25_11 e :=
  gap_iff check_c0c90a627d25_11 e
example : tests check_c0c90a627d25_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第十七条（节选）　实施资质认证制度的具体办法由省卫生行政部门制定。
制定编制主体
-/
def check_4b98b7353f48_17 : Rule := ⟨"实施资质认证制度的具体办法", "省卫生行政部门", .prepare, "制定", false, false⟩
theorem rule_4b98b7353f48_17 (e : Evidence) :
    review check_4b98b7353f48_17 e = .missing ↔ gap check_4b98b7353f48_17 e :=
  gap_iff check_4b98b7353f48_17 e
example : tests check_4b98b7353f48_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二十五条（节选）　职业健康检查管理办法由省卫生行政部门制定。
制定编制主体
-/
def check_4b98b7353f48_25 : Rule := ⟨"职业健康检查管理办法", "省卫生行政部门", .prepare, "制定", false, false⟩
theorem rule_4b98b7353f48_25 (e : Evidence) :
    review check_4b98b7353f48_25 e = .missing ↔ gap check_4b98b7353f48_25 e :=
  gap_iff check_4b98b7353f48_25 e
example : tests check_4b98b7353f48_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第三十一条（节选）　劳动者在终止或解除劳动合同后待业期间发现患有职业病的，其职业病待遇由造成该职业病的单位负责；
办理管理主体
-/
def check_4b98b7353f48_31 : Rule := ⟨"劳动者在终止或解除劳动合同后待业期间发现患有职业病的，其职业病待遇", "造成该职业病的单位", .administer, "负责", false, false⟩
theorem rule_4b98b7353f48_31 (e : Evidence) :
    review check_4b98b7353f48_31 e = .missing ↔ gap check_4b98b7353f48_31 e :=
  gap_iff check_4b98b7353f48_31 e
example : tests check_4b98b7353f48_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第十三条（节选）　行政执法机关的行政执法主体资格由本级人民政府依法确认，
决定审批主体
-/
def check_65b80b004d44_13 : Rule := ⟨"行政执法机关的行政执法主体资格", "本级人民政府", .decide, "确认", true, false⟩
theorem rule_65b80b004d44_13 (e : Evidence) :
    review check_65b80b004d44_13 e = .missing ↔ gap check_65b80b004d44_13 e :=
  gap_iff check_65b80b004d44_13 e
example : tests check_65b80b004d44_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第六十六条（节选）　道路运输经营者发生较大及以上道路运输安全事故，且负主要以上责任的，由县级以上人民政府交通运输主管部门责令限期整改；
责令改正主体
-/
def check_aaf8dcfed04b_66 : Rule := ⟨"道路运输经营者发生较大及以上道路运输安全事故，且负主要以上责任的，", "县级以上人民政府交通运输主管部门", .orderCorrection, "责令限期整改", false, false⟩
theorem rule_aaf8dcfed04b_66 (e : Evidence) :
    review check_aaf8dcfed04b_66 e = .missing ↔ gap check_aaf8dcfed04b_66 e :=
  gap_iff check_aaf8dcfed04b_66 e
example : tests check_aaf8dcfed04b_66 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第四条（节选）　在野生植物资源保护、科学研究、培育利用和宣传教育方面成绩显著的单位和个人，由县级以上人民政府给予奖励。
办理管理主体
-/
def check_172c9066cf00_4 : Rule := ⟨"在野生植物资源保护、科学研究、培育利用和宣传教育方面成绩显著的单位和个人，", "县级以上人民政府", .administer, "给予奖励", false, false⟩
theorem rule_172c9066cf00_4 (e : Evidence) :
    review check_172c9066cf00_4 e = .missing ↔ gap check_172c9066cf00_4 e :=
  gap_iff check_172c9066cf00_4 e
example : tests check_172c9066cf00_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第三十三条（节选）　地震小区划工作由县级以上人民政府组织开展，
组织实施主体
-/
def check_8ce0bf711ffe_33 : Rule := ⟨"地震小区划工作", "县级以上人民政府", .organize, "组织开展", false, false⟩
theorem rule_8ce0bf711ffe_33 (e : Evidence) :
    review check_8ce0bf711ffe_33 e = .missing ↔ gap check_8ce0bf711ffe_33 e :=
  gap_iff check_8ce0bf711ffe_33 e
example : tests check_8ce0bf711ffe_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十八条（节选）　黄河干流和沁河干流大、中、小型提灌站、涵闸等取水工程由黄河河务部门管理。
办理管理主体
-/
def check_c05832e41427_18 : Rule := ⟨"黄河干流和沁河干流大、中、小型提灌站、涵闸等取水工程", "黄河河务部门", .administer, "管理", false, false⟩
theorem rule_c05832e41427_18 (e : Evidence) :
    review check_c05832e41427_18 e = .missing ↔ gap check_c05832e41427_18 e :=
  gap_iff check_c05832e41427_18 e
example : tests check_c05832e41427_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第三十条（节选）　因修建黄河工程依法征收的土地（水面）属国家所有，由黄河河务部门负责管理。
办理管理主体
-/
def check_c05832e41427_30 : Rule := ⟨"因修建黄河工程依法征收的土地（水面）属国家所有，", "黄河河务部门", .administer, "负责管理", false, false⟩
theorem rule_c05832e41427_30 (e : Evidence) :
    review check_c05832e41427_30 e = .missing ↔ gap check_c05832e41427_30 e :=
  gap_iff check_c05832e41427_30 e
example : tests check_c05832e41427_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十七条（节选）　逾期不清除的，由黄河河道主管机关提出清障计划和实施方案，
制定编制主体
-/
def check_af5bc69ebd3e_47 : Rule := ⟨"逾期不清除的，", "黄河河道主管机关", .prepare, "提出清障计划和实施方案", false, false⟩
theorem rule_af5bc69ebd3e_47 (e : Evidence) :
    review check_af5bc69ebd3e_47 e = .missing ↔ gap check_af5bc69ebd3e_47 e :=
  gap_iff check_af5bc69ebd3e_47 e
example : tests check_af5bc69ebd3e_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第四十九条（节选）　因在黄河河道上修建各类工程设施，影响黄河防洪并造成河道防洪和整治工程及其养护费用增加的，增加的费用由修建工程设施的单位承担。
办理管理主体
-/
def check_af5bc69ebd3e_49 : Rule := ⟨"因在黄河河道上修建各类工程设施，影响黄河防洪并造成河道防洪和整治工程及其养护费用增加的，增加的费用", "修建工程设施的单位", .administer, "承担", false, false⟩
theorem rule_af5bc69ebd3e_49 (e : Evidence) :
    review check_af5bc69ebd3e_49 e = .missing ↔ gap check_af5bc69ebd3e_49 e :=
  gap_iff check_af5bc69ebd3e_49 e
example : tests check_af5bc69ebd3e_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十条（节选）　具体审批事项由省人民政府确定并对外公布。
决定审批主体
-/
def check_06a9b1e47c9b_10 : Rule := ⟨"具体审批事项", "省人民政府", .decide, "确定并对外公布", false, false⟩
theorem rule_06a9b1e47c9b_10 (e : Evidence) :
    review check_06a9b1e47c9b_10 e = .missing ↔ gap check_06a9b1e47c9b_10 e :=
  gap_iff check_06a9b1e47c9b_10 e
example : tests check_06a9b1e47c9b_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五条（节选）　具体权责清单由自主创新示范区所在地省辖市人民政府确定并公布。
决定审批主体
-/
def check_031ee4911312_5 : Rule := ⟨"具体权责清单", "自主创新示范区所在地省辖市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_031ee4911312_5 (e : Evidence) :
    review check_031ee4911312_5 e = .missing ↔ gap check_031ee4911312_5 e :=
  gap_iff check_031ee4911312_5 e
example : tests check_031ee4911312_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五十五条（节选）　建立健全自主创新示范区与省直部门直通车制度，具体事项清单由省人民政府确定并公布，
决定审批主体
-/
def check_031ee4911312_55 : Rule := ⟨"建立健全自主创新示范区与省直部门直通车制度，具体事项清单", "省人民政府", .decide, "确定并公布", false, false⟩
theorem rule_031ee4911312_55 (e : Evidence) :
    review check_031ee4911312_55 e = .missing ↔ gap check_031ee4911312_55 e :=
  gap_iff check_031ee4911312_55 e
example : tests check_031ee4911312_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
