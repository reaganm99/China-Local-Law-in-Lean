import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第十条（节选）　鼓励和支持各类行业协会商会参与长江三角洲等区域行业协会商会联盟或者产业联盟，积极开展招商推介、调研交流等招商引资、招才引智工作。
政策表述与事项
-/
def check_8c9207a71c16_10 : Rule := ⟨"", [.encourage, .support], .none, "各类行业协会商会参与长江三角洲等区域行业协会商会联盟或者产业联盟，积极开展招商推介、调研交流等招商引资、招才引智工作"⟩
theorem rule_8c9207a71c16_10 (e : Evidence) (cs : List Claim) :
    review check_8c9207a71c16_10 e cs = .matchesText ↔ applies check_8c9207a71c16_10 e cs :=
  matches_iff check_8c9207a71c16_10 e cs
example : tests check_8c9207a71c16_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第十八条（节选）　鼓励并支持中小企业参与政府采购和招标投标，按照有关规定为中小企业预留采购份额。
政策表述与事项
-/
def check_8c9207a71c16_18 : Rule := ⟨"", [.encourage, .support], .none, "中小企业参与政府采购和招标投标，按照有关规定为中小企业预留采购份额"⟩
theorem rule_8c9207a71c16_18 (e : Evidence) (cs : List Claim) :
    review check_8c9207a71c16_18 e cs = .matchesText ↔ applies check_8c9207a71c16_18 e cs :=
  matches_iff check_8c9207a71c16_18 e cs
example : tests check_8c9207a71c16_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第二十八条（节选）　鼓励市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用。
政策表述与事项
-/
def check_8c9207a71c16_28 : Rule := ⟨"", [.encourage], .none, "市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用"⟩
theorem rule_8c9207a71c16_28 (e : Evidence) (cs : List Claim) :
    review check_8c9207a71c16_28 e cs = .matchesText ↔ applies check_8c9207a71c16_28 e cs :=
  matches_iff check_8c9207a71c16_28 e cs
example : tests check_8c9207a71c16_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第三十条（节选）　支持司法机关全面依法平等保护市场主体合法权益，依法慎用羁押性强制措施，尽量减少对市场主体生产经营的不当影响。
政策表述与事项
-/
def check_8c9207a71c16_30 : Rule := ⟨"", [.support], .none, "司法机关全面依法平等保护市场主体合法权益，依法慎用羁押性强制措施，尽量减少对市场主体生产经营的不当影响"⟩
theorem rule_8c9207a71c16_30 (e : Evidence) (cs : List Claim) :
    review check_8c9207a71c16_30 e cs = .matchesText ↔ applies check_8c9207a71c16_30 e cs :=
  matches_iff check_8c9207a71c16_30 e cs
example : tests check_8c9207a71c16_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第十二条（节选）　鼓励和支持黄山传统名茶生产经营者开展品牌建设，将涉及黄山传统名茶知识产权的传统技艺、生产工具、艺术表现形式等申请专利、注册商标和著作权登记。
政策表述与事项
-/
def check_804c3d8efeb6_12 : Rule := ⟨"", [.encourage, .support], .none, "黄山传统名茶生产经营者开展品牌建设，将涉及黄山传统名茶知识产权的传统技艺、生产工具、艺术表现形式等申请专利、注册商标和著作权登记"⟩
theorem rule_804c3d8efeb6_12 (e : Evidence) (cs : List Claim) :
    review check_804c3d8efeb6_12 e cs = .matchesText ↔ applies check_804c3d8efeb6_12 e cs :=
  matches_iff check_804c3d8efeb6_12 e cs
example : tests check_804c3d8efeb6_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第十四条（节选）　鼓励家庭按照实际需要采购食品，采用适当方式加工、储存，减少食品浪费。
政策表述与事项
-/
def check_68630ddc37b0_14 : Rule := ⟨"", [.encourage], .none, "家庭按照实际需要采购食品，采用适当方式加工、储存，减少食品浪费"⟩
theorem rule_68630ddc37b0_14 (e : Evidence) (cs : List Claim) :
    review check_68630ddc37b0_14 e cs = .matchesText ↔ applies check_68630ddc37b0_14 e cs :=
  matches_iff check_68630ddc37b0_14 e cs
example : tests check_68630ddc37b0_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第十五条（节选）　鼓励单位食堂实行自助点餐、计量收费，多供应小份食品，方便用餐人员适量选取。
政策表述与事项
-/
def check_68630ddc37b0_15 : Rule := ⟨"", [.encourage], .none, "单位食堂实行自助点餐、计量收费，多供应小份食品，方便用餐人员适量选取"⟩
theorem rule_68630ddc37b0_15 (e : Evidence) (cs : List Claim) :
    review check_68630ddc37b0_15 e cs = .matchesText ↔ applies check_68630ddc37b0_15 e cs :=
  matches_iff check_68630ddc37b0_15 e cs
example : tests check_68630ddc37b0_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第十八条（节选）　鼓励村民委员会、居民委员会在村规民约、居民公约中规定制止餐饮浪费行为的内容，加强宣传教育，培养节约习惯。
政策表述与事项
-/
def check_68630ddc37b0_18 : Rule := ⟨"", [.encourage], .none, "村民委员会、居民委员会在村规民约、居民公约中规定制止餐饮浪费行为的内容，加强宣传教育，培养节约习惯"⟩
theorem rule_68630ddc37b0_18 (e : Evidence) (cs : List Claim) :
    review check_68630ddc37b0_18 e cs = .matchesText ↔ applies check_68630ddc37b0_18 e cs :=
  matches_iff check_68630ddc37b0_18 e cs
example : tests check_68630ddc37b0_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第五条（节选）　鼓励和支持公民、法人和其他组织依法开展非物质文化遗产保护的交流与合作活动，以多种方式参与非物质文化遗产保护工作。
政策表述与事项
-/
def check_d51081f77de1_5 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法开展非物质文化遗产保护的交流与合作活动，以多种方式参与非物质文化遗产保护工作"⟩
theorem rule_d51081f77de1_5 (e : Evidence) (cs : List Claim) :
    review check_d51081f77de1_5 e cs = .matchesText ↔ applies check_d51081f77de1_5 e cs :=
  matches_iff check_d51081f77de1_5 e cs
example : tests check_d51081f77de1_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第六条（节选）　鼓励支持报刊、广播、电视、互联网等媒体设立非物质文化遗产专栏、专题，推出体现非物质文化遗产内容的纪录片、宣传片、公益广告等，普及非物质文化遗产知识。
政策表述与事项
-/
def check_d51081f77de1_6 : Rule := ⟨"", [.encourage, .support], .none, "报刊、广播、电视、互联网等媒体设立非物质文化遗产专栏、专题，推出体现非物质文化遗产内容的纪录片、宣传片、公益广告等，普及非物质文化遗产知识"⟩
theorem rule_d51081f77de1_6 (e : Evidence) (cs : List Claim) :
    review check_d51081f77de1_6 e cs = .matchesText ↔ applies check_d51081f77de1_6 e cs :=
  matches_iff check_d51081f77de1_6 e cs
example : tests check_d51081f77de1_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第八条（节选）　鼓励公民、法人和其他组织向市、县（区）人民政府文化和旅游主管部门以及政府设立的公共文化机构捐赠非物质文化遗产实物、资料，提供非物质文化遗产线索。
政策表述与事项
-/
def check_d51081f77de1_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织向市、县（区）人民政府文化和旅游主管部门以及政府设立的公共文化机构捐赠非物质文化遗产实物、资料，提供非物质文化遗产线索"⟩
theorem rule_d51081f77de1_8 (e : Evidence) (cs : List Claim) :
    review check_d51081f77de1_8 e cs = .matchesText ↔ applies check_d51081f77de1_8 e cs :=
  matches_iff check_d51081f77de1_8 e cs
example : tests check_d51081f77de1_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第八条（节选）　鼓励、支持和引导公民、法人和其他组织以捐赠、资助等形式，参与徽州文书档案保护工作。
政策表述与事项
-/
def check_29a86f92f04e_8 : Rule := ⟨"", [.encourage, .support, .guide], .none, "公民、法人和其他组织以捐赠、资助等形式，参与徽州文书档案保护工作"⟩
theorem rule_29a86f92f04e_8 (e : Evidence) (cs : List Claim) :
    review check_29a86f92f04e_8 e cs = .matchesText ↔ applies check_29a86f92f04e_8 e cs :=
  matches_iff check_29a86f92f04e_8 e cs
example : tests check_29a86f92f04e_8 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第六条（节选）　支持民宿行业协会发挥行业自律和专业服务功能，制定服务规范，参与民宿等级评定，为会员提供信息咨询、产品推广、培训交流、争议协调等服务，维护会员合法权益。
政策表述与事项
-/
def check_2b9aee0fd7bf_6 : Rule := ⟨"", [.support], .none, "民宿行业协会发挥行业自律和专业服务功能，制定服务规范，参与民宿等级评定，为会员提供信息咨询、产品推广、培训交流、争议协调等服务，维护会员合法权益"⟩
theorem rule_2b9aee0fd7bf_6 (e : Evidence) (cs : List Claim) :
    review check_2b9aee0fd7bf_6 e cs = .matchesText ↔ applies check_2b9aee0fd7bf_6 e cs :=
  matches_iff check_2b9aee0fd7bf_6 e cs
example : tests check_2b9aee0fd7bf_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第三十条（节选）　鼓励民宿经营者投保公众责任险、火灾事故险、雇佣人员人身意外伤害险、财产险、食品安全责任险等商业保险，防范经营风险。
政策表述与事项
-/
def check_2b9aee0fd7bf_30 : Rule := ⟨"", [.encourage], .none, "民宿经营者投保公众责任险、火灾事故险、雇佣人员人身意外伤害险、财产险、食品安全责任险等商业保险，防范经营风险"⟩
theorem rule_2b9aee0fd7bf_30 (e : Evidence) (cs : List Claim) :
    review check_2b9aee0fd7bf_30 e cs = .matchesText ↔ applies check_2b9aee0fd7bf_30 e cs :=
  matches_iff check_2b9aee0fd7bf_30 e cs
example : tests check_2b9aee0fd7bf_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
