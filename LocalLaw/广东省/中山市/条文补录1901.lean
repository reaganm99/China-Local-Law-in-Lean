import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第二十三条（节选）　鼓励和支持老字号企业注册商标、域名和申请专利，传承和创新传统技艺，建立现代企业制度。
政策表述与事项
-/
def check_684f81028ada_23 : Rule := ⟨"", [.encourage, .support], .none, "老字号企业注册商标、域名和申请专利，传承和创新传统技艺，建立现代企业制度"⟩
theorem rule_684f81028ada_23 (e : Evidence) (cs : List Claim) :
    review check_684f81028ada_23 e cs = .matchesText ↔ applies check_684f81028ada_23 e cs :=
  matches_iff check_684f81028ada_23 e cs
example : tests check_684f81028ada_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第二十八条（节选）　鼓励和支持中山特色菜生产经营者结合历史文化街区和历史建筑、特色乡村风貌等本地文化和旅游资源，发展以中山特色菜为主题的餐厅、酒楼和农家乐，促进旅游和消费，带动本地经济发展。
政策表述与事项
-/
def check_684f81028ada_28 : Rule := ⟨"", [.encourage, .support], .none, "中山特色菜生产经营者结合历史文化街区和历史建筑、特色乡村风貌等本地文化和旅游资源，发展以中山特色菜为主题的餐厅、酒楼和农家乐，促进旅游和消费，带动本地经济发展"⟩
theorem rule_684f81028ada_28 (e : Evidence) (cs : List Claim) :
    review check_684f81028ada_28 e cs = .matchesText ↔ applies check_684f81028ada_28 e cs :=
  matches_iff check_684f81028ada_28 e cs
example : tests check_684f81028ada_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第五十五条（节选）　鼓励行业协会、商会设立专业调解组织，在投资、金融、证券期货、保险、房地产、知识产权、国际贸易等领域提供调解服务。
政策表述与事项
-/
def check_29b4573f3cc0_55 : Rule := ⟨"", [.encourage], .none, "行业协会、商会设立专业调解组织，在投资、金融、证券期货、保险、房地产、知识产权、国际贸易等领域提供调解服务"⟩
theorem rule_29b4573f3cc0_55 (e : Evidence) (cs : List Claim) :
    review check_29b4573f3cc0_55 e cs = .matchesText ↔ applies check_29b4573f3cc0_55 e cs :=
  matches_iff check_29b4573f3cc0_55 e cs
example : tests check_29b4573f3cc0_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第五条（节选）　鼓励村（居）民委员会组织村（居）民制定维护市容和环境卫生的公约，动员村（居）民积极参加市容和环境卫生治理工作，创建整洁、优美、文明的环境。
政策表述与事项
-/
def check_1efbe0267573_5 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会组织村（居）民制定维护市容和环境卫生的公约，动员村（居）民积极参加市容和环境卫生治理工作，创建整洁、优美、文明的环境"⟩
theorem rule_1efbe0267573_5 (e : Evidence) (cs : List Claim) :
    review check_1efbe0267573_5 e cs = .matchesText ↔ applies check_1efbe0267573_5 e cs :=
  matches_iff check_1efbe0267573_5 e cs
example : tests check_1efbe0267573_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第七条（节选）　本市鼓励和支持开展排水的科学研究和技术开发，引进和推广新技术、新工艺、新材料、新设备，提高排水工程收集处理效能和内涝防治水平，促进资源回收利用，提高科学管理和智能化水平。
政策表述与事项
-/
def check_90f6773ccffc_7 : Rule := ⟨"本市", [.encourage, .support], .none, "开展排水的科学研究和技术开发，引进和推广新技术、新工艺、新材料、新设备，提高排水工程收集处理效能和内涝防治水平，促进资源回收利用，提高科学管理和智能化水平"⟩
theorem rule_90f6773ccffc_7 (e : Evidence) (cs : List Claim) :
    review check_90f6773ccffc_7 e cs = .matchesText ↔ applies check_90f6773ccffc_7 e cs :=
  matches_iff check_90f6773ccffc_7 e cs
example : tests check_90f6773ccffc_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
