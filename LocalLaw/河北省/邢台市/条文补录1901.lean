import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第二十五条（节选）　鼓励、支持传统村落与周边自然景观、历史文化资源、红色革命遗迹等进行整合利用，在保护传统建筑、传统文化、红色文化的基础上，科学利用自然、文化资源，发展乡村旅游，促进农民增收和村庄的发展。
政策表述与事项
-/
def check_4c5890a747ac_25 : Rule := ⟨"", [.encourage, .support], .none, "传统村落与周边自然景观、历史文化资源、红色革命遗迹等进行整合利用，在保护传统建筑、传统文化、红色文化的基础上，科学利用自然、文化资源，发展乡村旅游，促进农民增收和村庄的发展"⟩
theorem rule_4c5890a747ac_25 (e : Evidence) (cs : List Claim) :
    review check_4c5890a747ac_25 e cs = .matchesText ↔ applies check_4c5890a747ac_25 e cs :=
  matches_iff check_4c5890a747ac_25 e cs
example : tests check_4c5890a747ac_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第二十一条（节选）　鼓励和支持市、县级人民政府消防救援机构构建以远程监管、移动监管和预警防控为特征的工作模式，动态掌握住宅小区火灾隐患排查整治情况，提升火灾预防和扑救能力。
政策表述与事项
-/
def check_7ea45063f623_21 : Rule := ⟨"", [.encourage, .support], .none, "市、县级人民政府消防救援机构构建以远程监管、移动监管和预警防控为特征的工作模式，动态掌握住宅小区火灾隐患排查整治情况，提升火灾预防和扑救能力"⟩
theorem rule_7ea45063f623_21 (e : Evidence) (cs : List Claim) :
    review check_7ea45063f623_21 e cs = .matchesText ↔ applies check_7ea45063f623_21 e cs :=
  matches_iff check_7ea45063f623_21 e cs
example : tests check_7ea45063f623_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第三十条（节选）　鼓励和支持学校以及其他相关社会组织开设古建筑维护、修缮相关专业或者课程，培养专业技术人才。
政策表述与事项
-/
def check_30d470be526d_30 : Rule := ⟨"", [.encourage, .support], .none, "学校以及其他相关社会组织开设古建筑维护、修缮相关专业或者课程，培养专业技术人才"⟩
theorem rule_30d470be526d_30 (e : Evidence) (cs : List Claim) :
    review check_30d470be526d_30 e cs = .matchesText ↔ applies check_30d470be526d_30 e cs :=
  matches_iff check_30d470be526d_30 e cs
example : tests check_30d470be526d_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第九条（节选）　鼓励和倡导城乡生活垃圾分类投放。
政策表述与事项
-/
def check_46c7c08395e7_9 : Rule := ⟨"", [.encourage, .advocate], .none, "城乡生活垃圾分类投放"⟩
theorem rule_46c7c08395e7_9 (e : Evidence) (cs : List Claim) :
    review check_46c7c08395e7_9 e cs = .matchesText ↔ applies check_46c7c08395e7_9 e cs :=
  matches_iff check_46c7c08395e7_9 e cs
example : tests check_46c7c08395e7_9 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十七条（节选）　鼓励通过市场化方式，选择承担城乡生活垃圾处理一体化工作的企业。
政策表述与方式
-/
def check_46c7c08395e7_17 : Rule := ⟨"", [.encourage], .method "通过市场化方式", "选择承担城乡生活垃圾处理一体化工作的企业"⟩
theorem rule_46c7c08395e7_17 (e : Evidence) (cs : List Claim) :
    review check_46c7c08395e7_17 e cs = .matchesText ↔ applies check_46c7c08395e7_17 e cs :=
  matches_iff check_46c7c08395e7_17 e cs
example : tests check_46c7c08395e7_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第七条（节选）　鼓励和支持市、县级人民政府探索建立家庭教育工作联合机制，对相关单位家庭教育工作进行统筹协调、定期督导、推动落实。
政策表述与事项
-/
def check_bae0cf870a55_7 : Rule := ⟨"", [.encourage, .support], .none, "市、县级人民政府探索建立家庭教育工作联合机制，对相关单位家庭教育工作进行统筹协调、定期督导、推动落实"⟩
theorem rule_bae0cf870a55_7 (e : Evidence) (cs : List Claim) :
    review check_bae0cf870a55_7 e cs = .matchesText ↔ applies check_bae0cf870a55_7 e cs :=
  matches_iff check_bae0cf870a55_7 e cs
example : tests check_bae0cf870a55_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第二十五条（节选）　鼓励高等学校、科研机构等开展家庭教育理论和实践研究，积极推进家庭教育专家队伍建设。
政策表述与事项
-/
def check_bae0cf870a55_25 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构等开展家庭教育理论和实践研究，积极推进家庭教育专家队伍建设"⟩
theorem rule_bae0cf870a55_25 (e : Evidence) (cs : List Claim) :
    review check_bae0cf870a55_25 e cs = .matchesText ↔ applies check_bae0cf870a55_25 e cs :=
  matches_iff check_bae0cf870a55_25 e cs
example : tests check_bae0cf870a55_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第四十四条（节选）　鼓励和支持社会力量建设家风馆、家风文化广场、家庭教育会堂等家教家风基地和场所，开展家教家风宣传教育和实践活动。
政策表述与事项
-/
def check_bae0cf870a55_44 : Rule := ⟨"", [.encourage, .support], .none, "社会力量建设家风馆、家风文化广场、家庭教育会堂等家教家风基地和场所，开展家教家风宣传教育和实践活动"⟩
theorem rule_bae0cf870a55_44 (e : Evidence) (cs : List Claim) :
    review check_bae0cf870a55_44 e cs = .matchesText ↔ applies check_bae0cf870a55_44 e cs :=
  matches_iff check_bae0cf870a55_44 e cs
example : tests check_bae0cf870a55_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第十三条（节选）　鼓励和支持社会资本投入工业企业大气环境治理领域，推行大气污染第三方治理，提高治理专业化水平和治理效果。
政策表述与事项
-/
def check_f05aa59b9a07_13 : Rule := ⟨"", [.encourage, .support], .none, "社会资本投入工业企业大气环境治理领域，推行大气污染第三方治理，提高治理专业化水平和治理效果"⟩
theorem rule_f05aa59b9a07_13 (e : Evidence) (cs : List Claim) :
    review check_f05aa59b9a07_13 e cs = .matchesText ↔ applies check_f05aa59b9a07_13 e cs :=
  matches_iff check_f05aa59b9a07_13 e cs
example : tests check_f05aa59b9a07_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第三十二条（节选）　鼓励开展工业文艺作品创作、展览、科普和爱国主义教育等活动，大力弘扬工匠精神、劳模精神和企业家精神。
政策表述与事项
-/
def check_fe9b8ebaac3c_32 : Rule := ⟨"", [.encourage], .none, "开展工业文艺作品创作、展览、科普和爱国主义教育等活动，大力弘扬工匠精神、劳模精神和企业家精神"⟩
theorem rule_fe9b8ebaac3c_32 (e : Evidence) (cs : List Claim) :
    review check_fe9b8ebaac3c_32 e cs = .matchesText ↔ applies check_fe9b8ebaac3c_32 e cs :=
  matches_iff check_fe9b8ebaac3c_32 e cs
example : tests check_fe9b8ebaac3c_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第三十三条（节选）　鼓励建设创意产业园、主题博物馆、主题文化广场、遗址公园、特色小镇（街区）等，发掘整理、展示利用工业遗产，促进工业遗产的生态可持续发展。
政策表述与事项
-/
def check_fe9b8ebaac3c_33 : Rule := ⟨"", [.encourage], .none, "建设创意产业园、主题博物馆、主题文化广场、遗址公园、特色小镇（街区）等，发掘整理、展示利用工业遗产，促进工业遗产的生态可持续发展"⟩
theorem rule_fe9b8ebaac3c_33 (e : Evidence) (cs : List Claim) :
    review check_fe9b8ebaac3c_33 e cs = .matchesText ↔ applies check_fe9b8ebaac3c_33 e cs :=
  matches_iff check_fe9b8ebaac3c_33 e cs
example : tests check_fe9b8ebaac3c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第三十四条（节选）　支持开发具有生产流程体验、历史人文与科普教育、特色产品推广等功能的工业旅游项目，完善基础设施和配套服务，打造具有地域和行业特色的工业旅游线路。
政策表述与事项
-/
def check_fe9b8ebaac3c_34 : Rule := ⟨"", [.support], .none, "开发具有生产流程体验、历史人文与科普教育、特色产品推广等功能的工业旅游项目，完善基础设施和配套服务，打造具有地域和行业特色的工业旅游线路"⟩
theorem rule_fe9b8ebaac3c_34 (e : Evidence) (cs : List Claim) :
    review check_fe9b8ebaac3c_34 e cs = .matchesText ↔ applies check_fe9b8ebaac3c_34 e cs :=
  matches_iff check_fe9b8ebaac3c_34 e cs
example : tests check_fe9b8ebaac3c_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第三十七条（节选）　鼓励开展工业遗产保护与利用的学术研究和交流，加强工业遗产资源调查，挖掘工业遗产价值，提升工业遗产保护利用水平和能力。
政策表述与事项
-/
def check_fe9b8ebaac3c_37 : Rule := ⟨"", [.encourage], .none, "开展工业遗产保护与利用的学术研究和交流，加强工业遗产资源调查，挖掘工业遗产价值，提升工业遗产保护利用水平和能力"⟩
theorem rule_fe9b8ebaac3c_37 (e : Evidence) (cs : List Claim) :
    review check_fe9b8ebaac3c_37 e cs = .matchesText ↔ applies check_fe9b8ebaac3c_37 e cs :=
  matches_iff check_fe9b8ebaac3c_37 e cs
example : tests check_fe9b8ebaac3c_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第七条（节选）　支持快递企业依法利用旧厂房、仓库及其他存量土地资源，建设快递经营所需的集散中心、分拣中心。
政策表述与事项
-/
def check_34e1cbc683f0_7 : Rule := ⟨"", [.support], .none, "快递企业依法利用旧厂房、仓库及其他存量土地资源，建设快递经营所需的集散中心、分拣中心"⟩
theorem rule_34e1cbc683f0_7 (e : Evidence) (cs : List Claim) :
    review check_34e1cbc683f0_7 e cs = .matchesText ↔ applies check_34e1cbc683f0_7 e cs :=
  matches_iff check_34e1cbc683f0_7 e cs
example : tests check_34e1cbc683f0_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第十一条（节选）　鼓励快递企业、电子商务企业与社区（农村）便民服务站、村邮站、连锁商业机构、便利店、物业服务企业、学校等开展合作，共同参与快递末端服务设施的建设和运营管理，提供集约化、便利化配送服务。
政策表述与事项
-/
def check_34e1cbc683f0_11 : Rule := ⟨"", [.encourage], .none, "快递企业、电子商务企业与社区（农村）便民服务站、村邮站、连锁商业机构、便利店、物业服务企业、学校等开展合作，共同参与快递末端服务设施的建设和运营管理，提供集约化、便利化配送服务"⟩
theorem rule_34e1cbc683f0_11 (e : Evidence) (cs : List Claim) :
    review check_34e1cbc683f0_11 e cs = .matchesText ↔ applies check_34e1cbc683f0_11 e cs :=
  matches_iff check_34e1cbc683f0_11 e cs
example : tests check_34e1cbc683f0_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第十二条（节选）　鼓励快递企业与电子商务、仓储物流、商贸流通等企业采取合作共用末端配送网络等方式，开展共同配送、集中配送，降低乡村末端寄递成本。
政策表述与事项
-/
def check_34e1cbc683f0_12 : Rule := ⟨"", [.encourage], .none, "快递企业与电子商务、仓储物流、商贸流通等企业采取合作共用末端配送网络等方式，开展共同配送、集中配送，降低乡村末端寄递成本"⟩
theorem rule_34e1cbc683f0_12 (e : Evidence) (cs : List Claim) :
    review check_34e1cbc683f0_12 e cs = .matchesText ↔ applies check_34e1cbc683f0_12 e cs :=
  matches_iff check_34e1cbc683f0_12 e cs
example : tests check_34e1cbc683f0_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十一条（节选）　鼓励和支持国家机关、企事业单位以及其他组织在非工作时间开放内部停车场、运动场所和厕所，以及利用本单位场所、设施设立爱心服务点，为环卫工人、公益志愿服务者提供饮用茶水、加热饭菜、遮风避雨等便利服务。
政策表述与事项
-/
def check_21bfd8a7fbb4_11 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位以及其他组织在非工作时间开放内部停车场、运动场所和厕所，以及利用本单位场所、设施设立爱心服务点，为环卫工人、公益志愿服务者提供饮用茶水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_21bfd8a7fbb4_11 (e : Evidence) (cs : List Claim) :
    review check_21bfd8a7fbb4_11 e cs = .matchesText ↔ applies check_21bfd8a7fbb4_11 e cs :=
  matches_iff check_21bfd8a7fbb4_11 e cs
example : tests check_21bfd8a7fbb4_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十条（节选）　鼓励相关单位和部门组织开展时代楷模、道德模范、身边好人、最美人物、优秀志愿者等先进典型选树和宣传活动，激励城乡居民争做文明有礼先进典型。
政策表述与事项
-/
def check_21bfd8a7fbb4_20 : Rule := ⟨"", [.encourage], .none, "相关单位和部门组织开展时代楷模、道德模范、身边好人、最美人物、优秀志愿者等先进典型选树和宣传活动，激励城乡居民争做文明有礼先进典型"⟩
theorem rule_21bfd8a7fbb4_20 (e : Evidence) (cs : List Claim) :
    review check_21bfd8a7fbb4_20 e cs = .matchesText ↔ applies check_21bfd8a7fbb4_20 e cs :=
  matches_iff check_21bfd8a7fbb4_20 e cs
example : tests check_21bfd8a7fbb4_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十三条（节选）　鼓励、支持、引导国家机关、企事业单位和其他组织在本单位通过设置文明行为宣传栏、荣誉墙、提示牌等方式参与文明行为宣传。
政策表述与事项
-/
def check_21bfd8a7fbb4_23 : Rule := ⟨"", [.encourage, .support, .guide], .none, "国家机关、企事业单位和其他组织在本单位通过设置文明行为宣传栏、荣誉墙、提示牌等方式参与文明行为宣传"⟩
theorem rule_21bfd8a7fbb4_23 (e : Evidence) (cs : List Claim) :
    review check_21bfd8a7fbb4_23 e cs = .matchesText ↔ applies check_21bfd8a7fbb4_23 e cs :=
  matches_iff check_21bfd8a7fbb4_23 e cs
example : tests check_21bfd8a7fbb4_23 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十条（节选）　鼓励市场主体在经济社会活动中主动应用信用报告、信用评价等信用产品，降低商务运行成本，维护诚信履约、公平竞争的良好营商环境。
政策表述与事项
-/
def check_14e16e130e0d_10 : Rule := ⟨"", [.encourage], .none, "市场主体在经济社会活动中主动应用信用报告、信用评价等信用产品，降低商务运行成本，维护诚信履约、公平竞争的良好营商环境"⟩
theorem rule_14e16e130e0d_10 (e : Evidence) (cs : List Claim) :
    review check_14e16e130e0d_10 e cs = .matchesText ↔ applies check_14e16e130e0d_10 e cs :=
  matches_iff check_14e16e130e0d_10 e cs
example : tests check_14e16e130e0d_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第二十六条（节选）　鼓励和支持邢窑陶瓷产品的研发和创意设计，加强各类工艺、美术、设计等相关专业人才与陶瓷企业的产学研联合，通过融合现代技术、现代设计和其他工艺美术技艺等方法，促进邢台地方特色历史文化和科技、时尚等现代元素融入陶瓷产品，丰富邢窑传统工艺和烧制技艺。
政策表述与事项
-/
def check_fe77a4f81f68_26 : Rule := ⟨"", [.encourage, .support], .none, "邢窑陶瓷产品的研发和创意设计，加强各类工艺、美术、设计等相关专业人才与陶瓷企业的产学研联合，通过融合现代技术、现代设计和其他工艺美术技艺等方法，促进邢台地方特色历史文化和科技、时尚等现代元素融入陶瓷产品，丰富邢窑传统工艺和烧制技艺"⟩
theorem rule_fe77a4f81f68_26 (e : Evidence) (cs : List Claim) :
    review check_fe77a4f81f68_26 e cs = .matchesText ↔ applies check_fe77a4f81f68_26 e cs :=
  matches_iff check_fe77a4f81f68_26 e cs
example : tests check_fe77a4f81f68_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第三十条（节选）　鼓励自然人、法人和非法人组织根据历史文化街区、名镇名村和传统村落、历史建筑等的自身特点和周边区域的功能定位，开设邢窑文化展示、传习等场所，开展邢窑文化宣传、推介等活动。
政策表述与事项
-/
def check_fe77a4f81f68_30 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织根据历史文化街区、名镇名村和传统村落、历史建筑等的自身特点和周边区域的功能定位，开设邢窑文化展示、传习等场所，开展邢窑文化宣传、推介等活动"⟩
theorem rule_fe77a4f81f68_30 (e : Evidence) (cs : List Claim) :
    review check_fe77a4f81f68_30 e cs = .matchesText ↔ applies check_fe77a4f81f68_30 e cs :=
  matches_iff check_fe77a4f81f68_30 e cs
example : tests check_fe77a4f81f68_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
