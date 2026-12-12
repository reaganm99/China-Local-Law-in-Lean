import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第十四条（节选）　鼓励金融机构通过创新信贷模式，拓宽担保物范围等方式，依法开展集体经营性建设用地使用权、土地经营权等抵押、质押融资业务。
政策表述与事项
-/
def check_d7957285c5c0_14 : Rule := ⟨"", [.encourage], .none, "金融机构通过创新信贷模式，拓宽担保物范围等方式，依法开展集体经营性建设用地使用权、土地经营权等抵押、质押融资业务"⟩
theorem rule_d7957285c5c0_14 (e : Evidence) (cs : List Claim) :
    review check_d7957285c5c0_14 e cs = .matchesText ↔ applies check_d7957285c5c0_14 e cs :=
  matches_iff check_d7957285c5c0_14 e cs
example : tests check_d7957285c5c0_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第七条（节选）　鼓励养犬协会、动物保护组织等社会组织依法参与养犬管理活动，协助有关部门做好养犬管理工作。
政策表述与事项
-/
def check_816d71ce1a18_7 : Rule := ⟨"", [.encourage], .none, "养犬协会、动物保护组织等社会组织依法参与养犬管理活动，协助有关部门做好养犬管理工作"⟩
theorem rule_816d71ce1a18_7 (e : Evidence) (cs : List Claim) :
    review check_816d71ce1a18_7 e cs = .matchesText ↔ applies check_816d71ce1a18_7 e cs :=
  matches_iff check_816d71ce1a18_7 e cs
example : tests check_816d71ce1a18_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第六条（节选）　支持家庭承担养老功能，发挥家庭养老基础作用。
政策表述与事项
-/
def check_9fdd23174186_6 : Rule := ⟨"", [.support], .none, "家庭承担养老功能，发挥家庭养老基础作用"⟩
theorem rule_9fdd23174186_6 (e : Evidence) (cs : List Claim) :
    review check_9fdd23174186_6 e cs = .matchesText ↔ applies check_9fdd23174186_6 e cs :=
  matches_iff check_9fdd23174186_6 e cs
example : tests check_9fdd23174186_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第二十条（节选）　鼓励符合条件的养老服务组织按照养老机构服务内容和标准，在有需求的失能老年人家中设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供二十四小时专业化养老服务。
政策表述与资格
-/
def check_9fdd23174186_20 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "养老服务组织按照养老机构服务内容和标准，在有需求的失能老年人家中设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供二十四小时专业化养老服务"⟩
theorem rule_9fdd23174186_20 (e : Evidence) (cs : List Claim) :
    review check_9fdd23174186_20 e cs = .matchesText ↔ applies check_9fdd23174186_20 e cs :=
  matches_iff check_9fdd23174186_20 e cs
example : tests check_9fdd23174186_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第二十五条（节选）　鼓励支持社会组织、企业和个人以独资、合资、合作等方式兴办养老机构，通过委托管理、合资、合作等方式参与或者承接运营政府投资举办的养老机构。
政策表述与事项
-/
def check_9fdd23174186_25 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、企业和个人以独资、合资、合作等方式兴办养老机构，通过委托管理、合资、合作等方式参与或者承接运营政府投资举办的养老机构"⟩
theorem rule_9fdd23174186_25 (e : Evidence) (cs : List Claim) :
    review check_9fdd23174186_25 e cs = .matchesText ↔ applies check_9fdd23174186_25 e cs :=
  matches_iff check_9fdd23174186_25 e cs
example : tests check_9fdd23174186_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十一条（节选）　支持开展智慧健康养老应用试点示范，促进新一代信息技术和智能硬件等产品在养老服务领域深度应用。
政策表述与事项
-/
def check_9fdd23174186_41 : Rule := ⟨"", [.support], .none, "开展智慧健康养老应用试点示范，促进新一代信息技术和智能硬件等产品在养老服务领域深度应用"⟩
theorem rule_9fdd23174186_41 (e : Evidence) (cs : List Claim) :
    review check_9fdd23174186_41 e cs = .matchesText ↔ applies check_9fdd23174186_41 e cs :=
  matches_iff check_9fdd23174186_41 e cs
example : tests check_9fdd23174186_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十四条（节选）　支持养老服务产业聚集区、康养基地、智慧养老产业基地和养老康复辅具产业园等养老特色产业园区建设，创新和丰富养老服务产业新模式与新业态。
政策表述与事项
-/
def check_9fdd23174186_44 : Rule := ⟨"", [.support], .none, "养老服务产业聚集区、康养基地、智慧养老产业基地和养老康复辅具产业园等养老特色产业园区建设，创新和丰富养老服务产业新模式与新业态"⟩
theorem rule_9fdd23174186_44 (e : Evidence) (cs : List Claim) :
    review check_9fdd23174186_44 e cs = .matchesText ↔ applies check_9fdd23174186_44 e cs :=
  matches_iff check_9fdd23174186_44 e cs
example : tests check_9fdd23174186_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十七条（节选）　鼓励和支持各类院校、培训机构设置养老服务、康复护理、社会工作等相关专业或者培训项目，在养老服务组织、医疗机构设立教学实训基地，培养养老服务专业人才。
政策表述与事项
-/
def check_9fdd23174186_47 : Rule := ⟨"", [.encourage, .support], .none, "各类院校、培训机构设置养老服务、康复护理、社会工作等相关专业或者培训项目，在养老服务组织、医疗机构设立教学实训基地，培养养老服务专业人才"⟩
theorem rule_9fdd23174186_47 (e : Evidence) (cs : List Claim) :
    review check_9fdd23174186_47 e cs = .matchesText ↔ applies check_9fdd23174186_47 e cs :=
  matches_iff check_9fdd23174186_47 e cs
example : tests check_9fdd23174186_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第九条（节选）　鼓励公民、法人和其他组织参与文物保护，依法设立文物保护基金。
政策表述与事项
-/
def check_ca0e308ea003_9 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与文物保护，依法设立文物保护基金"⟩
theorem rule_ca0e308ea003_9 (e : Evidence) (cs : List Claim) :
    review check_ca0e308ea003_9 e cs = .matchesText ↔ applies check_ca0e308ea003_9 e cs :=
  matches_iff check_ca0e308ea003_9 e cs
example : tests check_ca0e308ea003_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第二十六条（节选）　鼓励充分运用互联网、大数据、云计算、人工智能等现代信息技术，推进文物数字化工作。
政策表述与事项
-/
def check_ca0e308ea003_26 : Rule := ⟨"", [.encourage], .none, "充分运用互联网、大数据、云计算、人工智能等现代信息技术，推进文物数字化工作"⟩
theorem rule_ca0e308ea003_26 (e : Evidence) (cs : List Claim) :
    review check_ca0e308ea003_26 e cs = .matchesText ↔ applies check_ca0e308ea003_26 e cs :=
  matches_iff check_ca0e308ea003_26 e cs
example : tests check_ca0e308ea003_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第六条（节选）　鼓励高等院校、科研机构和企业参与海绵城市相关工作，研发、推广、应用海绵城市新技术、新工艺、新材料、新设备。
政策表述与事项
-/
def check_b3a2da714978_6 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构和企业参与海绵城市相关工作，研发、推广、应用海绵城市新技术、新工艺、新材料、新设备"⟩
theorem rule_b3a2da714978_6 (e : Evidence) (cs : List Claim) :
    review check_b3a2da714978_6 e cs = .matchesText ↔ applies check_b3a2da714978_6 e cs :=
  matches_iff check_b3a2da714978_6 e cs
example : tests check_b3a2da714978_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第六条（节选）　鼓励、支持和引导公民、法人和其他组织以捐赠、资助、依法设立基金会等形式，参与非物质文化遗产保护、传承和利用。
政策表述与事项
-/
def check_db93bfc20414_6 : Rule := ⟨"", [.encourage, .support, .guide], .none, "公民、法人和其他组织以捐赠、资助、依法设立基金会等形式，参与非物质文化遗产保护、传承和利用"⟩
theorem rule_db93bfc20414_6 (e : Evidence) (cs : List Claim) :
    review check_db93bfc20414_6 e cs = .matchesText ↔ applies check_db93bfc20414_6 e cs :=
  matches_iff check_db93bfc20414_6 e cs
example : tests check_db93bfc20414_6 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
