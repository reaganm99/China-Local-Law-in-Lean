import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十二条（节选）　新闻媒体应当开展公共卫生服务法律、法规和知识的公益宣传，
同一记录办理事项核对
-/
def check_e6dcb20bf463_62 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "公共卫生服务法律、法规和知识的公益宣传"⟩
theorem rule_e6dcb20bf463_62 (e : Evidence) :
    review check_e6dcb20bf463_62 e = .matched ↔ backed check_e6dcb20bf463_62 e :=
  matched_iff check_e6dcb20bf463_62 e
example : tests check_e6dcb20bf463_62 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第三十条（节选）　在公园、广场、街道、住宅小区等公共场所进行歌舞、体育锻炼等活动，应当遵守公共场所管理相关规定，
同一记录办理事项核对
-/
def check_7b42560fa6aa_30 : Rule :=
  ⟨"在公园、广场、街道、住宅小区等公共场所进行歌舞、体育锻炼等活动，应当", false, .actObserve, "公共场所管理相关规定"⟩
theorem rule_7b42560fa6aa_30 (e : Evidence) :
    review check_7b42560fa6aa_30 e = .matched ↔ backed check_7b42560fa6aa_30 e :=
  matched_iff check_7b42560fa6aa_30 e
example : tests check_7b42560fa6aa_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第三条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_17ad3fe628fc_3 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_17ad3fe628fc_3 (e : Evidence) :
    review check_17ad3fe628fc_3 e = .matched ↔ backed check_17ad3fe628fc_3 e :=
  matched_iff check_17ad3fe628fc_3 e
example : tests check_17ad3fe628fc_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当开展志愿服务宣传活动，
同一记录办理事项核对
-/
def check_17ad3fe628fc_7 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "志愿服务宣传活动"⟩
theorem rule_17ad3fe628fc_7 (e : Evidence) :
    review check_17ad3fe628fc_7 e = .matched ↔ backed check_17ad3fe628fc_7 e :=
  matched_iff check_17ad3fe628fc_7 e
example : tests check_17ad3fe628fc_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
