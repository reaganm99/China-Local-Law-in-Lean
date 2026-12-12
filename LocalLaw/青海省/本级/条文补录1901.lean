import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第十五条（节选）　鼓励和支持高等学校、科研机构与企业联合组建研究开发平台、知识产权运营中心、创新联合体等，促进专利与产业发展深度融合，实现专利技术产业化。
政策表述与事项
-/
def check_aeb4c8f906f4_15 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构与企业联合组建研究开发平台、知识产权运营中心、创新联合体等，促进专利与产业发展深度融合，实现专利技术产业化"⟩
theorem rule_aeb4c8f906f4_15 (e : Evidence) (cs : List Claim) :
    review check_aeb4c8f906f4_15 e cs = .matchesText ↔ applies check_aeb4c8f906f4_15 e cs :=
  matches_iff check_aeb4c8f906f4_15 e cs
example : tests check_aeb4c8f906f4_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第十六条（节选）　鼓励和支持专利权人依法运用专利参与国际标准、国家标准、行业标准和地方标准的制定，推动自主研发的专利技术形成相关技术标准。
政策表述与事项
-/
def check_aeb4c8f906f4_16 : Rule := ⟨"", [.encourage, .support], .none, "专利权人依法运用专利参与国际标准、国家标准、行业标准和地方标准的制定，推动自主研发的专利技术形成相关技术标准"⟩
theorem rule_aeb4c8f906f4_16 (e : Evidence) (cs : List Claim) :
    review check_aeb4c8f906f4_16 e cs = .matchesText ↔ applies check_aeb4c8f906f4_16 e cs :=
  matches_iff check_aeb4c8f906f4_16 e cs
example : tests check_aeb4c8f906f4_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第三十二条（节选）　鼓励高等学校、科研机构、企业建立健全专利管理制度，培育、开发和保护具有自主知识产权的核心技术。
政策表述与事项
-/
def check_aeb4c8f906f4_32 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构、企业建立健全专利管理制度，培育、开发和保护具有自主知识产权的核心技术"⟩
theorem rule_aeb4c8f906f4_32 (e : Evidence) (cs : List Claim) :
    review check_aeb4c8f906f4_32 e cs = .matchesText ↔ applies check_aeb4c8f906f4_32 e cs :=
  matches_iff check_aeb4c8f906f4_32 e cs
example : tests check_aeb4c8f906f4_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第四十条（节选）　鼓励中医药机构同国外相关机构开展项目合作，举办中医医疗机构、诊所和养生保健机构，推进多层次中医药国际交流合作。
政策表述与事项
-/
def check_2856aecad94c_40 : Rule := ⟨"", [.encourage], .none, "中医药机构同国外相关机构开展项目合作，举办中医医疗机构、诊所和养生保健机构，推进多层次中医药国际交流合作"⟩
theorem rule_2856aecad94c_40 (e : Evidence) (cs : List Claim) :
    review check_2856aecad94c_40 e cs = .matchesText ↔ applies check_2856aecad94c_40 e cs :=
  matches_iff check_2856aecad94c_40 e cs
example : tests check_2856aecad94c_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第六条（节选）　鼓励和支持各地区、各部门结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施，复制借鉴推广省内外行之有效的改革措施。
政策表述与事项
-/
def check_b0874dab98fa_6 : Rule := ⟨"", [.encourage, .support], .none, "各地区、各部门结合实际情况，在法治框架内积极探索原创性、差异化的优化营商环境具体措施，复制借鉴推广省内外行之有效的改革措施"⟩
theorem rule_b0874dab98fa_6 (e : Evidence) (cs : List Claim) :
    review check_b0874dab98fa_6 e cs = .matchesText ↔ applies check_b0874dab98fa_6 e cs :=
  matches_iff check_b0874dab98fa_6 e cs
example : tests check_b0874dab98fa_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第十七条（节选）　鼓励银行业金融机构按照国家有关规定，完善授信尽职免责规定和绩效考核方案，提高金融服务水平。
政策表述与事项
-/
def check_a8c0584e3717_17 : Rule := ⟨"", [.encourage], .none, "银行业金融机构按照国家有关规定，完善授信尽职免责规定和绩效考核方案，提高金融服务水平"⟩
theorem rule_a8c0584e3717_17 (e : Evidence) (cs : List Claim) :
    review check_a8c0584e3717_17 e cs = .matchesText ↔ applies check_a8c0584e3717_17 e cs :=
  matches_iff check_a8c0584e3717_17 e cs
example : tests check_a8c0584e3717_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第二十三条（节选）　支持利用闲置的商业用房、工业厂房、企业库房和物流设施等，为创业者提供低成本生产经营场所。
政策表述与事项
-/
def check_a8c0584e3717_23 : Rule := ⟨"", [.support], .none, "利用闲置的商业用房、工业厂房、企业库房和物流设施等，为创业者提供低成本生产经营场所"⟩
theorem rule_a8c0584e3717_23 (e : Evidence) (cs : List Claim) :
    review check_a8c0584e3717_23 e cs = .matchesText ↔ applies check_a8c0584e3717_23 e cs :=
  matches_iff check_a8c0584e3717_23 e cs
example : tests check_a8c0584e3717_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第十六条（节选）　鼓励和支持科技服务机构依法开展科技成果转化服务、知识产权分析评议、专利导航、技术交流合作、技术贸易等活动，引进先进技术和科技成果在本省转化。
政策表述与事项
-/
def check_ea0b539ec18d_16 : Rule := ⟨"", [.encourage, .support], .none, "科技服务机构依法开展科技成果转化服务、知识产权分析评议、专利导航、技术交流合作、技术贸易等活动，引进先进技术和科技成果在本省转化"⟩
theorem rule_ea0b539ec18d_16 (e : Evidence) (cs : List Claim) :
    review check_ea0b539ec18d_16 e cs = .matchesText ↔ applies check_ea0b539ec18d_16 e cs :=
  matches_iff check_ea0b539ec18d_16 e cs
example : tests check_ea0b539ec18d_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十条（节选）　鼓励和支持企业通过购买科技成果、技术入股等方式，承接高等院校、研究开发机构等单位的科技成果并实施转化。
政策表述与事项
-/
def check_ea0b539ec18d_30 : Rule := ⟨"", [.encourage, .support], .none, "企业通过购买科技成果、技术入股等方式，承接高等院校、研究开发机构等单位的科技成果并实施转化"⟩
theorem rule_ea0b539ec18d_30 (e : Evidence) (cs : List Claim) :
    review check_ea0b539ec18d_30 e cs = .matchesText ↔ applies check_ea0b539ec18d_30 e cs :=
  matches_iff check_ea0b539ec18d_30 e cs
example : tests check_ea0b539ec18d_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十四条（节选）　鼓励和支持企业与高等院校、研究开发机构联合建立学生实习培训、科研实践等教学科研基地，共同培养人才。
政策表述与事项
-/
def check_ea0b539ec18d_34 : Rule := ⟨"", [.encourage, .support], .none, "企业与高等院校、研究开发机构联合建立学生实习培训、科研实践等教学科研基地，共同培养人才"⟩
theorem rule_ea0b539ec18d_34 (e : Evidence) (cs : List Claim) :
    review check_ea0b539ec18d_34 e cs = .matchesText ↔ applies check_ea0b539ec18d_34 e cs :=
  matches_iff check_ea0b539ec18d_34 e cs
example : tests check_ea0b539ec18d_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第十七条（节选）　鼓励居民委员会结合社区实际创新健身项目和方法，举办覆盖广泛、灵活多样、便于参与的社区运动会等健身活动，组织开展经常性、趣味性健身活动。
政策表述与事项
-/
def check_525242599ec7_17 : Rule := ⟨"", [.encourage], .none, "居民委员会结合社区实际创新健身项目和方法，举办覆盖广泛、灵活多样、便于参与的社区运动会等健身活动，组织开展经常性、趣味性健身活动"⟩
theorem rule_525242599ec7_17 (e : Evidence) (cs : List Claim) :
    review check_525242599ec7_17 e cs = .matchesText ↔ applies check_525242599ec7_17 e cs :=
  matches_iff check_525242599ec7_17 e cs
example : tests check_525242599ec7_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第三十八条（节选）　鼓励运用互联网等现代信息技术提供场地预约、健身指导、体质监测、赛事活动参与等综合服务，提高全民健身公共服务的智能化、信息化、数字化水平。
政策表述与事项
-/
def check_525242599ec7_38 : Rule := ⟨"", [.encourage], .none, "运用互联网等现代信息技术提供场地预约、健身指导、体质监测、赛事活动参与等综合服务，提高全民健身公共服务的智能化、信息化、数字化水平"⟩
theorem rule_525242599ec7_38 (e : Evidence) (cs : List Claim) :
    review check_525242599ec7_38 e cs = .matchesText ↔ applies check_525242599ec7_38 e cs :=
  matches_iff check_525242599ec7_38 e cs
example : tests check_525242599ec7_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第二十八条（节选）　鼓励、支持出版物发行行业建立行业协会，承接政府职能转移，建立完善行业诚信体系，推进行业自律，发挥行业协会专业服务功能。
政策表述与事项
-/
def check_4a241f85d914_28 : Rule := ⟨"", [.encourage, .support], .none, "出版物发行行业建立行业协会，承接政府职能转移，建立完善行业诚信体系，推进行业自律，发挥行业协会专业服务功能"⟩
theorem rule_4a241f85d914_28 (e : Evidence) (cs : List Claim) :
    review check_4a241f85d914_28 e cs = .matchesText ↔ applies check_4a241f85d914_28 e cs :=
  matches_iff check_4a241f85d914_28 e cs
example : tests check_4a241f85d914_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第十九条（节选）　鼓励居民委员会组织开展多种形式的社区服务活动，兴办便民利民生产、生活服务业。
政策表述与事项
-/
def check_2e3d8934cd13_19 : Rule := ⟨"", [.encourage], .none, "居民委员会组织开展多种形式的社区服务活动，兴办便民利民生产、生活服务业"⟩
theorem rule_2e3d8934cd13_19 (e : Evidence) (cs : List Claim) :
    review check_2e3d8934cd13_19 e cs = .matchesText ↔ applies check_2e3d8934cd13_19 e cs :=
  matches_iff check_2e3d8934cd13_19 e cs
example : tests check_2e3d8934cd13_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第九条（节选）　各级人民政府鼓励、支持归侨、侨眷在省内兴办公益事业，其合法权益受法律保护。
政策表述与事项
-/
def check_34be0b939556_9 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "归侨、侨眷在省内兴办公益事业，其合法权益受法律保护"⟩
theorem rule_34be0b939556_9 (e : Evidence) (cs : List Claim) :
    review check_34be0b939556_9 e cs = .matchesText ↔ applies check_34be0b939556_9 e cs :=
  matches_iff check_34be0b939556_9 e cs
example : tests check_34be0b939556_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第六条（节选）　县级以上人民政府鼓励和支持水土保持科学技术研究，提高水土保持科学技术水平，推广先进的水土保持技术，培养水土保持科学技术人才。
政策表述与事项
-/
def check_c2d07e3a94ca_6 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "水土保持科学技术研究，提高水土保持科学技术水平，推广先进的水土保持技术，培养水土保持科学技术人才"⟩
theorem rule_c2d07e3a94ca_6 (e : Evidence) (cs : List Claim) :
    review check_c2d07e3a94ca_6 e cs = .matchesText ↔ applies check_c2d07e3a94ca_6 e cs :=
  matches_iff check_c2d07e3a94ca_6 e cs
example : tests check_c2d07e3a94ca_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第九条（节选）　鼓励县级以上人民政府按照国家和本省有关规定，对在家庭教育工作中做出突出贡献的组织和个人给予表彰、奖励。
政策表述与事项
-/
def check_640598eb8fb8_9 : Rule := ⟨"", [.encourage], .none, "县级以上人民政府按照国家和本省有关规定，对在家庭教育工作中做出突出贡献的组织和个人给予表彰、奖励"⟩
theorem rule_640598eb8fb8_9 (e : Evidence) (cs : List Claim) :
    review check_640598eb8fb8_9 e cs = .matchesText ↔ applies check_640598eb8fb8_9 e cs :=
  matches_iff check_640598eb8fb8_9 e cs
example : tests check_640598eb8fb8_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四十条（节选）　鼓励和支持建设家风文化广场、家风文化馆和村史馆等家庭教育基地和场所，宣传科学的家庭教育理念和方法，开展家庭教育实践活动。
政策表述与事项
-/
def check_640598eb8fb8_40 : Rule := ⟨"", [.encourage, .support], .none, "建设家风文化广场、家风文化馆和村史馆等家庭教育基地和场所，宣传科学的家庭教育理念和方法，开展家庭教育实践活动"⟩
theorem rule_640598eb8fb8_40 (e : Evidence) (cs : List Claim) :
    review check_640598eb8fb8_40 e cs = .matchesText ↔ applies check_640598eb8fb8_40 e cs :=
  matches_iff check_640598eb8fb8_40 e cs
example : tests check_640598eb8fb8_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第二十四条（节选）　鼓励节能服务机构与用能单位合作，开展节能咨询、设计、评估、检测、审计、认证等服务，提高能源利用效率。
政策表述与事项
-/
def check_a8790f13aa39_24 : Rule := ⟨"", [.encourage], .none, "节能服务机构与用能单位合作，开展节能咨询、设计、评估、检测、审计、认证等服务，提高能源利用效率"⟩
theorem rule_a8790f13aa39_24 (e : Evidence) (cs : List Claim) :
    review check_a8790f13aa39_24 e cs = .matchesText ↔ applies check_a8790f13aa39_24 e cs :=
  matches_iff check_a8790f13aa39_24 e cs
example : tests check_a8790f13aa39_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第三十七条（节选）　鼓励支持企业、行业协会等建立废物交换信息系统，发布生产、流通、消费等过程中产生的各类废物、资源化原辅材料等供需信息，促进废物的交换和综合利用。
政策表述与事项
-/
def check_a8790f13aa39_37 : Rule := ⟨"", [.encourage, .support], .none, "企业、行业协会等建立废物交换信息系统，发布生产、流通、消费等过程中产生的各类废物、资源化原辅材料等供需信息，促进废物的交换和综合利用"⟩
theorem rule_a8790f13aa39_37 (e : Evidence) (cs : List Claim) :
    review check_a8790f13aa39_37 e cs = .matchesText ↔ applies check_a8790f13aa39_37 e cs :=
  matches_iff check_a8790f13aa39_37 e cs
example : tests check_a8790f13aa39_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第十六条（节选）　鼓励各类社会资本公平参与本省旅游资源开发，兴办旅游企业，经营旅游业务。
政策表述与事项
-/
def check_6b7d01b36648_16 : Rule := ⟨"", [.encourage], .none, "各类社会资本公平参与本省旅游资源开发，兴办旅游企业，经营旅游业务"⟩
theorem rule_6b7d01b36648_16 (e : Evidence) (cs : List Claim) :
    review check_6b7d01b36648_16 e cs = .matchesText ↔ applies check_6b7d01b36648_16 e cs :=
  matches_iff check_6b7d01b36648_16 e cs
example : tests check_6b7d01b36648_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第十九条（节选）　鼓励、支持建立跨区域、跨层级民生档案利用服务合作机制，推进资源整合和跨馆共享，促进档案资源利用便利化。
政策表述与事项
-/
def check_fe9300b3a859_19 : Rule := ⟨"", [.encourage, .support], .none, "建立跨区域、跨层级民生档案利用服务合作机制，推进资源整合和跨馆共享，促进档案资源利用便利化"⟩
theorem rule_fe9300b3a859_19 (e : Evidence) (cs : List Claim) :
    review check_fe9300b3a859_19 e cs = .matchesText ↔ applies check_fe9300b3a859_19 e cs :=
  matches_iff check_fe9300b3a859_19 e cs
example : tests check_fe9300b3a859_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十一条（节选）　鼓励、支持档案馆利用档案资源，开展专题展览、公益讲座、媒体宣传等活动，进行理想信念、爱国主义、生态文明、铸牢中华民族共同体意识等教育，建立各类教育基地。
政策表述与事项
-/
def check_fe9300b3a859_21 : Rule := ⟨"", [.encourage, .support], .none, "档案馆利用档案资源，开展专题展览、公益讲座、媒体宣传等活动，进行理想信念、爱国主义、生态文明、铸牢中华民族共同体意识等教育，建立各类教育基地"⟩
theorem rule_fe9300b3a859_21 (e : Evidence) (cs : List Claim) :
    review check_fe9300b3a859_21 e cs = .matchesText ↔ applies check_fe9300b3a859_21 e cs :=
  matches_iff check_fe9300b3a859_21 e cs
example : tests check_fe9300b3a859_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十四条（节选）　鼓励有条件的村（社区）通过编写村史村志（社区志）、陈列展示等方式，开发利用档案资源。
政策表述与资格
-/
def check_fe9300b3a859_24 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村（社区）通过编写村史村志（社区志）、陈列展示等方式，开发利用档案资源"⟩
theorem rule_fe9300b3a859_24 (e : Evidence) (cs : List Claim) :
    review check_fe9300b3a859_24 e cs = .matchesText ↔ applies check_fe9300b3a859_24 e cs :=
  matches_iff check_fe9300b3a859_24 e cs
example : tests check_fe9300b3a859_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第八条（节选）　鼓励国内外组织或者个人以资助、技术转让等形式参与本省气象事业建设，加强气象学术合作和交流。
政策表述与事项
-/
def check_88d50fc3e043_8 : Rule := ⟨"", [.encourage], .none, "国内外组织或者个人以资助、技术转让等形式参与本省气象事业建设，加强气象学术合作和交流"⟩
theorem rule_88d50fc3e043_8 (e : Evidence) (cs : List Claim) :
    review check_88d50fc3e043_8 e cs = .matchesText ↔ applies check_88d50fc3e043_8 e cs :=
  matches_iff check_88d50fc3e043_8 e cs
example : tests check_88d50fc3e043_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第七条（节选）　鼓励公民、法人和其他组织通过参加保险，转移或者分担气象灾害风险。
政策表述与事项
-/
def check_6da46b3c6fbf_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织通过参加保险，转移或者分担气象灾害风险"⟩
theorem rule_6da46b3c6fbf_7 (e : Evidence) (cs : List Claim) :
    review check_6da46b3c6fbf_7 e cs = .matchesText ↔ applies check_6da46b3c6fbf_7 e cs :=
  matches_iff check_6da46b3c6fbf_7 e cs
example : tests check_6da46b3c6fbf_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第二十条（节选）　鼓励法学教育工作者、法律工作者、法律专业学生等参与法制宣传教育，协助有关部门和单位开展法律咨询、法制讲座等活动。
政策表述与事项
-/
def check_f407cb3cd8e6_20 : Rule := ⟨"", [.encourage], .none, "法学教育工作者、法律工作者、法律专业学生等参与法制宣传教育，协助有关部门和单位开展法律咨询、法制讲座等活动"⟩
theorem rule_f407cb3cd8e6_20 (e : Evidence) (cs : List Claim) :
    review check_f407cb3cd8e6_20 e cs = .matchesText ↔ applies check_f407cb3cd8e6_20 e cs :=
  matches_iff check_f407cb3cd8e6_20 e cs
example : tests check_f407cb3cd8e6_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第四条（节选）　鼓励和支持群团组织、事业单位、社会组织在司法行政部门指导下，利用自身资源，依法提供法律援助。
政策表述与事项
-/
def check_b5aace081283_4 : Rule := ⟨"", [.encourage, .support], .none, "群团组织、事业单位、社会组织在司法行政部门指导下，利用自身资源，依法提供法律援助"⟩
theorem rule_b5aace081283_4 (e : Evidence) (cs : List Claim) :
    review check_b5aace081283_4 e cs = .matchesText ↔ applies check_b5aace081283_4 e cs :=
  matches_iff check_b5aace081283_4 e cs
example : tests check_b5aace081283_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第六条（节选）　鼓励、支持单位和个人依法对公共消防事业进行捐赠，开展消防知识宣传、消防服务、消防志愿者行动等消防公益活动。
政策表述与事项
-/
def check_355d2b53d59e_6 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人依法对公共消防事业进行捐赠，开展消防知识宣传、消防服务、消防志愿者行动等消防公益活动"⟩
theorem rule_355d2b53d59e_6 (e : Evidence) (cs : List Claim) :
    review check_355d2b53d59e_6 e cs = .matchesText ↔ applies check_355d2b53d59e_6 e cs :=
  matches_iff check_355d2b53d59e_6 e cs
example : tests check_355d2b53d59e_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第七条（节选）　鼓励各类市场主体参与清洁能源产业发展，依法保护其合法权益。
政策表述与事项
-/
def check_949359fca10f_7 : Rule := ⟨"", [.encourage], .none, "各类市场主体参与清洁能源产业发展，依法保护其合法权益"⟩
theorem rule_949359fca10f_7 (e : Evidence) (cs : List Claim) :
    review check_949359fca10f_7 e cs = .matchesText ↔ applies check_949359fca10f_7 e cs :=
  matches_iff check_949359fca10f_7 e cs
example : tests check_949359fca10f_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第二十二条（节选）　鼓励经营热力等管网的企业，接受清洁能源生产的符合热力管网入网技术标准的热力入网。
政策表述与事项
-/
def check_949359fca10f_22 : Rule := ⟨"", [.encourage], .none, "经营热力等管网的企业，接受清洁能源生产的符合热力管网入网技术标准的热力入网"⟩
theorem rule_949359fca10f_22 (e : Evidence) (cs : List Claim) :
    review check_949359fca10f_22 e cs = .matchesText ↔ applies check_949359fca10f_22 e cs :=
  matches_iff check_949359fca10f_22 e cs
example : tests check_949359fca10f_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第六十四条（节选）　鼓励环境保护志愿者以及社会组织开展生态环境保护宣传，参与生态环境科普教育和实践，监督生态环境违法行为。
政策表述与事项
-/
def check_d11045ed66cf_64 : Rule := ⟨"", [.encourage], .none, "环境保护志愿者以及社会组织开展生态环境保护宣传，参与生态环境科普教育和实践，监督生态环境违法行为"⟩
theorem rule_d11045ed66cf_64 (e : Evidence) (cs : List Claim) :
    review check_d11045ed66cf_64 e cs = .matchesText ↔ applies check_d11045ed66cf_64 e cs :=
  matches_iff check_d11045ed66cf_64 e cs
example : tests check_d11045ed66cf_64 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第八条（节选）　鼓励电梯生产、使用管理、维护保养等单位和检验检测机构投保电梯安全责任保险，提高事故赔付能力。
政策表述与事项
-/
def check_f59bb485620d_8 : Rule := ⟨"", [.encourage], .none, "电梯生产、使用管理、维护保养等单位和检验检测机构投保电梯安全责任保险，提高事故赔付能力"⟩
theorem rule_f59bb485620d_8 (e : Evidence) (cs : List Claim) :
    review check_f59bb485620d_8 e cs = .matchesText ↔ applies check_f59bb485620d_8 e cs :=
  matches_iff check_f59bb485620d_8 e cs
example : tests check_f59bb485620d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第十二条（节选）　鼓励居民住宅的在用电梯设置视频监控设施，配置备用电源或者安装电梯应急平层装置。
政策表述与事项
-/
def check_f59bb485620d_12 : Rule := ⟨"", [.encourage], .none, "居民住宅的在用电梯设置视频监控设施，配置备用电源或者安装电梯应急平层装置"⟩
theorem rule_f59bb485620d_12 (e : Evidence) (cs : List Claim) :
    review check_f59bb485620d_12 e cs = .matchesText ↔ applies check_f59bb485620d_12 e cs :=
  matches_iff check_f59bb485620d_12 e cs
example : tests check_f59bb485620d_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第六条（节选）　鼓励畜禽屠宰企业依法自愿成立行业组织，加强行业自律，推动行业诚信建设，维护成员和行业合法权益。
政策表述与事项
-/
def check_0c10d2f0eeb1_6 : Rule := ⟨"", [.encourage], .none, "畜禽屠宰企业依法自愿成立行业组织，加强行业自律，推动行业诚信建设，维护成员和行业合法权益"⟩
theorem rule_0c10d2f0eeb1_6 (e : Evidence) (cs : List Claim) :
    review check_0c10d2f0eeb1_6 e cs = .matchesText ↔ applies check_0c10d2f0eeb1_6 e cs :=
  matches_iff check_0c10d2f0eeb1_6 e cs
example : tests check_0c10d2f0eeb1_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第八条（节选）　鼓励和支持社会团体、企业事业单位以及其他组织和个人对禁毒工作的社会捐赠，并依法落实税收优惠政策。
政策表述与事项
-/
def check_dc3f6704bba5_8 : Rule := ⟨"", [.encourage, .support], .none, "社会团体、企业事业单位以及其他组织和个人对禁毒工作的社会捐赠，并依法落实税收优惠政策"⟩
theorem rule_dc3f6704bba5_8 (e : Evidence) (cs : List Claim) :
    review check_dc3f6704bba5_8 e cs = .matchesText ↔ applies check_dc3f6704bba5_8 e cs :=
  matches_iff check_dc3f6704bba5_8 e cs
example : tests check_dc3f6704bba5_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二十七条（节选）　鼓励省内外组织和个人捐资，建设科普设施，发展科普事业。
政策表述与事项
-/
def check_1c0ae4883950_27 : Rule := ⟨"", [.encourage], .none, "省内外组织和个人捐资，建设科普设施，发展科普事业"⟩
theorem rule_1c0ae4883950_27 (e : Evidence) (cs : List Claim) :
    review check_1c0ae4883950_27 e cs = .matchesText ↔ applies check_1c0ae4883950_27 e cs :=
  matches_iff check_1c0ae4883950_27 e cs
example : tests check_1c0ae4883950_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第二十条（节选）　鼓励企业增加研究开发和技术创新投入，自主确立研究开发课题，开展技术创新活动。
政策表述与事项
-/
def check_522700cae99f_20 : Rule := ⟨"", [.encourage], .none, "企业增加研究开发和技术创新投入，自主确立研究开发课题，开展技术创新活动"⟩
theorem rule_522700cae99f_20 (e : Evidence) (cs : List Claim) :
    review check_522700cae99f_20 e cs = .matchesText ↔ applies check_522700cae99f_20 e cs :=
  matches_iff check_522700cae99f_20 e cs
example : tests check_522700cae99f_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第二十五条（节选）　鼓励企业加大科学技术投入，加强自主创新能力建设，完善有利于技术创新的激励机制。
政策表述与事项
-/
def check_522700cae99f_25 : Rule := ⟨"", [.encourage], .none, "企业加大科学技术投入，加强自主创新能力建设，完善有利于技术创新的激励机制"⟩
theorem rule_522700cae99f_25 (e : Evidence) (cs : List Claim) :
    review check_522700cae99f_25 e cs = .matchesText ↔ applies check_522700cae99f_25 e cs :=
  matches_iff check_522700cae99f_25 e cs
example : tests check_522700cae99f_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第三十一条（节选）　支持医疗机构设置康复医学科或者康复护理型床位，开设安宁疗护科、病区或者床位，满足老年人的医疗、康复等需求。
政策表述与事项
-/
def check_c62b7ada4f1a_31 : Rule := ⟨"", [.support], .none, "医疗机构设置康复医学科或者康复护理型床位，开设安宁疗护科、病区或者床位，满足老年人的医疗、康复等需求"⟩
theorem rule_c62b7ada4f1a_31 (e : Evidence) (cs : List Claim) :
    review check_c62b7ada4f1a_31 e cs = .matchesText ↔ applies check_c62b7ada4f1a_31 e cs :=
  matches_iff check_c62b7ada4f1a_31 e cs
example : tests check_c62b7ada4f1a_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第四十三条（节选）　鼓励律师事务所、公证处、司法鉴定机构、基层法律服务所为七十周岁以上以及行动不便、患病、残疾老年人提供电话和网上预约、上门服务，对经济困难的老年人减免法律服务费用。
政策表述与事项
-/
def check_c62b7ada4f1a_43 : Rule := ⟨"", [.encourage], .none, "律师事务所、公证处、司法鉴定机构、基层法律服务所为七十周岁以上以及行动不便、患病、残疾老年人提供电话和网上预约、上门服务，对经济困难的老年人减免法律服务费用"⟩
theorem rule_c62b7ada4f1a_43 (e : Evidence) (cs : List Claim) :
    review check_c62b7ada4f1a_43 e cs = .matchesText ↔ applies check_c62b7ada4f1a_43 e cs :=
  matches_iff check_c62b7ada4f1a_43 e cs
example : tests check_c62b7ada4f1a_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第四十八条（节选）　鼓励老年人在自愿和量力的情况下，参与优良传统教育、非物质文化遗产传承、乡村振兴、移风易俗、普法宣传、调解纠纷、关心下一代等活动。
政策表述与事项
-/
def check_c62b7ada4f1a_48 : Rule := ⟨"", [.encourage], .none, "老年人在自愿和量力的情况下，参与优良传统教育、非物质文化遗产传承、乡村振兴、移风易俗、普法宣传、调解纠纷、关心下一代等活动"⟩
theorem rule_c62b7ada4f1a_48 (e : Evidence) (cs : List Claim) :
    review check_c62b7ada4f1a_48 e cs = .matchesText ↔ applies check_c62b7ada4f1a_48 e cs :=
  matches_iff check_c62b7ada4f1a_48 e cs
example : tests check_c62b7ada4f1a_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第三十四条（节选）　鼓励建设单位在建设工程中采用减震、隔震技术和新型抗震建筑材料，并在竣工文件中注明隔震装置、减震部件等抗震设施。
政策表述与事项
-/
def check_53400582515a_34 : Rule := ⟨"", [.encourage], .none, "建设单位在建设工程中采用减震、隔震技术和新型抗震建筑材料，并在竣工文件中注明隔震装置、减震部件等抗震设施"⟩
theorem rule_53400582515a_34 (e : Evidence) (cs : List Claim) :
    review check_53400582515a_34 e cs = .matchesText ↔ applies check_53400582515a_34 e cs :=
  matches_iff check_53400582515a_34 e cs
example : tests check_53400582515a_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第三十八条（节选）　鼓励高等院校、科研院所、企业在节约能源、资源循环利用、新能源开发、污染治理、生态修复等领域，开展科学研究、技术开发、先进技术推广应用和成果转化，加强城镇绿色发展的科技支撑。
政策表述与事项
-/
def check_c25e3eea7ada_38 : Rule := ⟨"", [.encourage], .none, "高等院校、科研院所、企业在节约能源、资源循环利用、新能源开发、污染治理、生态修复等领域，开展科学研究、技术开发、先进技术推广应用和成果转化，加强城镇绿色发展的科技支撑"⟩
theorem rule_c25e3eea7ada_38 (e : Evidence) (cs : List Claim) :
    review check_c25e3eea7ada_38 e cs = .matchesText ↔ applies check_c25e3eea7ada_38 e cs :=
  matches_iff check_c25e3eea7ada_38 e cs
example : tests check_c25e3eea7ada_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
