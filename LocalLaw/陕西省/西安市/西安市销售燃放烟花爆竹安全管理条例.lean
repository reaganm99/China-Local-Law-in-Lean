import Std

/- 《西安市销售燃放烟花爆竹安全管理条例》
西安市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284916dd081a
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
-/

namespace LocalLaw.«陕西省».«西安市».«西安市销售燃放烟花爆竹安全管理条例»

/- 原文
第一条　为加强销售、燃放烟花爆竹的安全管理，保障国家、集体财产和公民人身、财产安全，减少环境污染，维护社会秩序，根据国务院《烟花爆竹安全管理条例》及有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的安全保障。保障国家、集体财产以及公民人身和财产安全 -/
def article1Rule (publicAssets collectiveAssets personalSafety privateAssets : Bool) : Bool :=
  publicAssets && collectiveAssets && personalSafety && privateAssets

theorem article1Criterion (state collective property : Bool) : article1Rule state collective false property = false := by cases state <;> cases collective <;> cases property <;> decide

example : article1Rule true true true true = true := by decide
example : article1Rule true true false true = false := by decide

/- 原文
第四条　本市行政区域内的国家机关、学校、幼儿园、医院、疗养院、影剧院、博物馆、图书馆、商场、机场、车站、文物保护单位、风景名胜区、林地、贮木场、仓库、加油站、煤气站、液化气站、天然气站等重点消防单位的场地及周边安全距离以内区域，为禁止销售、燃放烟花爆竹的区域。
前款以外的新城、碑林、莲湖、雁塔、灞桥、未央、长安等
行政区内的城市建成区，为限制销售、燃放烟花爆竹的区域。
阎良区、临潼区及市辖县限制销售、燃放烟花爆竹的区域，由区县人民政府划定并公告。
-/

/- 限制区域划定和公告。阎良、临潼及市辖县的限制区域由区县人民政府划定并公告 -/
def article4Rule (designatedByGovernment announced : Bool) : Bool :=
  designatedByGovernment && announced

theorem article4Criterion (designated : Bool) : article4Rule designated false = false := by cases designated <;> decide

example : article4Rule true true = true := by decide
example : article4Rule true false = false := by decide

/- 原文
第五条　禁止销售、燃放烟花爆竹的区域，任何单位和个人不得销售、燃放烟花爆竹。
-/

/- 禁止区域的销售禁令。已认定为禁止区域内不得销售 -/
def article5Rule (prohibitedArea sale : Bool) : Bool :=
  prohibitedArea && sale

theorem article5Criterion : article5Rule true true = true := rfl

example : article5Rule true true = true := by decide
example : article5Rule false true = false := by decide

/- 原文
第六条　烟花爆竹销售的时间为农历除夕前十日至农历正月十五期间，其他时间禁止销售。
限制销售、燃放烟花爆竹的区域，农历除夕至农历正月十五期间可以燃放烟花爆竹，其他时间禁止燃放。
-/

/- 销售期间。以除夕前十日为销售窗口起点，以正月十五为终点，两个边界均含 -/
def article6Rule (atOrAfterStart atOrBeforeEnd : Bool) : Bool :=
  atOrAfterStart && atOrBeforeEnd

theorem article6Criterion (start : Bool) : article6Rule start false = false := by cases start <;> decide

example : article6Rule true true = true := by decide
example : article6Rule true false = false := by decide

/- 原文
第七条　燃放烟花爆竹，不得向行人、车辆、建筑物、构筑物和人群密集场所投掷，不得影响交通秩序。
禁止在居住区的楼道、阳台燃放烟花爆竹。
-/

/- 交通秩序。燃放不得影响交通秩序 -/
def article7Rule (discharge trafficDisruption : Bool) : Bool :=
  discharge && trafficDisruption

theorem article7Criterion (discharge : Bool) : article7Rule discharge false = false := by cases discharge <;> decide

example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide

/- 原文
第八条　举行焰火晚会以及其他大型焰火燃放活动的，主办单位应当向公安机关提出申请，领取《焰火燃放许可证》，并按照许可证规定的时间、地点、环境、活动性质、规模以及燃放烟花爆竹的种类、规格、数量、燃放安全规程和经许可的燃放作业方案进行。
-/

/- 大型活动申请与领证。大型焰火活动主办单位向公安机关申请并领取许可证 -/
def article8Rule (appliedToPolice permitReceived : Bool) : Bool :=
  appliedToPolice && permitReceived

theorem article8Criterion (applied : Bool) : article8Rule applied false = false := by cases applied <;> decide

example : article8Rule true true = true := by decide
example : article8Rule true false = false := by decide

/- 原文
第九条　烟花爆竹由市供销合作联社实行统一归口经营。烟花爆竹批发业务由市供销合作联社所属的日杂公司统一经营。
-/

/- 统一经营主体。归口经营由市供销合作联社承担，批发由其所属日杂公司承担 -/
def article9Rule (federationAdministers affiliatedCompanyWholesales : Bool) : Bool :=
  federationAdministers && affiliatedCompanyWholesales

theorem article9Criterion (administers : Bool) : article9Rule administers false = false := by cases administers <;> decide

example : article9Rule true true = true := by decide
example : article9Rule true false = false := by decide

/- 原文
第十条　从事烟花爆竹零售经营者的经营布点，由市安全生产监督管理部门会同市供销合作联社、市公安机关和市工商行政
管理部门按有关规定统一布设。
从事烟花爆竹零售的经营者，应当取得市安全生产监督管理部门核发的烟花爆竹经营许可证，并持烟花爆竹经营许可证到工商行政管理部门办理登记手续后，方可从事烟花爆竹经营活动。
-/

/- 零售许可与登记。零售经营以取得市安全生产监督管理部门核发的许可证并持证完成工商登记为前提 -/
def article10Rule (licensed registeredWithPermit : Bool) : Bool :=
  licensed && registeredWithPermit

theorem article10Criterion (licensed : Bool) : article10Rule licensed false = false := by cases licensed <;> decide

example : article10Rule true true = true := by decide
example : article10Rule true false = false := by decide

/- 原文
第十一条　本市允许销售、燃放烟花爆竹的品种，由市公安机关会同市供销合作联社按照国家有关规定确定。各种灵敏度高、危险性较大的品种禁止销售、燃放。
-/

/- 准许品种的确定程序。市公安机关会同市供销合作联社依国家有关规定确定准许品种 -/
def article11Rule (policeDetermination federationParticipation nationalRulesObserved : Bool) : Bool :=
  policeDetermination && federationParticipation && nationalRulesObserved

theorem article11Criterion (police rules : Bool) : article11Rule police false rules = false := by cases police <;> cases rules <;> decide

example : article11Rule true true true = true := by decide
example : article11Rule true false true = false := by decide

/- 原文
第十二条　生产、储存、采购、运输烟花爆竹应当遵守国务院《烟花爆竹安全管理条例》的规定。
-/

/- 转介适用范围。生产、储存、采购、运输四类活动适用国务院条例的规定 -/
def article12Rule (production storage procurement transport : Bool) : Bool :=
  production || storage || procurement || transport

theorem article12Criterion (production storage transport : Bool) : article12Rule production storage true transport = true := by cases production <;> cases storage <;> cases transport <;> decide

example : article12Rule false false true false = true := by decide
example : article12Rule false false false false = false := by decide

/- 原文
第十八条　安全生产监督、公安等有关行政管理部门受理举报后，有关工作人员未尽职责查处的，对直接负责的主管人员和其他直接责任人员给予行政处分。
-/

/- 受理举报后的行政处分。受理后未尽查处职责时，对直接负责主管人员和其他直接责任人员给予处分 -/
def article18Rule (complaintAccepted neglectedInvestigation directlyResponsible : Bool) : Bool :=
  complaintAccepted && neglectedInvestigation && directlyResponsible

theorem article18Criterion (accepted neglected : Bool) : article18Rule accepted neglected false = false := by cases accepted <;> cases neglected <;> decide

example : article18Rule true true true = true := by decide
example : article18Rule true true false = false := by decide

/- 原文
第十九条　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
-/

/- 行政处罚救济。对行政处罚决定不服，可依法申请复议或提起行政诉讼 -/
def article19Rule (contestsPenalty lawfulReview lawfulLitigation : Bool) : Bool :=
  contestsPenalty && (lawfulReview || lawfulLitigation)

theorem article19Criterion (review litigation : Bool) : article19Rule false review litigation = false := rfl

example : article19Rule true false true = true := by decide
example : article19Rule true false false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市销售燃放烟花爆竹安全管理条例»
