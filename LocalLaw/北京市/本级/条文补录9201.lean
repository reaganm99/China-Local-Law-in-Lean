import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第七十八条（节选）　本办法所称重点支出，是指市人民政府确定的全市年度重点工作或者重点事项在市级支出预算中的财力安排。
术语与末尾属类同一对象核对
-/
def check_c1a93b6a9d2c_78 : Rule :=
  ⟨"重点支出", "市人民政府确定的全市年度重点工作或者重点事项在市级支出预算中", "财力安排", none⟩
theorem rule_c1a93b6a9d2c_78 (e : Evidence) :
    positive (review check_c1a93b6a9d2c_78 e) ↔ confirmed check_c1a93b6a9d2c_78 e :=
  positive_iff check_c1a93b6a9d2c_78 e
example : tests check_c1a93b6a9d2c_78 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第十二条（节选）　（二）新建方式是指合作社及其社员共同投资，并可吸纳其他投资设立的股份合作企业。
分项释义同一对象核对
-/
def check_60370634f57d_12 : Rule :=
  ⟨"新建方式", "合作社及其社员共同投资，并可吸纳其他投资设立", "股份合作企业", none⟩
theorem rule_60370634f57d_12 (e : Evidence) :
    positive (review check_60370634f57d_12 e) ↔ confirmed check_60370634f57d_12 e :=
  positive_iff check_60370634f57d_12 e
example : tests check_60370634f57d_12 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第三条（节选）　本条例所称集体合同，是指职工一方与用人单位，通过选派代表进行集体协商，就劳动报酬、工作时间、休息休假、劳动安全卫生、职业培训、保险福利等事项签订的书面协议。
术语与末尾属类同一对象核对
-/
def check_6c4a53bd9021_3 : Rule :=
  ⟨"集体合同", "职工一方与用人单位，通过选派代表进行集体协商，就劳动报酬、工作时间、休息休假、劳动安全卫生、职业培训、保险福利等事项签订", "书面协议", none⟩
theorem rule_6c4a53bd9021_3 (e : Evidence) :
    positive (review check_6c4a53bd9021_3 e) ↔ confirmed check_6c4a53bd9021_3 e :=
  positive_iff check_6c4a53bd9021_3 e
example : tests check_6c4a53bd9021_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
