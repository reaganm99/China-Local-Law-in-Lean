import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《广东省中新广州知识城条例》 · 原文第 55 行起
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee17af7cd5275
广州市人民政府应当加强对知识城建设发展工作的组织领导，统筹推进知识城的建设发展。

行为要求。主体为广州市人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817e9b1ec8017ee17af7cd5275

def checkRule
    («主体为广州市人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_加强对知识城建设发展工作的组织领导，统筹推进知识城的建设发展» : Option Bool) : Option Bool :=
  if «主体为广州市人民政府» && «已确认适用» then
    «行为_加强对知识城建设发展工作的组织领导，统筹推进知识城的建设发展»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817e9b1ec8017ee17af7cd5275

/- 《广东省乡村振兴促进条例》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=ff80818181668bed01817097ca8c45a4
本条例适用于本省行政区域内乡村产业发展、乡村人居环境提升、乡村治理、城乡融合发展以及帮扶保障等乡村振兴促进活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818181668bed01817097ca8c45a4

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_乡村产业发展、乡村人居环境提升、乡村治理、城乡融合发展以及帮扶保障等乡村振兴促进活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_乡村产业发展、乡村人居环境提升、乡村治理、城乡融合发展以及帮扶保障等乡村振兴促进活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818181668bed01817097ca8c45a4

/- 《广东省人力资源市场条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd1085951f23
本条例适用于在本省行政区域内通过人力资源市场求职、招聘和开展人力资源服务。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817db1b755017dbd1085951f23

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_通过人力资源市场求职、招聘和开展人力资源服务» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_通过人力资源市场求职、招聘和开展人力资源服务»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817db1b755017dbd1085951f23

/- 《广东省人民代表大会常务委员会关于促进和保障佛山市顺德区综合改革试验工作的决定》 · 原文第 34 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb96582b3b
顺德区应当以综合改革试验工作为契机，进一步改革创新,为全省深化县镇体制改革、推进科学发展、建设服务型政府探索经验和提供示范。

综合改革试验的要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127eb96582b3b

def checkRule
    («探索经验» : Bool)
    («提供示范» : Bool) : Bool :=
  «探索经验» && «提供示范»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127eb96582b3b

/- 《广东省人民代表大会常务委员会关于全面清理地方性法规和进一步完善地方性法规案审议程序的决定》 · 原文第 48 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e674aa2598
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e674aa2598

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e674aa2598

/- 《广东省人民代表大会常务委员会关于制止餐饮浪费的决定》 · 原文第 97 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660922a9476ab
学校应当加强食堂的管理和考核，优选供餐经营者，建立健全引进和退出机制。

行为要求。主体为学校。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d43017660922a9476ab

def checkRule
    («主体为学校» : Bool)
    («已确认适用» : Bool)
    («行为_加强食堂的管理和考核，优选供餐经营者，建立健全引进和退出机制» : Option Bool) : Option Bool :=
  if «主体为学校» && «已确认适用» then
    «行为_加强食堂的管理和考核，优选供餐经营者，建立健全引进和退出机制»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081752b7d43017660922a9476ab

/- 《广东省人民代表大会常务委员会关于加强人民检察院对诉讼活动的法律监督工作的决定》 · 原文第 166 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3bd4f12ec
行政执法机关应当与公安机关、人民检察院建立沟通联系、信息共享、案件移送等工作机制,促进行政执法与刑事司法的有效衔接。

行为要求。主体为行政执法机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d3bd4f12ec

def checkRule
    («主体为行政执法机关» : Bool)
    («已确认适用» : Bool)
    («行为_与公安机关、人民检察院建立沟通联系、信息共享、案件移送等工作机制,促进行政执法与刑事司法的有效衔接» : Option Bool) : Option Bool :=
  if «主体为行政执法机关» && «已确认适用» then
    «行为_与公安机关、人民检察院建立沟通联系、信息共享、案件移送等工作机制,促进行政执法与刑事司法的有效衔接»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d3bd4f12ec

/- 《广东省人民代表大会常务委员会关于在中国（广东）自由贸易试验区和复制推广“证照分离”改革试点具体做法的区域调整实施本省有关地方性法规规定的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016187f198d9011d
一、在中国（广东）自由贸易试验区和复制推广"证照分离"改革试点具体做法的区域内，凡法律、行政法规调整实施有关内容的，省人民代表大会常务委员会制定的有关地方性法规规定作相应调整实施。

相应调整实施的条件。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5bb617a3f0f016187f198d9011d

def checkRule
    («位于自贸试验区或所述复制推广区域» : Bool)
    («法律或行政法规已调整实施有关内容» : Bool) : Bool :=
  «位于自贸试验区或所述复制推广区域» && «法律或行政法规已调整实施有关内容»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb617a3f0f016187f198d9011d

/- 《广东省人民代表大会常务委员会关于在各地级以上市调整实施《广东省道路运输条例》有关规定的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310816f5740e8
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6200722a016310816f5740e8

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V2c90e5bb6200722a016310816f5740e8

/- 《广东省人民代表大会常务委员会关于在广州市、深圳市调整实施本省有关地方性法规规定的决定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa0a96d8d
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282aa0a96d8d

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282aa0a96d8d

/- 《广东省人民代表大会常务委员会关于对法规案中个别重要条款单独表决的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4ac6413b4
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d4ac6413b4

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d4ac6413b4

/- 《广东省人民代表大会常务委员会关于居民生活垃圾集中处理设施选址工作的决定》 · 原文第 76 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f05fff3020
接到举报的部门应当依法及时核查处理。

行为要求。主体为接到举报的部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f05fff3020

def checkRule
    («主体为接到举报的部门» : Bool)
    («已确认适用» : Bool)
    («行为_依法及时核查处理» : Option Bool) : Option Bool :=
  if «主体为接到举报的部门» && «已确认适用» then
    «行为_依法及时核查处理»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f05fff3020

/- 《广东省人民代表大会常务委员会关于广东省大气污染物和水污染物环境保护税适用税额的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ce44e700a
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282ce44e700a

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282ce44e700a

/- 《广东省人民代表大会常务委员会关于广东省耕地占用税适用税额的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c759fbcc93d2f
本决定自2019年9月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016c759fbcc93d2f

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20190901)

theorem checks :
    checkRule 20190831 = false ∧
    checkRule 20190901 = true ∧
    checkRule 20190902 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016c759fbcc93d2f

/- 《广东省人民代表大会常务委员会关于广东省资源税具体适用税率等事项的决定》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409f3a535513d
本决定自2020年9月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.Vff808081736bb19d017409f3a535513d

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20200901)

theorem checks :
    checkRule 20200831 = false ∧
    checkRule 20200901 = true ∧
    checkRule 20200902 = true := by decide

end LocalLaw.Excerpts.Vff808081736bb19d017409f3a535513d

/- 《广东省人民代表大会常务委员会关于省人民政府机构改革涉及省的地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016883e5e6e81aa7
一、现行省的地方性法规规定的行政机关职责和工作，《广东省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关省的地方性法规规定尚未修改或者废止之前，调整适用有关省的地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5bb681ce128016883e5e6e81aa7

def checkRule
    («属于方案调整的职责» : Bool)
    («相关法规尚未修改» : Bool)
    («职责尚未调整到位» : Bool) : Bool :=
  «属于方案调整的职责» && «相关法规尚未修改» && «职责尚未调整到位»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb681ce128016883e5e6e81aa7

/- 《广东省人民代表大会常务委员会关于确定佛山、韶关、梅州、惠州、东莞、中山、江门、湛江、潮州市人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f48620e3
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e1f48620e3

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e1f48620e3

/- 《广东省人民代表大会常务委员会关于确定汕尾、云浮市人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3fc123404
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f3fc123404

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f3fc123404

/- 《广东省人民代表大会常务委员会关于确定河源、阳江、茂名、肇庆、清远、揭阳市人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d186921124
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d186921124

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d186921124

/- 《广东省人民代表大会常务委员会关于落实电信用户真实身份信息登记制度的决定》 · 原文第 78 行起
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd2893df5396
电信业务经营者应当自觉接受监督检查。

行为要求。主体为电信业务经营者。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817d9e2664017dbd2893df5396

def checkRule
    («主体为电信业务经营者» : Bool)
    («已确认适用» : Bool)
    («行为_自觉接受监督检查» : Option Bool) : Option Bool :=
  if «主体为电信业务经营者» && «已确认适用» then
    «行为_自觉接受监督检查»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817d9e2664017dbd2893df5396

/- 《广东省优化营商环境条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=ff80818181668bed018170a06df1482d
本条例适用于本省行政区域内优化营商环境相关工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818181668bed018170a06df1482d

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_优化营商环境相关工作» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_优化营商环境相关工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818181668bed018170a06df1482d

/- 《广东省农村集体经济审计条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756429363d3315
本条例适用于本省行政区域内农村集体经济的审计监督。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d4301756429363d3315

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_农村集体经济的审计监督» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_农村集体经济的审计监督»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081752b7d4301756429363d3315

/- 《广东省反销赃条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563daacdd2d91
本条例适用于本省行政区域内预防和惩治废旧金属收购、报废机动车回收和拆解、机动车维修、金银珠宝饰品回收和加工等行业（以下简称收购、维修、加工行业）的经营中涉及的销赃活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd4017563daacdd2d91

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_预防和惩治废旧金属收购、报废机动车回收和拆解、机动车维修、金银珠宝饰品回收和加工等行业（以下简称收购、维修、加工行业）的经营中涉及的销赃活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_预防和惩治废旧金属收购、报废机动车回收和拆解、机动车维修、金银珠宝饰品回收和加工等行业（以下简称收购、维修、加工行业）的经营中涉及的销赃活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd4017563daacdd2d91

/- 《广东省城镇房地产转让条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017660af46066c45
本条例适用于本省行政区域内城镇房地产的转让。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd4017660af46066c45

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_城镇房地产的转让» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_城镇房地产的转让»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd4017660af46066c45

/- 《广东省外商投资权益保护条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee177f9b25241
本条例适用于外国投资者、外商投资企业在本省行政区域内的投资、收益和其他合法权益保护。

适用范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081817e9b1ec8017ee177f9b25241

def checkRule
    («外国投资者或外商投资企业» : Bool)
    («本省行政区域内» : Bool)
    («投资收益或其他合法权益保护» : Bool) : Bool :=
  «外国投资者或外商投资企业» && «本省行政区域内» && «投资收益或其他合法权益保护»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e9b1ec8017ee177f9b25241

/- 《广东省实施《中华人民共和国农业技术推广法》办法》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b3668323d9
第二条县级以上人民政府农业农村、林业、水利等部门（以下统称农业技术推广部门），按照各自的职责，负责本行政区域内农业技术推广工作。

农业技术推广部门的职责范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8080816eb1afb8016ec4b3668323d9

def checkRule
    («属本部门职责» : Bool)
    («在本行政区域内» : Bool)
    («属农业技术推广工作» : Bool) : Bool :=
  «属本部门职责» && «在本行政区域内» && «属农业技术推广工作»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.Vff8080816eb1afb8016ec4b3668323d9

/- 《广东省家政服务条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ccbb35321cf
本条例适用于本省行政区域内开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818774f54101878ccbb35321cf

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_开展家政服务活动，以及促进家政服务业发展和规范家政服务活动的相关工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818774f54101878ccbb35321cf

/- 《广东省平安建设条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd0c23bb5e2a
本条例适用于本省行政区域内平安建设及其监督管理活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817d99878a017dbd0c23bb5e2a

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_平安建设及其监督管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_平安建设及其监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817d99878a017dbd0c23bb5e2a

/- 《广东省建设工程监理条例》 · 原文第 39 行起
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70076250f12
本省行政区域内的建设工程监理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817ca258e9017ca70076250f12

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_建设工程监理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_建设工程监理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817ca258e9017ca70076250f12

/- 《广东省技术秘密保护条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563f22a342e3c
本省行政区域内单位和个人拥有的技术秘密的保护，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd4017563f22a342e3c

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_单位和个人拥有的技术秘密的保护» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_单位和个人拥有的技术秘密的保护»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd4017563f22a342e3c

/- 《广东省森林公园管理条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642f960c2fe0
本条例适用于本省行政区域内森林公园的规划、建设、利用、管理和资源保护，以及在森林公园游览、休闲、科学考察和进行文化教育等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd40175642f960c2fe0

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_森林公园的规划、建设、利用、管理和资源保护，以及在森林公园游览、休闲、科学考察和进行文化教育等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_森林公园的规划、建设、利用、管理和资源保护，以及在森林公园游览、休闲、科学考察和进行文化教育等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd40175642f960c2fe0

/- 《广东省气象灾害防御条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175642e234d333a
本条例适用于本省行政区域和管辖海域内的气象灾害防御活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d430175642e234d333a

def checkRule
    («属于本省行政区域和管辖海域内所指地域» : Bool)
    («属于所列对象或事项_气象灾害防御活动» : Bool) : Bool :=
  «属于本省行政区域和管辖海域内所指地域» && «属于所列对象或事项_气象灾害防御活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081752b7d430175642e234d333a

/- 《广东省版权条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c660e16c1532
本条例适用于本省行政区域内版权创造、运用、保护、管理和服务以及相关活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818364da140183c660e16c1532

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_版权创造、运用、保护、管理和服务以及相关活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_版权创造、运用、保护、管理和服务以及相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818364da140183c660e16c1532

/- 《广东省禁毒条例》 · 原文第 116 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017564066b9a2ec1
学校应当利用校园网络、广播、宣传栏等载体，开展禁毒教育活动。

行为要求。主体为学校。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd4017564066b9a2ec1

def checkRule
    («主体为学校» : Bool)
    («已确认适用» : Bool)
    («行为_利用校园网络、广播、宣传栏等载体，开展禁毒教育活动» : Option Bool) : Option Bool :=
  if «主体为学校» && «已确认适用» then
    «行为_利用校园网络、广播、宣传栏等载体，开展禁毒教育活动»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808175265dd4017564066b9a2ec1

/- 《广东省种子条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2153af1919db
在本省行政区域内从事品种选育和种子生产、经营、使用、管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816f135f46016f2153af1919db

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事品种选育和种子生产、经营、使用、管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事品种选育和种子生产、经营、使用、管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816f135f46016f2153af1919db

/- 《广东省绿色建筑条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766087e2fd7684
本条例适用于本省行政区域内从事绿色建筑的规划、建设、运行、改造及其监督管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081752b7d4301766087e2fd7684

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事绿色建筑的规划、建设、运行、改造及其监督管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事绿色建筑的规划、建设、运行、改造及其监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081752b7d4301766087e2fd7684

/- 《广东省老年人权益保障条例》 · 原文第 105 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640a8d842ee9
赡养人的配偶以及其他家庭成员应当支持、协助赡养人履行赡养义务。

行为要求。主体为赡养人的配偶以及其他家庭成员。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd40175640a8d842ee9

def checkRule
    («主体为赡养人的配偶以及其他家庭成员» : Bool)
    («已确认适用» : Bool)
    («行为_支持、协助赡养人履行赡养义务» : Option Bool) : Option Bool :=
  if «主体为赡养人的配偶以及其他家庭成员» && «已确认适用» then
    «行为_支持、协助赡养人履行赡养义务»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808175265dd40175640a8d842ee9

/- 《广东省艾滋病防治条例》 · 原文第 262 行起
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533c3388f3ae5
省人民政府应当对艾滋病流行严重地区、欠发达地区的艾滋病防治工作给予必要的经费支持。

行为要求。主体为省人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808181842c261c018533c3388f3ae5

def checkRule
    («主体为省人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_对艾滋病流行严重地区、欠发达地区的艾滋病防治工作给予必要的经费支持» : Option Bool) : Option Bool :=
  if «主体为省人民政府» && «已确认适用» then
    «行为_对艾滋病流行严重地区、欠发达地区的艾滋病防治工作给予必要的经费支持»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808181842c261c018533c3388f3ae5

/- 《横琴粤澳深度合作区发展促进条例》 · 原文第 130 行起
https://flk.npc.gov.cn/detail?id=ff80818186548a900186733a5a007f74
广东省相关部门应当强化政策支持和资源保障，对涉及合作区的事项创造条件、优先安排。

行为要求。主体为广东省相关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80818186548a900186733a5a007f74

def checkRule
    («主体为广东省相关部门» : Bool)
    («已确认适用» : Bool)
    («行为_强化政策支持和资源保障，对涉及合作区的事项创造条件、优先安排» : Option Bool) : Option Bool :=
  if «主体为广东省相关部门» && «已确认适用» then
    «行为_强化政策支持和资源保障，对涉及合作区的事项创造条件、优先安排»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80818186548a900186733a5a007f74
