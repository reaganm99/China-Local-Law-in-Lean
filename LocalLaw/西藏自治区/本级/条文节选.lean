import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《西藏自治区乡镇人民代表大会工作条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128599a9118fc
乡、民族乡、镇的人民代表大会每年至少举行一次会议

乡镇会议年度次数下限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128599a9118fc

def checkRule
    («年会议次数» : Nat) : Bool :=
  decide («年会议次数» ≥ 1)

theorem checks :
    checkRule 0 = false ∧
    checkRule 1 = true ∧
    checkRule 2 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128599a9118fc

/- 《西藏自治区人民代表大会关于设立“西藏百万农奴解放纪念日”的决定》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9ba3b3a7b
3月28日为西藏百万农奴解放纪念日。

节日或纪念日。核对节选中指定的日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f9ba3b3a7b

def checkRule
    («月份» : Nat)
    («日» : Nat) : Bool :=
  decide («月份» = 3 ∧ «日» = 28)

theorem checks :
    checkRule 3 28 = true ∧
    checkRule 3 27 = false ∧
    checkRule 2 28 = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f9ba3b3a7b

/- 《西藏自治区人民代表大会常务委员会关于严厉打击“赔命金”违法犯罪行为的决定》 · 原文第 22 行起
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f283a3706113e
坚决禁止、严厉打击“赔命金”违法犯罪行为

决定列明的两项要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8080816f21a161016f283a3706113e

def checkRule
    («禁止赔命金违法犯罪行为» : Bool)
    («打击赔命金违法犯罪行为» : Bool) : Bool :=
  «禁止赔命金违法犯罪行为» && «打击赔命金违法犯罪行为»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816f21a161016f283a3706113e

/- 《西藏自治区人民代表大会常务委员会关于加强和改进人民法院民事执行工作的决定》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803300a44d9
公安机关应当按照有关规定协助人民法院查控被执行人，并与建设、工商、银行等部门联合查找被执行人财产，加大对被执行人及财产强制执行力度，反制规避执行行为。

行为要求。主体为公安机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612803300a44d9

def checkRule
    («主体为公安机关» : Bool)
    («已确认适用» : Bool)
    («行为_按照有关规定协助人民法院查控被执行人，并与建设、工商、银行等部门联合查找被执行人财产，加大对被执行人及财产强制执行力度，反制规避执行行为» : Option Bool) : Option Bool :=
  if «主体为公安机关» && «已确认适用» then
    «行为_按照有关规定协助人民法院查控被执行人，并与建设、工商、银行等部门联合查找被执行人财产，加大对被执行人及财产强制执行力度，反制规避执行行为»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612803300a44d9

/- 《西藏自治区人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定》 · 原文第 32 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162d29852763940
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6200722a0162d29852763940

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V2c90e5bb6200722a0162d29852763940

/- 《西藏自治区人民代表大会常务委员会关于实行电话和互联网用户真实身份登记的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffda474118
电信运营企业应当对用户名称、住址、证件类型及号码等信息进行如实登记。

行为要求。主体为电信运营企业。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ffda474118

def checkRule
    («主体为电信运营企业» : Bool)
    («已确认适用» : Bool)
    («行为_对用户名称、住址、证件类型及号码等信息进行如实登记» : Option Bool) : Option Bool :=
  if «主体为电信运营企业» && «已确认适用» then
    «行为_对用户名称、住址、证件类型及号码等信息进行如实登记»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ffda474118

/- 《西藏自治区人民代表大会常务委员会关于开展第五个五年法制宣传教育的决议》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5c3613600
企业经营管理人员要着力增强诚信守法观念和社会责任意识，提高依法经营和依法管理能力。

工作要求。主体为企业经营管理人员。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f5c3613600

def checkRule
    («主体为企业经营管理人员» : Bool)
    («已确认适用» : Bool)
    («行为_着力增强诚信守法观念和社会责任意识，提高依法经营和依法管理能力» : Option Bool) : Option Bool :=
  if «主体为企业经营管理人员» && «已确认适用» then
    «行为_着力增强诚信守法观念和社会责任意识，提高依法经营和依法管理能力»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f5c3613600

/- 《西藏自治区人民代表大会常务委员会关于确定日喀则、昌都、林芝市人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7757137fa
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f7757137fa

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f7757137fa

/- 《西藏自治区人民代表大会常务委员会关于耕地占用税适用税额的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dbf1432bf331d
在拉萨市所辖县（区）占用耕地的，适用税额为每平方米二十五元；

拉萨所辖县区耕地占用税额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016dbf1432bf331d

def checkRule
    («每平方米税额分» : Nat) : Bool :=
  decide («每平方米税额分» = 2500)

theorem checks :
    checkRule 2499 = false ∧
    checkRule 2500 = true ∧
    checkRule 2501 = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016dbf1432bf331d

/- 《西藏自治区人民代表大会常务委员会关于贯彻《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》的实施意见》 · 原文第 65 行起
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a66e01820b09
自治区各级人民政府要积极主动支持、指导、帮助受影响的农户稳妥实现调整和转产，根据实际情况给予一定补偿。

工作要求。主体为自治区各级人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081713927d10171a66e01820b09

def checkRule
    («主体为自治区各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_积极主动支持、指导、帮助受影响的农户稳妥实现调整和转产，根据实际情况给予一定补偿» : Option Bool) : Option Bool :=
  if «主体为自治区各级人民政府» && «已确认适用» then
    «行为_积极主动支持、指导、帮助受影响的农户稳妥实现调整和转产，根据实际情况给予一定补偿»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081713927d10171a66e01820b09

/- 《西藏自治区第九届人民代表大会常务委员会关于强烈谴责达赖集团策划煽动极少数分裂主义分子打砸抢烧的罪恶行径，坚决维护祖国统一，反对分裂破坏活动，促进社会和谐稳定的决议》 · 原文第 39 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee0fdf2dd5
不断夺取建设小康西藏、平安西藏、和谐西藏的新胜利。

决议列举的发展目标。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ee0fdf2dd5

def checkRule
    («小康西藏» : Bool)
    («平安西藏» : Bool)
    («和谐西藏» : Bool) : Bool :=
  «小康西藏» && «平安西藏» && «和谐西藏»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ee0fdf2dd5

/- 《西藏自治区第六届人民代表大会第三次会议关于坚决反对达赖擅自宣布班禅转世灵童的不法行为的决议》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802011e438f
确保西藏的稳定和发展，促进西藏社会的全面进步。

决议所列目标。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612802011e438f

def checkRule
    («稳定» : Bool)
    («发展» : Bool)
    («社会全面进步» : Bool) : Bool :=
  «稳定» && «发展» && «社会全面进步»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612802011e438f

/- 《西藏自治区第四届人民代表大会常务委员关于在全区暂不实行差额选举实行等额选举的决定》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad0093baa
暂不实行差额选举，一律实行等额选举。

过渡期间选举要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fad0093baa

def checkRule
    («未实行差额选举» : Bool)
    («实行等额选举» : Bool) : Bool :=
  «未实行差额选举» && «实行等额选举»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fad0093baa

/- 《西藏自治区第四届人民代表大会第六次会议关于维护祖国统一、加强民族团结、反对分裂活动的决议》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feeb674022
以经济建设为中心，坚持四项基本原则，坚持改革开放

决议列明的三项要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127feeb674022

def checkRule
    («以经济建设为中心» : Bool)
    («坚持四项基本原则» : Bool)
    («坚持改革开放» : Bool) : Bool :=
  «以经济建设为中心» && «坚持四项基本原则» && «坚持改革开放»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127feeb674022

/- 《西藏自治区边境管理条例》 · 原文第 40 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800670441b9
第二条在自治区边境地区居住、通行、生产或者从事本条例规定的其他活动的组织和个人，应当遵守本条例。

适用范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612800670441b9

def checkRule
    («在自治区边境地区» : Bool)
    («从事所列活动的组织或个人» : Bool) : Bool :=
  «在自治区边境地区» && «从事所列活动的组织或个人»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612800670441b9
