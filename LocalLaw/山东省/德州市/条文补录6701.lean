import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第三十九条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_36473c9b213a_39 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_36473c9b213a_39 (e : Evidence) :
    review check_36473c9b213a_39 e = .matched ↔ backed check_36473c9b213a_39 e :=
  matched_iff check_36473c9b213a_39 e
example : tests check_36473c9b213a_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第五十八条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_36473c9b213a_58 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_36473c9b213a_58 (e : Evidence) :
    review check_36473c9b213a_58 e = .matched ↔ backed check_36473c9b213a_58 e :=
  matched_iff check_36473c9b213a_58 e
example : tests check_36473c9b213a_58 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十三条（节选）　生活垃圾填埋场和建筑垃圾消纳场应当实施分区作业，
同一记录办理事项核对
-/
def check_0470e0d492b7_23 : Rule :=
  ⟨"生活垃圾填埋场和建筑垃圾消纳场应当", false, .actApply, "分区作业"⟩
theorem rule_0470e0d492b7_23 (e : Evidence) :
    review check_0470e0d492b7_23 e = .matched ↔ backed check_0470e0d492b7_23 e :=
  matched_iff check_0470e0d492b7_23 e
example : tests check_0470e0d492b7_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十五条（节选）　石材、木料等加工易产生扬尘的作业，生产加工区域应当设置封闭罩棚，
同一记录办理事项核对
-/
def check_0470e0d492b7_25 : Rule :=
  ⟨"石材、木料等加工易产生扬尘的作业，生产加工区域应当", false, .actSetUp, "封闭罩棚"⟩
theorem rule_0470e0d492b7_25 (e : Evidence) :
    review check_0470e0d492b7_25 e = .matched ↔ backed check_0470e0d492b7_25 e :=
  matched_iff check_0470e0d492b7_25 e
example : tests check_0470e0d492b7_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第三十一条（节选）　被检查的单位或者个人应当配合执法检查工作，
同一记录办理事项核对
-/
def check_0470e0d492b7_31 : Rule :=
  ⟨"被检查的单位或者个人应当", false, .actAssist, "执法检查工作"⟩
theorem rule_0470e0d492b7_31 (e : Evidence) :
    review check_0470e0d492b7_31 e = .matched ↔ backed check_0470e0d492b7_31 e :=
  matched_iff check_0470e0d492b7_31 e
example : tests check_0470e0d492b7_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第十一条（节选）　市、县（市、区）生活垃圾分类管理主管部门应当组织对生活垃圾进行清扫、收集、运输和处理，
同一记录办理事项核对
-/
def check_5258097beab7_11 : Rule :=
  ⟨"市、县（市、区）生活垃圾分类管理主管部门应当", false, .actOrganize, "对生活垃圾进行清扫、收集、运输和处理"⟩
theorem rule_5258097beab7_11 (e : Evidence) :
    review check_5258097beab7_11 e = .matched ↔ backed check_5258097beab7_11 e :=
  matched_iff check_5258097beab7_11 e
example : tests check_5258097beab7_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
