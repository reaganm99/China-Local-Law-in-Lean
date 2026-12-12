import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》规定的基本原则，
同一记录办理事项核对
-/
def check_cc8a510eee99_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》规定的基本原则"⟩
theorem rule_cc8a510eee99_4 (e : Evidence) :
    review check_cc8a510eee99_4 e = .matched ↔ backed check_cc8a510eee99_4 e :=
  matched_iff check_cc8a510eee99_4 e
example : tests check_cc8a510eee99_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四十二条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_cc8a510eee99_42 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_cc8a510eee99_42 (e : Evidence) :
    review check_cc8a510eee99_42 e = .matched ↔ backed check_cc8a510eee99_42 e :=
  matched_iff check_cc8a510eee99_42 e
example : tests check_cc8a510eee99_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第五条（节选）　供水、供电、供热、供气、邮政、通信和公共交通等单位以及公共场所的经营管理单位应当提供符合市容管理标准和行业规范的公共服务，
同一记录办理事项核对
-/
def check_8187ee855d7d_5 : Rule :=
  ⟨"供水、供电、供热、供气、邮政、通信和公共交通等单位以及公共场所的经营管理单位应当", false, .actSupply, "符合市容管理标准和行业规范的公共服务"⟩
theorem rule_8187ee855d7d_5 (e : Evidence) :
    review check_8187ee855d7d_5 e = .matched ↔ backed check_8187ee855d7d_5 e :=
  matched_iff check_8187ee855d7d_5 e
example : tests check_8187ee855d7d_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第二十条（节选）　在城市道路两侧以及其他公共场所设置的交通标志、供电（通信）线杆、宣传栏、邮政箱（筒）、通讯箱、变压器（箱）、垃圾箱（台）、候车亭（牌）、路名牌、安全护栏和健身器械等公共设施应当设置规范，
同一记录办理事项核对
-/
def check_8187ee855d7d_20 : Rule :=
  ⟨"在城市道路两侧以及其他公共场所设置的交通标志、供电（通信）线杆、宣传栏、邮政箱（筒）、通讯箱、变压器（箱）、垃圾箱（台）、候车亭（牌）、路名牌、安全护栏和健身器械等公共设施应当", false, .actSetUp, "规范"⟩
theorem rule_8187ee855d7d_20 (e : Evidence) :
    review check_8187ee855d7d_20 e = .matched ↔ backed check_8187ee855d7d_20 e :=
  matched_iff check_8187ee855d7d_20 e
example : tests check_8187ee855d7d_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第三条（节选）　文明行为促进工作应当遵循法治与德治相结合、个人自律、奖惩并举和全社会共建、共治、共享的原则，
同一记录办理事项核对
-/
def check_c340d8a07de7_3 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "法治与德治相结合、个人自律、奖惩并举和全社会共建、共治、共享的原则"⟩
theorem rule_c340d8a07de7_3 (e : Evidence) :
    review check_c340d8a07de7_3 e = .matched ↔ backed check_c340d8a07de7_3 e :=
  matched_iff check_c340d8a07de7_3 e
example : tests check_c340d8a07de7_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十一条（节选）　市、县（区）人民政府以及有关部门、精神文明建设委员会及其办公室应当建立健全表彰奖励制度和道德领域先进人物困难帮扶制度，
同一记录办理事项核对
-/
def check_c340d8a07de7_21 : Rule :=
  ⟨"市、县（区）人民政府以及有关部门、精神文明建设委员会及其办公室应当", false, .actBuildAndImprove, "表彰奖励制度和道德领域先进人物困难帮扶制度"⟩
theorem rule_c340d8a07de7_21 (e : Evidence) :
    review check_c340d8a07de7_21 e = .matched ↔ backed check_c340d8a07de7_21 e :=
  matched_iff check_c340d8a07de7_21 e
example : tests check_c340d8a07de7_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第二十九条（节选）　市、县（区）人民政府以及有关部门应当建立健全不文明行为的失信联合惩戒机制，
同一记录办理事项核对
-/
def check_c340d8a07de7_29 : Rule :=
  ⟨"市、县（区）人民政府以及有关部门应当", false, .actBuildAndImprove, "不文明行为的失信联合惩戒机制"⟩
theorem rule_c340d8a07de7_29 (e : Evidence) :
    review check_c340d8a07de7_29 e = .matched ↔ backed check_c340d8a07de7_29 e :=
  matched_iff check_c340d8a07de7_29 e
example : tests check_c340d8a07de7_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十条（节选）　旅游者应当遵守旅游文明行为规范，
同一记录办理事项核对
-/
def check_c815a808ddc9_10 : Rule :=
  ⟨"旅游者应当", false, .actObserve, "旅游文明行为规范"⟩
theorem rule_c815a808ddc9_10 (e : Evidence) :
    review check_c815a808ddc9_10 e = .matched ↔ backed check_c815a808ddc9_10 e :=
  matched_iff check_c815a808ddc9_10 e
example : tests check_c815a808ddc9_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第二十条（节选）　导游人员为旅游者提供服务必须接受旅行社委派，
同一记录办理事项核对
-/
def check_c815a808ddc9_20 : Rule :=
  ⟨"导游人员为旅游者提供服务必须", false, .actUndergo, "旅行社委派"⟩
theorem rule_c815a808ddc9_20 (e : Evidence) :
    review check_c815a808ddc9_20 e = .matched ↔ backed check_c815a808ddc9_20 e :=
  matched_iff check_c815a808ddc9_20 e
example : tests check_c815a808ddc9_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第十一条（节选）　乡（镇）、村应当开展以普及科学卫生知识、保障农村饮用水安全、修建农村无害化卫生厕所、推进农村污水集中处理设施建设、整治环境和除害防病为重点的卫生村镇创建活动。
同一记录办理事项核对
-/
def check_56ab34e53f30_11 : Rule :=
  ⟨"乡（镇）、村应当", false, .actCarryOut, "以普及科学卫生知识、保障农村饮用水安全、修建农村无害化卫生厕所、推进农村污水集中处理设施建设、整治环境和除害防病为重点的卫生村镇创建活动"⟩
theorem rule_56ab34e53f30_11 (e : Evidence) :
    review check_56ab34e53f30_11 e = .matched ↔ backed check_56ab34e53f30_11 e :=
  matched_iff check_56ab34e53f30_11 e
example : tests check_56ab34e53f30_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第二十三条（节选）　业主在投票表决期间登录电子表决系统参与表决的，应当作出同意、不同意、弃权的意思表示，
同一记录办理事项核对
-/
def check_a896823fe225_23 : Rule :=
  ⟨"业主在投票表决期间登录电子表决系统参与表决的，应当", false, .actRender, "同意、不同意、弃权的意思表示"⟩
theorem rule_a896823fe225_23 (e : Evidence) :
    review check_a896823fe225_23 e = .matched ↔ backed check_a896823fe225_23 e :=
  matched_iff check_a896823fe225_23 e
example : tests check_a896823fe225_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第九条（节选）　《中华人民共和国电力法》《电力设施保护条例》等法律、法规对危害电力设施的行为和电力设施保护区内的禁止性行为有规定的，从其规定，同时应当遵守本条例第十条、第十一条、第十二条和第十三条的规定。
同一记录办理事项核对
-/
def check_c52397c7c526_9 : Rule :=
  ⟨"《中华人民共和国电力法》《电力设施保护条例》等法律、法规对危害电力设施的行为和电力设施保护区内的禁止性行为有规定的，从其规定，同时应当", false, .actObserve, "本条例第十条、第十一条、第十二条和第十三条的规定"⟩
theorem rule_c52397c7c526_9 (e : Evidence) :
    review check_c52397c7c526_9 e = .matched ↔ backed check_c52397c7c526_9 e :=
  matched_iff check_c52397c7c526_9 e
example : tests check_c52397c7c526_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第八条（节选）　市、县（区）人民政府制定国民经济和社会发展计划、国土空间规划和相关专项规划，应当落实国家长城保护总体规划规定的保护措施。
同一记录办理事项核对
-/
def check_c9e49466a76d_8 : Rule :=
  ⟨"市、县（区）人民政府制定国民经济和社会发展计划、国土空间规划和相关专项规划，应当", false, .actImplement, "国家长城保护总体规划规定的保护措施"⟩
theorem rule_c9e49466a76d_8 (e : Evidence) :
    review check_c9e49466a76d_8 e = .matched ↔ backed check_c9e49466a76d_8 e :=
  matched_iff check_c9e49466a76d_8 e
example : tests check_c9e49466a76d_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
