import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第十一条（节选）　鼓励有条件的林权经营者建立面积不少于六十亩的义务植树基地、接待点，组织开展义务植树接待工作。
政策表述与资格
-/
def check_57a001b8b52d_11 : Rule := ⟨"", [.encourage], .qualification "有条件的", "林权经营者建立面积不少于六十亩的义务植树基地、接待点，组织开展义务植树接待工作"⟩
theorem rule_57a001b8b52d_11 (e : Evidence) (cs : List Claim) :
    review check_57a001b8b52d_11 e cs = .matchesText ↔ applies check_57a001b8b52d_11 e cs :=
  matches_iff check_57a001b8b52d_11 e cs
example : tests check_57a001b8b52d_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第五条（节选）　鼓励开展宁静小区、静音车厢等宁静区域创建活动，共同维护生活环境和谐安宁。
政策表述与事项
-/
def check_c2cb99ba4d3c_5 : Rule := ⟨"", [.encourage], .none, "开展宁静小区、静音车厢等宁静区域创建活动，共同维护生活环境和谐安宁"⟩
theorem rule_c2cb99ba4d3c_5 (e : Evidence) (cs : List Claim) :
    review check_c2cb99ba4d3c_5 e cs = .matchesText ↔ applies check_c2cb99ba4d3c_5 e cs :=
  matches_iff check_c2cb99ba4d3c_5 e cs
example : tests check_c2cb99ba4d3c_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第五条（节选）　鼓励和引导社会资本参与管廊运营。
政策表述与事项
-/
def check_fc1a75d9e9cf_5 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与管廊运营"⟩
theorem rule_fc1a75d9e9cf_5 (e : Evidence) (cs : List Claim) :
    review check_fc1a75d9e9cf_5 e cs = .matchesText ↔ applies check_fc1a75d9e9cf_5 e cs :=
  matches_iff check_fc1a75d9e9cf_5 e cs
example : tests check_fc1a75d9e9cf_5 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第三十八条（节选）　倡导沿街单位内部厕所对外开放使用，并设置明显标识。
政策表述与事项
-/
def check_c1b654bc03ab_38 : Rule := ⟨"", [.advocate], .none, "沿街单位内部厕所对外开放使用，并设置明显标识"⟩
theorem rule_c1b654bc03ab_38 (e : Evidence) (cs : List Claim) :
    review check_c1b654bc03ab_38 e cs = .matchesText ↔ applies check_c1b654bc03ab_38 e cs :=
  matches_iff check_c1b654bc03ab_38 e cs
example : tests check_c1b654bc03ab_38 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第八条（节选）　鼓励和支持市政设施科学技术研究，推广先进技术，促进现代信息技术与市政设施管理服务相融合，提高市政设施现代化数字化管理水平。
政策表述与事项
-/
def check_972e51a6eb71_8 : Rule := ⟨"", [.encourage, .support], .none, "市政设施科学技术研究，推广先进技术，促进现代信息技术与市政设施管理服务相融合，提高市政设施现代化数字化管理水平"⟩
theorem rule_972e51a6eb71_8 (e : Evidence) (cs : List Claim) :
    review check_972e51a6eb71_8 e cs = .matchesText ↔ applies check_972e51a6eb71_8 e cs :=
  matches_iff check_972e51a6eb71_8 e cs
example : tests check_972e51a6eb71_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第六条（节选）　鼓励和引导各类市场经营主体参与建设示范中心城市工作，依法保护其合法权益。
政策表述与事项
-/
def check_97d706d20909_6 : Rule := ⟨"", [.encourage, .guide], .none, "各类市场经营主体参与建设示范中心城市工作，依法保护其合法权益"⟩
theorem rule_97d706d20909_6 (e : Evidence) (cs : List Claim) :
    review check_97d706d20909_6 e cs = .matchesText ↔ applies check_97d706d20909_6 e cs :=
  matches_iff check_97d706d20909_6 e cs
example : tests check_97d706d20909_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第十六条（节选）　引导电力企业合理安排新型电力系统项目建设周期。
政策表述与事项
-/
def check_97d706d20909_16 : Rule := ⟨"", [.guide], .none, "电力企业合理安排新型电力系统项目建设周期"⟩
theorem rule_97d706d20909_16 (e : Evidence) (cs : List Claim) :
    review check_97d706d20909_16 e cs = .matchesText ↔ applies check_97d706d20909_16 e cs :=
  matches_iff check_97d706d20909_16 e cs
example : tests check_97d706d20909_16 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十一条（节选）　鼓励各类市场经营主体依托省电力交易中心，积极参与绿电、绿证交易，依法保障其合法权益。
政策表述与事项
-/
def check_97d706d20909_21 : Rule := ⟨"", [.encourage], .none, "各类市场经营主体依托省电力交易中心，积极参与绿电、绿证交易，依法保障其合法权益"⟩
theorem rule_97d706d20909_21 (e : Evidence) (cs : List Claim) :
    review check_97d706d20909_21 e cs = .matchesText ↔ applies check_97d706d20909_21 e cs :=
  matches_iff check_97d706d20909_21 e cs
example : tests check_97d706d20909_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第五条（节选）　鼓励园区、企业、社区、学校、医院、家庭等开展绿色发展实践，建设绿色园区、绿色企业、绿色社区、绿色学校、绿色医院和绿色家庭。
政策表述与事项
-/
def check_1445905ad4fa_5 : Rule := ⟨"", [.encourage], .none, "园区、企业、社区、学校、医院、家庭等开展绿色发展实践，建设绿色园区、绿色企业、绿色社区、绿色学校、绿色医院和绿色家庭"⟩
theorem rule_1445905ad4fa_5 (e : Evidence) (cs : List Claim) :
    review check_1445905ad4fa_5 e cs = .matchesText ↔ applies check_1445905ad4fa_5 e cs :=
  matches_iff check_1445905ad4fa_5 e cs
example : tests check_1445905ad4fa_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十三条（节选）　引导企业强化关键产业技术研发与成果转化。
政策表述与事项
-/
def check_1445905ad4fa_13 : Rule := ⟨"", [.guide], .none, "企业强化关键产业技术研发与成果转化"⟩
theorem rule_1445905ad4fa_13 (e : Evidence) (cs : List Claim) :
    review check_1445905ad4fa_13 e cs = .matchesText ↔ applies check_1445905ad4fa_13 e cs :=
  matches_iff check_1445905ad4fa_13 e cs
example : tests check_1445905ad4fa_13 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十六条（节选）　鼓励科研机构、高等院校、企事业单位、科技人员和社会力量采取多种形式，依法创办各类技术中介服务机构。
政策表述与事项
-/
def check_c66e1fa99fdb_16 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校、企事业单位、科技人员和社会力量采取多种形式，依法创办各类技术中介服务机构"⟩
theorem rule_c66e1fa99fdb_16 (e : Evidence) (cs : List Claim) :
    review check_c66e1fa99fdb_16 e cs = .matchesText ↔ applies check_c66e1fa99fdb_16 e cs :=
  matches_iff check_c66e1fa99fdb_16 e cs
example : tests check_c66e1fa99fdb_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十九条（节选）　鼓励技术中介服务机构按照自愿、平等、公开的原则依法组建行业协会，并依法开展活动。
政策表述与事项
-/
def check_c66e1fa99fdb_19 : Rule := ⟨"", [.encourage], .none, "技术中介服务机构按照自愿、平等、公开的原则依法组建行业协会，并依法开展活动"⟩
theorem rule_c66e1fa99fdb_19 (e : Evidence) (cs : List Claim) :
    review check_c66e1fa99fdb_19 e cs = .matchesText ↔ applies check_c66e1fa99fdb_19 e cs :=
  matches_iff check_c66e1fa99fdb_19 e cs
example : tests check_c66e1fa99fdb_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第七条（节选）　倡导绿色、安全、诚信、文明的旅游活动。
政策表述与事项
-/
def check_282bce5024c0_7 : Rule := ⟨"", [.advocate], .none, "绿色、安全、诚信、文明的旅游活动"⟩
theorem rule_282bce5024c0_7 (e : Evidence) (cs : List Claim) :
    review check_282bce5024c0_7 e cs = .matchesText ↔ applies check_282bce5024c0_7 e cs :=
  matches_iff check_282bce5024c0_7 e cs
example : tests check_282bce5024c0_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第十二条（节选）　鼓励单位和个人采用电气火灾监控技术，提升对电气线路和设备运行状态的监测、预警和处置能力。
政策表述与事项
-/
def check_628a85878e3b_12 : Rule := ⟨"", [.encourage], .none, "单位和个人采用电气火灾监控技术，提升对电气线路和设备运行状态的监测、预警和处置能力"⟩
theorem rule_628a85878e3b_12 (e : Evidence) (cs : List Claim) :
    review check_628a85878e3b_12 e cs = .matchesText ↔ applies check_628a85878e3b_12 e cs :=
  matches_iff check_628a85878e3b_12 e cs
example : tests check_628a85878e3b_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第八条（节选）　鼓励采用新技术、新方法，促进互联网与物业管理深度融合，提升物业管理质量和服务水平，推动物业服务向智能、绿色方向发展。
政策表述与事项
-/
def check_0e50ab69a8e7_8 : Rule := ⟨"", [.encourage], .none, "采用新技术、新方法，促进互联网与物业管理深度融合，提升物业管理质量和服务水平，推动物业服务向智能、绿色方向发展"⟩
theorem rule_0e50ab69a8e7_8 (e : Evidence) (cs : List Claim) :
    review check_0e50ab69a8e7_8 e cs = .matchesText ↔ applies check_0e50ab69a8e7_8 e cs :=
  matches_iff check_0e50ab69a8e7_8 e cs
example : tests check_0e50ab69a8e7_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第八条（节选）　倡导公民以及其他组织开展生态环境保护宣传、监督，参与生态环境科普教育和实践。
政策表述与事项
-/
def check_666ea80f18bf_8 : Rule := ⟨"", [.advocate], .none, "公民以及其他组织开展生态环境保护宣传、监督，参与生态环境科普教育和实践"⟩
theorem rule_666ea80f18bf_8 (e : Evidence) (cs : List Claim) :
    review check_666ea80f18bf_8 e cs = .matchesText ↔ applies check_666ea80f18bf_8 e cs :=
  matches_iff check_666ea80f18bf_8 e cs
example : tests check_666ea80f18bf_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第二十条（节选）　鼓励有条件的宾馆、饭店、商场等公共场所，机关、企业事业单位以及住宅小区建设再生水收集、处理、循环利用设施。
政策表述与资格
-/
def check_10aa276102e6_20 : Rule := ⟨"", [.encourage], .qualification "有条件的", "宾馆、饭店、商场等公共场所，机关、企业事业单位以及住宅小区建设再生水收集、处理、循环利用设施"⟩
theorem rule_10aa276102e6_20 (e : Evidence) (cs : List Claim) :
    review check_10aa276102e6_20 e cs = .matchesText ↔ applies check_10aa276102e6_20 e cs :=
  matches_iff check_10aa276102e6_20 e cs
example : tests check_10aa276102e6_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第四条（节选）　倡导通过净菜上市、改进加工工艺和文明用餐等方式，减少餐厨垃圾的产生量。
政策表述与方式
-/
def check_d4c7f8dc6bba_4 : Rule := ⟨"", [.advocate], .method "通过净菜上市、改进加工工艺和文明用餐等方式", "减少餐厨垃圾的产生量"⟩
theorem rule_d4c7f8dc6bba_4 (e : Evidence) (cs : List Claim) :
    review check_d4c7f8dc6bba_4 e cs = .matchesText ↔ applies check_d4c7f8dc6bba_4 e cs :=
  matches_iff check_d4c7f8dc6bba_4 e cs
example : tests check_d4c7f8dc6bba_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
