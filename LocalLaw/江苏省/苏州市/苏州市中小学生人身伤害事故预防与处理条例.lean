import Std

/- 《苏州市中小学生人身伤害事故预防与处理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2004-08-27，施行日 2005-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市中小学生人身伤害事故预防与处理条例»

/- 原文
第二十三条　学生伤害事故发生后，当事人可以自愿协商处理，也可以向学校所在地的教育行政主管部门及有关部门申请调解，或者依法直接提起诉讼。
-/

/- 学生伤害事故的处理途径。事故发生后，当事人可自愿协商、向规定机关申请调解或依法直接起诉。 -/
inductive Article23Route where
  | negotiation
  | mediation
  | directAction

def article23Available (accidentOccurred : Bool) (route : Article23Route)
    (voluntary locationAuthority statutoryAction : Bool) : Bool :=
  accidentOccurred &&
    match route with
    | .negotiation => voluntary
    | .mediation => locationAuthority
    | .directAction => statutoryAction

theorem article23_direct_action (occurred voluntary locationAuthority lawful : Bool) :
    article23Available occurred .directAction voluntary locationAuthority lawful =
      (occurred && lawful) := rfl

example : article23Available true .directAction false false true = true := rfl
example : article23Available true .mediation true false true = false := rfl
example : article23Available false .negotiation true true true = false := rfl

/- 原文
第三十条　学生伤害事故的赔偿，应当根据当事人的协议或者人民法院生效的法律文书执行。
-/

/- 学生伤害事故赔偿的执行依据。赔偿根据当事人的协议或者人民法院生效的法律文书执行。 -/
def article30HasBasis (partyAgreement courtInstrument instrumentEffective : Bool) : Bool :=
  partyAgreement || (courtInstrument && instrumentEffective)

theorem article30_compensation_basis (courtInstrument effective : Bool) :
    article30HasBasis false courtInstrument effective =
      (courtInstrument && effective) := rfl

example : article30HasBasis true false false = true := rfl
example : article30HasBasis false true true = true := rfl
example : article30HasBasis false true false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市中小学生人身伤害事故预防与处理条例»
