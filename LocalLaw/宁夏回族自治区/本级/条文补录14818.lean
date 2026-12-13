import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第二十二条（节选）　专业技术人员与其所在单位在继续教育中发生争议的，由上级主管部门调解；调解不成的，申请同级人事行政部门按照有关规定处理。
两处明示条件及对应事项核对
-/
def check_580fd4d878e2_22 : Rule :=
  ⟨"专业技术人员与其所在单位在继续教育中发生争议的", "由上级主管部门调解", "调解不成的", "申请同级人事行政部门按照有关规定处理", .independent⟩
theorem rule_580fd4d878e2_22 (e : Evidence) :
    ((review check_580fd4d878e2_22 e).1 = .refer check_580fd4d878e2_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_580fd4d878e2_22.first = .yes) ∧
    ((review check_580fd4d878e2_22 e).2 = .refer check_580fd4d878e2_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_580fd4d878e2_22.second = .yes ∧ additional check_580fd4d878e2_22 e = .yes) :=
  review_iff check_580fd4d878e2_22 e
set_option maxRecDepth 4096 in
example : tests check_580fd4d878e2_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十一条（节选）　在被确认有埋藏文物的地方进行考古发掘的，由自治区文物行政主管部门组织；需要实施原址保护的，建设工程规划应当进行调整或者另行选址。
两处明示条件及对应事项核对
-/
def check_c16c85cf3155_21 : Rule :=
  ⟨"在被确认有埋藏文物的地方进行考古发掘的", "由自治区文物行政主管部门组织", "需要实施原址保护的", "建设工程规划应当进行调整或者另行选址", .independent⟩
theorem rule_c16c85cf3155_21 (e : Evidence) :
    ((review check_c16c85cf3155_21 e).1 = .refer check_c16c85cf3155_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c16c85cf3155_21.first = .yes) ∧
    ((review check_c16c85cf3155_21 e).2 = .refer check_c16c85cf3155_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c16c85cf3155_21.second = .yes ∧ additional check_c16c85cf3155_21 e = .yes) :=
  review_iff check_c16c85cf3155_21 e
set_option maxRecDepth 4096 in
example : tests check_c16c85cf3155_21 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十二条（节选）　违反本条例规定，未交纳车辆通行费的，由自治区人民政府交通主管部门或者其委托的管理公路机构责令按全额交纳；少交纳车辆通行费的，责令其足额补交。
两处明示条件及对应事项核对
-/
def check_7c328f5835db_32 : Rule :=
  ⟨"违反本条例规定，未交纳车辆通行费的", "由自治区人民政府交通主管部门或者其委托的管理公路机构责令按全额交纳", "少交纳车辆通行费的", "责令其足额补交", .independent⟩
theorem rule_7c328f5835db_32 (e : Evidence) :
    ((review check_7c328f5835db_32 e).1 = .refer check_7c328f5835db_32.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7c328f5835db_32.first = .yes) ∧
    ((review check_7c328f5835db_32 e).2 = .refer check_7c328f5835db_32.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7c328f5835db_32.second = .yes ∧ additional check_7c328f5835db_32 e = .yes) :=
  review_iff check_7c328f5835db_32 e
set_option maxRecDepth 4096 in
example : tests check_7c328f5835db_32 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十七条（节选）　未经批准，擅自在高速公路和一级公路广告牌控制区内设置广告牌的，责令限期拆除；逾期不拆除的，由自治区人民政府交通主管部门或者其委托的管理公路机构强制拆除，拆除费用由广告牌设施所有者承担。
后续条件和初始情形分开核对
-/
def check_7c328f5835db_37 : Rule :=
  ⟨"未经批准，擅自在高速公路和一级公路广告牌控制区内设置广告牌的", "责令限期拆除", "逾期不拆除的", "由自治区人民政府交通主管部门或者其委托的管理公路机构强制拆除，拆除费用由广告牌设施所有者承担", .later⟩
theorem rule_7c328f5835db_37 (e : Evidence) :
    ((review check_7c328f5835db_37 e).1 = .refer check_7c328f5835db_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7c328f5835db_37.first = .yes) ∧
    ((review check_7c328f5835db_37 e).2 = .refer check_7c328f5835db_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7c328f5835db_37.second = .yes ∧ additional check_7c328f5835db_37 e = .yes) :=
  review_iff check_7c328f5835db_37 e
set_option maxRecDepth 4096 in
example : tests check_7c328f5835db_37 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十六条（节选）　从事工程建设，占用农业灌溉水源、灌排工程设施或者对原有灌溉用水、供水水源有不利影响的，建设单位应当采取相应的补救措施；造成损失的，依法给予补偿。
两处明示条件及对应事项核对
-/
def check_1c7120a31bcb_16 : Rule :=
  ⟨"从事工程建设，占用农业灌溉水源、灌排工程设施或者对原有灌溉用水、供水水源有不利影响的", "建设单位应当采取相应的补救措施", "造成损失的", "依法给予补偿", .independent⟩
theorem rule_1c7120a31bcb_16 (e : Evidence) :
    ((review check_1c7120a31bcb_16 e).1 = .refer check_1c7120a31bcb_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1c7120a31bcb_16.first = .yes) ∧
    ((review check_1c7120a31bcb_16 e).2 = .refer check_1c7120a31bcb_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1c7120a31bcb_16.second = .yes ∧ additional check_1c7120a31bcb_16 e = .yes) :=
  review_iff check_1c7120a31bcb_16 e
set_option maxRecDepth 4096 in
example : tests check_1c7120a31bcb_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第二十二条（节选）　私营企业工会工作人员违反本条例规定的，由所在工会或者上一级工会批评教育；情节严重的，按照有关规定予以撤换或者罢免。
程度条件与前段情形分开核对
-/
def check_7c3127bc424e_22 : Rule :=
  ⟨"私营企业工会工作人员违反本条例规定的", "由所在工会或者上一级工会批评教育", "情节严重的", "按照有关规定予以撤换或者罢免", .degree⟩
theorem rule_7c3127bc424e_22 (e : Evidence) :
    ((review check_7c3127bc424e_22 e).1 = .refer check_7c3127bc424e_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7c3127bc424e_22.first = .yes) ∧
    ((review check_7c3127bc424e_22 e).2 = .refer check_7c3127bc424e_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7c3127bc424e_22.second = .yes ∧ additional check_7c3127bc424e_22 e = .yes) :=
  review_iff check_7c3127bc424e_22 e
set_option maxRecDepth 4096 in
example : tests check_7c3127bc424e_22 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
