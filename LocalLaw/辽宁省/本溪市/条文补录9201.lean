import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第三条（节选）　道路停车泊位，是指市车辆停放管理机构依法在城市机动车道和人行道附道或部分占用人行道上施划的临时停放车辆的位置。
术语与末尾属类同一对象核对
-/
def check_e342a16ff523_3 : Rule :=
  ⟨"道路停车泊位", "市车辆停放管理机构依法在城市机动车道和人行道附道或部分占用人行道上施划的临时停放车辆", "位置", none⟩
theorem rule_e342a16ff523_3 (e : Evidence) :
    positive (review check_e342a16ff523_3 e) ↔ confirmed check_e342a16ff523_3 e :=
  positive_iff check_e342a16ff523_3 e
example : tests check_e342a16ff523_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第四条（节选）　本条例所称绿色矿山是指在矿产资源开发全过程中，实施科学有序的开采，对矿区及周边生态环境扰动控制在可控范围内，实现矿区环境生态化、开采方式科学化、资源利用高效化、企业管理规范化和矿区社区和谐化的矿山。
术语与末尾属类同一对象核对
-/
def check_04824f619835_4 : Rule :=
  ⟨"绿色矿山", "在矿产资源开发全过程中，实施科学有序的开采，对矿区及周边生态环境扰动控制在可控范围内，实现矿区环境生态化、开采方式科学化、资源利用高效化、企业管理规范化和矿区社区和谐化", "矿山", none⟩
theorem rule_04824f619835_4 (e : Evidence) :
    positive (review check_04824f619835_4 e) ↔ confirmed check_04824f619835_4 e :=
  positive_iff check_04824f619835_4 e
example : tests check_04824f619835_4 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二条（节选）　本条例所称观音阁水库饮用水水源，是指位于观音阁水库饮用水水源保护区、准保护区内，用于城乡集中式供水的地表水水源。
术语与末尾属类同一对象核对
-/
def check_ddc9b75de941_2 : Rule :=
  ⟨"观音阁水库饮用水水源", "位于观音阁水库饮用水水源保护区、准保护区内，用于城乡集中式供水", "地表水水源", none⟩
theorem rule_ddc9b75de941_2 (e : Evidence) :
    positive (review check_ddc9b75de941_2 e) ↔ confirmed check_ddc9b75de941_2 e :=
  positive_iff check_ddc9b75de941_2 e
example : tests check_ddc9b75de941_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
