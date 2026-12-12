import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十四条（节选）　管委会根据《东湖国家自主创新示范区发展规划纲要》，组织编制国民经济和社会发展规划、国土空间规划，报经市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_db4bbb9103b7_14 : Rule := ⟨"管委会根据《东湖国家自主创新示范区发展规划纲要》，组织编制国民经济和社会发展规划、国土空间规划，", "报经", "市人民政府", .approval, .organize, none⟩
theorem rule_db4bbb9103b7_14 (e : Evidence) : review check_db4bbb9103b7_14 e = .met ↔ inOrder check_db4bbb9103b7_14 e :=
  ordered_iff check_db4bbb9103b7_14 e
example : tests check_db4bbb9103b7_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十九条（节选）　跨市（州）、县（市、区）的江河、湖泊、水库水量分配方案和旱情紧急情况下的水量调度预案，由其共同的上一级水行政主管部门商有关人民政府编制，报共同的上一级人民政府批准后执行。
报批后单项程序核对
-/
def check_516d8b90dda1_29 : Rule := ⟨"跨市（州）、县（市、区）的江河、湖泊、水库水量分配方案和旱情紧急情况下的水量调度预案，由其共同的上一级水行政主管部门商有关人民政府编制，", "报", "共同的上一级人民政府", .approval, .execute, none⟩
theorem rule_516d8b90dda1_29 (e : Evidence) : review check_516d8b90dda1_29 e = .met ↔ inOrder check_516d8b90dda1_29 e :=
  ordered_iff check_516d8b90dda1_29 e
example : tests check_516d8b90dda1_29 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第二十七条（节选）　收费标准由省财政、物价行政部门会同省教育、劳动和社会保障行政部门根据专业情况、人均培养成本和社会承受能力等因素拟订和调整，报省人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_f1126cabf11c_27 : Rule := ⟨"收费标准由省财政、物价行政部门会同省教育、劳动和社会保障行政部门根据专业情况、人均培养成本和社会承受能力等因素拟订和调整，", "报", "省人民政府", .approval, .publicNotice, none⟩
theorem rule_f1126cabf11c_27 (e : Evidence) : review check_f1126cabf11c_27 e = .met ↔ inOrder check_f1126cabf11c_27 e :=
  ordered_iff check_f1126cabf11c_27 e
example : tests check_f1126cabf11c_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二十三条（节选）　省林业主管部门根据消耗量低于生长量和森林分类经营管理的原则，编制本行政区域的年森林采伐限额，经征求国务院林业主管部门意见，报本级人民政府批准后公布实施，
报批后两项程序核对
-/
def check_f689939c800a_23 : Rule := ⟨"省林业主管部门根据消耗量低于生长量和森林分类经营管理的原则，编制本行政区域的年森林采伐限额，经征求国务院林业主管部门意见，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_f689939c800a_23 (e : Evidence) : review check_f689939c800a_23 e = .met ↔ inOrder check_f689939c800a_23 e :=
  ordered_iff check_f689939c800a_23 e
example : tests check_f689939c800a_23 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第十五条（节选）　原有功能需要取消或者调整的，由其管理者进行技术论证、提出方案，征求所在地县级人民政府和利害关系人的意见，报请原审批部门批准后组织实施。
报批后单项程序核对
-/
def check_8fea2cc63fca_15 : Rule := ⟨"原有功能需要取消或者调整的，由其管理者进行技术论证、提出方案，征求所在地县级人民政府和利害关系人的意见，", "报请", "原审批部门", .approval, .organize, none⟩
theorem rule_8fea2cc63fca_15 (e : Evidence) : review check_8fea2cc63fca_15 e = .met ↔ inOrder check_8fea2cc63fca_15 e :=
  ordered_iff check_8fea2cc63fca_15 e
example : tests check_8fea2cc63fca_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第十二条（节选）　省级地震监测台网规划，由省人民政府地震工作主管部门根据全国地震监测台网总体规划和地震监测工作实际需要编制，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_2a344d7569b3_12 : Rule := ⟨"省级地震监测台网规划，由省人民政府地震工作主管部门根据全国地震监测台网总体规划和地震监测工作实际需要编制，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_2a344d7569b3_12 (e : Evidence) : review check_2a344d7569b3_12 e = .met ↔ inOrder check_2a344d7569b3_12 e :=
  ordered_iff check_2a344d7569b3_12 e
example : tests check_2a344d7569b3_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
