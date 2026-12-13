import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十五条（节选）　属于海岸线向陆域一侧区域的，依法办理土地使用权登记；属于海岸线向海域一侧区域的，依法办理海域使用权登记。
两处明示条件及对应事项核对
-/
def check_7def60b050f4_25 : Rule :=
  ⟨"属于海岸线向陆域一侧区域的", "依法办理土地使用权登记", "属于海岸线向海域一侧区域的", "依法办理海域使用权登记", .independent⟩
theorem rule_7def60b050f4_25 (e : Evidence) :
    ((review check_7def60b050f4_25 e).1 = .refer check_7def60b050f4_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7def60b050f4_25.first = .yes) ∧
    ((review check_7def60b050f4_25 e).2 = .refer check_7def60b050f4_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7def60b050f4_25.second = .yes ∧ additional check_7def60b050f4_25 e = .yes) :=
  review_iff check_7def60b050f4_25 e
set_option maxRecDepth 4096 in
example : tests check_7def60b050f4_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第五十二条（节选）　违反本条例第十九条规定，全部使用或者部分使用财政资金建设的信息工程未经验收或者验收不合格即正式投入使用的，由市、区信息化主管部门要求限期改正；逾期不改正或者造成严重后果的，由市、区信息化主管部门提请任免机关或者监察机关按照管理权限对负有责任的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_ee33a9bef93f_52 : Rule :=
  ⟨"违反本条例第十九条规定，全部使用或者部分使用财政资金建设的信息工程未经验收或者验收不合格即正式投入使用的", "由市、区信息化主管部门要求限期改正", "逾期不改正或者造成严重后果的", "由市、区信息化主管部门提请任免机关或者监察机关按照管理权限对负有责任的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_ee33a9bef93f_52 (e : Evidence) :
    ((review check_ee33a9bef93f_52 e).1 = .refer check_ee33a9bef93f_52.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee33a9bef93f_52.first = .yes) ∧
    ((review check_ee33a9bef93f_52 e).2 = .refer check_ee33a9bef93f_52.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee33a9bef93f_52.second = .yes ∧ additional check_ee33a9bef93f_52 e = .yes) :=
  review_iff check_ee33a9bef93f_52 e
set_option maxRecDepth 4096 in
example : tests check_ee33a9bef93f_52 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第五十四条（节选）　违反本条例第四十四条第三款、第四款规定，未能准确、完整、无偿、及时地向基础信息资源共享交换平台提供本部门、本单位相关信息，或者超越职能需要使用信息的，由市、区信息化主管部门要求限期改正；逾期不改正或者造成严重后果的，由市、区信息化主管部门提请任免机关或者监察机关按照管理权限对负有责任的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_ee33a9bef93f_54 : Rule :=
  ⟨"违反本条例第四十四条第三款、第四款规定，未能准确、完整、无偿、及时地向基础信息资源共享交换平台提供本部门、本单位相关信息，或者超越职能需要使用信息的", "由市、区信息化主管部门要求限期改正", "逾期不改正或者造成严重后果的", "由市、区信息化主管部门提请任免机关或者监察机关按照管理权限对负有责任的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_ee33a9bef93f_54 (e : Evidence) :
    ((review check_ee33a9bef93f_54 e).1 = .refer check_ee33a9bef93f_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee33a9bef93f_54.first = .yes) ∧
    ((review check_ee33a9bef93f_54 e).2 = .refer check_ee33a9bef93f_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee33a9bef93f_54.second = .yes ∧ additional check_ee33a9bef93f_54 e = .yes) :=
  review_iff check_ee33a9bef93f_54 e
set_option maxRecDepth 4096 in
example : tests check_ee33a9bef93f_54 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第二十八条（节选）　工会组织及其工作人员违反本规定不履行职责的，由同级工会或者上级工会责令改正；情节严重的，依照《中国工会章程》对直接负责的工作人员予以撤换或者罢免。
程度条件与前段情形分开核对
-/
def check_a711f98c7327_28 : Rule :=
  ⟨"工会组织及其工作人员违反本规定不履行职责的", "由同级工会或者上级工会责令改正", "情节严重的", "依照《中国工会章程》对直接负责的工作人员予以撤换或者罢免", .degree⟩
theorem rule_a711f98c7327_28 (e : Evidence) :
    ((review check_a711f98c7327_28 e).1 = .refer check_a711f98c7327_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a711f98c7327_28.first = .yes) ∧
    ((review check_a711f98c7327_28 e).2 = .refer check_a711f98c7327_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a711f98c7327_28.second = .yes ∧ additional check_a711f98c7327_28 e = .yes) :=
  review_iff check_a711f98c7327_28 e
set_option maxRecDepth 4096 in
example : tests check_a711f98c7327_28 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第三十条（节选）　调停员违反本规定第二十三条规定的，由市三方协商会议给予批评教育、责令改正；情节严重的，予以解聘。
程度条件与前段情形分开核对
-/
def check_a711f98c7327_30 : Rule :=
  ⟨"调停员违反本规定第二十三条规定的", "由市三方协商会议给予批评教育、责令改正", "情节严重的", "予以解聘", .degree⟩
theorem rule_a711f98c7327_30 (e : Evidence) :
    ((review check_a711f98c7327_30 e).1 = .refer check_a711f98c7327_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a711f98c7327_30.first = .yes) ∧
    ((review check_a711f98c7327_30 e).2 = .refer check_a711f98c7327_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a711f98c7327_30.second = .yes ∧ additional check_a711f98c7327_30 e = .yes) :=
  review_iff check_a711f98c7327_30 e
set_option maxRecDepth 4096 in
example : tests check_a711f98c7327_30 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第九条（节选）　根据规划要求，城市轨道交通出入口、通风亭等设施需要与周边物业结合建设的，周边物业的所有权人、使用权人应当配合；因结合建设给周边物业所有权人、使用权人利益造成损失的，城市轨道交通经营单位应当依法承担法律责任。
两处明示条件及对应事项核对
-/
def check_bd6d64d17615_9 : Rule :=
  ⟨"根据规划要求，城市轨道交通出入口、通风亭等设施需要与周边物业结合建设的", "周边物业的所有权人、使用权人应当配合", "因结合建设给周边物业所有权人、使用权人利益造成损失的", "城市轨道交通经营单位应当依法承担法律责任", .independent⟩
theorem rule_bd6d64d17615_9 (e : Evidence) :
    ((review check_bd6d64d17615_9 e).1 = .refer check_bd6d64d17615_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bd6d64d17615_9.first = .yes) ∧
    ((review check_bd6d64d17615_9 e).2 = .refer check_bd6d64d17615_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bd6d64d17615_9.second = .yes ∧ additional check_bd6d64d17615_9 e = .yes) :=
  review_iff check_bd6d64d17615_9 e
set_option maxRecDepth 4096 in
example : tests check_bd6d64d17615_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十九条（节选）　工会及其工作人员违反本办法第二十二条第一款规定，未依法处理职工诉求的，由上级工会责令改正；造成严重后果的，依法对直接责任人员进行处置。
两处明示条件及对应事项核对
-/
def check_74b8b6e1b7e0_29 : Rule :=
  ⟨"工会及其工作人员违反本办法第二十二条第一款规定，未依法处理职工诉求的", "由上级工会责令改正", "造成严重后果的", "依法对直接责任人员进行处置", .independent⟩
theorem rule_74b8b6e1b7e0_29 (e : Evidence) :
    ((review check_74b8b6e1b7e0_29 e).1 = .refer check_74b8b6e1b7e0_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_74b8b6e1b7e0_29.first = .yes) ∧
    ((review check_74b8b6e1b7e0_29 e).2 = .refer check_74b8b6e1b7e0_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_74b8b6e1b7e0_29.second = .yes ∧ additional check_74b8b6e1b7e0_29 e = .yes) :=
  review_iff check_74b8b6e1b7e0_29 e
set_option maxRecDepth 4096 in
example : tests check_74b8b6e1b7e0_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四十三条（节选）　农村生活污水收集处理设施及其附属设施等有规划用地红线的，以红线控制范围为其保护范围；没有规划用地红线的，以设施以及附属设施等边缘向外延伸二米或者以围墙、护栏、警告牌、保护线等界限的区域为其保护范围。
两处明示条件及对应事项核对
-/
def check_a15888d3b283_43 : Rule :=
  ⟨"农村生活污水收集处理设施及其附属设施等有规划用地红线的", "以红线控制范围为其保护范围", "没有规划用地红线的", "以设施以及附属设施等边缘向外延伸二米或者以围墙、护栏、警告牌、保护线等界限的区域为其保护范围", .independent⟩
theorem rule_a15888d3b283_43 (e : Evidence) :
    ((review check_a15888d3b283_43 e).1 = .refer check_a15888d3b283_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a15888d3b283_43.first = .yes) ∧
    ((review check_a15888d3b283_43 e).2 = .refer check_a15888d3b283_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a15888d3b283_43.second = .yes ∧ additional check_a15888d3b283_43 e = .yes) :=
  review_iff check_a15888d3b283_43 e
set_option maxRecDepth 4096 in
example : tests check_a15888d3b283_43 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十四条（节选）　国家举办的学校和其他教育机构购买属于政府采购范围的教学仪器、设备的，实行政府集中采购制度；进行基本建设工程的，实行招标投标制度。
两处明示条件及对应事项核对
-/
def check_82e2f0530a7e_24 : Rule :=
  ⟨"国家举办的学校和其他教育机构购买属于政府采购范围的教学仪器、设备的", "实行政府集中采购制度", "进行基本建设工程的", "实行招标投标制度", .independent⟩
theorem rule_82e2f0530a7e_24 (e : Evidence) :
    ((review check_82e2f0530a7e_24 e).1 = .refer check_82e2f0530a7e_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_82e2f0530a7e_24.first = .yes) ∧
    ((review check_82e2f0530a7e_24 e).2 = .refer check_82e2f0530a7e_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_82e2f0530a7e_24.second = .yes ∧ additional check_82e2f0530a7e_24 e = .yes) :=
  review_iff check_82e2f0530a7e_24 e
set_option maxRecDepth 4096 in
example : tests check_82e2f0530a7e_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第五十六条（节选）　违反本条例第三十八条、第四十二条规定，不依法减免残疾人相关费用的，由区以上文化、体育、市政、交通等行政管理部门根据职责分工责令限期改正；逾期不改正的，对企业、事业单位中属于国家工作人员的直接负责的主管人员和其他直接责任人员给予处分。
后续条件和初始情形分开核对
-/
def check_44d37c6babfb_56 : Rule :=
  ⟨"违反本条例第三十八条、第四十二条规定，不依法减免残疾人相关费用的", "由区以上文化、体育、市政、交通等行政管理部门根据职责分工责令限期改正", "逾期不改正的", "对企业、事业单位中属于国家工作人员的直接负责的主管人员和其他直接责任人员给予处分", .later⟩
theorem rule_44d37c6babfb_56 (e : Evidence) :
    ((review check_44d37c6babfb_56 e).1 = .refer check_44d37c6babfb_56.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_44d37c6babfb_56.first = .yes) ∧
    ((review check_44d37c6babfb_56 e).2 = .refer check_44d37c6babfb_56.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_44d37c6babfb_56.second = .yes ∧ additional check_44d37c6babfb_56 e = .yes) :=
  review_iff check_44d37c6babfb_56 e
set_option maxRecDepth 4096 in
example : tests check_44d37c6babfb_56 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第十六条（节选）　村民委员会、居民委员会违反本条例第九条第三款规定，不履行劝阻、报告等职责的，由镇人民政府、街道办事处予以通报，责令限期改正；逾期不改正的，由有权机关对村民委员会、居民委员会负有责任的相关管理人员依法给予处理。
后续条件和初始情形分开核对
-/
def check_a4f4e0273283_16 : Rule :=
  ⟨"村民委员会、居民委员会违反本条例第九条第三款规定，不履行劝阻、报告等职责的", "由镇人民政府、街道办事处予以通报，责令限期改正", "逾期不改正的", "由有权机关对村民委员会、居民委员会负有责任的相关管理人员依法给予处理", .later⟩
theorem rule_a4f4e0273283_16 (e : Evidence) :
    ((review check_a4f4e0273283_16 e).1 = .refer check_a4f4e0273283_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a4f4e0273283_16.first = .yes) ∧
    ((review check_a4f4e0273283_16 e).2 = .refer check_a4f4e0273283_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a4f4e0273283_16.second = .yes ∧ additional check_a4f4e0273283_16 e = .yes) :=
  review_iff check_a4f4e0273283_16 e
set_option maxRecDepth 4096 in
example : tests check_a4f4e0273283_16 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
