import Std

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286462152352
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第七条　对回我省定居的华侨，各级人民政府及有关部门给予妥善安置。
拟回我省定居的华侨，可以按照国家有关规定提出书面申请，经审查同意定居的，由省公安机关核发《华侨回国定居证》。
-/

/- 拟回省定居华侨的办证。拟回省定居的华侨依国家规定提出书面申请，经审查同意后由省公安机关核发定居证 -/
def provincePoliceIssuesCertificate
    (eligibleApplicant writtenApplicationUnderNationalRules approved : Bool) : Bool :=
  eligibleApplicant && writtenApplicationUnderNationalRules && approved

theorem settlementApprovalRequiresCertificate :
    provincePoliceIssuesCertificate true true true = true := by decide

example : provincePoliceIssuesCertificate true true false = false := by decide
example : provincePoliceIssuesCertificate true true true = true := by decide

/- 原文
第二十条　归侨、侨眷可以依法自由支配侨汇，任何单位和个人都无权干涉。
禁止任何单位或者个人非法向银行查询侨汇凭证，或者要求提供侨汇储户名单。
归侨、侨眷可以依法将侨汇按个人意愿转成外币存款，或者卖给外汇指定银行，有关银行应当依法及时办理。
-/

/- 侨汇办理。归侨或侨眷依法选择转存外币或向外汇指定银行出售时，有关银行应依法及时办理 -/
def promptlyProcessRemittance
    (eligibleHolder lawfulTransaction choosesForeignCurrencyDeposit
      choosesSaleToDesignatedBank : Bool) : Bool :=
  eligibleHolder && lawfulTransaction &&
    (choosesForeignCurrencyDeposit || choosesSaleToDesignatedBank)

theorem bothLawfulRemittanceChoicesRequireProcessing :
    promptlyProcessRemittance true true true false = true ∧
    promptlyProcessRemittance true true false true = true := by decide

example : promptlyProcessRemittance true true false true = true := by decide
example : promptlyProcessRemittance true false true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法»
