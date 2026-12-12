import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宁德市公筷公勺使用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b89eaf2d3b8a
原文节选
第二条（节选）　倡导在家庭合餐及其他非营利性合餐时，使用公筷公勺。
政策表述与事项
-/
def check_d3f8e51faa1d_2 : Rule := ⟨"", [.advocate], .none, "在家庭合餐及其他非营利性合餐时，使用公筷公勺"⟩
theorem rule_d3f8e51faa1d_2 (e : Evidence) (cs : List Claim) :
    review check_d3f8e51faa1d_2 e cs = .matchesText ↔ applies check_d3f8e51faa1d_2 e cs :=
  matches_iff check_d3f8e51faa1d_2 e cs
example : tests check_d3f8e51faa1d_2 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第二十四条（节选）　鼓励公共机构和企事业单位、住宅小区的专用停车场在满足本单位、业主停车需求的前提下，错时向社会开放，提供经营性停车服务。
政策表述与事项
-/
def check_9fa9361329b2_24 : Rule := ⟨"", [.encourage], .none, "公共机构和企事业单位、住宅小区的专用停车场在满足本单位、业主停车需求的前提下，错时向社会开放，提供经营性停车服务"⟩
theorem rule_9fa9361329b2_24 (e : Evidence) (cs : List Claim) :
    review check_9fa9361329b2_24 e cs = .matchesText ↔ applies check_9fa9361329b2_24 e cs :=
  matches_iff check_9fa9361329b2_24 e cs
example : tests check_9fa9361329b2_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第十八条（节选）　鼓励畲族乡、村开设传习所，为村民传授畲语、畲歌等畲族文化。
政策表述与事项
-/
def check_d8a11a7b0d59_18 : Rule := ⟨"", [.encourage], .none, "畲族乡、村开设传习所，为村民传授畲语、畲歌等畲族文化"⟩
theorem rule_d8a11a7b0d59_18 (e : Evidence) (cs : List Claim) :
    review check_d8a11a7b0d59_18 e cs = .matchesText ↔ applies check_d8a11a7b0d59_18 e cs :=
  matches_iff check_d8a11a7b0d59_18 e cs
example : tests check_d8a11a7b0d59_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第十九条（节选）　倡导畲族公民在参加重要会议和畲族节庆活动时穿戴畲族服饰。
政策表述与事项
-/
def check_d8a11a7b0d59_19 : Rule := ⟨"", [.advocate], .none, "畲族公民在参加重要会议和畲族节庆活动时穿戴畲族服饰"⟩
theorem rule_d8a11a7b0d59_19 (e : Evidence) (cs : List Claim) :
    review check_d8a11a7b0d59_19 e cs = .matchesText ↔ applies check_d8a11a7b0d59_19 e cs :=
  matches_iff check_d8a11a7b0d59_19 e cs
example : tests check_d8a11a7b0d59_19 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第十七条（节选）　鼓励商会、行业协会等社会组织为企业提供合规指导，收集企业合理利益诉求并向有关部门反映，参与涉企矛盾纠纷化解工作。
政策表述与事项
-/
def check_cc412dd96e5b_17 : Rule := ⟨"", [.encourage], .none, "商会、行业协会等社会组织为企业提供合规指导，收集企业合理利益诉求并向有关部门反映，参与涉企矛盾纠纷化解工作"⟩
theorem rule_cc412dd96e5b_17 (e : Evidence) (cs : List Claim) :
    review check_cc412dd96e5b_17 e cs = .matchesText ↔ applies check_cc412dd96e5b_17 e cs :=
  matches_iff check_cc412dd96e5b_17 e cs
example : tests check_cc412dd96e5b_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十一条（节选）　鼓励利用红色文化遗存举办陈列、展览，开展形式多样的社会教育和服务活动。
政策表述与事项
-/
def check_1ba834c66766_21 : Rule := ⟨"", [.encourage], .none, "利用红色文化遗存举办陈列、展览，开展形式多样的社会教育和服务活动"⟩
theorem rule_1ba834c66766_21 (e : Evidence) (cs : List Claim) :
    review check_1ba834c66766_21 e cs = .matchesText ↔ applies check_1ba834c66766_21 e cs :=
  matches_iff check_1ba834c66766_21 e cs
example : tests check_1ba834c66766_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十四条（节选）　鼓励和支持社会资本参与红色文化遗存的保护与利用，投资建设红色文化遗存保护设施，打造红色文化多元传播平台，培育、设计和推出红色文化旅游景区、线路和产品，推进红色文化与乡村振兴融合发展。
政策表述与事项
-/
def check_1ba834c66766_24 : Rule := ⟨"", [.encourage, .support], .none, "社会资本参与红色文化遗存的保护与利用，投资建设红色文化遗存保护设施，打造红色文化多元传播平台，培育、设计和推出红色文化旅游景区、线路和产品，推进红色文化与乡村振兴融合发展"⟩
theorem rule_1ba834c66766_24 (e : Evidence) (cs : List Claim) :
    review check_1ba834c66766_24 e cs = .matchesText ↔ applies check_1ba834c66766_24 e cs :=
  matches_iff check_1ba834c66766_24 e cs
example : tests check_1ba834c66766_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
