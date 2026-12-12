import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第十二条（节选）　执法检查组应当听取有关法律法规实施机关的执法情况汇报。
听取职责核对
-/
def check_a9f430f5395c_12 : Rule := ⟨"执法检查组", .procedure, "听取", "有关法律法规实施机关的执法情况汇报"⟩
theorem rule_a9f430f5395c_12 (e : Evidence) :
    review check_a9f430f5395c_12 e = .met ↔ fulfilled check_a9f430f5395c_12 e :=
  met_iff check_a9f430f5395c_12 e
example : tests check_a9f430f5395c_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第十三条（节选）　有关部门和地方应当支持执法检查组的工作，
支持职责核对
-/
def check_a9f430f5395c_13 : Rule := ⟨"有关部门和地方", .assistance, "支持", "执法检查组的工作"⟩
theorem rule_a9f430f5395c_13 (e : Evidence) :
    review check_a9f430f5395c_13 e = .met ↔ fulfilled check_a9f430f5395c_13 e :=
  met_iff check_a9f430f5395c_13 e
example : tests check_a9f430f5395c_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第三十条（节选）　业主委员会不能正常开展工作的，物业所在地街道办事处（镇人民政府）应当组织召开业主大会临时会议对业主委员会进行调整。
组织职责核对
-/
def check_80715d826da0_30 : Rule := ⟨"业主委员会不能正常开展工作的，物业所在地街道办事处（镇人民政府）", .coordination, "组织", "召开业主大会临时会议对业主委员会进行调整"⟩
theorem rule_80715d826da0_30 (e : Evidence) :
    review check_80715d826da0_30 e = .met ↔ fulfilled check_80715d826da0_30 e :=
  met_iff check_80715d826da0_30 e
example : tests check_80715d826da0_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第七十一条（节选）　市、县（市）、区物业管理主管部门和街道办事处（镇人民政府）应当组织开展物业管理法律、法规的宣传工作，
组织开展职责核对
-/
def check_80715d826da0_71 : Rule := ⟨"市、县（市）、区物业管理主管部门和街道办事处（镇人民政府）", .combined, "组织开展", "物业管理法律、法规的宣传工作"⟩
theorem rule_80715d826da0_71 (e : Evidence) :
    review check_80715d826da0_71 e = .met ↔ fulfilled check_80715d826da0_71 e :=
  met_iff check_80715d826da0_71 e
example : tests check_80715d826da0_71 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第二十六条（节选）　代表应当听取人民群众的意见和建议，
听取职责核对
-/
def check_c2deb917b3d7_26 : Rule := ⟨"代表", .procedure, "听取", "人民群众的意见和建议"⟩
theorem rule_c2deb917b3d7_26 (e : Evidence) :
    review check_c2deb917b3d7_26 e = .met ↔ fulfilled check_c2deb917b3d7_26 e :=
  met_iff check_c2deb917b3d7_26 e
example : tests check_c2deb917b3d7_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c2deb917b3d7_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c2deb917b3d7_27 (e : Evidence) :
    review check_c2deb917b3d7_27 e = .met ↔ fulfilled check_c2deb917b3d7_27 e :=
  met_iff check_c2deb917b3d7_27 e
example : tests check_c2deb917b3d7_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第四十三条（节选）　常务委员会分组审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c2deb917b3d7_43 : Rule := ⟨"常务委员会分组审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c2deb917b3d7_43 (e : Evidence) :
    review check_c2deb917b3d7_43 e = .met ↔ fulfilled check_c2deb917b3d7_43 e :=
  met_iff check_c2deb917b3d7_43 e
example : tests check_c2deb917b3d7_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第三条（节选）　城乡供水应当推进农村和城市同水源、同管网、同水质、同服务，
推进职责核对
-/
def check_150bbff7aa16_3 : Rule := ⟨"城乡供水", .promotion, "推进", "农村和城市同水源、同管网、同水质、同服务"⟩
theorem rule_150bbff7aa16_3 (e : Evidence) :
    review check_150bbff7aa16_3 e = .met ↔ fulfilled check_150bbff7aa16_3 e :=
  met_iff check_150bbff7aa16_3 e
example : tests check_150bbff7aa16_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第七条（节选）　国家机关、群团组织、企业事业单位和社会组织应当支持基础教育发展。
支持职责核对
-/
def check_66676db82969_7 : Rule := ⟨"国家机关、群团组织、企业事业单位和社会组织", .assistance, "支持", "基础教育发展"⟩
theorem rule_66676db82969_7 (e : Evidence) :
    review check_66676db82969_7 e = .met ↔ fulfilled check_66676db82969_7 e :=
  met_iff check_66676db82969_7 e
example : tests check_66676db82969_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第二十二条（节选）　市、县（市）、区教育主管部门和中小学（幼儿园）应当加强班主任队伍建设，
加强工作力度核对
-/
def check_66676db82969_22 : Rule := ⟨"市、县（市）、区教育主管部门和中小学（幼儿园）", .strengthen, "加强", "班主任队伍建设"⟩
theorem rule_66676db82969_22 (e : Evidence) :
    review check_66676db82969_22 e = .met ↔ fulfilled check_66676db82969_22 e :=
  met_iff check_66676db82969_22 e
example : tests check_66676db82969_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第九条（节选）　郁闭度在0.2以下的山林，当地人民政府应当组织植树造林、封山育林。
组织职责核对
-/
def check_3c4888a1fbf9_9 : Rule := ⟨"郁闭度在0.2以下的山林，当地人民政府", .coordination, "组织", "植树造林、封山育林"⟩
theorem rule_3c4888a1fbf9_9 (e : Evidence) :
    review check_3c4888a1fbf9_9 e = .met ↔ fulfilled check_3c4888a1fbf9_9 e :=
  met_iff check_3c4888a1fbf9_9 e
example : tests check_3c4888a1fbf9_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第十三条（节选）　镇人民政府以及街道办事处、开发区管理机构等地方人民政府派出机关应当指导居住区、商业区的业主在订立物业服务、房屋租赁、装饰装修等合同时，
指导职责核对
-/
def check_8f2932b79cb1_13 : Rule := ⟨"镇人民政府以及街道办事处、开发区管理机构等地方人民政府派出机关", .assistance, "指导", "居住区、商业区的业主在订立物业服务、房屋租赁、装饰装修等合同时"⟩
theorem rule_8f2932b79cb1_13 (e : Evidence) :
    review check_8f2932b79cb1_13 e = .met ↔ fulfilled check_8f2932b79cb1_13 e :=
  met_iff check_8f2932b79cb1_13 e
example : tests check_8f2932b79cb1_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第七条（节选）　经营快递业务的企业应当加强服务质量管理、健全规章制度、完善安全保障措施，
加强工作力度核对
-/
def check_6d93102ff9e3_7 : Rule := ⟨"经营快递业务的企业", .strengthen, "加强", "服务质量管理、健全规章制度、完善安全保障措施"⟩
theorem rule_6d93102ff9e3_7 (e : Evidence) :
    review check_6d93102ff9e3_7 e = .met ↔ fulfilled check_6d93102ff9e3_7 e :=
  met_iff check_6d93102ff9e3_7 e
example : tests check_6d93102ff9e3_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二十七条（节选）　经营快递业务的企业应当加强统计能力建设，
加强工作力度核对
-/
def check_6d93102ff9e3_27 : Rule := ⟨"经营快递业务的企业", .strengthen, "加强", "统计能力建设"⟩
theorem rule_6d93102ff9e3_27 (e : Evidence) :
    review check_6d93102ff9e3_27 e = .met ↔ fulfilled check_6d93102ff9e3_27 e :=
  met_iff check_6d93102ff9e3_27 e
example : tests check_6d93102ff9e3_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第十二条（节选）　房屋使用人应当配合房屋使用安全责任人履行房屋使用安全义务。
配合职责核对
-/
def check_63d14417e4a3_12 : Rule := ⟨"房屋使用人", .assistance, "配合", "房屋使用安全责任人履行房屋使用安全义务"⟩
theorem rule_63d14417e4a3_12 (e : Evidence) :
    review check_63d14417e4a3_12 e = .met ↔ fulfilled check_63d14417e4a3_12 e :=
  met_iff check_63d14417e4a3_12 e
example : tests check_63d14417e4a3_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十四条（节选）　市、县（市、区）人民政府及其有关部门在教育、医疗、养老、交通、金融、商贸、文旅等领域拓展智慧服务场景时，应当强化对老年人、残疾人等特殊群体的服务保障，
加强工作力度核对
-/
def check_bbd1aecc70a7_34 : Rule := ⟨"市、县（市、区）人民政府及其有关部门在教育、医疗、养老、交通、金融、商贸、文旅等领域拓展智慧服务场景时，", .strengthen, "强化", "对老年人、残疾人等特殊群体的服务保障"⟩
theorem rule_bbd1aecc70a7_34 (e : Evidence) :
    review check_bbd1aecc70a7_34 e = .met ↔ fulfilled check_bbd1aecc70a7_34 e :=
  met_iff check_bbd1aecc70a7_34 e
example : tests check_bbd1aecc70a7_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当统筹优化人工智能全要素供给，
统筹职责核对
-/
def check_bbd1aecc70a7_39 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "优化人工智能全要素供给"⟩
theorem rule_bbd1aecc70a7_39 (e : Evidence) :
    review check_bbd1aecc70a7_39 e = .met ↔ fulfilled check_bbd1aecc70a7_39 e :=
  met_iff check_bbd1aecc70a7_39 e
example : tests check_bbd1aecc70a7_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第三十八条（节选）　报刊、广播、电视、网络等公共媒体应当加强对文明行为的宣传引导，
加强工作力度核对
-/
def check_ff3fe3fcde9a_38 : Rule := ⟨"报刊、广播、电视、网络等公共媒体", .strengthen, "加强", "对文明行为的宣传引导"⟩
theorem rule_ff3fe3fcde9a_38 (e : Evidence) :
    review check_ff3fe3fcde9a_38 e = .met ↔ fulfilled check_ff3fe3fcde9a_38 e :=
  met_iff check_ff3fe3fcde9a_38 e
example : tests check_ff3fe3fcde9a_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第二十四条（节选）　市、县（市）、区人民政府应当支持旅游院校和旅游专业建设，
支持职责核对
-/
def check_fd78f67ece92_24 : Rule := ⟨"市、县（市）、区人民政府", .assistance, "支持", "旅游院校和旅游专业建设"⟩
theorem rule_fd78f67ece92_24 (e : Evidence) :
    review check_fd78f67ece92_24 e = .met ↔ fulfilled check_fd78f67ece92_24 e :=
  met_iff check_fd78f67ece92_24 e
example : tests check_fd78f67ece92_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十三条（节选）　市、县（市）、区人民政府和相关部门应当统筹规划无障碍环境建设，
统筹职责核对
-/
def check_77dfcd2e29d2_23 : Rule := ⟨"市、县（市）、区人民政府和相关部门", .coordination, "统筹", "规划无障碍环境建设"⟩
theorem rule_77dfcd2e29d2_23 (e : Evidence) :
    review check_77dfcd2e29d2_23 e = .met ↔ fulfilled check_77dfcd2e29d2_23 e :=
  met_iff check_77dfcd2e29d2_23 e
example : tests check_77dfcd2e29d2_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第四十九条（节选）　被检查者应当配合检查，
配合职责核对
-/
def check_ce61188afabf_49 : Rule := ⟨"被检查者", .assistance, "配合", "检查"⟩
theorem rule_ce61188afabf_49 (e : Evidence) :
    review check_ce61188afabf_49 e = .met ↔ fulfilled check_ce61188afabf_49 e :=
  met_iff check_ce61188afabf_49 e
example : tests check_ce61188afabf_49 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十三条（节选）　市和省际接边的县（市）、区人民政府及其司法行政部门，应当推动建立省际接边地区矛盾纠纷联防联调机制。
推动职责核对
-/
def check_a94ebaa7eec6_33 : Rule := ⟨"市和省际接边的县（市）、区人民政府及其司法行政部门，", .promotion, "推动", "建立省际接边地区矛盾纠纷联防联调机制"⟩
theorem rule_a94ebaa7eec6_33 (e : Evidence) :
    review check_a94ebaa7eec6_33 e = .met ↔ fulfilled check_a94ebaa7eec6_33 e :=
  met_iff check_a94ebaa7eec6_33 e
example : tests check_a94ebaa7eec6_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第四十一条（节选）　市、县（市）、区人民政府及其部门、人民法院、人民检察院以及其他承担矛盾纠纷预防化解职能的单位应当加强信息化建设，
加强工作力度核对
-/
def check_a94ebaa7eec6_41 : Rule := ⟨"市、县（市）、区人民政府及其部门、人民法院、人民检察院以及其他承担矛盾纠纷预防化解职能的单位", .strengthen, "加强", "信息化建设"⟩
theorem rule_a94ebaa7eec6_41 (e : Evidence) :
    review check_a94ebaa7eec6_41 e = .met ↔ fulfilled check_a94ebaa7eec6_41 e :=
  met_iff check_a94ebaa7eec6_41 e
example : tests check_a94ebaa7eec6_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第七条（节选）　市、县（市）、铜山区、贾汪区人民政府应当加大财政投入，
加强工作力度核对
-/
def check_0ff0dd7d5023_7 : Rule := ⟨"市、县（市）、铜山区、贾汪区人民政府", .strengthen, "加大", "财政投入"⟩
theorem rule_0ff0dd7d5023_7 (e : Evidence) :
    review check_0ff0dd7d5023_7 e = .met ↔ fulfilled check_0ff0dd7d5023_7 e :=
  met_iff check_0ff0dd7d5023_7 e
example : tests check_0ff0dd7d5023_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第十条（节选）　编制轨道交通规划，应当征求专家、社会公众，
征求职责核对
-/
def check_9394495c249c_10 : Rule := ⟨"编制轨道交通规划，", .procedure, "征求", "专家、社会公众"⟩
theorem rule_9394495c249c_10 (e : Evidence) :
    review check_9394495c249c_10 e = .met ↔ fulfilled check_9394495c249c_10 e :=
  met_iff check_9394495c249c_10 e
example : tests check_9394495c249c_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第六条（节选）　共产主义青年团应当会同统计、教育、人力资源社会保障等部门定期开展青年发展情况数据分析。
会同职责核对
-/
def check_2dc5c7b23265_6 : Rule := ⟨"共产主义青年团", .coordination, "会同", "统计、教育、人力资源社会保障等部门定期开展青年发展情况数据分析"⟩
theorem rule_2dc5c7b23265_6 (e : Evidence) :
    review check_2dc5c7b23265_6 e = .met ↔ fulfilled check_2dc5c7b23265_6 e :=
  met_iff check_2dc5c7b23265_6 e
example : tests check_2dc5c7b23265_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当引导青年学习贯彻习近平新时代中国特色社会主义思想，
引导职责核对
-/
def check_2dc5c7b23265_10 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "引导", "青年学习贯彻习近平新时代中国特色社会主义思想"⟩
theorem rule_2dc5c7b23265_10 (e : Evidence) :
    review check_2dc5c7b23265_10 e = .met ↔ fulfilled check_2dc5c7b23265_10 e :=
  met_iff check_2dc5c7b23265_10 e
example : tests check_2dc5c7b23265_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十八条（节选）　市、县（市、区）人民政府及其有关部门应当引导青年有序参与社会公共事务，
引导职责核对
-/
def check_2dc5c7b23265_38 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "引导", "青年有序参与社会公共事务"⟩
theorem rule_2dc5c7b23265_38 (e : Evidence) :
    review check_2dc5c7b23265_38 e = .met ↔ fulfilled check_2dc5c7b23265_38 e :=
  met_iff check_2dc5c7b23265_38 e
example : tests check_2dc5c7b23265_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十九条（节选）　共产主义青年团应当加强青年志愿者队伍建设，
加强工作力度核对
-/
def check_2dc5c7b23265_39 : Rule := ⟨"共产主义青年团", .strengthen, "加强", "青年志愿者队伍建设"⟩
theorem rule_2dc5c7b23265_39 (e : Evidence) :
    review check_2dc5c7b23265_39 e = .met ↔ fulfilled check_2dc5c7b23265_39 e :=
  met_iff check_2dc5c7b23265_39 e
example : tests check_2dc5c7b23265_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第二十二条（节选）　市人民政府、相关县级人民政府应当统筹骆马湖一体化保护和修复，
统筹职责核对
-/
def check_1933e621584d_22 : Rule := ⟨"市人民政府、相关县级人民政府", .coordination, "统筹", "骆马湖一体化保护和修复"⟩
theorem rule_1933e621584d_22 (e : Evidence) :
    review check_1933e621584d_22 e = .met ↔ fulfilled check_1933e621584d_22 e :=
  met_iff check_1933e621584d_22 e
example : tests check_1933e621584d_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
