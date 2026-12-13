import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第三十一条（节选）　职工一方的协商代表在集体协商和签订集体合同过程中有违反本条例相关规定的，企业工会或者上级工会应当责令改正；情节严重的，提请撤销协商代表资格。
程度条件与前段情形分开核对
-/
def check_4f4d54f4ee91_31 : Rule :=
  ⟨"职工一方的协商代表在集体协商和签订集体合同过程中有违反本条例相关规定的", "企业工会或者上级工会应当责令改正", "情节严重的", "提请撤销协商代表资格", .degree⟩
theorem rule_4f4d54f4ee91_31 (e : Evidence) :
    ((review check_4f4d54f4ee91_31 e).1 = .refer check_4f4d54f4ee91_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4f4d54f4ee91_31.first = .yes) ∧
    ((review check_4f4d54f4ee91_31 e).2 = .refer check_4f4d54f4ee91_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4f4d54f4ee91_31.second = .yes ∧ additional check_4f4d54f4ee91_31 e = .yes) :=
  review_iff check_4f4d54f4ee91_31 e
set_option maxRecDepth 4096 in
example : tests check_4f4d54f4ee91_31 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第十八条（节选）　非国有华侨历史文化遗存所有权人下落不明或者权属不清的，由使用人承担保护责任；使用人无法承担保护责任或者没有使用人的，由所在地县（市、区）人民政府指定保护责任人。
两处明示条件及对应事项核对
-/
def check_b7c73e090ffa_18 : Rule :=
  ⟨"非国有华侨历史文化遗存所有权人下落不明或者权属不清的", "由使用人承担保护责任", "使用人无法承担保护责任或者没有使用人的", "由所在地县（市、区）人民政府指定保护责任人", .independent⟩
theorem rule_b7c73e090ffa_18 (e : Evidence) :
    ((review check_b7c73e090ffa_18 e).1 = .refer check_b7c73e090ffa_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b7c73e090ffa_18.first = .yes) ∧
    ((review check_b7c73e090ffa_18 e).2 = .refer check_b7c73e090ffa_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b7c73e090ffa_18.second = .yes ∧ additional check_b7c73e090ffa_18 e = .yes) :=
  review_iff check_b7c73e090ffa_18 e
set_option maxRecDepth 4096 in
example : tests check_b7c73e090ffa_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第五条（节选）　当事人对同一宗土地权属争议达成过两次以上协议的，以最后一次协议为准；同一宗土地权属争议已由人民政府作出处理决定的，当事人的协议无效。
两处明示条件及对应事项核对
-/
def check_e799d3fb3980_5 : Rule :=
  ⟨"当事人对同一宗土地权属争议达成过两次以上协议的", "以最后一次协议为准", "同一宗土地权属争议已由人民政府作出处理决定的", "当事人的协议无效", .independent⟩
theorem rule_e799d3fb3980_5 (e : Evidence) :
    ((review check_e799d3fb3980_5 e).1 = .refer check_e799d3fb3980_5.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e799d3fb3980_5.first = .yes) ∧
    ((review check_e799d3fb3980_5 e).2 = .refer check_e799d3fb3980_5.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e799d3fb3980_5.second = .yes ∧ additional check_e799d3fb3980_5 e = .yes) :=
  review_iff check_e799d3fb3980_5 e
set_option maxRecDepth 4096 in
example : tests check_e799d3fb3980_5 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十三条（节选）　经所在的农村集体经济组织依法组织村民会议或者村民代表会议集体讨论同意后，公开征求本集体经济组织成员或者本村村民的意见，在十五个工作日内无人提出异议或者异议不成立的，报乡（镇）人民政府、街道办事处审核批准；涉及占用农用地的，应当依法办理农用地转用审批手续。
两处明示条件及对应事项核对
-/
def check_a6764ba02342_43 : Rule :=
  ⟨"经所在的农村集体经济组织依法组织村民会议或者村民代表会议集体讨论同意后，公开征求本集体经济组织成员或者本村村民的意见，在十五个工作日内无人提出异议或者异议不成立的", "报乡（镇）人民政府、街道办事处审核批准", "涉及占用农用地的", "应当依法办理农用地转用审批手续", .independent⟩
theorem rule_a6764ba02342_43 (e : Evidence) :
    ((review check_a6764ba02342_43 e).1 = .refer check_a6764ba02342_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a6764ba02342_43.first = .yes) ∧
    ((review check_a6764ba02342_43 e).2 = .refer check_a6764ba02342_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a6764ba02342_43.second = .yes ∧ additional check_a6764ba02342_43 e = .yes) :=
  review_iff check_a6764ba02342_43 e
set_option maxRecDepth 4096 in
example : tests check_a6764ba02342_43 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第四十三条（节选）　志愿服务组织伪造、变造或者使用伪造、变造的志愿服务记录证明的，由民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。
后续条件和初始情形分开核对
-/
def check_6a930fcade2b_43 : Rule :=
  ⟨"志愿服务组织伪造、变造或者使用伪造、变造的志愿服务记录证明的", "由民政部门予以警告，责令限期改正", "逾期不改正的", "责令限期停止活动，并可以向社会和有关单位通报", .later⟩
theorem rule_6a930fcade2b_43 (e : Evidence) :
    ((review check_6a930fcade2b_43 e).1 = .refer check_6a930fcade2b_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6a930fcade2b_43.first = .yes) ∧
    ((review check_6a930fcade2b_43 e).2 = .refer check_6a930fcade2b_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6a930fcade2b_43.second = .yes ∧ additional check_6a930fcade2b_43 e = .yes) :=
  review_iff check_6a930fcade2b_43 e
set_option maxRecDepth 4096 in
example : tests check_6a930fcade2b_43 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第八条（节选）　使用集体所有林地的单位和个人申请林权登记，需要征求林地所有权权利人意见的，林地所有权权利人应当签注意见；拒绝签注意见的，不影响申请林权登记。
两处明示条件及对应事项核对
-/
def check_b1c0ba6a5e92_8 : Rule :=
  ⟨"使用集体所有林地的单位和个人申请林权登记，需要征求林地所有权权利人意见的", "林地所有权权利人应当签注意见", "拒绝签注意见的", "不影响申请林权登记", .independent⟩
theorem rule_b1c0ba6a5e92_8 (e : Evidence) :
    ((review check_b1c0ba6a5e92_8 e).1 = .refer check_b1c0ba6a5e92_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b1c0ba6a5e92_8.first = .yes) ∧
    ((review check_b1c0ba6a5e92_8 e).2 = .refer check_b1c0ba6a5e92_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b1c0ba6a5e92_8.second = .yes ∧ additional check_b1c0ba6a5e92_8 e = .yes) :=
  review_iff check_b1c0ba6a5e92_8 e
set_option maxRecDepth 4096 in
example : tests check_b1c0ba6a5e92_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第二十一条（节选）　国家机关、社会团体、企业事业单位和其他组织不履行本条例规定职责的，由县级以上地方人民政府司法行政部门提出整改意见；逾期不整改的，由同级人民政府予以通报，对直接负责的主管人员和其他直接责任人员依据有关规定给予处分。
后续条件和初始情形分开核对
-/
def check_a256317e1ab8_21 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织不履行本条例规定职责的", "由县级以上地方人民政府司法行政部门提出整改意见", "逾期不整改的", "由同级人民政府予以通报，对直接负责的主管人员和其他直接责任人员依据有关规定给予处分", .later⟩
theorem rule_a256317e1ab8_21 (e : Evidence) :
    ((review check_a256317e1ab8_21 e).1 = .refer check_a256317e1ab8_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a256317e1ab8_21.first = .yes) ∧
    ((review check_a256317e1ab8_21 e).2 = .refer check_a256317e1ab8_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a256317e1ab8_21.second = .yes ∧ additional check_a256317e1ab8_21 e = .yes) :=
  review_iff check_a256317e1ab8_21 e
set_option maxRecDepth 4096 in
example : tests check_a256317e1ab8_21 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第二十八条（节选）　违反本条例第十条第四款、第二十条第三款规定，登记机构、相关单位及工作人员泄露捐献人登记事项的，由主管部门或者工作人员所在单位给予批评教育；情节严重的，对负有直接责任的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_4c08378a8bc7_28 : Rule :=
  ⟨"违反本条例第十条第四款、第二十条第三款规定，登记机构、相关单位及工作人员泄露捐献人登记事项的", "由主管部门或者工作人员所在单位给予批评教育", "情节严重的", "对负有直接责任的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_4c08378a8bc7_28 (e : Evidence) :
    ((review check_4c08378a8bc7_28 e).1 = .refer check_4c08378a8bc7_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4c08378a8bc7_28.first = .yes) ∧
    ((review check_4c08378a8bc7_28 e).2 = .refer check_4c08378a8bc7_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4c08378a8bc7_28.second = .yes ∧ additional check_4c08378a8bc7_28 e = .yes) :=
  review_iff check_4c08378a8bc7_28 e
set_option maxRecDepth 4096 in
example : tests check_4c08378a8bc7_28 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
