import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第二条（节选）　本条例所称住房公积金，是指国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工缴存的长期住房储金。
术语与末尾属类同一对象核对
-/
def check_6ea5e7686920_2 : Rule :=
  ⟨"住房公积金", "国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工缴存", "长期住房储金", none⟩
theorem rule_6ea5e7686920_2 (e : Evidence) :
    positive (review check_6ea5e7686920_2 e) ↔ confirmed check_6ea5e7686920_2 e :=
  positive_iff check_6ea5e7686920_2 e
example : tests check_6ea5e7686920_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三条（节选）　本条例所称城建档案，是指在城市规划、建设、管理活动中直接形成的对国家和社会具有保存价值的文字、图纸、图表、声像等纸质、电子文件和其他载体形式的历史记录。
术语与末尾属类同一对象核对
-/
def check_0567c9cbefc0_3 : Rule :=
  ⟨"城建档案", "在城市规划、建设、管理活动中直接形成的对国家和社会具有保存价值的文字、图纸、图表、声像等纸质、电子文件和其他载体形式", "历史记录", none⟩
theorem rule_0567c9cbefc0_3 (e : Evidence) :
    positive (review check_0567c9cbefc0_3 e) ↔ confirmed check_0567c9cbefc0_3 e :=
  positive_iff check_0567c9cbefc0_3 e
example : tests check_0567c9cbefc0_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第二条（节选）　本条例所称工业热力，是指热源企业以热水和蒸汽为热媒，通过管网输配，为工业生产提供的热能。
术语与末尾属类同一对象核对
-/
def check_e37fe7aefd50_2 : Rule :=
  ⟨"工业热力", "热源企业以热水和蒸汽为热媒，通过管网输配，为工业生产提供", "热能", none⟩
theorem rule_e37fe7aefd50_2 (e : Evidence) :
    positive (review check_e37fe7aefd50_2 e) ↔ confirmed check_e37fe7aefd50_2 e :=
  positive_iff check_e37fe7aefd50_2 e
example : tests check_e37fe7aefd50_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第三条（节选）　本条例所称工会劳动法律监督，是指各级工会依法对劳动法律、法规执行情况进行的有组织的群众监督。
术语与末尾属类同一对象核对
-/
def check_fe5935cf430c_3 : Rule :=
  ⟨"工会劳动法律监督", "各级工会依法对劳动法律、法规执行情况进行的有组织", "群众监督", none⟩
theorem rule_fe5935cf430c_3 (e : Evidence) :
    positive (review check_fe5935cf430c_3 e) ↔ confirmed check_fe5935cf430c_3 e :=
  positive_iff check_fe5935cf430c_3 e
example : tests check_fe5935cf430c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第三条（节选）　本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等。
释义及其明列示例核对
-/
def check_0c4013472330_3 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气和人工煤气等"⟩
theorem rule_0c4013472330_3 (e : Evidence) :
    positive (review check_0c4013472330_3 e) ↔ confirmed check_0c4013472330_3 e :=
  positive_iff check_0c4013472330_3 e
example : tests check_0c4013472330_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三条（节选）　本条例所称电梯，是指动力驱动，利用沿刚性导轨运行的箱体或者沿固定线路运行的梯级（踏步），进行升降或者平行运送人、货物的机电设备，包括载人电梯、载货电梯、自动扶梯、自动人行道。
释义及其明列示例核对
-/
def check_14b30ad9922a_3 : Rule :=
  ⟨"电梯", "动力驱动，利用沿刚性导轨运行的箱体或者沿固定线路运行的梯级（踏步），进行升降或者平行运送人、货物", "机电设备", some "载人电梯、载货电梯、自动扶梯、自动人行道"⟩
theorem rule_14b30ad9922a_3 (e : Evidence) :
    positive (review check_14b30ad9922a_3 e) ↔ confirmed check_14b30ad9922a_3 e :=
  positive_iff check_14b30ad9922a_3 e
example : tests check_14b30ad9922a_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称社会信用主体）在社会和经济活动中遵守法定义务或者履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_7964b1f8de6f_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称社会信用主体）在社会和经济活动中遵守法定义务或者履行约定义务", "状态", none⟩
theorem rule_7964b1f8de6f_3 (e : Evidence) :
    positive (review check_7964b1f8de6f_3 e) ↔ confirmed check_7964b1f8de6f_3 e :=
  positive_iff check_7964b1f8de6f_3 e
example : tests check_7964b1f8de6f_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
