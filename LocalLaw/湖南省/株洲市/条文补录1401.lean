import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文节选
第三条（节选）　公共安全视频图像信息系统的规划、建设、使用和管理应当遵循统筹规划、规范建设、合法使用和保障安全的原则，
并列原则核对
-/
def check_47f443314003_3 : Rule := ⟨.principles, "公共安全视频图像信息系统的规划、建设、使用和管理", "遵循", "统筹规划", ["规范建设", "合法使用和保障安全"]⟩
theorem rule_47f443314003_3 (e : Evidence) :
    review check_47f443314003_3 e = .unmet ↔ gap check_47f443314003_3 e :=
  gap_iff check_47f443314003_3 e
example : tests check_47f443314003_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第十一条（节选）　城市临街建（构）筑物的造型、色调、风格，以及防盗网、遮阳篷、空调外机等附属设施应当符合城市市容规划和容貌标准。
标准规范核对
-/
def check_28ac0bec9152_11 : Rule := ⟨.technical, "城市临街建（构）筑物的造型、色调、风格，以及防盗网、遮阳篷、空调外机等附属设施", "符合", "城市市容规划和容貌标准", []⟩
theorem rule_28ac0bec9152_11 (e : Evidence) :
    review check_28ac0bec9152_11 e = .unmet ↔ gap check_28ac0bec9152_11 e :=
  gap_iff check_28ac0bec9152_11 e
example : tests check_28ac0bec9152_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第十二条（节选）　设置户外广告，应当符合专项规划、技术规范和城市容貌标准。
标准规范核对
-/
def check_28ac0bec9152_12 : Rule := ⟨.technical, "设置户外广告，", "符合", "专项规划、技术规范和城市容貌标准", []⟩
theorem rule_28ac0bec9152_12 (e : Evidence) :
    review check_28ac0bec9152_12 e = .unmet ↔ gap check_28ac0bec9152_12 e :=
  gap_iff check_28ac0bec9152_12 e
example : tests check_28ac0bec9152_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第四条（节选）　工业遗产的保护，应当遵循科学规划、属地管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_3914d4ff0e53_4 : Rule := ⟨.principles, "工业遗产的保护，", "遵循", "科学规划", ["属地管理", "有效保护", "合理利用"]⟩
theorem rule_3914d4ff0e53_4 (e : Evidence) :
    review check_3914d4ff0e53_4 e = .unmet ↔ gap check_3914d4ff0e53_4 e :=
  gap_iff check_3914d4ff0e53_4 e
example : tests check_3914d4ff0e53_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第三十一条（节选）　工业遗产的利用应当符合工业遗产保护专项规划，
规划方案核对
-/
def check_3914d4ff0e53_31 : Rule := ⟨.planning, "工业遗产的利用", "符合", "工业遗产保护专项规划", []⟩
theorem rule_3914d4ff0e53_31 (e : Evidence) :
    review check_3914d4ff0e53_31 e = .unmet ↔ gap check_3914d4ff0e53_31 e :=
  gap_iff check_3914d4ff0e53_31 e
example : tests check_3914d4ff0e53_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十九条（节选）　畜禽养殖户向环境排放经过处理的畜禽养殖废弃物，应当符合《畜禽养殖业污染物排放标准》规定。
规定要求核对
-/
def check_824367abfa9d_19 : Rule := ⟨.provisions, "畜禽养殖户向环境排放经过处理的畜禽养殖废弃物，", "符合", "《畜禽养殖业污染物排放标准》规定", []⟩
theorem rule_824367abfa9d_19 (e : Evidence) :
    review check_824367abfa9d_19 e = .unmet ↔ gap check_824367abfa9d_19 e :=
  gap_iff check_824367abfa9d_19 e
example : tests check_824367abfa9d_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
