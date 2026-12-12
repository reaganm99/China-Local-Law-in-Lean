import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第三条（节选）　中小学校、幼儿园规划建设应当坚持政府主导、科学规划、合理布局、统筹建设的原则，
并列原则核对
-/
def check_27540e950a77_3 : Rule := ⟨.principles, "中小学校、幼儿园规划建设", "坚持", "政府主导", ["科学规划", "合理布局", "统筹建设"]⟩
theorem rule_27540e950a77_3 (e : Evidence) :
    review check_27540e950a77_3 e = .unmet ↔ gap check_27540e950a77_3 e :=
  gap_iff check_27540e950a77_3 e
example : tests check_27540e950a77_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第十二条（节选）　公共资源交易活动应当遵守法律、法规规定，
规定要求核对
-/
def check_93f837e9c1b0_12 : Rule := ⟨.provisions, "公共资源交易活动", "遵守", "法律、法规规定", []⟩
theorem rule_93f837e9c1b0_12 (e : Evidence) :
    review check_93f837e9c1b0_12 e = .unmet ↔ gap check_93f837e9c1b0_12 e :=
  gap_iff check_93f837e9c1b0_12 e
example : tests check_93f837e9c1b0_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第五条（节选）　居家社区养老服务设施专项规划编制应当遵循统筹规划、均衡布局、功能优化、便民利民的原则，
并列原则核对
-/
def check_5d1db6630303_5 : Rule := ⟨.principles, "居家社区养老服务设施专项规划编制", "遵循", "统筹规划", ["均衡布局", "功能优化", "便民利民"]⟩
theorem rule_5d1db6630303_5 (e : Evidence) :
    review check_5d1db6630303_5 e = .unmet ↔ gap check_5d1db6630303_5 e :=
  gap_iff check_5d1db6630303_5 e
example : tests check_5d1db6630303_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第三条（节选）　马颊河保护应当坚持科学规划、统一管理、分级负责、防治结合、综合治理的原则。
并列原则核对
-/
def check_64efa20cae60_3 : Rule := ⟨.principles, "马颊河保护", "坚持", "科学规划", ["统一管理", "分级负责", "防治结合", "综合治理"]⟩
theorem rule_64efa20cae60_3 (e : Evidence) :
    review check_64efa20cae60_3 e = .unmet ↔ gap check_64efa20cae60_3 e :=
  gap_iff check_64efa20cae60_3 e
example : tests check_64efa20cae60_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十六条（节选）　在马颊河保护重点区域内从事旅游和其它经营活动，应当符合马颊河保护规划要求，
规划方案核对
-/
def check_64efa20cae60_26 : Rule := ⟨.planning, "在马颊河保护重点区域内从事旅游和其它经营活动，", "符合", "马颊河保护规划要求", []⟩
theorem rule_64efa20cae60_26 (e : Evidence) :
    review check_64efa20cae60_26 e = .unmet ↔ gap check_64efa20cae60_26 e :=
  gap_iff check_64efa20cae60_26 e
example : tests check_64efa20cae60_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
