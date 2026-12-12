import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第十二条（节选）　鼓励金融机构推广惠及中小微企业的金融产品，完善银企对接制度，简化融资信贷手续，降低中小微企业的融资成本。
政策表述与事项
-/
def check_5ba6611f49a4_12 : Rule := ⟨"", [.encourage], .none, "金融机构推广惠及中小微企业的金融产品，完善银企对接制度，简化融资信贷手续，降低中小微企业的融资成本"⟩
theorem rule_5ba6611f49a4_12 (e : Evidence) (cs : List Claim) :
    review check_5ba6611f49a4_12 e cs = .matchesText ↔ applies check_5ba6611f49a4_12 e cs :=
  matches_iff check_5ba6611f49a4_12 e cs
example : tests check_5ba6611f49a4_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第二十九条（节选）　鼓励在有条件、有需求的银行网点、邮政网点、园区等设置便民服务点，探索利用集成式自助终端提供24小时政务服务。
政策表述与事项
-/
def check_5ba6611f49a4_29 : Rule := ⟨"", [.encourage], .none, "在有条件、有需求的银行网点、邮政网点、园区等设置便民服务点，探索利用集成式自助终端提供24小时政务服务"⟩
theorem rule_5ba6611f49a4_29 (e : Evidence) (cs : List Claim) :
    review check_5ba6611f49a4_29 e cs = .matchesText ↔ applies check_5ba6611f49a4_29 e cs :=
  matches_iff check_5ba6611f49a4_29 e cs
example : tests check_5ba6611f49a4_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十九条（节选）　支持研究开发机构、高等院校、企业等单位在本市创办技术转移机构、大学科技园、孵化器、众创空间等服务平台和载体，为初创期科技企业和科技成果转化项目提供孵化场地、创业辅导、融资、技术咨询、研究开发等服务。
政策表述与事项
-/
def check_736701d5a470_19 : Rule := ⟨"", [.support], .none, "研究开发机构、高等院校、企业等单位在本市创办技术转移机构、大学科技园、孵化器、众创空间等服务平台和载体，为初创期科技企业和科技成果转化项目提供孵化场地、创业辅导、融资、技术咨询、研究开发等服务"⟩
theorem rule_736701d5a470_19 (e : Evidence) (cs : List Claim) :
    review check_736701d5a470_19 e cs = .matchesText ↔ applies check_736701d5a470_19 e cs :=
  matches_iff check_736701d5a470_19 e cs
example : tests check_736701d5a470_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十二条（节选）　鼓励研究开发机构、高等院校、企业对外开放共享科学仪器、科技文献等资源，提供科技资源开放共享。
政策表述与事项
-/
def check_736701d5a470_32 : Rule := ⟨"", [.encourage], .none, "研究开发机构、高等院校、企业对外开放共享科学仪器、科技文献等资源，提供科技资源开放共享"⟩
theorem rule_736701d5a470_32 (e : Evidence) (cs : List Claim) :
    review check_736701d5a470_32 e cs = .matchesText ↔ applies check_736701d5a470_32 e cs :=
  matches_iff check_736701d5a470_32 e cs
example : tests check_736701d5a470_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十四条（节选）　鼓励企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化。
政策表述与事项
-/
def check_736701d5a470_44 : Rule := ⟨"", [.encourage], .none, "企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化"⟩
theorem rule_736701d5a470_44 (e : Evidence) (cs : List Claim) :
    review check_736701d5a470_44 e cs = .matchesText ↔ applies check_736701d5a470_44 e cs :=
  matches_iff check_736701d5a470_44 e cs
example : tests check_736701d5a470_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第三十八条（节选）　鼓励和支持设立民间犬只救助机构，从事犬只救助活动。
政策表述与事项
-/
def check_8c3326efec32_38 : Rule := ⟨"", [.encourage, .support], .none, "设立民间犬只救助机构，从事犬只救助活动"⟩
theorem rule_8c3326efec32_38 (e : Evidence) (cs : List Claim) :
    review check_8c3326efec32_38 e cs = .matchesText ↔ applies check_8c3326efec32_38 e cs :=
  matches_iff check_8c3326efec32_38 e cs
example : tests check_8c3326efec32_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十六条（节选）　引导、鼓励、支持提前淘汰高油耗、高排放的机动车和非道路移动机械。
政策表述与事项
-/
def check_56768805f4ca_36 : Rule := ⟨"", [.guide, .encourage, .support], .none, "提前淘汰高油耗、高排放的机动车和非道路移动机械"⟩
theorem rule_56768805f4ca_36 (e : Evidence) (cs : List Claim) :
    review check_56768805f4ca_36 e cs = .matchesText ↔ applies check_56768805f4ca_36 e cs :=
  matches_iff check_56768805f4ca_36 e cs
example : tests check_56768805f4ca_36 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
