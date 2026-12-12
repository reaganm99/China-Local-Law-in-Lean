import Std

/- 《宁波市预防和制止家庭暴力条例》
宁波市人民代表大会常务委员会 · 索引公布日 2022-12-30，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市预防和制止家庭暴力条例»

/- 原文
第十六条　受害人及其法定代理人、近亲属可以向加害人或者受害人所在单位、镇（乡）人民政府、街道办事处、村（居）民委员会、工会、共产主义青年团、妇女联合会、残疾人联合会以及老龄工作委员会等单位投诉、反映或者求助。
受害人及其法定代理人、近亲属也可以向公安机关报案或者依法向人民法院提起诉讼。
-/

/- 第二款报案和起诉权。受害人及其法定代理人、近亲属均可向公安机关报案，也可依法向人民法院起诉。 -/
inductive Applicant16 where
  | victim | legalRepresentative | closeRelative | other

inductive Route16 where
  | policeReport | courtAction (meetsLegalRequirements : Bool)

def routePermitted16 (applicant : Applicant16) (route : Route16) : Bool :=
  match applicant, route with
  | .other, _ => false
  | _, .policeReport => true
  | _, .courtAction meetsLegalRequirements => meetsLegalRequirements

theorem eligiblePersonMayChooseRoute (applicant : Applicant16)
    (eligible : applicant ≠ .other) (legal : Bool) :
    routePermitted16 applicant .policeReport = true ∧
      routePermitted16 applicant (.courtAction legal) = legal := by
  cases applicant with
  | other => exact (eligible rfl).elim
  | victim => exact ⟨rfl, rfl⟩
  | legalRepresentative => exact ⟨rfl, rfl⟩
  | closeRelative => exact ⟨rfl, rfl⟩

example : routePermitted16 .closeRelative .policeReport = true := rfl
example : routePermitted16 .legalRepresentative (.courtAction true) = true := rfl
example : routePermitted16 .victim (.courtAction false) = false := rfl

/- 原文
第三十二条　有关单位和组织及其工作人员在处理家庭暴力案件及其相关事务时,应当尊重受害人真实意愿,保护当事人隐私。
侵犯家庭暴力当事人隐私的,当事人可以要求有权机关依法处理。
-/

/- 第一款案件及相关事务办理义务。有关单位、组织及其工作人员办理案件和相关事务时，应同时尊重受害人真实意愿、保护当事人隐私。 -/
def caseHandlingDutyMet (coveredHandler handlingCaseOrRelatedAffair
    respectsVictimWishes protectsPartyPrivacy : Bool) : Bool :=
  !(coveredHandler && handlingCaseOrRelatedAffair) ||
    (respectsVictimWishes && protectsPartyPrivacy)

theorem caseHandlingRequiresBothProtections (respect privacy : Bool) :
    caseHandlingDutyMet true true respect privacy = true ↔
      respect = true ∧ privacy = true := by
  cases respect <;> cases privacy <;> decide

example : caseHandlingDutyMet true true true true = true := rfl
example : caseHandlingDutyMet true true true false = false := rfl
example : caseHandlingDutyMet true true false true = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市预防和制止家庭暴力条例»
