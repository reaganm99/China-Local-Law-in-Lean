import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文节选
第七条（节选）　中心城区资江两岸应当设置连接城市公共交通站点、公共建筑、城市公园、居住区、商业区的景观慢行系统。
同一记录办理事项核对
-/
def check_f82e0f3bdfe6_7 : Rule :=
  ⟨"中心城区资江两岸应当", false, .actSetUp, "连接城市公共交通站点、公共建筑、城市公园、居住区、商业区的景观慢行系统"⟩
theorem rule_f82e0f3bdfe6_7 (e : Evidence) :
    review check_f82e0f3bdfe6_7 e = .matched ↔ backed check_f82e0f3bdfe6_7 e :=
  matched_iff check_f82e0f3bdfe6_7 e
example : tests check_f82e0f3bdfe6_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第八条（节选）　畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者应当遵守养殖污染防治规定，
同一记录办理事项核对
-/
def check_dde632f7bb66_8 : Rule :=
  ⟨"畜禽养殖场、养殖小区、畜禽养殖专业户、小型畜禽养殖户、水产养殖者应当", false, .actObserve, "养殖污染防治规定"⟩
theorem rule_dde632f7bb66_8 (e : Evidence) :
    review check_dde632f7bb66_8 e = .matched ↔ backed check_dde632f7bb66_8 e :=
  matched_iff check_dde632f7bb66_8 e
example : tests check_dde632f7bb66_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
