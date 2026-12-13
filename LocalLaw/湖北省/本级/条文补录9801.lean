import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十八条（节选）　告知承诺制许可事项的具体范围和程序，由省人民政府依法确定并向社会发布。
办理事项与权限核对
-/
def check_42a3bf1a96dd_58 : Rule :=
  ⟨"告知承诺制许可事项的具体范围和程序，", "省人民政府", none, "依法确定并向社会发布", false⟩
theorem rule_42a3bf1a96dd_58 (e : Evidence) :
    review check_42a3bf1a96dd_58 e = seen check_42a3bf1a96dd_58 ↔
    e.scope check_42a3bf1a96dd_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_42a3bf1a96dd_58.principal = .yes ∧ e.competent check_42a3bf1a96dd_58.principal check_42a3bf1a96dd_58.act = .yes ∧
    partnerStatus check_42a3bf1a96dd_58 e = .yes ∧ e.recorded check_42a3bf1a96dd_58.act = .yes :=
  seen_iff check_42a3bf1a96dd_58 e
example : tests check_42a3bf1a96dd_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十三条（节选）　农村义务教育所需经费，由县级以上人民政府按照有关规定分项目、按比例分担。
办理事项与权限核对
-/
def check_ff0a24b463c4_53 : Rule :=
  ⟨"农村义务教育所需经费，", "县级以上人民政府", none, "按照有关规定分项目、按比例分担", false⟩
theorem rule_ff0a24b463c4_53 (e : Evidence) :
    review check_ff0a24b463c4_53 e = seen check_ff0a24b463c4_53 ↔
    e.scope check_ff0a24b463c4_53.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff0a24b463c4_53.principal = .yes ∧ e.competent check_ff0a24b463c4_53.principal check_ff0a24b463c4_53.act = .yes ∧
    partnerStatus check_ff0a24b463c4_53 e = .yes ∧ e.recorded check_ff0a24b463c4_53.act = .yes :=
  seen_iff check_ff0a24b463c4_53 e
example : tests check_ff0a24b463c4_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第六十九条（节选）　省人民代表大会选举的常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的专门委员会组成人员，选举的全国人民代表大会代表，由主席团以省人民代表大会公告形式予以公布。
办理事项与权限核对
-/
def check_84590a6880d3_69 : Rule :=
  ⟨"省人民代表大会选举的常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的专门委员会组成人员，选举的全国人民代表大会代表，", "主席团以省人民代表大会", none, "公告形式予以公布", false⟩
theorem rule_84590a6880d3_69 (e : Evidence) :
    review check_84590a6880d3_69 e = seen check_84590a6880d3_69 ↔
    e.scope check_84590a6880d3_69.context = .yes ∧ e.linked = .yes ∧
    e.actor check_84590a6880d3_69.principal = .yes ∧ e.competent check_84590a6880d3_69.principal check_84590a6880d3_69.act = .yes ∧
    partnerStatus check_84590a6880d3_69 e = .yes ∧ e.recorded check_84590a6880d3_69.act = .yes :=
  seen_iff check_84590a6880d3_69 e
example : tests check_84590a6880d3_69 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第五十条（节选）　国有独资企业、国有独资公司之间国有产权无偿划转，产权在同一履行出资人职责的机构监管的，由国家出资企业共同报履行出资人职责的机构批准。
办理事项与权限核对
-/
def check_1607f82761db_50 : Rule :=
  ⟨"国有独资企业、国有独资公司之间国有产权无偿划转，产权在同一履行出资人职责的机构监管的，", "国家出资企业", none, "共同报履行出资人职责的机构批准", false⟩
theorem rule_1607f82761db_50 (e : Evidence) :
    review check_1607f82761db_50 e = seen check_1607f82761db_50 ↔
    e.scope check_1607f82761db_50.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1607f82761db_50.principal = .yes ∧ e.competent check_1607f82761db_50.principal check_1607f82761db_50.act = .yes ∧
    partnerStatus check_1607f82761db_50 e = .yes ∧ e.recorded check_1607f82761db_50.act = .yes :=
  seen_iff check_1607f82761db_50 e
example : tests check_1607f82761db_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第二十六条（节选）　农村集体资产管理人员工作失职，造成集体资产损失的，由农村集体经济组织依照管理权限作出处理。
办理事项与权限核对
-/
def check_bf2ee9bb75b2_26 : Rule :=
  ⟨"农村集体资产管理人员工作失职，造成集体资产损失的，", "农村集体经济组织", none, "依照管理权限作出处理", false⟩
theorem rule_bf2ee9bb75b2_26 (e : Evidence) :
    review check_bf2ee9bb75b2_26 e = seen check_bf2ee9bb75b2_26 ↔
    e.scope check_bf2ee9bb75b2_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bf2ee9bb75b2_26.principal = .yes ∧ e.competent check_bf2ee9bb75b2_26.principal check_bf2ee9bb75b2_26.act = .yes ∧
    partnerStatus check_bf2ee9bb75b2_26 e = .yes ∧ e.recorded check_bf2ee9bb75b2_26.act = .yes :=
  seen_iff check_bf2ee9bb75b2_26 e
example : tests check_bf2ee9bb75b2_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十一条（节选）　确需征用的，应报经分洪区管理部门同意，按规定办理征地手续，分洪时由分洪区管理部门统一安排使用。
办理事项与权限核对
-/
def check_65e679f0a48d_21 : Rule :=
  ⟨"确需征用的，应报经分洪区管理部门同意，按规定办理征地手续，分洪时", "分洪区管理部门", none, "统一安排使用", false⟩
theorem rule_65e679f0a48d_21 (e : Evidence) :
    review check_65e679f0a48d_21 e = seen check_65e679f0a48d_21 ↔
    e.scope check_65e679f0a48d_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_65e679f0a48d_21.principal = .yes ∧ e.competent check_65e679f0a48d_21.principal check_65e679f0a48d_21.act = .yes ∧
    partnerStatus check_65e679f0a48d_21 e = .yes ∧ e.recorded check_65e679f0a48d_21.act = .yes :=
  seen_iff check_65e679f0a48d_21 e
example : tests check_65e679f0a48d_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十条（节选）　接收疏散安置计划，由有关市、县人民政府根据上级人民政府要求组织制定和修订。
办理事项与权限核对
-/
def check_fdfd2162f3a1_20 : Rule :=
  ⟨"接收疏散安置计划，", "有关市、县人民政府", none, "根据上级人民政府要求组织制定和修订", false⟩
theorem rule_fdfd2162f3a1_20 (e : Evidence) :
    review check_fdfd2162f3a1_20 e = seen check_fdfd2162f3a1_20 ↔
    e.scope check_fdfd2162f3a1_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fdfd2162f3a1_20.principal = .yes ∧ e.competent check_fdfd2162f3a1_20.principal check_fdfd2162f3a1_20.act = .yes ∧
    partnerStatus check_fdfd2162f3a1_20 e = .yes ∧ e.recorded check_fdfd2162f3a1_20.act = .yes :=
  seen_iff check_fdfd2162f3a1_20 e
example : tests check_fdfd2162f3a1_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第十三条（节选）　小组长由小组居民推选。
办理事项与权限核对
-/
def check_8fce6ce59e44_13 : Rule :=
  ⟨"小组长", "小组居民", none, "推选", false⟩
theorem rule_8fce6ce59e44_13 (e : Evidence) :
    review check_8fce6ce59e44_13 e = seen check_8fce6ce59e44_13 ↔
    e.scope check_8fce6ce59e44_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8fce6ce59e44_13.principal = .yes ∧ e.competent check_8fce6ce59e44_13.principal check_8fce6ce59e44_13.act = .yes ∧
    partnerStatus check_8fce6ce59e44_13 e = .yes ∧ e.recorded check_8fce6ce59e44_13.act = .yes :=
  seen_iff check_8fce6ce59e44_13 e
example : tests check_8fce6ce59e44_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第十六条（节选）　具体支付标准和办法由不设区的市、市辖区、县人民政府规定。
办理事项与权限核对
-/
def check_8fce6ce59e44_16 : Rule :=
  ⟨"具体支付标准和办法", "不设区的市、市辖区、县人民政府", none, "规定", false⟩
theorem rule_8fce6ce59e44_16 (e : Evidence) :
    review check_8fce6ce59e44_16 e = seen check_8fce6ce59e44_16 ↔
    e.scope check_8fce6ce59e44_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8fce6ce59e44_16.principal = .yes ∧ e.competent check_8fce6ce59e44_16.principal check_8fce6ce59e44_16.act = .yes ∧
    partnerStatus check_8fce6ce59e44_16 e = .yes ∧ e.recorded check_8fce6ce59e44_16.act = .yes :=
  seen_iff check_8fce6ce59e44_16 e
example : tests check_8fce6ce59e44_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第五条（节选）　经省人民政府批准，有条件的市、县可由一个部门统一负责房产管理和土地管理工作。
办理事项与权限核对
-/
def check_fda55aeaff0f_5 : Rule :=
  ⟨"经省人民政府批准，有条件的市、县可", "一个部门", none, "统一负责房产管理和土地管理工作", false⟩
theorem rule_fda55aeaff0f_5 (e : Evidence) :
    review check_fda55aeaff0f_5 e = seen check_fda55aeaff0f_5 ↔
    e.scope check_fda55aeaff0f_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fda55aeaff0f_5.principal = .yes ∧ e.competent check_fda55aeaff0f_5.principal check_fda55aeaff0f_5.act = .yes ∧
    partnerStatus check_fda55aeaff0f_5 e = .yes ∧ e.recorded check_fda55aeaff0f_5.act = .yes :=
  seen_iff check_fda55aeaff0f_5 e
example : tests check_fda55aeaff0f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第二十二条（节选）　具体范围和办法由省人民政府规定。
办理事项与权限核对
-/
def check_ae7d3f2562ee_22 : Rule :=
  ⟨"具体范围和办法", "省人民政府", none, "规定", false⟩
theorem rule_ae7d3f2562ee_22 (e : Evidence) :
    review check_ae7d3f2562ee_22 e = seen check_ae7d3f2562ee_22 ↔
    e.scope check_ae7d3f2562ee_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ae7d3f2562ee_22.principal = .yes ∧ e.competent check_ae7d3f2562ee_22.principal check_ae7d3f2562ee_22.act = .yes ∧
    partnerStatus check_ae7d3f2562ee_22 e = .yes ∧ e.recorded check_ae7d3f2562ee_22.act = .yes :=
  seen_iff check_ae7d3f2562ee_22 e
example : tests check_ae7d3f2562ee_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十二条（节选）　长江在本省境内河段，由省水行政主管部门按照国务院水行政主管部门划定的范围依法实施管理。
办理事项与权限核对
-/
def check_b04108c9d107_12 : Rule :=
  ⟨"长江在本省境内河段，", "省水行政主管部门", none, "按照国务院水行政主管部门划定的范围依法实施管理", false⟩
theorem rule_b04108c9d107_12 (e : Evidence) :
    review check_b04108c9d107_12 e = seen check_b04108c9d107_12 ↔
    e.scope check_b04108c9d107_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b04108c9d107_12.principal = .yes ∧ e.competent check_b04108c9d107_12.principal check_b04108c9d107_12.act = .yes ∧
    partnerStatus check_b04108c9d107_12 e = .yes ∧ e.recorded check_b04108c9d107_12.act = .yes :=
  seen_iff check_b04108c9d107_12 e
example : tests check_b04108c9d107_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第二十条（节选）　登记参加选举的村民提名推荐候选人的方式，由村民选举委员会按照有关规定根据本村实际情况确定。
办理事项与权限核对
-/
def check_1fce0984abe0_20 : Rule :=
  ⟨"登记参加选举的村民提名推荐候选人的方式，", "村民", none, "选举委员会按照有关规定根据本村实际情况确定", false⟩
theorem rule_1fce0984abe0_20 (e : Evidence) :
    review check_1fce0984abe0_20 e = seen check_1fce0984abe0_20 ↔
    e.scope check_1fce0984abe0_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1fce0984abe0_20.principal = .yes ∧ e.competent check_1fce0984abe0_20.principal check_1fce0984abe0_20.act = .yes ∧
    partnerStatus check_1fce0984abe0_20 e = .yes ∧ e.recorded check_1fce0984abe0_20.act = .yes :=
  seen_iff check_1fce0984abe0_20 e
example : tests check_1fce0984abe0_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第十九条（节选）　对符合河道采砂许可条件的，由河道采砂主管部门发放河道采砂许可证。
办理事项与权限核对
-/
def check_4eae8bf072a2_19 : Rule :=
  ⟨"对符合河道采砂许可条件的，", "河道采砂主管部门", none, "发放河道采砂许可证", false⟩
theorem rule_4eae8bf072a2_19 (e : Evidence) :
    review check_4eae8bf072a2_19 e = seen check_4eae8bf072a2_19 ↔
    e.scope check_4eae8bf072a2_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4eae8bf072a2_19.principal = .yes ∧ e.competent check_4eae8bf072a2_19.principal check_4eae8bf072a2_19.act = .yes ∧
    partnerStatus check_4eae8bf072a2_19 e = .yes ∧ e.recorded check_4eae8bf072a2_19.act = .yes :=
  seen_iff check_4eae8bf072a2_19 e
example : tests check_4eae8bf072a2_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第六条（节选）　村民委员会的统计工作，由村会计人员具体负责。
办理事项与权限核对
-/
def check_a92d71086f35_6 : Rule :=
  ⟨"村民委员会的统计工作，", "村会计人员", none, "具体负责", false⟩
theorem rule_a92d71086f35_6 (e : Evidence) :
    review check_a92d71086f35_6 e = seen check_a92d71086f35_6 ↔
    e.scope check_a92d71086f35_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a92d71086f35_6.principal = .yes ∧ e.competent check_a92d71086f35_6.principal check_a92d71086f35_6.act = .yes ∧
    partnerStatus check_a92d71086f35_6 e = .yes ∧ e.recorded check_a92d71086f35_6.act = .yes :=
  seen_iff check_a92d71086f35_6 e
example : tests check_a92d71086f35_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第七条（节选）　联席会议的日常工作由省人民政府确定的部门承担。
办理事项与权限核对
-/
def check_c51764d30e3d_7 : Rule :=
  ⟨"联席会议的日常工作", "省人民政府", none, "确定的部门承担", false⟩
theorem rule_c51764d30e3d_7 (e : Evidence) :
    review check_c51764d30e3d_7 e = seen check_c51764d30e3d_7 ↔
    e.scope check_c51764d30e3d_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c51764d30e3d_7.principal = .yes ∧ e.competent check_c51764d30e3d_7.principal check_c51764d30e3d_7.act = .yes ∧
    partnerStatus check_c51764d30e3d_7 e = .yes ∧ e.recorded check_c51764d30e3d_7.act = .yes :=
  seen_iff check_c51764d30e3d_7 e
example : tests check_c51764d30e3d_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
