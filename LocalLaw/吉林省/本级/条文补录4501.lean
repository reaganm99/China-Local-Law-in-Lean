import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十七条（节选）　县级以上地方人民政府国土资源主管部门会同同级建设、水利、交通、气象等部门依据地质灾害防治规划，拟订年度地质灾害防治方案，报本级人民政府批准后公布。
报批后单项程序核对
-/
def check_2d8205710ad5_17 : Rule := ⟨"县级以上地方人民政府国土资源主管部门会同同级建设、水利、交通、气象等部门依据地质灾害防治规划，拟订年度地质灾害防治方案，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_2d8205710ad5_17 (e : Evidence) : review check_2d8205710ad5_17 e = .met ↔ inOrder check_2d8205710ad5_17 e :=
  ordered_iff check_2d8205710ad5_17 e
example : tests check_2d8205710ad5_17 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二十六条（节选）　水网工程的管理范围和保护范围，按照管理权限由县级以上人民政府水行政主管部门根据有关法律法规和国家、省规定划定，报本级人民政府批准后予以公告。
报批后单项程序核对
-/
def check_c24229e3dc52_26 : Rule := ⟨"水网工程的管理范围和保护范围，按照管理权限由县级以上人民政府水行政主管部门根据有关法律法规和国家、省规定划定，", "报", "本级人民政府", .approval, .announce, none⟩
theorem rule_c24229e3dc52_26 (e : Evidence) : review check_c24229e3dc52_26 e = .met ↔ inOrder check_c24229e3dc52_26 e :=
  ordered_iff check_c24229e3dc52_26 e
example : tests check_c24229e3dc52_26 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第四条（节选）　省人民政府地质矿产主管部门根据国家有关规定，组织有关部门编制全省矿产资源的勘查、开采规划，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_14d6367da2ce_4 : Rule := ⟨"省人民政府地质矿产主管部门根据国家有关规定，组织有关部门编制全省矿产资源的勘查、开采规划，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_14d6367da2ce_4 (e : Evidence) : review check_14d6367da2ce_4 e = .met ↔ inOrder check_14d6367da2ce_4 e :=
  ordered_iff check_14d6367da2ce_4 e
example : tests check_14d6367da2ce_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门会同有关部门，根据本行政区域内耕地质量状况和土地利用总体规划，制定中长期耕地质量保护规划，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_aed8d7f8c4bc_5 : Rule := ⟨"县级以上人民政府农业农村主管部门会同有关部门，根据本行政区域内耕地质量状况和土地利用总体规划，制定中长期耕地质量保护规划，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_aed8d7f8c4bc_5 (e : Evidence) : review check_aed8d7f8c4bc_5 e = .met ↔ inOrder check_aed8d7f8c4bc_5 e :=
  ordered_iff check_aed8d7f8c4bc_5 e
example : tests check_aed8d7f8c4bc_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十二条（节选）　跨市、州的主要江河防御洪水的方案，应按照国家和省防汛指挥机构的要求，由有关市、州人民政府制定，报省人民政府或者其授权的机构批准后施行。
报批后单项程序核对
-/
def check_b7f3355d82a7_12 : Rule := ⟨"跨市、州的主要江河防御洪水的方案，应按照国家和省防汛指挥机构的要求，由有关市、州人民政府制定，", "报", "省人民政府或者其授权的机构", .approval, .commence, none⟩
theorem rule_b7f3355d82a7_12 (e : Evidence) : review check_b7f3355d82a7_12 e = .met ↔ inOrder check_b7f3355d82a7_12 e :=
  ordered_iff check_b7f3355d82a7_12 e
example : tests check_b7f3355d82a7_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第十条（节选）　省人民政府市场监督管理部门根据本条例相关规定，结合食品安全监督抽验和食品安全风险评估结果，制定生产经营目录或者禁止生产经营目录，报省人民政府批准后施行，
报批后单项程序核对
-/
def check_3ca79ad0afe8_10 : Rule := ⟨"省人民政府市场监督管理部门根据本条例相关规定，结合食品安全监督抽验和食品安全风险评估结果，制定生产经营目录或者禁止生产经营目录，", "报", "省人民政府", .approval, .commence, none⟩
theorem rule_3ca79ad0afe8_10 (e : Evidence) : review check_3ca79ad0afe8_10 e = .met ↔ inOrder check_3ca79ad0afe8_10 e :=
  ordered_iff check_3ca79ad0afe8_10 e
example : tests check_3ca79ad0afe8_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第五条（节选）　组织有关部门和通化市、集安市人民政府编制保护规划，报国务院文物行政主管部门审定后公布；
报批后单项程序核对
-/
def check_37f9f0266aea_5 : Rule := ⟨"组织有关部门和通化市、集安市人民政府编制保护规划，", "报", "国务院文物行政主管部门", .decision, .publish, none⟩
theorem rule_37f9f0266aea_5 (e : Evidence) : review check_37f9f0266aea_5 e = .met ↔ inOrder check_37f9f0266aea_5 e :=
  ordered_iff check_37f9f0266aea_5 e
example : tests check_37f9f0266aea_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
