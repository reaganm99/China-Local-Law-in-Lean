import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第九条（节选）　鼓励和支持符合条件的古山寨（群）申报世界文化遗产。
鼓励与支持事项
-/
def check_16098b8f2cf0_9 : Rule := ⟨.both, "", some "符合条件的", "古山寨（群）申报世界文化遗产"⟩
theorem rule_16098b8f2cf0_9 (e : Evidence) (c : Claim) :
    review check_16098b8f2cf0_9 e c = .matchesText ↔ applies check_16098b8f2cf0_9 e c :=
  matches_iff check_16098b8f2cf0_9 e c
example : tests check_16098b8f2cf0_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第十三条（节选）　鼓励建设项目优先使用符合国家标准、行业标准的建筑垃圾再生利用产品。
鼓励事项
-/
def check_98cb4917326c_13 : Rule := ⟨.encourage, "", none, "建设项目优先使用符合国家标准、行业标准的建筑垃圾再生利用产品"⟩
theorem rule_98cb4917326c_13 (e : Evidence) (c : Claim) :
    review check_98cb4917326c_13 e c = .matchesText ↔ applies check_98cb4917326c_13 e c :=
  matches_iff check_98cb4917326c_13 e c
example : tests check_98cb4917326c_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第十八条（节选）　鼓励建筑垃圾运输企业、资源化利用企业依法建设和经营建筑垃圾消纳场所。
鼓励事项
-/
def check_98cb4917326c_18 : Rule := ⟨.encourage, "", none, "建筑垃圾运输企业、资源化利用企业依法建设和经营建筑垃圾消纳场所"⟩
theorem rule_98cb4917326c_18 (e : Evidence) (c : Claim) :
    review check_98cb4917326c_18 e c = .matchesText ↔ applies check_98cb4917326c_18 e c :=
  matches_iff check_98cb4917326c_18 e c
example : tests check_98cb4917326c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第二十九条（节选）　鼓励商场、超市等经营者或者管理者就地设立便民回收点。
鼓励事项
-/
def check_c79171b821f6_29 : Rule := ⟨.encourage, "", none, "商场、超市等经营者或者管理者就地设立便民回收点"⟩
theorem rule_c79171b821f6_29 (e : Evidence) (c : Claim) :
    review check_c79171b821f6_29 e c = .matchesText ↔ applies check_c79171b821f6_29 e c :=
  matches_iff check_c79171b821f6_29 e c
example : tests check_c79171b821f6_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第二十条（节选）　鼓励国家机关、企事业单位、社会组织对其职工、会员的文明行为进行褒扬激励。
鼓励事项
-/
def check_67eb48eeb82e_20 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、社会组织对其职工、会员的文明行为进行褒扬激励"⟩
theorem rule_67eb48eeb82e_20 (e : Evidence) (c : Claim) :
    review check_67eb48eeb82e_20 e c = .matchesText ↔ applies check_67eb48eeb82e_20 e c :=
  matches_iff check_67eb48eeb82e_20 e c
example : tests check_67eb48eeb82e_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第十六条（节选）　鼓励电动自行车所有人投保第三者责任保险、人身伤害保险及相关商业保险。
鼓励事项
-/
def check_21b60e3b6c96_16 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任保险、人身伤害保险及相关商业保险"⟩
theorem rule_21b60e3b6c96_16 (e : Evidence) (c : Claim) :
    review check_21b60e3b6c96_16 e c = .matchesText ↔ applies check_21b60e3b6c96_16 e c :=
  matches_iff check_21b60e3b6c96_16 e c
example : tests check_21b60e3b6c96_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第二十六条（节选）　鼓励支持高等院校、科研机构、社会组织和专家学者等开展长渠遗产的资源调查、考古研究、学术交流、宣传推广等活动；
鼓励与支持事项
-/
def check_43be02072cd9_26 : Rule := ⟨.both, "", none, "高等院校、科研机构、社会组织和专家学者等开展长渠遗产的资源调查、考古研究、学术交流、宣传推广等活动"⟩
theorem rule_43be02072cd9_26 (e : Evidence) (c : Claim) :
    review check_43be02072cd9_26 e c = .matchesText ↔ applies check_43be02072cd9_26 e c :=
  matches_iff check_43be02072cd9_26 e c
example : tests check_43be02072cd9_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
