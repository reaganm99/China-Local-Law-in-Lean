import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第二十条（节选）　鼓励文化馆企业分馆配备企业文化员。
鼓励事项
-/
def check_261dd8764af0_20 : Rule := ⟨.encourage, "", none, "文化馆企业分馆配备企业文化员"⟩
theorem rule_261dd8764af0_20 (e : Evidence) (c : Claim) :
    review check_261dd8764af0_20 e c = .matchesText ↔ applies check_261dd8764af0_20 e c :=
  matches_iff check_261dd8764af0_20 e c
example : tests check_261dd8764af0_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第二十四条（节选）　鼓励和支持优秀群众业余文艺团队参与公益演出、艺术培训等公共文化服务。
鼓励与支持事项
-/
def check_261dd8764af0_24 : Rule := ⟨.both, "", none, "优秀群众业余文艺团队参与公益演出、艺术培训等公共文化服务"⟩
theorem rule_261dd8764af0_24 (e : Evidence) (c : Claim) :
    review check_261dd8764af0_24 e c = .matchesText ↔ applies check_261dd8764af0_24 e c :=
  matches_iff check_261dd8764af0_24 e c
example : tests check_261dd8764af0_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第六条（节选）　鼓励、支持公民、法人和其他组织开展保护南湖的公益性活动。
鼓励与支持事项
-/
def check_44e3c0022ed4_6 : Rule := ⟨.both, "", none, "公民、法人和其他组织开展保护南湖的公益性活动"⟩
theorem rule_44e3c0022ed4_6 (e : Evidence) (c : Claim) :
    review check_44e3c0022ed4_6 e c = .matchesText ↔ applies check_44e3c0022ed4_6 e c :=
  matches_iff check_44e3c0022ed4_6 e c
example : tests check_44e3c0022ed4_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第五条（节选）　鼓励志愿者和志愿服务组织参与网格化服务管理工作。
鼓励事项
-/
def check_e11cdba5adc5_5 : Rule := ⟨.encourage, "", none, "志愿者和志愿服务组织参与网格化服务管理工作"⟩
theorem rule_e11cdba5adc5_5 (e : Evidence) (c : Claim) :
    review check_e11cdba5adc5_5 e c = .matchesText ↔ applies check_e11cdba5adc5_5 e c :=
  matches_iff check_e11cdba5adc5_5 e c
example : tests check_e11cdba5adc5_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第五条（节选）　鼓励设立民间道德奖项。
鼓励事项
-/
def check_93a09c89a283_5 : Rule := ⟨.encourage, "", none, "设立民间道德奖项"⟩
theorem rule_93a09c89a283_5 (e : Evidence) (c : Claim) :
    review check_93a09c89a283_5 e c = .matchesText ↔ applies check_93a09c89a283_5 e c :=
  matches_iff check_93a09c89a283_5 e c
example : tests check_93a09c89a283_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第九条（节选）　鼓励参加志愿服务活动和依法设立志愿服务组织。
鼓励事项
-/
def check_93a09c89a283_9 : Rule := ⟨.encourage, "", none, "参加志愿服务活动和依法设立志愿服务组织"⟩
theorem rule_93a09c89a283_9 (e : Evidence) (c : Claim) :
    review check_93a09c89a283_9 e c = .matchesText ↔ applies check_93a09c89a283_9 e c :=
  matches_iff check_93a09c89a283_9 e c
example : tests check_93a09c89a283_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第十四条（节选）　支持市场主体依法参与智能网联车辆相关基础设施投资、建设、运营和维护。
支持事项
-/
def check_2a059e1b9798_14 : Rule := ⟨.support, "", none, "市场主体依法参与智能网联车辆相关基础设施投资、建设、运营和维护"⟩
theorem rule_2a059e1b9798_14 (e : Evidence) (c : Claim) :
    review check_2a059e1b9798_14 e c = .matchesText ↔ applies check_2a059e1b9798_14 e c :=
  matches_iff check_2a059e1b9798_14 e c
example : tests check_2a059e1b9798_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第二十四条（节选）　鼓励保险机构依法开发智能网联车辆相关保险产品。
鼓励事项
-/
def check_2a059e1b9798_24 : Rule := ⟨.encourage, "", none, "保险机构依法开发智能网联车辆相关保险产品"⟩
theorem rule_2a059e1b9798_24 (e : Evidence) (c : Claim) :
    review check_2a059e1b9798_24 e c = .matchesText ↔ applies check_2a059e1b9798_24 e c :=
  matches_iff check_2a059e1b9798_24 e c
example : tests check_2a059e1b9798_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第十一条（节选）　鼓励住宅小区在改建、扩建停车场和新增停车泊位时设置共享充电区域。
鼓励事项
-/
def check_b6589fee1801_11 : Rule := ⟨.encourage, "", none, "住宅小区在改建、扩建停车场和新增停车泊位时设置共享充电区域"⟩
theorem rule_b6589fee1801_11 (e : Evidence) (c : Claim) :
    review check_b6589fee1801_11 e c = .matchesText ↔ applies check_b6589fee1801_11 e c :=
  matches_iff check_b6589fee1801_11 e c
example : tests check_b6589fee1801_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第七条（节选）　鼓励创建无秸秆露天焚烧村。
鼓励事项
-/
def check_29dd184984ab_7 : Rule := ⟨.encourage, "", none, "创建无秸秆露天焚烧村"⟩
theorem rule_29dd184984ab_7 (e : Evidence) (c : Claim) :
    review check_29dd184984ab_7 e c = .matchesText ↔ applies check_29dd184984ab_7 e c :=
  matches_iff check_29dd184984ab_7 e c
example : tests check_29dd184984ab_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
