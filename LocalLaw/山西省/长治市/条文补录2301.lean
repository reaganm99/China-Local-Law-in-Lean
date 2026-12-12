import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第十二条（节选）　中小学校、幼儿园布局专项规划因公共利益需要，确需变更的，应当按照原审批程序批准，并向社会公布。
并列公开核对
-/
def check_0262f14c67f1_12 : Rule := ⟨"中小学校、幼儿园布局专项规划因公共利益需要，确需变更的，", "按照原审批程序批准", .audience "向社会", "公布"⟩
theorem rule_0262f14c67f1_12 (e : Evidence) :
    review check_0262f14c67f1_12 e = .met ↔ fulfilled check_0262f14c67f1_12 e :=
  met_iff check_0262f14c67f1_12 e
example : tests check_0262f14c67f1_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第二十条（节选）　教育部门应当根据中小学校、幼儿园布局专项规划和入学需求，会同本级发展和改革、财政、住房和城乡建设、规划和自然资源等部门，提出中小学校、幼儿园年度建设计划并报请本级人民政府批准。
并列行为核对
-/
def check_0262f14c67f1_20 : Rule := ⟨"教育部门", "根据中小学校、幼儿园布局专项规划和入学需求，会同本级发展和改革、财政、住房和城乡建设、规划和自然资源等部门，提出中小学校、幼儿园年度建设计划", .none, "报请本级人民政府批准"⟩
theorem rule_0262f14c67f1_20 (e : Evidence) :
    review check_0262f14c67f1_20 e = .met ↔ fulfilled check_0262f14c67f1_20 e :=
  met_iff check_0262f14c67f1_20 e
example : tests check_0262f14c67f1_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第九条（节选）　登记养犬人应当具有完全民事行为能力，并在本区域有固定居住场所。
并列行为核对
-/
def check_9dc1ad2a1490_9 : Rule := ⟨"登记养犬人", "具有完全民事行为能力", .none, "在本区域有固定居住场所"⟩
theorem rule_9dc1ad2a1490_9 (e : Evidence) :
    review check_9dc1ad2a1490_9 e = .met ↔ fulfilled check_9dc1ad2a1490_9 e :=
  met_iff check_9dc1ad2a1490_9 e
example : tests check_9dc1ad2a1490_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第三十一条（节选）　养老机构应当在显著位置将收费项目和标准向社会公布并接受监督。
并列行为核对
-/
def check_2a31c16b0e0b_31 : Rule := ⟨"养老机构", "在显著位置将收费项目和标准向社会公布", .none, "接受监督"⟩
theorem rule_2a31c16b0e0b_31 (e : Evidence) :
    review check_2a31c16b0e0b_31 e = .met ↔ fulfilled check_2a31c16b0e0b_31 e :=
  met_iff check_2a31c16b0e0b_31 e
example : tests check_2a31c16b0e0b_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第九条（节选）　确需在以上区域建房的应当符合村庄规划并按照规划中制定的防灾减灾措施执行，
并列行为核对
-/
def check_c6a002628e8d_9 : Rule := ⟨"确需在以上区域建房的", "符合村庄规划", .none, "按照规划中制定的防灾减灾措施执行"⟩
theorem rule_c6a002628e8d_9 (e : Evidence) :
    review check_c6a002628e8d_9 e = .met ↔ fulfilled check_c6a002628e8d_9 e :=
  met_iff check_c6a002628e8d_9 e
example : tests check_c6a002628e8d_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第二十七条（节选）　申请人应当书面承诺该经营场所符合有关规定要求,在方位示意图中标明经营区域和面积等经营场所信息，并对承诺的真实性、合法性、完整性负责，
并列行为核对
-/
def check_c6a002628e8d_27 : Rule := ⟨"申请人", "书面承诺该经营场所符合有关规定要求,在方位示意图中标明经营区域和面积等经营场所信息", .none, "对承诺的真实性、合法性、完整性负责"⟩
theorem rule_c6a002628e8d_27 (e : Evidence) :
    review check_c6a002628e8d_27 e = .met ↔ fulfilled check_c6a002628e8d_27 e :=
  met_iff check_c6a002628e8d_27 e
example : tests check_c6a002628e8d_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六十一条（节选）　法规应当明确规定施行日期，并向社会公布；
并列公开核对
-/
def check_ff67299ea24b_61 : Rule := ⟨"法规", "明确规定施行日期", .audience "向社会", "公布"⟩
theorem rule_ff67299ea24b_61 (e : Evidence) :
    review check_ff67299ea24b_61 e = .met ↔ fulfilled check_ff67299ea24b_61 e :=
  met_iff check_ff67299ea24b_61 e
example : tests check_ff67299ea24b_61 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第三十三条（节选）　储油储气库、加油加气站及油罐车、气罐车应当安装油气回收设施并保持正常运行，
并列行为核对
-/
def check_7d1c0d672e3e_33 : Rule := ⟨"储油储气库、加油加气站及油罐车、气罐车", "安装油气回收设施", .none, "保持正常运行"⟩
theorem rule_7d1c0d672e3e_33 (e : Evidence) :
    review check_7d1c0d672e3e_33 e = .met ↔ fulfilled check_7d1c0d672e3e_33 e :=
  met_iff check_7d1c0d672e3e_33 e
example : tests check_7d1c0d672e3e_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第二十三条（节选）　因工程建设需要，确需挖掘、拆除、改动、占用海绵城市设施设备的，建设单位应当报经住房和城乡建设等主管部门同意，并承担包括恢复和改建在内的全部费用。
并列行为核对
-/
def check_f0ec535b201b_23 : Rule := ⟨"因工程建设需要，确需挖掘、拆除、改动、占用海绵城市设施设备的，建设单位", "报经住房和城乡建设等主管部门同意", .none, "承担包括恢复和改建在内的全部费用"⟩
theorem rule_f0ec535b201b_23 (e : Evidence) :
    review check_f0ec535b201b_23 e = .met ↔ fulfilled check_f0ec535b201b_23 e :=
  met_iff check_f0ec535b201b_23 e
example : tests check_f0ec535b201b_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十六条（节选）　市、县生活垃圾分类管理部门应当会同规划和自然资源、住房和城乡建设、发展和改革、财政、商务等部门，按照国土空间规划，组织编制生活垃圾分类规划，并纳入市容环境卫生专项规划，
并列行为核对
-/
def check_49cfae28f287_16 : Rule := ⟨"市、县生活垃圾分类管理部门", "会同规划和自然资源、住房和城乡建设、发展和改革、财政、商务等部门，按照国土空间规划，组织编制生活垃圾分类规划", .none, "纳入市容环境卫生专项规划"⟩
theorem rule_49cfae28f287_16 (e : Evidence) :
    review check_49cfae28f287_16 e = .met ↔ fulfilled check_49cfae28f287_16 e :=
  met_iff check_49cfae28f287_16 e
example : tests check_49cfae28f287_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第二十一条（节选）　辛安泉饮用水水源地各级保护区和准保护区范围内的新建、改建、扩建项目，应当按有关规定进行辛安泉饮用水水源地和辛安泉域水环境影响评价，并报生态环境主管部门和水行政主管部门批准。
并列行为核对
-/
def check_2d76088cec0c_21 : Rule := ⟨"辛安泉饮用水水源地各级保护区和准保护区范围内的新建、改建、扩建项目，", "按有关规定进行辛安泉饮用水水源地和辛安泉域水环境影响评价", .none, "报生态环境主管部门和水行政主管部门批准"⟩
theorem rule_2d76088cec0c_21 (e : Evidence) :
    review check_2d76088cec0c_21 e = .met ↔ fulfilled check_2d76088cec0c_21 e :=
  met_iff check_2d76088cec0c_21 e
example : tests check_2d76088cec0c_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
