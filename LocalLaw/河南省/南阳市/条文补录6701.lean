import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第三十条（节选）　市、县（市、区）城市绿化行政主管部门或者园林绿化管理机构，应当建立古树名木档案，
同一记录办理事项核对
-/
def check_2aa627e0ad32_30 : Rule :=
  ⟨"市、县（市、区）城市绿化行政主管部门或者园林绿化管理机构，应当", false, .actBuild, "古树名木档案"⟩
theorem rule_2aa627e0ad32_30 (e : Evidence) :
    review check_2aa627e0ad32_30 e = .matched ↔ backed check_2aa627e0ad32_30 e :=
  matched_iff check_2aa627e0ad32_30 e
example : tests check_2aa627e0ad32_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第九条（节选）　确需变更的，应当组织论证会、听证会征求利害关系人的意见，
同一记录办理事项核对
-/
def check_3ecf2e2ebba4_9 : Rule :=
  ⟨"确需变更的，应当", false, .actOrganize, "论证会、听证会征求利害关系人的意见"⟩
theorem rule_3ecf2e2ebba4_9 (e : Evidence) :
    review check_3ecf2e2ebba4_9 e = .matched ↔ backed check_3ecf2e2ebba4_9 e :=
  matched_iff check_3ecf2e2ebba4_9 e
example : tests check_3ecf2e2ebba4_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第三十一条（节选）　取用地表水或者开采地下水应当遵守取水许可管理规定，
同一记录办理事项核对
-/
def check_041fa2996583_31 : Rule :=
  ⟨"取用地表水或者开采地下水应当", false, .actObserve, "取水许可管理规定"⟩
theorem rule_041fa2996583_31 (e : Evidence) :
    review check_041fa2996583_31 e = .matched ↔ backed check_041fa2996583_31 e :=
  matched_iff check_041fa2996583_31 e
example : tests check_041fa2996583_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
