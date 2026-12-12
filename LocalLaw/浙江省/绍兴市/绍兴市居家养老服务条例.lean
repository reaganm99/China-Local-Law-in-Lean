import Std

/- 《绍兴市居家养老服务条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2021-10-12，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市居家养老服务条例»

/- 原文
第四条　乡镇人民政府、街道办事处负责辖区内居家养老服务工作，履行下列职责:
（一）落实政府购买居家养老社会服务、经费补贴等政策措施；
（二）建设、运营、维护、管理居家养老服务设施；
3.  指导村（居）民委员会和社会组织参与居家养老服务；
4.  协助养老服务指导中心做好居家养老服务需求评估、服务质量评估和检查等工作；
（五）依法应当履行的其他职责。
-/

/- 乡镇人民政府和街道办事处的养老服务设施职责。本条第二项将建设、运营、维护和管理均列入职责。 -/
def facilityDutiesMet (construction operation maintenance management : Bool) : Bool :=
  construction && operation && maintenance && management

theorem facility_duties_require_maintenance (construction operation management : Bool) :
    facilityDutiesMet construction operation false management = false := by
  simp [facilityDutiesMet]

example : facilityDutiesMet true true true true = true := by decide
example : facilityDutiesMet true true false true = false := by decide

/- 原文
第六条　全社会应当广泛开展尊老、爱老、敬老、助老宣传教育，树立良好社会风尚。鼓励公民、法人和其他组织以投资、捐赠、捐助、志愿服务等方式支持居家养老服务工作。
-/

/- 条文列举的社会力量支持居家养老服务方式。本条明确列举投资、捐赠、捐助、志愿服务等方式支持居家养老服务。模型识别列举的方式。 -/
def includesListedSupport (investment donation contribution volunteering : Bool) : Bool :=
  investment || donation || contribution || volunteering

theorem volunteering_is_listed_without_funding :
    includesListedSupport false false false true = true := by decide

example : includesListedSupport false true false false = true := by decide
example : includesListedSupport false false false false = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市居家养老服务条例»
