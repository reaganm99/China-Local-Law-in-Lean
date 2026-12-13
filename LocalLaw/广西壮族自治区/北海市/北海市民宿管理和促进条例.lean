import Std

/- 《北海市民宿管理和促进条例》
北海市人民代表大会常务委员会 · 索引公布日 2023-06-15，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市民宿管理和促进条例»

/- 原文
第六条　文化和旅游部门负责民宿的发展协调工作，宣传贯彻等级民宿标准，统筹开展等级民宿评定和产品推介活动，支持、引导民宿创建品牌，指导开展民宿经营管理业务培训。
公安机关负责民宿治安管理工作，指导和监督民宿经营者安装、维护治安管理信息系统，配置必要的安全防范设施。
市场监督管理部门负责民宿经营主体的商事登记，依法查处无照经营行为，负责食品安全监督管理，指导和监管民宿价格和收费，定期向相关部门推送民宿登记信息。
自然资源部门会同农业农村部门监督管理民宿农村集体建设用地使用权的流转，负责民宿建设用地地质灾害预防和治理工作。
消防部门依法对民宿经营者履行法定消防安全职责情况实施监督抽查，建立日常监管机制，指导开展民宿消防安全隐患整治和民宿消防安全培训工作。
卫生健康部门负责民宿卫生监督管理，加强防疫管理，做好民宿经营场所卫生许可和从业人员健康审查。
发展和改革、住房和城乡建设、生态环境、农业农村、商务、应急管理、综合行政执法、行政审批等部门在各自职责范围内做好民宿经营的监督管理工作。
-/

/- 市场监管部门商事登记及登记信息推送职责。检查民宿经营主体商事登记和定期向相关部门推送登记信息。 -/
def registrationDutiesMet (registersOperators sharesRegularlyWithRelevantDepartments : Bool) : Bool :=
  registersOperators && sharesRegularlyWithRelevantDepartments

theorem registrationDoesNotReplaceRegularSharing :
    registrationDutiesMet true false = false := by decide

example : registrationDutiesMet true true = true := by decide
example : registrationDutiesMet false true = false := by decide

/- 原文
第十八条　民宿经营者应当保持环境卫生整洁，加强卫生管理，公共用品用具应当一客一换一消毒，禁止重复使用一次性用品用具，直接为消费者服务的人员应当持有健康证明。
民宿经营者应当按照公共场所卫生管理有关规定，做好经营场所和相关设施的消毒，按照有关规定设置防鼠、防蚊、防蝇、防蟑螂等设施。
发生突发公共卫生事件时，民宿经营者应当按照有关规定，配合有关部门实施预防、控制措施，落实相应传染病疫情控制处置措施，必要时，按照规定采取停止营业、封闭有关区域、封存相关物品等有效应对措施。
-/

/- 民宿一次性用品用具重复使用禁令。一次性用品用具且发生重复使用时，构成该项禁令所禁止的行为。 -/
def prohibitedDisposableReuse (disposable reused : Bool) : Bool :=
  disposable && reused

theorem reusingDisposableGuestSuppliesIsProhibited :
    prohibitedDisposableReuse true true = true := by decide

example : prohibitedDisposableReuse true false = false := by decide
example : prohibitedDisposableReuse false true = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市民宿管理和促进条例»
