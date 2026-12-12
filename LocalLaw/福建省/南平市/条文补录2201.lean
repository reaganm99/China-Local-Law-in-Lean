import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第二十一条（节选）　城市防洪排涝工程设施管理和保护范围的具体划定办法由市人民政府制定，
制定编制主体
-/
def check_1d6a08926a99_21 : Rule := ⟨"城市防洪排涝工程设施管理和保护范围的具体划定办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_1d6a08926a99_21 (e : Evidence) :
    review check_1d6a08926a99_21 e = .missing ↔ gap check_1d6a08926a99_21 e :=
  gap_iff check_1d6a08926a99_21 e
example : tests check_1d6a08926a99_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第五条（节选）　历史文化名城保护工作协调机构日常工作由建瓯市住房和城乡建设主管部门承担。
办理管理主体
-/
def check_9db674fea313_5 : Rule := ⟨"历史文化名城保护工作协调机构日常工作", "建瓯市住房和城乡建设主管部门", .administer, "承担", false, false⟩
theorem rule_9db674fea313_5 (e : Evidence) :
    review check_9db674fea313_5 e = .missing ↔ gap check_9db674fea313_5 e :=
  gap_iff check_9db674fea313_5 e
example : tests check_9db674fea313_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第二十七条（节选）　具体规定由城市管理行政主管部门制定公布。
制定编制主体
-/
def check_2d0f699c5cce_27 : Rule := ⟨"具体规定", "城市管理行政主管部门", .prepare, "制定公布", false, false⟩
theorem rule_2d0f699c5cce_27 (e : Evidence) :
    review check_2d0f699c5cce_27 e = .missing ↔ gap check_2d0f699c5cce_27 e :=
  gap_iff check_2d0f699c5cce_27 e
example : tests check_2d0f699c5cce_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第十四条（节选）　朱子文化遗存保护名录需要调整的，由市级文化文物主管部门报市级人民政府批准。
决定审批主体
-/
def check_e2baa7a7ae66_14 : Rule := ⟨"朱子文化遗存保护名录需要调整的，", "市级文化文物主管部门报市级人民政府", .decide, "批准", false, false⟩
theorem rule_e2baa7a7ae66_14 (e : Evidence) :
    review check_e2baa7a7ae66_14 e = .missing ↔ gap check_e2baa7a7ae66_14 e :=
  gap_iff check_e2baa7a7ae66_14 e
example : tests check_e2baa7a7ae66_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
