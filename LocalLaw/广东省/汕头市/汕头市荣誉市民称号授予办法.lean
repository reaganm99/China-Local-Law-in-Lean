import Std

/- 《汕头市荣誉市民称号授予办法》
汕头市人民代表大会常务委员会 · 索引公布日 2001-10-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市荣誉市民称号授予办法»

/- 原文
第六条　荣誉市民在本市可以享受以下待遇：
（一）应邀列席每年市人民代表大会全体会议；
（二）应邀参加由市人民政府有关部门组织的考察观光活动；
（三）应邀参加本市举行的重大庆典活动，并享受贵宾礼遇；
（四）在本市短期停留期间，有关部门在食宿、交通、就医等方面提供便利；
（五）进出汕头口岸时，享受贵宾礼遇，各查验单位优先办理相关手续。
-/

/- 第六条第三、四项。获邀参加本市重大庆典时享受贵宾礼遇。在本市短期停留期间，有关部门在食宿、交通、就医等方面提供便利 -/
def eligibleForCeremonyCourtesy (honoraryCitizen invitedToLocalMajorCeremony : Bool) : Bool :=
  honoraryCitizen && invitedToLocalMajorCeremony

def eligibleForShortStayConveniences (honoraryCitizen onLocalShortStay : Bool) : Bool :=
  honoraryCitizen && onLocalShortStay

theorem shortStayConveniencesDoNotRequireCeremonyInvitation :
    eligibleForShortStayConveniences true true = true ∧
    eligibleForCeremonyCourtesy true false = false := by decide

example : eligibleForCeremonyCourtesy true true = true := by decide
example : eligibleForShortStayConveniences false true = false := by decide

/- 原文
第八条　有关行政管理部门在依法处理涉及荣誉市民的案件之前，应当及时向市人民政府办公室或市人民政府外事侨务部门、台湾事务部门通报，并将处理意见及时报告市人民政府。
-/

/- 第八条。有关行政管理部门依法处理涉及荣誉市民的案件时，须事先及时向条文所列部门之一通报，并及时向市人民政府报告处理意见 -/
def satisfiesCaseNoticeAndReport
    (caseInvolvesHonoraryCitizen timelyPriorNoticeToGovernmentOffice
      timelyPriorNoticeToForeignAndOverseasChineseAffairs
      timelyPriorNoticeToTaiwanAffairs timelyOpinionReportToCityGovernment : Bool) : Bool :=
  !caseInvolvesHonoraryCitizen ||
    ((timelyPriorNoticeToGovernmentOffice ||
        timelyPriorNoticeToForeignAndOverseasChineseAffairs ||
        timelyPriorNoticeToTaiwanAffairs) && timelyOpinionReportToCityGovernment)

theorem reportDoesNotCureMissingPriorNotice :
    satisfiesCaseNoticeAndReport true false false false true = false := by decide

example : satisfiesCaseNoticeAndReport true false true false true = true := by decide
example : satisfiesCaseNoticeAndReport true true false false false = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市荣誉市民称号授予办法»


/- 《汕头市荣誉市民称号授予办法》
汕头市人民代表大会常务委员会 · 索引公布日 2001-10-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市荣誉市民称号授予办法».Extra5

/- 原文
第五条　对决定授予荣誉市民称号的华侨、港澳台同胞、外国人士和其他市外人士，由市人民政府举行授予荣誉市民称号仪式，颁发由市长签署的荣誉市民证书。
-/

/- 四类市外人士的授称仪式及证书。决定授称后由市政府举行仪式，并颁发市长签署的证书 -/
inductive Recipient where
  | overseasChinese | hongKongMacaoTaiwan | foreign | otherNonlocal | local

def ceremonyAndMayorSignedCertificate (person : Recipient) (awardDecided : Bool) : Bool :=
  match person with
  | .local => false
  | _ => awardDecided

theorem overseasChineseAward : ceremonyAndMayorSignedCertificate .overseasChinese true = true := rfl
example : ceremonyAndMayorSignedCertificate .otherNonlocal true = true := rfl
example : ceremonyAndMayorSignedCertificate .foreign false = false := rfl

end LocalLaw.«广东省».«汕头市».«汕头市荣誉市民称号授予办法».Extra5
