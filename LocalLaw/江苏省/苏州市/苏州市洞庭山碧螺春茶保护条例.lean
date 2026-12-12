import Std

/- 《苏州市洞庭山碧螺春茶保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2024-01-26，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市洞庭山碧螺春茶保护条例»

/- 原文
第十一条　洞庭山碧螺春茶实行地理标志证明商标、地理标志产品、农产品地理标志以及洞庭山碧螺春茶专用标识的品牌保护机制。地理标志证明商标、地理标志产品、农产品地理标志的使用和管理，依照法律、法规和有关规定执行。
洞庭山碧螺春茶专用标识实行统一标识、分类编码、数量管控，实现洞庭山碧螺春茶鲜叶来源地、茶树品种和鲜叶采摘、加工等过程可追溯管理。洞庭山碧螺春茶专用标识管理办法由市农业农村主管部门会同市市场监督管理部门另行制定。
洞庭山碧螺春茶包装销售的，应当在包装显著位置加贴由吴中区人民政府无偿提供的洞庭山碧螺春茶专用标识，禁止转让、赠与、借用洞庭山碧螺春茶专用标识。
禁止伪造、销售伪造的洞庭山碧螺春茶专用标识，或者为伪造洞庭山碧螺春茶专用标识提供帮助。
-/

/- 包装销售时加贴专用标识的要求。包装销售洞庭山碧螺春茶时，应在包装显著位置加贴由吴中区人民政府无偿提供的洞庭山碧螺春茶专用标识 -/
def packageLabelRequirementSatisfied
    (soldInPackaging labelProminentlyAffixed suppliedByDistrictGovernment suppliedFree : Bool) :
    Bool :=
  !soldInPackaging || (labelProminentlyAffixed && suppliedByDistrictGovernment && suppliedFree)

theorem visible_label_must_be_supplied_free_by_district :
    packageLabelRequirementSatisfied true true false true = false ∧
    packageLabelRequirementSatisfied true true true false = false :=
  ⟨rfl, rfl⟩

example : packageLabelRequirementSatisfied true true true true = true := rfl
example : packageLabelRequirementSatisfied true false true true = false := rfl

/- 原文
第十三条　茶叶集中交易市场内的经营者销售碧螺春茶的，应当在经营场所明显位置如实标明茶叶的产地、生产者等信息，不得伪造产地，假冒洞庭山碧螺春茶销售。
茶叶集中交易市场开办者应当查验经营者的进货凭证，督促经营者建立洞庭山碧螺春茶进货查验和销售记录制度，发现有假冒洞庭山碧螺春茶的，应当及时制止并立即报告所在地市场监督管理、农业农村部门。
-/

/- 茶叶集中交易市场开办者发现假冒后的处置。市场开办者发现假冒洞庭山碧螺春茶，应及时制止，并立即同时向所在地市场监督管理部门和农业农村部门报告 -/
def counterfeitResponseSatisfied
    (counterfeitFound stoppedTimely notifiedMarketImmediately notifiedAgricultureImmediately :
      Bool) : Bool :=
  !counterfeitFound ||
    (stoppedTimely && notifiedMarketImmediately && notifiedAgricultureImmediately)

theorem counterfeit_response_requires_agriculture_report :
    counterfeitResponseSatisfied true true true false = false := rfl

example : counterfeitResponseSatisfied true true true true = true := rfl
example : counterfeitResponseSatisfied true true false true = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市洞庭山碧螺春茶保护条例»
