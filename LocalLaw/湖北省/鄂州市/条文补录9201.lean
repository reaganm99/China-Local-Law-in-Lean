import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第四十二条（节选）　本条例所称非公共载体，是指企业法人、社会团体、其他组织、个人和集体经济组织所有或者具有使用权的载体；
术语与末尾属类同一对象核对
-/
def check_4cf09c1a358b_42 : Rule :=
  ⟨"非公共载体", "企业法人、社会团体、其他组织、个人和集体经济组织所有或者具有使用权", "载体", none⟩
theorem rule_4cf09c1a358b_42 (e : Evidence) :
    positive (review check_4cf09c1a358b_42 e) ↔ confirmed check_4cf09c1a358b_42 e :=
  positive_iff check_4cf09c1a358b_42 e
example : tests check_4cf09c1a358b_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第三条（节选）　本条例所称现代物流业是指通过现代经营管理方式，应用先进技术设备，连接生产与消费，高度集成并融合运输、仓储、分拨、配送、信息等服务功能，为用户提供多功能、一体化综合性服务的复合型产业。
术语与末尾属类同一对象核对
-/
def check_f56d63836b01_3 : Rule :=
  ⟨"现代物流业", "通过现代经营管理方式，应用先进技术设备，连接生产与消费，高度集成并融合运输、仓储、分拨、配送、信息等服务功能，为用户提供多功能、一体化综合性服务", "复合型产业", none⟩
theorem rule_f56d63836b01_3 (e : Evidence) :
    positive (review check_f56d63836b01_3 e) ↔ confirmed check_f56d63836b01_3 e :=
  positive_iff check_f56d63836b01_3 e
example : tests check_f56d63836b01_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
