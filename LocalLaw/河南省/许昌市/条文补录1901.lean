import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第二十条（节选）　鼓励建筑垃圾综合利用企业就地就近利用或者处置建筑垃圾，减少建筑垃圾运输造成的污染。
政策表述与事项
-/
def check_8a509f1694d2_20 : Rule := ⟨"", [.encourage], .none, "建筑垃圾综合利用企业就地就近利用或者处置建筑垃圾，减少建筑垃圾运输造成的污染"⟩
theorem rule_8a509f1694d2_20 (e : Evidence) (cs : List Claim) :
    review check_8a509f1694d2_20 e cs = .matchesText ↔ applies check_8a509f1694d2_20 e cs :=
  matches_iff check_8a509f1694d2_20 e cs
example : tests check_8a509f1694d2_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第六条（节选）　鼓励单位和个人以投资、捐资、认建、认养等方式，参与城市绿化建设和养护。
政策表述与事项
-/
def check_a4212af67cb9_6 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认建、认养等方式，参与城市绿化建设和养护"⟩
theorem rule_a4212af67cb9_6 (e : Evidence) (cs : List Claim) :
    review check_a4212af67cb9_6 e cs = .matchesText ↔ applies check_a4212af67cb9_6 e cs :=
  matches_iff check_a4212af67cb9_6 e cs
example : tests check_a4212af67cb9_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二十九条（节选）　鼓励市、县（市）、区人民政府结合本地产业特点和发展实际，在政务服务中心规划设置专门区域服务企业，为企业提供政策、人才、金融、法律、科技创新等方面的个性化增值服务。
政策表述与事项
-/
def check_c8ebe208d210_29 : Rule := ⟨"", [.encourage], .none, "市、县（市）、区人民政府结合本地产业特点和发展实际，在政务服务中心规划设置专门区域服务企业，为企业提供政策、人才、金融、法律、科技创新等方面的个性化增值服务"⟩
theorem rule_c8ebe208d210_29 (e : Evidence) (cs : List Claim) :
    review check_c8ebe208d210_29 e cs = .matchesText ↔ applies check_c8ebe208d210_29 e cs :=
  matches_iff check_c8ebe208d210_29 e cs
example : tests check_c8ebe208d210_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第十九条（节选）　鼓励单位和个人依法开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等公益慈善活动，为社会弱势群体提供帮助。
政策表述与事项
-/
def check_f5baf8e9b95c_19 : Rule := ⟨"", [.encourage], .none, "单位和个人依法开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等公益慈善活动，为社会弱势群体提供帮助"⟩
theorem rule_f5baf8e9b95c_19 (e : Evidence) (cs : List Claim) :
    review check_f5baf8e9b95c_19 e cs = .matchesText ↔ applies check_f5baf8e9b95c_19 e cs :=
  matches_iff check_f5baf8e9b95c_19 e cs
example : tests check_f5baf8e9b95c_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二十二条（节选）　鼓励公民采取适当的、与自身能力相适应的方式见义勇为。
政策表述与事项
-/
def check_f5baf8e9b95c_22 : Rule := ⟨"", [.encourage], .none, "公民采取适当的、与自身能力相适应的方式见义勇为"⟩
theorem rule_f5baf8e9b95c_22 (e : Evidence) (cs : List Claim) :
    review check_f5baf8e9b95c_22 e cs = .matchesText ↔ applies check_f5baf8e9b95c_22 e cs :=
  matches_iff check_f5baf8e9b95c_22 e cs
example : tests check_f5baf8e9b95c_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十八条（节选）　鼓励和引导公民、法人和其他组织购买和使用本地自主创新的产品、服务。
政策表述与事项
-/
def check_feeca2d03bf8_18 : Rule := ⟨"", [.encourage, .guide], .none, "公民、法人和其他组织购买和使用本地自主创新的产品、服务"⟩
theorem rule_feeca2d03bf8_18 (e : Evidence) (cs : List Claim) :
    review check_feeca2d03bf8_18 e cs = .matchesText ↔ applies check_feeca2d03bf8_18 e cs :=
  matches_iff check_feeca2d03bf8_18 e cs
example : tests check_feeca2d03bf8_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第十九条（节选）　鼓励和支持钧瓷生产企业进行品牌培育和推广，提升钧瓷产品的市场知名度，创建具有核心竞争力的自主品牌。
政策表述与事项
-/
def check_947351cf4aa2_19 : Rule := ⟨"", [.encourage, .support], .none, "钧瓷生产企业进行品牌培育和推广，提升钧瓷产品的市场知名度，创建具有核心竞争力的自主品牌"⟩
theorem rule_947351cf4aa2_19 (e : Evidence) (cs : List Claim) :
    review check_947351cf4aa2_19 e cs = .matchesText ↔ applies check_947351cf4aa2_19 e cs :=
  matches_iff check_947351cf4aa2_19 e cs
example : tests check_947351cf4aa2_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十五条（节选）　鼓励钧瓷文化研究机构、协会、学会、民间团体以及非物质文化遗产代表性传承人和技艺代表人通过理论探讨、技艺交流、操作演示、作品展览等方式，开展钧瓷文化的交流、合作与传播。
政策表述与事项
-/
def check_947351cf4aa2_25 : Rule := ⟨"", [.encourage], .none, "钧瓷文化研究机构、协会、学会、民间团体以及非物质文化遗产代表性传承人和技艺代表人通过理论探讨、技艺交流、操作演示、作品展览等方式，开展钧瓷文化的交流、合作与传播"⟩
theorem rule_947351cf4aa2_25 (e : Evidence) (cs : List Claim) :
    review check_947351cf4aa2_25 e cs = .matchesText ↔ applies check_947351cf4aa2_25 e cs :=
  matches_iff check_947351cf4aa2_25 e cs
example : tests check_947351cf4aa2_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十九条（节选）　鼓励和支持钧瓷生产企业自建或者与高校、科研机构等共建科技创新平台、科技创新合作示范基地，提高创意创新能力。
政策表述与事项
-/
def check_947351cf4aa2_29 : Rule := ⟨"", [.encourage, .support], .none, "钧瓷生产企业自建或者与高校、科研机构等共建科技创新平台、科技创新合作示范基地，提高创意创新能力"⟩
theorem rule_947351cf4aa2_29 (e : Evidence) (cs : List Claim) :
    review check_947351cf4aa2_29 e cs = .matchesText ↔ applies check_947351cf4aa2_29 e cs :=
  matches_iff check_947351cf4aa2_29 e cs
example : tests check_947351cf4aa2_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第六条（节选）　鼓励利用清洁能源、工业余热、可再生能源等热源，扶持供热新材料、新设备、新技术、新工艺的研究开发和推广应用，推动热生产企业、热经营企业绿色低碳转型。
政策表述与事项
-/
def check_c1de39ad20a4_6 : Rule := ⟨"", [.encourage], .none, "利用清洁能源、工业余热、可再生能源等热源，扶持供热新材料、新设备、新技术、新工艺的研究开发和推广应用，推动热生产企业、热经营企业绿色低碳转型"⟩
theorem rule_c1de39ad20a4_6 (e : Evidence) (cs : List Claim) :
    review check_c1de39ad20a4_6 e cs = .matchesText ↔ applies check_c1de39ad20a4_6 e cs :=
  matches_iff check_c1de39ad20a4_6 e cs
example : tests check_c1de39ad20a4_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第七条（节选）　鼓励餐厨垃圾处理企业将餐厨垃圾处理场所作为生态环境保护宣传教育基地，向社会各界免费开放。
政策表述与事项
-/
def check_00fb21695229_7 : Rule := ⟨"", [.encourage], .none, "餐厨垃圾处理企业将餐厨垃圾处理场所作为生态环境保护宣传教育基地，向社会各界免费开放"⟩
theorem rule_00fb21695229_7 (e : Evidence) (cs : List Claim) :
    review check_00fb21695229_7 e cs = .matchesText ↔ applies check_00fb21695229_7 e cs :=
  matches_iff check_00fb21695229_7 e cs
example : tests check_00fb21695229_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
