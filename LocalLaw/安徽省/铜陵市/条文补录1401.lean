import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第四条（节选）　工业遗产的保护与利用，应当遵循科学规划、属地管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_6215f8bd69db_4 : Rule := ⟨.principles, "工业遗产的保护与利用，", "遵循", "科学规划", ["属地管理", "有效保护", "合理利用"]⟩
theorem rule_6215f8bd69db_4 (e : Evidence) :
    review check_6215f8bd69db_4 e = .unmet ↔ gap check_6215f8bd69db_4 e :=
  gap_iff check_6215f8bd69db_4 e
example : tests check_6215f8bd69db_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第四条（节选）　扬尘污染防治应当遵循源头预防、分类施策、综合治理、损害担责的原则，
并列原则核对
-/
def check_94eb813a40e6_4 : Rule := ⟨.principles, "扬尘污染防治", "遵循", "源头预防", ["分类施策", "综合治理", "损害担责"]⟩
theorem rule_94eb813a40e6_4 (e : Evidence) :
    review check_94eb813a40e6_4 e = .unmet ↔ gap check_94eb813a40e6_4 e :=
  gap_iff check_94eb813a40e6_4 e
example : tests check_94eb813a40e6_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第三条（节选）　既有多层住宅加装电梯应当遵循党建引领、政府推动、协商自愿、便民安全、示范带动、稳步实施的原则。
并列原则核对
-/
def check_39a349172ede_3 : Rule := ⟨.principles, "既有多层住宅加装电梯", "遵循", "党建引领", ["政府推动", "协商自愿", "便民安全", "示范带动", "稳步实施"]⟩
theorem rule_39a349172ede_3 (e : Evidence) :
    review check_39a349172ede_3 e = .unmet ↔ gap check_39a349172ede_3 e :=
  gap_iff check_39a349172ede_3 e
example : tests check_39a349172ede_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第十一条（节选）　在本市销售机动车和非道路移动机械用的燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂应当符合国家标准。
标准规范核对
-/
def check_d9ed3b481b33_11 : Rule := ⟨.technical, "在本市销售机动车和非道路移动机械用的燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂", "符合", "国家标准", []⟩
theorem rule_d9ed3b481b33_11 (e : Evidence) :
    review check_d9ed3b481b33_11 e = .unmet ↔ gap check_d9ed3b481b33_11 e :=
  gap_iff check_d9ed3b481b33_11 e
example : tests check_d9ed3b481b33_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
