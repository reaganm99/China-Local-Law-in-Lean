import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第三条（节选）　乡村房屋建设应当遵循统筹规划、先批后建、一户一宅、安全适用、保持特色的原则。
并列原则核对
-/
def check_60a7b5b6846c_3 : Rule := ⟨.principles, "乡村房屋建设", "遵循", "统筹规划", ["先批后建", "一户一宅", "安全适用", "保持特色"]⟩
theorem rule_60a7b5b6846c_3 (e : Evidence) :
    review check_60a7b5b6846c_3 e = .unmet ↔ gap check_60a7b5b6846c_3 e :=
  gap_iff check_60a7b5b6846c_3 e
example : tests check_60a7b5b6846c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第七条（节选）　乡村房屋建设选址应当符合乡镇国土空间规划和村庄规划。
规划方案核对
-/
def check_60a7b5b6846c_7 : Rule := ⟨.planning, "乡村房屋建设选址", "符合", "乡镇国土空间规划和村庄规划", []⟩
theorem rule_60a7b5b6846c_7 (e : Evidence) :
    review check_60a7b5b6846c_7 e = .unmet ↔ gap check_60a7b5b6846c_7 e :=
  gap_iff check_60a7b5b6846c_7 e
example : tests check_60a7b5b6846c_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第十五条（节选）　公园和广场内特种设备的经营、使用应当符合有关法律法规的规定。
规定要求核对
-/
def check_d0707bcd21d7_15 : Rule := ⟨.provisions, "公园和广场内特种设备的经营、使用", "符合", "有关法律法规的规定", []⟩
theorem rule_d0707bcd21d7_15 (e : Evidence) :
    review check_d0707bcd21d7_15 e = .unmet ↔ gap check_d0707bcd21d7_15 e :=
  gap_iff check_d0707bcd21d7_15 e
example : tests check_d0707bcd21d7_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第三条（节选）　历史文化名城、名镇、名村的保护应当遵循科学规划、严格保护、依法管理、合理利用的原则。
并列原则核对
-/
def check_a45f5beba1f6_3 : Rule := ⟨.principles, "历史文化名城、名镇、名村的保护", "遵循", "科学规划", ["严格保护", "依法管理", "合理利用"]⟩
theorem rule_a45f5beba1f6_3 (e : Evidence) :
    review check_a45f5beba1f6_3 e = .unmet ↔ gap check_a45f5beba1f6_3 e :=
  gap_iff check_a45f5beba1f6_3 e
example : tests check_a45f5beba1f6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第四条（节选）　农贸市场的建设和管理应当遵循规划先行、规范管理、市场运作的原则，
并列原则核对
-/
def check_24c5a6cae68f_4 : Rule := ⟨.principles, "农贸市场的建设和管理", "遵循", "规划先行", ["规范管理", "市场运作"]⟩
theorem rule_24c5a6cae68f_4 (e : Evidence) :
    review check_24c5a6cae68f_4 e = .unmet ↔ gap check_24c5a6cae68f_4 e :=
  gap_iff check_24c5a6cae68f_4 e
example : tests check_24c5a6cae68f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第十二条（节选）　建（构）筑物应当符合城乡规划和城市容貌标准。
标准规范核对
-/
def check_4d364b380e72_12 : Rule := ⟨.technical, "建（构）筑物", "符合", "城乡规划和城市容貌标准", []⟩
theorem rule_4d364b380e72_12 (e : Evidence) :
    review check_4d364b380e72_12 e = .unmet ↔ gap check_4d364b380e72_12 e :=
  gap_iff check_4d364b380e72_12 e
example : tests check_4d364b380e72_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
