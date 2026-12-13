import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
原文节选
第七条（节选）　省人民代表大会常务委员会办公厅应当在会议举行三日前通知公民本人。
适用语境与履行义务
-/
def check_709ceb54c78c_7 : Rule :=
  ⟨"省人民代表大会常务委员会办公厅", "省人民代表大会常务委员会办公厅", "", "在会议举行三日前通知公民本人", .duty⟩
theorem rule_709ceb54c78c_7 (e : Evidence) :
    review check_709ceb54c78c_7 e = outcome check_709ceb54c78c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_709ceb54c78c_7.context = .yes ∧ e.party check_709ceb54c78c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709ceb54c78c_7.action = .yes ∧ qualification check_709ceb54c78c_7 e = .yes :=
  review_iff check_709ceb54c78c_7 e
example : tests check_709ceb54c78c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
原文节选
第九条（节选）　省人民代表大会常务委员会办公厅应当为旁听公民提供会议有关材料和其他方便条件，并安排工作人员联系旁听公民。
适用语境与履行义务
-/
def check_709ceb54c78c_9 : Rule :=
  ⟨"省人民代表大会常务委员会办公厅", "省人民代表大会常务委员会办公厅", "", "为旁听公民提供会议有关材料和其他方便条件，并安排工作人员联系旁听公民", .duty⟩
theorem rule_709ceb54c78c_9 (e : Evidence) :
    review check_709ceb54c78c_9 e = outcome check_709ceb54c78c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_709ceb54c78c_9.context = .yes ∧ e.party check_709ceb54c78c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709ceb54c78c_9.action = .yes ∧ qualification check_709ceb54c78c_9 e = .yes :=
  review_iff check_709ceb54c78c_9 e
example : tests check_709ceb54c78c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
原文节选
第十一条（节选）　旁听公民可以在会议审议议题的范围内，书面向省人民代表大会常务委员会提出意见和建议。
适用语境与选择办理
-/
def check_709ceb54c78c_11 : Rule :=
  ⟨"旁听公民", "旁听公民", "", "在会议审议议题的范围内，书面向省人民代表大会常务委员会提出意见和建议", .choice⟩
theorem rule_709ceb54c78c_11 (e : Evidence) :
    review check_709ceb54c78c_11 e = outcome check_709ceb54c78c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_709ceb54c78c_11.context = .yes ∧ e.party check_709ceb54c78c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709ceb54c78c_11.action = .yes ∧ qualification check_709ceb54c78c_11 e = .yes :=
  review_iff check_709ceb54c78c_11 e
example : tests check_709ceb54c78c_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第十五条（节选）　探亲假期原则上不得提前或分期使用。
适用语境与禁止行为
-/
def check_fab5dfd5c1aa_15 : Rule :=
  ⟨"探亲假期原则上", "探亲假期原则上", "", "提前或分期使用", .ban⟩
theorem rule_fab5dfd5c1aa_15 (e : Evidence) :
    review check_fab5dfd5c1aa_15 e = outcome check_fab5dfd5c1aa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fab5dfd5c1aa_15.context = .yes ∧ e.party check_fab5dfd5c1aa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fab5dfd5c1aa_15.action = .yes ∧ qualification check_fab5dfd5c1aa_15 e = .yes :=
  review_iff check_fab5dfd5c1aa_15 e
example : tests check_fab5dfd5c1aa_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第十八条（节选）　经营管理部门对办理的审计事项必须建立统一的审计档案，并按照规定及时上报报表。
适用语境与履行义务
-/
def check_7333a7e5c99c_18 : Rule :=
  ⟨"经营管理部门对办理的审计事项", "经营管理部门对办理的审计事项", "", "建立统一的审计档案，并按照规定及时上报报表", .duty⟩
theorem rule_7333a7e5c99c_18 (e : Evidence) :
    review check_7333a7e5c99c_18 e = outcome check_7333a7e5c99c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7333a7e5c99c_18.context = .yes ∧ e.party check_7333a7e5c99c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7333a7e5c99c_18.action = .yes ∧ qualification check_7333a7e5c99c_18 e = .yes :=
  review_iff check_7333a7e5c99c_18 e
example : tests check_7333a7e5c99c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十一条（节选）　国有林场合并、分立、变更和终止时，必须按原报批程序报经原审批机关审核、批准。
适用语境与履行义务
-/
def check_da28f18c756f_11 : Rule :=
  ⟨"国有林场合并、分立、变更和终止时", "国有林场合并、分立、变更和终止时", "", "按原报批程序报经原审批机关审核、批准", .duty⟩
theorem rule_da28f18c756f_11 (e : Evidence) :
    review check_da28f18c756f_11 e = outcome check_da28f18c756f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_da28f18c756f_11.context = .yes ∧ e.party check_da28f18c756f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da28f18c756f_11.action = .yes ∧ qualification check_da28f18c756f_11 e = .yes :=
  review_iff check_da28f18c756f_11 e
example : tests check_da28f18c756f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十九条（节选）　城乡规划报送审批前，规划组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会等方式征求专家和公众的意见。
适用语境与履行义务
-/
def check_7633544400d9_19 : Rule :=
  ⟨"城乡规划报送审批前", "规划组织编制机关", "", "依法将城乡规划草案予以公告，并采取论证会、听证会等方式征求专家和公众的意见", .duty⟩
theorem rule_7633544400d9_19 (e : Evidence) :
    review check_7633544400d9_19 e = outcome check_7633544400d9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7633544400d9_19.context = .yes ∧ e.party check_7633544400d9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7633544400d9_19.action = .yes ∧ qualification check_7633544400d9_19 e = .yes :=
  review_iff check_7633544400d9_19 e
example : tests check_7633544400d9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第二十四条（节选）　修改城乡规划，应当按照法定程序重新进行审批，并向社会公布。
适用语境与履行义务
-/
def check_7633544400d9_24 : Rule :=
  ⟨"修改城乡规划", "修改城乡规划", "", "按照法定程序重新进行审批，并向社会公布", .duty⟩
theorem rule_7633544400d9_24 (e : Evidence) :
    review check_7633544400d9_24 e = outcome check_7633544400d9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7633544400d9_24.context = .yes ∧ e.party check_7633544400d9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7633544400d9_24.action = .yes ∧ qualification check_7633544400d9_24 e = .yes :=
  review_iff check_7633544400d9_24 e
example : tests check_7633544400d9_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十五条（节选）　已经建成并投入使用的建筑物、构筑物不得擅自改变建设工程规划许可证规定的使用性质。
限定方式与禁止行为
-/
def check_7633544400d9_55 : Rule :=
  ⟨"已经建成并投入使用的建筑物、构筑物", "已经建成并投入使用的建筑物、构筑物", "擅自", "改变建设工程规划许可证规定的使用性质", .ban⟩
theorem rule_7633544400d9_55 (e : Evidence) :
    review check_7633544400d9_55 e = outcome check_7633544400d9_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_7633544400d9_55.context = .yes ∧ e.party check_7633544400d9_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7633544400d9_55.action = .yes ∧ qualification check_7633544400d9_55 e = .yes :=
  review_iff check_7633544400d9_55 e
example : tests check_7633544400d9_55 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十六条（节选）　乡村建设规划许可证应当载明建设项目位置、用地范围和面积、建设规模和主要功能等内容，并附经审定的主要设计图纸。
适用语境与履行义务
-/
def check_7633544400d9_56 : Rule :=
  ⟨"乡村建设规划许可证", "乡村建设规划许可证", "", "载明建设项目位置、用地范围和面积、建设规模和主要功能等内容，并附经审定的主要设计图纸", .duty⟩
theorem rule_7633544400d9_56 (e : Evidence) :
    review check_7633544400d9_56 e = outcome check_7633544400d9_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_7633544400d9_56.context = .yes ∧ e.party check_7633544400d9_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7633544400d9_56.action = .yes ∧ qualification check_7633544400d9_56 e = .yes :=
  review_iff check_7633544400d9_56 e
example : tests check_7633544400d9_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第七条（节选）　全省划定的基本农田所占耕地的比例应当符合法律、法规的规定。
适用语境与履行义务
-/
def check_8b9c7bb76098_7 : Rule :=
  ⟨"全省划定的基本农田所占耕地的比例", "全省划定的基本农田所占耕地的比例", "", "符合法律、法规的规定", .duty⟩
theorem rule_8b9c7bb76098_7 (e : Evidence) :
    review check_8b9c7bb76098_7 e = outcome check_8b9c7bb76098_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b9c7bb76098_7.context = .yes ∧ e.party check_8b9c7bb76098_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b9c7bb76098_7.action = .yes ∧ qualification check_8b9c7bb76098_7 e = .yes :=
  review_iff check_8b9c7bb76098_7 e
example : tests check_8b9c7bb76098_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第八条（节选）　各级人民政府编制土地利用总体规划，应当明确基本农田保护的布局安排、数量指标和质量要求。
适用语境与履行义务
-/
def check_8b9c7bb76098_8 : Rule :=
  ⟨"各级人民政府编制土地利用总体规划", "各级人民政府编制土地利用总体规划", "", "明确基本农田保护的布局安排、数量指标和质量要求", .duty⟩
theorem rule_8b9c7bb76098_8 (e : Evidence) :
    review check_8b9c7bb76098_8 e = outcome check_8b9c7bb76098_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b9c7bb76098_8.context = .yes ∧ e.party check_8b9c7bb76098_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b9c7bb76098_8.action = .yes ∧ qualification check_8b9c7bb76098_8 e = .yes :=
  review_iff check_8b9c7bb76098_8 e
example : tests check_8b9c7bb76098_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第二十四条（节选）　经国务院批准占用基本农田兴建建设项目的，在建设项目环境影响报告中，应当有基本农田环境保护方案。
适用语境与履行义务
-/
def check_8b9c7bb76098_24 : Rule :=
  ⟨"经国务院批准占用基本农田兴建建设项目的，在建设项目环境影响报告中", "经国务院批准占用基本农田兴建建设项目的，在建设项目环境影响报告中", "", "有基本农田环境保护方案", .duty⟩
theorem rule_8b9c7bb76098_24 (e : Evidence) :
    review check_8b9c7bb76098_24 e = outcome check_8b9c7bb76098_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b9c7bb76098_24.context = .yes ∧ e.party check_8b9c7bb76098_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b9c7bb76098_24.action = .yes ∧ qualification check_8b9c7bb76098_24 e = .yes :=
  review_iff check_8b9c7bb76098_24 e
example : tests check_8b9c7bb76098_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会和消费者协会、法学会等团体应当按照各自职责，参与纠纷多元化解机制建设，共同做好纠纷化解工作。
适用语境与履行义务
-/
def check_9c7edd3960be_16 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会和消费者协会、法学会等团体", "工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会和消费者协会、法学会等团体", "", "按照各自职责，参与纠纷多元化解机制建设，共同做好纠纷化解工作", .duty⟩
theorem rule_9c7edd3960be_16 (e : Evidence) :
    review check_9c7edd3960be_16 e = outcome check_9c7edd3960be_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_16.context = .yes ∧ e.party check_9c7edd3960be_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_16.action = .yes ∧ qualification check_9c7edd3960be_16 e = .yes :=
  review_iff check_9c7edd3960be_16 e
example : tests check_9c7edd3960be_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十条（节选）　有关国家机关和社会组织接受纠纷化解申请，有关法律工作者接受法律咨询、委托代理，应当告知当事人纠纷多元化解途径，引导其作出合理选择。
适用语境与履行义务
-/
def check_9c7edd3960be_20 : Rule :=
  ⟨"有关国家机关和社会组织接受纠纷化解申请，有关法律工作者接受法律咨询、委托代理", "有关国家机关和社会组织接受纠纷化解申请，有关法律工作者接受法律咨询、委托代理", "", "告知当事人纠纷多元化解途径，引导其作出合理选择", .duty⟩
theorem rule_9c7edd3960be_20 (e : Evidence) :
    review check_9c7edd3960be_20 e = outcome check_9c7edd3960be_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_20.context = .yes ∧ e.party check_9c7edd3960be_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_20.action = .yes ∧ qualification check_9c7edd3960be_20 e = .yes :=
  review_iff check_9c7edd3960be_20 e
example : tests check_9c7edd3960be_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十五条（节选）　对与履行行政管理职责有关的民事商事纠纷或者行政争议，行政机关或者法律、法规、规章授权的组织，可以根据当事人的申请，依法进行行政调解。
适用语境与选择办理
-/
def check_9c7edd3960be_25 : Rule :=
  ⟨"对与履行行政管理职责有关的民事商事纠纷或者行政争议，行政机关或者法律、法规、规章授权的组织", "对与履行行政管理职责有关的民事商事纠纷或者行政争议，行政机关或者法律、法规、规章授权的组织", "", "根据当事人的申请，依法进行行政调解", .choice⟩
theorem rule_9c7edd3960be_25 (e : Evidence) :
    review check_9c7edd3960be_25 e = outcome check_9c7edd3960be_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_25.context = .yes ∧ e.party check_9c7edd3960be_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_25.action = .yes ∧ qualification check_9c7edd3960be_25 e = .yes :=
  review_iff check_9c7edd3960be_25 e
example : tests check_9c7edd3960be_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十六条（节选）　对法律、法规规定的与履行行政管理职责有关的民事商事纠纷或者行政争议，行政机关或者法律、法规、规章授权的组织，应当依据法定职权进行行政裁决。
适用语境与履行义务
-/
def check_9c7edd3960be_26 : Rule :=
  ⟨"对法律、法规规定的与履行行政管理职责有关的民事商事纠纷或者行政争议，行政机关或者法律、法规、规章授权的组织", "对法律、法规规定的与履行行政管理职责有关的民事商事纠纷或者行政争议，行政机关或者法律、法规、规章授权的组织", "", "依据法定职权进行行政裁决", .duty⟩
theorem rule_9c7edd3960be_26 (e : Evidence) :
    review check_9c7edd3960be_26 e = outcome check_9c7edd3960be_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_26.context = .yes ∧ e.party check_9c7edd3960be_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_26.action = .yes ∧ qualification check_9c7edd3960be_26 e = .yes :=
  review_iff check_9c7edd3960be_26 e
example : tests check_9c7edd3960be_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第四十条（节选）　接受申请的人民法院应当依法执行。
限定方式与履行义务
-/
def check_9c7edd3960be_40 : Rule :=
  ⟨"接受申请的人民法院", "接受申请的人民法院", "依法", "执行", .duty⟩
theorem rule_9c7edd3960be_40 (e : Evidence) :
    review check_9c7edd3960be_40 e = outcome check_9c7edd3960be_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_40.context = .yes ∧ e.party check_9c7edd3960be_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_40.action = .yes ∧ qualification check_9c7edd3960be_40 e = .yes :=
  review_iff check_9c7edd3960be_40 e
example : tests check_9c7edd3960be_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第六十条（节选）　各级人民政府和有关部门、人民法院、人民检察院应当制定和执行纠纷化解工作责任制度与奖惩机制。
适用语境与履行义务
-/
def check_9c7edd3960be_60 : Rule :=
  ⟨"各级人民政府和有关部门、人民法院、人民检察院", "各级人民政府和有关部门、人民法院、人民检察院", "", "制定和执行纠纷化解工作责任制度与奖惩机制", .duty⟩
theorem rule_9c7edd3960be_60 (e : Evidence) :
    review check_9c7edd3960be_60 e = outcome check_9c7edd3960be_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c7edd3960be_60.context = .yes ∧ e.party check_9c7edd3960be_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c7edd3960be_60.action = .yes ∧ qualification check_9c7edd3960be_60 e = .yes :=
  review_iff check_9c7edd3960be_60 e
example : tests check_9c7edd3960be_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十条（节选）　招标人委托招标代理机构办理招标事宜的，应当与招标代理机构签订书面委托合同。
适用语境与履行义务
-/
def check_6abcebca8cd5_10 : Rule :=
  ⟨"招标人委托招标代理机构办理招标事宜的", "招标人委托招标代理机构办理招标事宜的", "", "与招标代理机构签订书面委托合同", .duty⟩
theorem rule_6abcebca8cd5_10 (e : Evidence) :
    review check_6abcebca8cd5_10 e = outcome check_6abcebca8cd5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_10.context = .yes ∧ e.party check_6abcebca8cd5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_10.action = .yes ∧ qualification check_6abcebca8cd5_10 e = .yes :=
  review_iff check_6abcebca8cd5_10 e
example : tests check_6abcebca8cd5_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十四条（节选）　招标人应当根据招标项目的特点和需要编制招标文件。
适用语境与履行义务
-/
def check_6abcebca8cd5_14 : Rule :=
  ⟨"招标人", "招标人", "", "根据招标项目的特点和需要编制招标文件", .duty⟩
theorem rule_6abcebca8cd5_14 (e : Evidence) :
    review check_6abcebca8cd5_14 e = outcome check_6abcebca8cd5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_14.context = .yes ∧ e.party check_6abcebca8cd5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_14.action = .yes ∧ qualification check_6abcebca8cd5_14 e = .yes :=
  review_iff check_6abcebca8cd5_14 e
example : tests check_6abcebca8cd5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十一条（节选）　在招标文件要求提交投标文件的截止时间前，投标人可以撤回已提交的投标文件，并书面通知招标人。
适用语境与选择办理
-/
def check_6abcebca8cd5_21 : Rule :=
  ⟨"在招标文件要求提交投标文件的截止时间前", "投标人", "", "撤回已提交的投标文件，并书面通知招标人", .choice⟩
theorem rule_6abcebca8cd5_21 (e : Evidence) :
    review check_6abcebca8cd5_21 e = outcome check_6abcebca8cd5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_21.context = .yes ∧ e.party check_6abcebca8cd5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_21.action = .yes ∧ qualification check_6abcebca8cd5_21 e = .yes :=
  review_iff check_6abcebca8cd5_21 e
example : tests check_6abcebca8cd5_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十三条（节选）　投标文件应当密封。
适用语境与履行义务
-/
def check_6abcebca8cd5_23 : Rule :=
  ⟨"投标文件", "投标文件", "", "密封", .duty⟩
theorem rule_6abcebca8cd5_23 (e : Evidence) :
    review check_6abcebca8cd5_23 e = outcome check_6abcebca8cd5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_23.context = .yes ∧ e.party check_6abcebca8cd5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_23.action = .yes ∧ qualification check_6abcebca8cd5_23 e = .yes :=
  review_iff check_6abcebca8cd5_23 e
example : tests check_6abcebca8cd5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十七条（节选）　开标过程应当记录。
适用语境与履行义务
-/
def check_6abcebca8cd5_27 : Rule :=
  ⟨"开标过程", "开标过程", "", "记录", .duty⟩
theorem rule_6abcebca8cd5_27 (e : Evidence) :
    review check_6abcebca8cd5_27 e = outcome check_6abcebca8cd5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_27.context = .yes ∧ e.party check_6abcebca8cd5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_27.action = .yes ∧ qualification check_6abcebca8cd5_27 e = .yes :=
  review_iff check_6abcebca8cd5_27 e
example : tests check_6abcebca8cd5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十七条（节选）　评标委员会完成评标后，应当提出书面评标报告。
适用语境与履行义务
-/
def check_6abcebca8cd5_37 : Rule :=
  ⟨"评标委员会完成评标后", "评标委员会完成评标后", "", "提出书面评标报告", .duty⟩
theorem rule_6abcebca8cd5_37 (e : Evidence) :
    review check_6abcebca8cd5_37 e = outcome check_6abcebca8cd5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_37.context = .yes ∧ e.party check_6abcebca8cd5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_37.action = .yes ∧ qualification check_6abcebca8cd5_37 e = .yes :=
  review_iff check_6abcebca8cd5_37 e
example : tests check_6abcebca8cd5_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十八条（节选）　评标委员会推荐的中标候选人应当限定在一至三名。
适用语境与履行义务
-/
def check_6abcebca8cd5_38 : Rule :=
  ⟨"评标委员会推荐的中标候选人", "评标委员会推荐的中标候选人", "", "限定在一至三名", .duty⟩
theorem rule_6abcebca8cd5_38 (e : Evidence) :
    review check_6abcebca8cd5_38 e = outcome check_6abcebca8cd5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6abcebca8cd5_38.context = .yes ∧ e.party check_6abcebca8cd5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6abcebca8cd5_38.action = .yes ∧ qualification check_6abcebca8cd5_38 e = .yes :=
  review_iff check_6abcebca8cd5_38 e
example : tests check_6abcebca8cd5_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第十八条（节选）　公路、铁路、输油输气管线、输电线路、城市地下综合管廊等线状建设工程的建设单位，应当依法进行专项地震地质灾害评估，并根据评估结果确定选址方案。
适用语境与履行义务
-/
def check_6d8e39b17234_18 : Rule :=
  ⟨"公路、铁路、输油输气管线、输电线路、城市地下综合管廊等线状建设工程的建设单位", "公路、铁路、输油输气管线、输电线路、城市地下综合管廊等线状建设工程的建设单位", "", "依法进行专项地震地质灾害评估，并根据评估结果确定选址方案", .duty⟩
theorem rule_6d8e39b17234_18 (e : Evidence) :
    review check_6d8e39b17234_18 e = outcome check_6d8e39b17234_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8e39b17234_18.context = .yes ∧ e.party check_6d8e39b17234_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8e39b17234_18.action = .yes ∧ qualification check_6d8e39b17234_18 e = .yes :=
  review_iff check_6d8e39b17234_18 e
example : tests check_6d8e39b17234_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二十九条（节选）　集中连片的渔业养殖区应当建设配套的污水处理设施。
适用语境与履行义务
-/
def check_9a5819594652_29 : Rule :=
  ⟨"集中连片的渔业养殖区", "集中连片的渔业养殖区", "", "建设配套的污水处理设施", .duty⟩
theorem rule_9a5819594652_29 (e : Evidence) :
    review check_9a5819594652_29 e = outcome check_9a5819594652_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a5819594652_29.context = .yes ∧ e.party check_9a5819594652_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a5819594652_29.action = .yes ∧ qualification check_9a5819594652_29 e = .yes :=
  review_iff check_9a5819594652_29 e
example : tests check_9a5819594652_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第三十四条（节选）　经营者向未成年人、老年人提供商品或者服务，应当符合未成年人、老年人的年龄、认知等特点。
适用语境与履行义务
-/
def check_4ff885f9e29d_34 : Rule :=
  ⟨"经营者向未成年人、老年人提供商品或者服务", "经营者向未成年人、老年人提供商品或者服务", "", "符合未成年人、老年人的年龄、认知等特点", .duty⟩
theorem rule_4ff885f9e29d_34 (e : Evidence) :
    review check_4ff885f9e29d_34 e = outcome check_4ff885f9e29d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff885f9e29d_34.context = .yes ∧ e.party check_4ff885f9e29d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff885f9e29d_34.action = .yes ∧ qualification check_4ff885f9e29d_34 e = .yes :=
  review_iff check_4ff885f9e29d_34 e
example : tests check_4ff885f9e29d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第三条（节选）　港口建设与发展应当遵循统一规划、合理布局、科学运作、公平竞争的原则。
适用语境与履行义务
-/
def check_4d5da570eeed_3 : Rule :=
  ⟨"港口建设与发展", "港口建设与发展", "", "遵循统一规划、合理布局、科学运作、公平竞争的原则", .duty⟩
theorem rule_4d5da570eeed_3 (e : Evidence) :
    review check_4d5da570eeed_3 e = outcome check_4d5da570eeed_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_3.context = .yes ∧ e.party check_4d5da570eeed_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_3.action = .yes ∧ qualification check_4d5da570eeed_3 e = .yes :=
  review_iff check_4d5da570eeed_3 e
example : tests check_4d5da570eeed_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第六条（节选）　港口总体规划应当符合全省港口布局规划。
适用语境与履行义务
-/
def check_4d5da570eeed_6 : Rule :=
  ⟨"港口总体规划", "港口总体规划", "", "符合全省港口布局规划", .duty⟩
theorem rule_4d5da570eeed_6 (e : Evidence) :
    review check_4d5da570eeed_6 e = outcome check_4d5da570eeed_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_6.context = .yes ∧ e.party check_4d5da570eeed_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_6.action = .yes ∧ qualification check_4d5da570eeed_6 e = .yes :=
  review_iff check_4d5da570eeed_6 e
example : tests check_4d5da570eeed_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第十一条（节选）　经批准的全省港口布局规划和港口总体规划不得擅自更改。
限定方式与禁止行为
-/
def check_4d5da570eeed_11 : Rule :=
  ⟨"经批准的全省港口布局规划和港口总体规划", "经批准的全省港口布局规划和港口总体规划", "擅自", "更改", .ban⟩
theorem rule_4d5da570eeed_11 (e : Evidence) :
    review check_4d5da570eeed_11 e = outcome check_4d5da570eeed_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_11.context = .yes ∧ e.party check_4d5da570eeed_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_11.action = .yes ∧ qualification check_4d5da570eeed_11 e = .yes :=
  review_iff check_4d5da570eeed_11 e
example : tests check_4d5da570eeed_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十八条（节选）　从事港口经营活动，应当向设区的市人民政府交通港口管理部门提出书面申请。
适用语境与履行义务
-/
def check_4d5da570eeed_28 : Rule :=
  ⟨"从事港口经营活动", "从事港口经营活动", "", "向设区的市人民政府交通港口管理部门提出书面申请", .duty⟩
theorem rule_4d5da570eeed_28 (e : Evidence) :
    review check_4d5da570eeed_28 e = outcome check_4d5da570eeed_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_28.context = .yes ∧ e.party check_4d5da570eeed_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_28.action = .yes ∧ qualification check_4d5da570eeed_28 e = .yes :=
  review_iff check_4d5da570eeed_28 e
example : tests check_4d5da570eeed_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第四十条（节选）　安全生产监督管理、气象、海洋、海事等部门应当建立安全信息联动共享机制，及时为港口经营人提供安全信息服务。
适用语境与履行义务
-/
def check_4d5da570eeed_40 : Rule :=
  ⟨"安全生产监督管理、气象、海洋、海事等部门", "安全生产监督管理、气象、海洋、海事等部门", "", "建立安全信息联动共享机制，及时为港口经营人提供安全信息服务", .duty⟩
theorem rule_4d5da570eeed_40 (e : Evidence) :
    review check_4d5da570eeed_40 e = outcome check_4d5da570eeed_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_40.context = .yes ∧ e.party check_4d5da570eeed_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_40.action = .yes ∧ qualification check_4d5da570eeed_40 e = .yes :=
  review_iff check_4d5da570eeed_40 e
example : tests check_4d5da570eeed_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第四十八条（节选）　为航行国际航线的船舶和移动式海上钻井平台提供服务的港口经营人，应当制订和实施港口设施保安计划，定期进行港口设施保安训练，参加港口设施保安演习。
适用语境与履行义务
-/
def check_4d5da570eeed_48 : Rule :=
  ⟨"为航行国际航线的船舶和移动式海上钻井平台提供服务的港口经营人", "为航行国际航线的船舶和移动式海上钻井平台提供服务的港口经营人", "", "制订和实施港口设施保安计划，定期进行港口设施保安训练，参加港口设施保安演习", .duty⟩
theorem rule_4d5da570eeed_48 (e : Evidence) :
    review check_4d5da570eeed_48 e = outcome check_4d5da570eeed_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_48.context = .yes ∧ e.party check_4d5da570eeed_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_48.action = .yes ∧ qualification check_4d5da570eeed_48 e = .yes :=
  review_iff check_4d5da570eeed_48 e
example : tests check_4d5da570eeed_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第五十三条（节选）　交通港口管理部门实施监督检查时，有权向被检查单位和有关人员了解情况，查阅、复制、调取有关资料。
适用语境与行使权利
-/
def check_4d5da570eeed_53 : Rule :=
  ⟨"交通港口管理部门实施监督检查时", "交通港口管理部门实施监督检查时", "", "向被检查单位和有关人员了解情况，查阅、复制、调取有关资料", .right⟩
theorem rule_4d5da570eeed_53 (e : Evidence) :
    review check_4d5da570eeed_53 e = outcome check_4d5da570eeed_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d5da570eeed_53.context = .yes ∧ e.party check_4d5da570eeed_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d5da570eeed_53.action = .yes ∧ qualification check_4d5da570eeed_53 e = .yes :=
  review_iff check_4d5da570eeed_53 e
example : tests check_4d5da570eeed_53 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二条（节选）　在本省行政区域内从事邮政以及与邮政有关的活动，必须遵守本条例。
适用语境与履行义务
-/
def check_e6384622f691_2 : Rule :=
  ⟨"在本省行政区域内从事邮政以及与邮政有关的活动", "在本省行政区域内从事邮政以及与邮政有关的活动", "", "遵守本条例", .duty⟩
theorem rule_e6384622f691_2 (e : Evidence) :
    review check_e6384622f691_2 e = outcome check_e6384622f691_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6384622f691_2.context = .yes ∧ e.party check_e6384622f691_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6384622f691_2.action = .yes ∧ qualification check_e6384622f691_2 e = .yes :=
  review_iff check_e6384622f691_2 e
example : tests check_e6384622f691_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第十条（节选）　邮政企业在公共场所、社区和其他方便群众的地方设置邮政信筒（箱）、邮政报刊亭、阅报橱窗等服务设施，有关部门应当免收城市道路占用费。
适用语境与履行义务
-/
def check_e6384622f691_10 : Rule :=
  ⟨"邮政企业在公共场所、社区和其他方便群众的地方设置邮政信筒（箱）、邮政报刊亭、阅报橱窗等服务设施", "有关部门", "", "免收城市道路占用费", .duty⟩
theorem rule_e6384622f691_10 (e : Evidence) :
    review check_e6384622f691_10 e = outcome check_e6384622f691_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6384622f691_10.context = .yes ∧ e.party check_e6384622f691_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6384622f691_10.action = .yes ∧ qualification check_e6384622f691_10 e = .yes :=
  review_iff check_e6384622f691_10 e
example : tests check_e6384622f691_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十九条（节选）　生产通信用信封、明信片、邮件封装箱和信报箱等邮政用品用具的企业，应当按照规定向省邮政管理部门申请取得生产监制证书。
适用语境与履行义务
-/
def check_e6384622f691_29 : Rule :=
  ⟨"生产通信用信封、明信片、邮件封装箱和信报箱等邮政用品用具的企业", "生产通信用信封、明信片、邮件封装箱和信报箱等邮政用品用具的企业", "", "按照规定向省邮政管理部门申请取得生产监制证书", .duty⟩
theorem rule_e6384622f691_29 (e : Evidence) :
    review check_e6384622f691_29 e = outcome check_e6384622f691_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6384622f691_29.context = .yes ∧ e.party check_e6384622f691_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6384622f691_29.action = .yes ∧ qualification check_e6384622f691_29 e = .yes :=
  review_iff check_e6384622f691_29 e
example : tests check_e6384622f691_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十三条（节选）　对列入非物质文化遗产代表性项目名录的项目，县级以上人民政府文化主管部门应当公布非物质文化遗产代表性项目保护单位。
适用语境与履行义务
-/
def check_362e5db5185c_23 : Rule :=
  ⟨"对列入非物质文化遗产代表性项目名录的项目", "县级以上人民政府文化主管部门", "", "公布非物质文化遗产代表性项目保护单位", .duty⟩
theorem rule_362e5db5185c_23 (e : Evidence) :
    review check_362e5db5185c_23 e = outcome check_362e5db5185c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_362e5db5185c_23.context = .yes ∧ e.party check_362e5db5185c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_362e5db5185c_23.action = .yes ∧ qualification check_362e5db5185c_23 e = .yes :=
  review_iff check_362e5db5185c_23 e
example : tests check_362e5db5185c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第七条（节选）　任何单位和个人不得非法在高速公路上设卡、收费、罚款。
适用语境与禁止行为
-/
def check_f7c97ebb36e0_7 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "非法在高速公路上设卡、收费、罚款", .ban⟩
theorem rule_f7c97ebb36e0_7 (e : Evidence) :
    review check_f7c97ebb36e0_7 e = outcome check_f7c97ebb36e0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c97ebb36e0_7.context = .yes ∧ e.party check_f7c97ebb36e0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c97ebb36e0_7.action = .yes ∧ qualification check_f7c97ebb36e0_7 e = .yes :=
  review_iff check_f7c97ebb36e0_7 e
example : tests check_f7c97ebb36e0_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
