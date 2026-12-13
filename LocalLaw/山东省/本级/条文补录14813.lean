import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第三十七条（节选）　有明确责任人的，处置费用由责任人承担；无法查明责任人的，处置费用由所在地县级以上人民政府承担。
两处明示条件及对应事项核对
-/
def check_0655d78b77ae_37 : Rule :=
  ⟨"有明确责任人的", "处置费用由责任人承担", "无法查明责任人的", "处置费用由所在地县级以上人民政府承担", .independent⟩
theorem rule_0655d78b77ae_37 (e : Evidence) :
    ((review check_0655d78b77ae_37 e).1 = .refer check_0655d78b77ae_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0655d78b77ae_37.first = .yes) ∧
    ((review check_0655d78b77ae_37 e).2 = .refer check_0655d78b77ae_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0655d78b77ae_37.second = .yes ∧ additional check_0655d78b77ae_37 e = .yes) :=
  review_iff check_0655d78b77ae_37 e
set_option maxRecDepth 4096 in
example : tests check_0655d78b77ae_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十八条（节选）　民事商事仲裁机构对纠纷作出裁决前，当事人自愿调解的，应当进行调解；调解不成的，应当及时作出裁决。
两处明示条件及对应事项核对
-/
def check_9c7edd3960be_28 : Rule :=
  ⟨"民事商事仲裁机构对纠纷作出裁决前，当事人自愿调解的", "应当进行调解", "调解不成的", "应当及时作出裁决", .independent⟩
theorem rule_9c7edd3960be_28 (e : Evidence) :
    ((review check_9c7edd3960be_28 e).1 = .refer check_9c7edd3960be_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c7edd3960be_28.first = .yes) ∧
    ((review check_9c7edd3960be_28 e).2 = .refer check_9c7edd3960be_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c7edd3960be_28.second = .yes ∧ additional check_9c7edd3960be_28 e = .yes) :=
  review_iff check_9c7edd3960be_28 e
set_option maxRecDepth 4096 in
example : tests check_9c7edd3960be_28 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十六条（节选）　纠纷当事人符合司法救助条件的，人民法院在审理、执行案件过程中，应当依法提供司法救助；符合法律援助条件的，法律援助机构应当依法提供法律援助。
两处明示条件及对应事项核对
-/
def check_9c7edd3960be_56 : Rule :=
  ⟨"纠纷当事人符合司法救助条件的", "人民法院在审理、执行案件过程中，应当依法提供司法救助", "符合法律援助条件的", "法律援助机构应当依法提供法律援助", .independent⟩
theorem rule_9c7edd3960be_56 (e : Evidence) :
    ((review check_9c7edd3960be_56 e).1 = .refer check_9c7edd3960be_56.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c7edd3960be_56.first = .yes) ∧
    ((review check_9c7edd3960be_56 e).2 = .refer check_9c7edd3960be_56.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c7edd3960be_56.second = .yes ∧ additional check_9c7edd3960be_56 e = .yes) :=
  review_iff check_9c7edd3960be_56 e
set_option maxRecDepth 4096 in
example : tests check_9c7edd3960be_56 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第六十三条（节选）　有关国家机关和人民团体未履行本条例规定职责的，由有关主管机关责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
后续条件和初始情形分开核对
-/
def check_9c7edd3960be_63 : Rule :=
  ⟨"有关国家机关和人民团体未履行本条例规定职责的", "由有关主管机关责令限期改正", "逾期未改正的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .later⟩
theorem rule_9c7edd3960be_63 (e : Evidence) :
    ((review check_9c7edd3960be_63 e).1 = .refer check_9c7edd3960be_63.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c7edd3960be_63.first = .yes) ∧
    ((review check_9c7edd3960be_63 e).2 = .refer check_9c7edd3960be_63.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c7edd3960be_63.second = .yes ∧ additional check_9c7edd3960be_63 e = .yes) :=
  review_iff check_9c7edd3960be_63 e
set_option maxRecDepth 4096 in
example : tests check_9c7edd3960be_63 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十六条（节选）　需要投标人缴纳投标保证金或者提供其他形式担保的，应当在招标文件中载明；未载明的，不得以任何方式要求投标人缴纳投标保证金或者提供其他形式的担保。
两处明示条件及对应事项核对
-/
def check_6abcebca8cd5_16 : Rule :=
  ⟨"需要投标人缴纳投标保证金或者提供其他形式担保的", "应当在招标文件中载明", "未载明的", "不得以任何方式要求投标人缴纳投标保证金或者提供其他形式的担保", .independent⟩
theorem rule_6abcebca8cd5_16 (e : Evidence) :
    ((review check_6abcebca8cd5_16 e).1 = .refer check_6abcebca8cd5_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6abcebca8cd5_16.first = .yes) ∧
    ((review check_6abcebca8cd5_16 e).2 = .refer check_6abcebca8cd5_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6abcebca8cd5_16.second = .yes ∧ additional check_6abcebca8cd5_16 e = .yes) :=
  review_iff check_6abcebca8cd5_16 e
set_option maxRecDepth 4096 in
example : tests check_6abcebca8cd5_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第四十五条（节选）　违反本条例规定，重点单位未完成分解落实到本单位的能源消费总量、用水总量控制指标的，由县级以上人民政府相关主管部门责令限期治理；逾期不治理或者未达到治理要求的，由县级以上人民政府相关主管部门提出意见，报请本级人民政府按照规定的权限责令停业整顿或者关闭。
后续条件和初始情形分开核对
-/
def check_9a5819594652_45 : Rule :=
  ⟨"违反本条例规定，重点单位未完成分解落实到本单位的能源消费总量、用水总量控制指标的", "由县级以上人民政府相关主管部门责令限期治理", "逾期不治理或者未达到治理要求的", "由县级以上人民政府相关主管部门提出意见，报请本级人民政府按照规定的权限责令停业整顿或者关闭", .later⟩
theorem rule_9a5819594652_45 (e : Evidence) :
    ((review check_9a5819594652_45 e).1 = .refer check_9a5819594652_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9a5819594652_45.first = .yes) ∧
    ((review check_9a5819594652_45 e).2 = .refer check_9a5819594652_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9a5819594652_45.second = .yes ∧ additional check_9a5819594652_45 e = .yes) :=
  review_iff check_9a5819594652_45 e
set_option maxRecDepth 4096 in
example : tests check_9a5819594652_45 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，按照其规定执行；法律、法规未规定法律责任的，按照本条例的规定执行。
两处明示条件及对应事项核对
-/
def check_4d5da570eeed_57 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已规定法律责任的", "按照其规定执行", "法律、法规未规定法律责任的", "按照本条例的规定执行", .independent⟩
theorem rule_4d5da570eeed_57 (e : Evidence) :
    ((review check_4d5da570eeed_57 e).1 = .refer check_4d5da570eeed_57.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4d5da570eeed_57.first = .yes) ∧
    ((review check_4d5da570eeed_57 e).2 = .refer check_4d5da570eeed_57.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4d5da570eeed_57.second = .yes ∧ additional check_4d5da570eeed_57 e = .yes) :=
  review_iff check_4d5da570eeed_57 e
set_option maxRecDepth 4096 in
example : tests check_4d5da570eeed_57 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第六十二条（节选）　违反本条例规定，港口建设项目法人未及时修复港口公共基础设施、清除港区内废弃物的，由交通港口管理部门责令限期改正；逾期不改正的，由交通港口管理部门组织修复、清除，所需费用由港口建设项目法人承担。
后续条件和初始情形分开核对
-/
def check_4d5da570eeed_62 : Rule :=
  ⟨"违反本条例规定，港口建设项目法人未及时修复港口公共基础设施、清除港区内废弃物的", "由交通港口管理部门责令限期改正", "逾期不改正的", "由交通港口管理部门组织修复、清除，所需费用由港口建设项目法人承担", .later⟩
theorem rule_4d5da570eeed_62 (e : Evidence) :
    ((review check_4d5da570eeed_62 e).1 = .refer check_4d5da570eeed_62.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4d5da570eeed_62.first = .yes) ∧
    ((review check_4d5da570eeed_62 e).2 = .refer check_4d5da570eeed_62.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4d5da570eeed_62.second = .yes ∧ additional check_4d5da570eeed_62 e = .yes) :=
  review_iff check_4d5da570eeed_62 e
set_option maxRecDepth 4096 in
example : tests check_4d5da570eeed_62 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第六十三条（节选）　违反本条例规定，引航机构无故拒绝或者拖延引航的，由交通港口管理部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_4d5da570eeed_63 : Rule :=
  ⟨"违反本条例规定，引航机构无故拒绝或者拖延引航的", "由交通港口管理部门责令限期改正", "逾期不改正的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_4d5da570eeed_63 (e : Evidence) :
    ((review check_4d5da570eeed_63 e).1 = .refer check_4d5da570eeed_63.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4d5da570eeed_63.first = .yes) ∧
    ((review check_4d5da570eeed_63 e).2 = .refer check_4d5da570eeed_63.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4d5da570eeed_63.second = .yes ∧ additional check_4d5da570eeed_63 e = .yes) :=
  review_iff check_4d5da570eeed_63 e
set_option maxRecDepth 4096 in
example : tests check_4d5da570eeed_63 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十三条（节选）　违反本条例第八条、第十一条规定未将邮政局（所）和邮政设施纳入配套建设范围的，由邮政管理部门会同建设行政主管部门责令建设单位限期改正；逾期不改正的，不得通过项目验收，并承担邮政企业为解决用户用邮采取临时措施所需的费用。
后续条件和初始情形分开核对
-/
def check_e6384622f691_33 : Rule :=
  ⟨"违反本条例第八条、第十一条规定未将邮政局（所）和邮政设施纳入配套建设范围的", "由邮政管理部门会同建设行政主管部门责令建设单位限期改正", "逾期不改正的", "不得通过项目验收，并承担邮政企业为解决用户用邮采取临时措施所需的费用", .later⟩
theorem rule_e6384622f691_33 (e : Evidence) :
    ((review check_e6384622f691_33 e).1 = .refer check_e6384622f691_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e6384622f691_33.first = .yes) ∧
    ((review check_e6384622f691_33 e).2 = .refer check_e6384622f691_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e6384622f691_33.second = .yes ∧ additional check_e6384622f691_33 e = .yes) :=
  review_iff check_e6384622f691_33 e
set_option maxRecDepth 4096 in
example : tests check_e6384622f691_33 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，依照其规定执行；法律、行政法规未规定法律责任的，依照本条例规定执行。
两处明示条件及对应事项核对
-/
def check_362e5db5185c_40 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已规定法律责任的", "依照其规定执行", "法律、行政法规未规定法律责任的", "依照本条例规定执行", .independent⟩
theorem rule_362e5db5185c_40 (e : Evidence) :
    ((review check_362e5db5185c_40 e).1 = .refer check_362e5db5185c_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_362e5db5185c_40.first = .yes) ∧
    ((review check_362e5db5185c_40 e).2 = .refer check_362e5db5185c_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_362e5db5185c_40.second = .yes ∧ additional check_362e5db5185c_40 e = .yes) :=
  review_iff check_362e5db5185c_40 e
set_option maxRecDepth 4096 in
example : tests check_362e5db5185c_40 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十二条（节选）　违反本条例规定，县级以上人民政府有关部门进行非物质文化遗产调查后，未将调查取得的实物图片、资料复制件汇交同级文化主管部门的，由本级人民政府责令限期改正；逾期未改正的，由本级人民政府通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_362e5db5185c_42 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府有关部门进行非物质文化遗产调查后，未将调查取得的实物图片、资料复制件汇交同级文化主管部门的", "由本级人民政府责令限期改正", "逾期未改正的", "由本级人民政府通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分", .later⟩
theorem rule_362e5db5185c_42 (e : Evidence) :
    ((review check_362e5db5185c_42 e).1 = .refer check_362e5db5185c_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_362e5db5185c_42.first = .yes) ∧
    ((review check_362e5db5185c_42 e).2 = .refer check_362e5db5185c_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_362e5db5185c_42.second = .yes ∧ additional check_362e5db5185c_42 e = .yes) :=
  review_iff check_362e5db5185c_42 e
set_option maxRecDepth 4096 in
example : tests check_362e5db5185c_42 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十四条（节选）　违反本条例规定，非物质文化遗产代表性项目保护单位不履行职责的，由县级以上人民政府文化主管部门责令限期改正；逾期未改正的，取消其保护单位资格。
后续条件和初始情形分开核对
-/
def check_362e5db5185c_44 : Rule :=
  ⟨"违反本条例规定，非物质文化遗产代表性项目保护单位不履行职责的", "由县级以上人民政府文化主管部门责令限期改正", "逾期未改正的", "取消其保护单位资格", .later⟩
theorem rule_362e5db5185c_44 (e : Evidence) :
    ((review check_362e5db5185c_44 e).1 = .refer check_362e5db5185c_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_362e5db5185c_44.first = .yes) ∧
    ((review check_362e5db5185c_44 e).2 = .refer check_362e5db5185c_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_362e5db5185c_44.second = .yes ∧ additional check_362e5db5185c_44 e = .yes) :=
  review_iff check_362e5db5185c_44 e
set_option maxRecDepth 4096 in
example : tests check_362e5db5185c_44 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
