import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第二十九条（节选）　路内停车泊位收费标准由价格主管部门依法核定，
决定审批主体
-/
def check_9fa9361329b2_29 : Rule := ⟨"路内停车泊位收费标准", "价格主管部门", .decide, "核定", true, false⟩
theorem rule_9fa9361329b2_29 (e : Evidence) :
    review check_9fa9361329b2_29 e = .missing ↔ gap check_9fa9361329b2_29 e :=
  gap_iff check_9fa9361329b2_29 e
example : tests check_9fa9361329b2_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第九条（节选）　尚未开工的建设工程用地，由建设单位负责；
办理管理主体
-/
def check_1afae8ff2aa6_9 : Rule := ⟨"尚未开工的建设工程用地，", "建设单位", .administer, "负责", false, false⟩
theorem rule_1afae8ff2aa6_9 (e : Evidence) :
    review check_1afae8ff2aa6_9 e = .missing ↔ gap check_1afae8ff2aa6_9 e :=
  gap_iff check_1afae8ff2aa6_9 e
example : tests check_1afae8ff2aa6_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第十八条（节选）　配建幼儿园的具体移交和使用办法由市人民政府制定。
制定编制主体
-/
def check_aa29410bbfca_18 : Rule := ⟨"配建幼儿园的具体移交和使用办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_aa29410bbfca_18 (e : Evidence) :
    review check_aa29410bbfca_18 e = .missing ↔ gap check_aa29410bbfca_18 e :=
  gap_iff check_aa29410bbfca_18 e
example : tests check_aa29410bbfca_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十二条（节选）　保护名录需要调整的，由市文化和旅游主管部门组织专家进行论证，
组织实施主体
-/
def check_1f7454a102f4_12 : Rule := ⟨"保护名录需要调整的，", "市文化和旅游主管部门", .organize, "组织专家进行论证", false, false⟩
theorem rule_1f7454a102f4_12 (e : Evidence) :
    review check_1f7454a102f4_12 e = .missing ↔ gap check_1f7454a102f4_12 e :=
  gap_iff check_1f7454a102f4_12 e
example : tests check_1f7454a102f4_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第八条（节选）　红色文化遗存保护名录需要调整的，由市文化和旅游主管部门组织专家进行论证，
组织实施主体
-/
def check_1ba834c66766_8 : Rule := ⟨"红色文化遗存保护名录需要调整的，", "市文化和旅游主管部门", .organize, "组织专家进行论证", false, false⟩
theorem rule_1ba834c66766_8 (e : Evidence) :
    review check_1ba834c66766_8 e = .missing ↔ gap check_1ba834c66766_8 e :=
  gap_iff check_1ba834c66766_8 e
example : tests check_1ba834c66766_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第七条（节选）　建立健全流域生态保护补偿机制，具体办法由市人民政府制定。
制定编制主体
-/
def check_7d4f54d272e5_7 : Rule := ⟨"建立健全流域生态保护补偿机制，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_7d4f54d272e5_7 (e : Evidence) :
    review check_7d4f54d272e5_7 e = .missing ↔ gap check_7d4f54d272e5_7 e :=
  gap_iff check_7d4f54d272e5_7 e
example : tests check_7d4f54d272e5_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
