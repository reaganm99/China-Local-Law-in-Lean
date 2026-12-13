import Std

/- 《深圳市生活垃圾分类管理条例》
深圳市人民代表大会常务委员会 · 索引公布日 2020-07-03，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市生活垃圾分类管理条例»

/- 原文
第三十条　生活垃圾收集、运输单位或者个人应当执行相关技术规范和操作规程，并遵守下列规定：
（一）根据生活垃圾的种类、数量、作业时间等要求，配备相应的运输车辆、安全设备和作业人员；
（二）保持运输车辆密闭、整洁，并喷涂分类标识；
（三）为运输车辆安装定位和监控系统，并与生活垃圾分类管理信息平台联网；
（四）按照规定的时间、频次、路线和要求分类收集、运输生活垃圾；
（五）公开联系电话，建立管理台账，记录生活垃圾来源、种类、数量、去向等情况，并定期向区主管部门报告；
（六）依法安全收集、运输已分类的生活垃圾，制定应急预案并向区主管部门备案。
-/

/- 收运主体的台账及定期报告义务。收运主体应公开联系电话，记录垃圾来源、种类、数量和去向，定期向区主管部门报告。 -/
def Article30Rule (contactPublic ledgerComplete periodicDistrictReport : Bool) : Bool :=
  contactPublic && ledgerComplete && periodicDistrictReport

theorem article30_required : Article30Rule true true true = true := rfl

example : Article30Rule true true true = true := rfl
example : Article30Rule true true false = false := rfl

/- 原文
第三十八条　绿化垃圾处理单位应当将绿化垃圾枝叶粉碎后通过堆肥或者作为生物质燃料等方式资源化利用，有使用价值的较大树干可以在除去枝叶后直接进行资源化利用。
-/

/- 较大树干的直接资源化利用。有使用价值的较大树干可以在去除枝叶后直接资源化利用。 -/
def Article38Rule (largeTrunk usable branchesRemoved : Bool) : Bool :=
  largeTrunk && usable && branchesRemoved

theorem article38_required : Article38Rule true true true = true := rfl

example : Article38Rule true true true = true := rfl
example : Article38Rule true true false = false := rfl

end LocalLaw.«广东省».«深圳市».«深圳市生活垃圾分类管理条例»
