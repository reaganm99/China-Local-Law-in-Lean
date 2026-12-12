import Std

/- 《无锡市工会劳动法律监督条例》
无锡市人民代表大会常务委员会 · 索引公布日 2006-10-01，施行日 2007-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市工会劳动法律监督条例»

/- 原文
第十五条　工会对违反劳动法律、法规，侵犯劳动者合法权益行为的举报和投诉，应当登记受理，并及时调查处理。
-/

/- 举报和投诉的登记受理与调查处理。举报或投诉涉及违反劳动法律法规且侵犯劳动者合法权益时，工会应登记受理并及时调查处理。 -/
def complaintSteps (reportOrComplaint violatesLaborLaw infringesRights : Bool) : Bool × Bool :=
  let required := reportOrComplaint && violatesLaborLaw && infringesRights
  (required, required)

theorem qualifyingComplaintRequiresBothSteps :
    complaintSteps true true true = (true, true) := rfl

example : complaintSteps true true false = (false, false) := rfl
example : complaintSteps true false true = (false, false) := rfl

/- 原文
第二十三条　用人单位违反本条例的规定，阻挠工会劳动法律监督工作、拒绝工会劳动法律监督员进行监督检查和调查、取证，或者对工会劳动法律监督员和举报人打击报复的，工会可以向有关行政部门提出《工会劳动法律监督建议书》，由有关行政部门责令改正，并视情节轻重，依法作出处理。
-/

/- 工会提出监督建议书。用人单位违反条例，阻挠监督、拒绝监督检查或调查取证、或者打击报复时，工会可以提出监督建议书。 -/
def mayRecommendCorrection
    (violatesRegulation obstructsSupervision refusesInspectionOrInvestigation retaliates : Bool) :
    Bool :=
  violatesRegulation && (obstructsSupervision || refusesInspectionOrInvestigation || retaliates)

theorem retaliationSufficesForRecommendation :
    mayRecommendCorrection true false false true = true := rfl

example : mayRecommendCorrection true true false false = true := rfl
example : mayRecommendCorrection true false false false = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市工会劳动法律监督条例»
