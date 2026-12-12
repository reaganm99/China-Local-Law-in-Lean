import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第十条（节选）　农村人居环境卫生的基础设施建设应当符合国家、省相关标准和技术规范。
标准规范核对
-/
def check_82cd2ca53bbc_10 : Rule := ⟨.technical, "农村人居环境卫生的基础设施建设", "符合", "国家、省相关标准和技术规范", []⟩
theorem rule_82cd2ca53bbc_10 (e : Evidence) :
    review check_82cd2ca53bbc_10 e = .unmet ↔ gap check_82cd2ca53bbc_10 e :=
  gap_iff check_82cd2ca53bbc_10 e
example : tests check_82cd2ca53bbc_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用和协同保护的原则，
并列原则核对
-/
def check_8b0888674abe_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用和协同保护"]⟩
theorem rule_8b0888674abe_3 (e : Evidence) :
    review check_8b0888674abe_3 e = .unmet ↔ gap check_8b0888674abe_3 e :=
  gap_iff check_8b0888674abe_3 e
example : tests check_8b0888674abe_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文节选
第七条（节选）　非居民用户的室内温度应当符合设计规范标准。
标准规范核对
-/
def check_1231b0edbeaa_7 : Rule := ⟨.technical, "非居民用户的室内温度", "符合", "设计规范标准", []⟩
theorem rule_1231b0edbeaa_7 (e : Evidence) :
    review check_1231b0edbeaa_7 e = .unmet ↔ gap check_1231b0edbeaa_7 e :=
  gap_iff check_1231b0edbeaa_7 e
example : tests check_1231b0edbeaa_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第三条（节选）　祭祀管理工作应当坚持教育引导、源头治理、疏堵结合、绿色文明的原则，
并列原则核对
-/
def check_c876273e193c_3 : Rule := ⟨.principles, "祭祀管理工作", "坚持", "教育引导", ["源头治理", "疏堵结合", "绿色文明"]⟩
theorem rule_c876273e193c_3 (e : Evidence) :
    review check_c876273e193c_3 e = .unmet ↔ gap check_c876273e193c_3 e :=
  gap_iff check_c876273e193c_3 e
example : tests check_c876273e193c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第三条（节选）　河道管理应当遵循统筹规划、保护优先、区域协同、综合治理、合理利用、绿色发展的原则。
并列原则核对
-/
def check_b1c99735ff53_3 : Rule := ⟨.principles, "河道管理", "遵循", "统筹规划", ["保护优先", "区域协同", "综合治理", "合理利用", "绿色发展"]⟩
theorem rule_b1c99735ff53_3 (e : Evidence) :
    review check_b1c99735ff53_3 e = .unmet ↔ gap check_b1c99735ff53_3 e :=
  gap_iff check_b1c99735ff53_3 e
example : tests check_b1c99735ff53_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第三条（节选）　饮用水水源保护应当遵循保护优先、防治结合、科学规划、综合治理、权责统一、确保安全的原则。
并列原则核对
-/
def check_3fd96715f185_3 : Rule := ⟨.principles, "饮用水水源保护", "遵循", "保护优先", ["防治结合", "科学规划", "综合治理", "权责统一", "确保安全"]⟩
theorem rule_3fd96715f185_3 (e : Evidence) :
    review check_3fd96715f185_3 e = .unmet ↔ gap check_3fd96715f185_3 e :=
  gap_iff check_3fd96715f185_3 e
example : tests check_3fd96715f185_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
