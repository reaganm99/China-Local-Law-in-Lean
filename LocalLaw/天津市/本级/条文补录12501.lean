import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十六条（节选）　代表要求在大会全体会议上发言的，应当在举行大会发言的全体会议前向秘书处报名，由大会执行主席安排发言顺序；在大会全体会议上临时要求发言的，经大会执行主席许可，始得发言。
两处明示条件及对应事项核对
-/
def check_afc2181346ad_66 : Rule :=
  ⟨"代表要求在大会全体会议上发言的", "应当在举行大会发言的全体会议前向秘书处报名，由大会执行主席安排发言顺序", "在大会全体会议上临时要求发言的", "经大会执行主席许可，始得发言", .independent⟩
theorem rule_afc2181346ad_66 (e : Evidence) :
    ((review check_afc2181346ad_66 e).1 = .refer check_afc2181346ad_66.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_afc2181346ad_66.first = .yes) ∧
    ((review check_afc2181346ad_66 e).2 = .refer check_afc2181346ad_66.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_afc2181346ad_66.second = .yes ∧ additional check_afc2181346ad_66 e = .yes) :=
  review_iff check_afc2181346ad_66 e
set_option maxRecDepth 4096 in
example : tests check_afc2181346ad_66 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第三十八条（节选）　经预选确定的，按得票多少顺序排列；票数相等的，按姓名笔画顺序排列。
两处明示条件及对应事项核对
-/
def check_6c08b68ed8d9_38 : Rule :=
  ⟨"经预选确定的", "按得票多少顺序排列", "票数相等的", "按姓名笔画顺序排列", .independent⟩
theorem rule_6c08b68ed8d9_38 (e : Evidence) :
    ((review check_6c08b68ed8d9_38 e).1 = .refer check_6c08b68ed8d9_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6c08b68ed8d9_38.first = .yes) ∧
    ((review check_6c08b68ed8d9_38 e).2 = .refer check_6c08b68ed8d9_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6c08b68ed8d9_38.second = .yes ∧ additional check_6c08b68ed8d9_38 e = .yes) :=
  review_iff check_6c08b68ed8d9_38 e
set_option maxRecDepth 4096 in
example : tests check_6c08b68ed8d9_38 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第三十条（节选）　单位或者单位食堂违反本规定，造成严重食品浪费的，由相关主管部门给予通报批评；情节严重的，对负有责任的领导人员和直接责任人员，由有权机关根据情节依法给予处理。
程度条件与前段情形分开核对
-/
def check_6a6e1f1f0643_30 : Rule :=
  ⟨"单位或者单位食堂违反本规定，造成严重食品浪费的", "由相关主管部门给予通报批评", "情节严重的", "对负有责任的领导人员和直接责任人员，由有权机关根据情节依法给予处理", .degree⟩
theorem rule_6a6e1f1f0643_30 (e : Evidence) :
    ((review check_6a6e1f1f0643_30 e).1 = .refer check_6a6e1f1f0643_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6a6e1f1f0643_30.first = .yes) ∧
    ((review check_6a6e1f1f0643_30 e).2 = .refer check_6a6e1f1f0643_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6a6e1f1f0643_30.second = .yes ∧ additional check_6a6e1f1f0643_30 e = .yes) :=
  review_iff check_6a6e1f1f0643_30 e
set_option maxRecDepth 4096 in
example : tests check_6a6e1f1f0643_30 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第三十三条（节选）　经鉴定，商品房有安全使用质量问题的，鉴定费用由房地产开发企业承担；没有安全使用质量问题的，鉴定费用由购房人承担。
两处明示条件及对应事项核对
-/
def check_9e9379235293_33 : Rule :=
  ⟨"经鉴定，商品房有安全使用质量问题的", "鉴定费用由房地产开发企业承担", "没有安全使用质量问题的", "鉴定费用由购房人承担", .independent⟩
theorem rule_9e9379235293_33 (e : Evidence) :
    ((review check_9e9379235293_33 e).1 = .refer check_9e9379235293_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9e9379235293_33.first = .yes) ∧
    ((review check_9e9379235293_33 e).2 = .refer check_9e9379235293_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9e9379235293_33.second = .yes ∧ additional check_9e9379235293_33 e = .yes) :=
  review_iff check_9e9379235293_33 e
set_option maxRecDepth 4096 in
example : tests check_9e9379235293_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第七十六条（节选）　在乡、村庄规划区范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡、镇人民政府责令停止建设、限期改正；拒不停止建设或者逾期不改正的，由乡、镇人民政府强制拆除。
后续条件和初始情形分开核对
-/
def check_c2f1437f4504_76 : Rule :=
  ⟨"在乡、村庄规划区范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "由乡、镇人民政府责令停止建设、限期改正", "拒不停止建设或者逾期不改正的", "由乡、镇人民政府强制拆除", .later⟩
theorem rule_c2f1437f4504_76 (e : Evidence) :
    ((review check_c2f1437f4504_76 e).1 = .refer check_c2f1437f4504_76.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c2f1437f4504_76.first = .yes) ∧
    ((review check_c2f1437f4504_76 e).2 = .refer check_c2f1437f4504_76.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c2f1437f4504_76.second = .yes ∧ additional check_c2f1437f4504_76 e = .yes) :=
  review_iff check_c2f1437f4504_76 e
set_option maxRecDepth 4096 in
example : tests check_c2f1437f4504_76 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十六条（节选）　再就业后继续缴纳基本养老保险费的，前后缴纳基本养老保险费的年限合并计算；未再就业的，在达到国家规定的退休年龄时，按照缴费年限享受基本养老保险待遇。
两处明示条件及对应事项核对
-/
def check_8f06f2d45a09_26 : Rule :=
  ⟨"再就业后继续缴纳基本养老保险费的", "前后缴纳基本养老保险费的年限合并计算", "未再就业的", "在达到国家规定的退休年龄时，按照缴费年限享受基本养老保险待遇", .independent⟩
theorem rule_8f06f2d45a09_26 (e : Evidence) :
    ((review check_8f06f2d45a09_26 e).1 = .refer check_8f06f2d45a09_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8f06f2d45a09_26.first = .yes) ∧
    ((review check_8f06f2d45a09_26 e).2 = .refer check_8f06f2d45a09_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8f06f2d45a09_26.second = .yes ∧ additional check_8f06f2d45a09_26 e = .yes) :=
  review_iff check_8f06f2d45a09_26 e
set_option maxRecDepth 4096 in
example : tests check_8f06f2d45a09_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第五十二条（节选）　教师介绍或者组织学生参加有偿家教、利用职务便利谋取私利的，由所在学校批评教育；情节严重的，依法给予处分。
程度条件与前段情形分开核对
-/
def check_a5d0d9d206bc_52 : Rule :=
  ⟨"教师介绍或者组织学生参加有偿家教、利用职务便利谋取私利的", "由所在学校批评教育", "情节严重的", "依法给予处分", .degree⟩
theorem rule_a5d0d9d206bc_52 (e : Evidence) :
    ((review check_a5d0d9d206bc_52 e).1 = .refer check_a5d0d9d206bc_52.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5d0d9d206bc_52.first = .yes) ∧
    ((review check_a5d0d9d206bc_52 e).2 = .refer check_a5d0d9d206bc_52.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a5d0d9d206bc_52.second = .yes ∧ additional check_a5d0d9d206bc_52 e = .yes) :=
  review_iff check_a5d0d9d206bc_52 e
set_option maxRecDepth 4096 in
example : tests check_a5d0d9d206bc_52 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第二十六条（节选）　负责控制吸烟工作监督执法的行政管理部门及其工作人员在控制吸烟工作中，不依法履行职责或者滥用职权、徇私舞弊的，对直接负责的主管人员和直接责任人员给予批评教育；情节严重的，依法给予处分。
程度条件与前段情形分开核对
-/
def check_50f9571e3ab5_26 : Rule :=
  ⟨"负责控制吸烟工作监督执法的行政管理部门及其工作人员在控制吸烟工作中，不依法履行职责或者滥用职权、徇私舞弊的", "对直接负责的主管人员和直接责任人员给予批评教育", "情节严重的", "依法给予处分", .degree⟩
theorem rule_50f9571e3ab5_26 (e : Evidence) :
    ((review check_50f9571e3ab5_26 e).1 = .refer check_50f9571e3ab5_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_50f9571e3ab5_26.first = .yes) ∧
    ((review check_50f9571e3ab5_26 e).2 = .refer check_50f9571e3ab5_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_50f9571e3ab5_26.second = .yes ∧ additional check_50f9571e3ab5_26 e = .yes) :=
  review_iff check_50f9571e3ab5_26 e
set_option maxRecDepth 4096 in
example : tests check_50f9571e3ab5_26 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第三十四条（节选）　主任暂缺的，由一名得票多的副主任临时主持村务工作；主任和副主任都暂缺的，由一名得票多的委员临时主持村务工作，直至选出主任为止。
两处明示条件及对应事项核对
-/
def check_86e101a0c174_34 : Rule :=
  ⟨"主任暂缺的", "由一名得票多的副主任临时主持村务工作", "主任和副主任都暂缺的", "由一名得票多的委员临时主持村务工作，直至选出主任为止", .independent⟩
theorem rule_86e101a0c174_34 (e : Evidence) :
    ((review check_86e101a0c174_34 e).1 = .refer check_86e101a0c174_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_86e101a0c174_34.first = .yes) ∧
    ((review check_86e101a0c174_34 e).2 = .refer check_86e101a0c174_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_86e101a0c174_34.second = .yes ∧ additional check_86e101a0c174_34 e = .yes) :=
  review_iff check_86e101a0c174_34 e
set_option maxRecDepth 4096 in
example : tests check_86e101a0c174_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第四十五条（节选）　在解决消费争议时，经营者与消费者的约定或者向消费者作出承诺的内容，有利于维护消费者合法权益，并且符合法律、法规强制性规定的，应当按照约定或者承诺执行；约定或者承诺的内容，不利于维护消费者合法权益，并且不符合法律、法规强制性规定的，按照法律、法规的规定执行。
两处明示条件及对应事项核对
-/
def check_25aa9dd86caf_45 : Rule :=
  ⟨"在解决消费争议时，经营者与消费者的约定或者向消费者作出承诺的内容，有利于维护消费者合法权益，并且符合法律、法规强制性规定的", "应当按照约定或者承诺执行", "约定或者承诺的内容，不利于维护消费者合法权益，并且不符合法律、法规强制性规定的", "按照法律、法规的规定执行", .independent⟩
theorem rule_25aa9dd86caf_45 (e : Evidence) :
    ((review check_25aa9dd86caf_45 e).1 = .refer check_25aa9dd86caf_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_25aa9dd86caf_45.first = .yes) ∧
    ((review check_25aa9dd86caf_45 e).2 = .refer check_25aa9dd86caf_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_25aa9dd86caf_45.second = .yes ∧ additional check_25aa9dd86caf_45 e = .yes) :=
  review_iff check_25aa9dd86caf_45 e
set_option maxRecDepth 4096 in
example : tests check_25aa9dd86caf_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
