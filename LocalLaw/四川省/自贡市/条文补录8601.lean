import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第六条（节选）　除法律、法规另有规定或者因涉及国家秘密、国家安全等情形外，依申请类政务服务事项应当全部纳入政务服务中心或者便民服务中心（站）集中办理。
义务事项明示除外核对
-/
def check_998a481e4706_6 : Rule :=
  ⟨"依申请类政务服务事项", .duty, "全部纳入政务服务中心或者便民服务中心（站）集中办理", "法律、法规另有规定或者因涉及国家秘密、国家安全等情形"⟩
theorem rule_998a481e4706_6 (e : Evidence) :
    (review check_998a481e4706_6 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_998a481e4706_6.exception = .yes) ∧
    (review check_998a481e4706_6 e = ordinary check_998a481e4706_6.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_998a481e4706_6.exception = .no ∧ e.happened check_998a481e4706_6.action = .yes) :=
  ⟨exception_iff check_998a481e4706_6 e, main_iff check_998a481e4706_6 e⟩
example : tests check_998a481e4706_6 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
