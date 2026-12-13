import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十七条（节选）　处理议案的单位对交办的代表议案不处理、拖延处理或者敷衍塞责的，由自治区人民代表大会常务委员会给予通报批评；对造成严重后果的，由其主管部门对直接负责的主管人员或者其他直接责任人员依法给予处分。
两处明示条件及对应事项核对
-/
def check_6e1a6b7767d7_37 : Rule :=
  ⟨"处理议案的单位对交办的代表议案不处理、拖延处理或者敷衍塞责的", "由自治区人民代表大会常务委员会给予通报批评", "对造成严重后果的", "由其主管部门对直接负责的主管人员或者其他直接责任人员依法给予处分", .independent⟩
theorem rule_6e1a6b7767d7_37 (e : Evidence) :
    ((review check_6e1a6b7767d7_37 e).1 = .refer check_6e1a6b7767d7_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6e1a6b7767d7_37.first = .yes) ∧
    ((review check_6e1a6b7767d7_37 e).2 = .refer check_6e1a6b7767d7_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6e1a6b7767d7_37.second = .yes ∧ additional check_6e1a6b7767d7_37 e = .yes) :=
  review_iff check_6e1a6b7767d7_37 e
set_option maxRecDepth 4096 in
example : tests check_6e1a6b7767d7_37 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第四十条（节选）　职工一方协商代表在协商和签订工资集体合同过程中违反本条例相关规定的，企业工会或者上级工会应当责令改正；拒不改正的，提请职工代表大会或者职工大会撤销其协商代表资格。
后续条件和初始情形分开核对
-/
def check_4a1dbb6d9782_40 : Rule :=
  ⟨"职工一方协商代表在协商和签订工资集体合同过程中违反本条例相关规定的", "企业工会或者上级工会应当责令改正", "拒不改正的", "提请职工代表大会或者职工大会撤销其协商代表资格", .later⟩
theorem rule_4a1dbb6d9782_40 (e : Evidence) :
    ((review check_4a1dbb6d9782_40 e).1 = .refer check_4a1dbb6d9782_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4a1dbb6d9782_40.first = .yes) ∧
    ((review check_4a1dbb6d9782_40 e).2 = .refer check_4a1dbb6d9782_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4a1dbb6d9782_40.second = .yes ∧ additional check_4a1dbb6d9782_40 e = .yes) :=
  review_iff check_4a1dbb6d9782_40 e
set_option maxRecDepth 4096 in
example : tests check_4a1dbb6d9782_40 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第五十一条（节选）　违反本条例规定，政府、国有企业投资项目所需资金不到位或者被挤占、挪用导致拖欠农民工工资的，由上一级人力资源社会保障行政部门或者其他有关部门按照职责约谈责任单位负责人，并作为其业绩考核、薪酬分配、评优评先、职务晋升等的重要依据；情节严重的，由自治区人力资源社会保障行政部门或者其他有关部门进行通报，约谈项目所在地旗县级人民政府主要负责人或者国有企业负责人。
程度条件与前段情形分开核对
-/
def check_fc13c1e6f29c_51 : Rule :=
  ⟨"违反本条例规定，政府、国有企业投资项目所需资金不到位或者被挤占、挪用导致拖欠农民工工资的", "由上一级人力资源社会保障行政部门或者其他有关部门按照职责约谈责任单位负责人，并作为其业绩考核、薪酬分配、评优评先、职务晋升等的重要依据", "情节严重的", "由自治区人力资源社会保障行政部门或者其他有关部门进行通报，约谈项目所在地旗县级人民政府主要负责人或者国有企业负责人", .degree⟩
theorem rule_fc13c1e6f29c_51 (e : Evidence) :
    ((review check_fc13c1e6f29c_51 e).1 = .refer check_fc13c1e6f29c_51.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fc13c1e6f29c_51.first = .yes) ∧
    ((review check_fc13c1e6f29c_51 e).2 = .refer check_fc13c1e6f29c_51.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fc13c1e6f29c_51.second = .yes ∧ additional check_fc13c1e6f29c_51 e = .yes) :=
  review_iff check_fc13c1e6f29c_51 e
set_option maxRecDepth 4096 in
example : tests check_fc13c1e6f29c_51 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十八条（节选）　用人单位上年度职工平均工资低于统筹地区上年度在岗职工平均工资百分之八十的，以在岗职工平均工资的百分之八十为缴费基数；高于统筹地区上年度在岗职工平均工资百分之三百的，以在岗职工平均工资的百分之三百为缴费基数。
两处明示条件及对应事项核对
-/
def check_0900a18a86fb_18 : Rule :=
  ⟨"用人单位上年度职工平均工资低于统筹地区上年度在岗职工平均工资百分之八十的", "以在岗职工平均工资的百分之八十为缴费基数", "高于统筹地区上年度在岗职工平均工资百分之三百的", "以在岗职工平均工资的百分之三百为缴费基数", .independent⟩
theorem rule_0900a18a86fb_18 (e : Evidence) :
    ((review check_0900a18a86fb_18 e).1 = .refer check_0900a18a86fb_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0900a18a86fb_18.first = .yes) ∧
    ((review check_0900a18a86fb_18 e).2 = .refer check_0900a18a86fb_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0900a18a86fb_18.second = .yes ∧ additional check_0900a18a86fb_18 e = .yes) :=
  review_iff check_0900a18a86fb_18 e
set_option maxRecDepth 4096 in
example : tests check_0900a18a86fb_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第六十一条（节选）　未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的，人民检察院可以督促、支持其提起诉讼，提供法律咨询、告知其有权依法申请法律援助、协助收集证据、协助申请减免案件受理费等帮助；涉及公共利益的，依法提起公益诉讼。
两处明示条件及对应事项核对
-/
def check_061993441a02_61 : Rule :=
  ⟨"未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的", "人民检察院可以督促、支持其提起诉讼，提供法律咨询、告知其有权依法申请法律援助、协助收集证据、协助申请减免案件受理费等帮助", "涉及公共利益的", "依法提起公益诉讼", .independent⟩
theorem rule_061993441a02_61 (e : Evidence) :
    ((review check_061993441a02_61 e).1 = .refer check_061993441a02_61.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_061993441a02_61.first = .yes) ∧
    ((review check_061993441a02_61 e).2 = .refer check_061993441a02_61.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_061993441a02_61.second = .yes ∧ additional check_061993441a02_61 e = .yes) :=
  review_iff check_061993441a02_61 e
set_option maxRecDepth 4096 in
example : tests check_061993441a02_61 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
