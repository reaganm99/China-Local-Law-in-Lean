import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第九条（节选）　鼓励企业、科研院所、高等学校等单位建立和完善专利管理制度和专利技术转化激励机制，增加专利工作经费和专利技术转化投入，将发明专利的拥有量及运用情况纳入绩效考核内容。
政策表述与事项
-/
def check_917fbf72c0e2_9 : Rule := ⟨"", [.encourage], .none, "企业、科研院所、高等学校等单位建立和完善专利管理制度和专利技术转化激励机制，增加专利工作经费和专利技术转化投入，将发明专利的拥有量及运用情况纳入绩效考核内容"⟩
theorem rule_917fbf72c0e2_9 (e : Evidence) (cs : List Claim) :
    review check_917fbf72c0e2_9 e cs = .matchesText ↔ applies check_917fbf72c0e2_9 e cs :=
  matches_iff check_917fbf72c0e2_9 e cs
example : tests check_917fbf72c0e2_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第三十八条（节选）　鼓励中医药机构开展中医药对外合作、文化传播和服务贸易，设立中医药海外中心、国际合作基地和服务出口基地，推动中医药开放发展。
政策表述与事项
-/
def check_bcead7c4429f_38 : Rule := ⟨"", [.encourage], .none, "中医药机构开展中医药对外合作、文化传播和服务贸易，设立中医药海外中心、国际合作基地和服务出口基地，推动中医药开放发展"⟩
theorem rule_bcead7c4429f_38 (e : Evidence) (cs : List Claim) :
    review check_bcead7c4429f_38 e cs = .matchesText ↔ applies check_bcead7c4429f_38 e cs :=
  matches_iff check_bcead7c4429f_38 e cs
example : tests check_bcead7c4429f_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四条（节选）　鼓励和支持乡镇人民代表大会及其主席团推广和运用信息技术，提高会议效率和工作质量，为代表履职提供便利和服务。
政策表述与事项
-/
def check_adb3eff7335a_4 : Rule := ⟨"", [.encourage, .support], .none, "乡镇人民代表大会及其主席团推广和运用信息技术，提高会议效率和工作质量，为代表履职提供便利和服务"⟩
theorem rule_adb3eff7335a_4 (e : Evidence) (cs : List Claim) :
    review check_adb3eff7335a_4 e cs = .matchesText ↔ applies check_adb3eff7335a_4 e cs :=
  matches_iff check_adb3eff7335a_4 e cs
example : tests check_adb3eff7335a_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第二十条（节选）　鼓励人力资源服务机构按照国家和省有关规定，开展数字技术与人力资源服务融合，培育人岗智能匹配、人力资源素质智能测评、人力资源智能规划等新服务。
政策表述与事项
-/
def check_39fb2ca919f5_20 : Rule := ⟨"", [.encourage], .none, "人力资源服务机构按照国家和省有关规定，开展数字技术与人力资源服务融合，培育人岗智能匹配、人力资源素质智能测评、人力资源智能规划等新服务"⟩
theorem rule_39fb2ca919f5_20 (e : Evidence) (cs : List Claim) :
    review check_39fb2ca919f5_20 e cs = .matchesText ↔ applies check_39fb2ca919f5_20 e cs :=
  matches_iff check_39fb2ca919f5_20 e cs
example : tests check_39fb2ca919f5_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第二十一条（节选）　鼓励和支持人力资源服务机构与企业、高等学校、科研院所、中等职业学校、技工学校、社会组织等开展合作，促进人力资源的供求对接、合理配置。
政策表述与事项
-/
def check_39fb2ca919f5_21 : Rule := ⟨"", [.encourage, .support], .none, "人力资源服务机构与企业、高等学校、科研院所、中等职业学校、技工学校、社会组织等开展合作，促进人力资源的供求对接、合理配置"⟩
theorem rule_39fb2ca919f5_21 (e : Evidence) (cs : List Claim) :
    review check_39fb2ca919f5_21 e cs = .matchesText ↔ applies check_39fb2ca919f5_21 e cs :=
  matches_iff check_39fb2ca919f5_21 e cs
example : tests check_39fb2ca919f5_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第六条（节选）　鼓励国内外人才通过调动、应聘、兼职、技术入股、租赁等方式，为本省经济和社会发展提供服务。
政策表述与事项
-/
def check_e0cc60f4ad96_6 : Rule := ⟨"", [.encourage], .none, "国内外人才通过调动、应聘、兼职、技术入股、租赁等方式，为本省经济和社会发展提供服务"⟩
theorem rule_e0cc60f4ad96_6 (e : Evidence) (cs : List Claim) :
    review check_e0cc60f4ad96_6 e cs = .matchesText ↔ applies check_e0cc60f4ad96_6 e cs :=
  matches_iff check_e0cc60f4ad96_6 e cs
example : tests check_e0cc60f4ad96_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第五条（节选）　鼓励和支持各地区、各部门结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施；
政策表述与事项
-/
def check_1d01b2bea735_5 : Rule := ⟨"", [.encourage, .support], .none, "各地区、各部门结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施"⟩
theorem rule_1d01b2bea735_5 (e : Evidence) (cs : List Claim) :
    review check_1d01b2bea735_5 e cs = .matchesText ↔ applies check_1d01b2bea735_5 e cs :=
  matches_iff check_1d01b2bea735_5 e cs
example : tests check_1d01b2bea735_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第二十六条（节选）　鼓励利用传统建筑开设村史馆、博物馆、陈列馆、纪念馆、工作室、农村书屋、非物质文化遗产传习所、传统工艺作坊、传统商铺等场所，展示历史文化遗产。
政策表述与事项
-/
def check_21c924dc56f4_26 : Rule := ⟨"", [.encourage], .none, "利用传统建筑开设村史馆、博物馆、陈列馆、纪念馆、工作室、农村书屋、非物质文化遗产传习所、传统工艺作坊、传统商铺等场所，展示历史文化遗产"⟩
theorem rule_21c924dc56f4_26 (e : Evidence) (cs : List Claim) :
    review check_21c924dc56f4_26 e cs = .matchesText ↔ applies check_21c924dc56f4_26 e cs :=
  matches_iff check_21c924dc56f4_26 e cs
example : tests check_21c924dc56f4_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第八条（节选）　鼓励科研机构、高等院校、企业等开展体育发展相关领域的科学研究，加强科技创新和成果转化，推广先进、实用的体育科技成果。
政策表述与事项
-/
def check_87760d182a8a_8 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校、企业等开展体育发展相关领域的科学研究，加强科技创新和成果转化，推广先进、实用的体育科技成果"⟩
theorem rule_87760d182a8a_8 (e : Evidence) (cs : List Claim) :
    review check_87760d182a8a_8 e cs = .matchesText ↔ applies check_87760d182a8a_8 e cs :=
  matches_iff check_87760d182a8a_8 e cs
example : tests check_87760d182a8a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第十六条（节选）　鼓励体育企业、各类体育俱乐部、民间健身团队等体育组织，依法向公众提供公共体育服务，推动开展全民健身活动。
政策表述与事项
-/
def check_87760d182a8a_16 : Rule := ⟨"", [.encourage], .none, "体育企业、各类体育俱乐部、民间健身团队等体育组织，依法向公众提供公共体育服务，推动开展全民健身活动"⟩
theorem rule_87760d182a8a_16 (e : Evidence) (cs : List Claim) :
    review check_87760d182a8a_16 e cs = .matchesText ↔ applies check_87760d182a8a_16 e cs :=
  matches_iff check_87760d182a8a_16 e cs
example : tests check_87760d182a8a_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第三十三条（节选）　支持社会资本依法开办各类运动康复机构，为竞技体育提供体能、康复、科研、心理、营养等运动训练复合型保障服务。
政策表述与事项
-/
def check_87760d182a8a_33 : Rule := ⟨"", [.support], .none, "社会资本依法开办各类运动康复机构，为竞技体育提供体能、康复、科研、心理、营养等运动训练复合型保障服务"⟩
theorem rule_87760d182a8a_33 (e : Evidence) (cs : List Claim) :
    review check_87760d182a8a_33 e cs = .matchesText ↔ applies check_87760d182a8a_33 e cs :=
  matches_iff check_87760d182a8a_33 e cs
example : tests check_87760d182a8a_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第三十九条（节选）　鼓励社会资本通过参与全民健身、建设体育场地设施、开发体育产品、开展体育项目经营、组建职业俱乐部、开发赛事资源等方式，投资体育产业。
政策表述与事项
-/
def check_87760d182a8a_39 : Rule := ⟨"", [.encourage], .none, "社会资本通过参与全民健身、建设体育场地设施、开发体育产品、开展体育项目经营、组建职业俱乐部、开发赛事资源等方式，投资体育产业"⟩
theorem rule_87760d182a8a_39 (e : Evidence) (cs : List Claim) :
    review check_87760d182a8a_39 e cs = .matchesText ↔ applies check_87760d182a8a_39 e cs :=
  matches_iff check_87760d182a8a_39 e cs
example : tests check_87760d182a8a_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第四十九条（节选）　鼓励利用集体建设用地等资源，规划建设农村公共健身场地、体育指导站点。
政策表述与事项
-/
def check_87760d182a8a_49 : Rule := ⟨"", [.encourage], .none, "利用集体建设用地等资源，规划建设农村公共健身场地、体育指导站点"⟩
theorem rule_87760d182a8a_49 (e : Evidence) (cs : List Claim) :
    review check_87760d182a8a_49 e cs = .matchesText ↔ applies check_87760d182a8a_49 e cs :=
  matches_iff check_87760d182a8a_49 e cs
example : tests check_87760d182a8a_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第六条（节选）　鼓励利用清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料。
政策表述与事项
-/
def check_e238e6cd1021_6 : Rule := ⟨"", [.encourage], .none, "利用清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料"⟩
theorem rule_e238e6cd1021_6 (e : Evidence) (cs : List Claim) :
    review check_e238e6cd1021_6 e cs = .matchesText ↔ applies check_e238e6cd1021_6 e cs :=
  matches_iff check_e238e6cd1021_6 e cs
example : tests check_e238e6cd1021_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第十五条（节选）　鼓励省级以上开发区为初创期科技企业和科技成果转化项目提供孵化场地、投融资对接、技术对接、管理咨询等服务，推动科技成果转化。
政策表述与事项
-/
def check_fdba6997c789_15 : Rule := ⟨"", [.encourage], .none, "省级以上开发区为初创期科技企业和科技成果转化项目提供孵化场地、投融资对接、技术对接、管理咨询等服务，推动科技成果转化"⟩
theorem rule_fdba6997c789_15 (e : Evidence) (cs : List Claim) :
    review check_fdba6997c789_15 e cs = .matchesText ↔ applies check_fdba6997c789_15 e cs :=
  matches_iff check_fdba6997c789_15 e cs
example : tests check_fdba6997c789_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二十条（节选）　支持农业科技园区建设成果转化和产业孵化机构，培训农业科技创新创业人才，培育农业高新技术企业群。
政策表述与事项
-/
def check_fdba6997c789_20 : Rule := ⟨"", [.support], .none, "农业科技园区建设成果转化和产业孵化机构，培训农业科技创新创业人才，培育农业高新技术企业群"⟩
theorem rule_fdba6997c789_20 (e : Evidence) (cs : List Claim) :
    review check_fdba6997c789_20 e cs = .matchesText ↔ applies check_fdba6997c789_20 e cs :=
  matches_iff check_fdba6997c789_20 e cs
example : tests check_fdba6997c789_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第十九条（节选）　鼓励和支持信用服务机构依法采集、整合信用信息，为社会提供信用征信、评估评级、信用管理等服务。
政策表述与事项
-/
def check_5116096802ad_19 : Rule := ⟨"", [.encourage, .support], .none, "信用服务机构依法采集、整合信用信息，为社会提供信用征信、评估评级、信用管理等服务"⟩
theorem rule_5116096802ad_19 (e : Evidence) (cs : List Claim) :
    review check_5116096802ad_19 e cs = .matchesText ↔ applies check_5116096802ad_19 e cs :=
  matches_iff check_5116096802ad_19 e cs
example : tests check_5116096802ad_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第二十五条（节选）　鼓励和支持企业、高等院校、科研机构联合研究、开发、推广信息技术产品和服务，推进创新成果的产业化。
政策表述与事项
-/
def check_5116096802ad_25 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构联合研究、开发、推广信息技术产品和服务，推进创新成果的产业化"⟩
theorem rule_5116096802ad_25 (e : Evidence) (cs : List Claim) :
    review check_5116096802ad_25 e cs = .matchesText ↔ applies check_5116096802ad_25 e cs :=
  matches_iff check_5116096802ad_25 e cs
example : tests check_5116096802ad_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第三十一条（节选）　鼓励采用先进适用的信息技术改造传统产业，推动信息技术集成应用和信息化科技工程建设，加快煤炭、冶金、装备制造业等行业的升级改造。
政策表述与事项
-/
def check_5116096802ad_31 : Rule := ⟨"", [.encourage], .none, "采用先进适用的信息技术改造传统产业，推动信息技术集成应用和信息化科技工程建设，加快煤炭、冶金、装备制造业等行业的升级改造"⟩
theorem rule_5116096802ad_31 (e : Evidence) (cs : List Claim) :
    review check_5116096802ad_31 e cs = .matchesText ↔ applies check_5116096802ad_31 e cs :=
  matches_iff check_5116096802ad_31 e cs
example : tests check_5116096802ad_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第三十五条（节选）　鼓励和支持电子商务建设和应用，建立和完善社会信用服务、安全认证、在线支付和现代物流等支撑体系，促进电子商务发展。
政策表述与事项
-/
def check_5116096802ad_35 : Rule := ⟨"", [.encourage, .support], .none, "电子商务建设和应用，建立和完善社会信用服务、安全认证、在线支付和现代物流等支撑体系，促进电子商务发展"⟩
theorem rule_5116096802ad_35 (e : Evidence) (cs : List Claim) :
    review check_5116096802ad_35 e cs = .matchesText ↔ applies check_5116096802ad_35 e cs :=
  matches_iff check_5116096802ad_35 e cs
example : tests check_5116096802ad_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第十一条（节选）　鼓励餐饮、住宿、娱乐等行业经营者利用自身设施和条件，设置书报刊架等阅读设施，提供公共阅读服务。
政策表述与事项
-/
def check_62cb0aeb1fbb_11 : Rule := ⟨"", [.encourage], .none, "餐饮、住宿、娱乐等行业经营者利用自身设施和条件，设置书报刊架等阅读设施，提供公共阅读服务"⟩
theorem rule_62cb0aeb1fbb_11 (e : Evidence) (cs : List Claim) :
    review check_62cb0aeb1fbb_11 e cs = .matchesText ↔ applies check_62cb0aeb1fbb_11 e cs :=
  matches_iff check_62cb0aeb1fbb_11 e cs
example : tests check_62cb0aeb1fbb_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第十二条（节选）　鼓励高等院校、科研机构与公共图书馆、实体书店和其他阅读服务组织合作，开发、推广和应用阅读新技术、新载体、新设施。
政策表述与事项
-/
def check_62cb0aeb1fbb_12 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构与公共图书馆、实体书店和其他阅读服务组织合作，开发、推广和应用阅读新技术、新载体、新设施"⟩
theorem rule_62cb0aeb1fbb_12 (e : Evidence) (cs : List Claim) :
    review check_62cb0aeb1fbb_12 e cs = .matchesText ↔ applies check_62cb0aeb1fbb_12 e cs :=
  matches_iff check_62cb0aeb1fbb_12 e cs
example : tests check_62cb0aeb1fbb_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第二十条（节选）　鼓励未成年人的父母或者其他监护人为未成年人做好阅读示范和表率，通过陪伴阅读、亲子阅读、家庭成员阅读交流等方式，营造良好的家庭阅读氛围。
政策表述与事项
-/
def check_62cb0aeb1fbb_20 : Rule := ⟨"", [.encourage], .none, "未成年人的父母或者其他监护人为未成年人做好阅读示范和表率，通过陪伴阅读、亲子阅读、家庭成员阅读交流等方式，营造良好的家庭阅读氛围"⟩
theorem rule_62cb0aeb1fbb_20 (e : Evidence) (cs : List Claim) :
    review check_62cb0aeb1fbb_20 e cs = .matchesText ↔ applies check_62cb0aeb1fbb_20 e cs :=
  matches_iff check_62cb0aeb1fbb_20 e cs
example : tests check_62cb0aeb1fbb_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第二十五条（节选）　鼓励和支持公务员、教师、新闻出版工作者、大学生等参加全民阅读推广人队伍，开展阅读推广服务。
政策表述与事项
-/
def check_62cb0aeb1fbb_25 : Rule := ⟨"", [.encourage, .support], .none, "公务员、教师、新闻出版工作者、大学生等参加全民阅读推广人队伍，开展阅读推广服务"⟩
theorem rule_62cb0aeb1fbb_25 (e : Evidence) (cs : List Claim) :
    review check_62cb0aeb1fbb_25 e cs = .matchesText ↔ applies check_62cb0aeb1fbb_25 e cs :=
  matches_iff check_62cb0aeb1fbb_25 e cs
example : tests check_62cb0aeb1fbb_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第二十七条（节选）　鼓励和支持公民、法人和其他组织通过交换、捐赠等方式，促进出版物循环利用。
政策表述与事项
-/
def check_62cb0aeb1fbb_27 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过交换、捐赠等方式，促进出版物循环利用"⟩
theorem rule_62cb0aeb1fbb_27 (e : Evidence) (cs : List Claim) :
    review check_62cb0aeb1fbb_27 e cs = .matchesText ↔ applies check_62cb0aeb1fbb_27 e cs :=
  matches_iff check_62cb0aeb1fbb_27 e cs
example : tests check_62cb0aeb1fbb_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第二十四条（节选）　鼓励公共图书馆与高等院校、科研机构联合建设古籍人才培训基地，开展古籍保护研究。
政策表述与事项
-/
def check_64d1420e8d2b_24 : Rule := ⟨"", [.encourage], .none, "公共图书馆与高等院校、科研机构联合建设古籍人才培训基地，开展古籍保护研究"⟩
theorem rule_64d1420e8d2b_24 (e : Evidence) (cs : List Claim) :
    review check_64d1420e8d2b_24 e cs = .matchesText ↔ applies check_64d1420e8d2b_24 e cs :=
  matches_iff check_64d1420e8d2b_24 e cs
example : tests check_64d1420e8d2b_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第五十一条（节选）　鼓励单位和个人捐助资金，用于乡道、村道的建设和养护。
政策表述与事项
-/
def check_42190a381f1e_51 : Rule := ⟨"", [.encourage], .none, "单位和个人捐助资金，用于乡道、村道的建设和养护"⟩
theorem rule_42190a381f1e_51 (e : Evidence) (cs : List Claim) :
    review check_42190a381f1e_51 e cs = .matchesText ↔ applies check_42190a381f1e_51 e cs :=
  matches_iff check_42190a381f1e_51 e cs
example : tests check_42190a381f1e_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第六条（节选）　鼓励和支持农业机械科研单位和科技人员通过技术转让、技术承包和技术入股等形式，促进农业机械化科研成果的转化。
政策表述与事项
-/
def check_b56e1dea9421_6 : Rule := ⟨"", [.encourage, .support], .none, "农业机械科研单位和科技人员通过技术转让、技术承包和技术入股等形式，促进农业机械化科研成果的转化"⟩
theorem rule_b56e1dea9421_6 (e : Evidence) (cs : List Claim) :
    review check_b56e1dea9421_6 e cs = .matchesText ↔ applies check_b56e1dea9421_6 e cs :=
  matches_iff check_b56e1dea9421_6 e cs
example : tests check_b56e1dea9421_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第二十六条（节选）　鼓励商业保险机构在农产品生产、加工、贮藏、运输、销售和农业机械作业等方面，为农民专业合作社提供保险服务。
政策表述与事项
-/
def check_ea300d78147b_26 : Rule := ⟨"", [.encourage], .none, "商业保险机构在农产品生产、加工、贮藏、运输、销售和农业机械作业等方面，为农民专业合作社提供保险服务"⟩
theorem rule_ea300d78147b_26 (e : Evidence) (cs : List Claim) :
    review check_ea300d78147b_26 e cs = .matchesText ↔ applies check_ea300d78147b_26 e cs :=
  matches_iff check_ea300d78147b_26 e cs
example : tests check_ea300d78147b_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第三十四条（节选）　支持企业、高等院校、研究开发机构设立院士工作站、博士后工作站或者研究生教育创新中心，推动教育和产业统筹融合，建立完善需求导向的人才培养模式。
政策表述与事项
-/
def check_2a89dd8dc4c4_34 : Rule := ⟨"", [.support], .none, "企业、高等院校、研究开发机构设立院士工作站、博士后工作站或者研究生教育创新中心，推动教育和产业统筹融合，建立完善需求导向的人才培养模式"⟩
theorem rule_2a89dd8dc4c4_34 (e : Evidence) (cs : List Claim) :
    review check_2a89dd8dc4c4_34 e cs = .matchesText ↔ applies check_2a89dd8dc4c4_34 e cs :=
  matches_iff check_2a89dd8dc4c4_34 e cs
example : tests check_2a89dd8dc4c4_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第十五条（节选）　支持大型制造业企业与中小微制造业企业建立以市场配置资源为基础的、稳定的原材料供应、生产、销售、服务外包、技术开发和技术改造等方面的协作关系，带动和促进中小微制造业企业发展。
政策表述与事项
-/
def check_f217ee8a4972_15 : Rule := ⟨"", [.support], .none, "大型制造业企业与中小微制造业企业建立以市场配置资源为基础的、稳定的原材料供应、生产、销售、服务外包、技术开发和技术改造等方面的协作关系，带动和促进中小微制造业企业发展"⟩
theorem rule_f217ee8a4972_15 (e : Evidence) (cs : List Claim) :
    review check_f217ee8a4972_15 e cs = .matchesText ↔ applies check_f217ee8a4972_15 e cs :=
  matches_iff check_f217ee8a4972_15 e cs
example : tests check_f217ee8a4972_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第十六条（节选）　鼓励制造业企业利用资金、品牌、技术、资源、市场等优势，跨地区、跨行业开展合作，提高产业竞争力，延伸产业链。
政策表述与事项
-/
def check_f217ee8a4972_16 : Rule := ⟨"", [.encourage], .none, "制造业企业利用资金、品牌、技术、资源、市场等优势，跨地区、跨行业开展合作，提高产业竞争力，延伸产业链"⟩
theorem rule_f217ee8a4972_16 (e : Evidence) (cs : List Claim) :
    review check_f217ee8a4972_16 e cs = .matchesText ↔ applies check_f217ee8a4972_16 e cs :=
  matches_iff check_f217ee8a4972_16 e cs
example : tests check_f217ee8a4972_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第七条（节选）　鼓励企事业单位、社会团体和个人通过捐赠、投资、提供技术服务等方式，参与历史文化名城、名镇、名村、街区和历史建筑的保护工作。
政策表述与事项
-/
def check_19d203796cb7_7 : Rule := ⟨"", [.encourage], .none, "企事业单位、社会团体和个人通过捐赠、投资、提供技术服务等方式，参与历史文化名城、名镇、名村、街区和历史建筑的保护工作"⟩
theorem rule_19d203796cb7_7 (e : Evidence) (cs : List Claim) :
    review check_19d203796cb7_7 e cs = .matchesText ↔ applies check_19d203796cb7_7 e cs :=
  matches_iff check_19d203796cb7_7 e cs
example : tests check_19d203796cb7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第四十四条（节选）　鼓励村（居）民委员会组建志愿者服务队伍，聘请专家、乡贤、村（居）民代表担任监督员，参与历史文化名城、名镇、名村、街区和历史建筑的保护和宣传工作。
政策表述与事项
-/
def check_19d203796cb7_44 : Rule := ⟨"", [.encourage], .none, "村（居）民委员会组建志愿者服务队伍，聘请专家、乡贤、村（居）民代表担任监督员，参与历史文化名城、名镇、名村、街区和历史建筑的保护和宣传工作"⟩
theorem rule_19d203796cb7_44 (e : Evidence) (cs : List Claim) :
    review check_19d203796cb7_44 e cs = .matchesText ↔ applies check_19d203796cb7_44 e cs :=
  matches_iff check_19d203796cb7_44 e cs
example : tests check_19d203796cb7_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第七条（节选）　鼓励和支持城乡垃圾管理领域的科技创新，推广应用先进技术、工艺、设备，推进城乡垃圾管理工作信息化、智能化。
政策表述与事项
-/
def check_87fdbc05e6f0_7 : Rule := ⟨"", [.encourage, .support], .none, "城乡垃圾管理领域的科技创新，推广应用先进技术、工艺、设备，推进城乡垃圾管理工作信息化、智能化"⟩
theorem rule_87fdbc05e6f0_7 (e : Evidence) (cs : List Claim) :
    review check_87fdbc05e6f0_7 e cs = .matchesText ↔ applies check_87fdbc05e6f0_7 e cs :=
  matches_iff check_87fdbc05e6f0_7 e cs
example : tests check_87fdbc05e6f0_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第十四条（节选）　支持采用先进技术和综合处理方式，建设可回收物回收利用设施、生活垃圾焚烧处理设施、厨余垃圾处理设施、有害垃圾处理设施等为一体的生活垃圾综合处理园区。
政策表述与事项
-/
def check_87fdbc05e6f0_14 : Rule := ⟨"", [.support], .none, "采用先进技术和综合处理方式，建设可回收物回收利用设施、生活垃圾焚烧处理设施、厨余垃圾处理设施、有害垃圾处理设施等为一体的生活垃圾综合处理园区"⟩
theorem rule_87fdbc05e6f0_14 (e : Evidence) (cs : List Claim) :
    review check_87fdbc05e6f0_14 e cs = .matchesText ↔ applies check_87fdbc05e6f0_14 e cs :=
  matches_iff check_87fdbc05e6f0_14 e cs
example : tests check_87fdbc05e6f0_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第四十二条（节选）　鼓励采用先进的技术、标准、工艺、设备、材料和管理措施，通过绿色设计、绿色施工等方式，推进建筑垃圾源头减量。
政策表述与事项
-/
def check_87fdbc05e6f0_42 : Rule := ⟨"", [.encourage], .none, "采用先进的技术、标准、工艺、设备、材料和管理措施，通过绿色设计、绿色施工等方式，推进建筑垃圾源头减量"⟩
theorem rule_87fdbc05e6f0_42 (e : Evidence) (cs : List Claim) :
    review check_87fdbc05e6f0_42 e cs = .matchesText ↔ applies check_87fdbc05e6f0_42 e cs :=
  matches_iff check_87fdbc05e6f0_42 e cs
example : tests check_87fdbc05e6f0_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第七条（节选）　鼓励开展城乡环境综合治理科学技术研究工作，推广、应用先进技术，提高城乡环境综合治理水平。
政策表述与事项
-/
def check_6a364033d690_7 : Rule := ⟨"", [.encourage], .none, "开展城乡环境综合治理科学技术研究工作，推广、应用先进技术，提高城乡环境综合治理水平"⟩
theorem rule_6a364033d690_7 (e : Evidence) (cs : List Claim) :
    review check_6a364033d690_7 e cs = .matchesText ↔ applies check_6a364033d690_7 e cs :=
  matches_iff check_6a364033d690_7 e cs
example : tests check_6a364033d690_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四十七条（节选）　鼓励乡村建设污水处理设施，推进旱厕、厨房及畜禽圈舍的改造。
政策表述与事项
-/
def check_6a364033d690_47 : Rule := ⟨"", [.encourage], .none, "乡村建设污水处理设施，推进旱厕、厨房及畜禽圈舍的改造"⟩
theorem rule_6a364033d690_47 (e : Evidence) (cs : List Claim) :
    review check_6a364033d690_47 e cs = .matchesText ↔ applies check_6a364033d690_47 e cs :=
  matches_iff check_6a364033d690_47 e cs
example : tests check_6a364033d690_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第二十九条（节选）　鼓励开展污水资源化的研究和开发，加快污水净化设施的建设，提高净化污水利用率。
政策表述与事项
-/
def check_30a492a1f802_29 : Rule := ⟨"", [.encourage], .none, "开展污水资源化的研究和开发，加快污水净化设施的建设，提高净化污水利用率"⟩
theorem rule_30a492a1f802_29 (e : Evidence) (cs : List Claim) :
    review check_30a492a1f802_29 e cs = .matchesText ↔ applies check_30a492a1f802_29 e cs :=
  matches_iff check_30a492a1f802_29 e cs
example : tests check_30a492a1f802_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第十条（节选）　鼓励和支持各类金融机构创新金融产品，优化信贷结构，为外来投资者提供信贷、证券、保险等金融服务。
政策表述与事项
-/
def check_830139da6ce9_10 : Rule := ⟨"", [.encourage, .support], .none, "各类金融机构创新金融产品，优化信贷结构，为外来投资者提供信贷、证券、保险等金融服务"⟩
theorem rule_830139da6ce9_10 (e : Evidence) (cs : List Claim) :
    review check_830139da6ce9_10 e cs = .matchesText ↔ applies check_830139da6ce9_10 e cs :=
  matches_iff check_830139da6ce9_10 e cs
example : tests check_830139da6ce9_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第十九条（节选）　支持行业协会、商会按照法律、法规和章程，维护外来投资者合法权益，化解投资矛盾纠纷，规范投资经营行为。
政策表述与事项
-/
def check_830139da6ce9_19 : Rule := ⟨"", [.support], .none, "行业协会、商会按照法律、法规和章程，维护外来投资者合法权益，化解投资矛盾纠纷，规范投资经营行为"⟩
theorem rule_830139da6ce9_19 (e : Evidence) (cs : List Claim) :
    review check_830139da6ce9_19 e cs = .matchesText ↔ applies check_830139da6ce9_19 e cs :=
  matches_iff check_830139da6ce9_19 e cs
example : tests check_830139da6ce9_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第九条（节选）　鼓励行业协会商会、联合会、学会等社会组织，医疗、教育、养老等社会服务机构，供水、供电、供气、通信、民航、铁路、道路客运等公共服务企业以及大数据生产经营单位将依法收集、存储的相关数据，按照本省有关规定向政务数据共享交换平台和统一开放平台提供。
政策表述与事项
-/
def check_353f3def5c6e_9 : Rule := ⟨"", [.encourage], .none, "行业协会商会、联合会、学会等社会组织，医疗、教育、养老等社会服务机构，供水、供电、供气、通信、民航、铁路、道路客运等公共服务企业以及大数据生产经营单位将依法收集、存储的相关数据，按照本省有关规定向政务数据共享交换平台和统一开放平台提供"⟩
theorem rule_353f3def5c6e_9 (e : Evidence) (cs : List Claim) :
    review check_353f3def5c6e_9 e cs = .matchesText ↔ applies check_353f3def5c6e_9 e cs :=
  matches_iff check_353f3def5c6e_9 e cs
example : tests check_353f3def5c6e_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第十条（节选）　鼓励自然人、法人和非法人组织参与政务数据的开发利用，对自身采集的数据开展挖掘和增值利用，提升数据应用水平，发挥数据资源的经济价值和社会效益。
政策表述与事项
-/
def check_353f3def5c6e_10 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织参与政务数据的开发利用，对自身采集的数据开展挖掘和增值利用，提升数据应用水平，发挥数据资源的经济价值和社会效益"⟩
theorem rule_353f3def5c6e_10 (e : Evidence) (cs : List Claim) :
    review check_353f3def5c6e_10 e cs = .matchesText ↔ applies check_353f3def5c6e_10 e cs :=
  matches_iff check_353f3def5c6e_10 e cs
example : tests check_353f3def5c6e_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第十八条（节选）　鼓励企事业单位和行业协会商会建设大数据通用技术平台和大数据开源社区技术创新平台，为用户提供研发设计、计量、评估、标准化、检验检测、认证认可等技术服务和面向行业应用的解决方案、软件开发和平台运营服务。
政策表述与事项
-/
def check_353f3def5c6e_18 : Rule := ⟨"", [.encourage], .none, "企事业单位和行业协会商会建设大数据通用技术平台和大数据开源社区技术创新平台，为用户提供研发设计、计量、评估、标准化、检验检测、认证认可等技术服务和面向行业应用的解决方案、软件开发和平台运营服务"⟩
theorem rule_353f3def5c6e_18 (e : Evidence) (cs : List Claim) :
    review check_353f3def5c6e_18 e cs = .matchesText ↔ applies check_353f3def5c6e_18 e cs :=
  matches_iff check_353f3def5c6e_18 e cs
example : tests check_353f3def5c6e_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第六条（节选）　鼓励和支持企业事业单位、社会组织和个人参与学校安全工作，维护学校安全。
政策表述与事项
-/
def check_e27fb7a7b4a1_6 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位、社会组织和个人参与学校安全工作，维护学校安全"⟩
theorem rule_e27fb7a7b4a1_6 (e : Evidence) (cs : List Claim) :
    review check_e27fb7a7b4a1_6 e cs = .matchesText ↔ applies check_e27fb7a7b4a1_6 e cs :=
  matches_iff check_e27fb7a7b4a1_6 e cs
example : tests check_e27fb7a7b4a1_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第五条（节选）　鼓励和支持运用国家农业技术推广信息化服务平台、短视频、直播等数字化手段，普及农业科学技术知识，完善科技小院、科技特派员等推广模式，提高推广效率。
政策表述与事项
-/
def check_fee73ff7866d_5 : Rule := ⟨"", [.encourage, .support], .none, "运用国家农业技术推广信息化服务平台、短视频、直播等数字化手段，普及农业科学技术知识，完善科技小院、科技特派员等推广模式，提高推广效率"⟩
theorem rule_fee73ff7866d_5 (e : Evidence) (cs : List Claim) :
    review check_fee73ff7866d_5 e cs = .matchesText ↔ applies check_fee73ff7866d_5 e cs :=
  matches_iff check_fee73ff7866d_5 e cs
example : tests check_fee73ff7866d_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第十四条（节选）　鼓励和支持供销合作社、涉农企业、群众性科技组织等企业事业单位、社会组织和农场、林场、牧场、渔场、水利工程管理单位，参与农业生产技术场景建设，推广先进适用技术。
政策表述与事项
-/
def check_fee73ff7866d_14 : Rule := ⟨"", [.encourage, .support], .none, "供销合作社、涉农企业、群众性科技组织等企业事业单位、社会组织和农场、林场、牧场、渔场、水利工程管理单位，参与农业生产技术场景建设，推广先进适用技术"⟩
theorem rule_fee73ff7866d_14 (e : Evidence) (cs : List Claim) :
    review check_fee73ff7866d_14 e cs = .matchesText ↔ applies check_fee73ff7866d_14 e cs :=
  matches_iff check_fee73ff7866d_14 e cs
example : tests check_fee73ff7866d_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第四条（节选）　鼓励妇女自尊、自信、自立、自强，运用法律维护自身合法权益。
政策表述与事项
-/
def check_fac3b17b4d69_4 : Rule := ⟨"", [.encourage], .none, "妇女自尊、自信、自立、自强，运用法律维护自身合法权益"⟩
theorem rule_fac3b17b4d69_4 (e : Evidence) (cs : List Claim) :
    review check_fac3b17b4d69_4 e cs = .matchesText ↔ applies check_fac3b17b4d69_4 e cs :=
  matches_iff check_fac3b17b4d69_4 e cs
example : tests check_fac3b17b4d69_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第四十一条（节选）　鼓励、支持保险机构开发妇女健康相关保险险种，提高健康保障水平。
政策表述与事项
-/
def check_fac3b17b4d69_41 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发妇女健康相关保险险种，提高健康保障水平"⟩
theorem rule_fac3b17b4d69_41 (e : Evidence) (cs : List Claim) :
    review check_fac3b17b4d69_41 e cs = .matchesText ↔ applies check_fac3b17b4d69_41 e cs :=
  matches_iff check_fac3b17b4d69_41 e cs
example : tests check_fac3b17b4d69_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第六条（节选）　鼓励教师进行教学改革和科学研究活动，并为之提供必要的条件。
政策表述与事项
-/
def check_5f6d882f3b18_6 : Rule := ⟨"", [.encourage], .none, "教师进行教学改革和科学研究活动，并为之提供必要的条件"⟩
theorem rule_5f6d882f3b18_6 (e : Evidence) (cs : List Claim) :
    review check_5f6d882f3b18_6 e cs = .matchesText ↔ applies check_5f6d882f3b18_6 e cs :=
  matches_iff check_5f6d882f3b18_6 e cs
example : tests check_5f6d882f3b18_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第十条（节选）　鼓励和引导优秀青年报考师范院校。
政策表述与事项
-/
def check_5f6d882f3b18_10 : Rule := ⟨"", [.encourage, .guide], .none, "优秀青年报考师范院校"⟩
theorem rule_5f6d882f3b18_10 (e : Evidence) (cs : List Claim) :
    review check_5f6d882f3b18_10 e cs = .matchesText ↔ applies check_5f6d882f3b18_10 e cs :=
  matches_iff check_5f6d882f3b18_10 e cs
example : tests check_5f6d882f3b18_10 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第十四条（节选）　鼓励支持单位和个人通过承包、租赁、股份制及合作、合伙等形式，依法经营管护国有、集体的森林、林木和林地。
政策表述与事项
-/
def check_06e6f8ea9e51_14 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人通过承包、租赁、股份制及合作、合伙等形式，依法经营管护国有、集体的森林、林木和林地"⟩
theorem rule_06e6f8ea9e51_14 (e : Evidence) (cs : List Claim) :
    review check_06e6f8ea9e51_14 e cs = .matchesText ↔ applies check_06e6f8ea9e51_14 e cs :=
  matches_iff check_06e6f8ea9e51_14 e cs
example : tests check_06e6f8ea9e51_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第三条（节选）　鼓励资源开发、科技兴渔和综合经营，发展水产市场，并对成绩显著的单位和个人给予表彰和奖励。
政策表述与事项
-/
def check_5926530a6f55_3 : Rule := ⟨"", [.encourage], .none, "资源开发、科技兴渔和综合经营，发展水产市场，并对成绩显著的单位和个人给予表彰和奖励"⟩
theorem rule_5926530a6f55_3 (e : Evidence) (cs : List Claim) :
    review check_5926530a6f55_3 e cs = .matchesText ↔ applies check_5926530a6f55_3 e cs :=
  matches_iff check_5926530a6f55_3 e cs
example : tests check_5926530a6f55_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第七条（节选）　鼓励跨地区、跨行业开发荒水、荒滩地，发展养殖业。
政策表述与事项
-/
def check_5926530a6f55_7 : Rule := ⟨"", [.encourage], .none, "跨地区、跨行业开发荒水、荒滩地，发展养殖业"⟩
theorem rule_5926530a6f55_7 (e : Evidence) (cs : List Claim) :
    review check_5926530a6f55_7 e cs = .matchesText ↔ applies check_5926530a6f55_7 e cs :=
  matches_iff check_5926530a6f55_7 e cs
example : tests check_5926530a6f55_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第二十二条（节选）　鼓励有条件的职业学校、职业培训机构、工匠学院利用办学资源，通过开办社区学院、老年大学、夜校等方式，为全民终身学习提供服务。
政策表述与资格
-/
def check_aece02b685da_22 : Rule := ⟨"", [.encourage], .qualification "有条件的", "职业学校、职业培训机构、工匠学院利用办学资源，通过开办社区学院、老年大学、夜校等方式，为全民终身学习提供服务"⟩
theorem rule_aece02b685da_22 (e : Evidence) (cs : List Claim) :
    review check_aece02b685da_22 e cs = .matchesText ↔ applies check_aece02b685da_22 e cs :=
  matches_iff check_aece02b685da_22 e cs
example : tests check_aece02b685da_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第三十条（节选）　鼓励企业和其他社会力量利用资本、技术、知识、设施、设备、场地和管理等要素，采取独资、股份制、混合所有制等形式，依法举办或者参与举办职业学校、职业培训机构。
政策表述与事项
-/
def check_aece02b685da_30 : Rule := ⟨"", [.encourage], .none, "企业和其他社会力量利用资本、技术、知识、设施、设备、场地和管理等要素，采取独资、股份制、混合所有制等形式，依法举办或者参与举办职业学校、职业培训机构"⟩
theorem rule_aece02b685da_30 (e : Evidence) (cs : List Claim) :
    review check_aece02b685da_30 e cs = .matchesText ↔ applies check_aece02b685da_30 e cs :=
  matches_iff check_aece02b685da_30 e cs
example : tests check_aece02b685da_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十条（节选）　鼓励单位和个人在公安机关交通管理部门的统一组织下提供志愿服务，协助维护道路交通秩序。
政策表述与事项
-/
def check_4729a5747ba5_10 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门的统一组织下提供志愿服务，协助维护道路交通秩序"⟩
theorem rule_4729a5747ba5_10 (e : Evidence) (cs : List Claim) :
    review check_4729a5747ba5_10 e cs = .matchesText ↔ applies check_4729a5747ba5_10 e cs :=
  matches_iff check_4729a5747ba5_10 e cs
example : tests check_4729a5747ba5_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第三条（节选）　倡导全社会注重家庭、注重家教、注重家风。
政策表述与事项
-/
def check_0ca0daf1bf8e_3 : Rule := ⟨"", [.advocate], .none, "全社会注重家庭、注重家教、注重家风"⟩
theorem rule_0ca0daf1bf8e_3 (e : Evidence) (cs : List Claim) :
    review check_0ca0daf1bf8e_3 e cs = .matchesText ↔ applies check_0ca0daf1bf8e_3 e cs :=
  matches_iff check_0ca0daf1bf8e_3 e cs
example : tests check_0ca0daf1bf8e_3 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二十七条（节选）　鼓励相关研究机构和高等学校开展家庭教育理论研究，编写家庭教育读本。
政策表述与事项
-/
def check_0ca0daf1bf8e_27 : Rule := ⟨"", [.encourage], .none, "相关研究机构和高等学校开展家庭教育理论研究，编写家庭教育读本"⟩
theorem rule_0ca0daf1bf8e_27 (e : Evidence) (cs : List Claim) :
    review check_0ca0daf1bf8e_27 e cs = .matchesText ↔ applies check_0ca0daf1bf8e_27 e cs :=
  matches_iff check_0ca0daf1bf8e_27 e cs
example : tests check_0ca0daf1bf8e_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第二十条（节选）　鼓励小杂粮加工主体与科研机构、高等院校合作，研发新产品，改进生产工艺，增加小杂粮附加值。
政策表述与事项
-/
def check_8ff6659734f8_20 : Rule := ⟨"", [.encourage], .none, "小杂粮加工主体与科研机构、高等院校合作，研发新产品，改进生产工艺，增加小杂粮附加值"⟩
theorem rule_8ff6659734f8_20 (e : Evidence) (cs : List Claim) :
    review check_8ff6659734f8_20 e cs = .matchesText ↔ applies check_8ff6659734f8_20 e cs :=
  matches_iff check_8ff6659734f8_20 e cs
example : tests check_8ff6659734f8_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第三十二条（节选）　鼓励当地居民在古城内居住，参与古城保护利用，展示当地传统生产生活方式，开展民俗文化活动。
政策表述与事项
-/
def check_5b7b12dccc7e_32 : Rule := ⟨"", [.encourage], .none, "当地居民在古城内居住，参与古城保护利用，展示当地传统生产生活方式，开展民俗文化活动"⟩
theorem rule_5b7b12dccc7e_32 (e : Evidence) (cs : List Claim) :
    review check_5b7b12dccc7e_32 e cs = .matchesText ↔ applies check_5b7b12dccc7e_32 e cs :=
  matches_iff check_5b7b12dccc7e_32 e cs
example : tests check_5b7b12dccc7e_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第三十三条（节选）　鼓励公民、法人和其他组织依法利用传统村落、传统民居，传承历史文化，发展特色旅游。
政策表述与事项
-/
def check_5b7b12dccc7e_33 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法利用传统村落、传统民居，传承历史文化，发展特色旅游"⟩
theorem rule_5b7b12dccc7e_33 (e : Evidence) (cs : List Claim) :
    review check_5b7b12dccc7e_33 e cs = .matchesText ↔ applies check_5b7b12dccc7e_33 e cs :=
  matches_iff check_5b7b12dccc7e_33 e cs
example : tests check_5b7b12dccc7e_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第三十五条（节选）　鼓励公民、法人和其他组织发展有利于古城保护和利用的文化创意产业，开发具有古城特色的艺术品、纪念品和其他产品，举办文化艺术活动等。
政策表述与事项
-/
def check_5b7b12dccc7e_35 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织发展有利于古城保护和利用的文化创意产业，开发具有古城特色的艺术品、纪念品和其他产品，举办文化艺术活动等"⟩
theorem rule_5b7b12dccc7e_35 (e : Evidence) (cs : List Claim) :
    review check_5b7b12dccc7e_35 e cs = .matchesText ↔ applies check_5b7b12dccc7e_35 e cs :=
  matches_iff check_5b7b12dccc7e_35 e cs
example : tests check_5b7b12dccc7e_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第十三条（节选）　鼓励康养产业经营者与医疗机构开展合作，构建医疗、康复、保健、养生等一体化康养医疗服务体系，发展康复医院、护理院、保健院、托老院等康养医疗项目。
政策表述与事项
-/
def check_d7c93ab30446_13 : Rule := ⟨"", [.encourage], .none, "康养产业经营者与医疗机构开展合作，构建医疗、康复、保健、养生等一体化康养医疗服务体系，发展康复医院、护理院、保健院、托老院等康养医疗项目"⟩
theorem rule_d7c93ab30446_13 (e : Evidence) (cs : List Claim) :
    review check_d7c93ab30446_13 e cs = .matchesText ↔ applies check_d7c93ab30446_13 e cs :=
  matches_iff check_d7c93ab30446_13 e cs
example : tests check_d7c93ab30446_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第十五条（节选）　鼓励公共文化资源向康养产业延伸，推动红色资源、古建筑、古村落、传统工艺、戏曲等与康养产业相融合，利用节假日、庙会、庆典、展会等，打造地方特色文化品牌。
政策表述与事项
-/
def check_d7c93ab30446_15 : Rule := ⟨"", [.encourage], .none, "公共文化资源向康养产业延伸，推动红色资源、古建筑、古村落、传统工艺、戏曲等与康养产业相融合，利用节假日、庙会、庆典、展会等，打造地方特色文化品牌"⟩
theorem rule_d7c93ab30446_15 (e : Evidence) (cs : List Claim) :
    review check_d7c93ab30446_15 e cs = .matchesText ↔ applies check_d7c93ab30446_15 e cs :=
  matches_iff check_d7c93ab30446_15 e cs
example : tests check_d7c93ab30446_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第十六条（节选）　鼓励社会资本建设康养社区、康养乡村、康养小镇，推动农业创意、田园观光、民俗体验与康养相融合。
政策表述与事项
-/
def check_d7c93ab30446_16 : Rule := ⟨"", [.encourage], .none, "社会资本建设康养社区、康养乡村、康养小镇，推动农业创意、田园观光、民俗体验与康养相融合"⟩
theorem rule_d7c93ab30446_16 (e : Evidence) (cs : List Claim) :
    review check_d7c93ab30446_16 e cs = .matchesText ↔ applies check_d7c93ab30446_16 e cs :=
  matches_iff check_d7c93ab30446_16 e cs
example : tests check_d7c93ab30446_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第十七条（节选）　鼓励开发全民健身运动康养项目，推广覆盖全生命周期的运动康养服务，开展适合不同人群、不同地域的特色运动康养活动。
政策表述与事项
-/
def check_d7c93ab30446_17 : Rule := ⟨"", [.encourage], .none, "开发全民健身运动康养项目，推广覆盖全生命周期的运动康养服务，开展适合不同人群、不同地域的特色运动康养活动"⟩
theorem rule_d7c93ab30446_17 (e : Evidence) (cs : List Claim) :
    review check_d7c93ab30446_17 e cs = .matchesText ↔ applies check_d7c93ab30446_17 e cs :=
  matches_iff check_d7c93ab30446_17 e cs
example : tests check_d7c93ab30446_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第十八条（节选）　鼓励利用自然风光、清凉气候、森林资源、地热资源等，依法拓展核心景区周边康养功能，加快康养设施改造升级，建设康养基地。
政策表述与事项
-/
def check_d7c93ab30446_18 : Rule := ⟨"", [.encourage], .none, "利用自然风光、清凉气候、森林资源、地热资源等，依法拓展核心景区周边康养功能，加快康养设施改造升级，建设康养基地"⟩
theorem rule_d7c93ab30446_18 (e : Evidence) (cs : List Claim) :
    review check_d7c93ab30446_18 e cs = .matchesText ↔ applies check_d7c93ab30446_18 e cs :=
  matches_iff check_d7c93ab30446_18 e cs
example : tests check_d7c93ab30446_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第七条（节选）　鼓励和支持建设工程抗震设防的科学研究和技术开发，推广隔震、减震等新技术和新材料的应用。
政策表述与事项
-/
def check_638e27c35494_7 : Rule := ⟨"", [.encourage, .support], .none, "建设工程抗震设防的科学研究和技术开发，推广隔震、减震等新技术和新材料的应用"⟩
theorem rule_638e27c35494_7 (e : Evidence) (cs : List Claim) :
    review check_638e27c35494_7 e cs = .matchesText ↔ applies check_638e27c35494_7 e cs :=
  matches_iff check_638e27c35494_7 e cs
example : tests check_638e27c35494_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第二十八条（节选）　鼓励开发区按照优势互补、产业联动、市场导向、利益共享的原则，建立跨区域合作机制。
政策表述与事项
-/
def check_ce976d69f611_28 : Rule := ⟨"", [.encourage], .none, "开发区按照优势互补、产业联动、市场导向、利益共享的原则，建立跨区域合作机制"⟩
theorem rule_ce976d69f611_28 (e : Evidence) (cs : List Claim) :
    review check_ce976d69f611_28 e cs = .matchesText ↔ applies check_ce976d69f611_28 e cs :=
  matches_iff check_ce976d69f611_28 e cs
example : tests check_ce976d69f611_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第二十九条（节选）　鼓励开发区探索制度型开放，健全外商投资管理服务体系，引进高技术、高附加值外资项目和外资功能性机构，加快培育壮大外向型经营主体，发展外贸新业态新模式。
政策表述与事项
-/
def check_ce976d69f611_29 : Rule := ⟨"", [.encourage], .none, "开发区探索制度型开放，健全外商投资管理服务体系，引进高技术、高附加值外资项目和外资功能性机构，加快培育壮大外向型经营主体，发展外贸新业态新模式"⟩
theorem rule_ce976d69f611_29 (e : Evidence) (cs : List Claim) :
    review check_ce976d69f611_29 e cs = .matchesText ↔ applies check_ce976d69f611_29 e cs :=
  matches_iff check_ce976d69f611_29 e cs
example : tests check_ce976d69f611_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第二十二条（节选）　鼓励新闻、出版、金融、财会、审计、法律服务、评估等机构在为慈善组织提供相应服务时，减免相关费用。
政策表述与事项
-/
def check_62dfd32adbe0_22 : Rule := ⟨"", [.encourage], .none, "新闻、出版、金融、财会、审计、法律服务、评估等机构在为慈善组织提供相应服务时，减免相关费用"⟩
theorem rule_62dfd32adbe0_22 (e : Evidence) (cs : List Claim) :
    review check_62dfd32adbe0_22 e cs = .matchesText ↔ applies check_62dfd32adbe0_22 e cs :=
  matches_iff check_62dfd32adbe0_22 e cs
example : tests check_62dfd32adbe0_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十八条（节选）　鼓励技术经纪人从事为技术买卖双方提供中介服务，促成技术贸易的各种技术经纪活动。
政策表述与事项
-/
def check_6dd7ebcc7278_18 : Rule := ⟨"", [.encourage], .none, "技术经纪人从事为技术买卖双方提供中介服务，促成技术贸易的各种技术经纪活动"⟩
theorem rule_6dd7ebcc7278_18 (e : Evidence) (cs : List Claim) :
    review check_6dd7ebcc7278_18 e cs = .matchesText ↔ applies check_6dd7ebcc7278_18 e cs :=
  matches_iff check_6dd7ebcc7278_18 e cs
example : tests check_6dd7ebcc7278_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第二十六条（节选）　鼓励和支持企业联合高等院校、科研院所等，开展信创、大数据、先进计算、量子科技等领域的技术研发和成果应用，提高数字经济核心竞争力。
政策表述与事项
-/
def check_a5742c337488_26 : Rule := ⟨"", [.encourage, .support], .none, "企业联合高等院校、科研院所等，开展信创、大数据、先进计算、量子科技等领域的技术研发和成果应用，提高数字经济核心竞争力"⟩
theorem rule_a5742c337488_26 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_26 e cs = .matchesText ↔ applies check_a5742c337488_26 e cs :=
  matches_iff check_a5742c337488_26 e cs
example : tests check_a5742c337488_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第三十五条（节选）　鼓励和支持建设智能交通基础设施，开展智能网联汽车和智慧交通应用示范，推动智慧交通发展。
政策表述与事项
-/
def check_a5742c337488_35 : Rule := ⟨"", [.encourage, .support], .none, "建设智能交通基础设施，开展智能网联汽车和智慧交通应用示范，推动智慧交通发展"⟩
theorem rule_a5742c337488_35 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_35 e cs = .matchesText ↔ applies check_a5742c337488_35 e cs :=
  matches_iff check_a5742c337488_35 e cs
example : tests check_a5742c337488_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第三十六条（节选）　鼓励和支持智慧物流建设，推广仓储数字管理、车辆货物自动匹配、园区智能调度、无人智慧配送等数字化应用。
政策表述与事项
-/
def check_a5742c337488_36 : Rule := ⟨"", [.encourage, .support], .none, "智慧物流建设，推广仓储数字管理、车辆货物自动匹配、园区智能调度、无人智慧配送等数字化应用"⟩
theorem rule_a5742c337488_36 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_36 e cs = .matchesText ↔ applies check_a5742c337488_36 e cs :=
  matches_iff check_a5742c337488_36 e cs
example : tests check_a5742c337488_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第三十七条（节选）　鼓励和支持文化旅游数实融合，建设智慧景区，推动数字化文化生产和消费以及文化遗产资源的数字化转化，发展数字文化产业。
政策表述与事项
-/
def check_a5742c337488_37 : Rule := ⟨"", [.encourage, .support], .none, "文化旅游数实融合，建设智慧景区，推动数字化文化生产和消费以及文化遗产资源的数字化转化，发展数字文化产业"⟩
theorem rule_a5742c337488_37 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_37 e cs = .matchesText ↔ applies check_a5742c337488_37 e cs :=
  matches_iff check_a5742c337488_37 e cs
example : tests check_a5742c337488_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第三十八条（节选）　鼓励和支持研发设计、检验检测、商务咨询、人力资源等生产性服务业数字化转型，以及数字技术与餐饮、住宿、家政、体育、健康、培训、娱乐等生活性服务业的深度融合。
政策表述与事项
-/
def check_a5742c337488_38 : Rule := ⟨"", [.encourage, .support], .none, "研发设计、检验检测、商务咨询、人力资源等生产性服务业数字化转型，以及数字技术与餐饮、住宿、家政、体育、健康、培训、娱乐等生活性服务业的深度融合"⟩
theorem rule_a5742c337488_38 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_38 e cs = .matchesText ↔ applies check_a5742c337488_38 e cs :=
  matches_iff check_a5742c337488_38 e cs
example : tests check_a5742c337488_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第五十条（节选）　鼓励和支持发展数据治理、数据代理、数据加工、数据标注、数据交易等新兴数据服务，推动数据有序流通交易。
政策表述与事项
-/
def check_a5742c337488_50 : Rule := ⟨"", [.encourage, .support], .none, "发展数据治理、数据代理、数据加工、数据标注、数据交易等新兴数据服务，推动数据有序流通交易"⟩
theorem rule_a5742c337488_50 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_50 e cs = .matchesText ↔ applies check_a5742c337488_50 e cs :=
  matches_iff check_a5742c337488_50 e cs
example : tests check_a5742c337488_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第五十六条（节选）　鼓励和引导保险机构开发适应数字经济发展特点的新型保险产品，为符合政策的数字经济企业和项目贷款提供保证保险和信用保险。
政策表述与事项
-/
def check_a5742c337488_56 : Rule := ⟨"", [.encourage, .guide], .none, "保险机构开发适应数字经济发展特点的新型保险产品，为符合政策的数字经济企业和项目贷款提供保证保险和信用保险"⟩
theorem rule_a5742c337488_56 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_56 e cs = .matchesText ↔ applies check_a5742c337488_56 e cs :=
  matches_iff check_a5742c337488_56 e cs
example : tests check_a5742c337488_56 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第五十八条（节选）　鼓励和支持高等院校、职业学校等开设数字经济相关课程，企业事业单位、社会组织设立数字经济人才培训基地，深化校企合作。
政策表述与事项
-/
def check_a5742c337488_58 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业学校等开设数字经济相关课程，企业事业单位、社会组织设立数字经济人才培训基地，深化校企合作"⟩
theorem rule_a5742c337488_58 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_58 e cs = .matchesText ↔ applies check_a5742c337488_58 e cs :=
  matches_iff check_a5742c337488_58 e cs
example : tests check_a5742c337488_58 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第六十二条（节选）　鼓励企业、高等院校、科研机构、行业协会组成数字经济共享服务联合体，整合产学研平台资源，为数字经济发展提供研发、合作、推广、培训等服务。
政策表述与事项
-/
def check_a5742c337488_62 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构、行业协会组成数字经济共享服务联合体，整合产学研平台资源，为数字经济发展提供研发、合作、推广、培训等服务"⟩
theorem rule_a5742c337488_62 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_62 e cs = .matchesText ↔ applies check_a5742c337488_62 e cs :=
  matches_iff check_a5742c337488_62 e cs
example : tests check_a5742c337488_62 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第六十三条（节选）　支持举办数字经济领域展览、赛事、论坛等活动，搭建数字经济展示、交易、交流、合作平台，宣传数字经济相关企业、产品、服务，推动建立供需对接渠道。
政策表述与事项
-/
def check_a5742c337488_63 : Rule := ⟨"", [.support], .none, "举办数字经济领域展览、赛事、论坛等活动，搭建数字经济展示、交易、交流、合作平台，宣传数字经济相关企业、产品、服务，推动建立供需对接渠道"⟩
theorem rule_a5742c337488_63 (e : Evidence) (cs : List Claim) :
    review check_a5742c337488_63 e cs = .matchesText ↔ applies check_a5742c337488_63 e cs :=
  matches_iff check_a5742c337488_63 e cs
example : tests check_a5742c337488_63 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十条（节选）　支持在沟域地区开展旱作梯田建设和老旧梯田提升改造，防止水土流失。
政策表述与事项
-/
def check_7fc4d16f0a1f_10 : Rule := ⟨"", [.support], .none, "在沟域地区开展旱作梯田建设和老旧梯田提升改造，防止水土流失"⟩
theorem rule_7fc4d16f0a1f_10 (e : Evidence) (cs : List Claim) :
    review check_7fc4d16f0a1f_10 e cs = .matchesText ↔ applies check_7fc4d16f0a1f_10 e cs :=
  matches_iff check_7fc4d16f0a1f_10 e cs
example : tests check_7fc4d16f0a1f_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十四条（节选）　支持农民专业合作社、涉农企业、电子商务企业、农业专业化社会化服务组织等以多种方式与沟域地区农民建立紧密型利益联结机制，依法保障农民收益。
政策表述与事项
-/
def check_7fc4d16f0a1f_14 : Rule := ⟨"", [.support], .none, "农民专业合作社、涉农企业、电子商务企业、农业专业化社会化服务组织等以多种方式与沟域地区农民建立紧密型利益联结机制，依法保障农民收益"⟩
theorem rule_7fc4d16f0a1f_14 (e : Evidence) (cs : List Claim) :
    review check_7fc4d16f0a1f_14 e cs = .matchesText ↔ applies check_7fc4d16f0a1f_14 e cs :=
  matches_iff check_7fc4d16f0a1f_14 e cs
example : tests check_7fc4d16f0a1f_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十七条（节选）　鼓励社会资本通过公益参与、自主投资等方式参与整沟治理，其合法权益受法律保护。
政策表述与事项
-/
def check_7fc4d16f0a1f_17 : Rule := ⟨"", [.encourage], .none, "社会资本通过公益参与、自主投资等方式参与整沟治理，其合法权益受法律保护"⟩
theorem rule_7fc4d16f0a1f_17 (e : Evidence) (cs : List Claim) :
    review check_7fc4d16f0a1f_17 e cs = .matchesText ↔ applies check_7fc4d16f0a1f_17 e cs :=
  matches_iff check_7fc4d16f0a1f_17 e cs
example : tests check_7fc4d16f0a1f_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五十条（节选）　鼓励和支持中小学校利用博物馆、纪念馆、文物保护单位、考古遗址公园等，组织开展实地教学、主题教育、研学实践等教育教学活动，推动文物历史价值、文化内涵的传承和传播。
政策表述与事项
-/
def check_b8ccdbd0218a_50 : Rule := ⟨"", [.encourage, .support], .none, "中小学校利用博物馆、纪念馆、文物保护单位、考古遗址公园等，组织开展实地教学、主题教育、研学实践等教育教学活动，推动文物历史价值、文化内涵的传承和传播"⟩
theorem rule_b8ccdbd0218a_50 (e : Evidence) (cs : List Claim) :
    review check_b8ccdbd0218a_50 e cs = .matchesText ↔ applies check_b8ccdbd0218a_50 e cs :=
  matches_iff check_b8ccdbd0218a_50 e cs
example : tests check_b8ccdbd0218a_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第二十一条（节选）　鼓励和支持因地制宜开发文化旅游、红色旅游、乡村旅游、生态旅游、康养旅游、研学旅游、工业旅游、体育旅游、商务旅游和低空旅游等旅游产品，发展多类型的旅游集聚区，并针对不同群体需求，推出定制化、特色化旅游产品和线路。
政策表述与事项
-/
def check_42fac611b41c_21 : Rule := ⟨"", [.encourage, .support], .none, "因地制宜开发文化旅游、红色旅游、乡村旅游、生态旅游、康养旅游、研学旅游、工业旅游、体育旅游、商务旅游和低空旅游等旅游产品，发展多类型的旅游集聚区，并针对不同群体需求，推出定制化、特色化旅游产品和线路"⟩
theorem rule_42fac611b41c_21 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_21 e cs = .matchesText ↔ applies check_42fac611b41c_21 e cs :=
  matches_iff check_42fac611b41c_21 e cs
example : tests check_42fac611b41c_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第二十七条（节选）　鼓励利用历史文化、红色文化、黄河文化、长城文化、晋商文化、民俗文化、工业文化等研学素材，开发研学旅游产品，建设研学旅游基地，发展研学旅游。
政策表述与事项
-/
def check_42fac611b41c_27 : Rule := ⟨"", [.encourage], .none, "利用历史文化、红色文化、黄河文化、长城文化、晋商文化、民俗文化、工业文化等研学素材，开发研学旅游产品，建设研学旅游基地，发展研学旅游"⟩
theorem rule_42fac611b41c_27 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_27 e cs = .matchesText ↔ applies check_42fac611b41c_27 e cs :=
  matches_iff check_42fac611b41c_27 e cs
example : tests check_42fac611b41c_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第二十八条（节选）　鼓励发展工业旅游，保护和利用工业遗产资源，开发工艺流程展示、工业文化体验、相关产品销售等工业旅游项目。
政策表述与事项
-/
def check_42fac611b41c_28 : Rule := ⟨"", [.encourage], .none, "发展工业旅游，保护和利用工业遗产资源，开发工艺流程展示、工业文化体验、相关产品销售等工业旅游项目"⟩
theorem rule_42fac611b41c_28 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_28 e cs = .matchesText ↔ applies check_42fac611b41c_28 e cs :=
  matches_iff check_42fac611b41c_28 e cs
example : tests check_42fac611b41c_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第二十九条（节选）　鼓励创新冬季旅游业态，开发年俗、冰雪等冬季旅游产品，拓展冬季旅游市场。
政策表述与事项
-/
def check_42fac611b41c_29 : Rule := ⟨"", [.encourage], .none, "创新冬季旅游业态，开发年俗、冰雪等冬季旅游产品，拓展冬季旅游市场"⟩
theorem rule_42fac611b41c_29 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_29 e cs = .matchesText ↔ applies check_42fac611b41c_29 e cs :=
  matches_iff check_42fac611b41c_29 e cs
example : tests check_42fac611b41c_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第三十条（节选）　鼓励旅游企业加强与铁路、航空部门合作，促进旅游包机和旅游专列发展。
政策表述与事项
-/
def check_42fac611b41c_30 : Rule := ⟨"", [.encourage], .none, "旅游企业加强与铁路、航空部门合作，促进旅游包机和旅游专列发展"⟩
theorem rule_42fac611b41c_30 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_30 e cs = .matchesText ↔ applies check_42fac611b41c_30 e cs :=
  matches_iff check_42fac611b41c_30 e cs
example : tests check_42fac611b41c_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第三十一条（节选）　鼓励建设旅游度假区、特色园区、特色艺术街区、消费集聚区，利用自然资源、城市景观、商业设施、文博场馆、演艺娱乐、特色餐饮等，丰富消费体验。
政策表述与事项
-/
def check_42fac611b41c_31 : Rule := ⟨"", [.encourage], .none, "建设旅游度假区、特色园区、特色艺术街区、消费集聚区，利用自然资源、城市景观、商业设施、文博场馆、演艺娱乐、特色餐饮等，丰富消费体验"⟩
theorem rule_42fac611b41c_31 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_31 e cs = .matchesText ↔ applies check_42fac611b41c_31 e cs :=
  matches_iff check_42fac611b41c_31 e cs
example : tests check_42fac611b41c_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第三十二条（节选）　鼓励和支持开发具有山西特色的旅游商品，在旅游目的地、旅游集散地、交通枢纽地等建设旅游商品展销中心，为旅游者购物提供便捷服务。
政策表述与事项
-/
def check_42fac611b41c_32 : Rule := ⟨"", [.encourage, .support], .none, "开发具有山西特色的旅游商品，在旅游目的地、旅游集散地、交通枢纽地等建设旅游商品展销中心，为旅游者购物提供便捷服务"⟩
theorem rule_42fac611b41c_32 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_32 e cs = .matchesText ↔ applies check_42fac611b41c_32 e cs :=
  matches_iff check_42fac611b41c_32 e cs
example : tests check_42fac611b41c_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第三十三条（节选）　鼓励和支持数字化应用场景和智慧文旅项目建设，开发沉浸式互动、虚拟展示、智慧导览、云旅游等数字化体验产品。
政策表述与事项
-/
def check_42fac611b41c_33 : Rule := ⟨"", [.encourage, .support], .none, "数字化应用场景和智慧文旅项目建设，开发沉浸式互动、虚拟展示、智慧导览、云旅游等数字化体验产品"⟩
theorem rule_42fac611b41c_33 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_33 e cs = .matchesText ↔ applies check_42fac611b41c_33 e cs :=
  matches_iff check_42fac611b41c_33 e cs
example : tests check_42fac611b41c_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第三十六条（节选）　鼓励和支持发展旅游住宿业，引进或者建设高端酒店、品牌连锁酒店，发展特色旅游民宿。
政策表述与事项
-/
def check_42fac611b41c_36 : Rule := ⟨"", [.encourage, .support], .none, "发展旅游住宿业，引进或者建设高端酒店、品牌连锁酒店，发展特色旅游民宿"⟩
theorem rule_42fac611b41c_36 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_36 e cs = .matchesText ↔ applies check_42fac611b41c_36 e cs :=
  matches_iff check_42fac611b41c_36 e cs
example : tests check_42fac611b41c_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第三十八条（节选）　鼓励景区采取弹性供给措施，科学设置开放时间，提升景区接待能力；
政策表述与事项
-/
def check_42fac611b41c_38 : Rule := ⟨"", [.encourage], .none, "景区采取弹性供给措施，科学设置开放时间，提升景区接待能力"⟩
theorem rule_42fac611b41c_38 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_38 e cs = .matchesText ↔ applies check_42fac611b41c_38 e cs :=
  matches_iff check_42fac611b41c_38 e cs
example : tests check_42fac611b41c_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第四十条（节选）　鼓励对接国际标准，丰富入境旅游产品和国际航班，优化涉外预定、餐饮住宿、金融支付、外币兑换、离境退税等服务供给，打造国际知名文化旅游目的地。
政策表述与事项
-/
def check_42fac611b41c_40 : Rule := ⟨"", [.encourage], .none, "对接国际标准，丰富入境旅游产品和国际航班，优化涉外预定、餐饮住宿、金融支付、外币兑换、离境退税等服务供给，打造国际知名文化旅游目的地"⟩
theorem rule_42fac611b41c_40 (e : Evidence) (cs : List Claim) :
    review check_42fac611b41c_40 e cs = .matchesText ↔ applies check_42fac611b41c_40 e cs :=
  matches_iff check_42fac611b41c_40 e cs
example : tests check_42fac611b41c_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第二十条（节选）　鼓励国内投资者按照国家和本省有关规定，在本省投资组建大型旅游企业或者成立旅行社、旅行社分社，从事旅游开发和经营活动。
政策表述与事项
-/
def check_d1eefdaebe9d_20 : Rule := ⟨"", [.encourage], .none, "国内投资者按照国家和本省有关规定，在本省投资组建大型旅游企业或者成立旅行社、旅行社分社，从事旅游开发和经营活动"⟩
theorem rule_d1eefdaebe9d_20 (e : Evidence) (cs : List Claim) :
    review check_d1eefdaebe9d_20 e cs = .matchesText ↔ applies check_d1eefdaebe9d_20 e cs :=
  matches_iff check_d1eefdaebe9d_20 e cs
example : tests check_d1eefdaebe9d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第二十四条（节选）　鼓励在旅游资源特点突出、旅游景点相对集中、旅游经济效益显著的区域，按照国家和本省有关规定建设旅游度假区、旅游扶贫试验区和生态旅游示范区。
政策表述与事项
-/
def check_d1eefdaebe9d_24 : Rule := ⟨"", [.encourage], .none, "在旅游资源特点突出、旅游景点相对集中、旅游经济效益显著的区域，按照国家和本省有关规定建设旅游度假区、旅游扶贫试验区和生态旅游示范区"⟩
theorem rule_d1eefdaebe9d_24 (e : Evidence) (cs : List Claim) :
    review check_d1eefdaebe9d_24 e cs = .matchesText ↔ applies check_d1eefdaebe9d_24 e cs :=
  matches_iff check_d1eefdaebe9d_24 e cs
example : tests check_d1eefdaebe9d_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第七条（节选）　鼓励和支持无线电新技术、新业务的开发与应用，促进无线电频谱资源共享，提高维护无线电波秩序的能力。
政策表述与事项
-/
def check_86d81edf253f_7 : Rule := ⟨"", [.encourage, .support], .none, "无线电新技术、新业务的开发与应用，促进无线电频谱资源共享，提高维护无线电波秩序的能力"⟩
theorem rule_86d81edf253f_7 (e : Evidence) (cs : List Claim) :
    review check_86d81edf253f_7 e cs = .matchesText ↔ applies check_86d81edf253f_7 e cs :=
  matches_iff check_86d81edf253f_7 e cs
example : tests check_86d81edf253f_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第七条（节选）　鼓励共同生活的其他成年家庭成员学习家庭教育知识，参加家庭教育指导和实践活动，共同构建文明、和睦的家庭关系。
政策表述与事项
-/
def check_cb49d8ffcad8_7 : Rule := ⟨"", [.encourage], .none, "共同生活的其他成年家庭成员学习家庭教育知识，参加家庭教育指导和实践活动，共同构建文明、和睦的家庭关系"⟩
theorem rule_cb49d8ffcad8_7 (e : Evidence) (cs : List Claim) :
    review check_cb49d8ffcad8_7 e cs = .matchesText ↔ applies check_cb49d8ffcad8_7 e cs :=
  matches_iff check_cb49d8ffcad8_7 e cs
example : tests check_cb49d8ffcad8_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第八条（节选）　引导、鼓励和支持未成年人参与家庭建设以及各类积极健康的文体活动、社会交往活动和社会公益活动。
政策表述与事项
-/
def check_cb49d8ffcad8_8 : Rule := ⟨"", [.guide, .encourage, .support], .none, "未成年人参与家庭建设以及各类积极健康的文体活动、社会交往活动和社会公益活动"⟩
theorem rule_cb49d8ffcad8_8 (e : Evidence) (cs : List Claim) :
    review check_cb49d8ffcad8_8 e cs = .matchesText ↔ applies check_cb49d8ffcad8_8 e cs :=
  matches_iff check_cb49d8ffcad8_8 e cs
example : tests check_cb49d8ffcad8_8 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第三十二条（节选）　支持和引导社区、社会工作者、社区社会组织、社区志愿者、社区公益慈善资源共同参与未成年人社会关爱服务体系建设，加强特殊未成年人群体的关爱救助保护工作。
政策表述与事项
-/
def check_cb49d8ffcad8_32 : Rule := ⟨"", [.support, .guide], .none, "社区、社会工作者、社区社会组织、社区志愿者、社区公益慈善资源共同参与未成年人社会关爱服务体系建设，加强特殊未成年人群体的关爱救助保护工作"⟩
theorem rule_cb49d8ffcad8_32 (e : Evidence) (cs : List Claim) :
    review check_cb49d8ffcad8_32 e cs = .matchesText ↔ applies check_cb49d8ffcad8_32 e cs :=
  matches_iff check_cb49d8ffcad8_32 e cs
example : tests check_cb49d8ffcad8_32 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第二十九条（节选）　鼓励企业、社会团体以及教育、科研机构等根据本单位实际，将参与标准制定情况纳入个人职称评聘指标，作为申报专业技术资格的业绩成果。
政策表述与事项
-/
def check_53ed42c2849c_29 : Rule := ⟨"", [.encourage], .none, "企业、社会团体以及教育、科研机构等根据本单位实际，将参与标准制定情况纳入个人职称评聘指标，作为申报专业技术资格的业绩成果"⟩
theorem rule_53ed42c2849c_29 (e : Evidence) (cs : List Claim) :
    review check_53ed42c2849c_29 e cs = .matchesText ↔ applies check_53ed42c2849c_29 e cs :=
  matches_iff check_53ed42c2849c_29 e cs
example : tests check_53ed42c2849c_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第三十二条（节选）　县级以上人民政府鼓励和支持企业、社会团体以及教育、科研机构等与国际标准化组织对接，推动国际标准化组织在本省设立机构。
政策表述与事项
-/
def check_53ed42c2849c_32 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "企业、社会团体以及教育、科研机构等与国际标准化组织对接，推动国际标准化组织在本省设立机构"⟩
theorem rule_53ed42c2849c_32 (e : Evidence) (cs : List Claim) :
    review check_53ed42c2849c_32 e cs = .matchesText ↔ applies check_53ed42c2849c_32 e cs :=
  matches_iff check_53ed42c2849c_32 e cs
example : tests check_53ed42c2849c_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第三十三条（节选）　鼓励社会团体、企业事业组织成立标准化工作组织，配备专（兼）职标准化工作人员，提高本单位标准化工作能力。
政策表述与事项
-/
def check_53ed42c2849c_33 : Rule := ⟨"", [.encourage], .none, "社会团体、企业事业组织成立标准化工作组织，配备专（兼）职标准化工作人员，提高本单位标准化工作能力"⟩
theorem rule_53ed42c2849c_33 (e : Evidence) (cs : List Claim) :
    review check_53ed42c2849c_33 e cs = .matchesText ↔ applies check_53ed42c2849c_33 e cs :=
  matches_iff check_53ed42c2849c_33 e cs
example : tests check_53ed42c2849c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二条（节选）　鼓励农民自建住宅和农村集中连片的民用建筑，使用建筑节能材料，采取建筑节能措施。
政策表述与事项
-/
def check_fe8bf1208709_2 : Rule := ⟨"", [.encourage], .none, "农民自建住宅和农村集中连片的民用建筑，使用建筑节能材料，采取建筑节能措施"⟩
theorem rule_fe8bf1208709_2 (e : Evidence) (cs : List Claim) :
    review check_fe8bf1208709_2 e cs = .matchesText ↔ applies check_fe8bf1208709_2 e cs :=
  matches_iff check_fe8bf1208709_2 e cs
example : tests check_fe8bf1208709_2 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第四条（节选）　鼓励民用建筑节能科学技术研究和产品开发，推广使用民用建筑节能的新技术、新工艺、新材料、新设备，扶持太阳能等可再生能源在民用建筑中的应用，推行先进的供热、供水、供气、供电方式，提高能源的利用效率。
政策表述与事项
-/
def check_fe8bf1208709_4 : Rule := ⟨"", [.encourage], .none, "民用建筑节能科学技术研究和产品开发，推广使用民用建筑节能的新技术、新工艺、新材料、新设备，扶持太阳能等可再生能源在民用建筑中的应用，推行先进的供热、供水、供气、供电方式，提高能源的利用效率"⟩
theorem rule_fe8bf1208709_4 (e : Evidence) (cs : List Claim) :
    review check_fe8bf1208709_4 e cs = .matchesText ↔ applies check_fe8bf1208709_4 e cs :=
  matches_iff check_fe8bf1208709_4 e cs
example : tests check_fe8bf1208709_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第四十三条（节选）　鼓励对民用建筑的屋顶、墙面等部位实施绿化，降低建筑能耗。
政策表述与事项
-/
def check_fe8bf1208709_43 : Rule := ⟨"", [.encourage], .none, "对民用建筑的屋顶、墙面等部位实施绿化，降低建筑能耗"⟩
theorem rule_fe8bf1208709_43 (e : Evidence) (cs : List Claim) :
    review check_fe8bf1208709_43 e cs = .matchesText ↔ applies check_fe8bf1208709_43 e cs :=
  matches_iff check_fe8bf1208709_43 e cs
example : tests check_fe8bf1208709_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第十七条（节选）　鼓励和支持民营企业依法通过出资入股、收购股权、认购可转债、股权置换等形式，参与国有企业改制重组、合资经营和混合所有制改革。
政策表述与事项
-/
def check_f5bc3fadea96_17 : Rule := ⟨"", [.encourage, .support], .none, "民营企业依法通过出资入股、收购股权、认购可转债、股权置换等形式，参与国有企业改制重组、合资经营和混合所有制改革"⟩
theorem rule_f5bc3fadea96_17 (e : Evidence) (cs : List Claim) :
    review check_f5bc3fadea96_17 e cs = .matchesText ↔ applies check_f5bc3fadea96_17 e cs :=
  matches_iff check_f5bc3fadea96_17 e cs
example : tests check_f5bc3fadea96_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第三十三条（节选）　鼓励保险机构开发适应民营企业和个体工商户分散风险、补偿损失的保险产品，开展融资贷款保证保险和信用保险业务，提高信用保险和贷款保证保险覆盖率。
政策表述与事项
-/
def check_f5bc3fadea96_33 : Rule := ⟨"", [.encourage], .none, "保险机构开发适应民营企业和个体工商户分散风险、补偿损失的保险产品，开展融资贷款保证保险和信用保险业务，提高信用保险和贷款保证保险覆盖率"⟩
theorem rule_f5bc3fadea96_33 (e : Evidence) (cs : List Claim) :
    review check_f5bc3fadea96_33 e cs = .matchesText ↔ applies check_f5bc3fadea96_33 e cs :=
  matches_iff check_f5bc3fadea96_33 e cs
example : tests check_f5bc3fadea96_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第三十九条（节选）　鼓励民营企业开展数字化共性技术研发，参与数据中心、工业互联网等新型基础设施建设和应用创新，加快推动数字化转型和技术改造，促进数字经济和实体经济融合发展。
政策表述与事项
-/
def check_f5bc3fadea96_39 : Rule := ⟨"", [.encourage], .none, "民营企业开展数字化共性技术研发，参与数据中心、工业互联网等新型基础设施建设和应用创新，加快推动数字化转型和技术改造，促进数字经济和实体经济融合发展"⟩
theorem rule_f5bc3fadea96_39 (e : Evidence) (cs : List Claim) :
    review check_f5bc3fadea96_39 e cs = .matchesText ↔ applies check_f5bc3fadea96_39 e cs :=
  matches_iff check_f5bc3fadea96_39 e cs
example : tests check_f5bc3fadea96_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第五条（节选）　鼓励单位和个人以多种形式参与水资源的开发、利用，其合法权益受法律保护。
政策表述与事项
-/
def check_1afa8a0a96d5_5 : Rule := ⟨"", [.encourage], .none, "单位和个人以多种形式参与水资源的开发、利用，其合法权益受法律保护"⟩
theorem rule_1afa8a0a96d5_5 (e : Evidence) (cs : List Claim) :
    review check_1afa8a0a96d5_5 e cs = .matchesText ↔ applies check_1afa8a0a96d5_5 e cs :=
  matches_iff check_1afa8a0a96d5_5 e cs
example : tests check_1afa8a0a96d5_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第九条（节选）　鼓励、引导社会资本参与汾河流域生态修复与保护。
政策表述与事项
-/
def check_900383ee45fc_9 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与汾河流域生态修复与保护"⟩
theorem rule_900383ee45fc_9 (e : Evidence) (cs : List Claim) :
    review check_900383ee45fc_9 e cs = .matchesText ↔ applies check_900383ee45fc_9 e cs :=
  matches_iff check_900383ee45fc_9 e cs
example : tests check_900383ee45fc_9 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第二十条（节选）　鼓励使用再生水，给予政策补贴。
政策表述与事项
-/
def check_900383ee45fc_20 : Rule := ⟨"", [.encourage], .none, "使用再生水，给予政策补贴"⟩
theorem rule_900383ee45fc_20 (e : Evidence) (cs : List Claim) :
    review check_900383ee45fc_20 e cs = .matchesText ↔ applies check_900383ee45fc_20 e cs :=
  matches_iff check_900383ee45fc_20 e cs
example : tests check_900383ee45fc_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第五条（节选）　倡导文明、健康、节约资源和保护环境的消费方式，反对浪费。
政策表述与事项
-/
def check_1e40c6ff9d63_5 : Rule := ⟨"", [.advocate], .none, "文明、健康、节约资源和保护环境的消费方式，反对浪费"⟩
theorem rule_1e40c6ff9d63_5 (e : Evidence) (cs : List Claim) :
    review check_1e40c6ff9d63_5 e cs = .matchesText ↔ applies check_1e40c6ff9d63_5 e cs :=
  matches_iff check_1e40c6ff9d63_5 e cs
example : tests check_1e40c6ff9d63_5 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第九条（节选）　鼓励将消防科学研究和技术创新成果转化为地方标准，推动地方标准升级为行业标准、国家标准。
政策表述与事项
-/
def check_926a84e4ae54_9 : Rule := ⟨"", [.encourage], .none, "将消防科学研究和技术创新成果转化为地方标准，推动地方标准升级为行业标准、国家标准"⟩
theorem rule_926a84e4ae54_9 (e : Evidence) (cs : List Claim) :
    review check_926a84e4ae54_9 e cs = .matchesText ↔ applies check_926a84e4ae54_9 e cs :=
  matches_iff check_926a84e4ae54_9 e cs
example : tests check_926a84e4ae54_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第三十四条（节选）　鼓励单位和个人开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，适度控制种植养殖等湿地利用规模，防止对湿地生态功能造成不利影响。
政策表述与事项
-/
def check_fc7b5e9e58a3_34 : Rule := ⟨"", [.encourage], .none, "单位和个人开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，适度控制种植养殖等湿地利用规模，防止对湿地生态功能造成不利影响"⟩
theorem rule_fc7b5e9e58a3_34 (e : Evidence) (cs : List Claim) :
    review check_fc7b5e9e58a3_34 e cs = .matchesText ↔ applies check_fc7b5e9e58a3_34 e cs :=
  matches_iff check_fc7b5e9e58a3_34 e cs
example : tests check_fc7b5e9e58a3_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第十二条（节选）　鼓励和支持煤炭生产企业推行绿色、智能生产方式，根据实际采用充填开采、保水开采、煤与共伴生资源共采等开采技术和装备。
政策表述与事项
-/
def check_0606e41092f9_12 : Rule := ⟨"", [.encourage, .support], .none, "煤炭生产企业推行绿色、智能生产方式，根据实际采用充填开采、保水开采、煤与共伴生资源共采等开采技术和装备"⟩
theorem rule_0606e41092f9_12 (e : Evidence) (cs : List Claim) :
    review check_0606e41092f9_12 e cs = .matchesText ↔ applies check_0606e41092f9_12 e cs :=
  matches_iff check_0606e41092f9_12 e cs
example : tests check_0606e41092f9_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第六条（节选）　鼓励和支持运用物联网、人工智能、大数据等，推动智慧物业、绿色物业发展，提升物业管理质量和服务水平。
政策表述与事项
-/
def check_17b1f4937134_6 : Rule := ⟨"", [.encourage, .support], .none, "运用物联网、人工智能、大数据等，推动智慧物业、绿色物业发展，提升物业管理质量和服务水平"⟩
theorem rule_17b1f4937134_6 (e : Evidence) (cs : List Claim) :
    review check_17b1f4937134_6 e cs = .matchesText ↔ applies check_17b1f4937134_6 e cs :=
  matches_iff check_17b1f4937134_6 e cs
example : tests check_17b1f4937134_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第五十条（节选）　鼓励设区的市、县级人民政府结合实际，对探望亲友、婚丧嫁娶和为业主、物业使用人提供配送、维修、安装等服务的临时停放车辆制定免费停放时段等优惠政策。
政策表述与事项
-/
def check_17b1f4937134_50 : Rule := ⟨"", [.encourage], .none, "设区的市、县级人民政府结合实际，对探望亲友、婚丧嫁娶和为业主、物业使用人提供配送、维修、安装等服务的临时停放车辆制定免费停放时段等优惠政策"⟩
theorem rule_17b1f4937134_50 (e : Evidence) (cs : List Claim) :
    review check_17b1f4937134_50 e cs = .matchesText ↔ applies check_17b1f4937134_50 e cs :=
  matches_iff check_17b1f4937134_50 e cs
example : tests check_17b1f4937134_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第七条（节选）　鼓励和支持社会力量参与知识产权保护相关工作，开展知识产权维权援助，提供知识产权保护服务。
政策表述与事项
-/
def check_89a4654f3225_7 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与知识产权保护相关工作，开展知识产权维权援助，提供知识产权保护服务"⟩
theorem rule_89a4654f3225_7 (e : Evidence) (cs : List Claim) :
    review check_89a4654f3225_7 e cs = .matchesText ↔ applies check_89a4654f3225_7 e cs :=
  matches_iff check_89a4654f3225_7 e cs
example : tests check_89a4654f3225_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第十二条（节选）　鼓励知识产权纠纷解决机构利用网络信息技术，线上解决知识产权纠纷。
政策表述与事项
-/
def check_89a4654f3225_12 : Rule := ⟨"", [.encourage], .none, "知识产权纠纷解决机构利用网络信息技术，线上解决知识产权纠纷"⟩
theorem rule_89a4654f3225_12 (e : Evidence) (cs : List Claim) :
    review check_89a4654f3225_12 e cs = .matchesText ↔ applies check_89a4654f3225_12 e cs :=
  matches_iff check_89a4654f3225_12 e cs
example : tests check_89a4654f3225_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第二十七条（节选）　鼓励企业、高等学校、科研机构等开展知识产权保护互助、协作，促进知识产权服务资源共享、保护工作与产业发展深度融合。
政策表述与事项
-/
def check_89a4654f3225_27 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构等开展知识产权保护互助、协作，促进知识产权服务资源共享、保护工作与产业发展深度融合"⟩
theorem rule_89a4654f3225_27 (e : Evidence) (cs : List Claim) :
    review check_89a4654f3225_27 e cs = .matchesText ↔ applies check_89a4654f3225_27 e cs :=
  matches_iff check_89a4654f3225_27 e cs
example : tests check_89a4654f3225_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第三十七条（节选）　鼓励和支持企业、高等学校、科研机构引进国内外高层次知识产权保护人才，培养知识产权保护专业人才。
政策表述与事项
-/
def check_89a4654f3225_37 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科研机构引进国内外高层次知识产权保护人才，培养知识产权保护专业人才"⟩
theorem rule_89a4654f3225_37 (e : Evidence) (cs : List Claim) :
    review check_89a4654f3225_37 e cs = .matchesText ↔ applies check_89a4654f3225_37 e cs :=
  matches_iff check_89a4654f3225_37 e cs
example : tests check_89a4654f3225_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第四条（节选）　鼓励矿产资源勘查、开发的科学技术研究，推广先进技术，提高矿产资源勘查、开发的科学技术水平。
政策表述与事项
-/
def check_d758c040305c_4 : Rule := ⟨"", [.encourage], .none, "矿产资源勘查、开发的科学技术研究，推广先进技术，提高矿产资源勘查、开发的科学技术水平"⟩
theorem rule_d758c040305c_4 (e : Evidence) (cs : List Claim) :
    review check_d758c040305c_4 e cs = .matchesText ↔ applies check_d758c040305c_4 e cs :=
  matches_iff check_d758c040305c_4 e cs
example : tests check_d758c040305c_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十一条（节选）　鼓励市场主体建立健全内部信用管理制度，提升信用管理能力，自觉防范信用风险。
政策表述与事项
-/
def check_6a9c7b1d79ed_11 : Rule := ⟨"", [.encourage], .none, "市场主体建立健全内部信用管理制度，提升信用管理能力，自觉防范信用风险"⟩
theorem rule_6a9c7b1d79ed_11 (e : Evidence) (cs : List Claim) :
    review check_6a9c7b1d79ed_11 e cs = .matchesText ↔ applies check_6a9c7b1d79ed_11 e cs :=
  matches_iff check_6a9c7b1d79ed_11 e cs
example : tests check_6a9c7b1d79ed_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第二十条（节选）　鼓励信用主体通过声明、自愿注册、自主申报等形式，向公共信用信息提供单位提供自身非公共信用信息，并对信息的合法性、真实性、准确性负责。
政策表述与事项
-/
def check_6a9c7b1d79ed_20 : Rule := ⟨"", [.encourage], .none, "信用主体通过声明、自愿注册、自主申报等形式，向公共信用信息提供单位提供自身非公共信用信息，并对信息的合法性、真实性、准确性负责"⟩
theorem rule_6a9c7b1d79ed_20 (e : Evidence) (cs : List Claim) :
    review check_6a9c7b1d79ed_20 e cs = .matchesText ↔ applies check_6a9c7b1d79ed_20 e cs :=
  matches_iff check_6a9c7b1d79ed_20 e cs
example : tests check_6a9c7b1d79ed_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第十八条（节选）　鼓励社区卫生服务中心、乡镇卫生院或养老服务机构、特困人员供养服务设施（敬老院），改建为社区医养结合服务设施，重点为失能、慢性病、高龄、残疾等老年人提供以健康教育、预防保健、疾病诊治、康复护理、安宁疗护为主，兼顾日常生活照料的医养结合服务。
政策表述与事项
-/
def check_c63211af4537_18 : Rule := ⟨"", [.encourage], .none, "社区卫生服务中心、乡镇卫生院或养老服务机构、特困人员供养服务设施（敬老院），改建为社区医养结合服务设施，重点为失能、慢性病、高龄、残疾等老年人提供以健康教育、预防保健、疾病诊治、康复护理、安宁疗护为主，兼顾日常生活照料的医养结合服务"⟩
theorem rule_c63211af4537_18 (e : Evidence) (cs : List Claim) :
    review check_c63211af4537_18 e cs = .matchesText ↔ applies check_c63211af4537_18 e cs :=
  matches_iff check_c63211af4537_18 e cs
example : tests check_c63211af4537_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第十九条（节选）　鼓励有条件的医疗卫生机构为失能、慢性病、高龄、残疾等行动不便或确有困难的老年人提供家庭病床、上门巡诊等居家医疗、护理服务，并按有关规定报销相关医疗费用。
政策表述与资格
-/
def check_c63211af4537_19 : Rule := ⟨"", [.encourage], .qualification "有条件的", "医疗卫生机构为失能、慢性病、高龄、残疾等行动不便或确有困难的老年人提供家庭病床、上门巡诊等居家医疗、护理服务，并按有关规定报销相关医疗费用"⟩
theorem rule_c63211af4537_19 (e : Evidence) (cs : List Claim) :
    review check_c63211af4537_19 e cs = .matchesText ↔ applies check_c63211af4537_19 e cs :=
  matches_iff check_c63211af4537_19 e cs
example : tests check_c63211af4537_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第二十一条（节选）　鼓励市场主体建设社区居家养老服务平台，为老年人提供菜单式服务。
政策表述与事项
-/
def check_c63211af4537_21 : Rule := ⟨"", [.encourage], .none, "市场主体建设社区居家养老服务平台，为老年人提供菜单式服务"⟩
theorem rule_c63211af4537_21 (e : Evidence) (cs : List Claim) :
    review check_c63211af4537_21 e cs = .matchesText ↔ applies check_c63211af4537_21 e cs :=
  matches_iff check_c63211af4537_21 e cs
example : tests check_c63211af4537_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第二十七条（节选）　鼓励和支持高等学校、中等职业学校开设养老服务相关专业或者课程，培养养老服务管理和养老护理人才。
政策表述与事项
-/
def check_c63211af4537_27 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、中等职业学校开设养老服务相关专业或者课程，培养养老服务管理和养老护理人才"⟩
theorem rule_c63211af4537_27 (e : Evidence) (cs : List Claim) :
    review check_c63211af4537_27 e cs = .matchesText ↔ applies check_c63211af4537_27 e cs :=
  matches_iff check_c63211af4537_27 e cs
example : tests check_c63211af4537_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第十三条（节选）　支持高等学校加强基础学科建设和基础研究人才培养，完善基础研究人才评价体系，推进学科交叉融合，提高基础研究能力。
政策表述与事项
-/
def check_ffcac9ec235b_13 : Rule := ⟨"", [.support], .none, "高等学校加强基础学科建设和基础研究人才培养，完善基础研究人才评价体系，推进学科交叉融合，提高基础研究能力"⟩
theorem rule_ffcac9ec235b_13 (e : Evidence) (cs : List Claim) :
    review check_ffcac9ec235b_13 e cs = .matchesText ↔ applies check_ffcac9ec235b_13 e cs :=
  matches_iff check_ffcac9ec235b_13 e cs
example : tests check_ffcac9ec235b_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第十七条（节选）　鼓励企业、高等学校、科学技术研究开发机构以及其他社会组织联合实施科技成果转化，按照市场机制合作建立研究开发平台、技术转移机构、创新联合体等，共同开展研究开发、成果应用与推广、标准制定等活动。
政策表述与事项
-/
def check_ffcac9ec235b_17 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科学技术研究开发机构以及其他社会组织联合实施科技成果转化，按照市场机制合作建立研究开发平台、技术转移机构、创新联合体等，共同开展研究开发、成果应用与推广、标准制定等活动"⟩
theorem rule_ffcac9ec235b_17 (e : Evidence) (cs : List Claim) :
    review check_ffcac9ec235b_17 e cs = .matchesText ↔ applies check_ffcac9ec235b_17 e cs :=
  matches_iff check_ffcac9ec235b_17 e cs
example : tests check_ffcac9ec235b_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第三十三条（节选）　鼓励科学技术研究开发机构依法与社会资本合作、接受社会捐赠及资助等，拓宽经费来源渠道。
政策表述与事项
-/
def check_ffcac9ec235b_33 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构依法与社会资本合作、接受社会捐赠及资助等，拓宽经费来源渠道"⟩
theorem rule_ffcac9ec235b_33 (e : Evidence) (cs : List Claim) :
    review check_ffcac9ec235b_33 e cs = .matchesText ↔ applies check_ffcac9ec235b_33 e cs :=
  matches_iff check_ffcac9ec235b_33 e cs
example : tests check_ffcac9ec235b_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第十七条（节选）　鼓励和支持经济林产品生产者、经营者依法建设经济林产品初加工和贮藏保鲜设施，提高经济林产品商品率、贮藏保鲜能力和市场竞争力。
政策表述与事项
-/
def check_9ec36233b1da_17 : Rule := ⟨"", [.encourage, .support], .none, "经济林产品生产者、经营者依法建设经济林产品初加工和贮藏保鲜设施，提高经济林产品商品率、贮藏保鲜能力和市场竞争力"⟩
theorem rule_9ec36233b1da_17 (e : Evidence) (cs : List Claim) :
    review check_9ec36233b1da_17 e cs = .matchesText ↔ applies check_9ec36233b1da_17 e cs :=
  matches_iff check_9ec36233b1da_17 e cs
example : tests check_9ec36233b1da_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第五条（节选）　鼓励和支持绿色建筑技术的研究、开发、示范、推广和宣传培训，促进绿色建筑技术创新和知识普及。
政策表述与事项
-/
def check_604cbc00275b_5 : Rule := ⟨"", [.encourage, .support], .none, "绿色建筑技术的研究、开发、示范、推广和宣传培训，促进绿色建筑技术创新和知识普及"⟩
theorem rule_604cbc00275b_5 (e : Evidence) (cs : List Claim) :
    review check_604cbc00275b_5 e cs = .matchesText ↔ applies check_604cbc00275b_5 e cs :=
  matches_iff check_604cbc00275b_5 e cs
example : tests check_604cbc00275b_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第三十一条（节选）　鼓励建筑节能服务机构采用合同能源管理方式，为绿色建筑运行、既有民用建筑绿色化改造提供服务。
政策表述与事项
-/
def check_604cbc00275b_31 : Rule := ⟨"", [.encourage], .none, "建筑节能服务机构采用合同能源管理方式，为绿色建筑运行、既有民用建筑绿色化改造提供服务"⟩
theorem rule_604cbc00275b_31 (e : Evidence) (cs : List Claim) :
    review check_604cbc00275b_31 e cs = .matchesText ↔ applies check_604cbc00275b_31 e cs :=
  matches_iff check_604cbc00275b_31 e cs
example : tests check_604cbc00275b_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
