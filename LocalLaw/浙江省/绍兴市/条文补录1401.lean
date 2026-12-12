import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第四条（节选）　古城保护利用应当坚持保护优先、科学规划、合理利用、严格管理的原则，
并列原则核对
-/
def check_d94837381a7b_4 : Rule := ⟨.principles, "古城保护利用", "坚持", "保护优先", ["科学规划", "合理利用", "严格管理"]⟩
theorem rule_d94837381a7b_4 (e : Evidence) :
    review check_d94837381a7b_4 e = .unmet ↔ gap check_d94837381a7b_4 e :=
  gap_iff check_d94837381a7b_4 e
example : tests check_d94837381a7b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第十条（节选）　城市轨道交通建设应当符合国家和省、市的技术规范及标准，
标准规范核对
-/
def check_1cd8e404c84f_10 : Rule := ⟨.technical, "城市轨道交通建设", "符合", "国家和省、市的技术规范及标准", []⟩
theorem rule_1cd8e404c84f_10 (e : Evidence) :
    review check_1cd8e404c84f_10 e = .unmet ↔ gap check_1cd8e404c84f_10 e :=
  gap_iff check_1cd8e404c84f_10 e
example : tests check_1cd8e404c84f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第三条（节选）　大运河世界文化遗产保护应当遵循保护优先、科学规划、统筹协调、分级管理、合理利用的原则，
并列原则核对
-/
def check_635aa00eeb3c_3 : Rule := ⟨.principles, "大运河世界文化遗产保护", "遵循", "保护优先", ["科学规划", "统筹协调", "分级管理", "合理利用"]⟩
theorem rule_635aa00eeb3c_3 (e : Evidence) :
    review check_635aa00eeb3c_3 e = .unmet ↔ gap check_635aa00eeb3c_3 e :=
  gap_iff check_635aa00eeb3c_3 e
example : tests check_635aa00eeb3c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第七条（节选）　市大运河世界文化遗产保护规划应当符合国家和省大运河世界文化遗产保护规划，
规划方案核对
-/
def check_635aa00eeb3c_7 : Rule := ⟨.planning, "市大运河世界文化遗产保护规划", "符合", "国家和省大运河世界文化遗产保护规划", []⟩
theorem rule_635aa00eeb3c_7 (e : Evidence) :
    review check_635aa00eeb3c_7 e = .unmet ↔ gap check_635aa00eeb3c_7 e :=
  gap_iff check_635aa00eeb3c_7 e
example : tests check_635aa00eeb3c_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第二十二条（节选）　大运河世界文化遗产的利用应当符合市大运河世界文化遗产保护规划和适度、合理、可持续发展的要求。
规定要求核对
-/
def check_635aa00eeb3c_22 : Rule := ⟨.provisions, "大运河世界文化遗产的利用", "符合", "市大运河世界文化遗产保护规划和适度、合理、可持续发展的要求", []⟩
theorem rule_635aa00eeb3c_22 (e : Evidence) :
    review check_635aa00eeb3c_22 e = .unmet ↔ gap check_635aa00eeb3c_22 e :=
  gap_iff check_635aa00eeb3c_22 e
example : tests check_635aa00eeb3c_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第十五条（节选）　村庄设计应当符合村庄规划和有关保护规划，
规划方案核对
-/
def check_bdb1d17e94fa_15 : Rule := ⟨.planning, "村庄设计", "符合", "村庄规划和有关保护规划", []⟩
theorem rule_bdb1d17e94fa_15 (e : Evidence) :
    review check_bdb1d17e94fa_15 e = .unmet ↔ gap check_bdb1d17e94fa_15 e :=
  gap_iff check_bdb1d17e94fa_15 e
example : tests check_bdb1d17e94fa_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十九条（节选）　农村住房建设应当符合村庄规划，
规划方案核对
-/
def check_bdb1d17e94fa_29 : Rule := ⟨.planning, "农村住房建设", "符合", "村庄规划", []⟩
theorem rule_bdb1d17e94fa_29 (e : Evidence) :
    review check_bdb1d17e94fa_29 e = .unmet ↔ gap check_bdb1d17e94fa_29 e :=
  gap_iff check_bdb1d17e94fa_29 e
example : tests check_bdb1d17e94fa_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第三条（节选）　浙东唐诗之路文化资源的保护和利用，应当遵循科学保护、合理利用、守正创新、区域协同、共建共享的原则。
并列原则核对
-/
def check_4f57cfc90048_3 : Rule := ⟨.principles, "浙东唐诗之路文化资源的保护和利用，", "遵循", "科学保护", ["合理利用", "守正创新", "区域协同", "共建共享"]⟩
theorem rule_4f57cfc90048_3 (e : Evidence) :
    review check_4f57cfc90048_3 e = .unmet ↔ gap check_4f57cfc90048_3 e :=
  gap_iff check_4f57cfc90048_3 e
example : tests check_4f57cfc90048_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第十四条（节选）　管理规约的内容及其表决程序应当符合法律法规规定，
规定要求核对
-/
def check_c234ef54cf3c_14 : Rule := ⟨.provisions, "管理规约的内容及其表决程序", "符合", "法律法规规定", []⟩
theorem rule_c234ef54cf3c_14 (e : Evidence) :
    review check_c234ef54cf3c_14 e = .unmet ↔ gap check_c234ef54cf3c_14 e :=
  gap_iff check_c234ef54cf3c_14 e
example : tests check_c234ef54cf3c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四十五条（节选）　既有住宅加装电梯应当符合规划、建设、特种设备、消防等方面的法律法规、安全技术规范以及标准要求。
规定要求核对
-/
def check_c234ef54cf3c_45 : Rule := ⟨.provisions, "既有住宅加装电梯", "符合", "规划、建设、特种设备、消防等方面的法律法规、安全技术规范以及标准要求", []⟩
theorem rule_c234ef54cf3c_45 (e : Evidence) :
    review check_c234ef54cf3c_45 e = .unmet ↔ gap check_c234ef54cf3c_45 e :=
  gap_iff check_c234ef54cf3c_45 e
example : tests check_c234ef54cf3c_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
