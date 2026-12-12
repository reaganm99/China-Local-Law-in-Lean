import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十条（节选）　在传统村落核心保护范围内进行新建、扩建、修缮建（构）筑物，设置标识、户外广告等活动的，应当符合传统村落保护发展规划要求，
规划方案核对
-/
def check_67f62a34b363_10 : Rule := ⟨.planning, "在传统村落核心保护范围内进行新建、扩建、修缮建（构）筑物，设置标识、户外广告等活动的，", "符合", "传统村落保护发展规划要求", []⟩
theorem rule_67f62a34b363_10 (e : Evidence) :
    review check_67f62a34b363_10 e = .unmet ↔ gap check_67f62a34b363_10 e :=
  gap_iff check_67f62a34b363_10 e
example : tests check_67f62a34b363_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十二条（节选）　英德红茶区域公用品牌持有者应当执行相关管理规范，
标准规范核对
-/
def check_91177504fb57_12 : Rule := ⟨.technical, "英德红茶区域公用品牌持有者", "执行", "相关管理规范", []⟩
theorem rule_91177504fb57_12 (e : Evidence) :
    review check_91177504fb57_12 e = .unmet ↔ gap check_91177504fb57_12 e :=
  gap_iff check_91177504fb57_12 e
example : tests check_91177504fb57_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第二十三条（节选）　城市环境卫生和环境卫生设施，应当符合国家、省规定的城市环境卫生标准。
标准规范核对
-/
def check_e48ce5b602c7_23 : Rule := ⟨.technical, "城市环境卫生和环境卫生设施，", "符合", "国家、省规定的城市环境卫生标准", []⟩
theorem rule_e48ce5b602c7_23 (e : Evidence) :
    review check_e48ce5b602c7_23 e = .unmet ↔ gap check_e48ce5b602c7_23 e :=
  gap_iff check_e48ce5b602c7_23 e
example : tests check_e48ce5b602c7_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
