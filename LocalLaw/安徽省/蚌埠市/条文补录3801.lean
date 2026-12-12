import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第二十一条（节选）　市、县（区）人民政府应当按照国家规定推行工程建设项目分级分类审批制度。
依规办理核对
-/
def check_5888c4d61225_21 : Rule := ⟨"市、县（区）人民政府", none, .applyRule, "国家规定",
    "国家规定", [], some "推行工程建设项目分级分类审批制度"⟩
theorem rule_5888c4d61225_21 (e : Evidence) :
    review check_5888c4d61225_21 e = .unmet ↔ gap check_5888c4d61225_21 e :=
  gap_iff check_5888c4d61225_21 e
example : tests check_5888c4d61225_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第三条（节选）　住宅物业管理应当遵循党建引领、业主自治、专业服务与依法监管相结合的原则。
原则适用核对
-/
def check_95f0f617c283_3 : Rule := ⟨"住宅物业管理", none, .principle, "党建引领、业主自治、专业服务与依法监管相结合的原则",
    "党建引领、业主自治、专业服务与依法监管相结合的原则", [], none⟩
theorem rule_95f0f617c283_3 (e : Evidence) :
    review check_95f0f617c283_3 e = .unmet ↔ gap check_95f0f617c283_3 e :=
  gap_iff check_95f0f617c283_3 e
example : tests check_95f0f617c283_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第三条（节选）　电梯安全管理工作应当坚持安全第一、预防为主、节能环保、权责明确、综合治理的原则。
原则适用核对
-/
def check_ec22b26bd359_3 : Rule := ⟨"电梯安全管理工作", none, .principle, "安全第一、预防为主、节能环保、权责明确、综合治理的原则",
    "安全第一、预防为主、节能环保、权责明确、综合治理的原则", [], none⟩
theorem rule_ec22b26bd359_3 (e : Evidence) :
    review check_ec22b26bd359_3 e = .unmet ↔ gap check_ec22b26bd359_3 e :=
  gap_iff check_ec22b26bd359_3 e
example : tests check_ec22b26bd359_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
