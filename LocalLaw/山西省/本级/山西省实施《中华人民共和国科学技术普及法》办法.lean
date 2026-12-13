import Std

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国科学技术普及法》办法»

/- 原文
第十四条　报刊、广播、电视等新闻媒体应当开设科普宣传专版、专栏和专题节目，制作、发布公益性科普广告;省级电视台应当在专门频道中开展科普宣传。影视生产、发行和放映单位应当加强科普影视作品的制作、发行和放映;书刊出版、发行单位应当扶持科普书刊的出版、发行;综合性互联网站应当开设科普网页。
-/

/- 新闻媒体和省级电视台。省级电视台同时承担新闻媒体的一般科普宣传义务和在专门频道开展宣传的义务 -/
def mediaPublicityCompliant (provincialTv generalPublicity dedicatedChannel : Bool) :
    Prop :=
  generalPublicity = true ∧ (provincialTv = true → dedicatedChannel = true)

theorem provincialTelevisionMustMeetBothDuties (generalPublicity dedicatedChannel : Bool) :
    mediaPublicityCompliant true generalPublicity dedicatedChannel ↔
      generalPublicity = true ∧ dedicatedChannel = true := by
  simp [mediaPublicityCompliant]

example : mediaPublicityCompliant true true true := by
  unfold mediaPublicityCompliant
  decide

example : ¬ mediaPublicityCompliant true true false := by
  unfold mediaPublicityCompliant
  decide

example : mediaPublicityCompliant false true false := by
  unfold mediaPublicityCompliant
  decide

/- 原文
第二十六条　违反本办法规定，将政府投资建设的科普场馆、设施擅自改为他用的，由县级以上人民政府科学技术行政主管部门责令限期改正;情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。侵占、毁损科普场馆、设施的，依法责令其停止侵害、恢复原状或者赔偿损失;构成犯罪的，依法追究刑事责任。
-/

/- 政府投资科普场馆设施擅自改用。政府投资建设的科普场馆设施被擅自改为他用时，由县级以上政府科技行政主管部门责令限期改正。情节严重时依法处分相关直接责任人员 -/
def deadlineCorrectionRequired (publiclyFunded unauthorizedRepurposing : Bool) : Prop :=
  publiclyFunded = true ∧ unauthorizedRepurposing = true

def repurposingDisciplineRequired
    (publiclyFunded unauthorizedRepurposing serious : Bool) : Prop :=
  deadlineCorrectionRequired publiclyFunded unauthorizedRepurposing ∧ serious = true

theorem seriousRepurposingDisciplineImpliesCorrection
    (publiclyFunded unauthorizedRepurposing serious : Bool)
    (h : repurposingDisciplineRequired publiclyFunded unauthorizedRepurposing serious) :
    deadlineCorrectionRequired publiclyFunded unauthorizedRepurposing :=
  h.1

example : repurposingDisciplineRequired true true true := by
  unfold repurposingDisciplineRequired deadlineCorrectionRequired
  decide

example : ¬ repurposingDisciplineRequired true true false := by
  unfold repurposingDisciplineRequired deadlineCorrectionRequired
  decide

example : ¬ deadlineCorrectionRequired true false := by
  unfold deadlineCorrectionRequired
  decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国科学技术普及法》办法»
