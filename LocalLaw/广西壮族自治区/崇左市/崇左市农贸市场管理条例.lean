import Std

/- 《崇左市农贸市场管理条例》
崇左市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市农贸市场管理条例»

/- 原文
第四条　市、县级人民政府市场监督管理部门牵头负责农贸市场监督管理工作，具体负责农贸市场内的食品安全、经营秩序等监督管理工作。
市、县级人民政府商务主管部门负责编制农贸市场专项规划，监督指导农贸市场建设和升级改造工作。
市、县级人民政府农业农村主管部门负责农贸市场动物防疫条件、动物疫病防控的监督管理工作。
市、县级人民政府卫生健康主管部门负责农贸市场病媒生物预防控制、传染病疫情应对等监督指导工作。
市、县级人民政府城市管理部门负责农贸市场及其周边环境卫生的日常监督管理和市容环境整治工作。
市、县级人民政府公安、自然资源、生态环境、住房城乡建设、应急管理、林业等部门和消防救援机构在各自职责范围内负责农贸市场监督管理相关工作。
-/

/- 市场监管、商务和城管职责。市场监管牵头并主管经营秩序，商务主管专项规划，城管主管环境卫生。 -/
def departmentRemit (market commerce urban lead order planning sanitation : Bool) : Bool := (market && (lead || order)) || (commerce && planning) || (urban && sanitation)
theorem departmentRemitRule (l o p s : Bool) : departmentRemit false false false l o p s = false := by simp [departmentRemit]
example : departmentRemit false true false false false true false = true := by decide
example : departmentRemit false true false false true false true = false := by decide

/- 原文
第十条　农贸市场开办者应当履行下列食品安全管理责任：
（一）建立场内经营者档案，如实记录场内经营者名称或者姓名、住所、统一社会信用代码或者身份证号码、联系方式、食用农产品主要品种、进货渠道、产地等信息，档案信息保存期限不少于场内经营者停止经营后六个月；
（二）配备食品安全员等食品安全管理人员，开展日常检查工作，并定期组织食品安全知识培训；
（三）依法配备检验设备和检验人员，或者委托具有资质的食品检验机构，进行食用农产品抽样检验或者快速检测；
（四）查验并留存入场销售食用农产品的产地证明、购货凭证或者合格证明文件，对无法提供相关凭证的食用农产品进行抽样检验或者快速检测合格后方可入场销售，但是自产食用农产品销售者销售其自产的少量食用农产品除外；
（五）发现食品安全违法行为或者存在食品安全事故潜在风险的，及时制止销售者销售，并向所在地县级人民政府食品安全监督管理部门报告；
（六）法律、法规规定的其他食品安全管理责任。
-/

/- 档案保存与无凭证销售。停业后档案应至少保存六个月，无凭证时须检测合格或属于自产少量例外。 -/
def recordAndAdmission (months : Nat) (proof tested ownProduce smallQuantity : Bool) : Bool := decide (6 ≤ months) && (proof || tested || (ownProduce && smallQuantity))
theorem recordAndAdmissionRule (p t o s : Bool) : recordAndAdmission 5 p t o s = false := by simp [recordAndAdmission]
example : recordAndAdmission 6 false false true true = true := by decide
example : recordAndAdmission 6 false false true false = false := by decide

/- 原文
第十三条　农贸市场开办者应当履行下列安全生产管理责任：
（一）按照有关规定在农贸市场出入口以及经营区域安装公共安全视频设施并确保其正常运行，视频监控数据至少保存三十日；
（二）落实消防安全责任制，按照标准配置消防设施、器材，设置消防安全标志，并定期组织检验、维修，制定消防安全预案，组织防火检查和消防演练等消防安全管理工作；
（三）定期对建（构）筑物、设施设备等进行生产安全事故隐患排查，及时采取措施消除安全事故隐患；
（四）法律、法规规定的其他安全生产管理责任。
-/

/- 事故隐患排查。市场开办者应定期排查并及时消除事故隐患。 -/
def hazardManagement (inspection found removed : Bool) : Bool := inspection && (!found || removed)
theorem hazardManagementRule (i : Bool) : hazardManagement i true false = false := by simp [hazardManagement]
example : hazardManagement true false false = true := by decide
example : hazardManagement true true false = false := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市农贸市场管理条例»


/- 《崇左市农贸市场管理条例》
崇左市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市农贸市场管理条例».Extra12

/- 原文
第十二条　农贸市场开办者应当履行下列疫病防控责任：
（一）活禽经营区域应当按照动物防疫条件的相关要求相对独立设置，活禽宰杀间相对封闭，活禽存放、宰杀、销售区域实施物理隔离，实行休市消毒或者市场区域轮休消毒制度，配备通风、无害化处理等设施设备；
（二）指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
（三）发生重大新发突发传染病、动植物疫情时，依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
（四）法律、法规规定的其他疫病预防控制责任。
-/

/- 第二项中指定负责人和完善、落实制度措施的责任。农贸市场开办者应指定人员负责病媒生物预防控制工作，并完善和落实相关制度与措施。 -/
def article12Complies (marketOperator designatedPerson measuresImproved measuresImplemented : Bool) : Bool :=
  !marketOperator || (designatedPerson && measuresImproved && measuresImplemented)

theorem article12RequiresImplementation (designatedPerson measuresImproved : Bool) :
    article12Complies true designatedPerson measuresImproved false = false := by
  cases designatedPerson <;> cases measuresImproved <;> rfl

example : article12Complies true true true true = true := rfl
example : article12Complies true false true true = false := rfl
example : article12Complies true true false true = false := rfl
example : article12Complies true true true false = false := rfl
example : article12Complies false false false false = true := rfl

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市农贸市场管理条例».Extra12
