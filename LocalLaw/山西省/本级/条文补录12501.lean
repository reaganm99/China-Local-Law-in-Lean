import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第三十九条（节选）　乡镇人民代表大会主席、副主席的乡镇人民代表大会代表职务被罢免的，其主席、副主席的职务相应撤销；乡镇人民代表大会主席、副主席辞去代表职务的请求被接受或者因为其他情形被终止代表资格的，其主席、副主席的职务相应终止。
两处明示条件及对应事项核对
-/
def check_adb3eff7335a_39 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的乡镇人民代表大会代表职务被罢免的", "其主席、副主席的职务相应撤销", "乡镇人民代表大会主席、副主席辞去代表职务的请求被接受或者因为其他情形被终止代表资格的", "其主席、副主席的职务相应终止", .independent⟩
theorem rule_adb3eff7335a_39 (e : Evidence) :
    ((review check_adb3eff7335a_39 e).1 = .refer check_adb3eff7335a_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_adb3eff7335a_39.first = .yes) ∧
    ((review check_adb3eff7335a_39 e).2 = .refer check_adb3eff7335a_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_adb3eff7335a_39.second = .yes ∧ additional check_adb3eff7335a_39 e = .yes) :=
  review_iff check_adb3eff7335a_39 e
set_option maxRecDepth 4096 in
example : tests check_adb3eff7335a_39 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第二十六条（节选）　征收住宅房屋，被征收人选择货币补偿和产权调换现房安置的，房屋征收部门支付一次搬迁补助费；选择产权调换期房安置的，支付两次搬迁补助费。
两处明示条件及对应事项核对
-/
def check_26b4a3b2de48_26 : Rule :=
  ⟨"征收住宅房屋，被征收人选择货币补偿和产权调换现房安置的", "房屋征收部门支付一次搬迁补助费", "选择产权调换期房安置的", "支付两次搬迁补助费", .independent⟩
theorem rule_26b4a3b2de48_26 (e : Evidence) :
    ((review check_26b4a3b2de48_26 e).1 = .refer check_26b4a3b2de48_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_26b4a3b2de48_26.first = .yes) ∧
    ((review check_26b4a3b2de48_26 e).2 = .refer check_26b4a3b2de48_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_26b4a3b2de48_26.second = .yes ∧ additional check_26b4a3b2de48_26 e = .yes) :=
  review_iff check_26b4a3b2de48_26 e
set_option maxRecDepth 4096 in
example : tests check_26b4a3b2de48_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第十三条（节选）　确定责任区时，所有权人、管理人、使用人之间约定管理责任的，由约定的责任人负责；范围和权属划分不清或者有争议的，由具有管辖权的城市、县人民政府予以确定。
两处明示条件及对应事项核对
-/
def check_6a364033d690_13 : Rule :=
  ⟨"确定责任区时，所有权人、管理人、使用人之间约定管理责任的", "由约定的责任人负责", "范围和权属划分不清或者有争议的", "由具有管辖权的城市、县人民政府予以确定", .independent⟩
theorem rule_6a364033d690_13 (e : Evidence) :
    ((review check_6a364033d690_13 e).1 = .refer check_6a364033d690_13.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6a364033d690_13.first = .yes) ∧
    ((review check_6a364033d690_13 e).2 = .refer check_6a364033d690_13.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6a364033d690_13.second = .yes ∧ additional check_6a364033d690_13 e = .yes) :=
  review_iff check_6a364033d690_13 e
set_option maxRecDepth 4096 in
example : tests check_6a364033d690_13 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第四十三条（节选）　违反本办法规定，有关部门对老年人的合法权益受到侵害查处不力的，同级人民政府负责老龄工作的机构有权督促；情节严重的，由同级人民政府予以通报，并对主管人员和直接责任人员给予处分。
程度条件与前段情形分开核对
-/
def check_d192356ce639_43 : Rule :=
  ⟨"违反本办法规定，有关部门对老年人的合法权益受到侵害查处不力的", "同级人民政府负责老龄工作的机构有权督促", "情节严重的", "由同级人民政府予以通报，并对主管人员和直接责任人员给予处分", .degree⟩
theorem rule_d192356ce639_43 (e : Evidence) :
    ((review check_d192356ce639_43 e).1 = .refer check_d192356ce639_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d192356ce639_43.first = .yes) ∧
    ((review check_d192356ce639_43 e).2 = .refer check_d192356ce639_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d192356ce639_43.second = .yes ∧ additional check_d192356ce639_43 e = .yes) :=
  review_iff check_d192356ce639_43 e
set_option maxRecDepth 4096 in
example : tests check_d192356ce639_43 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第三十六条（节选）　违反本条例规定，广播、电视、报刊、网络服务提供者、电信运营商未对个人求助者求助信息的真实性进行核实或者为个人求助者开展公开募捐并代为接受捐赠的，由其主管部门予以警告，责令限期改正；逾期不改正的，予以通报批评。
后续条件和初始情形分开核对
-/
def check_62dfd32adbe0_36 : Rule :=
  ⟨"违反本条例规定，广播、电视、报刊、网络服务提供者、电信运营商未对个人求助者求助信息的真实性进行核实或者为个人求助者开展公开募捐并代为接受捐赠的", "由其主管部门予以警告，责令限期改正", "逾期不改正的", "予以通报批评", .later⟩
theorem rule_62dfd32adbe0_36 (e : Evidence) :
    ((review check_62dfd32adbe0_36 e).1 = .refer check_62dfd32adbe0_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_62dfd32adbe0_36.first = .yes) ∧
    ((review check_62dfd32adbe0_36 e).2 = .refer check_62dfd32adbe0_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_62dfd32adbe0_36.second = .yes ∧ additional check_62dfd32adbe0_36 e = .yes) :=
  review_iff check_62dfd32adbe0_36 e
set_option maxRecDepth 4096 in
example : tests check_62dfd32adbe0_36 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第十六条（节选）　对于部门发生变更的，按照业务归属原则，证照的历史数据归集到现业务所属部门；因部门变更导致证照的历史数据无法加盖原部门电子印章的，加盖现证照归属部门的电子印章。
两处明示条件及对应事项核对
-/
def check_85f02f3fc469_16 : Rule :=
  ⟨"对于部门发生变更的", "按照业务归属原则，证照的历史数据归集到现业务所属部门", "因部门变更导致证照的历史数据无法加盖原部门电子印章的", "加盖现证照归属部门的电子印章", .independent⟩
theorem rule_85f02f3fc469_16 (e : Evidence) :
    ((review check_85f02f3fc469_16 e).1 = .refer check_85f02f3fc469_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_85f02f3fc469_16.first = .yes) ∧
    ((review check_85f02f3fc469_16 e).2 = .refer check_85f02f3fc469_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_85f02f3fc469_16.second = .yes ∧ additional check_85f02f3fc469_16 e = .yes) :=
  review_iff check_85f02f3fc469_16 e
set_option maxRecDepth 4096 in
example : tests check_85f02f3fc469_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
