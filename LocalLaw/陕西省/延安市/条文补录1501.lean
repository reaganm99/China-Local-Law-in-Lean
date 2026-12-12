import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第七条（节选）　鼓励和支持公民、法人和非法人组织通过捐赠、投资、合作等方式参与产业促进、人才培养、文化传承和创新发展。
鼓励与支持事项
-/
def check_dc808ef86621_7 : Rule := ⟨.both, "", none, "公民、法人和非法人组织通过捐赠、投资、合作等方式参与产业促进、人才培养、文化传承和创新发展"⟩
theorem rule_dc808ef86621_7 (e : Evidence) (c : Claim) :
    review check_dc808ef86621_7 e c = .matchesText ↔ applies check_dc808ef86621_7 e c :=
  matches_iff check_dc808ef86621_7 e c
example : tests check_dc808ef86621_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十五条（节选）　鼓励影视剧等文化产品融入安塞腰鼓非物质文化遗产元素。
鼓励事项
-/
def check_dc808ef86621_15 : Rule := ⟨.encourage, "", none, "影视剧等文化产品融入安塞腰鼓非物质文化遗产元素"⟩
theorem rule_dc808ef86621_15 (e : Evidence) (c : Claim) :
    review check_dc808ef86621_15 e c = .matchesText ↔ applies check_dc808ef86621_15 e c :=
  matches_iff check_dc808ef86621_15 e c
example : tests check_dc808ef86621_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十五条（节选）　鼓励革命旧址对社会公众开放。
鼓励事项
-/
def check_424ec1f04578_35 : Rule := ⟨.encourage, "", none, "革命旧址对社会公众开放"⟩
theorem rule_424ec1f04578_35 (e : Evidence) (c : Claim) :
    review check_424ec1f04578_35 e c = .matchesText ↔ applies check_424ec1f04578_35 e c :=
  matches_iff check_424ec1f04578_35 e c
example : tests check_424ec1f04578_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十二条（节选）　鼓励和支持企业事业单位、社会团体、基层群众性自治组织、志愿者等社会力量参与延河流域水污染防治工作。
鼓励与支持事项
-/
def check_58458c5574c3_12 : Rule := ⟨.both, "", none, "企业事业单位、社会团体、基层群众性自治组织、志愿者等社会力量参与延河流域水污染防治工作"⟩
theorem rule_58458c5574c3_12 (e : Evidence) (c : Claim) :
    review check_58458c5574c3_12 e c = .matchesText ↔ applies check_58458c5574c3_12 e c :=
  matches_iff check_58458c5574c3_12 e c
example : tests check_58458c5574c3_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十一条（节选）　鼓励国家机关、企业事业单位和其他组织依法对本单位在文明行为方面表现突出的工作人员进行表彰。
鼓励事项
-/
def check_ba56def81081_31 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织依法对本单位在文明行为方面表现突出的工作人员进行表彰"⟩
theorem rule_ba56def81081_31 (e : Evidence) (c : Claim) :
    review check_ba56def81081_31 e c = .matchesText ↔ applies check_ba56def81081_31 e c :=
  matches_iff check_ba56def81081_31 e c
example : tests check_ba56def81081_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过各种方式参与苹果生产、贮藏、加工、营销、服务等活动。
鼓励与支持事项
-/
def check_3cef652fa6bf_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过各种方式参与苹果生产、贮藏、加工、营销、服务等活动"⟩
theorem rule_3cef652fa6bf_7 (e : Evidence) (c : Claim) :
    review check_3cef652fa6bf_7 e c = .matchesText ↔ applies check_3cef652fa6bf_7 e c :=
  matches_iff check_3cef652fa6bf_7 e c
example : tests check_3cef652fa6bf_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十一条（节选）　鼓励和支持苹果生产经营者建立出境水果果园、绿色果园、有机果园等生产基地。
鼓励与支持事项
-/
def check_3cef652fa6bf_11 : Rule := ⟨.both, "", none, "苹果生产经营者建立出境水果果园、绿色果园、有机果园等生产基地"⟩
theorem rule_3cef652fa6bf_11 (e : Evidence) (c : Claim) :
    review check_3cef652fa6bf_11 e c = .matchesText ↔ applies check_3cef652fa6bf_11 e c :=
  matches_iff check_3cef652fa6bf_11 e c
example : tests check_3cef652fa6bf_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第二十一条（节选）　鼓励和支持苹果生产经营者改造老旧贮藏库和新建冷藏（气调）库、预冷库、冷藏配送设施、选果设施设备及技改扩能升级。
鼓励与支持事项
-/
def check_3cef652fa6bf_21 : Rule := ⟨.both, "", none, "苹果生产经营者改造老旧贮藏库和新建冷藏（气调）库、预冷库、冷藏配送设施、选果设施设备及技改扩能升级"⟩
theorem rule_3cef652fa6bf_21 (e : Evidence) (c : Claim) :
    review check_3cef652fa6bf_21 e c = .matchesText ↔ applies check_3cef652fa6bf_21 e c :=
  matches_iff check_3cef652fa6bf_21 e c
example : tests check_3cef652fa6bf_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十四条（节选）　鼓励保险机构开发苹果产业发展的保险产品和服务。
鼓励事项
-/
def check_3cef652fa6bf_34 : Rule := ⟨.encourage, "", none, "保险机构开发苹果产业发展的保险产品和服务"⟩
theorem rule_3cef652fa6bf_34 (e : Evidence) (c : Claim) :
    review check_3cef652fa6bf_34 e c = .matchesText ↔ applies check_3cef652fa6bf_34 e c :=
  matches_iff check_3cef652fa6bf_34 e c
example : tests check_3cef652fa6bf_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十七条（节选）　鼓励和支持发展苹果产业行业协会。
鼓励与支持事项
-/
def check_3cef652fa6bf_37 : Rule := ⟨.both, "", none, "发展苹果产业行业协会"⟩
theorem rule_3cef652fa6bf_37 (e : Evidence) (c : Claim) :
    review check_3cef652fa6bf_37 e c = .matchesText ↔ applies check_3cef652fa6bf_37 e c :=
  matches_iff check_3cef652fa6bf_37 e c
example : tests check_3cef652fa6bf_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第十四条（节选）　鼓励利用传统村落、历史建筑、文化公园等设立陕北民歌传承、展示、展演场所。
鼓励事项
-/
def check_b33a8b7e0bf3_14 : Rule := ⟨.encourage, "", none, "利用传统村落、历史建筑、文化公园等设立陕北民歌传承、展示、展演场所"⟩
theorem rule_b33a8b7e0bf3_14 (e : Evidence) (c : Claim) :
    review check_b33a8b7e0bf3_14 e c = .matchesText ↔ applies check_b33a8b7e0bf3_14 e c :=
  matches_iff check_b33a8b7e0bf3_14 e c
example : tests check_b33a8b7e0bf3_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十条（节选）　鼓励符合条件的民间艺人申报职称。
鼓励事项
-/
def check_b33a8b7e0bf3_20 : Rule := ⟨.encourage, "", some "符合条件的", "民间艺人申报职称"⟩
theorem rule_b33a8b7e0bf3_20 (e : Evidence) (c : Claim) :
    review check_b33a8b7e0bf3_20 e c = .matchesText ↔ applies check_b33a8b7e0bf3_20 e c :=
  matches_iff check_b33a8b7e0bf3_20 e c
example : tests check_b33a8b7e0bf3_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十二条（节选）　鼓励利用公共场所、公益广告设施和公共交通工具等载体开展陕北民歌公益性宣传。
鼓励事项
-/
def check_b33a8b7e0bf3_22 : Rule := ⟨.encourage, "", none, "利用公共场所、公益广告设施和公共交通工具等载体开展陕北民歌公益性宣传"⟩
theorem rule_b33a8b7e0bf3_22 (e : Evidence) (c : Claim) :
    review check_b33a8b7e0bf3_22 e c = .matchesText ↔ applies check_b33a8b7e0bf3_22 e c :=
  matches_iff check_b33a8b7e0bf3_22 e c
example : tests check_b33a8b7e0bf3_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
