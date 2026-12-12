import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十五条（节选）　鼓励社会组织和个人按照中小学校、幼儿园布局规划建设中小学校、幼儿园，并按照国家有关规定给予优惠待遇。
政策表述与事项
-/
def check_1ac784f9fbd1_15 : Rule := ⟨"", [.encourage], .none, "社会组织和个人按照中小学校、幼儿园布局规划建设中小学校、幼儿园，并按照国家有关规定给予优惠待遇"⟩
theorem rule_1ac784f9fbd1_15 (e : Evidence) (cs : List Claim) :
    review check_1ac784f9fbd1_15 e cs = .matchesText ↔ applies check_1ac784f9fbd1_15 e cs :=
  matches_iff check_1ac784f9fbd1_15 e cs
example : tests check_1ac784f9fbd1_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十七条（节选）　鼓励企业建立品牌培育管理体系，加大品牌建设投入，加强品牌设计、市场推广、品牌维护，提高品牌全生命周期管理运营能力。
政策表述与事项
-/
def check_59c390957df4_17 : Rule := ⟨"", [.encourage], .none, "企业建立品牌培育管理体系，加大品牌建设投入，加强品牌设计、市场推广、品牌维护，提高品牌全生命周期管理运营能力"⟩
theorem rule_59c390957df4_17 (e : Evidence) (cs : List Claim) :
    review check_59c390957df4_17 e cs = .matchesText ↔ applies check_59c390957df4_17 e cs :=
  matches_iff check_59c390957df4_17 e cs
example : tests check_59c390957df4_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十九条（节选）　鼓励银行业金融机构将产品质量水平、标准水平、品牌价值等纳入企业信用评价指标和贷款授信参考因素，开发质量融资增信产品，精准服务中小微企业。
政策表述与事项
-/
def check_59c390957df4_19 : Rule := ⟨"", [.encourage], .none, "银行业金融机构将产品质量水平、标准水平、品牌价值等纳入企业信用评价指标和贷款授信参考因素，开发质量融资增信产品，精准服务中小微企业"⟩
theorem rule_59c390957df4_19 (e : Evidence) (cs : List Claim) :
    review check_59c390957df4_19 e cs = .matchesText ↔ applies check_59c390957df4_19 e cs :=
  matches_iff check_59c390957df4_19 e cs
example : tests check_59c390957df4_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第二十八条（节选）　鼓励民办学前教育机构提供优质特色保育教育服务，为学龄前儿童提供多样化选择。
政策表述与事项
-/
def check_ce006ee71984_28 : Rule := ⟨"", [.encourage], .none, "民办学前教育机构提供优质特色保育教育服务，为学龄前儿童提供多样化选择"⟩
theorem rule_ce006ee71984_28 (e : Evidence) (cs : List Claim) :
    review check_ce006ee71984_28 e cs = .matchesText ↔ applies check_ce006ee71984_28 e cs :=
  matches_iff check_ce006ee71984_28 e cs
example : tests check_ce006ee71984_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第二十三条（节选）　鼓励、引导在寿州古城保护范围内复活民俗文化、活态展示非物质文化遗产、培育发展文化创意及文化旅游等相关产业。
政策表述与事项
-/
def check_946d9b13395d_23 : Rule := ⟨"", [.encourage, .guide], .none, "在寿州古城保护范围内复活民俗文化、活态展示非物质文化遗产、培育发展文化创意及文化旅游等相关产业"⟩
theorem rule_946d9b13395d_23 (e : Evidence) (cs : List Claim) :
    review check_946d9b13395d_23 e cs = .matchesText ↔ applies check_946d9b13395d_23 e cs :=
  matches_iff check_946d9b13395d_23 e cs
example : tests check_946d9b13395d_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第二十六条（节选）　鼓励通过社会捐赠、赞助等方式筹集拥军优属保障资金，用于帮助有特殊困难的优抚对象。
政策表述与事项
-/
def check_1733519e77a0_26 : Rule := ⟨"", [.encourage], .none, "通过社会捐赠、赞助等方式筹集拥军优属保障资金，用于帮助有特殊困难的优抚对象"⟩
theorem rule_1733519e77a0_26 (e : Evidence) (cs : List Claim) :
    review check_1733519e77a0_26 e cs = .matchesText ↔ applies check_1733519e77a0_26 e cs :=
  matches_iff check_1733519e77a0_26 e cs
example : tests check_1733519e77a0_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十二条（节选）　鼓励见义勇为，依法表彰和奖励见义勇为人员，保护其合法权益。
政策表述与事项
-/
def check_8331c10064b1_12 : Rule := ⟨"", [.encourage], .none, "见义勇为，依法表彰和奖励见义勇为人员，保护其合法权益"⟩
theorem rule_8331c10064b1_12 (e : Evidence) (cs : List Claim) :
    review check_8331c10064b1_12 e cs = .matchesText ↔ applies check_8331c10064b1_12 e cs :=
  matches_iff check_8331c10064b1_12 e cs
example : tests check_8331c10064b1_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十三条（节选）　鼓励和支持扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_8331c10064b1_13 : Rule := ⟨"", [.encourage, .support], .none, "扶老、助残、救孤、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_8331c10064b1_13 (e : Evidence) (cs : List Claim) :
    review check_8331c10064b1_13 e cs = .matchesText ↔ applies check_8331c10064b1_13 e cs :=
  matches_iff check_8331c10064b1_13 e cs
example : tests check_8331c10064b1_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第十三条（节选）　鼓励淮南牛肉汤生产经营主体运用大数据、人工智能、物联网、区块链等技术，推动产业创新，发展行业新业态。
政策表述与事项
-/
def check_ee3e9f77467a_13 : Rule := ⟨"", [.encourage], .none, "淮南牛肉汤生产经营主体运用大数据、人工智能、物联网、区块链等技术，推动产业创新，发展行业新业态"⟩
theorem rule_ee3e9f77467a_13 (e : Evidence) (cs : List Claim) :
    review check_ee3e9f77467a_13 e cs = .matchesText ↔ applies check_ee3e9f77467a_13 e cs :=
  matches_iff check_ee3e9f77467a_13 e cs
example : tests check_ee3e9f77467a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第十四条（节选）　鼓励淮南牛肉汤生产经营主体利用跨境电子商务、市场采购贸易等新业态新模式开拓国际市场，在境外设立仓储和零售网点，构建分销网络，推进内外贸一体化发展。
政策表述与事项
-/
def check_ee3e9f77467a_14 : Rule := ⟨"", [.encourage], .none, "淮南牛肉汤生产经营主体利用跨境电子商务、市场采购贸易等新业态新模式开拓国际市场，在境外设立仓储和零售网点，构建分销网络，推进内外贸一体化发展"⟩
theorem rule_ee3e9f77467a_14 (e : Evidence) (cs : List Claim) :
    review check_ee3e9f77467a_14 e cs = .matchesText ↔ applies check_ee3e9f77467a_14 e cs :=
  matches_iff check_ee3e9f77467a_14 e cs
example : tests check_ee3e9f77467a_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三十一条（节选）　鼓励金融机构开发适合淮南牛肉汤产业发展的金融产品，为淮南牛肉汤产业链相关企业提供专项贷款、信用贷款、保险等金融服务。
政策表述与事项
-/
def check_ee3e9f77467a_31 : Rule := ⟨"", [.encourage], .none, "金融机构开发适合淮南牛肉汤产业发展的金融产品，为淮南牛肉汤产业链相关企业提供专项贷款、信用贷款、保险等金融服务"⟩
theorem rule_ee3e9f77467a_31 (e : Evidence) (cs : List Claim) :
    review check_ee3e9f77467a_31 e cs = .matchesText ↔ applies check_ee3e9f77467a_31 e cs :=
  matches_iff check_ee3e9f77467a_31 e cs
example : tests check_ee3e9f77467a_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第八条（节选）　鼓励在既有电梯机房内采取环境温度控制措施，保障电梯正常运行。
政策表述与事项
-/
def check_36bb9d6bc32e_8 : Rule := ⟨"", [.encourage], .none, "在既有电梯机房内采取环境温度控制措施，保障电梯正常运行"⟩
theorem rule_36bb9d6bc32e_8 (e : Evidence) (cs : List Claim) :
    review check_36bb9d6bc32e_8 e cs = .matchesText ↔ applies check_36bb9d6bc32e_8 e cs :=
  matches_iff check_36bb9d6bc32e_8 e cs
example : tests check_36bb9d6bc32e_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第十一条（节选）　鼓励、支持农业科技创新，加强农业农村科技研发与成果转化应用，建立农业科技基地、示范园区，完善农业科技服务网络。
政策表述与事项
-/
def check_f6f7d46389e4_11 : Rule := ⟨"", [.encourage, .support], .none, "农业科技创新，加强农业农村科技研发与成果转化应用，建立农业科技基地、示范园区，完善农业科技服务网络"⟩
theorem rule_f6f7d46389e4_11 (e : Evidence) (cs : List Claim) :
    review check_f6f7d46389e4_11 e cs = .matchesText ↔ applies check_f6f7d46389e4_11 e cs :=
  matches_iff check_f6f7d46389e4_11 e cs
example : tests check_f6f7d46389e4_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第二十四条（节选）　鼓励、支持保险机构依法开展科技保险业务，建立科技企业保险理赔快速通道，提高理赔服务质量和效率。
政策表述与事项
-/
def check_f6f7d46389e4_24 : Rule := ⟨"", [.encourage, .support], .none, "保险机构依法开展科技保险业务，建立科技企业保险理赔快速通道，提高理赔服务质量和效率"⟩
theorem rule_f6f7d46389e4_24 (e : Evidence) (cs : List Claim) :
    review check_f6f7d46389e4_24 e cs = .matchesText ↔ applies check_f6f7d46389e4_24 e cs :=
  matches_iff check_f6f7d46389e4_24 e cs
example : tests check_f6f7d46389e4_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第七条（节选）　鼓励单位和个人进行道路交通安全志愿服务，协助公安机关交通管理部门维护道路交通秩序，宣传道路交通安全法律法规。
政策表述与事项
-/
def check_1310f342a142_7 : Rule := ⟨"", [.encourage], .none, "单位和个人进行道路交通安全志愿服务，协助公安机关交通管理部门维护道路交通秩序，宣传道路交通安全法律法规"⟩
theorem rule_1310f342a142_7 (e : Evidence) (cs : List Claim) :
    review check_1310f342a142_7 e cs = .matchesText ↔ applies check_1310f342a142_7 e cs :=
  matches_iff check_1310f342a142_7 e cs
example : tests check_1310f342a142_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第三十七条（节选）　鼓励单位或者个人投资建设立体停车场、地下停车场，市、县人民政府给予优惠政策。
政策表述与事项
-/
def check_1310f342a142_37 : Rule := ⟨"", [.encourage], .none, "单位或者个人投资建设立体停车场、地下停车场，市、县人民政府给予优惠政策"⟩
theorem rule_1310f342a142_37 (e : Evidence) (cs : List Claim) :
    review check_1310f342a142_37 e cs = .matchesText ↔ applies check_1310f342a142_37 e cs :=
  matches_iff check_1310f342a142_37 e cs
example : tests check_1310f342a142_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
