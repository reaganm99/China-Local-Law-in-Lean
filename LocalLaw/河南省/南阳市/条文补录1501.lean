import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第三十一条（节选）　鼓励和支持社会力量通过捐赠、资助、投资、广告宣传等方式促进中医药产业发展。
鼓励与支持事项
-/
def check_2c20fe55a4cf_31 : Rule := ⟨.both, "", none, "社会力量通过捐赠、资助、投资、广告宣传等方式促进中医药产业发展"⟩
theorem rule_2c20fe55a4cf_31 (e : Evidence) (c : Claim) :
    review check_2c20fe55a4cf_31 e c = .matchesText ↔ applies check_2c20fe55a4cf_31 e c :=
  matches_iff check_2c20fe55a4cf_31 e c
example : tests check_2c20fe55a4cf_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第三十五条（节选）　鼓励知识产权成果转化、交易和应用。
鼓励事项
-/
def check_17ce3eecf48b_35 : Rule := ⟨.encourage, "", none, "知识产权成果转化、交易和应用"⟩
theorem rule_17ce3eecf48b_35 (e : Evidence) (c : Claim) :
    review check_17ce3eecf48b_35 e c = .matchesText ↔ applies check_17ce3eecf48b_35 e c :=
  matches_iff check_17ce3eecf48b_35 e c
example : tests check_17ce3eecf48b_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第八条（节选）　鼓励单位和个人开展市容环境卫生公益活动和志愿服务。
鼓励事项
-/
def check_3e99cd823179_8 : Rule := ⟨.encourage, "", none, "单位和个人开展市容环境卫生公益活动和志愿服务"⟩
theorem rule_3e99cd823179_8 (e : Evidence) (c : Claim) :
    review check_3e99cd823179_8 e c = .matchesText ↔ applies check_3e99cd823179_8 e c :=
  matches_iff check_3e99cd823179_8 e c
example : tests check_3e99cd823179_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第十七条（节选）　鼓励社会力量投资建设停车场。
鼓励事项
-/
def check_3e99cd823179_17 : Rule := ⟨.encourage, "", none, "社会力量投资建设停车场"⟩
theorem rule_3e99cd823179_17 (e : Evidence) (c : Claim) :
    review check_3e99cd823179_17 e c = .matchesText ↔ applies check_3e99cd823179_17 e c :=
  matches_iff check_3e99cd823179_17 e c
example : tests check_3e99cd823179_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第二十七条（节选）　鼓励临街单位内部厕所在不影响正常办公的情况下于工作时间内免费对外开放。
鼓励事项
-/
def check_3e99cd823179_27 : Rule := ⟨.encourage, "", none, "临街单位内部厕所在不影响正常办公的情况下于工作时间内免费对外开放"⟩
theorem rule_3e99cd823179_27 (e : Evidence) (c : Claim) :
    review check_3e99cd823179_27 e c = .matchesText ↔ applies check_3e99cd823179_27 e c :=
  matches_iff check_3e99cd823179_27 e c
example : tests check_3e99cd823179_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第六条（节选）　鼓励开展园林城镇、园林单位、园林小区和优质园林工程创建活动。
鼓励事项
-/
def check_2aa627e0ad32_6 : Rule := ⟨.encourage, "", none, "开展园林城镇、园林单位、园林小区和优质园林工程创建活动"⟩
theorem rule_2aa627e0ad32_6 (e : Evidence) (c : Claim) :
    review check_2aa627e0ad32_6 e c = .matchesText ↔ applies check_2aa627e0ad32_6 e c :=
  matches_iff check_2aa627e0ad32_6 e c
example : tests check_2aa627e0ad32_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第十八条（节选）　鼓励单位和个人以投资、捐资、认养、认建、劳务等形式参与城市绿化建设和养护。
鼓励事项
-/
def check_2aa627e0ad32_18 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐资、认养、认建、劳务等形式参与城市绿化建设和养护"⟩
theorem rule_2aa627e0ad32_18 (e : Evidence) (c : Claim) :
    review check_2aa627e0ad32_18 e c = .matchesText ↔ applies check_2aa627e0ad32_18 e c :=
  matches_iff check_2aa627e0ad32_18 e c
example : tests check_2aa627e0ad32_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第七条（节选）　鼓励、支持新闻媒体和社会公众对居民住宅区火灾隐患及整治情况进行舆论监督。
鼓励与支持事项
-/
def check_70fb1203820c_7 : Rule := ⟨.both, "", none, "新闻媒体和社会公众对居民住宅区火灾隐患及整治情况进行舆论监督"⟩
theorem rule_70fb1203820c_7 (e : Evidence) (c : Claim) :
    review check_70fb1203820c_7 e c = .matchesText ↔ applies check_70fb1203820c_7 e c :=
  matches_iff check_70fb1203820c_7 e c
example : tests check_70fb1203820c_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第二十六条（节选）　鼓励和支持在老旧居民住宅楼的共用部位、群租房等位置和场所安装火灾应急广播、简易水喷淋装置、局部应用自动喷水系统。
鼓励与支持事项
-/
def check_70fb1203820c_26 : Rule := ⟨.both, "", none, "在老旧居民住宅楼的共用部位、群租房等位置和场所安装火灾应急广播、简易水喷淋装置、局部应用自动喷水系统"⟩
theorem rule_70fb1203820c_26 (e : Evidence) (c : Claim) :
    review check_70fb1203820c_26 e c = .matchesText ↔ applies check_70fb1203820c_26 e c :=
  matches_iff check_70fb1203820c_26 e c
example : tests check_70fb1203820c_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二十二条（节选）　鼓励、支持单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为促进工作。
鼓励与支持事项
-/
def check_8f3d0a0a6e65_22 : Rule := ⟨.both, "", none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为促进工作"⟩
theorem rule_8f3d0a0a6e65_22 (e : Evidence) (c : Claim) :
    review check_8f3d0a0a6e65_22 e c = .matchesText ↔ applies check_8f3d0a0a6e65_22 e c :=
  matches_iff check_8f3d0a0a6e65_22 e c
example : tests check_8f3d0a0a6e65_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二十七条（节选）　鼓励用人单位在同等条件下优先录用和聘用时代楷模、道德模范、岗位学雷锋标兵、身边好人等先进模范人物和退役军人。
鼓励事项
-/
def check_8f3d0a0a6e65_27 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先录用和聘用时代楷模、道德模范、岗位学雷锋标兵、身边好人等先进模范人物和退役军人"⟩
theorem rule_8f3d0a0a6e65_27 (e : Evidence) (c : Claim) :
    review check_8f3d0a0a6e65_27 e c = .matchesText ↔ applies check_8f3d0a0a6e65_27 e c :=
  matches_iff check_8f3d0a0a6e65_27 e c
example : tests check_8f3d0a0a6e65_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十八条（节选）　鼓励非国有不可移动文物向公众开放。
鼓励事项
-/
def check_c1b4f83ac9bc_18 : Rule := ⟨.encourage, "", none, "非国有不可移动文物向公众开放"⟩
theorem rule_c1b4f83ac9bc_18 (e : Evidence) (c : Claim) :
    review check_c1b4f83ac9bc_18 e c = .matchesText ↔ applies check_c1b4f83ac9bc_18 e c :=
  matches_iff check_c1b4f83ac9bc_18 e c
example : tests check_c1b4f83ac9bc_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十二条（节选）　鼓励单位和个人对月季新品种依法申请植物新品种权。
鼓励事项
-/
def check_16e515d3cf45_12 : Rule := ⟨.encourage, "", none, "单位和个人对月季新品种依法申请植物新品种权"⟩
theorem rule_16e515d3cf45_12 (e : Evidence) (c : Claim) :
    review check_16e515d3cf45_12 e c = .matchesText ↔ applies check_16e515d3cf45_12 e c :=
  matches_iff check_16e515d3cf45_12 e c
example : tests check_16e515d3cf45_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十三条（节选）　鼓励高等学校、科研机构、社会团体以及月季生产经营主体参与制定月季产业有关国家标准、行业标准和地方标准。
鼓励事项
-/
def check_16e515d3cf45_23 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、社会团体以及月季生产经营主体参与制定月季产业有关国家标准、行业标准和地方标准"⟩
theorem rule_16e515d3cf45_23 (e : Evidence) (c : Claim) :
    review check_16e515d3cf45_23 e c = .matchesText ↔ applies check_16e515d3cf45_23 e c :=
  matches_iff check_16e515d3cf45_23 e c
example : tests check_16e515d3cf45_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十五条（节选）　鼓励金融机构开发月季产业相关金融产品。
鼓励事项
-/
def check_16e515d3cf45_25 : Rule := ⟨.encourage, "", none, "金融机构开发月季产业相关金融产品"⟩
theorem rule_16e515d3cf45_25 (e : Evidence) (c : Claim) :
    review check_16e515d3cf45_25 e c = .matchesText ↔ applies check_16e515d3cf45_25 e c :=
  matches_iff check_16e515d3cf45_25 e c
example : tests check_16e515d3cf45_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十九条（节选）　鼓励报刊、广播、电视、网络等媒体宣传南阳月季文化。
鼓励事项
-/
def check_16e515d3cf45_29 : Rule := ⟨.encourage, "", none, "报刊、广播、电视、网络等媒体宣传南阳月季文化"⟩
theorem rule_16e515d3cf45_29 (e : Evidence) (c : Claim) :
    review check_16e515d3cf45_29 e c = .matchesText ↔ applies check_16e515d3cf45_29 e c :=
  matches_iff check_16e515d3cf45_29 e c
example : tests check_16e515d3cf45_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第十八条（节选）　鼓励在城市水域内航行或者停泊的船舶使用清洁能源。
鼓励事项
-/
def check_3ecf2e2ebba4_18 : Rule := ⟨.encourage, "", none, "在城市水域内航行或者停泊的船舶使用清洁能源"⟩
theorem rule_3ecf2e2ebba4_18 (e : Evidence) (c : Claim) :
    review check_3ecf2e2ebba4_18 e c = .matchesText ↔ applies check_3ecf2e2ebba4_18 e c :=
  matches_iff check_3ecf2e2ebba4_18 e c
example : tests check_3ecf2e2ebba4_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十八条（节选）　鼓励公众优先选择公共交通、自行车、步行等低碳、环保出行方式。
鼓励事项
-/
def check_1626f539fee1_48 : Rule := ⟨.encourage, "", none, "公众优先选择公共交通、自行车、步行等低碳、环保出行方式"⟩
theorem rule_1626f539fee1_48 (e : Evidence) (c : Claim) :
    review check_1626f539fee1_48 e c = .matchesText ↔ applies check_1626f539fee1_48 e c :=
  matches_iff check_1626f539fee1_48 e c
example : tests check_1626f539fee1_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第五十条（节选）　鼓励和支持社会资金参与生态文明建设。
鼓励与支持事项
-/
def check_1626f539fee1_50 : Rule := ⟨.both, "", none, "社会资金参与生态文明建设"⟩
theorem rule_1626f539fee1_50 (e : Evidence) (c : Claim) :
    review check_1626f539fee1_50 e c = .matchesText ↔ applies check_1626f539fee1_50 e c :=
  matches_iff check_1626f539fee1_50 e c
example : tests check_1626f539fee1_50 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第八条（节选）　鼓励电梯使用单位联合或者单独投保电梯安全责任保险。
鼓励事项
-/
def check_21708708c562_8 : Rule := ⟨.encourage, "", none, "电梯使用单位联合或者单独投保电梯安全责任保险"⟩
theorem rule_21708708c562_8 (e : Evidence) (c : Claim) :
    review check_21708708c562_8 e c = .matchesText ↔ applies check_21708708c562_8 e c :=
  matches_iff check_21708708c562_8 e c
example : tests check_21708708c562_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第十三条（节选）　鼓励既有电梯加装具有运行参数采集和网络远程传输功能的监测装置。
鼓励事项
-/
def check_21708708c562_13 : Rule := ⟨.encourage, "", none, "既有电梯加装具有运行参数采集和网络远程传输功能的监测装置"⟩
theorem rule_21708708c562_13 (e : Evidence) (c : Claim) :
    review check_21708708c562_13 e c = .matchesText ↔ applies check_21708708c562_13 e c :=
  matches_iff check_21708708c562_13 e c
example : tests check_21708708c562_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第十五条（节选）　鼓励符合条件的既有住宅加装电梯。
鼓励事项
-/
def check_21708708c562_15 : Rule := ⟨.encourage, "", some "符合条件的", "既有住宅加装电梯"⟩
theorem rule_21708708c562_15 (e : Evidence) (c : Claim) :
    review check_21708708c562_15 e c = .matchesText ↔ applies check_21708708c562_15 e c :=
  matches_iff check_21708708c562_15 e c
example : tests check_21708708c562_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
