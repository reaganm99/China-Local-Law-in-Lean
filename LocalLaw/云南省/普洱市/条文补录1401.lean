import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第四条（节选）　古茶树资源的保护、管理和开发利用应当遵循保护优先、管理科学、开发利用合理的原则，
并列原则核对
-/
def check_c20b556d0919_4 : Rule := ⟨.principles, "古茶树资源的保护、管理和开发利用", "遵循", "保护优先", ["管理科学", "开发利用合理"]⟩
theorem rule_c20b556d0919_4 (e : Evidence) :
    review check_c20b556d0919_4 e = .unmet ↔ gap check_c20b556d0919_4 e :=
  gap_iff check_c20b556d0919_4 e
example : tests check_c20b556d0919_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第十七条（节选）　古茶树资源的开发与利用，应当符合古茶树资源保护专项规划。
规划方案核对
-/
def check_c20b556d0919_17 : Rule := ⟨.planning, "古茶树资源的开发与利用，", "符合", "古茶树资源保护专项规划", []⟩
theorem rule_c20b556d0919_17 (e : Evidence) :
    review check_c20b556d0919_17 e = .unmet ↔ gap check_c20b556d0919_17 e :=
  gap_iff check_c20b556d0919_17 e
example : tests check_c20b556d0919_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第四条（节选）　文化景观保护、管理工作应当遵循保护优先、科学规划、合理利用、可持续发展的原则。
并列原则核对
-/
def check_a29d372d04ca_4 : Rule := ⟨.principles, "文化景观保护、管理工作", "遵循", "保护优先", ["科学规划", "合理利用", "可持续发展"]⟩
theorem rule_a29d372d04ca_4 (e : Evidence) :
    review check_a29d372d04ca_4 e = .unmet ↔ gap check_a29d372d04ca_4 e :=
  gap_iff check_a29d372d04ca_4 e
example : tests check_a29d372d04ca_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第三条（节选）　河道采砂应当坚持生态优先、科学规划、规范管理、有序开采的原则。
并列原则核对
-/
def check_4f12ed2a15e7_3 : Rule := ⟨.principles, "河道采砂", "坚持", "生态优先", ["科学规划", "规范管理", "有序开采"]⟩
theorem rule_4f12ed2a15e7_3 (e : Evidence) :
    review check_4f12ed2a15e7_3 e = .unmet ↔ gap check_4f12ed2a15e7_3 e :=
  gap_iff check_4f12ed2a15e7_3 e
example : tests check_4f12ed2a15e7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第三条（节选）　茶马古道文化遗产保护和利用应当坚持保护优先、科学规划、属地管理、合理利用、传承发展的原则。
并列原则核对
-/
def check_a6f9c0e63912_3 : Rule := ⟨.principles, "茶马古道文化遗产保护和利用", "坚持", "保护优先", ["科学规划", "属地管理", "合理利用", "传承发展"]⟩
theorem rule_a6f9c0e63912_3 (e : Evidence) :
    review check_a6f9c0e63912_3 e = .unmet ↔ gap check_a6f9c0e63912_3 e :=
  gap_iff check_a6f9c0e63912_3 e
example : tests check_a6f9c0e63912_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
