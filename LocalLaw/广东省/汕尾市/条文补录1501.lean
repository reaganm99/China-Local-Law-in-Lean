import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第二十四条（节选）　鼓励银行机构对其认定的信用状况良好的企业在贷款额度、费率利率、还款方式、抵押减免等方面给予优惠或者便利。
鼓励事项
-/
def check_80f3ed62bca2_24 : Rule := ⟨.encourage, "", none, "银行机构对其认定的信用状况良好的企业在贷款额度、费率利率、还款方式、抵押减免等方面给予优惠或者便利"⟩
theorem rule_80f3ed62bca2_24 (e : Evidence) (c : Claim) :
    review check_80f3ed62bca2_24 e c = .matchesText ↔ applies check_80f3ed62bca2_24 e c :=
  matches_iff check_80f3ed62bca2_24 e c
example : tests check_80f3ed62bca2_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第五条（节选）　鼓励为市场主体提供延时办理和节假日办理等便利化服务。
鼓励事项
-/
def check_485ca466dd1f_5 : Rule := ⟨.encourage, "", none, "为市场主体提供延时办理和节假日办理等便利化服务"⟩
theorem rule_485ca466dd1f_5 (e : Evidence) (c : Claim) :
    review check_485ca466dd1f_5 e c = .matchesText ↔ applies check_485ca466dd1f_5 e c :=
  matches_iff check_485ca466dd1f_5 e c
example : tests check_485ca466dd1f_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十三条（节选）　鼓励利用公共数据从事科学技术研究、咨询服务、产品开发、数据加工等活动。
鼓励事项
-/
def check_485ca466dd1f_23 : Rule := ⟨.encourage, "", none, "利用公共数据从事科学技术研究、咨询服务、产品开发、数据加工等活动"⟩
theorem rule_485ca466dd1f_23 (e : Evidence) (c : Claim) :
    review check_485ca466dd1f_23 e c = .matchesText ↔ applies check_485ca466dd1f_23 e c :=
  matches_iff check_485ca466dd1f_23 e c
example : tests check_485ca466dd1f_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第三十二条（节选）　鼓励社会第三方机构参与公平竞争审查工作。
鼓励事项
-/
def check_485ca466dd1f_32 : Rule := ⟨.encourage, "", none, "社会第三方机构参与公平竞争审查工作"⟩
theorem rule_485ca466dd1f_32 (e : Evidence) (c : Claim) :
    review check_485ca466dd1f_32 e c = .matchesText ↔ applies check_485ca466dd1f_32 e c :=
  matches_iff check_485ca466dd1f_32 e c
example : tests check_485ca466dd1f_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第九条（节选）　鼓励单位和个人通过捐赠、志愿服务等方式参与生活垃圾分类、回收利用、无害化处理工作。
鼓励事项
-/
def check_6bcbf1f710e4_9 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠、志愿服务等方式参与生活垃圾分类、回收利用、无害化处理工作"⟩
theorem rule_6bcbf1f710e4_9 (e : Evidence) (c : Claim) :
    review check_6bcbf1f710e4_9 e c = .matchesText ↔ applies check_6bcbf1f710e4_9 e c :=
  matches_iff check_6bcbf1f710e4_9 e c
example : tests check_6bcbf1f710e4_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三十二条（节选）　鼓励社会组织、企业和个人通过捐赠等方式参与三线管理的服务、保障工作。
鼓励事项
-/
def check_7ff37d4643af_32 : Rule := ⟨.encourage, "", none, "社会组织、企业和个人通过捐赠等方式参与三线管理的服务、保障工作"⟩
theorem rule_7ff37d4643af_32 (e : Evidence) (c : Claim) :
    review check_7ff37d4643af_32 e c = .matchesText ↔ applies check_7ff37d4643af_32 e c :=
  matches_iff check_7ff37d4643af_32 e c
example : tests check_7ff37d4643af_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第十二条（节选）　鼓励支持公立医院医师到基层医疗卫生机构执业或者定期出诊巡诊。
鼓励与支持事项
-/
def check_e4d13a3da7b5_12 : Rule := ⟨.both, "", none, "公立医院医师到基层医疗卫生机构执业或者定期出诊巡诊"⟩
theorem rule_e4d13a3da7b5_12 (e : Evidence) (c : Claim) :
    review check_e4d13a3da7b5_12 e c = .matchesText ↔ applies check_e4d13a3da7b5_12 e c :=
  matches_iff check_e4d13a3da7b5_12 e c
example : tests check_e4d13a3da7b5_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第二十六条（节选）　鼓励社会办医疗机构参加医疗联合体建设。
鼓励事项
-/
def check_e4d13a3da7b5_26 : Rule := ⟨.encourage, "", none, "社会办医疗机构参加医疗联合体建设"⟩
theorem rule_e4d13a3da7b5_26 (e : Evidence) (c : Claim) :
    review check_e4d13a3da7b5_26 e c = .matchesText ↔ applies check_e4d13a3da7b5_26 e c :=
  matches_iff check_e4d13a3da7b5_26 e c
example : tests check_e4d13a3da7b5_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第七条（节选）　鼓励、支持单位和个人通过研究、展示、传承、捐赠、投资、志愿服务等方式参与文化旅游发展促进工作。
鼓励与支持事项
-/
def check_fb670b6773b9_7 : Rule := ⟨.both, "", none, "单位和个人通过研究、展示、传承、捐赠、投资、志愿服务等方式参与文化旅游发展促进工作"⟩
theorem rule_fb670b6773b9_7 (e : Evidence) (c : Claim) :
    review check_fb670b6773b9_7 e c = .matchesText ↔ applies check_fb670b6773b9_7 e c :=
  matches_iff check_fb670b6773b9_7 e c
example : tests check_fb670b6773b9_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第六条（节选）　鼓励和支持各类市场主体参与现代化海洋牧场建设。
鼓励与支持事项
-/
def check_b1902ca1f376_6 : Rule := ⟨.both, "", none, "各类市场主体参与现代化海洋牧场建设"⟩
theorem rule_b1902ca1f376_6 (e : Evidence) (c : Claim) :
    review check_b1902ca1f376_6 e c = .matchesText ↔ applies check_b1902ca1f376_6 e c :=
  matches_iff check_b1902ca1f376_6 e c
example : tests check_b1902ca1f376_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第三十条（节选）　鼓励支持行业性、专业性调解组织和社会工作服务机构以及心理健康服务、社会帮扶、公益服务等社会力量入驻县级、镇（街道）社会治安综合治理中心。
鼓励与支持事项
-/
def check_9cb46f0e8a75_30 : Rule := ⟨.both, "", none, "行业性、专业性调解组织和社会工作服务机构以及心理健康服务、社会帮扶、公益服务等社会力量入驻县级、镇（街道）社会治安综合治理中心"⟩
theorem rule_9cb46f0e8a75_30 (e : Evidence) (c : Claim) :
    review check_9cb46f0e8a75_30 e c = .matchesText ↔ applies check_9cb46f0e8a75_30 e c :=
  matches_iff check_9cb46f0e8a75_30 e c
example : tests check_9cb46f0e8a75_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
