import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第五条（节选）　鼓励开展维护停车秩序等志愿活动。
鼓励事项
-/
def check_86ce3c6480e9_5 : Rule := ⟨.encourage, "", none, "开展维护停车秩序等志愿活动"⟩
theorem rule_86ce3c6480e9_5 (e : Evidence) (c : Claim) :
    review check_86ce3c6480e9_5 e c = .matchesText ↔ applies check_86ce3c6480e9_5 e c :=
  matches_iff check_86ce3c6480e9_5 e c
example : tests check_86ce3c6480e9_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第九条（节选）　鼓励依法合理利用空闲厂区、桥梁空间、边角空地等闲置场地以及广场、公园绿地等场所的地下空间建设公共停车场。
鼓励事项
-/
def check_86ce3c6480e9_9 : Rule := ⟨.encourage, "", none, "依法合理利用空闲厂区、桥梁空间、边角空地等闲置场地以及广场、公园绿地等场所的地下空间建设公共停车场"⟩
theorem rule_86ce3c6480e9_9 (e : Evidence) (c : Claim) :
    review check_86ce3c6480e9_9 e c = .matchesText ↔ applies check_86ce3c6480e9_9 e c :=
  matches_iff check_86ce3c6480e9_9 e c
example : tests check_86ce3c6480e9_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第十一条（节选）　鼓励和支持停车供需矛盾突出的区域建设停车楼、机械式立体停车库等集约化停车设施。
鼓励与支持事项
-/
def check_86ce3c6480e9_11 : Rule := ⟨.both, "", none, "停车供需矛盾突出的区域建设停车楼、机械式立体停车库等集约化停车设施"⟩
theorem rule_86ce3c6480e9_11 (e : Evidence) (c : Claim) :
    review check_86ce3c6480e9_11 e c = .matchesText ↔ applies check_86ce3c6480e9_11 e c :=
  matches_iff check_86ce3c6480e9_11 e c
example : tests check_86ce3c6480e9_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十八条（节选）　鼓励支持通过季节性休耕、旱作雨养、高效节水灌溉、农艺节水等措施控制和减少地下水取用量。
鼓励与支持事项
-/
def check_f5e44d2c5062_18 : Rule := ⟨.both, "", none, "通过季节性休耕、旱作雨养、高效节水灌溉、农艺节水等措施控制和减少地下水取用量"⟩
theorem rule_f5e44d2c5062_18 (e : Evidence) (c : Claim) :
    review check_f5e44d2c5062_18 e c = .matchesText ↔ applies check_f5e44d2c5062_18 e c :=
  matches_iff check_f5e44d2c5062_18 e c
example : tests check_f5e44d2c5062_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十九条（节选）　鼓励沿海区域高耗水工业项目使用海水淡化水源。
鼓励事项
-/
def check_f5e44d2c5062_19 : Rule := ⟨.encourage, "", none, "沿海区域高耗水工业项目使用海水淡化水源"⟩
theorem rule_f5e44d2c5062_19 (e : Evidence) (c : Claim) :
    review check_f5e44d2c5062_19 e c = .matchesText ↔ applies check_f5e44d2c5062_19 e c :=
  matches_iff check_f5e44d2c5062_19 e c
example : tests check_f5e44d2c5062_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第七条（节选）　鼓励城市公共汽车车载视频依法依规播放即时新闻、公交动态、城市介绍、旅游宣传、便民信息、公益广告等内容。
鼓励事项
-/
def check_d18274ccfc10_7 : Rule := ⟨.encourage, "", none, "城市公共汽车车载视频依法依规播放即时新闻、公交动态、城市介绍、旅游宣传、便民信息、公益广告等内容"⟩
theorem rule_d18274ccfc10_7 (e : Evidence) (c : Claim) :
    review check_d18274ccfc10_7 e c = .matchesText ↔ applies check_d18274ccfc10_7 e c :=
  matches_iff check_d18274ccfc10_7 e c
example : tests check_d18274ccfc10_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第十一条（节选）　鼓励单位和个人向城市公共汽车提供停车位等资源共享使用。
鼓励事项
-/
def check_d18274ccfc10_11 : Rule := ⟨.encourage, "", none, "单位和个人向城市公共汽车提供停车位等资源共享使用"⟩
theorem rule_d18274ccfc10_11 (e : Evidence) (c : Claim) :
    review check_d18274ccfc10_11 e c = .matchesText ↔ applies check_d18274ccfc10_11 e c :=
  matches_iff check_d18274ccfc10_11 e c
example : tests check_d18274ccfc10_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二十九条（节选）　鼓励依法开展有利于大运河文化遗产保护和文化传承的活动。
鼓励事项
-/
def check_123e0dc55969_29 : Rule := ⟨.encourage, "", none, "依法开展有利于大运河文化遗产保护和文化传承的活动"⟩
theorem rule_123e0dc55969_29 (e : Evidence) (c : Claim) :
    review check_123e0dc55969_29 e c = .matchesText ↔ applies check_123e0dc55969_29 e c :=
  matches_iff check_123e0dc55969_29 e c
example : tests check_123e0dc55969_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第十三条（节选）　鼓励单位、组织和个人为开展志愿服务提供必要的便利条件。
鼓励事项
-/
def check_70fe7d2fcdf7_13 : Rule := ⟨.encourage, "", none, "单位、组织和个人为开展志愿服务提供必要的便利条件"⟩
theorem rule_70fe7d2fcdf7_13 (e : Evidence) (c : Claim) :
    review check_70fe7d2fcdf7_13 e c = .matchesText ↔ applies check_70fe7d2fcdf7_13 e c :=
  matches_iff check_70fe7d2fcdf7_13 e c
example : tests check_70fe7d2fcdf7_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第十四条（节选）　鼓励用人单位在招聘录用、职位晋升、待遇激励等方面对道德模范、优秀志愿者等道德领域荣誉称号获得者予以优待。
鼓励事项
-/
def check_70fe7d2fcdf7_14 : Rule := ⟨.encourage, "", none, "用人单位在招聘录用、职位晋升、待遇激励等方面对道德模范、优秀志愿者等道德领域荣誉称号获得者予以优待"⟩
theorem rule_70fe7d2fcdf7_14 (e : Evidence) (c : Claim) :
    review check_70fe7d2fcdf7_14 e c = .matchesText ↔ applies check_70fe7d2fcdf7_14 e c :=
  matches_iff check_70fe7d2fcdf7_14 e c
example : tests check_70fe7d2fcdf7_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
