import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第六条（节选）　市人民代表大会及其常务委员会立法活动应当遵循《中华人民共和国立法法》等法律规定的原则，
同一记录办理事项核对
-/
def check_64a97f9c26ef_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会立法活动应当", false, .actFollow, "《中华人民共和国立法法》等法律规定的原则"⟩
theorem rule_64a97f9c26ef_6 (e : Evidence) :
    review check_64a97f9c26ef_6 e = .matched ↔ backed check_64a97f9c26ef_6 e :=
  matched_iff check_64a97f9c26ef_6 e
example : tests check_64a97f9c26ef_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第十二条（节选）　乡（镇）人民政府、街道办事处或者行业协会应当组织住所地无工作单位的城镇居民、个体工商经营者及其他人员参加义务植树活动。
同一记录办理事项核对
-/
def check_6ff530eceab7_12 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处或者行业协会应当", false, .actOrganize, "住所地无工作单位的城镇居民、个体工商经营者及其他人员参加义务植树活动"⟩
theorem rule_6ff530eceab7_12 (e : Evidence) :
    review check_6ff530eceab7_12 e = .matched ↔ backed check_6ff530eceab7_12 e :=
  matched_iff check_6ff530eceab7_12 e
example : tests check_6ff530eceab7_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第十七条（节选）　承担管护责任的单位或者个人应当落实管护措施，
同一记录办理事项核对
-/
def check_6ff530eceab7_17 : Rule :=
  ⟨"承担管护责任的单位或者个人应当", false, .actImplement, "管护措施"⟩
theorem rule_6ff530eceab7_17 (e : Evidence) :
    review check_6ff530eceab7_17 e = .matched ↔ backed check_6ff530eceab7_17 e :=
  matched_iff check_6ff530eceab7_17 e
example : tests check_6ff530eceab7_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第十四条（节选）　建设、勘察、设计、施工、监理单位应当落实质量安全主体责任，
同一记录办理事项核对
-/
def check_b49acdd4bc7e_14 : Rule :=
  ⟨"建设、勘察、设计、施工、监理单位应当", false, .actImplement, "质量安全主体责任"⟩
theorem rule_b49acdd4bc7e_14 (e : Evidence) :
    review check_b49acdd4bc7e_14 e = .matched ↔ backed check_b49acdd4bc7e_14 e :=
  matched_iff check_b49acdd4bc7e_14 e
example : tests check_b49acdd4bc7e_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三十九条（节选）　新闻媒体应当开展平安建设公益宣传，
同一记录办理事项核对
-/
def check_f044ec505346_39 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "平安建设公益宣传"⟩
theorem rule_f044ec505346_39 (e : Evidence) :
    review check_f044ec505346_39 e = .matched ↔ backed check_f044ec505346_39 e :=
  matched_iff check_f044ec505346_39 e
example : tests check_f044ec505346_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第三十二条（节选）　爱卫会应当建立健全爱国卫生工作监督举报制度，
同一记录办理事项核对
-/
def check_872408d1a3ee_32 : Rule :=
  ⟨"爱卫会应当", false, .actBuildAndImprove, "爱国卫生工作监督举报制度"⟩
theorem rule_872408d1a3ee_32 (e : Evidence) :
    review check_872408d1a3ee_32 e = .matched ↔ backed check_872408d1a3ee_32 e :=
  matched_iff check_872408d1a3ee_32 e
example : tests check_872408d1a3ee_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十二条（节选）　全社会都应当遵守公共秩序与文明规则，
同一记录办理事项核对
-/
def check_bb8826a2bb84_22 : Rule :=
  ⟨"全社会都应当", false, .actObserve, "公共秩序与文明规则"⟩
theorem rule_bb8826a2bb84_22 (e : Evidence) :
    review check_bb8826a2bb84_22 e = .matched ↔ backed check_bb8826a2bb84_22 e :=
  matched_iff check_bb8826a2bb84_22 e
example : tests check_bb8826a2bb84_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第八条（节选）　村庄建设规划编制应当听取村民意见和建议，
同一记录办理事项核对
-/
def check_8935f8495fab_8 : Rule :=
  ⟨"村庄建设规划编制应当", false, .actHear, "村民意见和建议"⟩
theorem rule_8935f8495fab_8 (e : Evidence) :
    review check_8935f8495fab_8 e = .matched ↔ backed check_8935f8495fab_8 e :=
  matched_iff check_8935f8495fab_8 e
example : tests check_8935f8495fab_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
