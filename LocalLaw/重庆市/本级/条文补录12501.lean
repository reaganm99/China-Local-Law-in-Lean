import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第四十九条（节选）　政府和有关部门及其工作人员违反本条例规定的，由有权机关责令改正或者通报批评；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_53c41b5a7915_49 : Rule :=
  ⟨"政府和有关部门及其工作人员违反本条例规定的", "由有权机关责令改正或者通报批评", "情节严重的", "对负有责任的领导人员和直接责任人员依法给予处分", .degree⟩
theorem rule_53c41b5a7915_49 (e : Evidence) :
    ((review check_53c41b5a7915_49 e).1 = .refer check_53c41b5a7915_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_53c41b5a7915_49.first = .yes) ∧
    ((review check_53c41b5a7915_49 e).2 = .refer check_53c41b5a7915_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_53c41b5a7915_49.second = .yes ∧ additional check_53c41b5a7915_49 e = .yes) :=
  review_iff check_53c41b5a7915_49 e
set_option maxRecDepth 4096 in
example : tests check_53c41b5a7915_49 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第三十九条（节选）　调解员在调解工作中不依法履职的，由其所在的调解组织给予批评教育、责令改正；情节严重的，由推选或者聘任单位予以罢免或者解聘。
程度条件与前段情形分开核对
-/
def check_1200e13e8daf_39 : Rule :=
  ⟨"调解员在调解工作中不依法履职的", "由其所在的调解组织给予批评教育、责令改正", "情节严重的", "由推选或者聘任单位予以罢免或者解聘", .degree⟩
theorem rule_1200e13e8daf_39 (e : Evidence) :
    ((review check_1200e13e8daf_39 e).1 = .refer check_1200e13e8daf_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1200e13e8daf_39.first = .yes) ∧
    ((review check_1200e13e8daf_39 e).2 = .refer check_1200e13e8daf_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1200e13e8daf_39.second = .yes ∧ additional check_1200e13e8daf_39 e = .yes) :=
  review_iff check_1200e13e8daf_39 e
set_option maxRecDepth 4096 in
example : tests check_1200e13e8daf_39 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第四十一条（节选）　违反本条例第三十一条规定，不按规定缴纳蚕种价格风险金的，责令限期缴纳；逾期不缴纳的，每日加收应缴金额千分之三的滞纳金。
后续条件和初始情形分开核对
-/
def check_bc4b0a915e8e_41 : Rule :=
  ⟨"违反本条例第三十一条规定，不按规定缴纳蚕种价格风险金的", "责令限期缴纳", "逾期不缴纳的", "每日加收应缴金额千分之三的滞纳金", .later⟩
theorem rule_bc4b0a915e8e_41 (e : Evidence) :
    ((review check_bc4b0a915e8e_41 e).1 = .refer check_bc4b0a915e8e_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bc4b0a915e8e_41.first = .yes) ∧
    ((review check_bc4b0a915e8e_41 e).2 = .refer check_bc4b0a915e8e_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bc4b0a915e8e_41.second = .yes ∧ additional check_bc4b0a915e8e_41 e = .yes) :=
  review_iff check_bc4b0a915e8e_41 e
set_option maxRecDepth 4096 in
example : tests check_bc4b0a915e8e_41 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第二十五条（节选）　国有宜林荒山由单位或个人自筹资金承包造林的，其林木所有权归承包者所有；以合作、合资等形式造林的，按合同约定执行。
两处明示条件及对应事项核对
-/
def check_57f5748c07d4_25 : Rule :=
  ⟨"国有宜林荒山由单位或个人自筹资金承包造林的", "其林木所有权归承包者所有", "以合作、合资等形式造林的", "按合同约定执行", .independent⟩
theorem rule_57f5748c07d4_25 (e : Evidence) :
    ((review check_57f5748c07d4_25 e).1 = .refer check_57f5748c07d4_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57f5748c07d4_25.first = .yes) ∧
    ((review check_57f5748c07d4_25 e).2 = .refer check_57f5748c07d4_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57f5748c07d4_25.second = .yes ∧ additional check_57f5748c07d4_25 e = .yes) :=
  review_iff check_57f5748c07d4_25 e
set_option maxRecDepth 4096 in
example : tests check_57f5748c07d4_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第二十六条（节选）　集体所有的宜林荒山由单位和个人自筹资金承包造林的，其林木所有权归承包者所有；以合作、合资等形式造林的，按合同约定执行。
两处明示条件及对应事项核对
-/
def check_57f5748c07d4_26 : Rule :=
  ⟨"集体所有的宜林荒山由单位和个人自筹资金承包造林的", "其林木所有权归承包者所有", "以合作、合资等形式造林的", "按合同约定执行", .independent⟩
theorem rule_57f5748c07d4_26 (e : Evidence) :
    ((review check_57f5748c07d4_26 e).1 = .refer check_57f5748c07d4_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57f5748c07d4_26.first = .yes) ∧
    ((review check_57f5748c07d4_26 e).2 = .refer check_57f5748c07d4_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57f5748c07d4_26.second = .yes ∧ additional check_57f5748c07d4_26 e = .yes) :=
  review_iff check_57f5748c07d4_26 e
set_option maxRecDepth 4096 in
example : tests check_57f5748c07d4_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第二十九条（节选）　依法取得宜林荒山使用权的单位或个人，未按合同约定的期限完成造林任务的，应承担违约责任；逾期一年仍未造林的，宜林荒山由其所有者收回。
后续条件和初始情形分开核对
-/
def check_57f5748c07d4_29 : Rule :=
  ⟨"依法取得宜林荒山使用权的单位或个人，未按合同约定的期限完成造林任务的", "应承担违约责任", "逾期一年仍未造林的", "宜林荒山由其所有者收回", .later⟩
theorem rule_57f5748c07d4_29 (e : Evidence) :
    ((review check_57f5748c07d4_29 e).1 = .refer check_57f5748c07d4_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57f5748c07d4_29.first = .yes) ∧
    ((review check_57f5748c07d4_29 e).2 = .refer check_57f5748c07d4_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57f5748c07d4_29.second = .yes ∧ additional check_57f5748c07d4_29 e = .yes) :=
  review_iff check_57f5748c07d4_29 e
set_option maxRecDepth 4096 in
example : tests check_57f5748c07d4_29 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第五十三条（节选）　在进行集体协商、订立和履行集体合同过程中，用人单位妨碍、阻挠工会履行职责的，工会有权要求其限期改正；逾期不改的，由工会提请人力资源和社会保障行政部门予以处理。
后续条件和初始情形分开核对
-/
def check_eb6d09f35f2d_53 : Rule :=
  ⟨"在进行集体协商、订立和履行集体合同过程中，用人单位妨碍、阻挠工会履行职责的", "工会有权要求其限期改正", "逾期不改的", "由工会提请人力资源和社会保障行政部门予以处理", .later⟩
theorem rule_eb6d09f35f2d_53 (e : Evidence) :
    ((review check_eb6d09f35f2d_53 e).1 = .refer check_eb6d09f35f2d_53.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb6d09f35f2d_53.first = .yes) ∧
    ((review check_eb6d09f35f2d_53 e).2 = .refer check_eb6d09f35f2d_53.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eb6d09f35f2d_53.second = .yes ∧ additional check_eb6d09f35f2d_53 e = .yes) :=
  review_iff check_eb6d09f35f2d_53 e
set_option maxRecDepth 4096 in
example : tests check_eb6d09f35f2d_53 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十七条（节选）　违反本条例规定，在非物质文化遗产代表性项目、代表性传承人或者保护单位的评审中弄虚作假的，由文化主管部门给予警告；已认定为非物质文化遗产代表性项目、代表性传承人或者保护单位的，予以撤销，并责令返还项目保护经费、传承人补助费。
两处明示条件及对应事项核对
-/
def check_004e049e1fa0_37 : Rule :=
  ⟨"违反本条例规定，在非物质文化遗产代表性项目、代表性传承人或者保护单位的评审中弄虚作假的", "由文化主管部门给予警告", "已认定为非物质文化遗产代表性项目、代表性传承人或者保护单位的", "予以撤销，并责令返还项目保护经费、传承人补助费", .independent⟩
theorem rule_004e049e1fa0_37 (e : Evidence) :
    ((review check_004e049e1fa0_37 e).1 = .refer check_004e049e1fa0_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_004e049e1fa0_37.first = .yes) ∧
    ((review check_004e049e1fa0_37 e).2 = .refer check_004e049e1fa0_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_004e049e1fa0_37.second = .yes ∧ additional check_004e049e1fa0_37 e = .yes) :=
  review_iff check_004e049e1fa0_37 e
set_option maxRecDepth 4096 in
example : tests check_004e049e1fa0_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
