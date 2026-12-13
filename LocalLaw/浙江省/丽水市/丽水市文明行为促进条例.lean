import Std

/- 《丽水市文明行为促进条例》
丽水市人民代表大会常务委员会 · 索引公布日 2020-08-14，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市文明行为促进条例»

/- 原文
第三十三条　市、县（市、区）精神文明建设指导机构可以设立不文明行为曝光平台，对违反本条例规定并受到行政处罚，情节严重、社会影响恶劣的不文明行为，在适当范围和时限内依法予以曝光，但不得涉及国家秘密、商业秘密或者个人隐私的信息。
设立不文明行为曝光平台的，市精神文明建设指导机构应当会同相关行政主管部门，就不文明行为曝光的适用情形、实施主体、实施程序等制定具体办法，报市人民代表大会常务委员会备案。
-/

/- 第三十三条第一款。模型限定于有权指导机构已设平台后的曝光，要求违法且已受处罚、情节严重、社会影响恶劣、范围和时限适当并依法进行，同时排除三类信息 -/
def mayExpose (platform establishedViolation penalized serious badImpact
    appropriateScope appropriatePeriod lawful stateSecret tradeSecret privacy : Bool) : Bool :=
  platform && establishedViolation && penalized && serious && badImpact &&
    appropriateScope && appropriatePeriod && lawful && !(stateSecret || tradeSecret || privacy)

theorem personalPrivacyBarsExposure
    (platform violation penalized serious impact scope period lawful secret trade : Bool) :
    mayExpose platform violation penalized serious impact scope period lawful secret trade true =
      false := by
  simp [mayExpose]

example : mayExpose true true true true true true true true false false false = true := by decide
example : mayExpose true true true true true true true true false false true = false := by decide

/- 原文
第三十四条　违反本条例规定实施不文明行为应当受到行政处罚，行为人主动消除或者减轻违法行为危害后果的，应当从轻或者减轻行政处罚。
因违反本条例规定，行为人应当受到罚款处罚的，可以向行政主管部门申请参加社会服务，经相关行政主管部门同意并完成相应社会服务的，可以依法从轻、减轻或者免除罚款处罚。
社会服务的具体实施办法，由市精神文明建设指导机构制定，并报市人民政府批准实施。
-/

/- 第三十四条第二款罚款处理。对依法应处以罚款的行为人，申请参加社会服务、获得部门同意并完成服务后，可依法从轻、减轻或者免除罚款 -/
def mayAdjustFineThroughService (fineDue applied consent completed lawful : Bool) : Bool :=
  fineDue && applied && consent && completed && lawful

theorem unfinishedServiceBarsFineRelief (fineDue applied consent lawful : Bool) :
    mayAdjustFineThroughService fineDue applied consent false lawful = false := by
  simp [mayAdjustFineThroughService]

example : mayAdjustFineThroughService true true true true true = true := by decide
example : mayAdjustFineThroughService true true true false true = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市文明行为促进条例»


/- 《丽水市文明行为促进条例》
丽水市人民代表大会常务委员会 · 索引公布日 2020-08-14，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市文明行为促进条例».Extra1

/- 原文
第一条　为了培育和践行社会主义核心价值观，推进"绿水青山就是金山银山"理念在丽水的实践，促进文明行为，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。并列建模价值观、生态理念和文明行为三类立法目标。 -/
def civicPurposes (values ecology conduct : Bool) : Bool :=
  values && ecology && conduct

theorem civicPurposesTogether : civicPurposes true true true = true := by decide

example : civicPurposes true true true = true := by decide
example : civicPurposes true false true = false := by decide

/- 原文
第十条　本市重点治理与全国文明城市形象不相符、人民群众反映突出的不文明行为。
-/

/- 重点治理。以文明城市形象不符且群众反映突出刻画重点治理。 -/
def priorityConduct (imageMismatch prominentComplaints : Bool) : Bool :=
  imageMismatch && prominentComplaints

theorem priorityWhenBoth : priorityConduct true true = true := by decide

example : priorityConduct true false = false := by decide
example : priorityConduct false true = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市文明行为促进条例».Extra1
