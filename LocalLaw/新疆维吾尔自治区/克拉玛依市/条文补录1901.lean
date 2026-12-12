import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第十一条（节选）　鼓励农贸市场成立行业协会，建立行业公约，推进行业自律，促进行业规范发展。
政策表述与事项
-/
def check_a2056ca709d1_11 : Rule := ⟨"", [.encourage], .none, "农贸市场成立行业协会，建立行业公约，推进行业自律，促进行业规范发展"⟩
theorem rule_a2056ca709d1_11 (e : Evidence) (cs : List Claim) :
    review check_a2056ca709d1_11 e cs = .matchesText ↔ applies check_a2056ca709d1_11 e cs :=
  matches_iff check_a2056ca709d1_11 e cs
example : tests check_a2056ca709d1_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第四条（节选）　倡导文明游览公园广场。
政策表述与事项
-/
def check_1ef173631a3d_4 : Rule := ⟨"", [.advocate], .none, "文明游览公园广场"⟩
theorem rule_1ef173631a3d_4 (e : Evidence) (cs : List Claim) :
    review check_1ef173631a3d_4 e cs = .matchesText ↔ applies check_1ef173631a3d_4 e cs :=
  matches_iff check_1ef173631a3d_4 e cs
example : tests check_1ef173631a3d_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十四条（节选）　鼓励有条件的公园广场设置自动噪声监测设备和公共电子显示屏，实时监测噪声值。
政策表述与资格
-/
def check_1ef173631a3d_14 : Rule := ⟨"", [.encourage], .qualification "有条件的", "公园广场设置自动噪声监测设备和公共电子显示屏，实时监测噪声值"⟩
theorem rule_1ef173631a3d_14 (e : Evidence) (cs : List Claim) :
    review check_1ef173631a3d_14 e cs = .matchesText ↔ applies check_1ef173631a3d_14 e cs :=
  matches_iff check_1ef173631a3d_14 e cs
example : tests check_1ef173631a3d_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第二十二条（节选）　鼓励单位和个人开展道路交通安全志愿服务活动，在公安机关交通管理部门指导下，宣传道路交通法律法规，督促车辆驾驶人、乘车人和行人改正不文明交通行为。
政策表述与事项
-/
def check_d722b24661b9_22 : Rule := ⟨"", [.encourage], .none, "单位和个人开展道路交通安全志愿服务活动，在公安机关交通管理部门指导下，宣传道路交通法律法规，督促车辆驾驶人、乘车人和行人改正不文明交通行为"⟩
theorem rule_d722b24661b9_22 (e : Evidence) (cs : List Claim) :
    review check_d722b24661b9_22 e cs = .matchesText ↔ applies check_d722b24661b9_22 e cs :=
  matches_iff check_d722b24661b9_22 e cs
example : tests check_d722b24661b9_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十六条（节选）　支持农业、制造业、能源、建筑、金融、医疗、文旅、教育、物流等产业实现互联网发展、智能化管理，推进产业数字化转型升级。
政策表述与事项
-/
def check_5c48229f8231_16 : Rule := ⟨"", [.support], .none, "农业、制造业、能源、建筑、金融、医疗、文旅、教育、物流等产业实现互联网发展、智能化管理，推进产业数字化转型升级"⟩
theorem rule_5c48229f8231_16 (e : Evidence) (cs : List Claim) :
    review check_5c48229f8231_16 e cs = .matchesText ↔ applies check_5c48229f8231_16 e cs :=
  matches_iff check_5c48229f8231_16 e cs
example : tests check_5c48229f8231_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十七条（节选）　支持石油石化企业建设石油化工产业互联网平台，实现油田勘探开发、炼化生产、化工产品销售全链条数字化。
政策表述与事项
-/
def check_5c48229f8231_17 : Rule := ⟨"", [.support], .none, "石油石化企业建设石油化工产业互联网平台，实现油田勘探开发、炼化生产、化工产品销售全链条数字化"⟩
theorem rule_5c48229f8231_17 (e : Evidence) (cs : List Claim) :
    review check_5c48229f8231_17 e cs = .matchesText ↔ applies check_5c48229f8231_17 e cs :=
  matches_iff check_5c48229f8231_17 e cs
example : tests check_5c48229f8231_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十八条（节选）　鼓励和支持运用大数据、人工智能、区块链、先进计算、未来网络、卫星遥感、三维建模等关键数字技术，因地制宜培育和发展新兴数字产业，构建覆盖技术研发、成果转化、产业孵化的全链条创新生态体系，推动形成具有区域特色的算力、低空经济、智能绿电、软件服务、人工智能等数字产业集群。
政策表述与事项
-/
def check_5c48229f8231_18 : Rule := ⟨"", [.encourage, .support], .none, "运用大数据、人工智能、区块链、先进计算、未来网络、卫星遥感、三维建模等关键数字技术，因地制宜培育和发展新兴数字产业，构建覆盖技术研发、成果转化、产业孵化的全链条创新生态体系，推动形成具有区域特色的算力、低空经济、智能绿电、软件服务、人工智能等数字产业集群"⟩
theorem rule_5c48229f8231_18 (e : Evidence) (cs : List Claim) :
    review check_5c48229f8231_18 e cs = .matchesText ↔ applies check_5c48229f8231_18 e cs :=
  matches_iff check_5c48229f8231_18 e cs
example : tests check_5c48229f8231_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十条（节选）　鼓励企业积极融入全疆、全国数字经济体系，加强与周边城市、地区、兵团、省市及其他国际合作平台的交流合作，构建数字经济开放体系，共同推动数字经济协同发展。
政策表述与事项
-/
def check_5c48229f8231_20 : Rule := ⟨"", [.encourage], .none, "企业积极融入全疆、全国数字经济体系，加强与周边城市、地区、兵团、省市及其他国际合作平台的交流合作，构建数字经济开放体系，共同推动数字经济协同发展"⟩
theorem rule_5c48229f8231_20 (e : Evidence) (cs : List Claim) :
    review check_5c48229f8231_20 e cs = .matchesText ↔ applies check_5c48229f8231_20 e cs :=
  matches_iff check_5c48229f8231_20 e cs
example : tests check_5c48229f8231_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十六条（节选）　鼓励市场主体对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施，对失信主体采取取消优惠、减少赊销额度等增加市场交易成本的措施。
政策表述与事项
-/
def check_7d8aeb5944ad_26 : Rule := ⟨"", [.encourage], .none, "市场主体对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施，对失信主体采取取消优惠、减少赊销额度等增加市场交易成本的措施"⟩
theorem rule_7d8aeb5944ad_26 (e : Evidence) (cs : List Claim) :
    review check_7d8aeb5944ad_26 e cs = .matchesText ↔ applies check_7d8aeb5944ad_26 e cs :=
  matches_iff check_7d8aeb5944ad_26 e cs
example : tests check_7d8aeb5944ad_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
