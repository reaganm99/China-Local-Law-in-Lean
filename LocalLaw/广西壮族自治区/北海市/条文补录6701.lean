import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十七条（节选）　运载散体、流体物质的车辆，应当采取严实密封的防护设施，
同一记录办理事项核对
-/
def check_1a2c3b94b74e_37 : Rule :=
  ⟨"运载散体、流体物质的车辆，应当", false, .actTake, "严实密封的防护设施"⟩
theorem rule_1a2c3b94b74e_37 (e : Evidence) :
    review check_1a2c3b94b74e_37 e = .matched ↔ backed check_1a2c3b94b74e_37 e :=
  matched_iff check_1a2c3b94b74e_37 e
example : tests check_1a2c3b94b74e_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第十八条（节选）　海丝史迹的保养维护、抢险加固、修缮、保护性设施建设、迁移等保护工程应当遵循不改变文物原状的原则。
同一记录办理事项核对
-/
def check_cdb6d0aa831b_18 : Rule :=
  ⟨"海丝史迹的保养维护、抢险加固、修缮、保护性设施建设、迁移等保护工程应当", false, .actFollow, "不改变文物原状的原则"⟩
theorem rule_cdb6d0aa831b_18 (e : Evidence) :
    review check_cdb6d0aa831b_18 e = .matched ↔ backed check_cdb6d0aa831b_18 e :=
  matched_iff check_cdb6d0aa831b_18 e
example : tests check_cdb6d0aa831b_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三十二条（节选）　经营餐饮、娱乐、住宿等服务性行业的单位和个人，应当配备节能、节水设备、设施，
同一记录办理事项核对
-/
def check_f3bf2095b7ad_32 : Rule :=
  ⟨"经营餐饮、娱乐、住宿等服务性行业的单位和个人，应当", false, .actEquip, "节能、节水设备、设施"⟩
theorem rule_f3bf2095b7ad_32 (e : Evidence) :
    review check_f3bf2095b7ad_32 e = .matched ↔ backed check_f3bf2095b7ad_32 e :=
  matched_iff check_f3bf2095b7ad_32 e
example : tests check_f3bf2095b7ad_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第七条（节选）　矿产资源规划应当划定本行政区域矿产资源禁止开采区、限制开采区的范围，
同一记录办理事项核对
-/
def check_acc68d3d4573_7 : Rule :=
  ⟨"矿产资源规划应当", false, .actDemarcate, "本行政区域矿产资源禁止开采区、限制开采区的范围"⟩
theorem rule_acc68d3d4573_7 (e : Evidence) :
    review check_acc68d3d4573_7 e = .matched ↔ backed check_acc68d3d4573_7 e :=
  matched_iff check_acc68d3d4573_7 e
example : tests check_acc68d3d4573_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第九条（节选）　编制立法规划和年度立法计划应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_321b9ca12ad7_9 : Rule :=
  ⟨"编制立法规划和年度立法计划应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_321b9ca12ad7_9 (e : Evidence) :
    review check_321b9ca12ad7_9 e = .matched ↔ backed check_321b9ca12ad7_9 e :=
  matched_iff check_321b9ca12ad7_9 e
example : tests check_321b9ca12ad7_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
