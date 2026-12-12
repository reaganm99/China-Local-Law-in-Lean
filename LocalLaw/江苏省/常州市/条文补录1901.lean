import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十八条（节选）　鼓励三星村遗址文化与乡村文化相融合，开发研学旅游、体验旅游、休闲旅游等项目，培育具有三星村遗址历史文化特色的文旅品牌。
政策表述与事项
-/
def check_2b711e4313dd_28 : Rule := ⟨"", [.encourage], .none, "三星村遗址文化与乡村文化相融合，开发研学旅游、体验旅游、休闲旅游等项目，培育具有三星村遗址历史文化特色的文旅品牌"⟩
theorem rule_2b711e4313dd_28 (e : Evidence) (cs : List Claim) :
    review check_2b711e4313dd_28 e cs = .matchesText ↔ applies check_2b711e4313dd_28 e cs :=
  matches_iff check_2b711e4313dd_28 e cs
example : tests check_2b711e4313dd_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十四条（节选）　支持金融机构优化创新绿色信贷、绿色保险、绿色金融债券等产品和服务，发挥服务实体经济、推动绿色低碳转型功能，降低经营主体绿色低碳发展的融资成本。
政策表述与事项
-/
def check_1b1079f1390b_44 : Rule := ⟨"", [.support], .none, "金融机构优化创新绿色信贷、绿色保险、绿色金融债券等产品和服务，发挥服务实体经济、推动绿色低碳转型功能，降低经营主体绿色低碳发展的融资成本"⟩
theorem rule_1b1079f1390b_44 (e : Evidence) (cs : List Claim) :
    review check_1b1079f1390b_44 e cs = .matchesText ↔ applies check_1b1079f1390b_44 e cs :=
  matches_iff check_1b1079f1390b_44 e cs
example : tests check_1b1079f1390b_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十九条（节选）　支持经营主体建立健全环境社会治理体系，开展环境社会治理实践，提升社会形象和声誉。
政策表述与事项
-/
def check_1b1079f1390b_49 : Rule := ⟨"", [.support], .none, "经营主体建立健全环境社会治理体系，开展环境社会治理实践，提升社会形象和声誉"⟩
theorem rule_1b1079f1390b_49 (e : Evidence) (cs : List Claim) :
    review check_1b1079f1390b_49 e cs = .matchesText ↔ applies check_1b1079f1390b_49 e cs :=
  matches_iff check_1b1079f1390b_49 e cs
example : tests check_1b1079f1390b_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第九条（节选）　鼓励组建和发展智能制造相关行业协会和产业联盟，加强行业自律，促进有序发展；
政策表述与事项
-/
def check_d736eb92c986_9 : Rule := ⟨"", [.encourage], .none, "组建和发展智能制造相关行业协会和产业联盟，加强行业自律，促进有序发展"⟩
theorem rule_d736eb92c986_9 (e : Evidence) (cs : List Claim) :
    review check_d736eb92c986_9 e cs = .matchesText ↔ applies check_d736eb92c986_9 e cs :=
  matches_iff check_d736eb92c986_9 e cs
example : tests check_d736eb92c986_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十五条（节选）　鼓励和支持智能制造首台（套）重大技术装备、首批次新材料、首版次软件的推广应用，促进智能制造创新成果的规模化应用。
政策表述与事项
-/
def check_d736eb92c986_15 : Rule := ⟨"", [.encourage, .support], .none, "智能制造首台（套）重大技术装备、首批次新材料、首版次软件的推广应用，促进智能制造创新成果的规模化应用"⟩
theorem rule_d736eb92c986_15 (e : Evidence) (cs : List Claim) :
    review check_d736eb92c986_15 e cs = .matchesText ↔ applies check_d736eb92c986_15 e cs :=
  matches_iff check_d736eb92c986_15 e cs
example : tests check_d736eb92c986_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十条（节选）　鼓励和支持企业自主开展智能制造能力评估，精准开展智能化改造。
政策表述与事项
-/
def check_d736eb92c986_20 : Rule := ⟨"", [.encourage, .support], .none, "企业自主开展智能制造能力评估，精准开展智能化改造"⟩
theorem rule_d736eb92c986_20 (e : Evidence) (cs : List Claim) :
    review check_d736eb92c986_20 e cs = .matchesText ↔ applies check_d736eb92c986_20 e cs :=
  matches_iff check_d736eb92c986_20 e cs
example : tests check_d736eb92c986_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十四条（节选）　引导本地龙头企业、服务商、产业园区共同建设集场景推广、生态集聚、人才培养、深度服务等功能的数字化转型促进中心，组织开展经验交流、供需对接等活动。
政策表述与事项
-/
def check_d736eb92c986_24 : Rule := ⟨"", [.guide], .none, "本地龙头企业、服务商、产业园区共同建设集场景推广、生态集聚、人才培养、深度服务等功能的数字化转型促进中心，组织开展经验交流、供需对接等活动"⟩
theorem rule_d736eb92c986_24 (e : Evidence) (cs : List Claim) :
    review check_d736eb92c986_24 e cs = .matchesText ↔ applies check_d736eb92c986_24 e cs :=
  matches_iff check_d736eb92c986_24 e cs
example : tests check_d736eb92c986_24 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第四十二条（节选）　支持和引导企业建立、完善知识产权管理制度，提高知识产权保护意识和能力。
政策表述与事项
-/
def check_d736eb92c986_42 : Rule := ⟨"", [.support, .guide], .none, "企业建立、完善知识产权管理制度，提高知识产权保护意识和能力"⟩
theorem rule_d736eb92c986_42 (e : Evidence) (cs : List Claim) :
    review check_d736eb92c986_42 e cs = .matchesText ↔ applies check_d736eb92c986_42 e cs :=
  matches_iff check_d736eb92c986_42 e cs
example : tests check_d736eb92c986_42 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第三十四条（节选）　本市鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于儿童健康成长的社会活动和服务。
政策表述与事项
-/
def check_d3c245e3de8e_34 : Rule := ⟨"本市", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于儿童健康成长的社会活动和服务"⟩
theorem rule_d3c245e3de8e_34 (e : Evidence) (cs : List Claim) :
    review check_d3c245e3de8e_34 e cs = .matchesText ↔ applies check_d3c245e3de8e_34 e cs :=
  matches_iff check_d3c245e3de8e_34 e cs
example : tests check_d3c245e3de8e_34 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第八条（节选）　支持公交智能化建设，推广新技术、新能源、新装备，加强公共汽车客运与其他交通方式、城市道路交通管理系统的信息共享和资源整合。
政策表述与事项
-/
def check_f610e5a9c0ba_8 : Rule := ⟨"", [.support], .none, "公交智能化建设，推广新技术、新能源、新装备，加强公共汽车客运与其他交通方式、城市道路交通管理系统的信息共享和资源整合"⟩
theorem rule_f610e5a9c0ba_8 (e : Evidence) (cs : List Claim) :
    review check_f610e5a9c0ba_8 e cs = .matchesText ↔ applies check_f610e5a9c0ba_8 e cs :=
  matches_iff check_f610e5a9c0ba_8 e cs
example : tests check_f610e5a9c0ba_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第十三条（节选）　鼓励父母或者其他监护人投保人身意外伤害相关保险，分担未成年人参加劳动活动的意外风险。
政策表述与事项
-/
def check_7164a3c0e01f_13 : Rule := ⟨"", [.encourage], .none, "父母或者其他监护人投保人身意外伤害相关保险，分担未成年人参加劳动活动的意外风险"⟩
theorem rule_7164a3c0e01f_13 (e : Evidence) (cs : List Claim) :
    review check_7164a3c0e01f_13 e cs = .matchesText ↔ applies check_7164a3c0e01f_13 e cs :=
  matches_iff check_7164a3c0e01f_13 e cs
example : tests check_7164a3c0e01f_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十条（节选）　鼓励和支持农业、工业、科技、文化等领域相关行业协会建立学校、家庭与会员之间的合作机制，并为会员开展劳动教育工作提供咨询指导服务。
政策表述与事项
-/
def check_7164a3c0e01f_30 : Rule := ⟨"", [.encourage, .support], .none, "农业、工业、科技、文化等领域相关行业协会建立学校、家庭与会员之间的合作机制，并为会员开展劳动教育工作提供咨询指导服务"⟩
theorem rule_7164a3c0e01f_30 (e : Evidence) (cs : List Claim) :
    review check_7164a3c0e01f_30 e cs = .matchesText ↔ applies check_7164a3c0e01f_30 e cs :=
  matches_iff check_7164a3c0e01f_30 e cs
example : tests check_7164a3c0e01f_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十三条（节选）　鼓励和支持具备条件的企业事业单位、社会组织和个人建立劳动教育实践基地，为学校或者学生提供劳动教育服务。
政策表述与资格
-/
def check_7164a3c0e01f_33 : Rule := ⟨"", [.encourage, .support], .qualification "具备条件的", "企业事业单位、社会组织和个人建立劳动教育实践基地，为学校或者学生提供劳动教育服务"⟩
theorem rule_7164a3c0e01f_33 (e : Evidence) (cs : List Claim) :
    review check_7164a3c0e01f_33 e cs = .matchesText ↔ applies check_7164a3c0e01f_33 e cs :=
  matches_iff check_7164a3c0e01f_33 e cs
example : tests check_7164a3c0e01f_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十五条（节选）　鼓励企业事业单位与职业院校、普通高等学校进行校企合作，提供劳动教育实习实训岗位。
政策表述与事项
-/
def check_7164a3c0e01f_35 : Rule := ⟨"", [.encourage], .none, "企业事业单位与职业院校、普通高等学校进行校企合作，提供劳动教育实习实训岗位"⟩
theorem rule_7164a3c0e01f_35 (e : Evidence) (cs : List Claim) :
    review check_7164a3c0e01f_35 e cs = .matchesText ↔ applies check_7164a3c0e01f_35 e cs :=
  matches_iff check_7164a3c0e01f_35 e cs
example : tests check_7164a3c0e01f_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第六条（节选）　鼓励、支持地下管线科学技术研究和创新，推广应用新技术、新工艺、新材料、新设备，推进地下管线信息化建设，提高地下管线集约利用与数字化、可视化、智能化管理水平。
政策表述与事项
-/
def check_365cc74902ec_6 : Rule := ⟨"", [.encourage, .support], .none, "地下管线科学技术研究和创新，推广应用新技术、新工艺、新材料、新设备，推进地下管线信息化建设，提高地下管线集约利用与数字化、可视化、智能化管理水平"⟩
theorem rule_365cc74902ec_6 (e : Evidence) (cs : List Claim) :
    review check_365cc74902ec_6 e cs = .matchesText ↔ applies check_365cc74902ec_6 e cs :=
  matches_iff check_365cc74902ec_6 e cs
example : tests check_365cc74902ec_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第九条（节选）　鼓励和支持企业事业单位以及其他组织和个人以投资、捐赠、捐助、志愿服务等方式，参与居家养老服务工作。
政策表述与事项
-/
def check_6849e1409f67_9 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位以及其他组织和个人以投资、捐赠、捐助、志愿服务等方式，参与居家养老服务工作"⟩
theorem rule_6849e1409f67_9 (e : Evidence) (cs : List Claim) :
    review check_6849e1409f67_9 e cs = .matchesText ↔ applies check_6849e1409f67_9 e cs :=
  matches_iff check_6849e1409f67_9 e cs
example : tests check_6849e1409f67_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第十条（节选）　引导建立和发展居家养老服务行业协会。
政策表述与事项
-/
def check_6849e1409f67_10 : Rule := ⟨"", [.guide], .none, "建立和发展居家养老服务行业协会"⟩
theorem rule_6849e1409f67_10 (e : Evidence) (cs : List Claim) :
    review check_6849e1409f67_10 e cs = .matchesText ↔ applies check_6849e1409f67_10 e cs :=
  matches_iff check_6849e1409f67_10 e cs
example : tests check_6849e1409f67_10 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三十二条（节选）　鼓励和支持居民制定家庭应急计划，安装独立式火灾探测报警器，配置自救呼吸器、救援哨、疏散用手电筒等逃生疏散设施器材。
政策表述与事项
-/
def check_245a87d91a38_32 : Rule := ⟨"", [.encourage, .support], .none, "居民制定家庭应急计划，安装独立式火灾探测报警器，配置自救呼吸器、救援哨、疏散用手电筒等逃生疏散设施器材"⟩
theorem rule_245a87d91a38_32 (e : Evidence) (cs : List Claim) :
    review check_245a87d91a38_32 e cs = .matchesText ↔ applies check_245a87d91a38_32 e cs :=
  matches_iff check_245a87d91a38_32 e cs
example : tests check_245a87d91a38_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三十六条（节选）　鼓励和支持居民住宅区运用人工智能、大数据、物联网等现代信息技术，对消防安全情况进行实时监测、风险预警和安全管理。
政策表述与事项
-/
def check_245a87d91a38_36 : Rule := ⟨"", [.encourage, .support], .none, "居民住宅区运用人工智能、大数据、物联网等现代信息技术，对消防安全情况进行实时监测、风险预警和安全管理"⟩
theorem rule_245a87d91a38_36 (e : Evidence) (cs : List Claim) :
    review check_245a87d91a38_36 e cs = .matchesText ↔ applies check_245a87d91a38_36 e cs :=
  matches_iff check_245a87d91a38_36 e cs
example : tests check_245a87d91a38_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十四条（节选）　鼓励国家机关、企业事业单位和其他组织利用本单位场所、设施设立学雷锋志愿服务站、爱心服务点等，为需要帮助的人员提供便利服务。
政策表述与事项
-/
def check_7972025b1b45_14 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位和其他组织利用本单位场所、设施设立学雷锋志愿服务站、爱心服务点等，为需要帮助的人员提供便利服务"⟩
theorem rule_7972025b1b45_14 (e : Evidence) (cs : List Claim) :
    review check_7972025b1b45_14 e cs = .matchesText ↔ applies check_7972025b1b45_14 e cs :=
  matches_iff check_7972025b1b45_14 e cs
example : tests check_7972025b1b45_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第十五条（节选）　鼓励组建新能源产业链上下游企业共同体、联合体，开展协同设计、协同制造、协同供应和协同运营。
政策表述与事项
-/
def check_5e1a84009411_15 : Rule := ⟨"", [.encourage], .none, "组建新能源产业链上下游企业共同体、联合体，开展协同设计、协同制造、协同供应和协同运营"⟩
theorem rule_5e1a84009411_15 (e : Evidence) (cs : List Claim) :
    review check_5e1a84009411_15 e cs = .matchesText ↔ applies check_5e1a84009411_15 e cs :=
  matches_iff check_5e1a84009411_15 e cs
example : tests check_5e1a84009411_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十三条（节选）　鼓励工业企业、工业园区发展分布式光伏等新能源项目，推进工业绿色微电网、源网荷储一体化、新能源直供电等模式创新。
政策表述与事项
-/
def check_5e1a84009411_33 : Rule := ⟨"", [.encourage], .none, "工业企业、工业园区发展分布式光伏等新能源项目，推进工业绿色微电网、源网荷储一体化、新能源直供电等模式创新"⟩
theorem rule_5e1a84009411_33 (e : Evidence) (cs : List Claim) :
    review check_5e1a84009411_33 e cs = .matchesText ↔ applies check_5e1a84009411_33 e cs :=
  matches_iff check_5e1a84009411_33 e cs
example : tests check_5e1a84009411_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十六条（节选）　本市支持和鼓励氢能的开发应用，统筹建设氢能基础设施，推进氢能供给体系建设，推动氢能在交通运输、储能、工业等领域多元化应用。
政策表述与事项
-/
def check_5e1a84009411_36 : Rule := ⟨"本市", [.support, .encourage], .none, "氢能的开发应用，统筹建设氢能基础设施，推进氢能供给体系建设，推动氢能在交通运输、储能、工业等领域多元化应用"⟩
theorem rule_5e1a84009411_36 (e : Evidence) (cs : List Claim) :
    review check_5e1a84009411_36 e cs = .matchesText ↔ applies check_5e1a84009411_36 e cs :=
  matches_iff check_5e1a84009411_36 e cs
example : tests check_5e1a84009411_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十四条（节选）　鼓励和支持依托中国大运河（常州段）文化资源，整合相关水系及沿线遗产、遗存资源，建设大运河生态人文景观廊道，打造大运河文化旅游精品。
政策表述与事项
-/
def check_e3a47bcb1548_14 : Rule := ⟨"", [.encourage, .support], .none, "依托中国大运河（常州段）文化资源，整合相关水系及沿线遗产、遗存资源，建设大运河生态人文景观廊道，打造大运河文化旅游精品"⟩
theorem rule_e3a47bcb1548_14 (e : Evidence) (cs : List Claim) :
    review check_e3a47bcb1548_14 e cs = .matchesText ↔ applies check_e3a47bcb1548_14 e cs :=
  matches_iff check_e3a47bcb1548_14 e cs
example : tests check_e3a47bcb1548_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十九条（节选）　鼓励和支持发挥公园、广场等城市绿地的休闲功能，拓展城市休闲旅游空间。
政策表述与事项
-/
def check_e3a47bcb1548_19 : Rule := ⟨"", [.encourage, .support], .none, "发挥公园、广场等城市绿地的休闲功能，拓展城市休闲旅游空间"⟩
theorem rule_e3a47bcb1548_19 (e : Evidence) (cs : List Claim) :
    review check_e3a47bcb1548_19 e cs = .matchesText ↔ applies check_e3a47bcb1548_19 e cs :=
  matches_iff check_e3a47bcb1548_19 e cs
example : tests check_e3a47bcb1548_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十一条（节选）　鼓励和支持依托大型会议、博览交易、文艺演出、体育赛事、科技交流、文化节庆等活动，打造特色会展旅游产品，促进会展旅游产业发展。
政策表述与事项
-/
def check_e3a47bcb1548_21 : Rule := ⟨"", [.encourage, .support], .none, "依托大型会议、博览交易、文艺演出、体育赛事、科技交流、文化节庆等活动，打造特色会展旅游产品，促进会展旅游产业发展"⟩
theorem rule_e3a47bcb1548_21 (e : Evidence) (cs : List Claim) :
    review check_e3a47bcb1548_21 e cs = .matchesText ↔ applies check_e3a47bcb1548_21 e cs :=
  matches_iff check_e3a47bcb1548_21 e cs
example : tests check_e3a47bcb1548_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十二条（节选）　鼓励和支持发展夜间旅游经济，积极利用夜间景观、商业设施、剧院剧场、特色餐饮、主题公园等优势要素，建设夜间文化旅游消费集聚区，创新开发夜间旅游产品，培育夜间经济品牌。
政策表述与事项
-/
def check_e3a47bcb1548_22 : Rule := ⟨"", [.encourage, .support], .none, "发展夜间旅游经济，积极利用夜间景观、商业设施、剧院剧场、特色餐饮、主题公园等优势要素，建设夜间文化旅游消费集聚区，创新开发夜间旅游产品，培育夜间经济品牌"⟩
theorem rule_e3a47bcb1548_22 (e : Evidence) (cs : List Claim) :
    review check_e3a47bcb1548_22 e cs = .matchesText ↔ applies check_e3a47bcb1548_22 e cs :=
  matches_iff check_e3a47bcb1548_22 e cs
example : tests check_e3a47bcb1548_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十三条（节选）　鼓励和支持旅行社创新产品业态和经营模式，推出品质化、定制化、个性化产品和服务，实行线上线下融合发展。
政策表述与事项
-/
def check_e3a47bcb1548_23 : Rule := ⟨"", [.encourage, .support], .none, "旅行社创新产品业态和经营模式，推出品质化、定制化、个性化产品和服务，实行线上线下融合发展"⟩
theorem rule_e3a47bcb1548_23 (e : Evidence) (cs : List Claim) :
    review check_e3a47bcb1548_23 e cs = .matchesText ↔ applies check_e3a47bcb1548_23 e cs :=
  matches_iff check_e3a47bcb1548_23 e cs
example : tests check_e3a47bcb1548_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十五条（节选）　鼓励依法开办文化主题酒店、康养度假酒店、青年旅舍、旅游民宿等住宿接待设施，经营汽车自驾营地、房车基地、露营基地等基础服务设施，开发特色旅游住宿项目。
政策表述与事项
-/
def check_e3a47bcb1548_25 : Rule := ⟨"", [.encourage], .none, "依法开办文化主题酒店、康养度假酒店、青年旅舍、旅游民宿等住宿接待设施，经营汽车自驾营地、房车基地、露营基地等基础服务设施，开发特色旅游住宿项目"⟩
theorem rule_e3a47bcb1548_25 (e : Evidence) (cs : List Claim) :
    review check_e3a47bcb1548_25 e cs = .matchesText ↔ applies check_e3a47bcb1548_25 e cs :=
  matches_iff check_e3a47bcb1548_25 e cs
example : tests check_e3a47bcb1548_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第十八条（节选）　支持高等学校、科研机构、企业和其他社会组织牵头或者参与国际标准、国家标准、行业标准、地方标准和团体标准的起草和修订，推动科技创新成果形成相关技术标准。
政策表述与事项
-/
def check_b13862ed2e0b_18 : Rule := ⟨"", [.support], .none, "高等学校、科研机构、企业和其他社会组织牵头或者参与国际标准、国家标准、行业标准、地方标准和团体标准的起草和修订，推动科技创新成果形成相关技术标准"⟩
theorem rule_b13862ed2e0b_18 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_18 e cs = .matchesText ↔ applies check_b13862ed2e0b_18 e cs :=
  matches_iff check_b13862ed2e0b_18 e cs
example : tests check_b13862ed2e0b_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二十七条（节选）　本市引导科技型企业依法发行类别股，保障投资者、创新创业者参与决策管理的权利。
政策表述与事项
-/
def check_b13862ed2e0b_27 : Rule := ⟨"本市", [.guide], .none, "科技型企业依法发行类别股，保障投资者、创新创业者参与决策管理的权利"⟩
theorem rule_b13862ed2e0b_27 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_27 e cs = .matchesText ↔ applies check_b13862ed2e0b_27 e cs :=
  matches_iff check_b13862ed2e0b_27 e cs
example : tests check_b13862ed2e0b_27 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十一条（节选）　支持企业推进研发机构建设，开展关键核心技术研发。
政策表述与事项
-/
def check_b13862ed2e0b_31 : Rule := ⟨"", [.support], .none, "企业推进研发机构建设，开展关键核心技术研发"⟩
theorem rule_b13862ed2e0b_31 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_31 e cs = .matchesText ↔ applies check_b13862ed2e0b_31 e cs :=
  matches_iff check_b13862ed2e0b_31 e cs
example : tests check_b13862ed2e0b_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十三条（节选）　本市支持企业、高等学校、科研机构联合设立科技创新联合体，共同承担重大科技项目，协同推进研究开发与科技成果转化。
政策表述与事项
-/
def check_b13862ed2e0b_33 : Rule := ⟨"本市", [.support], .none, "企业、高等学校、科研机构联合设立科技创新联合体，共同承担重大科技项目，协同推进研究开发与科技成果转化"⟩
theorem rule_b13862ed2e0b_33 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_33 e cs = .matchesText ↔ applies check_b13862ed2e0b_33 e cs :=
  matches_iff check_b13862ed2e0b_33 e cs
example : tests check_b13862ed2e0b_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十六条（节选）　支持高等学校和科研机构设置专职从事技术转移工作的创新型岗位，对做出突出贡献的技术转移人员给予激励。
政策表述与事项
-/
def check_b13862ed2e0b_36 : Rule := ⟨"", [.support], .none, "高等学校和科研机构设置专职从事技术转移工作的创新型岗位，对做出突出贡献的技术转移人员给予激励"⟩
theorem rule_b13862ed2e0b_36 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_36 e cs = .matchesText ↔ applies check_b13862ed2e0b_36 e cs :=
  matches_iff check_b13862ed2e0b_36 e cs
example : tests check_b13862ed2e0b_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十七条（节选）　支持高等学校围绕本市产业发展需求，加强学科建设，促进交叉学科发展，持续深化产才融合，提高科技人才培养质量。
政策表述与事项
-/
def check_b13862ed2e0b_37 : Rule := ⟨"", [.support], .none, "高等学校围绕本市产业发展需求，加强学科建设，促进交叉学科发展，持续深化产才融合，提高科技人才培养质量"⟩
theorem rule_b13862ed2e0b_37 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_37 e cs = .matchesText ↔ applies check_b13862ed2e0b_37 e cs :=
  matches_iff check_b13862ed2e0b_37 e cs
example : tests check_b13862ed2e0b_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十条（节选）　鼓励国有企业、高等学校、科研机构等按照国家和省有关规定合理确定薪酬，实行年薪制、协议工资制、项目工资制等分配方式，或者采取股权、期权、分红等方式激励科技创新人才。
政策表述与事项
-/
def check_b13862ed2e0b_40 : Rule := ⟨"", [.encourage], .none, "国有企业、高等学校、科研机构等按照国家和省有关规定合理确定薪酬，实行年薪制、协议工资制、项目工资制等分配方式，或者采取股权、期权、分红等方式激励科技创新人才"⟩
theorem rule_b13862ed2e0b_40 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_40 e cs = .matchesText ↔ applies check_b13862ed2e0b_40 e cs :=
  matches_iff check_b13862ed2e0b_40 e cs
example : tests check_b13862ed2e0b_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十六条（节选）　鼓励在科技资源富集地区建设科创飞地等创新创业平台，吸引和培育科技型企业，为本市引入创新资源和要素。
政策表述与事项
-/
def check_b13862ed2e0b_46 : Rule := ⟨"", [.encourage], .none, "在科技资源富集地区建设科创飞地等创新创业平台，吸引和培育科技型企业，为本市引入创新资源和要素"⟩
theorem rule_b13862ed2e0b_46 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_46 e cs = .matchesText ↔ applies check_b13862ed2e0b_46 e cs :=
  matches_iff check_b13862ed2e0b_46 e cs
example : tests check_b13862ed2e0b_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十五条（节选）　本市鼓励保险机构开发保险品种，为科技型企业在产品研发、自主创新成果转化、数据安全以及首台（套）重大技术装备、首批次新材料、首版次软件的推广应用和知识产权保护等方面提供保险服务。
政策表述与事项
-/
def check_b13862ed2e0b_55 : Rule := ⟨"本市", [.encourage], .none, "保险机构开发保险品种，为科技型企业在产品研发、自主创新成果转化、数据安全以及首台（套）重大技术装备、首批次新材料、首版次软件的推广应用和知识产权保护等方面提供保险服务"⟩
theorem rule_b13862ed2e0b_55 (e : Evidence) (cs : List Claim) :
    review check_b13862ed2e0b_55 e cs = .matchesText ↔ applies check_b13862ed2e0b_55 e cs :=
  matches_iff check_b13862ed2e0b_55 e cs
example : tests check_b13862ed2e0b_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第十三条（节选）　鼓励锡剧剧本创作，开展锡剧剧本孵化；
政策表述与事项
-/
def check_ed37d0668b9d_13 : Rule := ⟨"", [.encourage], .none, "锡剧剧本创作，开展锡剧剧本孵化"⟩
theorem rule_ed37d0668b9d_13 (e : Evidence) (cs : List Claim) :
    review check_ed37d0668b9d_13 e cs = .matchesText ↔ applies check_ed37d0668b9d_13 e cs :=
  matches_iff check_ed37d0668b9d_13 e cs
example : tests check_ed37d0668b9d_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第十五条（节选）　鼓励公共图书馆、文化馆、博物馆、美术馆、工人文化宫、镇（街道）综合文化站以及村（社区）综合性文化服务中心等公共文化设施，为锡剧排练演出、传承、普及等活动提供免费或者低价服务。
政策表述与事项
-/
def check_ed37d0668b9d_15 : Rule := ⟨"", [.encourage], .none, "公共图书馆、文化馆、博物馆、美术馆、工人文化宫、镇（街道）综合文化站以及村（社区）综合性文化服务中心等公共文化设施，为锡剧排练演出、传承、普及等活动提供免费或者低价服务"⟩
theorem rule_ed37d0668b9d_15 (e : Evidence) (cs : List Claim) :
    review check_ed37d0668b9d_15 e cs = .matchesText ↔ applies check_ed37d0668b9d_15 e cs :=
  matches_iff check_ed37d0668b9d_15 e cs
example : tests check_ed37d0668b9d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
