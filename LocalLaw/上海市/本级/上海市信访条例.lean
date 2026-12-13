import Std

/- 《上海市信访条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-05-24，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
-/

namespace LocalLaw.«上海市».«本级».«上海市信访条例»

/- 原文
第三十六条　信访人提出的信访事项，属于本机关法定职权范围并符合本条例第三十三条规定的，应当受理；属于本机关法定职权范围但应当通过相关法定程序处理的，按照相关法定程序处理。
对不属于本机关职权的信访事项或者依法应当通过诉讼、仲裁、行政复议等法定途径解决的信访事项，不予受理并告知信访人向有关国家机关或者机构提出。
-/

/- 信访事项受理及分流。区分本机关职权、第三十三条的条件、本机关其他法定程序，以及诉讼等法定途径。 -/
inductive PetitionDisposition
  | accept | followOtherProcedure | rejectAndNotify

def petitionDisposition (withinAuthority meetsArticle33 internalProcedure externalProcedure : Bool) :
    Option PetitionDisposition :=
  if !withinAuthority || externalProcedure then some .rejectAndNotify
  else if internalProcedure then some .followOtherProcedure
  else if meetsArticle33 then some .accept
  else none

theorem outsideAuthorityRequiresNotice (meetsArticle33 internalProcedure externalProcedure : Bool) :
    petitionDisposition false meetsArticle33 internalProcedure externalProcedure =
      some .rejectAndNotify := rfl

example : petitionDisposition true true false false = some .accept := rfl
example : petitionDisposition true true false true = some .rejectAndNotify := rfl

/- 原文
第四十二条　有下列情形之一的，信访受理程序终结。信访人仍然以同一事实和理由提出投诉请求的，各级人民政府信访工作机构和其他行政机关不再受理，并应当对信访人做好说服、解释等工作：
（一）经行政机关复核完毕的；
（二）经市人民政府所属工作部门或者区人民政府核查完毕，且核查结果经市人民政府信访工作机构审核同意的。
前款第二项规定的信访事项核查应当履行调查核实、听证评议、集体研究、结论告知等程序，具体办法由市人民政府另行规定。
-/

/- 受理程序终结后的同一投诉请求。行政复核完成或者规定机关完成核查且市政府信访机构审核同意后，对同一事实和理由的重复投诉不再受理。 -/
def repeatComplaintBarred (reviewCompleted verificationCompleted cityApproval sameFacts sameReasons :
    Bool) : Bool :=
  (reviewCompleted || (verificationCompleted && cityApproval)) && sameFacts && sameReasons

theorem reviewedRepeatRequiresSameFactsAndReasons
    (verificationCompleted cityApproval sameFacts sameReasons : Bool) :
    repeatComplaintBarred true verificationCompleted cityApproval sameFacts sameReasons =
      (sameFacts && sameReasons) := rfl

example : repeatComplaintBarred false true true true true = true := rfl
example : repeatComplaintBarred false true false true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市信访条例»


/- 《上海市信访条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-05-24，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
-/

namespace LocalLaw.«上海市».«本级».«上海市信访条例».Extra16

/- 原文
第十六条　依法应当通过行政许可等行政程序处理或者依法可以通过诉讼、仲裁、行政复议等法定途径解决的事项，信访人应当依照法定程序向有关国家机关或者机构提出。
-/

/- 全文。属行政程序及司法仲裁复议途径的依法向相应机关或机构提出。 -/
def petitionLegalRoute16 (administrativeProcedure litigation arbitration reconsideration appropriateAuthority statutoryProcess : Bool) : Bool := (administrativeProcedure || litigation || arbitration || reconsideration) && appropriateAuthority && statutoryProcess
theorem petitionLegalRoute16Positive : petitionLegalRoute16 false false true true true true = true := rfl
example : petitionLegalRoute16 false false true true true true = true := rfl
example : petitionLegalRoute16 false false true true true false = false := rfl

/- 原文
第四十七条　信访工作机构对前来走访的传染病患者、疑似传染病患者，应当通知市和区卫生等部门按照《中华人民共和国传染病防治法》的有关规定处理。
-/

/- 机关通知程序。来访者患者或疑似患者情形，信访机构通知市区卫生部门依法处理。 -/
def petitionHealthNotification47 (petitionOffice onsiteVisitor infected suspected notifiedHealthDepartments : Bool) : Bool := petitionOffice && onsiteVisitor && (infected || suspected) && notifiedHealthDepartments
theorem petitionHealthNotification47Positive : petitionHealthNotification47 true true false true true = true := rfl
example : petitionHealthNotification47 true true false true true = true := rfl
example : petitionHealthNotification47 true true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市信访条例».Extra16
