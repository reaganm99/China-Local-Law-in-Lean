import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第二十四条（节选）　鼓励企业、社会团体和个人采用出资、捐资、捐赠、入股、租赁和设立基金等方式参与传统村落的保护利用。
鼓励事项
-/
def check_4c5890a747ac_24 : Rule := ⟨.encourage, "", none, "企业、社会团体和个人采用出资、捐资、捐赠、入股、租赁和设立基金等方式参与传统村落的保护利用"⟩
theorem rule_4c5890a747ac_24 (e : Evidence) (c : Claim) :
    review check_4c5890a747ac_24 e c = .matchesText ↔ applies check_4c5890a747ac_24 e c :=
  matches_iff check_4c5890a747ac_24 e c
example : tests check_4c5890a747ac_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第二十条（节选）　鼓励住宅小区的业主、物业使用人或者物业服务人等投保火灾公众责任保险。
鼓励事项
-/
def check_7ea45063f623_20 : Rule := ⟨.encourage, "", none, "住宅小区的业主、物业使用人或者物业服务人等投保火灾公众责任保险"⟩
theorem rule_7ea45063f623_20 (e : Evidence) (c : Claim) :
    review check_7ea45063f623_20 e c = .matchesText ↔ applies check_7ea45063f623_20 e c :=
  matches_iff check_7ea45063f623_20 e c
example : tests check_7ea45063f623_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第六条（节选）　支持市、县两级检察机关依法开展历史文化保护公益诉讼。
支持事项
-/
def check_30d470be526d_6 : Rule := ⟨.support, "", none, "市、县两级检察机关依法开展历史文化保护公益诉讼"⟩
theorem rule_30d470be526d_6 (e : Evidence) (c : Claim) :
    review check_30d470be526d_6 e c = .matchesText ↔ applies check_30d470be526d_6 e c :=
  matches_iff check_30d470be526d_6 e c
example : tests check_30d470be526d_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第二十九条（节选）　鼓励和支持广播、电视、报刊、网络等各类媒体积极参与历史文化名城保护的公益宣传。
鼓励与支持事项
-/
def check_30d470be526d_29 : Rule := ⟨.both, "", none, "广播、电视、报刊、网络等各类媒体积极参与历史文化名城保护的公益宣传"⟩
theorem rule_30d470be526d_29 (e : Evidence) (c : Claim) :
    review check_30d470be526d_29 e c = .matchesText ↔ applies check_30d470be526d_29 e c :=
  matches_iff check_30d470be526d_29 e c
example : tests check_30d470be526d_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第九条（节选）　鼓励和支持企业事业单位、社会组织及个人依法开展公益性家庭教育服务活动。
鼓励与支持事项
-/
def check_bae0cf870a55_9 : Rule := ⟨.both, "", none, "企业事业单位、社会组织及个人依法开展公益性家庭教育服务活动"⟩
theorem rule_bae0cf870a55_9 (e : Evidence) (c : Claim) :
    review check_bae0cf870a55_9 e c = .matchesText ↔ applies check_bae0cf870a55_9 e c :=
  matches_iff check_bae0cf870a55_9 e c
example : tests check_bae0cf870a55_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十条（节选）　鼓励和支持全市各有关方面积极参与全国、省等组织开展的家庭教育工作相关评优评先活动。
鼓励与支持事项
-/
def check_bae0cf870a55_10 : Rule := ⟨.both, "", none, "全市各有关方面积极参与全国、省等组织开展的家庭教育工作相关评优评先活动"⟩
theorem rule_bae0cf870a55_10 (e : Evidence) (c : Claim) :
    review check_bae0cf870a55_10 e c = .matchesText ↔ applies check_bae0cf870a55_10 e c :=
  matches_iff check_bae0cf870a55_10 e c
example : tests check_bae0cf870a55_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第二十七条（节选）　鼓励自然人、法人和非法人组织依法设立非营利性家庭教育服务机构。
鼓励事项
-/
def check_bae0cf870a55_27 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织依法设立非营利性家庭教育服务机构"⟩
theorem rule_bae0cf870a55_27 (e : Evidence) (c : Claim) :
    review check_bae0cf870a55_27 e c = .matchesText ↔ applies check_bae0cf870a55_27 e c :=
  matches_iff check_bae0cf870a55_27 e c
example : tests check_bae0cf870a55_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第十条（节选）　鼓励和支持公民、法人和社会机构通过捐赠、捐助、科研、科普、公益活动、设立基金等多种方式参与工业遗产保护与利用工作。
鼓励与支持事项
-/
def check_fe9b8ebaac3c_10 : Rule := ⟨.both, "", none, "公民、法人和社会机构通过捐赠、捐助、科研、科普、公益活动、设立基金等多种方式参与工业遗产保护与利用工作"⟩
theorem rule_fe9b8ebaac3c_10 (e : Evidence) (c : Claim) :
    review check_fe9b8ebaac3c_10 e c = .matchesText ↔ applies check_fe9b8ebaac3c_10 e c :=
  matches_iff check_fe9b8ebaac3c_10 e c
example : tests check_fe9b8ebaac3c_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第三十五条（节选）　鼓励开展非物质工业遗产记录和代表性项目的整理、出版等活动。
鼓励事项
-/
def check_fe9b8ebaac3c_35 : Rule := ⟨.encourage, "", none, "开展非物质工业遗产记录和代表性项目的整理、出版等活动"⟩
theorem rule_fe9b8ebaac3c_35 (e : Evidence) (c : Claim) :
    review check_fe9b8ebaac3c_35 e c = .matchesText ↔ applies check_fe9b8ebaac3c_35 e c :=
  matches_iff check_fe9b8ebaac3c_35 e c
example : tests check_fe9b8ebaac3c_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十三条（节选）　鼓励在校大学生利用假期开展志愿服务等社会实践活动。
鼓励事项
-/
def check_21bfd8a7fbb4_13 : Rule := ⟨.encourage, "", none, "在校大学生利用假期开展志愿服务等社会实践活动"⟩
theorem rule_21bfd8a7fbb4_13 (e : Evidence) (c : Claim) :
    review check_21bfd8a7fbb4_13 e c = .matchesText ↔ applies check_21bfd8a7fbb4_13 e c :=
  matches_iff check_21bfd8a7fbb4_13 e c
example : tests check_21bfd8a7fbb4_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十八条（节选）　鼓励用人单位在招聘录用、职位晋升、待遇激励等方面对道德模范、优秀志愿者等道德领域荣誉称号获得者予以优待。
鼓励事项
-/
def check_21bfd8a7fbb4_28 : Rule := ⟨.encourage, "", none, "用人单位在招聘录用、职位晋升、待遇激励等方面对道德模范、优秀志愿者等道德领域荣誉称号获得者予以优待"⟩
theorem rule_21bfd8a7fbb4_28 (e : Evidence) (c : Claim) :
    review check_21bfd8a7fbb4_28 e c = .matchesText ↔ applies check_21bfd8a7fbb4_28 e c :=
  matches_iff check_21bfd8a7fbb4_28 e c
example : tests check_21bfd8a7fbb4_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
