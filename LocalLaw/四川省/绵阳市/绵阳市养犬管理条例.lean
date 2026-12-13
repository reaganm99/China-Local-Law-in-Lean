import Std

/- 《绵阳市养犬管理条例》
绵阳市人民代表大会常务委员会 · 索引公布日 2022-06-15，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
-/

namespace LocalLaw.«四川省».«绵阳市».«绵阳市养犬管理条例»

/- 原文
第三条　本市养犬管理遵循政府监管、养犬人自律、基层组织参与、公众监督相结合的原则。
-/

/- 管理原则。政府监管、养犬人自律、基层参与和公众监督相结合 -/
def dogGovernancePrinciples (government owner grassroots publicOversight : Bool) : Bool :=
  government && owner && grassroots && publicOversight

theorem publicOversightRequired (a b c : Bool) :
    dogGovernancePrinciples a b c false = false := by
  cases a <;> cases b <;> cases c <;> decide

example : dogGovernancePrinciples true true true true = true := by decide
example : dogGovernancePrinciples true false true true = false := by decide

/- 原文
第七条　市人民政府设立统一的养犬管理服务综合信息平台，具体工作由市人民政府公安机关负责。
公安、城市管理、农业农村等主管部门应当将犬只管理信息及时录入养犬管理服务综合信息平台，实现信息共享。
-/

/- 综合信息平台。市政府设立统一平台，市公安机关负责具体工作，主管部门及时录入信息 -/
def dogPlatformArrangement (unifiedCityPlatform cityPoliceResponsible timelyRecords : Bool) : Bool :=
  unifiedCityPlatform && cityPoliceResponsible && timelyRecords

theorem unifiedPlatformRequired (a b : Bool) :
    dogPlatformArrangement false a b = false := by
  cases a <;> cases b <;> decide

example : dogPlatformArrangement true true true = true := by decide
example : dogPlatformArrangement true true false = false := by decide

/- 原文
第八条　公安机关是养犬管理工作的主管部门，负责组织对重点管理区内犬只进行登记，捕捉无主犬、遗弃犬、遗失犬、狂犬、疑似狂犬、伤人犬，管理犬只收容留检场所，查处违反本条例规定的相关违法行为。
城市管理主管部门负责查处在重点管理区携带犬只出户未为犬只佩戴犬牌、不束犬绳、犬绳超过规定长度，不即时清理犬只粪便、违规携带犬只进入禁入区域、随意丢弃犬只尸体等影响城市市容环境卫生的相关违法行为。
农业农村主管部门负责狂犬病免疫疫苗组织，指导做好狂犬病疫苗接种工作，负责检疫、疫情监测，对一般管理区内的犬只进行免疫登记，对犬只诊疗、死亡犬只无害化处理等情况实施监督管理。
市场监督管理主管部门负责对犬只经营和诊疗的市场主体进行登记和实施监督管理。
卫生健康主管部门负责对人患狂犬病疫情进行监测和应急防控，对狂犬病病毒暴露者进行检测、预防接种和诊疗，对人用狂犬病疫苗的储存和使用进行管理。
住房和城乡建设、发展和改革、财政、自然资源、民政等部门应当按照各自职责，依法做好养犬管理相关工作。
-/

/- 市场主体登记和监管。市场监督管理主管部门负责犬只经营和诊疗市场主体的登记与监管 -/
def dogMarketAuthorityCoverage (subjectRegistered subjectSupervised : Bool) : Bool :=
  subjectRegistered && subjectSupervised

theorem marketOversightNeedsBothDuties (a b : Bool) :
    dogMarketAuthorityCoverage a b = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

example : dogMarketAuthorityCoverage true true = true := by decide
example : dogMarketAuthorityCoverage true false = false := by decide

/- 原文
第十七条　各县（市、区）人民政府公安机关应当会同农业农村主管部门按照就近、便民、快捷的原则设立服务点，方便养犬人为犬只免疫接种狂犬病疫苗和申请办理养犬登记。
-/

/- 便民登记服务点。县级公安机关会同农业农村主管部门设点，便于就近快捷申请登记 -/
def dogRegistrationPoint (countyPolice agricultureAuthority nearby convenient fast : Bool) :
    Bool :=
  countyPolice && agricultureAuthority && nearby && convenient && fast

theorem registrationPointNeedsJointSetup :
    dogRegistrationPoint true false true true true = false := by decide

example : dogRegistrationPoint true true true true true = true := by decide
example : dogRegistrationPoint true true false true true = false := by decide

end LocalLaw.«四川省».«绵阳市».«绵阳市养犬管理条例»


/- 《绵阳市养犬管理条例》
绵阳市人民代表大会常务委员会 · 索引公布日 2022-06-15，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
-/

namespace LocalLaw.«四川省».«绵阳市».«绵阳市养犬管理条例».Extra43

/- 原文
第四十三条　违反本条例第十三条和第三十条规定，未定期为犬只进行狂犬病免疫接种和未依法对死亡犬只进行无害化处理的，由农业农村主管部门依照《中华人民共和国动物防疫法》进行处理。
-/

/- 违反规定时的主管部门和处理依据。农业农村主管部门依动物防疫法处理条列免疫接种义务及死亡犬只无害化处理义务的违反行为 -/
def dogPreventionEnforcementAgency (agriculturalRuralAuthority appliesAnimalEpidemicPreventionLaw missedRequiredPeriodicImmunization unlawfulDeadDogDisposal : Bool) : Bool :=
  agriculturalRuralAuthority && appliesAnimalEpidemicPreventionLaw && (missedRequiredPeriodicImmunization || unlawfulDeadDogDisposal)

theorem dogPreventionEnforcementAgencyBoundary :
    dogPreventionEnforcementAgency true true true true = true ∧ dogPreventionEnforcementAgency true false true true = false := by decide

example : dogPreventionEnforcementAgency true true true true = true := by decide
example : dogPreventionEnforcementAgency true false true true = false := by decide

end LocalLaw.«四川省».«绵阳市».«绵阳市养犬管理条例».Extra43
