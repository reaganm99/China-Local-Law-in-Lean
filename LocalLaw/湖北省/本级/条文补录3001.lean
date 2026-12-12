import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十五条（节选）　片区管理机构、驻区工作机构和有关部门应当明确职责边界，
明确事项核对
-/
def check_42a3bf1a96dd_55 : Rule := ⟨"片区管理机构、驻区工作机构和有关部门", .specify, none, "明确", "职责边界", []⟩
theorem rule_42a3bf1a96dd_55 (e : Evidence) :
    review check_42a3bf1a96dd_55 e = .unmet ↔ deficient check_42a3bf1a96dd_55 e :=
  gap_iff check_42a3bf1a96dd_55 e
example : tests check_42a3bf1a96dd_55 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第二十三条（节选）　从事职业中介活动的，还应当公示人力资源服务许可证。
公示材料内容核对
-/
def check_e89c8cff8cf9_23 : Rule := ⟨"从事职业中介活动的，还", .publish, none, "公示", "人力资源服务许可证", []⟩
theorem rule_e89c8cff8cf9_23 (e : Evidence) :
    review check_e89c8cff8cf9_23 e = .unmet ↔ deficient check_e89c8cff8cf9_23 e :=
  gap_iff check_e89c8cff8cf9_23 e
example : tests check_e89c8cff8cf9_23 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十五条（节选）　承办单位对代表联名提出的建议、批评和意见，应当分别答复参加联名的每一位代表。
说明与告知内容核对
-/
def check_b3036c6a0651_25 : Rule := ⟨"承办单位对代表联名提出的建议、批评和意见，", .explain, some "分别", "答复", "参加联名的每一位代表", []⟩
theorem rule_b3036c6a0651_25 (e : Evidence) :
    review check_b3036c6a0651_25 e = .unmet ↔ deficient check_b3036c6a0651_25 e :=
  gap_iff check_b3036c6a0651_25 e
example : tests check_b3036c6a0651_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十六条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_38997af1f283_36 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_38997af1f283_36 (e : Evidence) :
    review check_38997af1f283_36 e = .unmet ↔ deficient check_38997af1f283_36 e :=
  gap_iff check_38997af1f283_36 e
example : tests check_38997af1f283_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十五条（节选）　向省人民代表大会提出议案，应当写明案由、案据和方案。
明示记载内容核对
-/
def check_84590a6880d3_25 : Rule := ⟨"向省人民代表大会提出议案，", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_84590a6880d3_25 (e : Evidence) :
    review check_84590a6880d3_25 e = .unmet ↔ deficient check_84590a6880d3_25 e :=
  gap_iff check_84590a6880d3_25 e
example : tests check_84590a6880d3_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十四条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_84590a6880d3_54 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_84590a6880d3_54 (e : Evidence) :
    review check_84590a6880d3_54 e = .unmet ↔ deficient check_84590a6880d3_54 e :=
  gap_iff check_84590a6880d3_54 e
example : tests check_84590a6880d3_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十八条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_84590a6880d3_58 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_84590a6880d3_58 (e : Evidence) :
    review check_84590a6880d3_58 e = .unmet ↔ deficient check_84590a6880d3_58 e :=
  gap_iff check_84590a6880d3_58 e
example : tests check_84590a6880d3_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第三十七条（节选）　土地承包经营权流转应当签订书面合同。
签署事项核对
-/
def check_5f82e110aae9_37 : Rule := ⟨"土地承包经营权流转", .sign, none, "签订", "书面合同", []⟩
theorem rule_5f82e110aae9_37 (e : Evidence) :
    review check_5f82e110aae9_37 e = .unmet ↔ deficient check_5f82e110aae9_37 e :=
  gap_iff check_5f82e110aae9_37 e
example : tests check_5f82e110aae9_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十三条（节选）　重大扶贫项目立项应当提供立项申请报告、项目可行性研究报告和其他相关材料。
文书及材料核对
-/
def check_26c40f5c1c83_33 : Rule := ⟨"重大扶贫项目立项", .submit, none, "提供", "立项申请报告、项目可行性研究报告和其他相关材料", []⟩
theorem rule_26c40f5c1c83_33 (e : Evidence) :
    review check_26c40f5c1c83_33 e = .unmet ↔ deficient check_26c40f5c1c83_33 e :=
  gap_iff check_26c40f5c1c83_33 e
example : tests check_26c40f5c1c83_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第三十一条（节选）　城市新区建设、旧城改造、工业区、商业区、机场、车站、码头、旅游景点等建设规划，应当包含设置环境卫生设施的内容。
明确事项核对
-/
def check_9cd7a1ce2d4c_31 : Rule := ⟨"城市新区建设、旧城改造、工业区、商业区、机场、车站、码头、旅游景点等建设规划，", .specify, none, "包含", "设置环境卫生设施的内容", []⟩
theorem rule_9cd7a1ce2d4c_31 (e : Evidence) :
    review check_9cd7a1ce2d4c_31 e = .unmet ↔ deficient check_9cd7a1ce2d4c_31 e :=
  gap_iff check_9cd7a1ce2d4c_31 e
example : tests check_9cd7a1ce2d4c_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十一条（节选）　罢免案应当写明罢免的理由。
明示记载内容核对
-/
def check_8ce4bcdbcd26_21 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的理由", []⟩
theorem rule_8ce4bcdbcd26_21 (e : Evidence) :
    review check_8ce4bcdbcd26_21 e = .unmet ↔ deficient check_8ce4bcdbcd26_21 e :=
  gap_iff check_8ce4bcdbcd26_21 e
example : tests check_8ce4bcdbcd26_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第九条（节选）　专项工作报告不能按照监督法以及本办法的有关规定如期送交的，报告机关应当说明原因，
说明与告知内容核对
-/
def check_7398f4c8ec8c_9 : Rule := ⟨"专项工作报告不能按照监督法以及本办法的有关规定如期送交的，报告机关", .explain, none, "说明", "原因", []⟩
theorem rule_7398f4c8ec8c_9 (e : Evidence) :
    review check_7398f4c8ec8c_9 e = .unmet ↔ deficient check_7398f4c8ec8c_9 e :=
  gap_iff check_7398f4c8ec8c_9 e
example : tests check_7398f4c8ec8c_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第十条（节选）　烟叶、复烤烟叶实行计划调拨，调拨烟叶、复烤烟叶应当签订合同。
签署事项核对
-/
def check_2ebef7767791_10 : Rule := ⟨"烟叶、复烤烟叶实行计划调拨，调拨烟叶、复烤烟叶", .sign, none, "签订", "合同", []⟩
theorem rule_2ebef7767791_10 (e : Evidence) :
    review check_2ebef7767791_10 e = .unmet ↔ deficient check_2ebef7767791_10 e :=
  gap_iff check_2ebef7767791_10 e
example : tests check_2ebef7767791_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十五条（节选）　实行联合承包的，应当明确主承包单位，
明确事项核对
-/
def check_6f4ef5f0be3e_15 : Rule := ⟨"实行联合承包的，", .specify, none, "明确", "主承包单位", []⟩
theorem rule_6f4ef5f0be3e_15 (e : Evidence) :
    review check_6f4ef5f0be3e_15 e = .unmet ↔ deficient check_6f4ef5f0be3e_15 e :=
  gap_iff check_6f4ef5f0be3e_15 e
example : tests check_6f4ef5f0be3e_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十条（节选）　向林业主管部门申请办理国家基本建设项目征用、占用林地审核手续，应当提交国家规定的文件和资料。
文书及材料核对
-/
def check_c5379a1fe1a7_20 : Rule := ⟨"向林业主管部门申请办理国家基本建设项目征用、占用林地审核手续，", .submit, none, "提交", "国家规定的文件和资料", []⟩
theorem rule_c5379a1fe1a7_20 (e : Evidence) :
    review check_c5379a1fe1a7_20 e = .unmet ↔ deficient check_c5379a1fe1a7_20 e :=
  gap_iff check_c5379a1fe1a7_20 e
example : tests check_c5379a1fe1a7_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第十一条（节选）　需要报请审批、核准的水利工程建设项目，在组织制定水利工程设计方案时，应当同时提出管理方案。
文书及材料核对
-/
def check_8fea2cc63fca_11 : Rule := ⟨"需要报请审批、核准的水利工程建设项目，在组织制定水利工程设计方案时，", .submit, some "同时", "提出", "管理方案", []⟩
theorem rule_8fea2cc63fca_11 (e : Evidence) :
    review check_8fea2cc63fca_11 e = .unmet ↔ deficient check_8fea2cc63fca_11 e :=
  gap_iff check_8fea2cc63fca_11 e
example : tests check_8fea2cc63fca_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十一条（节选）　委托执法，必须以书面形式明确委托事项、权限和期限；
明确事项核对
-/
def check_5c25e84629db_11 : Rule := ⟨"委托执法，", .specify, some "以书面形式", "明确", "委托事项、权限和期限", []⟩
theorem rule_5c25e84629db_11 (e : Evidence) :
    review check_5c25e84629db_11 e = .unmet ↔ deficient check_5c25e84629db_11 e :=
  gap_iff check_5c25e84629db_11 e
example : tests check_5c25e84629db_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十五条（节选）　神农架国家公园规划包括总体规划和专项规划，应当包含总体布局、功能区划、资源保护、科研监测、科普教育、游憩展示、社区发展、公众参与、管理体系等方面内容。
明确事项核对
-/
def check_c51764d30e3d_15 : Rule := ⟨"神农架国家公园规划包括总体规划和专项规划，", .specify, none, "包含", "总体布局、功能区划、资源保护、科研监测、科普教育、游憩展示、社区发展、公众参与、管理体系等方面内容", []⟩
theorem rule_c51764d30e3d_15 (e : Evidence) :
    review check_c51764d30e3d_15 e = .unmet ↔ deficient check_c51764d30e3d_15 e :=
  gap_iff check_c51764d30e3d_15 e
example : tests check_c51764d30e3d_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
