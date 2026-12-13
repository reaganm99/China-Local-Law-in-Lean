import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十二条（节选）　列入常务委员会会议建议议程的报告，主任会议可以先交有关专门委员会提出审查报告或者常务委员会有关工作机构提出审查意见，再由主任会议决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_f9fdba8a2601_32 : Rule :=
  ⟨"列入常务委员会会议建议议程的报告，主任会议可以先交有关专门委员会提出审查报告或者常务委员会有关工作机构提出审查意见，再由主任会议决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_f9fdba8a2601_32 (e : Evidence) :
    review check_f9fdba8a2601_32 e = .confirmed ↔ e.scope check_f9fdba8a2601_32.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f9fdba8a2601_32.send = .yes ∧ e.recipient check_f9fdba8a2601_32.office = .yes ∧
      e.purpose check_f9fdba8a2601_32.act = .yes ∧ outcome check_f9fdba8a2601_32 e = .yes :=
  confirmed_iff check_f9fdba8a2601_32 e
example : tests check_f9fdba8a2601_32 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二十一条（节选）　因特殊需要必须拆除历史建筑的，由所在地城市、县人民政府住房城乡建设主管部门会同同级文物主管部门提出审查意见，报自治区人民政府住房城乡建设主管部门会同同级文物主管部门批准。
报请批准或通过与结果记录
-/
def check_db524b3a98be_21 : Rule :=
  ⟨"因特殊需要必须拆除历史建筑的，由所在地城市、县人民政府住房城乡建设主管部门会同同级文物主管部门提出审查意见，", "报", "自治区人民政府住房城乡建设主管部门会同同级文物主管部门", "批准", .approval⟩
theorem rule_db524b3a98be_21 (e : Evidence) :
    review check_db524b3a98be_21 e = .confirmed ↔ e.scope check_db524b3a98be_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_db524b3a98be_21.send = .yes ∧ e.recipient check_db524b3a98be_21.office = .yes ∧
      e.purpose check_db524b3a98be_21.act = .yes ∧ outcome check_db524b3a98be_21 e = .yes :=
  confirmed_iff check_db524b3a98be_21 e
example : tests check_db524b3a98be_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十六条（节选）　确需围垦的，应当进行科学论证，经自治区水行政主管部门审查同意后，报自治区人民政府审批。
送交审议或审核与办理记录
-/
def check_8786994bacf9_36 : Rule :=
  ⟨"确需围垦的，应当进行科学论证，经自治区水行政主管部门审查同意后，", "报", "自治区人民政府", "审批", .review⟩
theorem rule_8786994bacf9_36 (e : Evidence) :
    review check_8786994bacf9_36 e = .confirmed ↔ e.scope check_8786994bacf9_36.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8786994bacf9_36.send = .yes ∧ e.recipient check_8786994bacf9_36.office = .yes ∧
      e.purpose check_8786994bacf9_36.act = .yes ∧ outcome check_8786994bacf9_36 e = .yes :=
  confirmed_iff check_8786994bacf9_36 e
example : tests check_8786994bacf9_36 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十四条（节选）　宗教教职人员担任或者离任宗教活动场所主要教职，经所在地本宗教的宗教团体同意后，由该宗教活动场所报县级以上人民政府宗教事务部门备案。
备案报送与收件事实
-/
def check_bffa01816302_34 : Rule :=
  ⟨"宗教教职人员担任或者离任宗教活动场所主要教职，经所在地本宗教的宗教团体同意后，由该宗教活动场所", "报", "县级以上人民政府宗教事务部门", "备案", .filing⟩
theorem rule_bffa01816302_34 (e : Evidence) :
    review check_bffa01816302_34 e = .confirmed ↔ e.scope check_bffa01816302_34.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_bffa01816302_34.send = .yes ∧ e.recipient check_bffa01816302_34.office = .yes ∧
      e.purpose check_bffa01816302_34.act = .yes ∧ outcome check_bffa01816302_34 e = .yes :=
  confirmed_iff check_bffa01816302_34 e
example : tests check_bffa01816302_34 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十一条（节选）　财政经济委员会或者常务委员会有关工作机构应当根据常务委员会组成人员的审议意见，拟定批准决算的决议草案，经主任会议决定提请常务委员会表决。
交付表决与表决记录
-/
def check_6b08f83b555a_21 : Rule :=
  ⟨"财政经济委员会或者常务委员会有关工作机构应当根据常务委员会组成人员的审议意见，拟定批准决算的决议草案，经主任会议决定", "提请", "常务委员会", "表决", .vote⟩
theorem rule_6b08f83b555a_21 (e : Evidence) :
    review check_6b08f83b555a_21 e = .confirmed ↔ e.scope check_6b08f83b555a_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_6b08f83b555a_21.send = .yes ∧ e.recipient check_6b08f83b555a_21.office = .yes ∧
      e.purpose check_6b08f83b555a_21.act = .yes ∧ outcome check_6b08f83b555a_21 e = .yes :=
  confirmed_iff check_6b08f83b555a_21 e
example : tests check_6b08f83b555a_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十五条（节选）　常务委员会举行会议的二十日前，有关专门委员会或者常务委员会有关工作机构应当将执法检查报告交常务委员会办事机构，经主任会议决定提请常务委员会审议。
送交审议或审核与办理记录
-/
def check_6b08f83b555a_45 : Rule :=
  ⟨"常务委员会举行会议的二十日前，有关专门委员会或者常务委员会有关工作机构应当将执法检查报告交常务委员会办事机构，经主任会议决定", "提请", "常务委员会", "审议", .review⟩
theorem rule_6b08f83b555a_45 (e : Evidence) :
    review check_6b08f83b555a_45 e = .confirmed ↔ e.scope check_6b08f83b555a_45.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_6b08f83b555a_45.send = .yes ∧ e.recipient check_6b08f83b555a_45.office = .yes ∧
      e.purpose check_6b08f83b555a_45.act = .yes ∧ outcome check_6b08f83b555a_45 e = .yes :=
  confirmed_iff check_6b08f83b555a_45 e
example : tests check_6b08f83b555a_45 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十四条（节选）　标志说明应当报送自治区文物行政部门会同语言文字工作部门审定。
送交审议或审核与办理记录
-/
def check_65f87b0c8753_14 : Rule :=
  ⟨"标志说明应当", "报送", "自治区文物行政部门会同语言文字工作部门", "审定", .review⟩
theorem rule_65f87b0c8753_14 (e : Evidence) :
    review check_65f87b0c8753_14 e = .confirmed ↔ e.scope check_65f87b0c8753_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_65f87b0c8753_14.send = .yes ∧ e.recipient check_65f87b0c8753_14.office = .yes ∧
      e.purpose check_65f87b0c8753_14.act = .yes ∧ outcome check_65f87b0c8753_14 e = .yes :=
  confirmed_iff check_65f87b0c8753_14 e
example : tests check_65f87b0c8753_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十八条（节选）　借用国有馆藏一级文物的，应当经国务院文物行政部门批准；借用国有馆藏二、三级和非国有馆藏一级文物的，应当经自治区文物行政部门批准；借用国有馆藏一般文物的，由主管该馆的文物行政部门批准，并报自治区文物行政部门备案。
备案报送与收件事实
-/
def check_65f87b0c8753_28 : Rule :=
  ⟨"借用国有馆藏一级文物的，应当经国务院文物行政部门批准；借用国有馆藏二、三级和非国有馆藏一级文物的，应当经自治区文物行政部门批准；借用国有馆藏一般文物的，由主管该馆的文物行政部门批准，并", "报", "自治区文物行政部门", "备案", .filing⟩
theorem rule_65f87b0c8753_28 (e : Evidence) :
    review check_65f87b0c8753_28 e = .confirmed ↔ e.scope check_65f87b0c8753_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_65f87b0c8753_28.send = .yes ∧ e.recipient check_65f87b0c8753_28.office = .yes ∧
      e.purpose check_65f87b0c8753_28.act = .yes ∧ outcome check_65f87b0c8753_28 e = .yes :=
  confirmed_iff check_65f87b0c8753_28 e
example : tests check_65f87b0c8753_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十八条（节选）　河道、湖泊和水工程的管理和保护范围，由有关水行政主管部门或者流域管理机构、水工程管理单位勘查并提出方案，报县级以上人民政府批准。
报请批准或通过与结果记录
-/
def check_c4b4ccb13a8e_18 : Rule :=
  ⟨"河道、湖泊和水工程的管理和保护范围，由有关水行政主管部门或者流域管理机构、水工程管理单位勘查并提出方案，", "报", "县级以上人民政府", "批准", .approval⟩
theorem rule_c4b4ccb13a8e_18 (e : Evidence) :
    review check_c4b4ccb13a8e_18 e = .confirmed ↔ e.scope check_c4b4ccb13a8e_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c4b4ccb13a8e_18.send = .yes ∧ e.recipient check_c4b4ccb13a8e_18.office = .yes ∧
      e.purpose check_c4b4ccb13a8e_18.act = .yes ∧ outcome check_c4b4ccb13a8e_18 e = .yes :=
  confirmed_iff check_c4b4ccb13a8e_18 e
example : tests check_c4b4ccb13a8e_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十五条（节选）　旅游景区（点）应当编制旅游景区（点）规划，经所在地县（市）人民政府文化和旅游主管部门审查，报本级人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_75d03c0d81c4_15 : Rule :=
  ⟨"旅游景区（点）应当编制旅游景区（点）规划，经所在地县（市）人民政府文化和旅游主管部门审查，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_75d03c0d81c4_15 (e : Evidence) :
    review check_75d03c0d81c4_15 e = .confirmed ↔ e.scope check_75d03c0d81c4_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_75d03c0d81c4_15.send = .yes ∧ e.recipient check_75d03c0d81c4_15.office = .yes ∧
      e.purpose check_75d03c0d81c4_15.act = .yes ∧ outcome check_75d03c0d81c4_15 e = .yes :=
  confirmed_iff check_75d03c0d81c4_15 e
example : tests check_75d03c0d81c4_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十二条（节选）　开发区内企业的变更、歇业或终止经营，应到工商、税务等部门办理相应的手续，并报管委会备案。
备案报送与收件事实
-/
def check_a07bc7351f03_22 : Rule :=
  ⟨"开发区内企业的变更、歇业或终止经营，应到工商、税务等部门办理相应的手续，并", "报", "管委会", "备案", .filing⟩
theorem rule_a07bc7351f03_22 (e : Evidence) :
    review check_a07bc7351f03_22 e = .confirmed ↔ e.scope check_a07bc7351f03_22.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a07bc7351f03_22.send = .yes ∧ e.recipient check_a07bc7351f03_22.office = .yes ∧
      e.purpose check_a07bc7351f03_22.act = .yes ∧ outcome check_a07bc7351f03_22 e = .yes :=
  confirmed_iff check_a07bc7351f03_22 e
example : tests check_a07bc7351f03_22 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
