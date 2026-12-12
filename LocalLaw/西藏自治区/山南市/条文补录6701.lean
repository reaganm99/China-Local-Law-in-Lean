import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第六条（节选）　村（居）民委员会应当开展日常巡查，
同一记录办理事项核对
-/
def check_f82f8e034892_6 : Rule :=
  ⟨"村（居）民委员会应当", false, .actCarryOut, "日常巡查"⟩
theorem rule_f82f8e034892_6 (e : Evidence) :
    review check_f82f8e034892_6 e = .matched ↔ backed check_f82f8e034892_6 e :=
  matched_iff check_f82f8e034892_6 e
example : tests check_f82f8e034892_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十七条（节选）　旅游者在旅游活动中应当遵守社会公共秩序和社会公德，
同一记录办理事项核对
-/
def check_1e7beb315855_37 : Rule :=
  ⟨"旅游者在旅游活动中应当", false, .actObserve, "社会公共秩序和社会公德"⟩
theorem rule_1e7beb315855_37 (e : Evidence) :
    review check_1e7beb315855_37 e = .matched ↔ backed check_1e7beb315855_37 e :=
  matched_iff check_1e7beb315855_37 e
example : tests check_1e7beb315855_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文节选
第三条（节选）　沙棘林保护和管理应当遵循生态优先、严格保护，
同一记录办理事项核对
-/
def check_3a5d26d120e7_3 : Rule :=
  ⟨"沙棘林保护和管理应当", false, .actFollow, "生态优先、严格保护"⟩
theorem rule_3a5d26d120e7_3 (e : Evidence) :
    review check_3a5d26d120e7_3 e = .matched ↔ backed check_3a5d26d120e7_3 e :=
  matched_iff check_3a5d26d120e7_3 e
example : tests check_3a5d26d120e7_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第二十九条（节选）　市、县（区）自然资源主管部门应当履行砂石料矿山环境恢复治理基金监管责任，
同一记录办理事项核对
-/
def check_ad216f7c397d_29 : Rule :=
  ⟨"市、县（区）自然资源主管部门应当", false, .actFulfill, "砂石料矿山环境恢复治理基金监管责任"⟩
theorem rule_ad216f7c397d_29 (e : Evidence) :
    review check_ad216f7c397d_29 e = .matched ↔ backed check_ad216f7c397d_29 e :=
  matched_iff check_ad216f7c397d_29 e
example : tests check_ad216f7c397d_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三十六条（节选）　专门委员会审议地方性法规案时，应当召开专门委员会全体会议审议，
同一记录办理事项核对
-/
def check_c9885e79679d_36 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "专门委员会全体会议审议"⟩
theorem rule_c9885e79679d_36 (e : Evidence) :
    review check_c9885e79679d_36 e = .matched ↔ backed check_c9885e79679d_36 e :=
  matched_iff check_c9885e79679d_36 e
example : tests check_c9885e79679d_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三十八条（节选）　对涉及利益关系重大调整或者社会普遍关注的重要法规案，法制委员会、有关专门委员会和常务委员会工作机构应当开展立法协商，
同一记录办理事项核对
-/
def check_c9885e79679d_38 : Rule :=
  ⟨"对涉及利益关系重大调整或者社会普遍关注的重要法规案，法制委员会、有关专门委员会和常务委员会工作机构应当", false, .actCarryOut, "立法协商"⟩
theorem rule_c9885e79679d_38 (e : Evidence) :
    review check_c9885e79679d_38 e = .matched ↔ backed check_c9885e79679d_38 e :=
  matched_iff check_c9885e79679d_38 e
example : tests check_c9885e79679d_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第四条（节选）　红色文化资源的保护与利用，应当遵循党委领导、人大监督、政府负责、公众参与、属地管理、科学规划、保护为主、抢救第一、合理利用的原则，
同一记录办理事项核对
-/
def check_5b6f965d9a34_4 : Rule :=
  ⟨"红色文化资源的保护与利用，应当", false, .actFollow, "党委领导、人大监督、政府负责、公众参与、属地管理、科学规划、保护为主、抢救第一、合理利用的原则"⟩
theorem rule_5b6f965d9a34_4 (e : Evidence) :
    review check_5b6f965d9a34_4 e = .matched ↔ backed check_5b6f965d9a34_4 e :=
  matched_iff check_5b6f965d9a34_4 e
example : tests check_5b6f965d9a34_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十五条（节选）　广播、电视、报刊、网络等媒体应当开展羊卓雍错保护公益性宣传，
同一记录办理事项核对
-/
def check_0a781e34c219_25 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "羊卓雍错保护公益性宣传"⟩
theorem rule_0a781e34c219_25 (e : Evidence) :
    review check_0a781e34c219_25 e = .matched ↔ backed check_0a781e34c219_25 e :=
  matched_iff check_0a781e34c219_25 e
example : tests check_0a781e34c219_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
