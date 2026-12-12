import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第七条（节选）　鼓励、支持社会力量参与停车设施的投资建设和运营管理。
鼓励与支持事项
-/
def check_7678dc79ca7b_7 : Rule := ⟨.both, "", none, "社会力量参与停车设施的投资建设和运营管理"⟩
theorem rule_7678dc79ca7b_7 (e : Evidence) (c : Claim) :
    review check_7678dc79ca7b_7 e c = .matchesText ↔ applies check_7678dc79ca7b_7 e c :=
  matches_iff check_7678dc79ca7b_7 e c
example : tests check_7678dc79ca7b_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第十四条（节选）　鼓励在医院、旅游景区、商业街区等区域建设集约化停车设施。
鼓励事项
-/
def check_7678dc79ca7b_14 : Rule := ⟨.encourage, "", none, "在医院、旅游景区、商业街区等区域建设集约化停车设施"⟩
theorem rule_7678dc79ca7b_14 (e : Evidence) (c : Claim) :
    review check_7678dc79ca7b_14 e c = .matchesText ↔ applies check_7678dc79ca7b_14 e c :=
  matches_iff check_7678dc79ca7b_14 e c
example : tests check_7678dc79ca7b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第二十三条（节选）　鼓励有条件的行业协会、动物保护组织、社会团体等参与犬只收容工作。
鼓励事项
-/
def check_cd3283d9c163_23 : Rule := ⟨.encourage, "", some "有条件的", "行业协会、动物保护组织、社会团体等参与犬只收容工作"⟩
theorem rule_cd3283d9c163_23 (e : Evidence) (c : Claim) :
    review check_cd3283d9c163_23 e c = .matchesText ↔ applies check_cd3283d9c163_23 e c :=
  matches_iff check_cd3283d9c163_23 e c
example : tests check_cd3283d9c163_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第六条（节选）　鼓励公民、法人和非法人组织以投资、捐赠、资助、志愿服务等方式依法参与城市公园的建设和保护。
鼓励事项
-/
def check_216f9cbd1eb5_6 : Rule := ⟨.encourage, "", none, "公民、法人和非法人组织以投资、捐赠、资助、志愿服务等方式依法参与城市公园的建设和保护"⟩
theorem rule_216f9cbd1eb5_6 (e : Evidence) (c : Claim) :
    review check_216f9cbd1eb5_6 e c = .matchesText ↔ applies check_216f9cbd1eb5_6 e c :=
  matches_iff check_216f9cbd1eb5_6 e c
example : tests check_216f9cbd1eb5_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第二十六条（节选）　支持和鼓励社会资本进入城市公园配套服务领域。
鼓励与支持事项
-/
def check_216f9cbd1eb5_26 : Rule := ⟨.both, "", none, "社会资本进入城市公园配套服务领域"⟩
theorem rule_216f9cbd1eb5_26 (e : Evidence) (c : Claim) :
    review check_216f9cbd1eb5_26 e c = .matchesText ↔ applies check_216f9cbd1eb5_26 e c :=
  matches_iff check_216f9cbd1eb5_26 e c
example : tests check_216f9cbd1eb5_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第二十条（节选）　鼓励工业开发区（园区）间、企业间进行工业固体废物相互利用。
鼓励事项
-/
def check_5a84f254ab96_20 : Rule := ⟨.encourage, "", none, "工业开发区（园区）间、企业间进行工业固体废物相互利用"⟩
theorem rule_5a84f254ab96_20 (e : Evidence) (c : Claim) :
    review check_5a84f254ab96_20 e c = .matchesText ↔ applies check_5a84f254ab96_20 e c :=
  matches_iff check_5a84f254ab96_20 e c
example : tests check_5a84f254ab96_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第二十二条（节选）　鼓励公民、法人和其他组织参与工业固体废物污染环境防治公益性活动。
鼓励事项
-/
def check_5a84f254ab96_22 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与工业固体废物污染环境防治公益性活动"⟩
theorem rule_5a84f254ab96_22 (e : Evidence) (c : Claim) :
    review check_5a84f254ab96_22 e c = .matchesText ↔ applies check_5a84f254ab96_22 e c :=
  matches_iff check_5a84f254ab96_22 e c
example : tests check_5a84f254ab96_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二十五条（节选）　鼓励博物馆、图书馆、档案馆等场所收藏、陈列、展示可移动的工业遗产。
鼓励事项
-/
def check_5d52a1278cf9_25 : Rule := ⟨.encourage, "", none, "博物馆、图书馆、档案馆等场所收藏、陈列、展示可移动的工业遗产"⟩
theorem rule_5d52a1278cf9_25 (e : Evidence) (c : Claim) :
    review check_5d52a1278cf9_25 e c = .matchesText ↔ applies check_5d52a1278cf9_25 e c :=
  matches_iff check_5d52a1278cf9_25 e c
example : tests check_5d52a1278cf9_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第九条（节选）　鼓励市民参加市容和环境卫生志愿服务活动。
鼓励事项
-/
def check_049b5ff1637b_9 : Rule := ⟨.encourage, "", none, "市民参加市容和环境卫生志愿服务活动"⟩
theorem rule_049b5ff1637b_9 (e : Evidence) (c : Claim) :
    review check_049b5ff1637b_9 e c = .matchesText ↔ applies check_049b5ff1637b_9 e c :=
  matches_iff check_049b5ff1637b_9 e c
example : tests check_049b5ff1637b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第五条（节选）　鼓励单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动。
鼓励事项
-/
def check_01a1ca8ec1fb_5 : Rule := ⟨.encourage, "", none, "单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动"⟩
theorem rule_01a1ca8ec1fb_5 (e : Evidence) (c : Claim) :
    review check_01a1ca8ec1fb_5 e c = .matchesText ↔ applies check_01a1ca8ec1fb_5 e c :=
  matches_iff check_01a1ca8ec1fb_5 e c
example : tests check_01a1ca8ec1fb_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第四条（节选）　鼓励采用新技术、新方法推动物业管理区域内节能节水、垃圾分类、环境绿化、污染防治。
鼓励事项
-/
def check_e18d872fbe8c_4 : Rule := ⟨.encourage, "", none, "采用新技术、新方法推动物业管理区域内节能节水、垃圾分类、环境绿化、污染防治"⟩
theorem rule_e18d872fbe8c_4 (e : Evidence) (c : Claim) :
    review check_e18d872fbe8c_4 e c = .matchesText ↔ applies check_e18d872fbe8c_4 e c :=
  matches_iff check_e18d872fbe8c_4 e c
example : tests check_e18d872fbe8c_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
