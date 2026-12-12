import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第十条（节选）　鼓励成立传统村落保护志愿服务组织。
鼓励事项
-/
def check_7902e4e621f0_10 : Rule := ⟨.encourage, "", none, "成立传统村落保护志愿服务组织"⟩
theorem rule_7902e4e621f0_10 (e : Evidence) (c : Claim) :
    review check_7902e4e621f0_10 e c = .matchesText ↔ applies check_7902e4e621f0_10 e c :=
  matches_iff check_7902e4e621f0_10 e c
example : tests check_7902e4e621f0_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十五条（节选）　鼓励和支持企业、高等学校、科研机构、社会组织投资兴办检验检测机构、科技型企业孵化器、众创空间等人才科创公共服务平台。
鼓励与支持事项
-/
def check_c473d4a755b9_15 : Rule := ⟨.both, "", none, "企业、高等学校、科研机构、社会组织投资兴办检验检测机构、科技型企业孵化器、众创空间等人才科创公共服务平台"⟩
theorem rule_c473d4a755b9_15 (e : Evidence) (c : Claim) :
    review check_c473d4a755b9_15 e c = .matchesText ↔ applies check_c473d4a755b9_15 e c :=
  matches_iff check_c473d4a755b9_15 e c
example : tests check_c473d4a755b9_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第二十三条（节选）　支持和鼓励具有业界较高知名度的丽水籍专业人士以及华侨回乡创新创业。
鼓励与支持事项
-/
def check_c473d4a755b9_23 : Rule := ⟨.both, "", none, "具有业界较高知名度的丽水籍专业人士以及华侨回乡创新创业"⟩
theorem rule_c473d4a755b9_23 (e : Evidence) (c : Claim) :
    review check_c473d4a755b9_23 e c = .matchesText ↔ applies check_c473d4a755b9_23 e c :=
  matches_iff check_c473d4a755b9_23 e c
example : tests check_c473d4a755b9_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第七条（节选）　鼓励和支持公民、法人以及社会组织开展保护南明湖的公益性活动。
鼓励与支持事项
-/
def check_2e6147f04e90_7 : Rule := ⟨.both, "", none, "公民、法人以及社会组织开展保护南明湖的公益性活动"⟩
theorem rule_2e6147f04e90_7 (e : Evidence) (c : Claim) :
    review check_2e6147f04e90_7 e c = .matchesText ↔ applies check_2e6147f04e90_7 e c :=
  matches_iff check_2e6147f04e90_7 e c
example : tests check_2e6147f04e90_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第二十四条（节选）　鼓励养犬人对饲养的犬只实施绝育措施；
鼓励事项
-/
def check_839a5fcdf7d8_24 : Rule := ⟨.encourage, "", none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_839a5fcdf7d8_24 (e : Evidence) (c : Claim) :
    review check_839a5fcdf7d8_24 e c = .matchesText ↔ applies check_839a5fcdf7d8_24 e c :=
  matches_iff check_839a5fcdf7d8_24 e c
example : tests check_839a5fcdf7d8_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第四条（节选）　鼓励家庭成员参加家庭照护培训。
鼓励事项
-/
def check_30d928cca349_4 : Rule := ⟨.encourage, "", none, "家庭成员参加家庭照护培训"⟩
theorem rule_30d928cca349_4 (e : Evidence) (c : Claim) :
    review check_30d928cca349_4 e c = .matchesText ↔ applies check_30d928cca349_4 e c :=
  matches_iff check_30d928cca349_4 e c
example : tests check_30d928cca349_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二十七条（节选）　支持和鼓励资源利用率较低的医疗机构转型为提供养老、康复、护理、安宁疗护等服务的医养结合机构。
鼓励与支持事项
-/
def check_30d928cca349_27 : Rule := ⟨.both, "", none, "资源利用率较低的医疗机构转型为提供养老、康复、护理、安宁疗护等服务的医养结合机构"⟩
theorem rule_30d928cca349_27 (e : Evidence) (c : Claim) :
    review check_30d928cca349_27 e c = .matchesText ↔ applies check_30d928cca349_27 e c :=
  matches_iff check_30d928cca349_27 e c
example : tests check_30d928cca349_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第八条（节选）　鼓励企业和社会组织在同等条件下优先录用道德模范、身边好人、最美志愿者等文明行为先进人物荣誉称号获得者。
鼓励事项
-/
def check_7526da03158f_8 : Rule := ⟨.encourage, "", none, "企业和社会组织在同等条件下优先录用道德模范、身边好人、最美志愿者等文明行为先进人物荣誉称号获得者"⟩
theorem rule_7526da03158f_8 (e : Evidence) (c : Claim) :
    review check_7526da03158f_8 e c = .matchesText ↔ applies check_7526da03158f_8 e c :=
  matches_iff check_7526da03158f_8 e c
example : tests check_7526da03158f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第十八条（节选）　鼓励沿街机关、企事业单位向社会免费开放厕所。
鼓励事项
-/
def check_7526da03158f_18 : Rule := ⟨.encourage, "", none, "沿街机关、企事业单位向社会免费开放厕所"⟩
theorem rule_7526da03158f_18 (e : Evidence) (c : Claim) :
    review check_7526da03158f_18 e c = .matchesText ↔ applies check_7526da03158f_18 e c :=
  matches_iff check_7526da03158f_18 e c
example : tests check_7526da03158f_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第八条（节选）　鼓励电梯安装、使用、维护保养等单位投保电梯安全责任保险。
鼓励事项
-/
def check_3a127ea42977_8 : Rule := ⟨.encourage, "", none, "电梯安装、使用、维护保养等单位投保电梯安全责任保险"⟩
theorem rule_3a127ea42977_8 (e : Evidence) (c : Claim) :
    review check_3a127ea42977_8 e c = .matchesText ↔ applies check_3a127ea42977_8 e c :=
  matches_iff check_3a127ea42977_8 e c
example : tests check_3a127ea42977_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第二十六条（节选）　支持符合条件的既有住宅加装电梯。
支持事项
-/
def check_3a127ea42977_26 : Rule := ⟨.support, "", some "符合条件的", "既有住宅加装电梯"⟩
theorem rule_3a127ea42977_26 (e : Evidence) (c : Claim) :
    review check_3a127ea42977_26 e c = .matchesText ↔ applies check_3a127ea42977_26 e c :=
  matches_iff check_3a127ea42977_26 e c
example : tests check_3a127ea42977_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十六条（节选）　鼓励和支持保险机构开发适用稻渔综合种养需求的地方特色政策性农业保险品种。
鼓励与支持事项
-/
def check_5fe519a4b377_26 : Rule := ⟨.both, "", none, "保险机构开发适用稻渔综合种养需求的地方特色政策性农业保险品种"⟩
theorem rule_5fe519a4b377_26 (e : Evidence) (c : Claim) :
    review check_5fe519a4b377_26 e c = .matchesText ↔ applies check_5fe519a4b377_26 e c :=
  matches_iff check_5fe519a4b377_26 e c
example : tests check_5fe519a4b377_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十七条（节选）　鼓励和支持从事稻渔综合种养的优秀农村实用人才申报丽水农作师、农商师、农匠师。
鼓励与支持事项
-/
def check_5fe519a4b377_27 : Rule := ⟨.both, "", none, "从事稻渔综合种养的优秀农村实用人才申报丽水农作师、农商师、农匠师"⟩
theorem rule_5fe519a4b377_27 (e : Evidence) (c : Claim) :
    review check_5fe519a4b377_27 e c = .matchesText ↔ applies check_5fe519a4b377_27 e c :=
  matches_iff check_5fe519a4b377_27 e c
example : tests check_5fe519a4b377_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第三十条（节选）　鼓励和支持在红色文化名村、名乡（镇）和重要革命遗址所在地建立革命文化和浙西南革命精神教育实践基地。
鼓励与支持事项
-/
def check_73fbb7c1012e_30 : Rule := ⟨.both, "", none, "在红色文化名村、名乡（镇）和重要革命遗址所在地建立革命文化和浙西南革命精神教育实践基地"⟩
theorem rule_73fbb7c1012e_30 (e : Evidence) (c : Claim) :
    review check_73fbb7c1012e_30 e c = .matchesText ↔ applies check_73fbb7c1012e_30 e c :=
  matches_iff check_73fbb7c1012e_30 e c
example : tests check_73fbb7c1012e_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
