import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第七条（节选）　鼓励社会组织和个人为最低生活保障捐赠、提供资助，所捐赠和提供的资助全部纳入最低生活保障资金进行管理。
政策表述与事项
-/
def check_1ae0a8d58382_7 : Rule := ⟨"", [.encourage], .none, "社会组织和个人为最低生活保障捐赠、提供资助，所捐赠和提供的资助全部纳入最低生活保障资金进行管理"⟩
theorem rule_1ae0a8d58382_7 (e : Evidence) (cs : List Claim) :
    review check_1ae0a8d58382_7 e cs = .matchesText ↔ applies check_1ae0a8d58382_7 e cs :=
  matches_iff check_1ae0a8d58382_7 e cs
example : tests check_1ae0a8d58382_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第三十三条（节选）　支持运用卫星遥感、物联网、大数据、云计算、人工智能等现代信息技术，提升海洋生态环境监测、污染源监控、风险预警、应急处置等海洋生态环境保护智能化水平。
政策表述与事项
-/
def check_e3ad5a99602b_33 : Rule := ⟨"", [.support], .none, "运用卫星遥感、物联网、大数据、云计算、人工智能等现代信息技术，提升海洋生态环境监测、污染源监控、风险预警、应急处置等海洋生态环境保护智能化水平"⟩
theorem rule_e3ad5a99602b_33 (e : Evidence) (cs : List Claim) :
    review check_e3ad5a99602b_33 e cs = .matchesText ↔ applies check_e3ad5a99602b_33 e cs :=
  matches_iff check_e3ad5a99602b_33 e cs
example : tests check_e3ad5a99602b_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第八条（节选）　鼓励单位和个人采用节能技术和使用节能产品，提高用能效率，降低能源消耗。
政策表述与事项
-/
def check_ea9fad361c4a_8 : Rule := ⟨"", [.encourage], .none, "单位和个人采用节能技术和使用节能产品，提高用能效率，降低能源消耗"⟩
theorem rule_ea9fad361c4a_8 (e : Evidence) (cs : List Claim) :
    review check_ea9fad361c4a_8 e cs = .matchesText ↔ applies check_ea9fad361c4a_8 e cs :=
  matches_iff check_ea9fad361c4a_8 e cs
example : tests check_ea9fad361c4a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第十五条（节选）　鼓励发展低污染、低能耗项目，培育节能型新兴产业，推进产业结构优化升级。
政策表述与事项
-/
def check_ea9fad361c4a_15 : Rule := ⟨"", [.encourage], .none, "发展低污染、低能耗项目，培育节能型新兴产业，推进产业结构优化升级"⟩
theorem rule_ea9fad361c4a_15 (e : Evidence) (cs : List Claim) :
    review check_ea9fad361c4a_15 e cs = .matchesText ↔ applies check_ea9fad361c4a_15 e cs :=
  matches_iff check_ea9fad361c4a_15 e cs
example : tests check_ea9fad361c4a_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第六条（节选）　鼓励厦门老字号相关行业协会等社会力量开展厦门老字号研究、保护工作，宣传推广厦门老字号文化，挖掘整理厦门老字号传统产品、技艺和经营方式，促进厦门老字号品牌价值提升和市场拓展，为厦门老字号发展提供服务。
政策表述与事项
-/
def check_43d34c56fa59_6 : Rule := ⟨"", [.encourage], .none, "厦门老字号相关行业协会等社会力量开展厦门老字号研究、保护工作，宣传推广厦门老字号文化，挖掘整理厦门老字号传统产品、技艺和经营方式，促进厦门老字号品牌价值提升和市场拓展，为厦门老字号发展提供服务"⟩
theorem rule_43d34c56fa59_6 (e : Evidence) (cs : List Claim) :
    review check_43d34c56fa59_6 e cs = .matchesText ↔ applies check_43d34c56fa59_6 e cs :=
  matches_iff check_43d34c56fa59_6 e cs
example : tests check_43d34c56fa59_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第十七条（节选）　鼓励获得厦门老字号称号的商事主体加强知识产权保护，开展商标注册、专利申请、地理标志注册或者登记。
政策表述与事项
-/
def check_43d34c56fa59_17 : Rule := ⟨"", [.encourage], .none, "获得厦门老字号称号的商事主体加强知识产权保护，开展商标注册、专利申请、地理标志注册或者登记"⟩
theorem rule_43d34c56fa59_17 (e : Evidence) (cs : List Claim) :
    review check_43d34c56fa59_17 e cs = .matchesText ↔ applies check_43d34c56fa59_17 e cs :=
  matches_iff check_43d34c56fa59_17 e cs
example : tests check_43d34c56fa59_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二十四条（节选）　鼓励厦门老字号相关行业协会帮助经营困难的厦门老字号，扶持其继承人恢复祖业，抢救保护濒临失传或者受到破坏的传统技艺。
政策表述与事项
-/
def check_43d34c56fa59_24 : Rule := ⟨"", [.encourage], .none, "厦门老字号相关行业协会帮助经营困难的厦门老字号，扶持其继承人恢复祖业，抢救保护濒临失传或者受到破坏的传统技艺"⟩
theorem rule_43d34c56fa59_24 (e : Evidence) (cs : List Claim) :
    review check_43d34c56fa59_24 e cs = .matchesText ↔ applies check_43d34c56fa59_24 e cs :=
  matches_iff check_43d34c56fa59_24 e cs
example : tests check_43d34c56fa59_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
