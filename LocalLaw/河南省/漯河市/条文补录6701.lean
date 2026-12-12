import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第十三条（节选）　城市、镇总体规划的组织编制机关，应当组织有关部门和专家每五年对总体规划的实施情况进行评估，
同一记录办理事项核对
-/
def check_a828623c4362_13 : Rule :=
  ⟨"城市、镇总体规划的组织编制机关，应当", false, .actOrganize, "有关部门和专家每五年对总体规划的实施情况进行评估"⟩
theorem rule_a828623c4362_13 (e : Evidence) :
    review check_a828623c4362_13 e = .matched ↔ backed check_a828623c4362_13 e :=
  matched_iff check_a828623c4362_13 e
example : tests check_a828623c4362_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第七条（节选）　城市市容环境卫生主管部门应当建立相应的举报、投诉、处理和反馈制度。
同一记录办理事项核对
-/
def check_b10c271d7b12_7 : Rule :=
  ⟨"城市市容环境卫生主管部门应当", false, .actBuild, "相应的举报、投诉、处理和反馈制度"⟩
theorem rule_b10c271d7b12_7 (e : Evidence) :
    review check_b10c271d7b12_7 e = .matched ↔ backed check_b10c271d7b12_7 e :=
  matched_iff check_b10c271d7b12_7 e
example : tests check_b10c271d7b12_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第六条（节选）　广播、电视、报刊、网络等新闻媒体应当开展散煤污染防治公益性宣传，
同一记录办理事项核对
-/
def check_d1ab598c05ba_6 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", false, .actCarryOut, "散煤污染防治公益性宣传"⟩
theorem rule_d1ab598c05ba_6 (e : Evidence) :
    review check_d1ab598c05ba_6 e = .matched ↔ backed check_d1ab598c05ba_6 e :=
  matched_iff check_d1ab598c05ba_6 e
example : tests check_d1ab598c05ba_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第六条（节选）　新闻媒体应当开展河湖保护与管理公益性宣传，
同一记录办理事项核对
-/
def check_dca7a61bd553_6 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "河湖保护与管理公益性宣传"⟩
theorem rule_dca7a61bd553_6 (e : Evidence) :
    review check_dca7a61bd553_6 e = .matched ↔ backed check_dca7a61bd553_6 e :=
  matched_iff check_dca7a61bd553_6 e
example : tests check_dca7a61bd553_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
