import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十三条（节选）　公园内设置水、电、热、燃气、通信等管线和其它市政设施，应当符合公园景观和相关安全规范要求，
规定要求核对
-/
def check_8541475737e4_13 : Rule := ⟨.provisions, "公园内设置水、电、热、燃气、通信等管线和其它市政设施，", "符合", "公园景观和相关安全规范要求", []⟩
theorem rule_8541475737e4_13 (e : Evidence) :
    review check_8541475737e4_13 e = .unmet ↔ gap check_8541475737e4_13 e :=
  gap_iff check_8541475737e4_13 e
example : tests check_8541475737e4_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第三十三条（节选）　建（构）筑物以及城市公园内游乐设施、器材等各类设施，应当符合国家有关技术规范和安全规定。
规定要求核对
-/
def check_8541475737e4_33 : Rule := ⟨.provisions, "建（构）筑物以及城市公园内游乐设施、器材等各类设施，", "符合", "国家有关技术规范和安全规定", []⟩
theorem rule_8541475737e4_33 (e : Evidence) :
    review check_8541475737e4_33 e = .unmet ↔ gap check_8541475737e4_33 e :=
  gap_iff check_8541475737e4_33 e
example : tests check_8541475737e4_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第十二条（节选）　建设工程项目绿地率应当符合国家和省有关标准。
标准规范核对
-/
def check_3394170469fc_12 : Rule := ⟨.technical, "建设工程项目绿地率", "符合", "国家和省有关标准", []⟩
theorem rule_3394170469fc_12 (e : Evidence) :
    review check_3394170469fc_12 e = .unmet ↔ gap check_3394170469fc_12 e :=
  gap_iff check_3394170469fc_12 e
example : tests check_3394170469fc_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第十一条（节选）　殡葬服务场所应当遵守国家和省有关殡葬管理规定。
规定要求核对
-/
def check_5e45bb5eadd5_11 : Rule := ⟨.provisions, "殡葬服务场所", "遵守", "国家和省有关殡葬管理规定", []⟩
theorem rule_5e45bb5eadd5_11 (e : Evidence) :
    review check_5e45bb5eadd5_11 e = .unmet ↔ gap check_5e45bb5eadd5_11 e :=
  gap_iff check_5e45bb5eadd5_11 e
example : tests check_5e45bb5eadd5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第十四条（节选）　煤矸石堆场的生态保护与修复，应当符合矿山生态环境保护与恢复治理技术规范。
标准规范核对
-/
def check_2a112754cd8e_14 : Rule := ⟨.technical, "煤矸石堆场的生态保护与修复，", "符合", "矿山生态环境保护与恢复治理技术规范", []⟩
theorem rule_2a112754cd8e_14 (e : Evidence) :
    review check_2a112754cd8e_14 e = .unmet ↔ gap check_2a112754cd8e_14 e :=
  gap_iff check_2a112754cd8e_14 e
example : tests check_2a112754cd8e_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十一条（节选）　美丽乡村建设应当符合乡规划、村庄规划，
规划方案核对
-/
def check_e0e6eb9a73f8_11 : Rule := ⟨.planning, "美丽乡村建设", "符合", "乡规划、村庄规划", []⟩
theorem rule_e0e6eb9a73f8_11 (e : Evidence) :
    review check_e0e6eb9a73f8_11 e = .unmet ↔ gap check_e0e6eb9a73f8_11 e :=
  gap_iff check_e0e6eb9a73f8_11 e
example : tests check_e0e6eb9a73f8_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
