import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十五条（节选）　人民调解员不能履行职务的，由原推举或者聘任单位另行推举或者聘任；严重失职或者违法乱纪的，由原推举或者聘任单位撤换。
两处明示条件及对应事项核对
-/
def check_d4b4f63cb8ab_15 : Rule :=
  ⟨"人民调解员不能履行职务的", "由原推举或者聘任单位另行推举或者聘任", "严重失职或者违法乱纪的", "由原推举或者聘任单位撤换", .independent⟩
theorem rule_d4b4f63cb8ab_15 (e : Evidence) :
    ((review check_d4b4f63cb8ab_15 e).1 = .refer check_d4b4f63cb8ab_15.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4b4f63cb8ab_15.first = .yes) ∧
    ((review check_d4b4f63cb8ab_15 e).2 = .refer check_d4b4f63cb8ab_15.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4b4f63cb8ab_15.second = .yes ∧ additional check_d4b4f63cb8ab_15 e = .yes) :=
  review_iff check_d4b4f63cb8ab_15 e
set_option maxRecDepth 4096 in
example : tests check_d4b4f63cb8ab_15 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第四十四条（节选）　企业工会与企业因民主管理事项发生争议的，双方应当协商解决；协商不成的，提请人力资源和社会保障部门会同同级地方总工会、企业方面代表协调解决。
两处明示条件及对应事项核对
-/
def check_a57eea822575_44 : Rule :=
  ⟨"企业工会与企业因民主管理事项发生争议的", "双方应当协商解决", "协商不成的", "提请人力资源和社会保障部门会同同级地方总工会、企业方面代表协调解决", .independent⟩
theorem rule_a57eea822575_44 (e : Evidence) :
    ((review check_a57eea822575_44 e).1 = .refer check_a57eea822575_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a57eea822575_44.first = .yes) ∧
    ((review check_a57eea822575_44 e).2 = .refer check_a57eea822575_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a57eea822575_44.second = .yes ∧ additional check_a57eea822575_44 e = .yes) :=
  review_iff check_a57eea822575_44 e
set_option maxRecDepth 4096 in
example : tests check_a57eea822575_44 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第二十三条（节选）　行政机关、司法机关、仲裁机构及其工作人员违反本规定，阻碍律师依法行使其执业权利的，依法由有关机关或者部门责令改正；情节严重的，对直接负责的主管人员或者其他直接责任人员给予处分。
程度条件与前段情形分开核对
-/
def check_24e6fb19d3e7_23 : Rule :=
  ⟨"行政机关、司法机关、仲裁机构及其工作人员违反本规定，阻碍律师依法行使其执业权利的", "依法由有关机关或者部门责令改正", "情节严重的", "对直接负责的主管人员或者其他直接责任人员给予处分", .degree⟩
theorem rule_24e6fb19d3e7_23 (e : Evidence) :
    ((review check_24e6fb19d3e7_23 e).1 = .refer check_24e6fb19d3e7_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_24e6fb19d3e7_23.first = .yes) ∧
    ((review check_24e6fb19d3e7_23 e).2 = .refer check_24e6fb19d3e7_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_24e6fb19d3e7_23.second = .yes ∧ additional check_24e6fb19d3e7_23 e = .yes) :=
  review_iff check_24e6fb19d3e7_23 e
set_option maxRecDepth 4096 in
example : tests check_24e6fb19d3e7_23 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十六条（节选）　法律、法规实施主管机关拒不接受检查、不提供真实情况或者对常务委员会的审议意见、决议、决定拒不办理或者无故拖延的，常务委员会应当责令限期改正，并可以建议有关机关依法给予处分；情节严重的，对其主要负责人可以依法予以撤职。
程度条件与前段情形分开核对
-/
def check_f14b4dd1680f_16 : Rule :=
  ⟨"法律、法规实施主管机关拒不接受检查、不提供真实情况或者对常务委员会的审议意见、决议、决定拒不办理或者无故拖延的", "常务委员会应当责令限期改正，并可以建议有关机关依法给予处分", "情节严重的", "对其主要负责人可以依法予以撤职", .degree⟩
theorem rule_f14b4dd1680f_16 (e : Evidence) :
    ((review check_f14b4dd1680f_16 e).1 = .refer check_f14b4dd1680f_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f14b4dd1680f_16.first = .yes) ∧
    ((review check_f14b4dd1680f_16 e).2 = .refer check_f14b4dd1680f_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f14b4dd1680f_16.second = .yes ∧ additional check_f14b4dd1680f_16 e = .yes) :=
  review_iff check_f14b4dd1680f_16 e
set_option maxRecDepth 4096 in
example : tests check_f14b4dd1680f_16 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十一条（节选）　处理机关因处理权限发生争议的，由争议各方协商解决；协商不成的，由其共同的上一级机关指定处理机关。
两处明示条件及对应事项核对
-/
def check_a790cf29f769_31 : Rule :=
  ⟨"处理机关因处理权限发生争议的", "由争议各方协商解决", "协商不成的", "由其共同的上一级机关指定处理机关", .independent⟩
theorem rule_a790cf29f769_31 (e : Evidence) :
    ((review check_a790cf29f769_31 e).1 = .refer check_a790cf29f769_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a790cf29f769_31.first = .yes) ∧
    ((review check_a790cf29f769_31 e).2 = .refer check_a790cf29f769_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a790cf29f769_31.second = .yes ∧ additional check_a790cf29f769_31 e = .yes) :=
  review_iff check_a790cf29f769_31 e
set_option maxRecDepth 4096 in
example : tests check_a790cf29f769_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第四十九条（节选）　违反本条例规定，教职工对学生实施体罚、变相体罚或者其他侮辱学生人格尊严和侵害人身安全行为的，由学校给予批评教育；情节严重的，由学校或者县级以上人民政府教育行政部门、其他学校主管部门给予处分或者解聘。
程度条件与前段情形分开核对
-/
def check_1e50f183f091_49 : Rule :=
  ⟨"违反本条例规定，教职工对学生实施体罚、变相体罚或者其他侮辱学生人格尊严和侵害人身安全行为的", "由学校给予批评教育", "情节严重的", "由学校或者县级以上人民政府教育行政部门、其他学校主管部门给予处分或者解聘", .degree⟩
theorem rule_1e50f183f091_49 (e : Evidence) :
    ((review check_1e50f183f091_49 e).1 = .refer check_1e50f183f091_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1e50f183f091_49.first = .yes) ∧
    ((review check_1e50f183f091_49 e).2 = .refer check_1e50f183f091_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1e50f183f091_49.second = .yes ∧ additional check_1e50f183f091_49 e = .yes) :=
  review_iff check_1e50f183f091_49 e
set_option maxRecDepth 4096 in
example : tests check_1e50f183f091_49 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十七条（节选）　农村集体经济组织的耕地被征收后，原农村集体经济组织全部成员转为城镇居民，建设项目占用原农村集体经济组织剩余土地的，按照征地的补偿安置标准，对原农村集体经济组织进行补偿安置；涉及宅基地及农村村民住宅的，按照本办法第三十三条的规定进行补偿安置。
两处明示条件及对应事项核对
-/
def check_9f8569187095_37 : Rule :=
  ⟨"农村集体经济组织的耕地被征收后，原农村集体经济组织全部成员转为城镇居民，建设项目占用原农村集体经济组织剩余土地的", "按照征地的补偿安置标准，对原农村集体经济组织进行补偿安置", "涉及宅基地及农村村民住宅的", "按照本办法第三十三条的规定进行补偿安置", .independent⟩
theorem rule_9f8569187095_37 (e : Evidence) :
    ((review check_9f8569187095_37 e).1 = .refer check_9f8569187095_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9f8569187095_37.first = .yes) ∧
    ((review check_9f8569187095_37 e).2 = .refer check_9f8569187095_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9f8569187095_37.second = .yes ∧ additional check_9f8569187095_37 e = .yes) :=
  review_iff check_9f8569187095_37 e
set_option maxRecDepth 4096 in
example : tests check_9f8569187095_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十一条（节选）　有青苗的，支付青苗补偿费；已经耕种十年以上，收回后直接影响农民生活的，按照安置补助费的标准支付困难补助费。
两处明示条件及对应事项核对
-/
def check_9f8569187095_61 : Rule :=
  ⟨"有青苗的", "支付青苗补偿费", "已经耕种十年以上，收回后直接影响农民生活的", "按照安置补助费的标准支付困难补助费", .independent⟩
theorem rule_9f8569187095_61 (e : Evidence) :
    ((review check_9f8569187095_61 e).1 = .refer check_9f8569187095_61.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9f8569187095_61.first = .yes) ∧
    ((review check_9f8569187095_61 e).2 = .refer check_9f8569187095_61.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9f8569187095_61.second = .yes ∧ additional check_9f8569187095_61 e = .yes) :=
  review_iff check_9f8569187095_61 e
set_option maxRecDepth 4096 in
example : tests check_9f8569187095_61 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第六十九条（节选）　有关部门或者组织未依法履行保护老年人合法权益职责的，县级以上人民政府负责老龄工作的机构应当督促其履行；拒不履行的，可以建议有关机关对其主要负责人和直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_c7d8836680aa_69 : Rule :=
  ⟨"有关部门或者组织未依法履行保护老年人合法权益职责的", "县级以上人民政府负责老龄工作的机构应当督促其履行", "拒不履行的", "可以建议有关机关对其主要负责人和直接责任人员依法给予处分", .later⟩
theorem rule_c7d8836680aa_69 (e : Evidence) :
    ((review check_c7d8836680aa_69 e).1 = .refer check_c7d8836680aa_69.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c7d8836680aa_69.first = .yes) ∧
    ((review check_c7d8836680aa_69 e).2 = .refer check_c7d8836680aa_69.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c7d8836680aa_69.second = .yes ∧ additional check_c7d8836680aa_69 e = .yes) :=
  review_iff check_c7d8836680aa_69 e
set_option maxRecDepth 4096 in
example : tests check_c7d8836680aa_69 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第四十六条（节选）　爱卫会成员单位不依法履行爱国卫生工作职责的，由本级人民政府爱卫会责令改正；拒不改正的，予以通报批评，并建议本级人民政府或者有关部门依法给予直接负责的主管人员和其他责任人员处分。
后续条件和初始情形分开核对
-/
def check_e5f7a5454c9e_46 : Rule :=
  ⟨"爱卫会成员单位不依法履行爱国卫生工作职责的", "由本级人民政府爱卫会责令改正", "拒不改正的", "予以通报批评，并建议本级人民政府或者有关部门依法给予直接负责的主管人员和其他责任人员处分", .later⟩
theorem rule_e5f7a5454c9e_46 (e : Evidence) :
    ((review check_e5f7a5454c9e_46 e).1 = .refer check_e5f7a5454c9e_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e5f7a5454c9e_46.first = .yes) ∧
    ((review check_e5f7a5454c9e_46 e).2 = .refer check_e5f7a5454c9e_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e5f7a5454c9e_46.second = .yes ∧ additional check_e5f7a5454c9e_46 e = .yes) :=
  review_iff check_e5f7a5454c9e_46 e
set_option maxRecDepth 4096 in
example : tests check_e5f7a5454c9e_46 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第四十二条（节选）　有关部门及其工作人员对见义勇为人员的待遇以及相关费用不按照规定办理的，由县级以上人民政府和有关主管部门责令改正；拒不改正的，对负有责任的领导人员和直接责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_24a5bc6495e9_42 : Rule :=
  ⟨"有关部门及其工作人员对见义勇为人员的待遇以及相关费用不按照规定办理的", "由县级以上人民政府和有关主管部门责令改正", "拒不改正的", "对负有责任的领导人员和直接责任人员依法给予处分", .later⟩
theorem rule_24a5bc6495e9_42 (e : Evidence) :
    ((review check_24a5bc6495e9_42 e).1 = .refer check_24a5bc6495e9_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_24a5bc6495e9_42.first = .yes) ∧
    ((review check_24a5bc6495e9_42 e).2 = .refer check_24a5bc6495e9_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_24a5bc6495e9_42.second = .yes ∧ additional check_24a5bc6495e9_42 e = .yes) :=
  review_iff check_24a5bc6495e9_42 e
set_option maxRecDepth 4096 in
example : tests check_24a5bc6495e9_42 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
