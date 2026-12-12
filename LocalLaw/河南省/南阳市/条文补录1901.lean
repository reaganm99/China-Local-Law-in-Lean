import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第六条（节选）　鼓励和支持广播、电视、报刊、互联网等媒体弘扬南阳中医药文化，普及中医药知识。
政策表述与事项
-/
def check_2c20fe55a4cf_6 : Rule := ⟨"", [.encourage, .support], .none, "广播、电视、报刊、互联网等媒体弘扬南阳中医药文化，普及中医药知识"⟩
theorem rule_2c20fe55a4cf_6 (e : Evidence) (cs : List Claim) :
    review check_2c20fe55a4cf_6 e cs = .matchesText ↔ applies check_2c20fe55a4cf_6 e cs :=
  matches_iff check_2c20fe55a4cf_6 e cs
example : tests check_2c20fe55a4cf_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第二十条（节选）　鼓励有条件的机关、企事业单位、社会团体向社会开放自用停车场，实行错时、限时停车。
政策表述与资格
-/
def check_076b07001083_20 : Rule := ⟨"", [.encourage], .qualification "有条件的", "机关、企事业单位、社会团体向社会开放自用停车场，实行错时、限时停车"⟩
theorem rule_076b07001083_20 (e : Evidence) (cs : List Claim) :
    review check_076b07001083_20 e cs = .matchesText ↔ applies check_076b07001083_20 e cs :=
  matches_iff check_076b07001083_20 e cs
example : tests check_076b07001083_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二十三条（节选）　鼓励、支持单位和个人开展济困、扶老、救孤、恤病、助残、助学、赈灾、优抚等慈善公益活动，对空巢老人、失独家庭、残疾人、留守儿童、困境儿童以及外来务工人员的未成年子女等社会群体提供帮助。
政策表述与事项
-/
def check_8f3d0a0a6e65_23 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人开展济困、扶老、救孤、恤病、助残、助学、赈灾、优抚等慈善公益活动，对空巢老人、失独家庭、残疾人、留守儿童、困境儿童以及外来务工人员的未成年子女等社会群体提供帮助"⟩
theorem rule_8f3d0a0a6e65_23 (e : Evidence) (cs : List Claim) :
    review check_8f3d0a0a6e65_23 e cs = .matchesText ↔ applies check_8f3d0a0a6e65_23 e cs :=
  matches_iff check_8f3d0a0a6e65_23 e cs
example : tests check_8f3d0a0a6e65_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二十五条（节选）　支持红十字会、急救中心依法开展公众急救知识和技能普及培训，提高公民紧急现场救护能力。
政策表述与事项
-/
def check_8f3d0a0a6e65_25 : Rule := ⟨"", [.support], .none, "红十字会、急救中心依法开展公众急救知识和技能普及培训，提高公民紧急现场救护能力"⟩
theorem rule_8f3d0a0a6e65_25 (e : Evidence) (cs : List Claim) :
    review check_8f3d0a0a6e65_25 e cs = .matchesText ↔ applies check_8f3d0a0a6e65_25 e cs :=
  matches_iff check_8f3d0a0a6e65_25 e cs
example : tests check_8f3d0a0a6e65_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十七条（节选）　鼓励单位和个人按照法定程序，通过开办博物馆、图书馆、纪念馆、民间工艺品经营场所和文化创意产业基地等方式合理利用不可移动文物，并接受市、县（市、区）文物行政主管部门监督指导。
政策表述与事项
-/
def check_c1b4f83ac9bc_17 : Rule := ⟨"", [.encourage], .none, "单位和个人按照法定程序，通过开办博物馆、图书馆、纪念馆、民间工艺品经营场所和文化创意产业基地等方式合理利用不可移动文物，并接受市、县（市、区）文物行政主管部门监督指导"⟩
theorem rule_c1b4f83ac9bc_17 (e : Evidence) (cs : List Claim) :
    review check_c1b4f83ac9bc_17 e cs = .matchesText ↔ applies check_c1b4f83ac9bc_17 e cs :=
  matches_iff check_c1b4f83ac9bc_17 e cs
example : tests check_c1b4f83ac9bc_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十一条（节选）　鼓励高等院校、科研机构、月季生产经营主体开展多样化、特色化月季品种选育，培育适应性强、观赏价值高、经济价值好的月季新品种。
政策表述与事项
-/
def check_16e515d3cf45_11 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、月季生产经营主体开展多样化、特色化月季品种选育，培育适应性强、观赏价值高、经济价值好的月季新品种"⟩
theorem rule_16e515d3cf45_11 (e : Evidence) (cs : List Claim) :
    review check_16e515d3cf45_11 e cs = .matchesText ↔ applies check_16e515d3cf45_11 e cs :=
  matches_iff check_16e515d3cf45_11 e cs
example : tests check_16e515d3cf45_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十七条（节选）　鼓励和支持月季生产经营主体开展技术改造、设备更新和工艺提升，提高月季产品的加工技术和生产能力，延伸产业链条，提高月季产品附加值。
政策表述与事项
-/
def check_16e515d3cf45_17 : Rule := ⟨"", [.encourage, .support], .none, "月季生产经营主体开展技术改造、设备更新和工艺提升，提高月季产品的加工技术和生产能力，延伸产业链条，提高月季产品附加值"⟩
theorem rule_16e515d3cf45_17 (e : Evidence) (cs : List Claim) :
    review check_16e515d3cf45_17 e cs = .matchesText ↔ applies check_16e515d3cf45_17 e cs :=
  matches_iff check_16e515d3cf45_17 e cs
example : tests check_16e515d3cf45_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十四条（节选）　支持月季市场经营主体参加博览会、商品交易会、贸易洽谈会等推介活动，拓展南阳月季产业市场规模，提升品牌形象。
政策表述与事项
-/
def check_16e515d3cf45_24 : Rule := ⟨"", [.support], .none, "月季市场经营主体参加博览会、商品交易会、贸易洽谈会等推介活动，拓展南阳月季产业市场规模，提升品牌形象"⟩
theorem rule_16e515d3cf45_24 (e : Evidence) (cs : List Claim) :
    review check_16e515d3cf45_24 e cs = .matchesText ↔ applies check_16e515d3cf45_24 e cs :=
  matches_iff check_16e515d3cf45_24 e cs
example : tests check_16e515d3cf45_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
