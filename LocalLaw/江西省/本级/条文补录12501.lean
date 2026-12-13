import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第十条（节选）　成员总数二十人以下的，可以有一个企业、事业单位或者社会组织成员；成员总数超过二十人的，企业、事业单位和社会组织成员不得超过成员总数的百分之五。
两处明示条件及对应事项核对
-/
def check_b3e0c991adfe_10 : Rule :=
  ⟨"成员总数二十人以下的", "可以有一个企业、事业单位或者社会组织成员", "成员总数超过二十人的", "企业、事业单位和社会组织成员不得超过成员总数的百分之五", .independent⟩
theorem rule_b3e0c991adfe_10 (e : Evidence) :
    ((review check_b3e0c991adfe_10 e).1 = .refer check_b3e0c991adfe_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b3e0c991adfe_10.first = .yes) ∧
    ((review check_b3e0c991adfe_10 e).2 = .refer check_b3e0c991adfe_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b3e0c991adfe_10.second = .yes ∧ additional check_b3e0c991adfe_10 e = .yes) :=
  review_iff check_b3e0c991adfe_10 e
set_option maxRecDepth 4096 in
example : tests check_b3e0c991adfe_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第十九条（节选）　人民代表大会专门委员会、常务委员会工作机构和备案审查工作机构未按照本条例规定履行职责的，经常务委员会主任会议决定，责令其改正，对相关责任人员给予批评教育；拒不改正的，依法对相关责任人员给予处分。
后续条件和初始情形分开核对
-/
def check_19dd859fe38f_19 : Rule :=
  ⟨"人民代表大会专门委员会、常务委员会工作机构和备案审查工作机构未按照本条例规定履行职责的", "经常务委员会主任会议决定，责令其改正，对相关责任人员给予批评教育", "拒不改正的", "依法对相关责任人员给予处分", .later⟩
theorem rule_19dd859fe38f_19 (e : Evidence) :
    ((review check_19dd859fe38f_19 e).1 = .refer check_19dd859fe38f_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_19dd859fe38f_19.first = .yes) ∧
    ((review check_19dd859fe38f_19 e).2 = .refer check_19dd859fe38f_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_19dd859fe38f_19.second = .yes ∧ additional check_19dd859fe38f_19 e = .yes) :=
  review_iff check_19dd859fe38f_19 e
set_option maxRecDepth 4096 in
example : tests check_19dd859fe38f_19 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十八条（节选）　企业名称、个体工商户名称、广告以及在本省生产并在国内销售和其他在本省销售的商品包装、说明用字违反本办法规定的，分别由工商行政管理部门和质量技术监督主管部门按照职责分工责令改正；拒不改正的，予以警告，并督促其限期改正。
后续条件和初始情形分开核对
-/
def check_5347b250296c_28 : Rule :=
  ⟨"企业名称、个体工商户名称、广告以及在本省生产并在国内销售和其他在本省销售的商品包装、说明用字违反本办法规定的", "分别由工商行政管理部门和质量技术监督主管部门按照职责分工责令改正", "拒不改正的", "予以警告，并督促其限期改正", .later⟩
theorem rule_5347b250296c_28 (e : Evidence) :
    ((review check_5347b250296c_28 e).1 = .refer check_5347b250296c_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5347b250296c_28.first = .yes) ∧
    ((review check_5347b250296c_28 e).2 = .refer check_5347b250296c_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5347b250296c_28.second = .yes ∧ additional check_5347b250296c_28 e = .yes) :=
  review_iff check_5347b250296c_28 e
set_option maxRecDepth 4096 in
example : tests check_5347b250296c_28 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第六十条（节选）　未经批准擅自开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，由设区的市、县（市）人民政府自然资源主管部门责令其限期办理批准手续；逾期不办理批准手续的，责令其停止开发和使用。
后续条件和初始情形分开核对
-/
def check_a99591739121_60 : Rule :=
  ⟨"未经批准擅自开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的", "由设区的市、县（市）人民政府自然资源主管部门责令其限期办理批准手续", "逾期不办理批准手续的", "责令其停止开发和使用", .later⟩
theorem rule_a99591739121_60 (e : Evidence) :
    ((review check_a99591739121_60 e).1 = .refer check_a99591739121_60.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a99591739121_60.first = .yes) ∧
    ((review check_a99591739121_60 e).2 = .refer check_a99591739121_60.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a99591739121_60.second = .yes ∧ additional check_a99591739121_60 e = .yes) :=
  review_iff check_a99591739121_60 e
set_option maxRecDepth 4096 in
example : tests check_a99591739121_60 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第五十二条（节选）　违反本办法第三十五条规定，将已经平毁或者自然溃口的双退圩堤重新修复，加高单退圩堤或者汛期在单退圩堤上增加子堤挡水的，由县级以上人民政府防汛指挥机构责令停止违法行为，恢复原状；不恢复原状的，代为恢复原状，所需费用由违法者承担。
两处明示条件及对应事项核对
-/
def check_b5d1a5ca8b9e_52 : Rule :=
  ⟨"违反本办法第三十五条规定，将已经平毁或者自然溃口的双退圩堤重新修复，加高单退圩堤或者汛期在单退圩堤上增加子堤挡水的", "由县级以上人民政府防汛指挥机构责令停止违法行为，恢复原状", "不恢复原状的", "代为恢复原状，所需费用由违法者承担", .independent⟩
theorem rule_b5d1a5ca8b9e_52 (e : Evidence) :
    ((review check_b5d1a5ca8b9e_52 e).1 = .refer check_b5d1a5ca8b9e_52.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b5d1a5ca8b9e_52.first = .yes) ∧
    ((review check_b5d1a5ca8b9e_52 e).2 = .refer check_b5d1a5ca8b9e_52.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b5d1a5ca8b9e_52.second = .yes ∧ additional check_b5d1a5ca8b9e_52 e = .yes) :=
  review_iff check_b5d1a5ca8b9e_52 e
set_option maxRecDepth 4096 in
example : tests check_b5d1a5ca8b9e_52 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第十条（节选）　协商不能达成协议的，当事人可向山林坐落地所在乡（镇）人民政府提出调处申请；跨乡（镇）的，可向县自然资源主管部门提出调处申请。
两处明示条件及对应事项核对
-/
def check_a044e6e804ab_10 : Rule :=
  ⟨"协商不能达成协议的", "当事人可向山林坐落地所在乡（镇）人民政府提出调处申请", "跨乡（镇）的", "可向县自然资源主管部门提出调处申请", .independent⟩
theorem rule_a044e6e804ab_10 (e : Evidence) :
    ((review check_a044e6e804ab_10 e).1 = .refer check_a044e6e804ab_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a044e6e804ab_10.first = .yes) ∧
    ((review check_a044e6e804ab_10 e).2 = .refer check_a044e6e804ab_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a044e6e804ab_10.second = .yes ∧ additional check_a044e6e804ab_10 e = .yes) :=
  review_iff check_a044e6e804ab_10 e
set_option maxRecDepth 4096 in
example : tests check_a044e6e804ab_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第十二条（节选）　同一人民政府对同一山林权属争议作出过数次处理决定的，以最后一次处理决定为准；当事人双方对同一山林权属争议达成过数次协议的，以最后一次协议为准。
两处明示条件及对应事项核对
-/
def check_a044e6e804ab_12 : Rule :=
  ⟨"同一人民政府对同一山林权属争议作出过数次处理决定的", "以最后一次处理决定为准", "当事人双方对同一山林权属争议达成过数次协议的", "以最后一次协议为准", .independent⟩
theorem rule_a044e6e804ab_12 (e : Evidence) :
    ((review check_a044e6e804ab_12 e).1 = .refer check_a044e6e804ab_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a044e6e804ab_12.first = .yes) ∧
    ((review check_a044e6e804ab_12 e).2 = .refer check_a044e6e804ab_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a044e6e804ab_12.second = .yes ∧ additional check_a044e6e804ab_12 e = .yes) :=
  review_iff check_a044e6e804ab_12 e
set_option maxRecDepth 4096 in
example : tests check_a044e6e804ab_12 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十六条（节选）　志愿服务组织未按照本条例规定记录志愿服务信息或者出具志愿服务记录证明的，由县级以上人民政府民政主管部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。
后续条件和初始情形分开核对
-/
def check_d543a621503f_46 : Rule :=
  ⟨"志愿服务组织未按照本条例规定记录志愿服务信息或者出具志愿服务记录证明的", "由县级以上人民政府民政主管部门予以警告，责令限期改正", "逾期不改正的", "责令限期停止活动，并可以向社会和有关单位通报", .later⟩
theorem rule_d543a621503f_46 (e : Evidence) :
    ((review check_d543a621503f_46 e).1 = .refer check_d543a621503f_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d543a621503f_46.first = .yes) ∧
    ((review check_d543a621503f_46 e).2 = .refer check_d543a621503f_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d543a621503f_46.second = .yes ∧ additional check_d543a621503f_46 e = .yes) :=
  review_iff check_d543a621503f_46 e
set_option maxRecDepth 4096 in
example : tests check_d543a621503f_46 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第四十三条（节选）　代收银行违反本条例规定，延解、占压政府非税收入资金或者发生拒收、压票行为，不及时汇划资金的，按照代收协议的约定承担责任；情节严重的，省人民政府财政主管部门可以解除代收协议，五年内不再确定其为代收银行。
程度条件与前段情形分开核对
-/
def check_1034aad14dff_43 : Rule :=
  ⟨"代收银行违反本条例规定，延解、占压政府非税收入资金或者发生拒收、压票行为，不及时汇划资金的", "按照代收协议的约定承担责任", "情节严重的", "省人民政府财政主管部门可以解除代收协议，五年内不再确定其为代收银行", .degree⟩
theorem rule_1034aad14dff_43 (e : Evidence) :
    ((review check_1034aad14dff_43 e).1 = .refer check_1034aad14dff_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1034aad14dff_43.first = .yes) ∧
    ((review check_1034aad14dff_43 e).2 = .refer check_1034aad14dff_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1034aad14dff_43.second = .yes ∧ additional check_1034aad14dff_43 e = .yes) :=
  review_iff check_1034aad14dff_43 e
set_option maxRecDepth 4096 in
example : tests check_1034aad14dff_43 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
