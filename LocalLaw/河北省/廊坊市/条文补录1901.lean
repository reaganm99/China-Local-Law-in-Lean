import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第十二条（节选）　鼓励通过粉碎转化、坑塘回填、回收利用及村内道路、入户路、景观建设使用等方式，提高建筑垃圾再利用水平。
政策表述与方式
-/
def check_863980df5f08_12 : Rule := ⟨"", [.encourage], .method "通过粉碎转化、坑塘回填、回收利用及村内道路、入户路、景观建设使用等方式", "提高建筑垃圾再利用水平"⟩
theorem rule_863980df5f08_12 (e : Evidence) (cs : List Claim) :
    review check_863980df5f08_12 e cs = .matchesText ↔ applies check_863980df5f08_12 e cs :=
  matches_iff check_863980df5f08_12 e cs
example : tests check_863980df5f08_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第十六条（节选）　鼓励应用新技术、新材料、新工艺、新设备进行污水处理设施建设，推进农村生活污水治理。
政策表述与事项
-/
def check_863980df5f08_16 : Rule := ⟨"", [.encourage], .none, "应用新技术、新材料、新工艺、新设备进行污水处理设施建设，推进农村生活污水治理"⟩
theorem rule_863980df5f08_16 (e : Evidence) (cs : List Claim) :
    review check_863980df5f08_16 e cs = .matchesText ↔ applies check_863980df5f08_16 e cs :=
  matches_iff check_863980df5f08_16 e cs
example : tests check_863980df5f08_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第二十五条（节选）　鼓励有条件的村庄统筹考虑基础设施布局、公共空间节点和景观风貌，明确建筑体量、高度、造型、色彩等控制性内容，建设具有地域、民族和乡土特色的乡村景观。
政策表述与资格
-/
def check_863980df5f08_25 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村庄统筹考虑基础设施布局、公共空间节点和景观风貌，明确建筑体量、高度、造型、色彩等控制性内容，建设具有地域、民族和乡土特色的乡村景观"⟩
theorem rule_863980df5f08_25 (e : Evidence) (cs : List Claim) :
    review check_863980df5f08_25 e cs = .matchesText ↔ applies check_863980df5f08_25 e cs :=
  matches_iff check_863980df5f08_25 e cs
example : tests check_863980df5f08_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第二十九条（节选）　鼓励村民结合庭院经济，通过栽植果蔬、花木等开展庭院绿化，整齐摆放生产工具、生活用品、农用物资等，保持庭院整洁、有序、美观。
政策表述与事项
-/
def check_863980df5f08_29 : Rule := ⟨"", [.encourage], .none, "村民结合庭院经济，通过栽植果蔬、花木等开展庭院绿化，整齐摆放生产工具、生活用品、农用物资等，保持庭院整洁、有序、美观"⟩
theorem rule_863980df5f08_29 (e : Evidence) (cs : List Claim) :
    review check_863980df5f08_29 e cs = .matchesText ↔ applies check_863980df5f08_29 e cs :=
  matches_iff check_863980df5f08_29 e cs
example : tests check_863980df5f08_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第二十八条（节选）　鼓励创新农村公路养护方式，提高养护质量。
政策表述与事项
-/
def check_3fee6be7c462_28 : Rule := ⟨"", [.encourage], .none, "创新农村公路养护方式，提高养护质量"⟩
theorem rule_3fee6be7c462_28 (e : Evidence) (cs : List Claim) :
    review check_3fee6be7c462_28 e cs = .matchesText ↔ applies check_3fee6be7c462_28 e cs :=
  matches_iff check_3fee6be7c462_28 e cs
example : tests check_3fee6be7c462_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十五条（节选）　鼓励国家机关、企业事业单位、人民团体、基层群众性自治组织等成立志愿服务队伍，依法组织本单位、本系统、本行业的志愿者开展志愿服务活动。
政策表述与事项
-/
def check_17ad3fe628fc_15 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、人民团体、基层群众性自治组织等成立志愿服务队伍，依法组织本单位、本系统、本行业的志愿者开展志愿服务活动"⟩
theorem rule_17ad3fe628fc_15 (e : Evidence) (cs : List Claim) :
    review check_17ad3fe628fc_15 e cs = .matchesText ↔ applies check_17ad3fe628fc_15 e cs :=
  matches_iff check_17ad3fe628fc_15 e cs
example : tests check_17ad3fe628fc_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第二十三条（节选）　鼓励公共文化设施、窗口单位、车站、公园、广场、景点等加强学雷锋志愿服务站点规范化建设，提供常态化志愿服务。
政策表述与事项
-/
def check_17ad3fe628fc_23 : Rule := ⟨"", [.encourage], .none, "公共文化设施、窗口单位、车站、公园、广场、景点等加强学雷锋志愿服务站点规范化建设，提供常态化志愿服务"⟩
theorem rule_17ad3fe628fc_23 (e : Evidence) (cs : List Claim) :
    review check_17ad3fe628fc_23 e cs = .matchesText ↔ applies check_17ad3fe628fc_23 e cs :=
  matches_iff check_17ad3fe628fc_23 e cs
example : tests check_17ad3fe628fc_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第二十八条（节选）　鼓励志愿服务组织通过承接公共服务项目、参加公益创业和公益创投、争取政府补贴与社会捐赠等途径，解决志愿服务运营成本问题。
政策表述与事项
-/
def check_17ad3fe628fc_28 : Rule := ⟨"", [.encourage], .none, "志愿服务组织通过承接公共服务项目、参加公益创业和公益创投、争取政府补贴与社会捐赠等途径，解决志愿服务运营成本问题"⟩
theorem rule_17ad3fe628fc_28 (e : Evidence) (cs : List Claim) :
    review check_17ad3fe628fc_28 e cs = .matchesText ↔ applies check_17ad3fe628fc_28 e cs :=
  matches_iff check_17ad3fe628fc_28 e cs
example : tests check_17ad3fe628fc_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第二十九条（节选）　鼓励和引导社会力量参与志愿服务，推广志愿服务积分制度，规范志愿服务机制，拓展志愿服务内容，推动志愿服务精准化、专业化。
政策表述与事项
-/
def check_17ad3fe628fc_29 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量参与志愿服务，推广志愿服务积分制度，规范志愿服务机制，拓展志愿服务内容，推动志愿服务精准化、专业化"⟩
theorem rule_17ad3fe628fc_29 (e : Evidence) (cs : List Claim) :
    review check_17ad3fe628fc_29 e cs = .matchesText ↔ applies check_17ad3fe628fc_29 e cs :=
  matches_iff check_17ad3fe628fc_29 e cs
example : tests check_17ad3fe628fc_29 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第三十二条（节选）　鼓励国家机关、社会团体、企业事业单位等招聘、录用工作人员时，在同等条件下优先聘用、录用有良好志愿服务记录的注册志愿者。
政策表述与事项
-/
def check_17ad3fe628fc_32 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、企业事业单位等招聘、录用工作人员时，在同等条件下优先聘用、录用有良好志愿服务记录的注册志愿者"⟩
theorem rule_17ad3fe628fc_32 (e : Evidence) (cs : List Claim) :
    review check_17ad3fe628fc_32 e cs = .matchesText ↔ applies check_17ad3fe628fc_32 e cs :=
  matches_iff check_17ad3fe628fc_32 e cs
example : tests check_17ad3fe628fc_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第十三条（节选）　鼓励多个经营快递业务的企业共享末端服务设施，为用户提供便捷的快递末端服务。
政策表述与事项
-/
def check_f974640b952f_13 : Rule := ⟨"", [.encourage], .none, "多个经营快递业务的企业共享末端服务设施，为用户提供便捷的快递末端服务"⟩
theorem rule_f974640b952f_13 (e : Evidence) (cs : List Claim) :
    review check_f974640b952f_13 e cs = .matchesText ↔ applies check_f974640b952f_13 e cs :=
  matches_iff check_f974640b952f_13 e cs
example : tests check_f974640b952f_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第十六条（节选）　鼓励本市经营快递业务的企业与北京市、天津市的相关企业一体化联动经营，遵守统一的服务时限，统一处理快递投诉和申诉，共享快递安全信息。
政策表述与事项
-/
def check_f974640b952f_16 : Rule := ⟨"", [.encourage], .none, "本市经营快递业务的企业与北京市、天津市的相关企业一体化联动经营，遵守统一的服务时限，统一处理快递投诉和申诉，共享快递安全信息"⟩
theorem rule_f974640b952f_16 (e : Evidence) (cs : List Claim) :
    review check_f974640b952f_16 e cs = .matchesText ↔ applies check_f974640b952f_16 e cs :=
  matches_iff check_f974640b952f_16 e cs
example : tests check_f974640b952f_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第十六条（节选）　鼓励单位在招聘、选用时，同等条件下优先录用、聘用道德模范、文明市民、优秀志愿者等先进人物。
政策表述与事项
-/
def check_f0b9aacd1562_16 : Rule := ⟨"", [.encourage], .none, "单位在招聘、选用时，同等条件下优先录用、聘用道德模范、文明市民、优秀志愿者等先进人物"⟩
theorem rule_f0b9aacd1562_16 (e : Evidence) (cs : List Claim) :
    review check_f0b9aacd1562_16 e cs = .matchesText ↔ applies check_f0b9aacd1562_16 e cs :=
  matches_iff check_f0b9aacd1562_16 e cs
example : tests check_f0b9aacd1562_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第十九条（节选）　倡导中医药诊疗技术和方法在本市院前医疗急救服务中的推广和应用。
政策表述与事项
-/
def check_47fff0524dc5_19 : Rule := ⟨"", [.advocate], .none, "中医药诊疗技术和方法在本市院前医疗急救服务中的推广和应用"⟩
theorem rule_47fff0524dc5_19 (e : Evidence) (cs : List Claim) :
    review check_47fff0524dc5_19 e cs = .matchesText ↔ applies check_47fff0524dc5_19 e cs :=
  matches_iff check_47fff0524dc5_19 e cs
example : tests check_47fff0524dc5_19 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
