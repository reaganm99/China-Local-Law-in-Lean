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


/- 《宁波市预防和制止家庭暴力条例》
宁波市人民代表大会常务委员会 · 索引公布日 2022-12-30，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市预防和制止家庭暴力条例».Extra20

/- 原文
第二十条　具有下列情形之一的,公安机关应当对加害人出具家庭暴力告诫书:
（一）加害人拒不接受批评教育的；
（二）因实施家庭暴力曾被公安机关批评教育的；
（三）未能取得受害人谅解并且受害人要求出具的；
（四）对未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者实施家庭暴力，情节轻微的；
（五）其他依法应当出具家庭暴力告诫书的情形。
家庭暴力告诫书应当包括加害人的身份信息、家庭暴力的事实陈述、禁止加害人实施家庭暴力,以及实施家庭暴力行为的法律后果等内容。
家庭暴力告诫书由公安机关在结案当日出具并送交加害人、受害人,同时书面通知村（居）民委员会、妇女联合会等有关组织,并做好记录。
-/

/- 家庭暴力告诫书。有任一法定情形应当出具；应有身份、事实、禁令与后果，结案当日出具并送达双方、通知组织及记录。 -/
def domesticViolenceWarningRequired (refusesEducation previouslyEducated noForgiveness victimRequests
    minorAgainstProtectedPerson otherStatutoryTrigger : Bool) : Bool :=
  refusesEducation || previouslyEducated || (noForgiveness && victimRequests) ||
  minorAgainstProtectedPerson || otherStatutoryTrigger
def domesticViolenceWarningProcess (identity facts prohibition consequences sameDay deliveredBoth
    notifiesOrganizations logged : Bool) : Bool :=
  identity && facts && prohibition && consequences && sameDay && deliveredBoth && notifiesOrganizations && logged
theorem warningOnVictimRequestWithoutForgiveness (noForgiveness victimRequests : Bool) :
    domesticViolenceWarningRequired false false noForgiveness victimRequests false false = true ↔
    noForgiveness = true ∧ victimRequests = true := by
  simp [domesticViolenceWarningRequired, Bool.and_eq_true]
example : domesticViolenceWarningRequired false false true true false false = true := by decide
example : domesticViolenceWarningRequired false false true false false false = false := by decide
example : domesticViolenceWarningProcess true true true true false true true true = false := by decide

/- 原文
第二十三条　支持遭受家庭暴力或者面临家庭暴力现实危险的当事人收集、保存下列材料:
（一）公安机关出具的出警记录、询（讯）问笔录、接警记录、报警回执、家庭暴力告诫书、行政处罚决定书等；
（二）加害人曾出具的保证书或者悔过书等；
（三）记录家庭暴力发生或者解决过程等的视听资料；
（四）加害人与受害人或者其近亲属之间的电话录音、短信、即时通讯信息、电子邮件等；
（五）医疗机构的诊疗记录；
（六）受害人的投诉、反映或者求助的记录；
（七）证人证言；
（八）伤情鉴定意见；
（九）其他能够证明受害人遭受家庭暴力或者面临家庭暴力现实危险的材料。
-/

/- 当事人证据保存支持。遭受家暴或面临现实危险的当事人可收集保存明列材料以及能证明事实或危险的其他材料。 -/
inductive DomesticViolenceEvidence where
  | policeRecord | apologyOrGuarantee | audiovisual | communications | medicalRecord
  | complaintOrHelpRecord | witness | injuryAssessment | otherProbative | unrelated
  deriving DecidableEq
def supportsEvidencePreservation (experiencedViolence realDanger : Bool) (material : DomesticViolenceEvidence) : Bool :=
  (experiencedViolence || realDanger) && (material != .unrelated)
theorem witnessEvidenceSupportedIff (experiencedViolence realDanger : Bool) :
    supportsEvidencePreservation experiencedViolence realDanger .witness = true ↔
    experiencedViolence = true ∨ realDanger = true := by
  simp [supportsEvidencePreservation, Bool.or_eq_true]
example : supportsEvidencePreservation false true .medicalRecord = true := by decide
example : supportsEvidencePreservation false false .medicalRecord = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市预防和制止家庭暴力条例».Extra20
