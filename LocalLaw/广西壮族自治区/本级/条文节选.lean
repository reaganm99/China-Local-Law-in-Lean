import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《广西壮族自治区促进科技成果转化条例》 · 原文第 50 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165698f05780714
本条例适用于本自治区行政区域内的科技成果转化活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5bb64fa83130165698f05780714

def checkRule
    («属于本自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_科技成果转化活动» : Bool) : Bool :=
  «属于本自治区行政区域内所指地域» && «属于所列对象或事项_科技成果转化活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb64fa83130165698f05780714

/- 《广西壮族自治区南宁青秀山保护条例》 · 原文第 86 行起
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14748b06084
青秀山保护管理机构应当建立森林防火和生态环境监测点，对火险火情、生态环境质量、生态安全进行动态监测。

行为要求。主体为青秀山保护管理机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816ea719d7016eb14748b06084

def checkRule
    («主体为青秀山保护管理机构» : Bool)
    («已确认适用» : Bool)
    («行为_建立森林防火和生态环境监测点，对火险火情、生态环境质量、生态安全进行动态监测» : Option Bool) : Option Bool :=
  if «主体为青秀山保护管理机构» && «已确认适用» then
    «行为_建立森林防火和生态环境监测点，对火险火情、生态环境质量、生态安全进行动态监测»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816ea719d7016eb14748b06084

/- 《广西壮族自治区大气污染防治条例》 · 原文第 176 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c131aeb02d51
任何单位和个人不得擅自拆除、闲置或者更改油气回收装置。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba65c68cf70167c131aeb02d51

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_擅自拆除、闲置或者更改油气回收装置» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_擅自拆除、闲置或者更改油气回收装置».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba65c68cf70167c131aeb02d51

/- 《广西壮族自治区少数民族语言文字工作条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e93030390818
本自治区行政区域内各少数民族语言文字的学习使用、研究保护及其管理活动适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6200715a0164e93030390818

def checkRule
    («属于本自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_各少数民族语言文字的学习使用、研究保护及其管理活动» : Bool) : Bool :=
  «属于本自治区行政区域内所指地域» && «属于所列对象或事项_各少数民族语言文字的学习使用、研究保护及其管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6200715a0164e93030390818

/- 《广西壮族自治区民族教育促进条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167b16c0c3924f3
本自治区行政区域内对少数民族聚居地区的各民族公民和非少数民族聚居地区的少数民族公民实施以学校教育为主的各级各类教育，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5ba65c68cf70167b16c0c3924f3

def checkRule
    («属于本自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_对少数民族聚居地区的各民族公民和非少数民族聚居地区的少数民族公民实施以学校教育为主的各级各类教育» : Bool) : Bool :=
  «属于本自治区行政区域内所指地域» && «属于所列对象或事项_对少数民族聚居地区的各民族公民和非少数民族聚居地区的少数民族公民实施以学校教育为主的各级各类教育»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba65c68cf70167b16c0c3924f3

/- 《广西壮族自治区测绘管理条例》 · 原文第 207 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ccbd283a74598
任何单位和个人不得擅自复制、转让或者转借涉密测绘成果。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016ccbd283a74598

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_擅自复制、转让或者转借涉密测绘成果» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_擅自复制、转让或者转借涉密测绘成果».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016ccbd283a74598

/- 《广西壮族自治区统计监督检查条例补充规定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845878f04c8
并可以处一千元以上三万元以下罚款。

可处罚款的幅度。选择罚款时，仅检查金额区间。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612845878f04c8

def checkRule
    («罚款元» : Nat) : Bool :=
  decide (1000 ≤ «罚款元» ∧ «罚款元» ≤ 30000)

theorem checks :
    checkRule 999 = false ∧
    checkRule 1000 = true ∧
    checkRule 30000 = true ∧
    checkRule 30001 = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612845878f04c8

/- 《广西壮族自治区见义勇为人员奖励和保护条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fc268191f92
本自治区行政区域内见义勇为人员的奖励和保护，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd401754fc268191f92

def checkRule
    («属于本自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_见义勇为人员的奖励和保护» : Bool) : Bool :=
  «属于本自治区行政区域内所指地域» && «属于所列对象或事项_见义勇为人员的奖励和保护»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd401754fc268191f92
