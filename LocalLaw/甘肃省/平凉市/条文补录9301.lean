import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第十五条（节选）　县（市、区）古树名木行政主管部门应当对拟列入保护的古树名木，按照下列程序依法鉴定和公布：（一）一级古树和名木经县（市、区）古树名木行政主管部门组织鉴定，市古树名木行政主管部门审核后，由市人民政府审定，报省人民政府公布，并报国务院古树名木行政主管部门备案；（二）二级古树经县（市、区）古树名木行政主管部门组织鉴定，市古树名木行政主管部门审核后，报市人民政府公布，并报省古树名木行政主管部门备案；（三）三级古树及后续资源经县（市、区）古树名木行政主管部门组织鉴定后，由县（市、区）人民政府公布，并报市古树名木行政主管部门备案。
按项核对办理要求
-/
def check_a498fa4a2b5b_15 : Rule :=
  ⟨"县（市、区）古树名木行政主管部门应当对拟列入保护的古树名木，按照下列程序依法鉴定和公布：", .duty, ["一级古树和名木经县（市、区）古树名木行政主管部门组织鉴定，市古树名木行政主管部门审核后，由市人民政府审定，报省人民政府公布，并报国务院古树名木行政主管部门备案", "二级古树经县（市、区）古树名木行政主管部门组织鉴定，市古树名木行政主管部门审核后，报市人民政府公布，并报省古树名木行政主管部门备案", "三级古树及后续资源经县（市、区）古树名木行政主管部门组织鉴定后，由县（市、区）人民政府公布，并报市古树名木行政主管部门备案"]⟩
theorem rule_a498fa4a2b5b_15 (i : Nat) (e : Evidence) :
    review check_a498fa4a2b5b_15 i e = positive check_a498fa4a2b5b_15.mode ↔
    e.scope check_a498fa4a2b5b_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a498fa4a2b5b_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a498fa4a2b5b_15 i e
example : tests check_a498fa4a2b5b_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第八条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）本市行政区域内特别重大事项；（二）涉及市人民代表大会法定职权、议事程序作出具体规定的事项；（三）法律规定应当由市人民代表大会制定地方性法规的事项；（四）市人民代表大会认为应当由自己制定法规的事项；（五）市人民代表大会常务委员会认为应当提请市人民代表大会制定法规的事项。
按项核对地方立法事项
-/
def check_3b295c1678ae_8 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["本市行政区域内特别重大事项", "涉及市人民代表大会法定职权、议事程序作出具体规定的事项", "法律规定应当由市人民代表大会制定地方性法规的事项", "市人民代表大会认为应当由自己制定法规的事项", "市人民代表大会常务委员会认为应当提请市人民代表大会制定法规的事项"]⟩
theorem rule_3b295c1678ae_8 (i : Nat) (e : Evidence) :
    review check_3b295c1678ae_8 i e = positive check_3b295c1678ae_8.mode ↔
    e.scope check_3b295c1678ae_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b295c1678ae_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b295c1678ae_8 i e
example : tests check_3b295c1678ae_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第十六条（节选）　学校应当加强思想道德教育，开展文明促进教育活动，培育优良风气，遵守下列规定：（一）加强学生文明行为习惯养成，引导学生、家长尊师重教，自觉维护教学秩序；（二）加强师德师风建设，规范教育教学行为，不得侮辱、谩骂、体罚学生；（三）加强法治宣传，建设平安校园，防治校园欺凌；（四）其他维护校园文明的行为规范。
按项核对办理要求
-/
def check_b9227ab85a19_16 : Rule :=
  ⟨"学校应当加强思想道德教育，开展文明促进教育活动，培育优良风气，遵守下列规定：", .duty, ["加强学生文明行为习惯养成，引导学生、家长尊师重教，自觉维护教学秩序", "加强师德师风建设，规范教育教学行为，不得侮辱、谩骂、体罚学生", "加强法治宣传，建设平安校园，防治校园欺凌", "其他维护校园文明的行为规范"]⟩
theorem rule_b9227ab85a19_16 (i : Nat) (e : Evidence) :
    review check_b9227ab85a19_16 i e = positive check_b9227ab85a19_16.mode ↔
    e.scope check_b9227ab85a19_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9227ab85a19_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b9227ab85a19_16 i e
example : tests check_b9227ab85a19_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十条（节选）　市、县（市、区）人民政府自然资源部门按照下列要求，落实规划管控责任：（一）在国有土地使用权出让或者划拨前，将海绵城市相关控制指标纳入规划条件，并将其作为国有土地使用权出让合同或者划拨决定书的组成部分；（二）在建设项目规划许可时，审查规划设计方案海绵城市指标落实情况；（三）在建设项目规划批后监管时，加强规划日常巡查督查，监督落实海绵城市规划管控要求；（四）在建设项目规划核实时，会同住房和城乡建设、水务部门，对是否符合海绵城市规划指标要求予以核实，符合的出具规划核实手续。
按项核对办理规定
-/
def check_472b7fc01d59_10 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源部门按照下列要求，落实规划管控责任：", .standard, ["在国有土地使用权出让或者划拨前，将海绵城市相关控制指标纳入规划条件，并将其作为国有土地使用权出让合同或者划拨决定书的组成部分", "在建设项目规划许可时，审查规划设计方案海绵城市指标落实情况", "在建设项目规划批后监管时，加强规划日常巡查督查，监督落实海绵城市规划管控要求", "在建设项目规划核实时，会同住房和城乡建设、水务部门，对是否符合海绵城市规划指标要求予以核实，符合的出具规划核实手续"]⟩
theorem rule_472b7fc01d59_10 (i : Nat) (e : Evidence) :
    review check_472b7fc01d59_10 i e = positive check_472b7fc01d59_10.mode ↔
    e.scope check_472b7fc01d59_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_472b7fc01d59_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_472b7fc01d59_10 i e
example : tests check_472b7fc01d59_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
