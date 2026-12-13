import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第四条（节选）　2.会议期间，临时因特殊原因不能参加全体会议、联组会议、分组会议需请假一天及一天以上的，应当及时向代表团团长提出，经团长签署意见后，由代表团工作机构报大会秘书处，大会秘书处汇总后报大会主席团秘书长审批；分组会议需请假半天及半天以内的，由代表团团长审批，报大会秘书处备案，请假情况由主席团秘书处适时进行通报。
两处明示条件及对应事项核对
-/
def check_a595edca2ff9_4 : Rule :=
  ⟨"2.会议期间，临时因特殊原因不能参加全体会议、联组会议、分组会议需请假一天及一天以上的", "应当及时向代表团团长提出，经团长签署意见后，由代表团工作机构报大会秘书处，大会秘书处汇总后报大会主席团秘书长审批", "分组会议需请假半天及半天以内的", "由代表团团长审批，报大会秘书处备案，请假情况由主席团秘书处适时进行通报", .independent⟩
theorem rule_a595edca2ff9_4 (e : Evidence) :
    ((review check_a595edca2ff9_4 e).1 = .refer check_a595edca2ff9_4.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a595edca2ff9_4.first = .yes) ∧
    ((review check_a595edca2ff9_4 e).2 = .refer check_a595edca2ff9_4.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a595edca2ff9_4.second = .yes ∧ additional check_a595edca2ff9_4 e = .yes) :=
  review_iff check_a595edca2ff9_4 e
set_option maxRecDepth 4096 in
example : tests check_a595edca2ff9_4 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第十五条（节选）　常委会组成人员未经批准两次不出席人民代表大会会议的，其代表资格终止；在一个任期内连续两年参加人民代表大会不做发言也不提交意见建议的，由常委会主任或主持日常工作的副主任进行约谈，予以沟通提醒。
两处明示条件及对应事项核对
-/
def check_9617f1cc44be_15 : Rule :=
  ⟨"常委会组成人员未经批准两次不出席人民代表大会会议的", "其代表资格终止", "在一个任期内连续两年参加人民代表大会不做发言也不提交意见建议的", "由常委会主任或主持日常工作的副主任进行约谈，予以沟通提醒", .independent⟩
theorem rule_9617f1cc44be_15 (e : Evidence) :
    ((review check_9617f1cc44be_15 e).1 = .refer check_9617f1cc44be_15.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9617f1cc44be_15.first = .yes) ∧
    ((review check_9617f1cc44be_15 e).2 = .refer check_9617f1cc44be_15.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9617f1cc44be_15.second = .yes ∧ additional check_9617f1cc44be_15 e = .yes) :=
  review_iff check_9617f1cc44be_15 e
set_option maxRecDepth 4096 in
example : tests check_9617f1cc44be_15 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十二条（节选）　代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言顺序；在大会全体会议上临时要求发言的，经大会执行主席许可，始得发言。
两处明示条件及对应事项核对
-/
def check_b84ce2eb02a2_62 : Rule :=
  ⟨"代表要求在大会全体会议上发言的", "应当在会前向大会秘书处报名，由大会执行主席安排发言顺序", "在大会全体会议上临时要求发言的", "经大会执行主席许可，始得发言", .independent⟩
theorem rule_b84ce2eb02a2_62 (e : Evidence) :
    ((review check_b84ce2eb02a2_62 e).1 = .refer check_b84ce2eb02a2_62.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b84ce2eb02a2_62.first = .yes) ∧
    ((review check_b84ce2eb02a2_62 e).2 = .refer check_b84ce2eb02a2_62.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b84ce2eb02a2_62.second = .yes ∧ additional check_b84ce2eb02a2_62 e = .yes) :=
  review_iff check_b84ce2eb02a2_62 e
set_option maxRecDepth 4096 in
example : tests check_b84ce2eb02a2_62 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第三十九条（节选）　人力资源和社会保障主管部门及其工作人员不依法履行工资集体协商相关职责的，由其所在单位或者上级主管机关责令改正；情节严重的，依法给予处分。
程度条件与前段情形分开核对
-/
def check_2e4dd505878b_39 : Rule :=
  ⟨"人力资源和社会保障主管部门及其工作人员不依法履行工资集体协商相关职责的", "由其所在单位或者上级主管机关责令改正", "情节严重的", "依法给予处分", .degree⟩
theorem rule_2e4dd505878b_39 (e : Evidence) :
    ((review check_2e4dd505878b_39 e).1 = .refer check_2e4dd505878b_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2e4dd505878b_39.first = .yes) ∧
    ((review check_2e4dd505878b_39 e).2 = .refer check_2e4dd505878b_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2e4dd505878b_39.second = .yes ∧ additional check_2e4dd505878b_39 e = .yes) :=
  review_iff check_2e4dd505878b_39 e
set_option maxRecDepth 4096 in
example : tests check_2e4dd505878b_39 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第四十三条（节选）　无法律、法规依据向房地产开发企业或者房地产权利人收费的，由收费行政主管机关或者其上级机关责令退回所收的钱款；情节严重的，对直接责任人员给予处分。
程度条件与前段情形分开核对
-/
def check_fbe7b8f32a14_43 : Rule :=
  ⟨"无法律、法规依据向房地产开发企业或者房地产权利人收费的", "由收费行政主管机关或者其上级机关责令退回所收的钱款", "情节严重的", "对直接责任人员给予处分", .degree⟩
theorem rule_fbe7b8f32a14_43 (e : Evidence) :
    ((review check_fbe7b8f32a14_43 e).1 = .refer check_fbe7b8f32a14_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fbe7b8f32a14_43.first = .yes) ∧
    ((review check_fbe7b8f32a14_43 e).2 = .refer check_fbe7b8f32a14_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fbe7b8f32a14_43.second = .yes ∧ additional check_fbe7b8f32a14_43 e = .yes) :=
  review_iff check_fbe7b8f32a14_43 e
set_option maxRecDepth 4096 in
example : tests check_fbe7b8f32a14_43 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十一条（节选）　质询案以口头答复的，由受质询机关的负责人到会答复；质询案以书面答复的，由受质询机关的负责人签署。
两处明示条件及对应事项核对
-/
def check_29cdf146ee94_41 : Rule :=
  ⟨"质询案以口头答复的", "由受质询机关的负责人到会答复", "质询案以书面答复的", "由受质询机关的负责人签署", .independent⟩
theorem rule_29cdf146ee94_41 (e : Evidence) :
    ((review check_29cdf146ee94_41 e).1 = .refer check_29cdf146ee94_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_29cdf146ee94_41.first = .yes) ∧
    ((review check_29cdf146ee94_41 e).2 = .refer check_29cdf146ee94_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_29cdf146ee94_41.second = .yes ∧ additional check_29cdf146ee94_41 e = .yes) :=
  review_iff check_29cdf146ee94_41 e
set_option maxRecDepth 4096 in
example : tests check_29cdf146ee94_41 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第三十八条（节选）　情节严重的，责令暂停代理业务，停业整顿；因违规行为被降低资格等级或者收回资格证书的，在三年内不受理其资格申请。
两处明示条件及对应事项核对
-/
def check_d9776e78a871_38 : Rule :=
  ⟨"情节严重的", "责令暂停代理业务，停业整顿", "因违规行为被降低资格等级或者收回资格证书的", "在三年内不受理其资格申请", .independent⟩
theorem rule_d9776e78a871_38 (e : Evidence) :
    ((review check_d9776e78a871_38 e).1 = .refer check_d9776e78a871_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d9776e78a871_38.first = .yes) ∧
    ((review check_d9776e78a871_38 e).2 = .refer check_d9776e78a871_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d9776e78a871_38.second = .yes ∧ additional check_d9776e78a871_38 e = .yes) :=
  review_iff check_d9776e78a871_38 e
set_option maxRecDepth 4096 in
example : tests check_d9776e78a871_38 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第三十四条（节选）　道路划分为机动车道、非机动车道和人行道的，机动车、非机动车、行人实行分道通行；没有划分机动车道、非机动车道和人行道的，机动车应当在道路中间通行，非机动车和行人应当在道路两侧通行。
两处明示条件及对应事项核对
-/
def check_066e86fbdc3a_34 : Rule :=
  ⟨"道路划分为机动车道、非机动车道和人行道的", "机动车、非机动车、行人实行分道通行", "没有划分机动车道、非机动车道和人行道的", "机动车应当在道路中间通行，非机动车和行人应当在道路两侧通行", .independent⟩
theorem rule_066e86fbdc3a_34 (e : Evidence) :
    ((review check_066e86fbdc3a_34 e).1 = .refer check_066e86fbdc3a_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_066e86fbdc3a_34.first = .yes) ∧
    ((review check_066e86fbdc3a_34 e).2 = .refer check_066e86fbdc3a_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_066e86fbdc3a_34.second = .yes ∧ additional check_066e86fbdc3a_34 e = .yes) :=
  review_iff check_066e86fbdc3a_34 e
set_option maxRecDepth 4096 in
example : tests check_066e86fbdc3a_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第二十八条（节选）　收回的选票数，等于或者少于发出选票数的，选举有效；多于发出选票数的，选举无效。
两处明示条件及对应事项核对
-/
def check_a93a589f7836_28 : Rule :=
  ⟨"收回的选票数，等于或者少于发出选票数的", "选举有效", "多于发出选票数的", "选举无效", .independent⟩
theorem rule_a93a589f7836_28 (e : Evidence) :
    ((review check_a93a589f7836_28 e).1 = .refer check_a93a589f7836_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a93a589f7836_28.first = .yes) ∧
    ((review check_a93a589f7836_28 e).2 = .refer check_a93a589f7836_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a93a589f7836_28.second = .yes ∧ additional check_a93a589f7836_28 e = .yes) :=
  review_iff check_a93a589f7836_28 e
set_option maxRecDepth 4096 in
example : tests check_a93a589f7836_28 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第十二条（节选）　国家出资勘查的，国家委托勘查的单位为探矿权申请人；合资、合作勘查的，探矿权申请人由合同约定。
两处明示条件及对应事项核对
-/
def check_06a1ef19c08b_12 : Rule :=
  ⟨"国家出资勘查的", "国家委托勘查的单位为探矿权申请人", "合资、合作勘查的", "探矿权申请人由合同约定", .independent⟩
theorem rule_06a1ef19c08b_12 (e : Evidence) :
    ((review check_06a1ef19c08b_12 e).1 = .refer check_06a1ef19c08b_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_06a1ef19c08b_12.first = .yes) ∧
    ((review check_06a1ef19c08b_12 e).2 = .refer check_06a1ef19c08b_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_06a1ef19c08b_12.second = .yes ∧ additional check_06a1ef19c08b_12 e = .yes) :=
  review_iff check_06a1ef19c08b_12 e
set_option maxRecDepth 4096 in
example : tests check_06a1ef19c08b_12 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
