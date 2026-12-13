import Std

/- 《河北省工会劳动法律监督条例》
河北省人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
-/

namespace LocalLaw.«河北省».«本级».«河北省工会劳动法律监督条例»

/- 原文
第十四条　工会劳动法律监督委员会委员、工会劳动法律监督员不得徇私舞弊，不得干扰用人单位的正常生产秩序，不得泄露在履职过程中知悉的个人隐私和用人单位的商业秘密。
-/

/- 监督人员履职规范。委员和监督员不得徇私舞弊、干扰正常生产秩序或泄露履职中知悉的个人隐私和商业秘密 -/
def conductComplies (favoritism disruption privacyDisclosure secretDisclosure : Bool) : Bool :=
  !(favoritism || disruption || privacyDisclosure || secretDisclosure)

theorem businessSecretDisclosureFails (favoritism disruption privacyDisclosure : Bool) :
    conductComplies favoritism disruption privacyDisclosure true = false := by
  cases favoritism <;> cases disruption <;> cases privacyDisclosure <;> decide

example : conductComplies false false false false = true := by decide
example : conductComplies false false true false = false := by decide

/- 原文
第二十六条　职工申请仲裁、提起诉讼时需要使用工会实施劳动法律监督获取的有关资料的，在不违反保密规定的情况下，工会应当向职工无偿提供。
-/

/- 职工无偿取得监督资料。职工申请仲裁或提起诉讼时需要使用工会监督获取的有关资料，且提供资料不违反保密规定的，工会负有无偿提供义务 -/
def freeProvisionRequired (arbitration litigation needsSupervisionRecords confidentialityPermits : Bool) : Bool :=
  (arbitration || litigation) && needsSupervisionRecords && confidentialityPermits

theorem confidentialityBarsFreeProvisionDuty (arbitration litigation needsSupervisionRecords : Bool) :
    freeProvisionRequired arbitration litigation needsSupervisionRecords false = false := by
  cases arbitration <;> cases litigation <;> cases needsSupervisionRecords <;> decide

example : freeProvisionRequired false true true true = true := by decide
example : freeProvisionRequired true false true true = true := by decide
example : freeProvisionRequired false false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省工会劳动法律监督条例»
