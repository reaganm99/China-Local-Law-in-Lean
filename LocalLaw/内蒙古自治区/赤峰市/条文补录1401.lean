import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十三条（节选）　小米收储、运输、加工以及使用的相关容器、设备、防腐剂、添加剂、包装材料等，应当符合法律、法规有关食品安全的规定和有关强制性标准。
标准规范核对
-/
def check_d2e50ce4c58f_13 : Rule := ⟨.technical, "小米收储、运输、加工以及使用的相关容器、设备、防腐剂、添加剂、包装材料等，", "符合", "法律、法规有关食品安全的规定和有关强制性标准", []⟩
theorem rule_d2e50ce4c58f_13 (e : Evidence) :
    review check_d2e50ce4c58f_13 e = .unmet ↔ gap check_d2e50ce4c58f_13 e :=
  gap_iff check_d2e50ce4c58f_13 e
example : tests check_d2e50ce4c58f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第二十三条（节选）　农村牧区生活污水实行集中处理的，出水水质应当符合国家和自治区规定的排放标准。
标准规范核对
-/
def check_8447f03c27c9_23 : Rule := ⟨.technical, "农村牧区生活污水实行集中处理的，出水水质", "符合", "国家和自治区规定的排放标准", []⟩
theorem rule_8447f03c27c9_23 (e : Evidence) :
    review check_8447f03c27c9_23 e = .unmet ↔ gap check_8447f03c27c9_23 e :=
  gap_iff check_8447f03c27c9_23 e
example : tests check_8447f03c27c9_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第三十条（节选）　测温方法应当执行国家和自治区有关规定。
规定要求核对
-/
def check_8cfeb20a30c7_30 : Rule := ⟨.provisions, "测温方法", "执行", "国家和自治区有关规定", []⟩
theorem rule_8cfeb20a30c7_30 (e : Evidence) :
    review check_8cfeb20a30c7_30 e = .unmet ↔ gap check_8cfeb20a30c7_30 e :=
  gap_iff check_8cfeb20a30c7_30 e
example : tests check_8cfeb20a30c7_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第四条（节选）　电动车管理应当遵循依法管理、方便群众的原则，
并列原则核对
-/
def check_0519e3739ad1_4 : Rule := ⟨.principles, "电动车管理", "遵循", "依法管理", ["方便群众"]⟩
theorem rule_0519e3739ad1_4 (e : Evidence) :
    review check_0519e3739ad1_4 e = .unmet ↔ gap check_0519e3739ad1_4 e :=
  gap_iff check_0519e3739ad1_4 e
example : tests check_0519e3739ad1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第二十二条（节选）　遗址博物馆的设立应当坚持科学定位、突出特色、多样展示、发挥功能的原则。
并列原则核对
-/
def check_5bf3dd6a2f04_22 : Rule := ⟨.principles, "遗址博物馆的设立", "坚持", "科学定位", ["突出特色", "多样展示", "发挥功能"]⟩
theorem rule_5bf3dd6a2f04_22 (e : Evidence) :
    review check_5bf3dd6a2f04_22 e = .unmet ↔ gap check_5bf3dd6a2f04_22 e :=
  gap_iff check_5bf3dd6a2f04_22 e
example : tests check_5bf3dd6a2f04_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
