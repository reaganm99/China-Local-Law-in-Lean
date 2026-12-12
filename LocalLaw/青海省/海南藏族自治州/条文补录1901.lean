import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第十三条（节选）　支持电网企业推进农村电网巩固提升工程，完善农村电网网架结构，满足分布式清洁能源接入，促进就近消纳。
政策表述与事项
-/
def check_aa407425dced_13 : Rule := ⟨"", [.support], .none, "电网企业推进农村电网巩固提升工程，完善农村电网网架结构，满足分布式清洁能源接入，促进就近消纳"⟩
theorem rule_aa407425dced_13 (e : Evidence) (cs : List Claim) :
    review check_aa407425dced_13 e cs = .matchesText ↔ applies check_aa407425dced_13 e cs :=
  matches_iff check_aa407425dced_13 e cs
example : tests check_aa407425dced_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第八条（节选）　鼓励供热单位利用大数据、物联网、人工智能等先进技术，逐步建立集中供热智能管理平台，实现热源、供热管网、换热站、用户能耗在线监测和自动调节，完善用户查询、预约、投诉、交费等操作系统，提高集中供热智能化服务水平。
政策表述与事项
-/
def check_9c863a61df97_8 : Rule := ⟨"", [.encourage], .none, "供热单位利用大数据、物联网、人工智能等先进技术，逐步建立集中供热智能管理平台，实现热源、供热管网、换热站、用户能耗在线监测和自动调节，完善用户查询、预约、投诉、交费等操作系统，提高集中供热智能化服务水平"⟩
theorem rule_9c863a61df97_8 (e : Evidence) (cs : List Claim) :
    review check_9c863a61df97_8 e cs = .matchesText ↔ applies check_9c863a61df97_8 e cs :=
  matches_iff check_9c863a61df97_8 e cs
example : tests check_9c863a61df97_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第八条（节选）　鼓励和支持经营快递业务的企业主动对接农牧业企业、电商企业、专业合作社、家庭农牧场等，开发特色农畜产品差异化寄递业务，开展农畜产品冷链快递服务，畅通牦牛肉、藏羊肉、冷水鱼、冷凉蔬菜和野生冬虫夏草等特色农畜产品上行渠道，助力乡村振兴和绿色有机农畜产品输出地建设。
政策表述与事项
-/
def check_8bb3989fbee3_8 : Rule := ⟨"", [.encourage, .support], .none, "经营快递业务的企业主动对接农牧业企业、电商企业、专业合作社、家庭农牧场等，开发特色农畜产品差异化寄递业务，开展农畜产品冷链快递服务，畅通牦牛肉、藏羊肉、冷水鱼、冷凉蔬菜和野生冬虫夏草等特色农畜产品上行渠道，助力乡村振兴和绿色有机农畜产品输出地建设"⟩
theorem rule_8bb3989fbee3_8 (e : Evidence) (cs : List Claim) :
    review check_8bb3989fbee3_8 e cs = .matchesText ↔ applies check_8bb3989fbee3_8 e cs :=
  matches_iff check_8bb3989fbee3_8 e cs
example : tests check_8bb3989fbee3_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第十二条（节选）　引导、鼓励经营快递业务的企业采用节能型绿色仓储设施，使用新能源等节能环保运输车辆，降低资源消耗。
政策表述与事项
-/
def check_8bb3989fbee3_12 : Rule := ⟨"", [.guide, .encourage], .none, "经营快递业务的企业采用节能型绿色仓储设施，使用新能源等节能环保运输车辆，降低资源消耗"⟩
theorem rule_8bb3989fbee3_12 (e : Evidence) (cs : List Claim) :
    review check_8bb3989fbee3_12 e cs = .matchesText ↔ applies check_8bb3989fbee3_12 e cs :=
  matches_iff check_8bb3989fbee3_12 e cs
example : tests check_8bb3989fbee3_12 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
