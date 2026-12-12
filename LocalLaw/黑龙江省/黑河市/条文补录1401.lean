import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第三条（节选）　反餐饮浪费应当遵循党委领导、政府主导、行业引导、单位履责、个人自律、社会共治的原则。
并列原则核对
-/
def check_4bab1cb1801d_3 : Rule := ⟨.principles, "反餐饮浪费", "遵循", "党委领导", ["政府主导", "行业引导", "单位履责", "个人自律", "社会共治"]⟩
theorem rule_4bab1cb1801d_3 (e : Evidence) :
    review check_4bab1cb1801d_3 e = .unmet ↔ gap check_4bab1cb1801d_3 e :=
  gap_iff check_4bab1cb1801d_3 e
example : tests check_4bab1cb1801d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第十一条（节选）　建设试车场地应当符合寒区试车产业发展规划，
规划方案核对
-/
def check_886aef6abb1e_11 : Rule := ⟨.planning, "建设试车场地", "符合", "寒区试车产业发展规划", []⟩
theorem rule_886aef6abb1e_11 (e : Evidence) :
    review check_886aef6abb1e_11 e = .unmet ↔ gap check_886aef6abb1e_11 e :=
  gap_iff check_886aef6abb1e_11 e
example : tests check_886aef6abb1e_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第三十九条（节选）　公共厕所的设施和卫生条件应当符合国家规定标准，
标准规范核对
-/
def check_0667f4dd3dec_39 : Rule := ⟨.technical, "公共厕所的设施和卫生条件", "符合", "国家规定标准", []⟩
theorem rule_0667f4dd3dec_39 (e : Evidence) :
    review check_0667f4dd3dec_39 e = .unmet ↔ gap check_0667f4dd3dec_39 e :=
  gap_iff check_0667f4dd3dec_39 e
example : tests check_0667f4dd3dec_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第十条（节选）　饮用水水源保护区的划定和调整应当符合国家饮用水水源保护区划分技术规范。
标准规范核对
-/
def check_a86f8e2c5bfa_10 : Rule := ⟨.technical, "饮用水水源保护区的划定和调整", "符合", "国家饮用水水源保护区划分技术规范", []⟩
theorem rule_a86f8e2c5bfa_10 (e : Evidence) :
    review check_a86f8e2c5bfa_10 e = .unmet ↔ gap check_a86f8e2c5bfa_10 e :=
  gap_iff check_a86f8e2c5bfa_10 e
example : tests check_a86f8e2c5bfa_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
