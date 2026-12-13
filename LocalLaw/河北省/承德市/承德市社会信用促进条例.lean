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


/- 《承德市社会信用促进条例》
承德市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
-/

namespace LocalLaw.«河北省».«承德市».«承德市社会信用促进条例».Extra23

/- 原文
第二十三条　对信用状况良好的社会信用主体，有关部门在法定权限范围内采取下列激励措施：
（一）在政府采购、招标投标、财政性资金项目安排、公共资源配置、荣誉评选等活动中，同等条件下列为优先选择对象；
（二）在日常监管中，合理降低抽查比例和频次；
（三）对于从事非营利性的民生工程项目，根据有关规定给予政策支持；
（四）在信用门户网站等媒体宣传推介；
（五）国家、省和市规定的其他激励措施。
-/

/- 良好信用主体的激励。在法定权限和良好信用前提下，按措施检查原文所列条件。 -/
inductive CreditIncentive where
  | priority | reducedChecks | publicProjectSupport | publicity | otherEstablished

def creditIncentiveApplies (goodCredit withinAuthority : Bool) (measure : CreditIncentive)
    (listedActivity equalTerms reasonable routine nonprofit livelihood rules authorizedMedia established : Bool) :
    Bool :=
  goodCredit && withinAuthority &&
    (match measure with
     | .priority => listedActivity && equalTerms
     | .reducedChecks => reasonable && routine
     | .publicProjectSupport => nonprofit && livelihood && rules
     | .publicity => authorizedMedia
     | .otherEstablished => established)

theorem priorityNeedsAuthority :
    creditIncentiveApplies true false .priority true true false false false false false false false = false := rfl

example : creditIncentiveApplies true true .priority true true false false false false false false false = true := rfl
example : creditIncentiveApplies true true .priority true false false false false false false false false = false := rfl

end LocalLaw.«河北省».«承德市».«承德市社会信用促进条例».Extra23
