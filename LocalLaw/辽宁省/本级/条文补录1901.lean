import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十五条（节选）　鼓励各类金融机构根据国家规定，按照风险可控、服务实体经济的原则，在自贸试验区开展金融产品、业务、服务和风险管理等方面的创新，建立与东北老工业基地振兴发展相适应的新型金融支撑体系。
政策表述与事项
-/
def check_717d784f77f3_25 : Rule := ⟨"", [.encourage], .none, "各类金融机构根据国家规定，按照风险可控、服务实体经济的原则，在自贸试验区开展金融产品、业务、服务和风险管理等方面的创新，建立与东北老工业基地振兴发展相适应的新型金融支撑体系"⟩
theorem rule_717d784f77f3_25 (e : Evidence) (cs : List Claim) :
    review check_717d784f77f3_25 e cs = .matchesText ↔ applies check_717d784f77f3_25 e cs :=
  matches_iff check_717d784f77f3_25 e cs
example : tests check_717d784f77f3_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十七条（节选）　支持在区内建立完善信托登记平台，探索信托受益权流转机制。
政策表述与事项
-/
def check_717d784f77f3_27 : Rule := ⟨"", [.support], .none, "在区内建立完善信托登记平台，探索信托受益权流转机制"⟩
theorem rule_717d784f77f3_27 (e : Evidence) (cs : List Claim) :
    review check_717d784f77f3_27 e cs = .matchesText ↔ applies check_717d784f77f3_27 e cs :=
  matches_iff check_717d784f77f3_27 e cs
example : tests check_717d784f77f3_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十条（节选）　支持民营资本依法进入金融业，依法设立财务公司、汽车金融公司和消费金融公司等金融机构。
政策表述与事项
-/
def check_717d784f77f3_30 : Rule := ⟨"", [.support], .none, "民营资本依法进入金融业，依法设立财务公司、汽车金融公司和消费金融公司等金融机构"⟩
theorem rule_717d784f77f3_30 (e : Evidence) (cs : List Claim) :
    review check_717d784f77f3_30 e cs = .matchesText ↔ applies check_717d784f77f3_30 e cs :=
  matches_iff check_717d784f77f3_30 e cs
example : tests check_717d784f77f3_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十五条（节选）　支持在区内建设国别产业合作园区，推进创新创业、产业升级。
政策表述与事项
-/
def check_717d784f77f3_45 : Rule := ⟨"", [.support], .none, "在区内建设国别产业合作园区，推进创新创业、产业升级"⟩
theorem rule_717d784f77f3_45 (e : Evidence) (cs : List Claim) :
    review check_717d784f77f3_45 e cs = .matchesText ↔ applies check_717d784f77f3_45 e cs :=
  matches_iff check_717d784f77f3_45 e cs
example : tests check_717d784f77f3_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第二十一条（节选）　鼓励在沿海经济带设立高新技术企业、科研机构、地区总部、营销中心，以及为其服务的中介、金融等各类机构。
政策表述与事项
-/
def check_0021bdbda01c_21 : Rule := ⟨"", [.encourage], .none, "在沿海经济带设立高新技术企业、科研机构、地区总部、营销中心，以及为其服务的中介、金融等各类机构"⟩
theorem rule_0021bdbda01c_21 (e : Evidence) (cs : List Claim) :
    review check_0021bdbda01c_21 e cs = .matchesText ↔ applies check_0021bdbda01c_21 e cs :=
  matches_iff check_0021bdbda01c_21 e cs
example : tests check_0021bdbda01c_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第二十二条（节选）　鼓励企业、高等院校、科研机构在重点区域联合创办以企业为主体、市场为导向、产学研相结合的技术创新组织，或者联合开展科研活动。
政策表述与事项
-/
def check_0021bdbda01c_22 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构在重点区域联合创办以企业为主体、市场为导向、产学研相结合的技术创新组织，或者联合开展科研活动"⟩
theorem rule_0021bdbda01c_22 (e : Evidence) (cs : List Claim) :
    review check_0021bdbda01c_22 e cs = .matchesText ↔ applies check_0021bdbda01c_22 e cs :=
  matches_iff check_0021bdbda01c_22 e cs
example : tests check_0021bdbda01c_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第二十三条（节选）　支持企业、高等院校、科研机构以及其他社会组织和个人，在重点区域设立大学科技园、创业园、创业服务中心以及综合孵化器或者各类专业孵化器，为企业提供创业服务。
政策表述与事项
-/
def check_0021bdbda01c_23 : Rule := ⟨"", [.support], .none, "企业、高等院校、科研机构以及其他社会组织和个人，在重点区域设立大学科技园、创业园、创业服务中心以及综合孵化器或者各类专业孵化器，为企业提供创业服务"⟩
theorem rule_0021bdbda01c_23 (e : Evidence) (cs : List Claim) :
    review check_0021bdbda01c_23 e cs = .matchesText ↔ applies check_0021bdbda01c_23 e cs :=
  matches_iff check_0021bdbda01c_23 e cs
example : tests check_0021bdbda01c_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第二十四条（节选）　鼓励高等院校、科研机构与重点区域的企业合作，通过专利申请、商标注册、软件著作权登记等方式，实现科技成果知识产权化，培育自主知识产权。
政策表述与事项
-/
def check_0021bdbda01c_24 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构与重点区域的企业合作，通过专利申请、商标注册、软件著作权登记等方式，实现科技成果知识产权化，培育自主知识产权"⟩
theorem rule_0021bdbda01c_24 (e : Evidence) (cs : List Claim) :
    review check_0021bdbda01c_24 e cs = .matchesText ↔ applies check_0021bdbda01c_24 e cs :=
  matches_iff check_0021bdbda01c_24 e cs
example : tests check_0021bdbda01c_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第十七条（节选）　鼓励和支持企业同高等学校、科研机构围绕本省经济社会发展需要开展产学研合作，依靠专利技术创办科技型企业。
政策表述与事项
-/
def check_c68baed0e66b_17 : Rule := ⟨"", [.encourage, .support], .none, "企业同高等学校、科研机构围绕本省经济社会发展需要开展产学研合作，依靠专利技术创办科技型企业"⟩
theorem rule_c68baed0e66b_17 (e : Evidence) (cs : List Claim) :
    review check_c68baed0e66b_17 e cs = .matchesText ↔ applies check_c68baed0e66b_17 e cs :=
  matches_iff check_c68baed0e66b_17 e cs
example : tests check_c68baed0e66b_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第七条（节选）　鼓励、支持和引导人民团体、社会组织、企事业单位等社会各方面，通过多种方式参与乡村振兴促进相关活动。
政策表述与事项
-/
def check_eb0bbe4c8b6d_7 : Rule := ⟨"", [.encourage, .support, .guide], .none, "人民团体、社会组织、企事业单位等社会各方面，通过多种方式参与乡村振兴促进相关活动"⟩
theorem rule_eb0bbe4c8b6d_7 (e : Evidence) (cs : List Claim) :
    review check_eb0bbe4c8b6d_7 e cs = .matchesText ↔ applies check_eb0bbe4c8b6d_7 e cs :=
  matches_iff check_eb0bbe4c8b6d_7 e cs
example : tests check_eb0bbe4c8b6d_7 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第十九条（节选）　鼓励旅游经营者利用特色乡镇、特色民俗村、特色乡村旅游景区，开发观光、民俗、休闲等乡村旅游项目。
政策表述与事项
-/
def check_eb0bbe4c8b6d_19 : Rule := ⟨"", [.encourage], .none, "旅游经营者利用特色乡镇、特色民俗村、特色乡村旅游景区，开发观光、民俗、休闲等乡村旅游项目"⟩
theorem rule_eb0bbe4c8b6d_19 (e : Evidence) (cs : List Claim) :
    review check_eb0bbe4c8b6d_19 e cs = .matchesText ↔ applies check_eb0bbe4c8b6d_19 e cs :=
  matches_iff check_eb0bbe4c8b6d_19 e cs
example : tests check_eb0bbe4c8b6d_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第十九条（节选）　鼓励和支持人力资源服务机构针对灵活就业和新就业形态等创新服务模式，为劳动者提供岗位信息、技能培训等专业化服务。
政策表述与事项
-/
def check_7dddee3249dd_19 : Rule := ⟨"", [.encourage, .support], .none, "人力资源服务机构针对灵活就业和新就业形态等创新服务模式，为劳动者提供岗位信息、技能培训等专业化服务"⟩
theorem rule_7dddee3249dd_19 (e : Evidence) (cs : List Claim) :
    review check_7dddee3249dd_19 e cs = .matchesText ↔ applies check_7dddee3249dd_19 e cs :=
  matches_iff check_7dddee3249dd_19 e cs
example : tests check_7dddee3249dd_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第二十条（节选）　支持创建国家级和省级人力资源服务产业园，发挥示范引领作用。
政策表述与事项
-/
def check_7dddee3249dd_20 : Rule := ⟨"", [.support], .none, "创建国家级和省级人力资源服务产业园，发挥示范引领作用"⟩
theorem rule_7dddee3249dd_20 (e : Evidence) (cs : List Claim) :
    review check_7dddee3249dd_20 e cs = .matchesText ↔ applies check_7dddee3249dd_20 e cs :=
  matches_iff check_7dddee3249dd_20 e cs
example : tests check_7dddee3249dd_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第二十一条（节选）　鼓励开展人力资源区域合作与交流，搭建招才引智、交流展示和人力资源服务创新发展平台，提升人力资源服务业发展水平。
政策表述与事项
-/
def check_7dddee3249dd_21 : Rule := ⟨"", [.encourage], .none, "开展人力资源区域合作与交流，搭建招才引智、交流展示和人力资源服务创新发展平台，提升人力资源服务业发展水平"⟩
theorem rule_7dddee3249dd_21 (e : Evidence) (cs : List Claim) :
    review check_7dddee3249dd_21 e cs = .matchesText ↔ applies check_7dddee3249dd_21 e cs :=
  matches_iff check_7dddee3249dd_21 e cs
example : tests check_7dddee3249dd_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十二条（节选）　支持国有企业在传统支柱、高新技术、战略性新兴产业等重点领域，通过投资入股、联合投资、并购重组等方式，与非国有企业进行股权融合、战略合作、资源整合。
政策表述与事项
-/
def check_53e4e1419acc_12 : Rule := ⟨"", [.support], .none, "国有企业在传统支柱、高新技术、战略性新兴产业等重点领域，通过投资入股、联合投资、并购重组等方式，与非国有企业进行股权融合、战略合作、资源整合"⟩
theorem rule_53e4e1419acc_12 (e : Evidence) (cs : List Claim) :
    review check_53e4e1419acc_12 e cs = .matchesText ↔ applies check_53e4e1419acc_12 e cs :=
  matches_iff check_53e4e1419acc_12 e cs
example : tests check_53e4e1419acc_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十三条（节选）　鼓励和引导金融机构减免服务收费、优化服务流程，提高对民营企业、小微企业的贷款规模以及比重；
政策表述与事项
-/
def check_53e4e1419acc_13 : Rule := ⟨"", [.encourage, .guide], .none, "金融机构减免服务收费、优化服务流程，提高对民营企业、小微企业的贷款规模以及比重"⟩
theorem rule_53e4e1419acc_13 (e : Evidence) (cs : List Claim) :
    review check_53e4e1419acc_13 e cs = .matchesText ↔ applies check_53e4e1419acc_13 e cs :=
  matches_iff check_53e4e1419acc_13 e cs
example : tests check_53e4e1419acc_13 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十四条（节选）　鼓励金融机构扩大出口信用保险保单融资和出口退税账户质押融资，减轻进出口企业融资负担。
政策表述与事项
-/
def check_53e4e1419acc_14 : Rule := ⟨"", [.encourage], .none, "金融机构扩大出口信用保险保单融资和出口退税账户质押融资，减轻进出口企业融资负担"⟩
theorem rule_53e4e1419acc_14 (e : Evidence) (cs : List Claim) :
    review check_53e4e1419acc_14 e cs = .matchesText ↔ applies check_53e4e1419acc_14 e cs :=
  matches_iff check_53e4e1419acc_14 e cs
example : tests check_53e4e1419acc_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十六条（节选）　鼓励和支持通过新设、控股和重组等方式，培育以政府出资为主、主业突出、经营规范、实力较强、信誉较好、影响力较大的政府性融资担保机构。
政策表述与方式
-/
def check_53e4e1419acc_16 : Rule := ⟨"", [.encourage, .support], .method "通过新设、控股和重组等方式", "培育以政府出资为主、主业突出、经营规范、实力较强、信誉较好、影响力较大的政府性融资担保机构"⟩
theorem rule_53e4e1419acc_16 (e : Evidence) (cs : List Claim) :
    review check_53e4e1419acc_16 e cs = .matchesText ↔ applies check_53e4e1419acc_16 e cs :=
  matches_iff check_53e4e1419acc_16 e cs
example : tests check_53e4e1419acc_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十七条（节选）　鼓励企业加强研发创新投入，提升产品质量，创建品牌，推动企业向数字化转型和绿色环保发展。
政策表述与事项
-/
def check_53e4e1419acc_17 : Rule := ⟨"", [.encourage], .none, "企业加强研发创新投入，提升产品质量，创建品牌，推动企业向数字化转型和绿色环保发展"⟩
theorem rule_53e4e1419acc_17 (e : Evidence) (cs : List Claim) :
    review check_53e4e1419acc_17 e cs = .matchesText ↔ applies check_53e4e1419acc_17 e cs :=
  matches_iff check_53e4e1419acc_17 e cs
example : tests check_53e4e1419acc_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第二十四条（节选）　鼓励有条件的中小企业制定知识产权规划，申请国内外发明专利，建立企业专利数据库，通过自主创新拥有自主知识产权，加强知识产权管理、利用与保护。
政策表述与资格
-/
def check_4a38d5e67beb_24 : Rule := ⟨"", [.encourage], .qualification "有条件的", "中小企业制定知识产权规划，申请国内外发明专利，建立企业专利数据库，通过自主创新拥有自主知识产权，加强知识产权管理、利用与保护"⟩
theorem rule_4a38d5e67beb_24 (e : Evidence) (cs : List Claim) :
    review check_4a38d5e67beb_24 e cs = .matchesText ↔ applies check_4a38d5e67beb_24 e cs :=
  matches_iff check_4a38d5e67beb_24 e cs
example : tests check_4a38d5e67beb_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第二十九条（节选）　鼓励中小企业开拓国外市场，开展自营进出口业务，进行跨国经济技术合作与交流。
政策表述与事项
-/
def check_4a38d5e67beb_29 : Rule := ⟨"", [.encourage], .none, "中小企业开拓国外市场，开展自营进出口业务，进行跨国经济技术合作与交流"⟩
theorem rule_4a38d5e67beb_29 (e : Evidence) (cs : List Claim) :
    review check_4a38d5e67beb_29 e cs = .matchesText ↔ applies check_4a38d5e67beb_29 e cs :=
  matches_iff check_4a38d5e67beb_29 e cs
example : tests check_4a38d5e67beb_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第三十二条（节选）　鼓励建立区域性的中小企业职业经理人培训、测评与推荐中心，促进中小企业职业经营者队伍的发展。
政策表述与事项
-/
def check_4a38d5e67beb_32 : Rule := ⟨"", [.encourage], .none, "建立区域性的中小企业职业经理人培训、测评与推荐中心，促进中小企业职业经营者队伍的发展"⟩
theorem rule_4a38d5e67beb_32 (e : Evidence) (cs : List Claim) :
    review check_4a38d5e67beb_32 e cs = .matchesText ↔ applies check_4a38d5e67beb_32 e cs :=
  matches_iff check_4a38d5e67beb_32 e cs
example : tests check_4a38d5e67beb_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第二十一条（节选）　鼓励和支持市场主体建立健全竞争合规管理体系，落实公平竞争主体责任，提升依法合规经营管理水平。
政策表述与事项
-/
def check_88c94f584724_21 : Rule := ⟨"", [.encourage, .support], .none, "市场主体建立健全竞争合规管理体系，落实公平竞争主体责任，提升依法合规经营管理水平"⟩
theorem rule_88c94f584724_21 (e : Evidence) (cs : List Claim) :
    review check_88c94f584724_21 e cs = .matchesText ↔ applies check_88c94f584724_21 e cs :=
  matches_iff check_88c94f584724_21 e cs
example : tests check_88c94f584724_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十五条（节选）　鼓励国有企业在新招用职工时安排适当比例的工作岗位，择优录用退役士兵。
政策表述与事项
-/
def check_766e483c27e4_15 : Rule := ⟨"", [.encourage], .none, "国有企业在新招用职工时安排适当比例的工作岗位，择优录用退役士兵"⟩
theorem rule_766e483c27e4_15 (e : Evidence) (cs : List Claim) :
    review check_766e483c27e4_15 e cs = .matchesText ↔ applies check_766e483c27e4_15 e cs :=
  matches_iff check_766e483c27e4_15 e cs
example : tests check_766e483c27e4_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十五条（节选）　鼓励和支持依法利用农民合法拥有的房屋和农村集体所有的闲置土地、房屋等资源，因地制宜建设日间照料中心、邻里互助点、老年活动站等农村养老服务设施，开展多种形式的养老服务。
政策表述与事项
-/
def check_a83ad8cdf931_15 : Rule := ⟨"", [.encourage, .support], .none, "依法利用农民合法拥有的房屋和农村集体所有的闲置土地、房屋等资源，因地制宜建设日间照料中心、邻里互助点、老年活动站等农村养老服务设施，开展多种形式的养老服务"⟩
theorem rule_a83ad8cdf931_15 (e : Evidence) (cs : List Claim) :
    review check_a83ad8cdf931_15 e cs = .matchesText ↔ applies check_a83ad8cdf931_15 e cs :=
  matches_iff check_a83ad8cdf931_15 e cs
example : tests check_a83ad8cdf931_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第二十六条（节选）　支持社区引入专业养老服务机构、医疗卫生机构、教育机构、社会组织，发展嵌入式社区养老服务，收集和转介养老服务需求，推进社区公共服务设施综合利用，建设养老服务综合体。
政策表述与事项
-/
def check_a83ad8cdf931_26 : Rule := ⟨"", [.support], .none, "社区引入专业养老服务机构、医疗卫生机构、教育机构、社会组织，发展嵌入式社区养老服务，收集和转介养老服务需求，推进社区公共服务设施综合利用，建设养老服务综合体"⟩
theorem rule_a83ad8cdf931_26 (e : Evidence) (cs : List Claim) :
    review check_a83ad8cdf931_26 e cs = .matchesText ↔ applies check_a83ad8cdf931_26 e cs :=
  matches_iff check_a83ad8cdf931_26 e cs
example : tests check_a83ad8cdf931_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第三十一条（节选）　鼓励社会力量依法兴办公平竞争、高效规范完全市场型养老机构，满足老年人多样化养老服务需求，收费实行市场调节价。
政策表述与事项
-/
def check_a83ad8cdf931_31 : Rule := ⟨"", [.encourage], .none, "社会力量依法兴办公平竞争、高效规范完全市场型养老机构，满足老年人多样化养老服务需求，收费实行市场调节价"⟩
theorem rule_a83ad8cdf931_31 (e : Evidence) (cs : List Claim) :
    review check_a83ad8cdf931_31 e cs = .matchesText ↔ applies check_a83ad8cdf931_31 e cs :=
  matches_iff check_a83ad8cdf931_31 e cs
example : tests check_a83ad8cdf931_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十七条（节选）　鼓励各类院校设置长期照护、健康服务与管理、老年医学、中医养生学、中医康复学、护理、社会工作、老年学等养老服务相关专业或者开设相关课程，与养老服务机构、医疗卫生机构共同建设产教融合实训基地。
政策表述与事项
-/
def check_a83ad8cdf931_47 : Rule := ⟨"", [.encourage], .none, "各类院校设置长期照护、健康服务与管理、老年医学、中医养生学、中医康复学、护理、社会工作、老年学等养老服务相关专业或者开设相关课程，与养老服务机构、医疗卫生机构共同建设产教融合实训基地"⟩
theorem rule_a83ad8cdf931_47 (e : Evidence) (cs : List Claim) :
    review check_a83ad8cdf931_47 e cs = .matchesText ↔ applies check_a83ad8cdf931_47 e cs :=
  matches_iff check_a83ad8cdf931_47 e cs
example : tests check_a83ad8cdf931_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第五十三条（节选）　鼓励国有企业、事业单位盘活闲置资产开展养老服务，实行委托运营的，按稳定经营预期原则合理确定运营期限。
政策表述与事项
-/
def check_a83ad8cdf931_53 : Rule := ⟨"", [.encourage], .none, "国有企业、事业单位盘活闲置资产开展养老服务，实行委托运营的，按稳定经营预期原则合理确定运营期限"⟩
theorem rule_a83ad8cdf931_53 (e : Evidence) (cs : List Claim) :
    review check_a83ad8cdf931_53 e cs = .matchesText ↔ applies check_a83ad8cdf931_53 e cs :=
  matches_iff check_a83ad8cdf931_53 e cs
example : tests check_a83ad8cdf931_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第五十四条（节选）　鼓励各类社会资本投资养老服务产业，促进养老服务产业规模化、集群化、品牌化发展，推动医养康养相结合，为老年人提供多样化的养老服务和产品。
政策表述与事项
-/
def check_a83ad8cdf931_54 : Rule := ⟨"", [.encourage], .none, "各类社会资本投资养老服务产业，促进养老服务产业规模化、集群化、品牌化发展，推动医养康养相结合，为老年人提供多样化的养老服务和产品"⟩
theorem rule_a83ad8cdf931_54 (e : Evidence) (cs : List Claim) :
    review check_a83ad8cdf931_54 e cs = .matchesText ↔ applies check_a83ad8cdf931_54 e cs :=
  matches_iff check_a83ad8cdf931_54 e cs
example : tests check_a83ad8cdf931_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第六十一条（节选）　鼓励和支持有条件的农村集体经济组织（村民委员会）依法将集体经济收益，用于为本集体老年人提供养老服务。
政策表述与资格
-/
def check_a83ad8cdf931_61 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "农村集体经济组织（村民委员会）依法将集体经济收益，用于为本集体老年人提供养老服务"⟩
theorem rule_a83ad8cdf931_61 (e : Evidence) (cs : List Claim) :
    review check_a83ad8cdf931_61 e cs = .matchesText ↔ applies check_a83ad8cdf931_61 e cs :=
  matches_iff check_a83ad8cdf931_61 e cs
example : tests check_a83ad8cdf931_61 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第十条（节选）　鼓励和支持农业机械科研机构和科技人员通过技术转让、技术服务、技术承包、技术入股等形式，促进农业机械化科研成果转化。
政策表述与事项
-/
def check_fe950581c609_10 : Rule := ⟨"", [.encourage, .support], .none, "农业机械科研机构和科技人员通过技术转让、技术服务、技术承包、技术入股等形式，促进农业机械化科研成果转化"⟩
theorem rule_fe950581c609_10 (e : Evidence) (cs : List Claim) :
    review check_fe950581c609_10 e cs = .matchesText ↔ applies check_fe950581c609_10 e cs :=
  matches_iff check_fe950581c609_10 e cs
example : tests check_fe950581c609_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第三十三条（节选）　鼓励种子企业充分利用公益性研究成果，培育具有自主知识产权的优良品种。
政策表述与事项
-/
def check_84f422e01734_33 : Rule := ⟨"", [.encourage], .none, "种子企业充分利用公益性研究成果，培育具有自主知识产权的优良品种"⟩
theorem rule_84f422e01734_33 (e : Evidence) (cs : List Claim) :
    review check_84f422e01734_33 e cs = .matchesText ↔ applies check_84f422e01734_33 e cs :=
  matches_iff check_84f422e01734_33 e cs
example : tests check_84f422e01734_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第八条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺、新设备和新产品。
政策表述与事项
-/
def check_94644be9d427_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺、新设备和新产品"⟩
theorem rule_94644be9d427_8 (e : Evidence) (cs : List Claim) :
    review check_94644be9d427_8 e cs = .matchesText ↔ applies check_94644be9d427_8 e cs :=
  matches_iff check_94644be9d427_8 e cs
example : tests check_94644be9d427_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第十六条（节选）　鼓励、支持燃气工程的智能化应用，运用人工智能等新一代信息技术发展智慧燃气。
政策表述与事项
-/
def check_94644be9d427_16 : Rule := ⟨"", [.encourage, .support], .none, "燃气工程的智能化应用，运用人工智能等新一代信息技术发展智慧燃气"⟩
theorem rule_94644be9d427_16 (e : Evidence) (cs : List Claim) :
    review check_94644be9d427_16 e cs = .matchesText ↔ applies check_94644be9d427_16 e cs :=
  matches_iff check_94644be9d427_16 e cs
example : tests check_94644be9d427_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第四条（节选）　鼓励采取合法、适当、有效的方式进行见义勇为。
政策表述与事项
-/
def check_d780a4c143d3_4 : Rule := ⟨"", [.encourage], .none, "采取合法、适当、有效的方式进行见义勇为"⟩
theorem rule_d780a4c143d3_4 (e : Evidence) (cs : List Claim) :
    review check_d780a4c143d3_4 e cs = .matchesText ↔ applies check_d780a4c143d3_4 e cs :=
  matches_iff check_d780a4c143d3_4 e cs
example : tests check_d780a4c143d3_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十九条（节选）　鼓励优质普惠性幼儿园依法采取合作办园、集团化管理等方式，扩大优质学前教育公共服务资源。
政策表述与事项
-/
def check_c9f258317277_39 : Rule := ⟨"", [.encourage], .none, "优质普惠性幼儿园依法采取合作办园、集团化管理等方式，扩大优质学前教育公共服务资源"⟩
theorem rule_c9f258317277_39 (e : Evidence) (cs : List Claim) :
    review check_c9f258317277_39 e cs = .matchesText ↔ applies check_c9f258317277_39 e cs :=
  matches_iff check_c9f258317277_39 e cs
example : tests check_c9f258317277_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第八条（节选）　鼓励、支持有条件的企业事业单位、社会团体和公民组建、联办体育运动队，开展培养优秀体育后备人才的训练。
政策表述与资格
-/
def check_2b8f86fdb8d7_8 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "企业事业单位、社会团体和公民组建、联办体育运动队，开展培养优秀体育后备人才的训练"⟩
theorem rule_2b8f86fdb8d7_8 (e : Evidence) (cs : List Claim) :
    review check_2b8f86fdb8d7_8 e cs = .matchesText ↔ applies check_2b8f86fdb8d7_8 e cs :=
  matches_iff check_2b8f86fdb8d7_8 e cs
example : tests check_2b8f86fdb8d7_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第二十条（节选）　鼓励国家机关、社会团体、学校、企业事业单位的专用体育设施定时向社会开放，提高体育设施的利用率。
政策表述与事项
-/
def check_2b8f86fdb8d7_20 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、学校、企业事业单位的专用体育设施定时向社会开放，提高体育设施的利用率"⟩
theorem rule_2b8f86fdb8d7_20 (e : Evidence) (cs : List Claim) :
    review check_2b8f86fdb8d7_20 e cs = .matchesText ↔ applies check_2b8f86fdb8d7_20 e cs :=
  matches_iff check_2b8f86fdb8d7_20 e cs
example : tests check_2b8f86fdb8d7_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十二条（节选）　鼓励和支持农民专业合作社采用多种形式开展合作生产经营，延伸产业链条，实现生产、加工、销售一体化综合发展。
政策表述与事项
-/
def check_7ce4974ab7a9_12 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社采用多种形式开展合作生产经营，延伸产业链条，实现生产、加工、销售一体化综合发展"⟩
theorem rule_7ce4974ab7a9_12 (e : Evidence) (cs : List Claim) :
    review check_7ce4974ab7a9_12 e cs = .matchesText ↔ applies check_7ce4974ab7a9_12 e cs :=
  matches_iff check_7ce4974ab7a9_12 e cs
example : tests check_7ce4974ab7a9_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十四条（节选）　鼓励农民专业合作社发展农产品加工业，开展农产品深加工，提高农产品附加值。
政策表述与事项
-/
def check_7ce4974ab7a9_14 : Rule := ⟨"", [.encourage], .none, "农民专业合作社发展农产品加工业，开展农产品深加工，提高农产品附加值"⟩
theorem rule_7ce4974ab7a9_14 (e : Evidence) (cs : List Claim) :
    review check_7ce4974ab7a9_14 e cs = .matchesText ↔ applies check_7ce4974ab7a9_14 e cs :=
  matches_iff check_7ce4974ab7a9_14 e cs
example : tests check_7ce4974ab7a9_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十五条（节选）　鼓励和支持农民专业合作社实行标准化生产，申请认证无公害农产品、绿色食品、有机食品标志和农产品地理标识，注册名优农产品商标，创建具有地方特色的农产品品牌。
政策表述与事项
-/
def check_7ce4974ab7a9_15 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社实行标准化生产，申请认证无公害农产品、绿色食品、有机食品标志和农产品地理标识，注册名优农产品商标，创建具有地方特色的农产品品牌"⟩
theorem rule_7ce4974ab7a9_15 (e : Evidence) (cs : List Claim) :
    review check_7ce4974ab7a9_15 e cs = .matchesText ↔ applies check_7ce4974ab7a9_15 e cs :=
  matches_iff check_7ce4974ab7a9_15 e cs
example : tests check_7ce4974ab7a9_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二十三条（节选）　鼓励合理利用地下空间，统筹地表、地上和地下的开发利用，促进城镇土地复合利用、立体利用、综合利用。
政策表述与事项
-/
def check_95eea9813571_23 : Rule := ⟨"", [.encourage], .none, "合理利用地下空间，统筹地表、地上和地下的开发利用，促进城镇土地复合利用、立体利用、综合利用"⟩
theorem rule_95eea9813571_23 (e : Evidence) (cs : List Claim) :
    review check_95eea9813571_23 e cs = .matchesText ↔ applies check_95eea9813571_23 e cs :=
  matches_iff check_95eea9813571_23 e cs
example : tests check_95eea9813571_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第十九条（节选）　鼓励兴办福利企业及其他福利性机构，税务部门依法对福利企业给予税收优惠。
政策表述与事项
-/
def check_2bc7a145b9b5_19 : Rule := ⟨"", [.encourage], .none, "兴办福利企业及其他福利性机构，税务部门依法对福利企业给予税收优惠"⟩
theorem rule_2bc7a145b9b5_19 (e : Evidence) (cs : List Claim) :
    review check_2bc7a145b9b5_19 e cs = .matchesText ↔ applies check_2bc7a145b9b5_19 e cs :=
  matches_iff check_2bc7a145b9b5_19 e cs
example : tests check_2bc7a145b9b5_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十八条（节选）　倡导社会组织和志愿者为残疾人家庭提供无偿服务。
政策表述与事项
-/
def check_2bc7a145b9b5_28 : Rule := ⟨"", [.advocate], .none, "社会组织和志愿者为残疾人家庭提供无偿服务"⟩
theorem rule_2bc7a145b9b5_28 (e : Evidence) (cs : List Claim) :
    review check_2bc7a145b9b5_28 e cs = .matchesText ↔ applies check_2bc7a145b9b5_28 e cs :=
  matches_iff check_2bc7a145b9b5_28 e cs
example : tests check_2bc7a145b9b5_28 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十四条（节选）　鼓励地方金融机构增加对自治县基础设施建设的信贷规模，对民族贸易和民族特需商品定点生产企业，给予优惠利率贷款。
政策表述与事项
-/
def check_4d8ffbd0de34_14 : Rule := ⟨"", [.encourage], .none, "地方金融机构增加对自治县基础设施建设的信贷规模，对民族贸易和民族特需商品定点生产企业，给予优惠利率贷款"⟩
theorem rule_4d8ffbd0de34_14 (e : Evidence) (cs : List Claim) :
    review check_4d8ffbd0de34_14 e cs = .matchesText ↔ applies check_4d8ffbd0de34_14 e cs :=
  matches_iff check_4d8ffbd0de34_14 e cs
example : tests check_4d8ffbd0de34_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第九条（节选）　支持研究开发机构、高等院校到农村建立科学试验示范推广基地，建立和发展农业现代化基地县、科学技术示范乡（镇）、示范村和示范户。
政策表述与事项
-/
def check_6624395082bc_9 : Rule := ⟨"", [.support], .none, "研究开发机构、高等院校到农村建立科学试验示范推广基地，建立和发展农业现代化基地县、科学技术示范乡（镇）、示范村和示范户"⟩
theorem rule_6624395082bc_9 (e : Evidence) (cs : List Claim) :
    review check_6624395082bc_9 e cs = .matchesText ↔ applies check_6624395082bc_9 e cs :=
  matches_iff check_6624395082bc_9 e cs
example : tests check_6624395082bc_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第十九条（节选）　支持中介、咨询、信息机构的发展，培养造就一批懂技术、会经营、善于开拓市场的技术经纪人队伍。
政策表述与事项
-/
def check_6624395082bc_19 : Rule := ⟨"", [.support], .none, "中介、咨询、信息机构的发展，培养造就一批懂技术、会经营、善于开拓市场的技术经纪人队伍"⟩
theorem rule_6624395082bc_19 (e : Evidence) (cs : List Claim) :
    review check_6624395082bc_19 e cs = .matchesText ↔ applies check_6624395082bc_19 e cs :=
  matches_iff check_6624395082bc_19 e cs
example : tests check_6624395082bc_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十二条（节选）　鼓励研究开发机构、高等院校、企业以及其他组织和公民，依法创办高新技术企业。
政策表述与事项
-/
def check_6624395082bc_22 : Rule := ⟨"", [.encourage], .none, "研究开发机构、高等院校、企业以及其他组织和公民，依法创办高新技术企业"⟩
theorem rule_6624395082bc_22 (e : Evidence) (cs : List Claim) :
    review check_6624395082bc_22 e cs = .matchesText ↔ applies check_6624395082bc_22 e cs :=
  matches_iff check_6624395082bc_22 e cs
example : tests check_6624395082bc_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十条（节选）　鼓励从事技术开发的研究开发机构，面向市场积极开发技术成果，兴办科技产业，实行技术、工业、贸易或者技术、农业、贸易一体化。
政策表述与事项
-/
def check_6624395082bc_30 : Rule := ⟨"", [.encourage], .none, "从事技术开发的研究开发机构，面向市场积极开发技术成果，兴办科技产业，实行技术、工业、贸易或者技术、农业、贸易一体化"⟩
theorem rule_6624395082bc_30 (e : Evidence) (cs : List Claim) :
    review check_6624395082bc_30 e cs = .matchesText ↔ applies check_6624395082bc_30 e cs :=
  matches_iff check_6624395082bc_30 e cs
example : tests check_6624395082bc_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十一条（节选）　引导社会公益性研究开发机构逐步面向市场、面向社会，除完成国家规定的社会公益方面科学技术研究开发任务外，允许多种经营，创办技术经济实体，实行有偿服务或企业化管理。
政策表述与事项
-/
def check_6624395082bc_31 : Rule := ⟨"", [.guide], .none, "社会公益性研究开发机构逐步面向市场、面向社会，除完成国家规定的社会公益方面科学技术研究开发任务外，允许多种经营，创办技术经济实体，实行有偿服务或企业化管理"⟩
theorem rule_6624395082bc_31 (e : Evidence) (cs : List Claim) :
    review check_6624395082bc_31 e cs = .matchesText ↔ applies check_6624395082bc_31 e cs :=
  matches_iff check_6624395082bc_31 e cs
example : tests check_6624395082bc_31 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十四条（节选）　支持社会力量按照自筹资金、自愿组合、自主经营、自负盈亏的原则，依法创办各类民营研究开发机构和科技企业，在承接国家研究开发项目、申请贷款等方面，与全民所有制独立研究开发机构享有同等权利。
政策表述与事项
-/
def check_6624395082bc_34 : Rule := ⟨"", [.support], .none, "社会力量按照自筹资金、自愿组合、自主经营、自负盈亏的原则，依法创办各类民营研究开发机构和科技企业，在承接国家研究开发项目、申请贷款等方面，与全民所有制独立研究开发机构享有同等权利"⟩
theorem rule_6624395082bc_34 (e : Evidence) (cs : List Claim) :
    review check_6624395082bc_34 e cs = .matchesText ↔ applies check_6624395082bc_34 e cs :=
  matches_iff check_6624395082bc_34 e cs
example : tests check_6624395082bc_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第四十九条（节选）　支持有条件的地区和部门，按照国家规定，建立科技风险投资公司或科学技术信用社。
政策表述与资格
-/
def check_6624395082bc_49 : Rule := ⟨"", [.support], .qualification "有条件的", "地区和部门，按照国家规定，建立科技风险投资公司或科学技术信用社"⟩
theorem rule_6624395082bc_49 (e : Evidence) (cs : List Claim) :
    review check_6624395082bc_49 e cs = .matchesText ↔ applies check_6624395082bc_49 e cs :=
  matches_iff check_6624395082bc_49 e cs
example : tests check_6624395082bc_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第三十八条（节选）　鼓励单位和个人按照防洪除涝的总体规划，采取自办或联办等多种形式，兴修水利工程和营造护堤护岸林。
政策表述与事项
-/
def check_74cae7631d21_38 : Rule := ⟨"", [.encourage], .none, "单位和个人按照防洪除涝的总体规划，采取自办或联办等多种形式，兴修水利工程和营造护堤护岸林"⟩
theorem rule_74cae7631d21_38 (e : Evidence) (cs : List Claim) :
    review check_74cae7631d21_38 e cs = .matchesText ↔ applies check_74cae7631d21_38 e cs :=
  matches_iff check_74cae7631d21_38 e cs
example : tests check_74cae7631d21_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第十条（节选）　支持符合升级相关规定、具备发展优势和潜力，对地方经济社会带动作用明显，所在行政区域内尚无省级以上开发区的市、县园区升级为省级开发区。
政策表述与事项
-/
def check_520b224087ac_10 : Rule := ⟨"", [.support], .none, "符合升级相关规定、具备发展优势和潜力，对地方经济社会带动作用明显，所在行政区域内尚无省级以上开发区的市、县园区升级为省级开发区"⟩
theorem rule_520b224087ac_10 (e : Evidence) (cs : List Claim) :
    review check_520b224087ac_10 e cs = .matchesText ↔ applies check_520b224087ac_10 e cs :=
  matches_iff check_520b224087ac_10 e cs
example : tests check_520b224087ac_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第三十条（节选）　支持在开发区内设立金融服务、法律服务、资产评估、信用评级、投资咨询、知识产权交易、人力资源服务等中介服务平台，为开发区的生产经营和创新创业活动提供服务。
政策表述与事项
-/
def check_520b224087ac_30 : Rule := ⟨"", [.support], .none, "在开发区内设立金融服务、法律服务、资产评估、信用评级、投资咨询、知识产权交易、人力资源服务等中介服务平台，为开发区的生产经营和创新创业活动提供服务"⟩
theorem rule_520b224087ac_30 (e : Evidence) (cs : List Claim) :
    review check_520b224087ac_30 e cs = .matchesText ↔ applies check_520b224087ac_30 e cs :=
  matches_iff check_520b224087ac_30 e cs
example : tests check_520b224087ac_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第三十二条（节选）　鼓励国（境）内外企业和其他经济组织或者个人在开发区兴办创业中心以及其他形式的科技企业孵化器，为初创科技企业提供创业服务。
政策表述与事项
-/
def check_520b224087ac_32 : Rule := ⟨"", [.encourage], .none, "国（境）内外企业和其他经济组织或者个人在开发区兴办创业中心以及其他形式的科技企业孵化器，为初创科技企业提供创业服务"⟩
theorem rule_520b224087ac_32 (e : Evidence) (cs : List Claim) :
    review check_520b224087ac_32 e cs = .matchesText ↔ applies check_520b224087ac_32 e cs :=
  matches_iff check_520b224087ac_32 e cs
example : tests check_520b224087ac_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第二十四条（节选）　鼓励科研院所、大专院校、企业事业单位的科技人员兴办各类民营科技企业，从事技术贸易和技术贸易服务活动。
政策表述与事项
-/
def check_7edd109c8392_24 : Rule := ⟨"", [.encourage], .none, "科研院所、大专院校、企业事业单位的科技人员兴办各类民营科技企业，从事技术贸易和技术贸易服务活动"⟩
theorem rule_7edd109c8392_24 (e : Evidence) (cs : List Claim) :
    review check_7edd109c8392_24 e cs = .matchesText ↔ applies check_7edd109c8392_24 e cs :=
  matches_iff check_7edd109c8392_24 e cs
example : tests check_7edd109c8392_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第八条（节选）　鼓励广播、电视、报刊、网站等公共媒体开设旅游栏目，加大旅游宣传力度。
政策表述与事项
-/
def check_590508e1bd80_8 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网站等公共媒体开设旅游栏目，加大旅游宣传力度"⟩
theorem rule_590508e1bd80_8 (e : Evidence) (cs : List Claim) :
    review check_590508e1bd80_8 e cs = .matchesText ↔ applies check_590508e1bd80_8 e cs :=
  matches_iff check_590508e1bd80_8 e cs
example : tests check_590508e1bd80_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十六条（节选）　鼓励旅游者利用带薪年休假假期，错峰出行旅游。
政策表述与事项
-/
def check_590508e1bd80_16 : Rule := ⟨"", [.encourage], .none, "旅游者利用带薪年休假假期，错峰出行旅游"⟩
theorem rule_590508e1bd80_16 (e : Evidence) (cs : List Claim) :
    review check_590508e1bd80_16 e cs = .matchesText ↔ applies check_590508e1bd80_16 e cs :=
  matches_iff check_590508e1bd80_16 e cs
example : tests check_590508e1bd80_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第二十二条（节选）　鼓励各地根据本地实际，发展温泉旅游、沟域旅游、乡村旅游、工业旅游、文化旅游、海洋海岛旅游、生态旅游、研学旅游、休闲度假旅游等特色旅游产品。
政策表述与事项
-/
def check_590508e1bd80_22 : Rule := ⟨"", [.encourage], .none, "各地根据本地实际，发展温泉旅游、沟域旅游、乡村旅游、工业旅游、文化旅游、海洋海岛旅游、生态旅游、研学旅游、休闲度假旅游等特色旅游产品"⟩
theorem rule_590508e1bd80_22 (e : Evidence) (cs : List Claim) :
    review check_590508e1bd80_22 e cs = .matchesText ↔ applies check_590508e1bd80_22 e cs :=
  matches_iff check_590508e1bd80_22 e cs
example : tests check_590508e1bd80_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十五条（节选）　鼓励档案形成单位或者保管单位为社会利用档案创造条件，提供服务。
政策表述与事项
-/
def check_d721387f8041_25 : Rule := ⟨"", [.encourage], .none, "档案形成单位或者保管单位为社会利用档案创造条件，提供服务"⟩
theorem rule_d721387f8041_25 (e : Evidence) (cs : List Claim) :
    review check_d721387f8041_25 e cs = .matchesText ↔ applies check_d721387f8041_25 e cs :=
  matches_iff check_d721387f8041_25 e cs
example : tests check_d721387f8041_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十三条（节选）　鼓励、支持档案馆和机关、团体、企业事业单位以及其他组织加强收集和整理具有重要社会价值的档案数字资源，拓宽应用场景，推动档案数字资源在民生服务、政务服务、社会治理等领域的应用。
政策表述与事项
-/
def check_d721387f8041_33 : Rule := ⟨"", [.encourage, .support], .none, "档案馆和机关、团体、企业事业单位以及其他组织加强收集和整理具有重要社会价值的档案数字资源，拓宽应用场景，推动档案数字资源在民生服务、政务服务、社会治理等领域的应用"⟩
theorem rule_d721387f8041_33 (e : Evidence) (cs : List Claim) :
    review check_d721387f8041_33 e cs = .matchesText ↔ applies check_d721387f8041_33 e cs :=
  matches_iff check_d721387f8041_33 e cs
example : tests check_d721387f8041_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第二十三条（节选）　鼓励社会中介组织和行业自律组织为民办学校提供服务，促进民办学校依法自主办学。
政策表述与事项
-/
def check_91b213a26f54_23 : Rule := ⟨"", [.encourage], .none, "社会中介组织和行业自律组织为民办学校提供服务，促进民办学校依法自主办学"⟩
theorem rule_91b213a26f54_23 (e : Evidence) (cs : List Claim) :
    review check_91b213a26f54_23 e cs = .matchesText ↔ applies check_91b213a26f54_23 e cs :=
  matches_iff check_91b213a26f54_23 e cs
example : tests check_91b213a26f54_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第三十条（节选）　鼓励广播、电视、报纸、电信、网络等媒体播发或者刊登气象防灾减灾公益广告和科普宣传栏目，宣传气象灾害防御法律、法规、规章和科学知识。
政策表述与事项
-/
def check_bb2b6795256d_30 : Rule := ⟨"", [.encourage], .none, "广播、电视、报纸、电信、网络等媒体播发或者刊登气象防灾减灾公益广告和科普宣传栏目，宣传气象灾害防御法律、法规、规章和科学知识"⟩
theorem rule_bb2b6795256d_30 (e : Evidence) (cs : List Claim) :
    review check_bb2b6795256d_30 e cs = .matchesText ↔ applies check_bb2b6795256d_30 e cs :=
  matches_iff check_bb2b6795256d_30 e cs
example : tests check_bb2b6795256d_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第四条（节选）　鼓励农业综合开发和发展乡镇企业，加快小城镇建设，就地消化和吸纳农村剩余劳动力。
政策表述与事项
-/
def check_b3c01b660b25_4 : Rule := ⟨"", [.encourage], .none, "农业综合开发和发展乡镇企业，加快小城镇建设，就地消化和吸纳农村剩余劳动力"⟩
theorem rule_b3c01b660b25_4 (e : Evidence) (cs : List Claim) :
    review check_b3c01b660b25_4 e cs = .matchesText ↔ applies check_b3c01b660b25_4 e cs :=
  matches_iff check_b3c01b660b25_4 e cs
example : tests check_b3c01b660b25_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第六条（节选）　鼓励多渠道筹集资金，加快渔港建设步伐。
政策表述与事项
-/
def check_6749f98a0a72_6 : Rule := ⟨"", [.encourage], .none, "多渠道筹集资金，加快渔港建设步伐"⟩
theorem rule_6749f98a0a72_6 (e : Evidence) (cs : List Claim) :
    review check_6749f98a0a72_6 e cs = .matchesText ↔ applies check_6749f98a0a72_6 e cs :=
  matches_iff check_6749f98a0a72_6 e cs
example : tests check_6749f98a0a72_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二十四条（节选）　鼓励城乡基层自治组织坚持村（居）民会议、村（居）民代表会议制度，推进城乡社区协商制度化，发挥村（居）民议事会、理事会、恳谈会以及村（居）民评理说事点作用，畅通和规范群众诉求表达、利益协调、权益保障通道。
政策表述与事项
-/
def check_6eb7027b236e_24 : Rule := ⟨"", [.encourage], .none, "城乡基层自治组织坚持村（居）民会议、村（居）民代表会议制度，推进城乡社区协商制度化，发挥村（居）民议事会、理事会、恳谈会以及村（居）民评理说事点作用，畅通和规范群众诉求表达、利益协调、权益保障通道"⟩
theorem rule_6eb7027b236e_24 (e : Evidence) (cs : List Claim) :
    review check_6eb7027b236e_24 e cs = .matchesText ↔ applies check_6eb7027b236e_24 e cs :=
  matches_iff check_6eb7027b236e_24 e cs
example : tests check_6eb7027b236e_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第三十六条（节选）　鼓励和支持人民调解员、律师、法律服务工作者和德高望重的社会人士依托有关调解组织设立个人调解工作室，参与矛盾纠纷化解工作。
政策表述与事项
-/
def check_6eb7027b236e_36 : Rule := ⟨"", [.encourage, .support], .none, "人民调解员、律师、法律服务工作者和德高望重的社会人士依托有关调解组织设立个人调解工作室，参与矛盾纠纷化解工作"⟩
theorem rule_6eb7027b236e_36 (e : Evidence) (cs : List Claim) :
    review check_6eb7027b236e_36 e cs = .matchesText ↔ applies check_6eb7027b236e_36 e cs :=
  matches_iff check_6eb7027b236e_36 e cs
example : tests check_6eb7027b236e_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第三十五条（节选）　鼓励保险机构根据市场需求，开展知识产权侵权责任险、专利执行险、专利被侵权损失险等保险业务。
政策表述与事项
-/
def check_250f920bf3a6_35 : Rule := ⟨"", [.encourage], .none, "保险机构根据市场需求，开展知识产权侵权责任险、专利执行险、专利被侵权损失险等保险业务"⟩
theorem rule_250f920bf3a6_35 (e : Evidence) (cs : List Claim) :
    review check_250f920bf3a6_35 e cs = .matchesText ↔ applies check_250f920bf3a6_35 e cs :=
  matches_iff check_250f920bf3a6_35 e cs
example : tests check_250f920bf3a6_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第六条（节选）　鼓励市、县政府依托矿产资源优势发展资源精深加工产业，与矿山企业互相配套、协同发展，推进我省国家新型原材料基地建设。
政策表述与事项
-/
def check_df5549b40c7b_6 : Rule := ⟨"", [.encourage], .none, "市、县政府依托矿产资源优势发展资源精深加工产业，与矿山企业互相配套、协同发展，推进我省国家新型原材料基地建设"⟩
theorem rule_df5549b40c7b_6 (e : Evidence) (cs : List Claim) :
    review check_df5549b40c7b_6 e cs = .matchesText ↔ applies check_df5549b40c7b_6 e cs :=
  matches_iff check_df5549b40c7b_6 e cs
example : tests check_df5549b40c7b_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第三十条（节选）　鼓励企业、社会团体或者个人投资，对已关闭或者废弃矿山的地质环境进行治理恢复。
政策表述与事项
-/
def check_df5549b40c7b_30 : Rule := ⟨"", [.encourage], .none, "企业、社会团体或者个人投资，对已关闭或者废弃矿山的地质环境进行治理恢复"⟩
theorem rule_df5549b40c7b_30 (e : Evidence) (cs : List Claim) :
    review check_df5549b40c7b_30 e cs = .matchesText ↔ applies check_df5549b40c7b_30 e cs :=
  matches_iff check_df5549b40c7b_30 e cs
example : tests check_df5549b40c7b_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第十三条（节选）　鼓励市场信用信息采集单位按照约定向信用信息共享平台提供市场信用信息，并对其提供的信用信息的合法性、真实性、准确性负责。
政策表述与事项
-/
def check_3605e77d032a_13 : Rule := ⟨"", [.encourage], .none, "市场信用信息采集单位按照约定向信用信息共享平台提供市场信用信息，并对其提供的信用信息的合法性、真实性、准确性负责"⟩
theorem rule_3605e77d032a_13 (e : Evidence) (cs : List Claim) :
    review check_3605e77d032a_13 e cs = .matchesText ↔ applies check_3605e77d032a_13 e cs :=
  matches_iff check_3605e77d032a_13 e cs
example : tests check_3605e77d032a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三十三条（节选）　鼓励信用服务机构、行业协会、商会等组织开展信用评级评价，依据章程对守信主体采取提升会员级别等激励措施，对失信主体采取业内警告、行业内通报批评、公开谴责、取消会员资格等惩戒措施。
政策表述与事项
-/
def check_3605e77d032a_33 : Rule := ⟨"", [.encourage], .none, "信用服务机构、行业协会、商会等组织开展信用评级评价，依据章程对守信主体采取提升会员级别等激励措施，对失信主体采取业内警告、行业内通报批评、公开谴责、取消会员资格等惩戒措施"⟩
theorem rule_3605e77d032a_33 (e : Evidence) (cs : List Claim) :
    review check_3605e77d032a_33 e cs = .matchesText ↔ applies check_3605e77d032a_33 e cs :=
  matches_iff check_3605e77d032a_33 e cs
example : tests check_3605e77d032a_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第四十二条（节选）　鼓励开展信用理论研究和学术交流，引进高层次信用服务专业人才。
政策表述与事项
-/
def check_3605e77d032a_42 : Rule := ⟨"", [.encourage], .none, "开展信用理论研究和学术交流，引进高层次信用服务专业人才"⟩
theorem rule_3605e77d032a_42 (e : Evidence) (cs : List Claim) :
    review check_3605e77d032a_42 e cs = .matchesText ↔ applies check_3605e77d032a_42 e cs :=
  matches_iff check_3605e77d032a_42 e cs
example : tests check_3605e77d032a_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第三十条（节选）　鼓励和支持社会组织和个人依法设立学术交流、科学技术普及、人才举荐和奖励等专项基金，用于资助科协事业。
政策表述与事项
-/
def check_a273af02f0cb_30 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人依法设立学术交流、科学技术普及、人才举荐和奖励等专项基金，用于资助科协事业"⟩
theorem rule_a273af02f0cb_30 (e : Evidence) (cs : List Claim) :
    review check_a273af02f0cb_30 e cs = .matchesText ↔ applies check_a273af02f0cb_30 e cs :=
  matches_iff check_a273af02f0cb_30 e cs
example : tests check_a273af02f0cb_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十条（节选）　支持企业牵头组建创新联合体，建立遵循契约精神、市场目标明确、利益共享、风险共担的实质性产学研联盟，在技术攻关、平台建设、成果转化、人才培育等方面形成创新合力。
政策表述与事项
-/
def check_7cb127f765c1_10 : Rule := ⟨"", [.support], .none, "企业牵头组建创新联合体，建立遵循契约精神、市场目标明确、利益共享、风险共担的实质性产学研联盟，在技术攻关、平台建设、成果转化、人才培育等方面形成创新合力"⟩
theorem rule_7cb127f765c1_10 (e : Evidence) (cs : List Claim) :
    review check_7cb127f765c1_10 e cs = .matchesText ↔ applies check_7cb127f765c1_10 e cs :=
  matches_iff check_7cb127f765c1_10 e cs
example : tests check_7cb127f765c1_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十四条（节选）　鼓励高等院校、科研机构、企业建立以增加知识价值为导向的科技人才激励机制，完善岗位工资、绩效工资、协议工资、项目工资和年薪制等分配方式。
政策表述与事项
-/
def check_7cb127f765c1_34 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、企业建立以增加知识价值为导向的科技人才激励机制，完善岗位工资、绩效工资、协议工资、项目工资和年薪制等分配方式"⟩
theorem rule_7cb127f765c1_34 (e : Evidence) (cs : List Claim) :
    review check_7cb127f765c1_34 e cs = .matchesText ↔ applies check_7cb127f765c1_34 e cs :=
  matches_iff check_7cb127f765c1_34 e cs
example : tests check_7cb127f765c1_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十七条（节选）　引导全社会加大对科技创新的投入，研究与试验发展经费的年均增速不低于百分之七。
政策表述与事项
-/
def check_7cb127f765c1_47 : Rule := ⟨"", [.guide], .none, "全社会加大对科技创新的投入，研究与试验发展经费的年均增速不低于百分之七"⟩
theorem rule_7cb127f765c1_47 (e : Evidence) (cs : List Claim) :
    review check_7cb127f765c1_47 e cs = .matchesText ↔ applies check_7cb127f765c1_47 e cs :=
  matches_iff check_7cb127f765c1_47 e cs
example : tests check_7cb127f765c1_47 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十九条（节选）　支持商业银行在科技企业聚集地区设立科技支行，为科技企业提供专业化金融服务。
政策表述与事项
-/
def check_7cb127f765c1_49 : Rule := ⟨"", [.support], .none, "商业银行在科技企业聚集地区设立科技支行，为科技企业提供专业化金融服务"⟩
theorem rule_7cb127f765c1_49 (e : Evidence) (cs : List Claim) :
    review check_7cb127f765c1_49 e cs = .matchesText ↔ applies check_7cb127f765c1_49 e cs :=
  matches_iff check_7cb127f765c1_49 e cs
example : tests check_7cb127f765c1_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第五十条（节选）　鼓励保险机构创新产品和服务，为科技企业在产品研发、生产、销售各环节以及数据安全、知识产权保护等方面提供保险服务。
政策表述与事项
-/
def check_7cb127f765c1_50 : Rule := ⟨"", [.encourage], .none, "保险机构创新产品和服务，为科技企业在产品研发、生产、销售各环节以及数据安全、知识产权保护等方面提供保险服务"⟩
theorem rule_7cb127f765c1_50 (e : Evidence) (cs : List Claim) :
    review check_7cb127f765c1_50 e cs = .matchesText ↔ applies check_7cb127f765c1_50 e cs :=
  matches_iff check_7cb127f765c1_50 e cs
example : tests check_7cb127f765c1_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第二十七条（节选）　鼓励新建绿色建筑按照国家、省有关标准，配建雨水净化、渗透和收集利用系统，提高水资源的综合利用水平。
政策表述与事项
-/
def check_bed2fa4b6c06_27 : Rule := ⟨"", [.encourage], .none, "新建绿色建筑按照国家、省有关标准，配建雨水净化、渗透和收集利用系统，提高水资源的综合利用水平"⟩
theorem rule_bed2fa4b6c06_27 (e : Evidence) (cs : List Claim) :
    review check_bed2fa4b6c06_27 e cs = .matchesText ↔ applies check_bed2fa4b6c06_27 e cs :=
  matches_iff check_bed2fa4b6c06_27 e cs
example : tests check_bed2fa4b6c06_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十三条（节选）　鼓励社会组织和企业编制装配式建筑材料、部品部件、工程建设等相关配套标准，推行装配式建筑部品部件生产、安装施工、装饰装修等环节一体化集成设计。
政策表述与事项
-/
def check_bed2fa4b6c06_33 : Rule := ⟨"", [.encourage], .none, "社会组织和企业编制装配式建筑材料、部品部件、工程建设等相关配套标准，推行装配式建筑部品部件生产、安装施工、装饰装修等环节一体化集成设计"⟩
theorem rule_bed2fa4b6c06_33 (e : Evidence) (cs : List Claim) :
    review check_bed2fa4b6c06_33 e cs = .matchesText ↔ applies check_bed2fa4b6c06_33 e cs :=
  matches_iff check_bed2fa4b6c06_33 e cs
example : tests check_bed2fa4b6c06_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十五条（节选）　鼓励企业、高等院校、科研院所研究开发绿色建筑新技术、新工艺、新材料和新设备，将绿色建筑关键技术研发列入科技规划，促进绿色建筑科技成果转化，推动绿色建筑公共技术服务平台和研发机构建设。
政策表述与事项
-/
def check_bed2fa4b6c06_35 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研院所研究开发绿色建筑新技术、新工艺、新材料和新设备，将绿色建筑关键技术研发列入科技规划，促进绿色建筑科技成果转化，推动绿色建筑公共技术服务平台和研发机构建设"⟩
theorem rule_bed2fa4b6c06_35 (e : Evidence) (cs : List Claim) :
    review check_bed2fa4b6c06_35 e cs = .matchesText ↔ applies check_bed2fa4b6c06_35 e cs :=
  matches_iff check_bed2fa4b6c06_35 e cs
example : tests check_bed2fa4b6c06_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十八条（节选）　倡导社会爱心人士参与养老服务志愿活动，提倡建立健康老年人参与志愿互助服务。
政策表述与事项
-/
def check_02b3454c6206_38 : Rule := ⟨"", [.advocate], .none, "社会爱心人士参与养老服务志愿活动，提倡建立健康老年人参与志愿互助服务"⟩
theorem rule_02b3454c6206_38 (e : Evidence) (cs : List Claim) :
    review check_02b3454c6206_38 e cs = .matchesText ↔ applies check_02b3454c6206_38 e cs :=
  matches_iff check_02b3454c6206_38 e cs
example : tests check_02b3454c6206_38 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十一条（节选）　鼓励、倡导社会服务窗口对失能、半失能老年人提供上门服务。
政策表述与事项
-/
def check_02b3454c6206_41 : Rule := ⟨"", [.encourage, .advocate], .none, "社会服务窗口对失能、半失能老年人提供上门服务"⟩
theorem rule_02b3454c6206_41 (e : Evidence) (cs : List Claim) :
    review check_02b3454c6206_41 e cs = .matchesText ↔ applies check_02b3454c6206_41 e cs :=
  matches_iff check_02b3454c6206_41 e cs
example : tests check_02b3454c6206_41 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第七条（节选）　支持有条件的职业教育机构赴境外办学，服务本省企业对外贸易和对外投资，打造墨子工坊等国际职业教育品牌。
政策表述与资格
-/
def check_b0b24fbeb586_7 : Rule := ⟨"", [.support], .qualification "有条件的", "职业教育机构赴境外办学，服务本省企业对外贸易和对外投资，打造墨子工坊等国际职业教育品牌"⟩
theorem rule_b0b24fbeb586_7 (e : Evidence) (cs : List Claim) :
    review check_b0b24fbeb586_7 e cs = .matchesText ↔ applies check_b0b24fbeb586_7 e cs :=
  matches_iff check_b0b24fbeb586_7 e cs
example : tests check_b0b24fbeb586_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十四条（节选）　支持职业学校与企业在县域建设乡村振兴学院，开展高素质技术技能人才培养和农民培训。
政策表述与事项
-/
def check_b0b24fbeb586_14 : Rule := ⟨"", [.support], .none, "职业学校与企业在县域建设乡村振兴学院，开展高素质技术技能人才培养和农民培训"⟩
theorem rule_b0b24fbeb586_14 (e : Evidence) (cs : List Claim) :
    review check_b0b24fbeb586_14 e cs = .matchesText ↔ applies check_b0b24fbeb586_14 e cs :=
  matches_iff check_b0b24fbeb586_14 e cs
example : tests check_b0b24fbeb586_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十五条（节选）　支持开展面向残疾人的职业技能培训、职业规划和就业指导，帮助残疾人就业创业。
政策表述与事项
-/
def check_b0b24fbeb586_15 : Rule := ⟨"", [.support], .none, "开展面向残疾人的职业技能培训、职业规划和就业指导，帮助残疾人就业创业"⟩
theorem rule_b0b24fbeb586_15 (e : Evidence) (cs : List Claim) :
    review check_b0b24fbeb586_15 e cs = .matchesText ↔ applies check_b0b24fbeb586_15 e cs :=
  matches_iff check_b0b24fbeb586_15 e cs
example : tests check_b0b24fbeb586_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十一条（节选）　支持职业学校对接区域主导产业，深化与龙头企业合作，发挥职业学校与企业在职业教育产教融合中的主体作用，推动校企在资源统筹与共享、人才培养与交流、技术创新与服务、学生就业与创业等方面开展合作。
政策表述与事项
-/
def check_b0b24fbeb586_41 : Rule := ⟨"", [.support], .none, "职业学校对接区域主导产业，深化与龙头企业合作，发挥职业学校与企业在职业教育产教融合中的主体作用，推动校企在资源统筹与共享、人才培养与交流、技术创新与服务、学生就业与创业等方面开展合作"⟩
theorem rule_b0b24fbeb586_41 (e : Evidence) (cs : List Claim) :
    review check_b0b24fbeb586_41 e cs = .matchesText ↔ applies check_b0b24fbeb586_41 e cs :=
  matches_iff check_b0b24fbeb586_41 e cs
example : tests check_b0b24fbeb586_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十五条（节选）　支持职业学校联合企业、科研机构共建技术协同创新中心等产教融合创新平台，围绕产业关键技术、核心工艺和共性问题等开展协同创新，促进科技成果转化。
政策表述与事项
-/
def check_b0b24fbeb586_45 : Rule := ⟨"", [.support], .none, "职业学校联合企业、科研机构共建技术协同创新中心等产教融合创新平台，围绕产业关键技术、核心工艺和共性问题等开展协同创新，促进科技成果转化"⟩
theorem rule_b0b24fbeb586_45 (e : Evidence) (cs : List Claim) :
    review check_b0b24fbeb586_45 e cs = .matchesText ↔ applies check_b0b24fbeb586_45 e cs :=
  matches_iff check_b0b24fbeb586_45 e cs
example : tests check_b0b24fbeb586_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第二十八条（节选）　鼓励生活消费领域采用节能产品，合理、节约使用能源。
政策表述与事项
-/
def check_4aae65160395_28 : Rule := ⟨"", [.encourage], .none, "生活消费领域采用节能产品，合理、节约使用能源"⟩
theorem rule_4aae65160395_28 (e : Evidence) (cs : List Claim) :
    review check_4aae65160395_28 e cs = .matchesText ↔ applies check_4aae65160395_28 e cs :=
  matches_iff check_4aae65160395_28 e cs
example : tests check_4aae65160395_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第三条（节选）　鼓励、支持快递企业发展，推进快递服务体系建设。
政策表述与事项
-/
def check_d654b16c1caf_3 : Rule := ⟨"", [.encourage, .support], .none, "快递企业发展，推进快递服务体系建设"⟩
theorem rule_d654b16c1caf_3 (e : Evidence) (cs : List Claim) :
    review check_d654b16c1caf_3 e cs = .matchesText ↔ applies check_d654b16c1caf_3 e cs :=
  matches_iff check_d654b16c1caf_3 e cs
example : tests check_d654b16c1caf_3 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第七条（节选）　鼓励公民、法人和其他社会组织通过调查、保存、委托政府收藏、捐资捐赠、展示、展演以及志愿服务等方式，开展非物质文化遗产保护活动。
政策表述与事项
-/
def check_2465e5b3a339_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他社会组织通过调查、保存、委托政府收藏、捐资捐赠、展示、展演以及志愿服务等方式，开展非物质文化遗产保护活动"⟩
theorem rule_2465e5b3a339_7 (e : Evidence) (cs : List Claim) :
    review check_2465e5b3a339_7 e cs = .matchesText ↔ applies check_2465e5b3a339_7 e cs :=
  matches_iff check_2465e5b3a339_7 e cs
example : tests check_2465e5b3a339_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第二十九条（节选）　鼓励公民、法人和其他组织自筹资金，建立非物质文化遗产展示、传承等场所。
政策表述与事项
-/
def check_2465e5b3a339_29 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织自筹资金，建立非物质文化遗产展示、传承等场所"⟩
theorem rule_2465e5b3a339_29 (e : Evidence) (cs : List Claim) :
    review check_2465e5b3a339_29 e cs = .matchesText ↔ applies check_2465e5b3a339_29 e cs :=
  matches_iff check_2465e5b3a339_29 e cs
example : tests check_2465e5b3a339_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第十六条（节选）　鼓励餐饮服务提供者通过透明式、开放式厨房、参观通道或者视频等形式公开食品加工制作过程，公示食品原料及其来源等信息，接受社会监督。
政策表述与事项
-/
def check_7eb974fe22eb_16 : Rule := ⟨"", [.encourage], .none, "餐饮服务提供者通过透明式、开放式厨房、参观通道或者视频等形式公开食品加工制作过程，公示食品原料及其来源等信息，接受社会监督"⟩
theorem rule_7eb974fe22eb_16 (e : Evidence) (cs : List Claim) :
    review check_7eb974fe22eb_16 e cs = .matchesText ↔ applies check_7eb974fe22eb_16 e cs :=
  matches_iff check_7eb974fe22eb_16 e cs
example : tests check_7eb974fe22eb_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第二十八条（节选）　鼓励零售市场配备检验设备和检验人员，或者委托具有资质的食品检验机构，进行食用农产品抽样检验。
政策表述与事项
-/
def check_7eb974fe22eb_28 : Rule := ⟨"", [.encourage], .none, "零售市场配备检验设备和检验人员，或者委托具有资质的食品检验机构，进行食用农产品抽样检验"⟩
theorem rule_7eb974fe22eb_28 (e : Evidence) (cs : List Claim) :
    review check_7eb974fe22eb_28 e cs = .matchesText ↔ applies check_7eb974fe22eb_28 e cs :=
  matches_iff check_7eb974fe22eb_28 e cs
example : tests check_7eb974fe22eb_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
