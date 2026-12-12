import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第十四条（节选）　犬只备案证明、犬牌损毁或者遗失的，养犬人应当申请补发。
同一记录办理事项核对
-/
def check_f5c7de060190_14 : Rule :=
  ⟨"犬只备案证明、犬牌损毁或者遗失的，养犬人应当", false, .actApplyFor, "补发"⟩
theorem rule_f5c7de060190_14 (e : Evidence) :
    review check_f5c7de060190_14 e = .matched ↔ backed check_f5c7de060190_14 e :=
  matched_iff check_f5c7de060190_14 e
example : tests check_f5c7de060190_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第二十六条（节选）　自然资源主管部门在作出规划许可前，应当征求文物主管部门的书面意见，
同一记录办理事项核对
-/
def check_998ca2410280_26 : Rule :=
  ⟨"自然资源主管部门在作出规划许可前，应当", false, .actSeek, "文物主管部门的书面意见"⟩
theorem rule_998ca2410280_26 (e : Evidence) :
    review check_998ca2410280_26 e = .matched ↔ backed check_998ca2410280_26 e :=
  matched_iff check_998ca2410280_26 e
example : tests check_998ca2410280_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第三十八条（节选）　建设主管部门、自然资源主管部门应当提供历史建筑保护规划、保护、修缮方面的信息和技术指导；
同一记录办理事项核对
-/
def check_998ca2410280_38 : Rule :=
  ⟨"建设主管部门、自然资源主管部门应当", false, .actSupply, "历史建筑保护规划、保护、修缮方面的信息和技术指导"⟩
theorem rule_998ca2410280_38 (e : Evidence) :
    review check_998ca2410280_38 e = .matched ↔ backed check_998ca2410280_38 e :=
  matched_iff check_998ca2410280_38 e
example : tests check_998ca2410280_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第四条（节选）　相关行业协会应当建立健全行业规范，
同一记录办理事项核对
-/
def check_f4ce1ba99966_4 : Rule :=
  ⟨"相关行业协会应当", false, .actBuildAndImprove, "行业规范"⟩
theorem rule_f4ce1ba99966_4 (e : Evidence) :
    review check_f4ce1ba99966_4 e = .matched ↔ backed check_f4ce1ba99966_4 e :=
  matched_iff check_f4ce1ba99966_4 e
example : tests check_f4ce1ba99966_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第十四条（节选）　房屋建筑及其附属设施建设工程施工单位在施工时，建筑施工脚手架外侧应当设置符合标准的密目防尘网（布）等有效扬尘污染防治设施。
同一记录办理事项核对
-/
def check_c1a3000fc9b2_14 : Rule :=
  ⟨"房屋建筑及其附属设施建设工程施工单位在施工时，建筑施工脚手架外侧应当", false, .actSetUp, "符合标准的密目防尘网（布）等有效扬尘污染防治设施"⟩
theorem rule_c1a3000fc9b2_14 (e : Evidence) :
    review check_c1a3000fc9b2_14 e = .matched ↔ backed check_c1a3000fc9b2_14 e :=
  matched_iff check_c1a3000fc9b2_14 e
example : tests check_c1a3000fc9b2_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十三条（节选）　供水、供电、供气、金融、通信、交通、物业等经营者应当遵守行业规范，
同一记录办理事项核对
-/
def check_8449a2a20fc1_13 : Rule :=
  ⟨"供水、供电、供气、金融、通信、交通、物业等经营者应当", false, .actObserve, "行业规范"⟩
theorem rule_8449a2a20fc1_13 (e : Evidence) :
    review check_8449a2a20fc1_13 e = .matched ↔ backed check_8449a2a20fc1_13 e :=
  matched_iff check_8449a2a20fc1_13 e
example : tests check_8449a2a20fc1_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第八条（节选）　新建、改建、扩建建设项目应当落实海绵城市建设管控指标要求，
同一记录办理事项核对
-/
def check_8bd2d2edc5cc_8 : Rule :=
  ⟨"新建、改建、扩建建设项目应当", false, .actImplement, "海绵城市建设管控指标要求"⟩
theorem rule_8bd2d2edc5cc_8 (e : Evidence) :
    review check_8bd2d2edc5cc_8 e = .matched ↔ backed check_8bd2d2edc5cc_8 e :=
  matched_iff check_8bd2d2edc5cc_8 e
example : tests check_8bd2d2edc5cc_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
