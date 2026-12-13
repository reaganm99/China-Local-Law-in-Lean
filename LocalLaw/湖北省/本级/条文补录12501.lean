import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第四十四条（节选）　地方总工会、产业工会、企业工会及其工作人员违反本条例规定，不履行法定职责的，企业、职工可以向上级工会反映，上级工会应当及时调查核实，并纠正处理；情节严重的，按照有关规定对直接负责的主管人员或者其他直接责任人员给予处分，并将纠正处理情况向企业、职工反馈。
程度条件与前段情形分开核对
-/
def check_a5e0560f81e7_44 : Rule :=
  ⟨"地方总工会、产业工会、企业工会及其工作人员违反本条例规定，不履行法定职责的", "企业、职工可以向上级工会反映，上级工会应当及时调查核实，并纠正处理", "情节严重的", "按照有关规定对直接负责的主管人员或者其他直接责任人员给予处分，并将纠正处理情况向企业、职工反馈", .degree⟩
theorem rule_a5e0560f81e7_44 (e : Evidence) :
    ((review check_a5e0560f81e7_44 e).1 = .refer check_a5e0560f81e7_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5e0560f81e7_44.first = .yes) ∧
    ((review check_a5e0560f81e7_44 e).2 = .refer check_a5e0560f81e7_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5e0560f81e7_44.second = .yes ∧ additional check_a5e0560f81e7_44 e = .yes) :=
  review_iff check_a5e0560f81e7_44 e
set_option maxRecDepth 4096 in
example : tests check_a5e0560f81e7_44 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三十五条（节选）　常务委员会或者人民政府、人民法院、人民检察院，认为有关规范性文件不适当的，可以向有权审查的上一级或者本级常务委员会书面提出审查要求；其他国家机关和社会团体、企业事业组织以及公民，认为有关规范性文件不适当的，可以向有权审查的常务委员会书面提出审查建议。
两处明示条件及对应事项核对
-/
def check_7398f4c8ec8c_35 : Rule :=
  ⟨"常务委员会或者人民政府、人民法院、人民检察院，认为有关规范性文件不适当的", "可以向有权审查的上一级或者本级常务委员会书面提出审查要求", "其他国家机关和社会团体、企业事业组织以及公民，认为有关规范性文件不适当的", "可以向有权审查的常务委员会书面提出审查建议", .independent⟩
theorem rule_7398f4c8ec8c_35 (e : Evidence) :
    ((review check_7398f4c8ec8c_35 e).1 = .refer check_7398f4c8ec8c_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7398f4c8ec8c_35.first = .yes) ∧
    ((review check_7398f4c8ec8c_35 e).2 = .refer check_7398f4c8ec8c_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7398f4c8ec8c_35.second = .yes ∧ additional check_7398f4c8ec8c_35 e = .yes) :=
  review_iff check_7398f4c8ec8c_35 e
set_option maxRecDepth 4096 in
example : tests check_7398f4c8ec8c_35 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十三条（节选）　利用林地建立风景名胜区，属集体林地的，应经市、州林业主管部门审核同意后，报本级人民政府批准；属国有林地的，应经省林业主管部门审核同意后，报省人民政府批准。
两处明示条件及对应事项核对
-/
def check_c5379a1fe1a7_13 : Rule :=
  ⟨"利用林地建立风景名胜区，属集体林地的", "应经市、州林业主管部门审核同意后，报本级人民政府批准", "属国有林地的", "应经省林业主管部门审核同意后，报省人民政府批准", .independent⟩
theorem rule_c5379a1fe1a7_13 (e : Evidence) :
    ((review check_c5379a1fe1a7_13 e).1 = .refer check_c5379a1fe1a7_13.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c5379a1fe1a7_13.first = .yes) ∧
    ((review check_c5379a1fe1a7_13 e).2 = .refer check_c5379a1fe1a7_13.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c5379a1fe1a7_13.second = .yes ∧ additional check_c5379a1fe1a7_13 e = .yes) :=
  review_iff check_c5379a1fe1a7_13 e
set_option maxRecDepth 4096 in
example : tests check_c5379a1fe1a7_13 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第十八条（节选）　采矿权人逾期不办理延续登记手续的，采矿许可证自行废止；继续采矿的，按无证采矿处理。
两处明示条件及对应事项核对
-/
def check_5816917c217b_18 : Rule :=
  ⟨"采矿权人逾期不办理延续登记手续的", "采矿许可证自行废止", "继续采矿的", "按无证采矿处理", .independent⟩
theorem rule_5816917c217b_18 (e : Evidence) :
    ((review check_5816917c217b_18 e).1 = .refer check_5816917c217b_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5816917c217b_18.first = .yes) ∧
    ((review check_5816917c217b_18 e).2 = .refer check_5816917c217b_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5816917c217b_18.second = .yes ∧ additional check_5816917c217b_18 e = .yes) :=
  review_iff check_5816917c217b_18 e
set_option maxRecDepth 4096 in
example : tests check_5816917c217b_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十七条（节选）　统计部门及统计工作人员不按规定处理统计资料或处理统计资料多次发生错漏，造成严重后果的，应进行通报批评或依法给予处分；统计检查人员徇私舞弊、滥用职权的，应调离统计监督检查岗位，并视情节轻重依法给予处分。
两处明示条件及对应事项核对
-/
def check_a92d71086f35_17 : Rule :=
  ⟨"统计部门及统计工作人员不按规定处理统计资料或处理统计资料多次发生错漏，造成严重后果的", "应进行通报批评或依法给予处分", "统计检查人员徇私舞弊、滥用职权的", "应调离统计监督检查岗位，并视情节轻重依法给予处分", .independent⟩
theorem rule_a92d71086f35_17 (e : Evidence) :
    ((review check_a92d71086f35_17 e).1 = .refer check_a92d71086f35_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a92d71086f35_17.first = .yes) ∧
    ((review check_a92d71086f35_17 e).2 = .refer check_a92d71086f35_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a92d71086f35_17.second = .yes ∧ additional check_a92d71086f35_17 e = .yes) :=
  review_iff check_a92d71086f35_17 e
set_option maxRecDepth 4096 in
example : tests check_a92d71086f35_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第四十四条（节选）　职工一方的协商代表在集体协商和签订集体合同过程中违反本条例规定的，用人单位工会或者上级工会应当责令其改正；情节严重的，提请职工代表大会或者职工大会撤销协商代表资格。
程度条件与前段情形分开核对
-/
def check_a22c73038ed0_44 : Rule :=
  ⟨"职工一方的协商代表在集体协商和签订集体合同过程中违反本条例规定的", "用人单位工会或者上级工会应当责令其改正", "情节严重的", "提请职工代表大会或者职工大会撤销协商代表资格", .degree⟩
theorem rule_a22c73038ed0_44 (e : Evidence) :
    ((review check_a22c73038ed0_44 e).1 = .refer check_a22c73038ed0_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a22c73038ed0_44.first = .yes) ∧
    ((review check_a22c73038ed0_44 e).2 = .refer check_a22c73038ed0_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a22c73038ed0_44.second = .yes ∧ additional check_a22c73038ed0_44 e = .yes) :=
  review_iff check_a22c73038ed0_44 e
set_option maxRecDepth 4096 in
example : tests check_a22c73038ed0_44 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
