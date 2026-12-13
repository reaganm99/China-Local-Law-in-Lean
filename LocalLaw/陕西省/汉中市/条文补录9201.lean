import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第三条（节选）　本条例所称物业服务监督，是指市、县（区）人民政府、物业服务监督管理行政主管部门、基层组织、业主、业主委员会等对住宅小区物业服务人按照物业服务合同约定，在物业服务区域内为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等服务进行监督管理的活动。
术语与末尾属类同一对象核对
-/
def check_6e1c84881818_3 : Rule :=
  ⟨"物业服务监督", "市、县（区）人民政府、物业服务监督管理行政主管部门、基层组织、业主、业主委员会等对住宅小区物业服务人按照物业服务合同约定，在物业服务区域内为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等服务进行监督管理", "活动", none⟩
theorem rule_6e1c84881818_3 (e : Evidence) :
    positive (review check_6e1c84881818_3 e) ↔ confirmed check_6e1c84881818_3 e :=
  positive_iff check_6e1c84881818_3 e
example : tests check_6e1c84881818_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第五十四条（节选）　本条例所称汉江干流是指汉江自发源地宁强县嶓冢山至西乡县茶镇新渔坝的河段。
术语与末尾属类同一对象核对
-/
def check_119ab8d99c60_54 : Rule :=
  ⟨"汉江干流", "汉江自发源地宁强县嶓冢山至西乡县茶镇新渔坝", "河段", none⟩
theorem rule_119ab8d99c60_54 (e : Evidence) :
    positive (review check_119ab8d99c60_54 e) ↔ confirmed check_119ab8d99c60_54 e :=
  positive_iff check_119ab8d99c60_54 e
example : tests check_119ab8d99c60_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
