import Std

/- 《承德市社会信用促进条例》
承德市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
-/

namespace LocalLaw.«河北省».«承德市».«承德市社会信用促进条例»

/- 原文
第二十九条　社会信用主体有权知晓自身信用信息的归集、使用等情况，以及本人信用报告载明的信息来源和变动理由。提供单位应当告知社会信用主体，法律、法规另有规定的除外。
社会信用信息平台应当根据社会信用主体的变化情况，及时更新或者注销社会信用主体的信用信息。
-/

/- 第一款提供单位的告知义务。信用主体知晓自身信用信息归集和使用等情况，以及本人信用报告信息的来源和变动理由。提供单位须告知，法律、法规另有规定的除外 -/
inductive NoticeSubject where
  | collectionOrUse
  | reportSourceOrReason
  | other

def mustNotifyCreditSubject (subject : NoticeSubject) (otherwiseProvided : Bool) : Bool :=
  match subject with
  | .collectionOrUse | .reportSourceOrReason => !otherwiseProvided
  | .other => false

theorem coveredCreditInformationRequiresNotice :
    mustNotifyCreditSubject .collectionOrUse false = true ∧
      mustNotifyCreditSubject .reportSourceOrReason false = true := by decide

example : mustNotifyCreditSubject .reportSourceOrReason true = false := by decide
example : mustNotifyCreditSubject .other false = false := by decide

/- 原文
第三十一条　在失信信息披露期限内，社会信用主体依法纠正失信行为、消除不利影响的，可以向市社会信用主管部门、失信信息提供单位等提出社会信用修复申请，受理单位应当依法依规及时处理。法律、法规和国家规定的不可修复的失信信息，不适用社会信用修复的有关规定。
在规定期限内纠正失信行为、消除不良影响的，不再作为联合惩戒对象。
-/

/- 第一款信用修复申请。在失信信息披露期限内，依法纠正失信行为并消除不利影响，可以申请修复。法律、法规和国家规定不可修复的失信信息除外 -/
def canApplyForCreditRepair
    (withinDisclosurePeriod lawfullyCorrected adverseEffectsRemoved nonRepairable : Bool) : Bool :=
  withinDisclosurePeriod && lawfullyCorrected && adverseEffectsRemoved && !nonRepairable

theorem nonRepairableInformationExcluded (within corrected removed : Bool) :
    canApplyForCreditRepair within corrected removed true = false := by
  simp [canApplyForCreditRepair]

example : canApplyForCreditRepair true true true false = true := by decide
example : canApplyForCreditRepair true true false false = false := by decide

end LocalLaw.«河北省».«承德市».«承德市社会信用促进条例»
