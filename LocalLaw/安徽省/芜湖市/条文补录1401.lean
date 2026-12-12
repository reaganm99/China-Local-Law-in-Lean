import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第十二条（节选）　绿化工程的设计、施工、监理等活动，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_f4b7ae0af577_12 : Rule := ⟨.provisions, "绿化工程的设计、施工、监理等活动，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_f4b7ae0af577_12 (e : Evidence) :
    review check_f4b7ae0af577_12 e = .unmet ↔ gap check_f4b7ae0af577_12 e :=
  gap_iff check_f4b7ae0af577_12 e
example : tests check_f4b7ae0af577_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第四条（节选）　瓶装燃气工作应当坚持确保安全、强化监管、规范服务、方便用户的原则。
并列原则核对
-/
def check_ad0bf28ba75d_4 : Rule := ⟨.principles, "瓶装燃气工作", "坚持", "确保安全", ["强化监管", "规范服务", "方便用户"]⟩
theorem rule_ad0bf28ba75d_4 (e : Evidence) :
    review check_ad0bf28ba75d_4 e = .unmet ↔ gap check_ad0bf28ba75d_4 e :=
  gap_iff check_ad0bf28ba75d_4 e
example : tests check_ad0bf28ba75d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第十二条（节选）　在电梯内安装视频监控设施，应当符合公共安全视频管理的相关规定。
规定要求核对
-/
def check_6ff06faa899d_12 : Rule := ⟨.provisions, "在电梯内安装视频监控设施，", "符合", "公共安全视频管理的相关规定", []⟩
theorem rule_6ff06faa899d_12 (e : Evidence) :
    review check_6ff06faa899d_12 e = .unmet ↔ gap check_6ff06faa899d_12 e :=
  gap_iff check_6ff06faa899d_12 e
example : tests check_6ff06faa899d_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
