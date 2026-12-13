import Std

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2018-12-27
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市侵华日军第七三一部队旧址保护条例»

/- 原文
第一条　为了加强对侵华日军第七三一部队旧址的保护，发挥其揭露法西斯战争罪行，进行和平与爱国主义教育的重要作用，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。区分本条载明的直接目的与未列入本条的目的。 -/
def heritageStatedPurpose (purpose : Nat) : Bool :=
  decide (purpose < 3)

theorem heritageStatedPurposePositive : heritageStatedPurpose 2 = true := by decide

example : heritageStatedPurpose 2 = true := by decide
example : heritageStatedPurpose 3 = false := by decide

/- 原文
第三条　旧址范围包括平房营区旧址、城子沟野外实验场遗址、细菌弹壳制造厂遗址、吉林街联络处旧址、教化街营外宿舍旧址、日本领事馆旧址。
-/

/- 旧址地理范围。平房营区、城子沟、弹壳制造厂、吉林街联络处、教化街宿舍、日本领事馆分别对应编号零至五。 -/
def inListedHeritageSites (site : Nat) : Bool :=
  decide (site < 6)

theorem inListedHeritageSitesPositive : inListedHeritageSites 5 = true := by decide

example : inListedHeritageSites 5 = true := by decide
example : inListedHeritageSites 6 = false := by decide

/- 原文
第十五条　在旧址保护范围内除进行旧址建筑的修缮、保养、考古发掘和展示工程，不得进行其他建设工程或者爆破、钻探、挖掘等作业。
因特殊情况确需在旧址保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当经依法批准后实施。建设单位在施工中应当采取有效保护措施确保旧址安全。
-/

/- 保护范围内其他建设工程。因特殊情况确需开展其他建设工程的，须依法批准并在施工中采取有效保护措施。 -/
def otherConstructionCompliant (exceptionalNeed approved effectiveProtection : Bool) : Bool :=
  exceptionalNeed && approved && effectiveProtection

theorem otherConstructionCompliantPositive : otherConstructionCompliant true true true = true := by decide

example : otherConstructionCompliant true true true = true := by decide
example : otherConstructionCompliant true true false = false := by decide

/- 原文
第十九条　在旧址保护范围内现有的不符合旧址保护规划或者影响旧址历史风貌的非文物建筑物、构筑物，应当有计划地逐步拆除或者按照旧址保护规划进行改造。
-/

/- 非文物建筑的处置。保护范围内现有非文物建筑不符合规划或影响历史风貌的，须有计划地逐步拆除或按规划改造。 -/
def heritageBuildingActionRequired (existingNonRelicInArea conflictsWithPlan affectsHistoricCharacter : Bool) : Bool :=
  existingNonRelicInArea && (conflictsWithPlan || affectsHistoricCharacter)

theorem heritageBuildingActionRequiredPositive : heritageBuildingActionRequired true false true = true := by decide

example : heritageBuildingActionRequired true false true = true := by decide
example : heritageBuildingActionRequired false true true = false := by decide

/- 原文
第二十七条　违反本条例规定，对旧址建筑有下列行为之一的，由市文物行政主管部门按照下列规定处罚：
（一）在旧址建筑内存放易燃、易爆、腐蚀性等危险品和堆放杂物的，责令改正，处以五千元以上一万元以下罚款；情节严重的，处以一万元以上二万元以下罚款。
（二）改变旧址建筑原有的立面造型、表面材质、色调，擅自在旧址建筑上添加设备或者构件，责令改正，处以五千元以上一万元以下罚款；造成严重后果的，处以一万元以上二万元以下罚款。
-/

/- 擅改建筑外观的罚款。对适用第二项的行为，通常罚款五千元至一万元，造成严重后果的为一万元至二万元。 -/
def appearanceFineWithinRange (seriousConsequence : Bool) (amount : Nat) : Bool :=
  if seriousConsequence then decide (10000 ≤ amount ∧ amount ≤ 20000) else decide (5000 ≤ amount ∧ amount ≤ 10000)

theorem appearanceFineWithinRangePositive : appearanceFineWithinRange true 20000 = true := by decide

example : appearanceFineWithinRange true 20000 = true := by decide
example : appearanceFineWithinRange true 9999 = false := by decide

/- 原文
第三十条　违反本条例规定，应当予以治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚。
-/

/- 治安处罚机关。应予治安管理处罚的违规行为由公安机关处罚。 -/
def publicSecurityHandlesViolation (ordinanceViolation publicSecurityPenaltyApplies : Bool) : Bool :=
  ordinanceViolation && publicSecurityPenaltyApplies

theorem publicSecurityHandlesViolationPositive : publicSecurityHandlesViolation true true = true := by decide

example : publicSecurityHandlesViolation true true = true := by decide
example : publicSecurityHandlesViolation true false = false := by decide

/- 原文
第三十一条　违反本条例其他规定的，由有关行政主管部门按照相关法律法规予以处罚。
-/

/- 其他违规的处罚。其他违规由有关行政主管部门依相关法律法规予以处罚。 -/
def otherViolationHandledUnderApplicableLaw (otherViolation competentAuthority appliesRelevantLaw : Bool) : Bool :=
  otherViolation && competentAuthority && appliesRelevantLaw

theorem otherViolationHandledUnderApplicableLawPositive : otherViolationHandledUnderApplicableLaw true true true = true := by decide

example : otherViolationHandledUnderApplicableLaw true true true = true := by decide
example : otherViolationHandledUnderApplicableLaw true false true = false := by decide

/- 原文
第三十二条　本条例自2011年11月1日起施行。
PAGE
- 4 -
-/

/- 施行日。使用公历年月日的八位整数编码，检验二〇一一年十一月一日的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def heritageCommencementReached (date : Nat) : Bool :=
  decide (20111101 ≤ date)

theorem heritageCommencementReachedPositive : heritageCommencementReached 20111101 = true := by decide

example : heritageCommencementReached 20111101 = true := by decide
example : heritageCommencementReached 20111031 = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市侵华日军第七三一部队旧址保护条例»
