import Std

/- 《岳阳市机动车停车条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2021-10-11，施行日 2021-10-11
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市机动车停车条例»

/- 原文
第十三条　市、县（市、区）自然资源和规划主管部门应当征求城市管理、公安机关交通管理等主管部门以及社会各界意见，综合考虑城市功能布局、土地开发建设强度、道路疏通能力等因素，科学合理确定建筑物停车设施配建标准，报同级人民政府批准后实施。
建筑物停车设施配建标准应当向社会公布，并根据城市交通发展和城市停车需求变化建立相应调整机制。
-/

/- 停车设施配建标准实施。标准的形成须征求有关部门和社会各界意见，综合考虑法定因素，实施须经同级人民政府批准。 -/
def mayImplementStandard
    (departmentsConsulted publicConsulted factorsConsidered approved : Bool) : Bool :=
  departmentsConsulted && publicConsulted && factorsConsidered && approved

theorem standard_requires_approval (d p f : Bool) :
    mayImplementStandard d p f false = false := by
  cases d <;> cases p <;> cases f <;> rfl

example : mayImplementStandard true true true true = true := by decide
example : mayImplementStandard true false true true = false := by decide

/- 原文
第十九条　待建工地、空闲厂区、桥下空间、边角空地等闲置场所，可以用于设置临时公共停车场，临时公共停车场的设置由城市管理主管部门会同自然资源和规划、公安机关交通管理等相关主管部门审定。
-/

/- 闲置场所设置临时公共停车场。以闲置场所设置临时公共停车场须经城市管理主管部门会同相关主管部门审定。 -/
def maySetUpTemporaryPublicLot (idle jointlyApproved : Bool) : Bool :=
  idle && jointlyApproved

theorem temporary_lot_requires_joint_review :
    maySetUpTemporaryPublicLot true false = false := by decide

example : maySetUpTemporaryPublicLot true true = true := by decide
example : maySetUpTemporaryPublicLot false true = false := by decide

/- 原文
第二十条　本条例实施前已建成的住宅小区配建的停车设施不能满足业主停车需求的，在不影响通行、消防和安全且符合国家相关法律、法规强制性规定的前提下，依照《中华人民共和国民法典》相关规定经业主同意，可以利用业主共有场地设置临时停车设施。
-/

/- 已建成住宅小区的临时停车设施。施行前已建成的小区停车供给不足时，可在交通、消防、安全、国家强制性规定及业主同意等条件具备的情况下利用业主共有场地。 -/
def mayUseSharedSite
    (builtBeforeEffect insufficient shared clearPassage fireUnaffected safe nationalRules consent : Bool) : Bool :=
  builtBeforeEffect && insufficient && shared && clearPassage && fireUnaffected &&
    safe && nationalRules && consent

theorem shared_site_requires_owner_consent :
    mayUseSharedSite true true true true true true true false = false := by decide

example : mayUseSharedSite true true true true true true true true = true := by decide
example : mayUseSharedSite false true true true true true true true = false := by decide

end LocalLaw.«湖南省».«岳阳市».«岳阳市机动车停车条例»
