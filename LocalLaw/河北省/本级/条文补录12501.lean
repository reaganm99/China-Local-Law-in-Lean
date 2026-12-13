import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十九条（节选）　备案审查工作机构、相关专工委对规范性文件进行审查，审查意见一致的，按照本条例规定程序处理；存在较大分歧且经沟通仍不能形成一致意见的，由备案审查工作机构向人民代表大会常务委员会主任会议报告，由主任会议研究确定审查意见。
两处明示条件及对应事项核对
-/
def check_947ea75fd192_29 : Rule :=
  ⟨"备案审查工作机构、相关专工委对规范性文件进行审查，审查意见一致的", "按照本条例规定程序处理", "存在较大分歧且经沟通仍不能形成一致意见的", "由备案审查工作机构向人民代表大会常务委员会主任会议报告，由主任会议研究确定审查意见", .independent⟩
theorem rule_947ea75fd192_29 (e : Evidence) :
    ((review check_947ea75fd192_29 e).1 = .refer check_947ea75fd192_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_947ea75fd192_29.first = .yes) ∧
    ((review check_947ea75fd192_29 e).2 = .refer check_947ea75fd192_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_947ea75fd192_29.second = .yes ∧ additional check_947ea75fd192_29 e = .yes) :=
  review_iff check_947ea75fd192_29 e
set_option maxRecDepth 4096 in
example : tests check_947ea75fd192_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第二十九条（节选）　农用地转用批准权属于设区的市人民政府的，由设区的市人民政府批准农用地转用后，向省人民政府申请办理土地征收审批手续；省人民政府委托设区的市人民政府办理土地征收审批的，农用地转用和土地征收审批手续一并办理。
两处明示条件及对应事项核对
-/
def check_ee9f3207d4c1_29 : Rule :=
  ⟨"农用地转用批准权属于设区的市人民政府的", "由设区的市人民政府批准农用地转用后，向省人民政府申请办理土地征收审批手续", "省人民政府委托设区的市人民政府办理土地征收审批的", "农用地转用和土地征收审批手续一并办理", .independent⟩
theorem rule_ee9f3207d4c1_29 (e : Evidence) :
    ((review check_ee9f3207d4c1_29 e).1 = .refer check_ee9f3207d4c1_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee9f3207d4c1_29.first = .yes) ∧
    ((review check_ee9f3207d4c1_29 e).2 = .refer check_ee9f3207d4c1_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ee9f3207d4c1_29.second = .yes ∧ additional check_ee9f3207d4c1_29 e = .yes) :=
  review_iff check_ee9f3207d4c1_29 e
set_option maxRecDepth 4096 in
example : tests check_ee9f3207d4c1_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第二十三条（节选）　违反本办法第九条、第十条规定的，由语言文字工作主管部门或者有关单位对直接责任人员进行批评教育；拒不改正的，由有关单位作出处理。
后续条件和初始情形分开核对
-/
def check_e8c2bda906c2_23 : Rule :=
  ⟨"违反本办法第九条、第十条规定的", "由语言文字工作主管部门或者有关单位对直接责任人员进行批评教育", "拒不改正的", "由有关单位作出处理", .later⟩
theorem rule_e8c2bda906c2_23 (e : Evidence) :
    ((review check_e8c2bda906c2_23 e).1 = .refer check_e8c2bda906c2_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e8c2bda906c2_23.first = .yes) ∧
    ((review check_e8c2bda906c2_23 e).2 = .refer check_e8c2bda906c2_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e8c2bda906c2_23.second = .yes ∧ additional check_e8c2bda906c2_23 e = .yes) :=
  review_iff check_e8c2bda906c2_23 e
set_option maxRecDepth 4096 in
example : tests check_e8c2bda906c2_23 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四十四条（节选）　违反本办法规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的，由上级工会提请县级以上人民政府劳动行政部门责令其限期改正；拒不改正的，由劳动行政部门提请县级以上人民政府依法处理，并将处理结果告知相关工会。
后续条件和初始情形分开核对
-/
def check_a3679e52960b_44 : Rule :=
  ⟨"违反本办法规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的", "由上级工会提请县级以上人民政府劳动行政部门责令其限期改正", "拒不改正的", "由劳动行政部门提请县级以上人民政府依法处理，并将处理结果告知相关工会", .later⟩
theorem rule_a3679e52960b_44 (e : Evidence) :
    ((review check_a3679e52960b_44 e).1 = .refer check_a3679e52960b_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a3679e52960b_44.first = .yes) ∧
    ((review check_a3679e52960b_44 e).2 = .refer check_a3679e52960b_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a3679e52960b_44.second = .yes ∧ additional check_a3679e52960b_44 e = .yes) :=
  review_iff check_a3679e52960b_44 e
set_option maxRecDepth 4096 in
example : tests check_a3679e52960b_44 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第二十三条（节选）　在封山育林区内，依法取得林地使用权的使用权人，未按合同约定的期限完成造林任务的，应依法承担违约责任；使用权人擅自改变林地用途的，林地所有者有权将林地收回。
两处明示条件及对应事项核对
-/
def check_d9a14071480b_23 : Rule :=
  ⟨"在封山育林区内，依法取得林地使用权的使用权人，未按合同约定的期限完成造林任务的", "应依法承担违约责任", "使用权人擅自改变林地用途的", "林地所有者有权将林地收回", .independent⟩
theorem rule_d9a14071480b_23 (e : Evidence) :
    ((review check_d9a14071480b_23 e).1 = .refer check_d9a14071480b_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d9a14071480b_23.first = .yes) ∧
    ((review check_d9a14071480b_23 e).2 = .refer check_d9a14071480b_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d9a14071480b_23.second = .yes ∧ additional check_d9a14071480b_23 e = .yes) :=
  review_iff check_d9a14071480b_23 e
set_option maxRecDepth 4096 in
example : tests check_d9a14071480b_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第三十四条（节选）　工会劳动法律监督委员会委员、工会劳动法律监督员违反本条例规定，损害职工或者用人单位合法权益的，由同级工会责令改正；造成损失的，依法承担法律责任。
两处明示条件及对应事项核对
-/
def check_2d720dfe8d41_34 : Rule :=
  ⟨"工会劳动法律监督委员会委员、工会劳动法律监督员违反本条例规定，损害职工或者用人单位合法权益的", "由同级工会责令改正", "造成损失的", "依法承担法律责任", .independent⟩
theorem rule_2d720dfe8d41_34 (e : Evidence) :
    ((review check_2d720dfe8d41_34 e).1 = .refer check_2d720dfe8d41_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2d720dfe8d41_34.first = .yes) ∧
    ((review check_2d720dfe8d41_34 e).2 = .refer check_2d720dfe8d41_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2d720dfe8d41_34.second = .yes ∧ additional check_2d720dfe8d41_34 e = .yes) :=
  review_iff check_2d720dfe8d41_34 e
set_option maxRecDepth 4096 in
example : tests check_2d720dfe8d41_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第四十八条（节选）　国务院价格主管部门和省价格主管部门对收费标准已作规定的，按其规定执行；未作规定的，由当事人协商议定。
两处明示条件及对应事项核对
-/
def check_71241f330ea1_48 : Rule :=
  ⟨"国务院价格主管部门和省价格主管部门对收费标准已作规定的", "按其规定执行", "未作规定的", "由当事人协商议定", .independent⟩
theorem rule_71241f330ea1_48 (e : Evidence) :
    ((review check_71241f330ea1_48 e).1 = .refer check_71241f330ea1_48.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_71241f330ea1_48.first = .yes) ∧
    ((review check_71241f330ea1_48 e).2 = .refer check_71241f330ea1_48.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_71241f330ea1_48.second = .yes ∧ additional check_71241f330ea1_48 e = .yes) :=
  review_iff check_71241f330ea1_48 e
set_option maxRecDepth 4096 in
example : tests check_71241f330ea1_48 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第四十九条（节选）　有关部门和单位工作人员违反本条例规定，妨碍和阻挠法律援助人员依法开展法律援助工作的，由其所在单位给予批评教育；情节严重的，依法给予处分。
程度条件与前段情形分开核对
-/
def check_78fa0e06bc4f_49 : Rule :=
  ⟨"有关部门和单位工作人员违反本条例规定，妨碍和阻挠法律援助人员依法开展法律援助工作的", "由其所在单位给予批评教育", "情节严重的", "依法给予处分", .degree⟩
theorem rule_78fa0e06bc4f_49 (e : Evidence) :
    ((review check_78fa0e06bc4f_49 e).1 = .refer check_78fa0e06bc4f_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_78fa0e06bc4f_49.first = .yes) ∧
    ((review check_78fa0e06bc4f_49 e).2 = .refer check_78fa0e06bc4f_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_78fa0e06bc4f_49.second = .yes ∧ additional check_78fa0e06bc4f_49 e = .yes) :=
  review_iff check_78fa0e06bc4f_49 e
set_option maxRecDepth 4096 in
example : tests check_78fa0e06bc4f_49 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第三十条（节选）　原土地使用权以有偿方式取得的，不收取海域使用金；原土地使用权以划拨方式取得的，收取海域使用金。
两处明示条件及对应事项核对
-/
def check_67c069c82dd8_30 : Rule :=
  ⟨"原土地使用权以有偿方式取得的", "不收取海域使用金", "原土地使用权以划拨方式取得的", "收取海域使用金", .independent⟩
theorem rule_67c069c82dd8_30 (e : Evidence) :
    ((review check_67c069c82dd8_30 e).1 = .refer check_67c069c82dd8_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_67c069c82dd8_30.first = .yes) ∧
    ((review check_67c069c82dd8_30 e).2 = .refer check_67c069c82dd8_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_67c069c82dd8_30.second = .yes ∧ additional check_67c069c82dd8_30 e = .yes) :=
  review_iff check_67c069c82dd8_30 e
set_option maxRecDepth 4096 in
example : tests check_67c069c82dd8_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第六十三条（节选）　电子商务平台内的经营者、专业市场商户、展会参展方侵犯知识产权给权利人造成损失的，依法承担法律责任；电子商务平台经营者、专业市场主办方、展会主办方或者承办方未履行知识产权保护义务的，依法承担相应法律责任。
两处明示条件及对应事项核对
-/
def check_e6bc2931737d_63 : Rule :=
  ⟨"电子商务平台内的经营者、专业市场商户、展会参展方侵犯知识产权给权利人造成损失的", "依法承担法律责任", "电子商务平台经营者、专业市场主办方、展会主办方或者承办方未履行知识产权保护义务的", "依法承担相应法律责任", .independent⟩
theorem rule_e6bc2931737d_63 (e : Evidence) :
    ((review check_e6bc2931737d_63 e).1 = .refer check_e6bc2931737d_63.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e6bc2931737d_63.first = .yes) ∧
    ((review check_e6bc2931737d_63 e).2 = .refer check_e6bc2931737d_63.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e6bc2931737d_63.second = .yes ∧ additional check_e6bc2931737d_63 e = .yes) :=
  review_iff check_e6bc2931737d_63 e
set_option maxRecDepth 4096 in
example : tests check_e6bc2931737d_63 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
