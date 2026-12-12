import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第三条（节选）　噪声污染防治应当坚持统筹规划、源头防控、分类管理、社会共治、损害担责的原则。
并列原则核对
-/
def check_c131f019448e_3 : Rule := ⟨.principles, "噪声污染防治", "坚持", "统筹规划", ["源头防控", "分类管理", "社会共治", "损害担责"]⟩
theorem rule_c131f019448e_3 (e : Evidence) :
    review check_c131f019448e_3 e = .unmet ↔ gap check_c131f019448e_3 e :=
  gap_iff check_c131f019448e_3 e
example : tests check_c131f019448e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第十条（节选）　建（构）筑物的外观应当符合城市容貌标准。
标准规范核对
-/
def check_f6dbdcda5567_10 : Rule := ⟨.technical, "建（构）筑物的外观", "符合", "城市容貌标准", []⟩
theorem rule_f6dbdcda5567_10 (e : Evidence) :
    review check_f6dbdcda5567_10 e = .unmet ↔ gap check_f6dbdcda5567_10 e :=
  gap_iff check_f6dbdcda5567_10 e
example : tests check_f6dbdcda5567_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第七条（节选）　公民、法人和其他组织应当遵守法律法规、公序良俗和文明行为规范，
规定要求核对
-/
def check_541bb13ef9fa_7 : Rule := ⟨.provisions, "公民、法人和其他组织", "遵守", "法律法规、公序良俗和文明行为规范", []⟩
theorem rule_541bb13ef9fa_7 (e : Evidence) :
    review check_541bb13ef9fa_7 e = .unmet ↔ gap check_541bb13ef9fa_7 e :=
  gap_iff check_541bb13ef9fa_7 e
example : tests check_541bb13ef9fa_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第十二条（节选）　在观音岩引水工程管理范围内新建、改建、扩建各类建设项目，应当符合国家规定的防洪标准和其他有关技术要求，
标准规范核对
-/
def check_db7acd05272a_12 : Rule := ⟨.technical, "在观音岩引水工程管理范围内新建、改建、扩建各类建设项目，", "符合", "国家规定的防洪标准和其他有关技术要求", []⟩
theorem rule_db7acd05272a_12 (e : Evidence) :
    review check_db7acd05272a_12 e = .unmet ↔ gap check_db7acd05272a_12 e :=
  gap_iff check_db7acd05272a_12 e
example : tests check_db7acd05272a_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
