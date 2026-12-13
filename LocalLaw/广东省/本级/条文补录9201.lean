import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第八十条（节选）　本条例所称新车，是指新生产尚未办理注册登记的汽车。
术语与末尾属类同一对象核对
-/
def check_2365ca7868c5_80 : Rule :=
  ⟨"新车", "新生产尚未办理注册登记", "汽车", none⟩
theorem rule_2365ca7868c5_80 (e : Evidence) :
    positive (review check_2365ca7868c5_80 e) ↔ confirmed check_2365ca7868c5_80 e :=
  positive_iff check_2365ca7868c5_80 e
example : tests check_2365ca7868c5_80 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二条（节选）　本办法所称台湾同胞投资是指台湾地区的公司、企业以及其他经济组织或者个人作为投资者在本省的投资。
术语与末尾属类同一对象核对
-/
def check_96c1fcec6903_2 : Rule :=
  ⟨"台湾同胞投资", "台湾地区的公司、企业以及其他经济组织或者个人作为投资者在本省", "投资", none⟩
theorem rule_96c1fcec6903_2 (e : Evidence) :
    positive (review check_96c1fcec6903_2 e) ↔ confirmed check_96c1fcec6903_2 e :=
  positive_iff check_96c1fcec6903_2 e
example : tests check_96c1fcec6903_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第六十条（节选）　（一）计量校准，是指在规定条件下，为确定测量仪器或测量系统所指示的量值，或实物量具或参考物质所代表的量值，与对应的由标准所复现的量值之间关系的一组操作。
分项释义同一对象核对
-/
def check_ee598fe0c04e_60 : Rule :=
  ⟨"计量校准", "在规定条件下，为确定测量仪器或测量系统所指示的量值，或实物量具或参考物质所代表的量值，与对应的由标准所复现的量值之间关系", "一组操作", none⟩
theorem rule_ee598fe0c04e_60 (e : Evidence) :
    positive (review check_ee598fe0c04e_60 e) ↔ confirmed check_ee598fe0c04e_60 e :=
  positive_iff check_ee598fe0c04e_60 e
example : tests check_ee598fe0c04e_60 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第六十四条（节选）　（一）东江流域是指从广东省龙川县合河坝至出海口的东江干流及其全部支流在广东省境内的集雨面积；
分项释义同一对象核对
-/
def check_fa0ffd2b5a0f_64 : Rule :=
  ⟨"东江流域", "从广东省龙川县合河坝至出海口的东江干流及其全部支流在广东省境内", "集雨面积", none⟩
theorem rule_fa0ffd2b5a0f_64 (e : Evidence) :
    positive (review check_fa0ffd2b5a0f_64 e) ↔ confirmed check_fa0ffd2b5a0f_64 e :=
  positive_iff check_fa0ffd2b5a0f_64 e
example : tests check_fa0ffd2b5a0f_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二条（节选）　本条例所称河湖长制，是指在行政区域设立总河长，在河湖设立河长湖长，领导、组织、协调水资源保护、水安全保障、水污染防治、水环境治理、水生态修复、水域岸线空间管控和执法监管等河湖管理保护和合理利用的工作机制。
术语与末尾属类同一对象核对
-/
def check_acca8ae37184_2 : Rule :=
  ⟨"河湖长制", "在行政区域设立总河长，在河湖设立河长湖长，领导、组织、协调水资源保护、水安全保障、水污染防治、水环境治理、水生态修复、水域岸线空间管控和执法监管等河湖管理保护和合理利用", "工作机制", none⟩
theorem rule_acca8ae37184_2 (e : Evidence) :
    positive (review check_acca8ae37184_2 e) ↔ confirmed check_acca8ae37184_2 e :=
  positive_iff check_acca8ae37184_2 e
example : tests check_acca8ae37184_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第四十三条（节选）　（二）渔业船舶，是指依法登记，从事渔业生产的船舶以及为渔业生产服务的船舶。
分项释义同一对象核对
-/
def check_1f04223f90c3_43 : Rule :=
  ⟨"渔业船舶", "依法登记，从事渔业生产的船舶以及为渔业生产服务", "船舶", none⟩
theorem rule_1f04223f90c3_43 (e : Evidence) :
    positive (review check_1f04223f90c3_43 e) ↔ confirmed check_1f04223f90c3_43 e :=
  positive_iff check_1f04223f90c3_43 e
example : tests check_1f04223f90c3_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第五十七条（节选）　（一）用能单位，是指企事业单位、机关、社会团体等使用能源的单位。
分项释义同一对象核对
-/
def check_50409fafc431_57 : Rule :=
  ⟨"用能单位", "企事业单位、机关、社会团体等使用能源", "单位", none⟩
theorem rule_50409fafc431_57 (e : Evidence) :
    positive (review check_50409fafc431_57 e) ↔ confirmed check_50409fafc431_57 e :=
  positive_iff check_50409fafc431_57 e
example : tests check_50409fafc431_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第三条（节选）　本条例所称行政事业性收费，是指国家机关、事业单位和法律、法规授权的组织（以下统称收费单位）根据法律法规等有关规定，依照规定程序批准，在实施社会公共管理、提供特定公共服务过程中，向特定对象收取的费用。
术语与末尾属类同一对象核对
-/
def check_89d8cbfbea7f_3 : Rule :=
  ⟨"行政事业性收费", "国家机关、事业单位和法律、法规授权的组织（以下统称收费单位）根据法律法规等有关规定，依照规定程序批准，在实施社会公共管理、提供特定公共服务过程中，向特定对象收取", "费用", none⟩
theorem rule_89d8cbfbea7f_3 (e : Evidence) :
    positive (review check_89d8cbfbea7f_3 e) ↔ confirmed check_89d8cbfbea7f_3 e :=
  positive_iff check_89d8cbfbea7f_3 e
example : tests check_89d8cbfbea7f_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
