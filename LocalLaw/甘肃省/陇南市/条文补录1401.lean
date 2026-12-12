import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第十四条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当遵循科学规划、保护优先、合理利用、传承发展的原则，
并列原则核对
-/
def check_a64400ca802b_14 : Rule := ⟨.principles, "市、县（区）人民政府住房和城乡建设主管部门", "遵循", "科学规划", ["保护优先", "合理利用", "传承发展"]⟩
theorem rule_a64400ca802b_14 (e : Evidence) :
    review check_a64400ca802b_14 e = .unmet ↔ gap check_a64400ca802b_14 e :=
  gap_iff check_a64400ca802b_14 e
example : tests check_a64400ca802b_14 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十八条（节选）　机动车清洗设施的安装和设置应当符合城市供水、排水和生态环境保护等方面法律、法规的规定，
规定要求核对
-/
def check_f6fb202c9c35_18 : Rule := ⟨.provisions, "机动车清洗设施的安装和设置", "符合", "城市供水、排水和生态环境保护等方面法律、法规的规定", []⟩
theorem rule_f6fb202c9c35_18 (e : Evidence) :
    review check_f6fb202c9c35_18 e = .unmet ↔ gap check_f6fb202c9c35_18 e :=
  gap_iff check_f6fb202c9c35_18 e
example : tests check_f6fb202c9c35_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第二十二条（节选）　城市绿地养护应当符合国家城市容貌相关标准。
标准规范核对
-/
def check_f6fb202c9c35_22 : Rule := ⟨.technical, "城市绿地养护", "符合", "国家城市容貌相关标准", []⟩
theorem rule_f6fb202c9c35_22 (e : Evidence) :
    review check_f6fb202c9c35_22 e = .unmet ↔ gap check_f6fb202c9c35_22 e :=
  gap_iff check_f6fb202c9c35_22 e
example : tests check_f6fb202c9c35_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第三十一条（节选）　物业服务收费应当遵循诚实守信、公平合理、质价相符的原则，
并列原则核对
-/
def check_7c74d41aef51_31 : Rule := ⟨.principles, "物业服务收费", "遵循", "诚实守信", ["公平合理", "质价相符"]⟩
theorem rule_7c74d41aef51_31 (e : Evidence) :
    review check_7c74d41aef51_31 e = .unmet ↔ gap check_7c74d41aef51_31 e :=
  gap_iff check_7c74d41aef51_31 e
example : tests check_7c74d41aef51_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第四条（节选）　饮用水水源地保护应当遵循科学规划、保护优先、城乡统筹、属地管理、分类施策、综合治理、确保安全的原则。
并列原则核对
-/
def check_83f1837a87aa_4 : Rule := ⟨.principles, "饮用水水源地保护", "遵循", "科学规划", ["保护优先", "城乡统筹", "属地管理", "分类施策", "综合治理", "确保安全"]⟩
theorem rule_83f1837a87aa_4 (e : Evidence) :
    review check_83f1837a87aa_4 e = .unmet ↔ gap check_83f1837a87aa_4 e :=
  gap_iff check_83f1837a87aa_4 e
example : tests check_83f1837a87aa_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
