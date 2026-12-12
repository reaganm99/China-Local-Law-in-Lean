import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第三条（节选）　秸秆露天禁烧和综合利用应当遵循政府主导、社会参与、源头防控、因地制宜、疏堵结合的原则。
同一记录办理事项核对
-/
def check_40c11a770837_3 : Rule :=
  ⟨"秸秆露天禁烧和综合利用应当", false, .actFollow, "政府主导、社会参与、源头防控、因地制宜、疏堵结合的原则"⟩
theorem rule_40c11a770837_3 (e : Evidence) :
    review check_40c11a770837_3 e = .matched ↔ backed check_40c11a770837_3 e :=
  matched_iff check_40c11a770837_3 e
example : tests check_40c11a770837_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第十条（节选）　编制立法规划和年度立法计划应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_89df44f09412_10 : Rule :=
  ⟨"编制立法规划和年度立法计划应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_89df44f09412_10 (e : Evidence) :
    review check_89df44f09412_10 e = .matched ↔ backed check_89df44f09412_10 e :=
  matched_iff check_89df44f09412_10 e
example : tests check_89df44f09412_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第六条（节选）　任何组织和个人都应当遵守经依法批准并公布的城乡规划，
同一记录办理事项核对
-/
def check_feb7e2f8412a_6 : Rule :=
  ⟨"任何组织和个人都应当", false, .actObserve, "经依法批准并公布的城乡规划"⟩
theorem rule_feb7e2f8412a_6 (e : Evidence) :
    review check_feb7e2f8412a_6 e = .matched ↔ backed check_feb7e2f8412a_6 e :=
  matched_iff check_feb7e2f8412a_6 e
example : tests check_feb7e2f8412a_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第二十六条（节选）　举办单位应当设置临时环境卫生设施，
同一记录办理事项核对
-/
def check_ce885d2d1320_26 : Rule :=
  ⟨"举办单位应当", false, .actSetUp, "临时环境卫生设施"⟩
theorem rule_ce885d2d1320_26 (e : Evidence) :
    review check_ce885d2d1320_26 e = .matched ↔ backed check_ce885d2d1320_26 e :=
  matched_iff check_ce885d2d1320_26 e
example : tests check_ce885d2d1320_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
