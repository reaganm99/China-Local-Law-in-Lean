import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十条（节选）　主任委员、副主任委员由主席团在主席团成员中提名，委员由主席团在本届的人民代表大会代表中提名，一并提请本级人民代表大会每届第一次会议通过，行使职权至本届人民代表大会任期届满为止。
报请批准或通过与结果记录
-/
def check_771f7932214d_30 : Rule :=
  ⟨"主任委员、副主任委员由主席团在主席团成员中提名，委员由主席团在本届的人民代表大会代表中提名，一并", "提请", "本级人民代表大会每届第一次会议", "通过", .approval⟩
theorem rule_771f7932214d_30 (e : Evidence) :
    review check_771f7932214d_30 e = .confirmed ↔ e.scope check_771f7932214d_30.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_771f7932214d_30.send = .yes ∧ e.recipient check_771f7932214d_30.office = .yes ∧
      e.purpose check_771f7932214d_30.act = .yes ∧ outcome check_771f7932214d_30 e = .yes :=
  confirmed_iff check_771f7932214d_30 e
example : tests check_771f7932214d_30 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十三条（节选）　选举工作领导小组成员由选区各有关方面协商推选，并报各该级选举委员会批准。
报请批准或通过与结果记录
-/
def check_de57a38d7235_13 : Rule :=
  ⟨"选举工作领导小组成员由选区各有关方面协商推选，并", "报", "各该级选举委员会", "批准", .approval⟩
theorem rule_de57a38d7235_13 (e : Evidence) :
    review check_de57a38d7235_13 e = .confirmed ↔ e.scope check_de57a38d7235_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_de57a38d7235_13.send = .yes ∧ e.recipient check_de57a38d7235_13.office = .yes ∧
      e.purpose check_de57a38d7235_13.act = .yes ∧ outcome check_de57a38d7235_13 e = .yes :=
  confirmed_iff check_de57a38d7235_13 e
example : tests check_de57a38d7235_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十一条（节选）　省人民政府城乡规划主管部门会同省人民政府有关部门、地级以上市人民政府，根据省域城镇体系规划组织编制城镇群协调发展规划，报省人民政府审批。
送交审议或审核与办理记录
-/
def check_af315c3996bd_11 : Rule :=
  ⟨"省人民政府城乡规划主管部门会同省人民政府有关部门、地级以上市人民政府，根据省域城镇体系规划组织编制城镇群协调发展规划，", "报", "省人民政府", "审批", .review⟩
theorem rule_af315c3996bd_11 (e : Evidence) :
    review check_af315c3996bd_11 e = .confirmed ↔ e.scope check_af315c3996bd_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_af315c3996bd_11.send = .yes ∧ e.recipient check_af315c3996bd_11.office = .yes ∧
      e.purpose check_af315c3996bd_11.act = .yes ∧ outcome check_af315c3996bd_11 e = .yes :=
  confirmed_iff check_af315c3996bd_11 e
example : tests check_af315c3996bd_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第二十八条（节选）　宗教教职人员担任或者离任宗教活动场所主要教职，经本宗教的宗教团体同意后，报县级以上人民政府宗教事务部门备案。
备案报送与收件事实
-/
def check_64a6d65d61f0_28 : Rule :=
  ⟨"宗教教职人员担任或者离任宗教活动场所主要教职，经本宗教的宗教团体同意后，", "报", "县级以上人民政府宗教事务部门", "备案", .filing⟩
theorem rule_64a6d65d61f0_28 (e : Evidence) :
    review check_64a6d65d61f0_28 e = .confirmed ↔ e.scope check_64a6d65d61f0_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_64a6d65d61f0_28.send = .yes ∧ e.recipient check_64a6d65d61f0_28.office = .yes ∧
      e.purpose check_64a6d65d61f0_28.act = .yes ∧ outcome check_64a6d65d61f0_28 e = .yes :=
  confirmed_iff check_64a6d65d61f0_28 e
example : tests check_64a6d65d61f0_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第五十六条（节选）　律师协会章程由律师大会或者律师代表大会制定，报同级司法行政部门备案。
备案报送与收件事实
-/
def check_3f7309f9e04f_56 : Rule :=
  ⟨"律师协会章程由律师大会或者律师代表大会制定，", "报", "同级司法行政部门", "备案", .filing⟩
theorem rule_3f7309f9e04f_56 (e : Evidence) :
    review check_3f7309f9e04f_56 e = .confirmed ↔ e.scope check_3f7309f9e04f_56.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_3f7309f9e04f_56.send = .yes ∧ e.recipient check_3f7309f9e04f_56.office = .yes ∧
      e.purpose check_3f7309f9e04f_56.act = .yes ∧ outcome check_3f7309f9e04f_56 e = .yes :=
  confirmed_iff check_3f7309f9e04f_56 e
example : tests check_3f7309f9e04f_56 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第三条（节选）　村民委员会的设立、撤销、更名、范围调整，由镇（乡）人民政府提出，经村民会议讨论同意后，报县级（含区、县级市，下同）或者不设区的地级市人民政府批准，并报上级人民政府民政主管部门备案。
备案报送与收件事实
-/
def check_232e4e643036_3 : Rule :=
  ⟨"村民委员会的设立、撤销、更名、范围调整，由镇（乡）人民政府提出，经村民会议讨论同意后，报县级（含区、县级市，下同）或者不设区的地级市人民政府批准，并", "报", "上级人民政府民政主管部门", "备案", .filing⟩
theorem rule_232e4e643036_3 (e : Evidence) :
    review check_232e4e643036_3 e = .confirmed ↔ e.scope check_232e4e643036_3.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_232e4e643036_3.send = .yes ∧ e.recipient check_232e4e643036_3.office = .yes ∧
      e.purpose check_232e4e643036_3.act = .yes ∧ outcome check_232e4e643036_3 e = .yes :=
  confirmed_iff check_232e4e643036_3 e
example : tests check_232e4e643036_3 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十八条（节选）　地级以上市行政区域的用水总量控制指标，由省人民政府水行政主管部门根据国家下达的用水总量控制指标、水资源综合规划等拟订，经征求同级有关部门和地级以上市人民政府意见后报省人民政府批准。
报请批准或通过与结果记录
-/
def check_f60d1610963a_18 : Rule :=
  ⟨"地级以上市行政区域的用水总量控制指标，由省人民政府水行政主管部门根据国家下达的用水总量控制指标、水资源综合规划等拟订，经征求同级有关部门和地级以上市人民政府意见后", "报", "省人民政府", "批准", .approval⟩
theorem rule_f60d1610963a_18 (e : Evidence) :
    review check_f60d1610963a_18 e = .confirmed ↔ e.scope check_f60d1610963a_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f60d1610963a_18.send = .yes ∧ e.recipient check_f60d1610963a_18.office = .yes ∧
      e.purpose check_f60d1610963a_18.act = .yes ∧ outcome check_f60d1610963a_18 e = .yes :=
  confirmed_iff check_f60d1610963a_18 e
example : tests check_f60d1610963a_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第七条（节选）　开发盐资源（含利用海水制盐、开采岩盐和井矿盐），开办制盐企业，扩大盐业生产规模的须经省盐业行政主管部门审查，并经有关部门按国家规定审核，报省人民政府批准。
报请批准或通过与结果记录
-/
def check_c7a0b5ac66f3_7 : Rule :=
  ⟨"开发盐资源（含利用海水制盐、开采岩盐和井矿盐），开办制盐企业，扩大盐业生产规模的须经省盐业行政主管部门审查，并经有关部门按国家规定审核，", "报", "省人民政府", "批准", .approval⟩
theorem rule_c7a0b5ac66f3_7 (e : Evidence) :
    review check_c7a0b5ac66f3_7 e = .confirmed ↔ e.scope check_c7a0b5ac66f3_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c7a0b5ac66f3_7.send = .yes ∧ e.recipient check_c7a0b5ac66f3_7.office = .yes ∧
      e.purpose check_c7a0b5ac66f3_7.act = .yes ∧ outcome check_c7a0b5ac66f3_7 e = .yes :=
  confirmed_iff check_c7a0b5ac66f3_7 e
example : tests check_c7a0b5ac66f3_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第二十六条（节选）　社会保险监督委员会的活动方式由章程规定，其章程须报同级人民政府批准。
报请批准或通过与结果记录
-/
def check_dbc68c29efae_26 : Rule :=
  ⟨"社会保险监督委员会的活动方式由章程规定，其章程须", "报", "同级人民政府", "批准", .approval⟩
theorem rule_dbc68c29efae_26 (e : Evidence) :
    review check_dbc68c29efae_26 e = .confirmed ↔ e.scope check_dbc68c29efae_26.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_dbc68c29efae_26.send = .yes ∧ e.recipient check_dbc68c29efae_26.office = .yes ∧
      e.purpose check_dbc68c29efae_26.act = .yes ∧ outcome check_dbc68c29efae_26 e = .yes :=
  confirmed_iff check_dbc68c29efae_26 e
example : tests check_dbc68c29efae_26 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
