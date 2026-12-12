import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十九条（节选）　鼓励民宿经营者按照标准评定等级民宿。
鼓励事项
-/
def check_63da0db82e1a_19 : Rule := ⟨.encourage, "", none, "民宿经营者按照标准评定等级民宿"⟩
theorem rule_63da0db82e1a_19 (e : Evidence) (c : Claim) :
    review check_63da0db82e1a_19 e c = .matchesText ↔ applies check_63da0db82e1a_19 e c :=
  matches_iff check_63da0db82e1a_19 e c
example : tests check_63da0db82e1a_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十条（节选）　鼓励开发森林民宿、河岸露营等康养产品和森林瑜伽、森林拓展、水岸骑行、养生食疗、藏药浴等康养项目。
鼓励事项
-/
def check_63da0db82e1a_20 : Rule := ⟨.encourage, "", none, "开发森林民宿、河岸露营等康养产品和森林瑜伽、森林拓展、水岸骑行、养生食疗、藏药浴等康养项目"⟩
theorem rule_63da0db82e1a_20 (e : Evidence) (c : Claim) :
    review check_63da0db82e1a_20 e c = .matchesText ↔ applies check_63da0db82e1a_20 e c :=
  matches_iff check_63da0db82e1a_20 e c
example : tests check_63da0db82e1a_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十二条（节选）　鼓励和支持乡村旅游经营者和其他社会组织利用地方历史文化、非物质文化遗产、手工技艺、民族特色习俗和传统美食等依法开发文创产品、旅游商品和体验项目。
鼓励与支持事项
-/
def check_63da0db82e1a_22 : Rule := ⟨.both, "", none, "乡村旅游经营者和其他社会组织利用地方历史文化、非物质文化遗产、手工技艺、民族特色习俗和传统美食等依法开发文创产品、旅游商品和体验项目"⟩
theorem rule_63da0db82e1a_22 (e : Evidence) (c : Claim) :
    review check_63da0db82e1a_22 e c = .matchesText ↔ applies check_63da0db82e1a_22 e c :=
  matches_iff check_63da0db82e1a_22 e c
example : tests check_63da0db82e1a_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第十一条（节选）　鼓励在寺院周围、村庄周边、房前屋后等适宜区域栽植林木。
鼓励事项
-/
def check_6ff530eceab7_11 : Rule := ⟨.encourage, "", none, "在寺院周围、村庄周边、房前屋后等适宜区域栽植林木"⟩
theorem rule_6ff530eceab7_11 (e : Evidence) (c : Claim) :
    review check_6ff530eceab7_11 e c = .matchesText ↔ applies check_6ff530eceab7_11 e c :=
  matches_iff check_6ff530eceab7_11 e c
example : tests check_6ff530eceab7_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第六条（节选）　鼓励管线单位、管理单位参与管廊投资建设、运营和管理。
鼓励事项
-/
def check_b49acdd4bc7e_6 : Rule := ⟨.encourage, "", none, "管线单位、管理单位参与管廊投资建设、运营和管理"⟩
theorem rule_b49acdd4bc7e_6 (e : Evidence) (c : Claim) :
    review check_b49acdd4bc7e_6 e c = .matchesText ↔ applies check_b49acdd4bc7e_6 e c :=
  matches_iff check_b49acdd4bc7e_6 e c
example : tests check_b49acdd4bc7e_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第二十四条（节选）　鼓励管廊运营单位、管线单位为管廊、管线购买相关保险。
鼓励事项
-/
def check_b49acdd4bc7e_24 : Rule := ⟨.encourage, "", none, "管廊运营单位、管线单位为管廊、管线购买相关保险"⟩
theorem rule_b49acdd4bc7e_24 (e : Evidence) (c : Claim) :
    review check_b49acdd4bc7e_24 e c = .matchesText ↔ applies check_b49acdd4bc7e_24 e c :=
  matches_iff check_b49acdd4bc7e_24 e c
example : tests check_b49acdd4bc7e_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织参与基层社会治理。
鼓励与支持事项
-/
def check_f0e6ee2ddbb1_9 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与基层社会治理"⟩
theorem rule_f0e6ee2ddbb1_9 (e : Evidence) (c : Claim) :
    review check_f0e6ee2ddbb1_9 e c = .matchesText ↔ applies check_f0e6ee2ddbb1_9 e c :=
  matches_iff check_f0e6ee2ddbb1_9 e c
example : tests check_f0e6ee2ddbb1_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第十条（节选）　鼓励和支持各类自媒体平台依法宣传基层社会治理相关活动。
鼓励与支持事项
-/
def check_f0e6ee2ddbb1_10 : Rule := ⟨.both, "", none, "各类自媒体平台依法宣传基层社会治理相关活动"⟩
theorem rule_f0e6ee2ddbb1_10 (e : Evidence) (c : Claim) :
    review check_f0e6ee2ddbb1_10 e c = .matchesText ↔ applies check_f0e6ee2ddbb1_10 e c :=
  matches_iff check_f0e6ee2ddbb1_10 e c
example : tests check_f0e6ee2ddbb1_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第三十条（节选）　鼓励、支持社区人民调解组织邀请老党员、人民教师、政法工作者、退伍军人等有关人员担任人民调解员。
鼓励与支持事项
-/
def check_f0e6ee2ddbb1_30 : Rule := ⟨.both, "", none, "社区人民调解组织邀请老党员、人民教师、政法工作者、退伍军人等有关人员担任人民调解员"⟩
theorem rule_f0e6ee2ddbb1_30 (e : Evidence) (c : Claim) :
    review check_f0e6ee2ddbb1_30 e c = .matchesText ↔ applies check_f0e6ee2ddbb1_30 e c :=
  matches_iff check_f0e6ee2ddbb1_30 e c
example : tests check_f0e6ee2ddbb1_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第三十一条（节选）　鼓励人民团体、行业协（商）会及其他社会组织建立行业性、专业性调解组织。
鼓励事项
-/
def check_f0e6ee2ddbb1_31 : Rule := ⟨.encourage, "", none, "人民团体、行业协（商）会及其他社会组织建立行业性、专业性调解组织"⟩
theorem rule_f0e6ee2ddbb1_31 (e : Evidence) (c : Claim) :
    review check_f0e6ee2ddbb1_31 e c = .matchesText ↔ applies check_f0e6ee2ddbb1_31 e c :=
  matches_iff check_f0e6ee2ddbb1_31 e c
example : tests check_f0e6ee2ddbb1_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第三十七条（节选）　鼓励和支持村（居）民委员会、物业管理服务企业、社会组织等开展村（居）民养老、托幼、护理、家政、休闲、健身、文化、培训、再生资源回收等服务。
鼓励与支持事项
-/
def check_f0e6ee2ddbb1_37 : Rule := ⟨.both, "", none, "村（居）民委员会、物业管理服务企业、社会组织等开展村（居）民养老、托幼、护理、家政、休闲、健身、文化、培训、再生资源回收等服务"⟩
theorem rule_f0e6ee2ddbb1_37 (e : Evidence) (c : Claim) :
    review check_f0e6ee2ddbb1_37 e c = .matchesText ↔ applies check_f0e6ee2ddbb1_37 e c :=
  matches_iff check_f0e6ee2ddbb1_37 e c
example : tests check_f0e6ee2ddbb1_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三十四条（节选）　鼓励和支持符合条件的社会组织参与社区治理、应急处置、社区矫正、社会帮教等平安建设活动。
鼓励与支持事项
-/
def check_f044ec505346_34 : Rule := ⟨.both, "", some "符合条件的", "社会组织参与社区治理、应急处置、社区矫正、社会帮教等平安建设活动"⟩
theorem rule_f044ec505346_34 (e : Evidence) (c : Claim) :
    review check_f044ec505346_34 e c = .matchesText ↔ applies check_f044ec505346_34 e c :=
  matches_iff check_f044ec505346_34 e c
example : tests check_f044ec505346_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三十五条（节选）　鼓励和支持志愿服务组织和志愿者参与平安建设活动。
鼓励与支持事项
-/
def check_f044ec505346_35 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与平安建设活动"⟩
theorem rule_f044ec505346_35 (e : Evidence) (c : Claim) :
    review check_f044ec505346_35 e c = .matchesText ↔ applies check_f044ec505346_35 e c :=
  matches_iff check_f044ec505346_35 e c
example : tests check_f044ec505346_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十六条（节选）　鼓励单位和个人向所在地的县（区）人民政府申报、推荐河湟文化保护事项。
鼓励事项
-/
def check_1d37096abfea_16 : Rule := ⟨.encourage, "", none, "单位和个人向所在地的县（区）人民政府申报、推荐河湟文化保护事项"⟩
theorem rule_1d37096abfea_16 (e : Evidence) (c : Claim) :
    review check_1d37096abfea_16 e c = .matchesText ↔ applies check_1d37096abfea_16 e c :=
  matches_iff check_1d37096abfea_16 e c
example : tests check_1d37096abfea_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十七条（节选）　鼓励和支持文艺表演团体、演出经营单位及其他组织、个人开展河湟曲艺展演、书法美术摄影作品展等文化活动。
鼓励与支持事项
-/
def check_1d37096abfea_37 : Rule := ⟨.both, "", none, "文艺表演团体、演出经营单位及其他组织、个人开展河湟曲艺展演、书法美术摄影作品展等文化活动"⟩
theorem rule_1d37096abfea_37 (e : Evidence) (c : Claim) :
    review check_1d37096abfea_37 e c = .matchesText ↔ applies check_1d37096abfea_37 e c :=
  matches_iff check_1d37096abfea_37 e c
example : tests check_1d37096abfea_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第七条（节选）　鼓励社会组织和个人依法投资、捐赠、兴建、经营、维护公共卫生和健康基础设施。
鼓励事项
-/
def check_872408d1a3ee_7 : Rule := ⟨.encourage, "", none, "社会组织和个人依法投资、捐赠、兴建、经营、维护公共卫生和健康基础设施"⟩
theorem rule_872408d1a3ee_7 (e : Evidence) (c : Claim) :
    review check_872408d1a3ee_7 e c = .matchesText ↔ applies check_872408d1a3ee_7 e c :=
  matches_iff check_872408d1a3ee_7 e c
example : tests check_872408d1a3ee_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第二十二条（节选）　鼓励送鲜花、发短信等祝贺方式。
鼓励事项
-/
def check_80f7b6d93112_22 : Rule := ⟨.encourage, "", none, "送鲜花、发短信等祝贺方式"⟩
theorem rule_80f7b6d93112_22 (e : Evidence) (c : Claim) :
    review check_80f7b6d93112_22 e c = .matchesText ↔ applies check_80f7b6d93112_22 e c :=
  matches_iff check_80f7b6d93112_22 e c
example : tests check_80f7b6d93112_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十五条（节选）　鼓励城市居民日常生活形成以清洁能源为主的能源消费模式。
鼓励事项
-/
def check_bb8826a2bb84_15 : Rule := ⟨.encourage, "", none, "城市居民日常生活形成以清洁能源为主的能源消费模式"⟩
theorem rule_bb8826a2bb84_15 (e : Evidence) (c : Claim) :
    review check_bb8826a2bb84_15 e c = .matchesText ↔ applies check_bb8826a2bb84_15 e c :=
  matches_iff check_bb8826a2bb84_15 e c
example : tests check_bb8826a2bb84_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十六条（节选）　鼓励居住建筑按照二星级及以上绿色建筑标准建设。
鼓励事项
-/
def check_bb8826a2bb84_16 : Rule := ⟨.encourage, "", none, "居住建筑按照二星级及以上绿色建筑标准建设"⟩
theorem rule_bb8826a2bb84_16 (e : Evidence) (c : Claim) :
    review check_bb8826a2bb84_16 e c = .matchesText ↔ applies check_bb8826a2bb84_16 e c :=
  matches_iff check_bb8826a2bb84_16 e c
example : tests check_bb8826a2bb84_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第六条（节选）　鼓励和支持社会力量参与美丽乡村建设。
鼓励与支持事项
-/
def check_8935f8495fab_6 : Rule := ⟨.both, "", none, "社会力量参与美丽乡村建设"⟩
theorem rule_8935f8495fab_6 (e : Evidence) (c : Claim) :
    review check_8935f8495fab_6 e c = .matchesText ↔ applies check_8935f8495fab_6 e c :=
  matches_iff check_8935f8495fab_6 e c
example : tests check_8935f8495fab_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第五十二条（节选）　鼓励、支持村民、新闻媒体、其他组织等对美丽乡村建设进行舆论监督和社会监督。
鼓励与支持事项
-/
def check_8935f8495fab_52 : Rule := ⟨.both, "", none, "村民、新闻媒体、其他组织等对美丽乡村建设进行舆论监督和社会监督"⟩
theorem rule_8935f8495fab_52 (e : Evidence) (c : Claim) :
    review check_8935f8495fab_52 e c = .matchesText ↔ applies check_8935f8495fab_52 e c :=
  matches_iff check_8935f8495fab_52 e c
example : tests check_8935f8495fab_52 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
