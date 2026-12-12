import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第二十七条（节选）　鼓励建设单位或者产权人将二次供水设施委托城市公共供水单位统一建设或者实施改造。
鼓励事项
-/
def check_f00cbfab531b_27 : Rule := ⟨.encourage, "", none, "建设单位或者产权人将二次供水设施委托城市公共供水单位统一建设或者实施改造"⟩
theorem rule_f00cbfab531b_27 (e : Evidence) (c : Claim) :
    review check_f00cbfab531b_27 e c = .matchesText ↔ applies check_f00cbfab531b_27 e c :=
  matches_iff check_f00cbfab531b_27 e c
example : tests check_f00cbfab531b_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第二十八条（节选）　鼓励将居民住宅二次供水设施移交城市公共供水单位实施专业维护和管理。
鼓励事项
-/
def check_f00cbfab531b_28 : Rule := ⟨.encourage, "", none, "将居民住宅二次供水设施移交城市公共供水单位实施专业维护和管理"⟩
theorem rule_f00cbfab531b_28 (e : Evidence) (c : Claim) :
    review check_f00cbfab531b_28 e c = .matchesText ↔ applies check_f00cbfab531b_28 e c :=
  matches_iff check_f00cbfab531b_28 e c
example : tests check_f00cbfab531b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第三十六条（节选）　鼓励居民安装、使用符合国家标准的节约用水设备、节约用水产品和节约用水器具。
鼓励事项
-/
def check_f00cbfab531b_36 : Rule := ⟨.encourage, "", none, "居民安装、使用符合国家标准的节约用水设备、节约用水产品和节约用水器具"⟩
theorem rule_f00cbfab531b_36 (e : Evidence) (c : Claim) :
    review check_f00cbfab531b_36 e c = .matchesText ↔ applies check_f00cbfab531b_36 e c :=
  matches_iff check_f00cbfab531b_36 e c
example : tests check_f00cbfab531b_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第三十一条（节选）　鼓励企业使用封闭箱式货车、集装箱运输车。
鼓励事项
-/
def check_e7df511470a1_31 : Rule := ⟨.encourage, "", none, "企业使用封闭箱式货车、集装箱运输车"⟩
theorem rule_e7df511470a1_31 (e : Evidence) (c : Claim) :
    review check_e7df511470a1_31 e c = .matchesText ↔ applies check_e7df511470a1_31 e c :=
  matches_iff check_e7df511470a1_31 e c
example : tests check_e7df511470a1_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第十六条（节选）　鼓励社会资本参与硒资源开发利用和富硒农业产业发展。
鼓励事项
-/
def check_ae9c86965c4f_16 : Rule := ⟨.encourage, "", none, "社会资本参与硒资源开发利用和富硒农业产业发展"⟩
theorem rule_ae9c86965c4f_16 (e : Evidence) (c : Claim) :
    review check_ae9c86965c4f_16 e c = .matchesText ↔ applies check_ae9c86965c4f_16 e c :=
  matches_iff check_ae9c86965c4f_16 e c
example : tests check_ae9c86965c4f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第二十七条（节选）　鼓励公共服务机构等对有良好志愿服务记录的志愿者给予优待。
鼓励事项
-/
def check_4a9ba984cbda_27 : Rule := ⟨.encourage, "", none, "公共服务机构等对有良好志愿服务记录的志愿者给予优待"⟩
theorem rule_4a9ba984cbda_27 (e : Evidence) (c : Claim) :
    review check_4a9ba984cbda_27 e c = .matchesText ↔ applies check_4a9ba984cbda_27 e c :=
  matches_iff check_4a9ba984cbda_27 e c
example : tests check_4a9ba984cbda_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第二十九条（节选）　鼓励企业和其他组织在同等条件下优先录用道德模范、身边好人、优秀志愿者等先进人物。
鼓励事项
-/
def check_4a9ba984cbda_29 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先录用道德模范、身边好人、优秀志愿者等先进人物"⟩
theorem rule_4a9ba984cbda_29 (e : Evidence) (c : Claim) :
    review check_4a9ba984cbda_29 e c = .matchesText ↔ applies check_4a9ba984cbda_29 e c :=
  matches_iff check_4a9ba984cbda_29 e c
example : tests check_4a9ba984cbda_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第二十条（节选）　鼓励低速无人车在封闭、半封闭区域内开展物流配送、巡检、零售、环卫等专用场景应用。
鼓励事项
-/
def check_682d85304e29_20 : Rule := ⟨.encourage, "", none, "低速无人车在封闭、半封闭区域内开展物流配送、巡检、零售、环卫等专用场景应用"⟩
theorem rule_682d85304e29_20 (e : Evidence) (c : Claim) :
    review check_682d85304e29_20 e c = .matchesText ↔ applies check_682d85304e29_20 e c :=
  matches_iff check_682d85304e29_20 e c
example : tests check_682d85304e29_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第六条（节选）　鼓励机动车和非道路移动机械排放污染防治先进技术的科学研究、开发应用。
鼓励事项
-/
def check_206f65518703_6 : Rule := ⟨.encourage, "", none, "机动车和非道路移动机械排放污染防治先进技术的科学研究、开发应用"⟩
theorem rule_206f65518703_6 (e : Evidence) (c : Claim) :
    review check_206f65518703_6 e c = .matchesText ↔ applies check_206f65518703_6 e c :=
  matches_iff check_206f65518703_6 e c
example : tests check_206f65518703_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第十七条（节选）　鼓励和支持业主中的中国共产党党员、人大代表、政协委员、社区工作者、网格员参选业主委员会委员。
鼓励与支持事项
-/
def check_464a96bedbd1_17 : Rule := ⟨.both, "", none, "业主中的中国共产党党员、人大代表、政协委员、社区工作者、网格员参选业主委员会委员"⟩
theorem rule_464a96bedbd1_17 (e : Evidence) (c : Claim) :
    review check_464a96bedbd1_17 e c = .matchesText ↔ applies check_464a96bedbd1_17 e c :=
  matches_iff check_464a96bedbd1_17 e c
example : tests check_464a96bedbd1_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第三十五条（节选）　鼓励有条件的物业服务企业开展养老、托幼、家政、文化、健康、房屋经纪、快递收发等定制化和个性化物业服务。
鼓励事项
-/
def check_464a96bedbd1_35 : Rule := ⟨.encourage, "", some "有条件的", "物业服务企业开展养老、托幼、家政、文化、健康、房屋经纪、快递收发等定制化和个性化物业服务"⟩
theorem rule_464a96bedbd1_35 (e : Evidence) (c : Claim) :
    review check_464a96bedbd1_35 e c = .matchesText ↔ applies check_464a96bedbd1_35 e c :=
  matches_iff check_464a96bedbd1_35 e c
example : tests check_464a96bedbd1_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第十五条（节选）　鼓励电动自行车生产者、销售者采取以旧换新、折价回购等方式回收废旧或者不符合现行国家标准的电动自行车。
鼓励事项
-/
def check_6d4f4192b9b5_15 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者采取以旧换新、折价回购等方式回收废旧或者不符合现行国家标准的电动自行车"⟩
theorem rule_6d4f4192b9b5_15 (e : Evidence) (c : Claim) :
    review check_6d4f4192b9b5_15 e c = .matchesText ↔ applies check_6d4f4192b9b5_15 e c :=
  matches_iff check_6d4f4192b9b5_15 e c
example : tests check_6d4f4192b9b5_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第九条（节选）　鼓励电梯生产、使用、维护保养等单位投保电梯安全责任相关保险。
鼓励事项
-/
def check_5b0652b90ba5_9 : Rule := ⟨.encourage, "", none, "电梯生产、使用、维护保养等单位投保电梯安全责任相关保险"⟩
theorem rule_5b0652b90ba5_9 (e : Evidence) (c : Claim) :
    review check_5b0652b90ba5_9 e c = .matchesText ↔ applies check_5b0652b90ba5_9 e c :=
  matches_iff check_5b0652b90ba5_9 e c
example : tests check_5b0652b90ba5_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第十八条（节选）　鼓励单位和个人将收藏的红色文化资源捐赠或者出借给收藏、研究单位进行展览和研究。
鼓励事项
-/
def check_c71f2b232db9_18 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的红色文化资源捐赠或者出借给收藏、研究单位进行展览和研究"⟩
theorem rule_c71f2b232db9_18 (e : Evidence) (c : Claim) :
    review check_c71f2b232db9_18 e c = .matchesText ↔ applies check_c71f2b232db9_18 e c :=
  matches_iff check_c71f2b232db9_18 e c
example : tests check_c71f2b232db9_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二十一条（节选）　鼓励和支持社会力量参与红色文化资源保护和旅游开发。
鼓励与支持事项
-/
def check_c71f2b232db9_21 : Rule := ⟨.both, "", none, "社会力量参与红色文化资源保护和旅游开发"⟩
theorem rule_c71f2b232db9_21 (e : Evidence) (c : Claim) :
    review check_c71f2b232db9_21 e c = .matchesText ↔ applies check_c71f2b232db9_21 e c :=
  matches_iff check_c71f2b232db9_21 e c
example : tests check_c71f2b232db9_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二十五条（节选）　鼓励社会公众参与红色文化资源宣传活动。
鼓励事项
-/
def check_c71f2b232db9_25 : Rule := ⟨.encourage, "", none, "社会公众参与红色文化资源宣传活动"⟩
theorem rule_c71f2b232db9_25 (e : Evidence) (c : Claim) :
    review check_c71f2b232db9_25 e c = .matchesText ↔ applies check_c71f2b232db9_25 e c :=
  matches_iff check_c71f2b232db9_25 e c
example : tests check_c71f2b232db9_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第五条（节选）　鼓励和支持社会力量依法设立保护基金或者通过捐赠、资助、奖励等方式参与非物质文化遗产保护和传承。
鼓励与支持事项
-/
def check_3fc70492ab2d_5 : Rule := ⟨.both, "", none, "社会力量依法设立保护基金或者通过捐赠、资助、奖励等方式参与非物质文化遗产保护和传承"⟩
theorem rule_3fc70492ab2d_5 (e : Evidence) (c : Claim) :
    review check_3fc70492ab2d_5 e c = .matchesText ↔ applies check_3fc70492ab2d_5 e c :=
  matches_iff check_3fc70492ab2d_5 e c
example : tests check_3fc70492ab2d_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十九条（节选）　鼓励和支持公民、法人和其他组织通过研究、收藏、展示、传承、捐赠、志愿服务等方式参与非物质文化遗产保护。
鼓励与支持事项
-/
def check_3fc70492ab2d_19 : Rule := ⟨.both, "", none, "公民、法人和其他组织通过研究、收藏、展示、传承、捐赠、志愿服务等方式参与非物质文化遗产保护"⟩
theorem rule_3fc70492ab2d_19 (e : Evidence) (c : Claim) :
    review check_3fc70492ab2d_19 e c = .matchesText ↔ applies check_3fc70492ab2d_19 e c :=
  matches_iff check_3fc70492ab2d_19 e c
example : tests check_3fc70492ab2d_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第二十一条（节选）　鼓励学校、社区和其他组织邀请非物质文化遗产代表性项目保护单位、代表性传承人开展非物质文化遗产知识普及和传授技艺活动。
鼓励事项
-/
def check_3fc70492ab2d_21 : Rule := ⟨.encourage, "", none, "学校、社区和其他组织邀请非物质文化遗产代表性项目保护单位、代表性传承人开展非物质文化遗产知识普及和传授技艺活动"⟩
theorem rule_3fc70492ab2d_21 (e : Evidence) (c : Claim) :
    review check_3fc70492ab2d_21 e c = .matchesText ↔ applies check_3fc70492ab2d_21 e c :=
  matches_iff check_3fc70492ab2d_21 e c
example : tests check_3fc70492ab2d_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
