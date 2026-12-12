import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第八条（节选）　鼓励和支持管廊的科学技术研究和创新，推广先进科学技术的应用。
政策表述与事项
-/
def check_f63c41f8068a_8 : Rule := ⟨"", [.encourage, .support], .none, "管廊的科学技术研究和创新，推广先进科学技术的应用"⟩
theorem rule_f63c41f8068a_8 (e : Evidence) (cs : List Claim) :
    review check_f63c41f8068a_8 e cs = .matchesText ↔ applies check_f63c41f8068a_8 e cs :=
  matches_iff check_f63c41f8068a_8 e cs
example : tests check_f63c41f8068a_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第八条（节选）　鼓励单位和个人通过投资捐资、认建、认养、冠名、志愿服务等形式，参与城市绿地建设、养护和管理。
政策表述与事项
-/
def check_096385870b5a_8 : Rule := ⟨"", [.encourage], .none, "单位和个人通过投资捐资、认建、认养、冠名、志愿服务等形式，参与城市绿地建设、养护和管理"⟩
theorem rule_096385870b5a_8 (e : Evidence) (cs : List Claim) :
    review check_096385870b5a_8 e cs = .matchesText ↔ applies check_096385870b5a_8 e cs :=
  matches_iff check_096385870b5a_8 e cs
example : tests check_096385870b5a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第十条（节选）　鼓励运用现代信息技术手段，提升城市绿地建设、统计、监测和管护水平。
政策表述与事项
-/
def check_096385870b5a_10 : Rule := ⟨"", [.encourage], .none, "运用现代信息技术手段，提升城市绿地建设、统计、监测和管护水平"⟩
theorem rule_096385870b5a_10 (e : Evidence) (cs : List Claim) :
    review check_096385870b5a_10 e cs = .matchesText ↔ applies check_096385870b5a_10 e cs :=
  matches_iff check_096385870b5a_10 e cs
example : tests check_096385870b5a_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第八条（节选）　鼓励和支持城镇再生水利用管理领域的科技创新，加强新技术、新工艺、新设备的研发与应用，推动先进适用技术的引进、示范和推广，提升城镇再生水利用水平。
政策表述与事项
-/
def check_fb37517ae2c8_8 : Rule := ⟨"", [.encourage, .support], .none, "城镇再生水利用管理领域的科技创新，加强新技术、新工艺、新设备的研发与应用，推动先进适用技术的引进、示范和推广，提升城镇再生水利用水平"⟩
theorem rule_fb37517ae2c8_8 (e : Evidence) (cs : List Claim) :
    review check_fb37517ae2c8_8 e cs = .matchesText ↔ applies check_fb37517ae2c8_8 e cs :=
  matches_iff check_fb37517ae2c8_8 e cs
example : tests check_fb37517ae2c8_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十六条（节选）　支持高等学校、职业学校设置与黄河文化保护传承相关的专业或者课程，推动开展黄河文化系统研究和专业人才培养。
政策表述与事项
-/
def check_4f6fbe856662_26 : Rule := ⟨"", [.support], .none, "高等学校、职业学校设置与黄河文化保护传承相关的专业或者课程，推动开展黄河文化系统研究和专业人才培养"⟩
theorem rule_4f6fbe856662_26 (e : Evidence) (cs : List Claim) :
    review check_4f6fbe856662_26 e cs = .matchesText ↔ applies check_4f6fbe856662_26 e cs :=
  matches_iff check_4f6fbe856662_26 e cs
example : tests check_4f6fbe856662_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十三条（节选）　鼓励和支持公民、法人和其他组织依法通过非遗工坊、文化电商、研学实践等市场化方式，活化利用黄河文化资源，发展黄河文化创意产业，培育具有区域影响力的文化创意品牌，开发具有黄河文化特色的旅游文创产品、纪念品。
政策表述与事项
-/
def check_4f6fbe856662_33 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法通过非遗工坊、文化电商、研学实践等市场化方式，活化利用黄河文化资源，发展黄河文化创意产业，培育具有区域影响力的文化创意品牌，开发具有黄河文化特色的旅游文创产品、纪念品"⟩
theorem rule_4f6fbe856662_33 (e : Evidence) (cs : List Claim) :
    review check_4f6fbe856662_33 e cs = .matchesText ↔ applies check_4f6fbe856662_33 e cs :=
  matches_iff check_4f6fbe856662_33 e cs
example : tests check_4f6fbe856662_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十六条（节选）　支持县（区）人民政府与三市（州）同级人民政府开展资源共享、信息互通、联合策展、宣传推广等常态化协作，协同推动黄河文化保护传承弘扬工作。
政策表述与事项
-/
def check_4f6fbe856662_36 : Rule := ⟨"", [.support], .none, "县（区）人民政府与三市（州）同级人民政府开展资源共享、信息互通、联合策展、宣传推广等常态化协作，协同推动黄河文化保护传承弘扬工作"⟩
theorem rule_4f6fbe856662_36 (e : Evidence) (cs : List Claim) :
    review check_4f6fbe856662_36 e cs = .matchesText ↔ applies check_4f6fbe856662_36 e cs :=
  matches_iff check_4f6fbe856662_36 e cs
example : tests check_4f6fbe856662_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四十六条（节选）　市人民政府支持设立黄河文化保护专项基金，促进黄河文化保护传承弘扬事业。
政策表述与事项
-/
def check_4f6fbe856662_46 : Rule := ⟨"市人民政府", [.support], .none, "设立黄河文化保护专项基金，促进黄河文化保护传承弘扬事业"⟩
theorem rule_4f6fbe856662_46 (e : Evidence) (cs : List Claim) :
    review check_4f6fbe856662_46 e cs = .matchesText ↔ applies check_4f6fbe856662_46 e cs :=
  matches_iff check_4f6fbe856662_46 e cs
example : tests check_4f6fbe856662_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第五十一条（节选）　鼓励在公共建筑、公共场所、交通站点、公共交通工具等公共空间和设施使用具有黄河文化特色的经典元素、标志性符号，或者通过设置宣传牌、宣传栏和电子屏等方式宣传、展示黄河文化。
政策表述与事项
-/
def check_4f6fbe856662_51 : Rule := ⟨"", [.encourage], .none, "在公共建筑、公共场所、交通站点、公共交通工具等公共空间和设施使用具有黄河文化特色的经典元素、标志性符号，或者通过设置宣传牌、宣传栏和电子屏等方式宣传、展示黄河文化"⟩
theorem rule_4f6fbe856662_51 (e : Evidence) (cs : List Claim) :
    review check_4f6fbe856662_51 e cs = .matchesText ↔ applies check_4f6fbe856662_51 e cs :=
  matches_iff check_4f6fbe856662_51 e cs
example : tests check_4f6fbe856662_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
