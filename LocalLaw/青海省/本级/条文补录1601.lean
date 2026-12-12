import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十六条（节选）　州、县人民政府应当建立健全草原鼠虫害监测、预报、防治体系，
建立与健全事项
-/
def check_4ca40e61779d_16 : Rule := ⟨.both, "州、县人民政府", "草原鼠虫害监测、预报、防治体系"⟩
theorem rule_4ca40e61779d_16 (e : Evidence) :
    review check_4ca40e61779d_16 e = .missing ↔ gap check_4ca40e61779d_16 e :=
  gap_iff check_4ca40e61779d_16 e
example : tests check_4ca40e61779d_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四十一条（节选）　省人民代表大会进行选举应当制定选举办法，
制定文件
-/
def check_b84ce2eb02a2_41 : Rule := ⟨.formulate, "省人民代表大会进行选举", "选举办法"⟩
theorem rule_b84ce2eb02a2_41 (e : Evidence) :
    review check_b84ce2eb02a2_41 e = .missing ↔ gap check_b84ce2eb02a2_41 e :=
  gap_iff check_b84ce2eb02a2_41 e
example : tests check_b84ce2eb02a2_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第二十九条（节选）　省人民政府应当建立健全全省统一的投资审批事项及审批材料清单，
建立与健全事项
-/
def check_b0874dab98fa_29 : Rule := ⟨.both, "省人民政府", "全省统一的投资审批事项及审批材料清单"⟩
theorem rule_b0874dab98fa_29 (e : Evidence) :
    review check_b0874dab98fa_29 e = .missing ↔ gap check_b0874dab98fa_29 e :=
  gap_iff check_b0874dab98fa_29 e
example : tests check_b0874dab98fa_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第二十一条（节选）　政府设立的高等院校、研究开发机构、国有企业应当建立科研项目和知识产权管理台账等制度，
建立或设立事项
-/
def check_ea0b539ec18d_21 : Rule := ⟨.establish, "政府设立的高等院校、研究开发机构、国有企业", "科研项目和知识产权管理台账等制度"⟩
theorem rule_ea0b539ec18d_21 (e : Evidence) :
    review check_ea0b539ec18d_21 e = .missing ↔ gap check_ea0b539ec18d_21 e :=
  gap_iff check_ea0b539ec18d_21 e
example : tests check_ea0b539ec18d_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第二十八条（节选）　省人民政府教育、科学技术、人力资源和社会保障等主管部门应当建立符合科技成果转化工作特点的科学技术人员分类评价制度，
建立或设立事项
-/
def check_ea0b539ec18d_28 : Rule := ⟨.establish, "省人民政府教育、科学技术、人力资源和社会保障等主管部门", "符合科技成果转化工作特点的科学技术人员分类评价制度"⟩
theorem rule_ea0b539ec18d_28 (e : Evidence) :
    review check_ea0b539ec18d_28 e = .missing ↔ gap check_ea0b539ec18d_28 e :=
  gap_iff check_ea0b539ec18d_28 e
example : tests check_ea0b539ec18d_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十一条（节选）　省人民政府科学技术主管部门和财政主管部门应当建立完善统一的科技创新券使用平台，
建立与健全事项
-/
def check_ea0b539ec18d_31 : Rule := ⟨.both, "省人民政府科学技术主管部门和财政主管部门", "统一的科技创新券使用平台"⟩
theorem rule_ea0b539ec18d_31 (e : Evidence) :
    review check_ea0b539ec18d_31 e = .missing ↔ gap check_ea0b539ec18d_31 e :=
  gap_iff check_ea0b539ec18d_31 e
example : tests check_ea0b539ec18d_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第二十二条（节选）　县级以上人民政府出版行政主管部门，应当建立健全出版物发行常态化检查机制，
建立与健全事项
-/
def check_4a241f85d914_22 : Rule := ⟨.both, "县级以上人民政府出版行政主管部门，", "出版物发行常态化检查机制"⟩
theorem rule_4a241f85d914_22 (e : Evidence) :
    review check_4a241f85d914_22 e = .missing ↔ gap check_4a241f85d914_22 e :=
  gap_iff check_4a241f85d914_22 e
example : tests check_4a241f85d914_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第十三条（节选）　有关部门和单位应当建立健全反家庭暴力工作信息共享机制，
建立与健全事项
-/
def check_a22419e101fd_13 : Rule := ⟨.both, "有关部门和单位", "反家庭暴力工作信息共享机制"⟩
theorem rule_a22419e101fd_13 (e : Evidence) :
    review check_a22419e101fd_13 e = .missing ↔ gap check_a22419e101fd_13 e :=
  gap_iff check_a22419e101fd_13 e
example : tests check_a22419e101fd_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第五条（节选）　省人民政府和可可西里自然遗产地的州、县人民政府应当将可可西里自然遗产地保护和管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_a5cdea476cfb_5 : Rule := ⟨.includeIn "本级财政预算", "省人民政府和可可西里自然遗产地的州、县人民政府", "可可西里自然遗产地保护和管理经费"⟩
theorem rule_a5cdea476cfb_5 (e : Evidence) :
    review check_a5cdea476cfb_5 e = .missing ↔ gap check_a5cdea476cfb_5 e :=
  gap_iff check_a5cdea476cfb_5 e
example : tests check_a5cdea476cfb_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第十二条（节选）　依照可可西里自然遗产地规划实施工程建设、旅游开发及生产经营等活动的单位和个人应当制定生态保护方案，
制定文件
-/
def check_a5cdea476cfb_12 : Rule := ⟨.formulate, "依照可可西里自然遗产地规划实施工程建设、旅游开发及生产经营等活动的单位和个人", "生态保护方案"⟩
theorem rule_a5cdea476cfb_12 (e : Evidence) :
    review check_a5cdea476cfb_12 e = .missing ↔ gap check_a5cdea476cfb_12 e :=
  gap_iff check_a5cdea476cfb_12 e
example : tests check_a5cdea476cfb_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第四十条（节选）　司法鉴定机构应当建立鉴定复核制度，
建立或设立事项
-/
def check_10e746c3e530_40 : Rule := ⟨.establish, "司法鉴定机构", "鉴定复核制度"⟩
theorem rule_10e746c3e530_40 (e : Evidence) :
    review check_10e746c3e530_40 e = .missing ↔ gap check_10e746c3e530_40 e :=
  gap_iff check_10e746c3e530_40 e
example : tests check_10e746c3e530_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十一条（节选）　市、县级人民政府应当制定补助和奖励办法，
制定文件
-/
def check_4379b9a28128_31 : Rule := ⟨.formulate, "市、县级人民政府", "补助和奖励办法"⟩
theorem rule_4379b9a28128_31 (e : Evidence) :
    review check_4379b9a28128_31 e = .missing ↔ gap check_4379b9a28128_31 e :=
  gap_iff check_4379b9a28128_31 e
example : tests check_4379b9a28128_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第七条（节选）　县级以上人民政府自然资源、发展改革、生态环境、住房城乡建设、农业农村、林业草原、税务等部门应当建立土地管理信息共享机制，
建立或设立事项
-/
def check_97e01ac587f5_7 : Rule := ⟨.establish, "县级以上人民政府自然资源、发展改革、生态环境、住房城乡建设、农业农村、林业草原、税务等部门", "土地管理信息共享机制"⟩
theorem rule_97e01ac587f5_7 (e : Evidence) :
    review check_97e01ac587f5_7 e = .missing ↔ gap check_97e01ac587f5_7 e :=
  gap_iff check_97e01ac587f5_7 e
example : tests check_97e01ac587f5_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第十八条（节选）　生产经营单位应当建立监督考核机制，
建立或设立事项
-/
def check_4a0c77326696_18 : Rule := ⟨.establish, "生产经营单位", "监督考核机制"⟩
theorem rule_4a0c77326696_18 (e : Evidence) :
    review check_4a0c77326696_18 e = .missing ↔ gap check_4a0c77326696_18 e :=
  gap_iff check_4a0c77326696_18 e
example : tests check_4a0c77326696_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第三十一条（节选）　宗教活动场所应当制定突发事件应急预案，
制定文件
-/
def check_f3c20823b84a_31 : Rule := ⟨.formulate, "宗教活动场所", "突发事件应急预案"⟩
theorem rule_f3c20823b84a_31 (e : Evidence) :
    review check_f3c20823b84a_31 e = .missing ↔ gap check_f3c20823b84a_31 e :=
  gap_iff check_f3c20823b84a_31 e
example : tests check_f3c20823b84a_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第九条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，应当建立和完善促进代表履职的工作机制。
建立与健全事项
-/
def check_934efe060df5_9 : Rule := ⟨.both, "县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，", "促进代表履职的工作机制"⟩
theorem rule_934efe060df5_9 (e : Evidence) :
    review check_934efe060df5_9 e = .missing ↔ gap check_934efe060df5_9 e :=
  gap_iff check_934efe060df5_9 e
example : tests check_934efe060df5_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第四十条（节选）　县级以上的地方各级人民代表大会常务委员会应当建立代表活动经费管理使用制度，
建立或设立事项
-/
def check_934efe060df5_40 : Rule := ⟨.establish, "县级以上的地方各级人民代表大会常务委员会", "代表活动经费管理使用制度"⟩
theorem rule_934efe060df5_40 (e : Evidence) :
    review check_934efe060df5_40 e = .missing ↔ gap check_934efe060df5_40 e :=
  gap_iff check_934efe060df5_40 e
example : tests check_934efe060df5_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十一条（节选）　常务委员会执法检查前，执法检查组应当制定执法检查方案。
制定文件
-/
def check_29cdf146ee94_31 : Rule := ⟨.formulate, "常务委员会执法检查前，执法检查组", "执法检查方案"⟩
theorem rule_29cdf146ee94_31 (e : Evidence) :
    review check_29cdf146ee94_31 e = .missing ↔ gap check_29cdf146ee94_31 e :=
  gap_iff check_29cdf146ee94_31 e
example : tests check_29cdf146ee94_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三条（节选）　城市、镇应当制定城市规划、镇规划。
制定文件
-/
def check_06da40a84176_3 : Rule := ⟨.formulate, "城市、镇", "城市规划、镇规划"⟩
theorem rule_06da40a84176_3 (e : Evidence) :
    review check_06da40a84176_3 e = .missing ↔ gap check_06da40a84176_3 e :=
  gap_iff check_06da40a84176_3 e
example : tests check_06da40a84176_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二十条（节选）　新建住宅小区，城市规划部门必须将居民委员会的办公用房纳入基建规划。
纳入或列入事项
-/
def check_2e3d8934cd13_20 : Rule := ⟨.includeIn "基建规划", "新建住宅小区，城市规划部门", "居民委员会的办公用房"⟩
theorem rule_2e3d8934cd13_20 (e : Evidence) :
    review check_2e3d8934cd13_20 e = .missing ↔ gap check_2e3d8934cd13_20 e :=
  gap_iff check_2e3d8934cd13_20 e
example : tests check_2e3d8934cd13_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第三条（节选）　各级人民政府必须把大气污染防治纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_3bce4ed058a1_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "各级人民政府", "大气污染防治"⟩
theorem rule_3bce4ed058a1_3 (e : Evidence) :
    review check_3bce4ed058a1_3 e = .missing ↔ gap check_3bce4ed058a1_3 e :=
  gap_iff check_3bce4ed058a1_3 e
example : tests check_3bce4ed058a1_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十七条（节选）　乡镇、街道工会以及产业工会，应当建立劳动争议调解组织，
建立或设立事项
-/
def check_caa763980188_27 : Rule := ⟨.establish, "乡镇、街道工会以及产业工会，", "劳动争议调解组织"⟩
theorem rule_caa763980188_27 (e : Evidence) :
    review check_caa763980188_27 e = .missing ↔ gap check_caa763980188_27 e :=
  gap_iff check_caa763980188_27 e
example : tests check_caa763980188_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十一条（节选）　文物保护单位、历史文化名城、名镇、名村所在地县级以上人民政府，应当将文物保护工作有关内容纳入本行政区域城乡规划。
纳入或列入事项
-/
def check_b050fcd417b2_11 : Rule := ⟨.includeIn "本行政区域城乡规划", "文物保护单位、历史文化名城、名镇、名村所在地县级以上人民政府，", "文物保护工作有关内容"⟩
theorem rule_b050fcd417b2_11 (e : Evidence) :
    review check_b050fcd417b2_11 e = .missing ↔ gap check_b050fcd417b2_11 e :=
  gap_iff check_b050fcd417b2_11 e
example : tests check_b050fcd417b2_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第二十五条（节选）　村民委员会实行少数服从多数的民主决策机制和公开透明的工作原则，应当建立健全村务公开、民主决策、议事协商、民主监督等工作制度。
建立与健全事项
-/
def check_655de84c6799_25 : Rule := ⟨.both, "村民委员会实行少数服从多数的民主决策机制和公开透明的工作原则，", "村务公开、民主决策、议事协商、民主监督等工作制度"⟩
theorem rule_655de84c6799_25 (e : Evidence) :
    review check_655de84c6799_25 e = .missing ↔ gap check_655de84c6799_25 e :=
  gap_iff check_655de84c6799_25 e
example : tests check_655de84c6799_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第二十七条（节选）　村应当建立健全议事协商制度。
建立与健全事项
-/
def check_655de84c6799_27 : Rule := ⟨.both, "村", "议事协商制度"⟩
theorem rule_655de84c6799_27 (e : Evidence) :
    review check_655de84c6799_27 e = .missing ↔ gap check_655de84c6799_27 e :=
  gap_iff check_655de84c6799_27 e
example : tests check_655de84c6799_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第三十二条（节选）　村应当建立村务监督委员会，
建立或设立事项
-/
def check_655de84c6799_32 : Rule := ⟨.establish, "村", "村务监督委员会"⟩
theorem rule_655de84c6799_32 (e : Evidence) :
    review check_655de84c6799_32 e = .missing ↔ gap check_655de84c6799_32 e :=
  gap_iff check_655de84c6799_32 e
example : tests check_655de84c6799_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第十七条（节选）　应当把流动人口中的孕产妇纳入服务范围。
纳入或列入事项
-/
def check_6fb228e6e27c_17 : Rule := ⟨.includeIn "服务范围", "", "流动人口中的孕产妇"⟩
theorem rule_6fb228e6e27c_17 (e : Evidence) :
    review check_6fb228e6e27c_17 e = .missing ↔ gap check_6fb228e6e27c_17 e :=
  gap_iff check_6fb228e6e27c_17 e
example : tests check_6fb228e6e27c_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第十五条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办涉及土石方挖填、扰动地表等可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_c2d07e3a94ca_15 : Rule := ⟨.compile, "在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办涉及土石方挖填、扰动地表等可能造成水土流失的生产建设项目，生产建设单位", "水土保持方案"⟩
theorem rule_c2d07e3a94ca_15 (e : Evidence) :
    review check_c2d07e3a94ca_15 e = .missing ↔ gap check_c2d07e3a94ca_15 e :=
  gap_iff check_c2d07e3a94ca_15 e
example : tests check_c2d07e3a94ca_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第二十五条（节选）　工业园区、产业聚集区应当制定统一的节能规划和能源利用计划，
制定文件
-/
def check_c7cf16e358ea_25 : Rule := ⟨.formulate, "工业园区、产业聚集区", "统一的节能规划和能源利用计划"⟩
theorem rule_c7cf16e358ea_25 (e : Evidence) :
    review check_c7cf16e358ea_25 e = .missing ↔ gap check_c7cf16e358ea_25 e :=
  gap_iff check_c7cf16e358ea_25 e
example : tests check_c7cf16e358ea_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第二十六条（节选）　县级以上人民政府住房和城乡建设主管部门应当制定相关具体措施，
制定文件
-/
def check_c7cf16e358ea_26 : Rule := ⟨.formulate, "县级以上人民政府住房和城乡建设主管部门", "相关具体措施"⟩
theorem rule_c7cf16e358ea_26 (e : Evidence) :
    review check_c7cf16e358ea_26 e = .missing ↔ gap check_c7cf16e358ea_26 e :=
  gap_iff check_c7cf16e358ea_26 e
example : tests check_c7cf16e358ea_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十条（节选）　省、市（州）、县（市、区、行委）应当建立健全总河长湖长会议、责任河长湖长专题会议、河长制湖长制联席会议、河长制湖长制办公室会议制度，
建立与健全事项
-/
def check_64ca5f05315d_10 : Rule := ⟨.both, "省、市（州）、县（市、区、行委）", "总河长湖长会议、责任河长湖长专题会议、河长制湖长制联席会议、河长制湖长制办公室会议制度"⟩
theorem rule_64ca5f05315d_10 (e : Evidence) :
    review check_64ca5f05315d_10 e = .missing ↔ gap check_64ca5f05315d_10 e :=
  gap_iff check_64ca5f05315d_10 e
example : tests check_64ca5f05315d_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第二十条（节选）　河长制湖长制办公室应当建立健全河长制湖长制督察工作制度，
建立与健全事项
-/
def check_64ca5f05315d_20 : Rule := ⟨.both, "河长制湖长制办公室", "河长制湖长制督察工作制度"⟩
theorem rule_64ca5f05315d_20 (e : Evidence) :
    review check_64ca5f05315d_20 e = .missing ↔ gap check_64ca5f05315d_20 e :=
  gap_iff check_64ca5f05315d_20 e
example : tests check_64ca5f05315d_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第二十五条（节选）　设区的市、县、乡级人民政府和街道办事处应当建立留守未成年人、困境未成年人家庭信息档案，
建立或设立事项
-/
def check_640598eb8fb8_25 : Rule := ⟨.establish, "设区的市、县、乡级人民政府和街道办事处", "留守未成年人、困境未成年人家庭信息档案"⟩
theorem rule_640598eb8fb8_25 (e : Evidence) :
    review check_640598eb8fb8_25 e = .missing ↔ gap check_640598eb8fb8_25 e :=
  gap_iff check_640598eb8fb8_25 e
example : tests check_640598eb8fb8_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第二十六条（节选）　学校、幼儿园应当建立健全家庭教育指导工作制度，
建立与健全事项
-/
def check_640598eb8fb8_26 : Rule := ⟨.both, "学校、幼儿园", "家庭教育指导工作制度"⟩
theorem rule_640598eb8fb8_26 (e : Evidence) :
    review check_640598eb8fb8_26 e = .missing ↔ gap check_640598eb8fb8_26 e :=
  gap_iff check_640598eb8fb8_26 e
example : tests check_640598eb8fb8_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第六条（节选）　国家机关、企业事业单位和其他组织应当建立健全管理制度，
建立与健全事项
-/
def check_a8790f13aa39_6 : Rule := ⟨.both, "国家机关、企业事业单位和其他组织", "管理制度"⟩
theorem rule_a8790f13aa39_6 (e : Evidence) :
    review check_a8790f13aa39_6 e = .missing ↔ gap check_a8790f13aa39_6 e :=
  gap_iff check_a8790f13aa39_6 e
example : tests check_a8790f13aa39_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第七条（节选）　依法成立的旅游行业组织应当完善行业自律机制，
健全或完善事项
-/
def check_6b7d01b36648_7 : Rule := ⟨.improve, "依法成立的旅游行业组织", "行业自律机制"⟩
theorem rule_6b7d01b36648_7 (e : Evidence) :
    review check_6b7d01b36648_7 e = .missing ↔ gap check_6b7d01b36648_7 e :=
  gap_iff check_6b7d01b36648_7 e
example : tests check_6b7d01b36648_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第十七条（节选）　学校、幼儿园应当建立健全校园安全管理制度，
建立与健全事项
-/
def check_d6fcc620bbf9_17 : Rule := ⟨.both, "学校、幼儿园", "校园安全管理制度"⟩
theorem rule_d6fcc620bbf9_17 (e : Evidence) :
    review check_d6fcc620bbf9_17 e = .missing ↔ gap check_d6fcc620bbf9_17 e :=
  gap_iff check_d6fcc620bbf9_17 e
example : tests check_d6fcc620bbf9_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十九条（节选）　网络产品和服务提供者应当建立健全未成年人保护机制，
建立与健全事项
-/
def check_d6fcc620bbf9_39 : Rule := ⟨.both, "网络产品和服务提供者", "未成年人保护机制"⟩
theorem rule_d6fcc620bbf9_39 (e : Evidence) :
    review check_d6fcc620bbf9_39 e = .missing ↔ gap check_d6fcc620bbf9_39 e :=
  gap_iff check_d6fcc620bbf9_39 e
example : tests check_d6fcc620bbf9_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第四十七条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当健全未成年人司法保护协调联动机制，
健全或完善事项
-/
def check_d6fcc620bbf9_47 : Rule := ⟨.improve, "公安机关、人民检察院、人民法院和司法行政部门", "未成年人司法保护协调联动机制"⟩
theorem rule_d6fcc620bbf9_47 (e : Evidence) :
    review check_d6fcc620bbf9_47 e = .missing ↔ gap check_d6fcc620bbf9_47 e :=
  gap_iff check_d6fcc620bbf9_47 e
example : tests check_d6fcc620bbf9_47 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第十五条（节选）　档案馆和机关、团体、企业事业单位和其他组织应当建立健全档案安全工作机制，
建立与健全事项
-/
def check_fe9300b3a859_15 : Rule := ⟨.both, "档案馆和机关、团体、企业事业单位和其他组织", "档案安全工作机制"⟩
theorem rule_fe9300b3a859_15 (e : Evidence) :
    review check_fe9300b3a859_15 e = .missing ↔ gap check_fe9300b3a859_15 e :=
  gap_iff check_fe9300b3a859_15 e
example : tests check_fe9300b3a859_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第十五条（节选）　县级以上人民政府和有关部门应当建立残疾人教育专项救助制度，
建立或设立事项
-/
def check_73df013f4bfe_15 : Rule := ⟨.establish, "县级以上人民政府和有关部门", "残疾人教育专项救助制度"⟩
theorem rule_73df013f4bfe_15 (e : Evidence) :
    review check_73df013f4bfe_15 e = .missing ↔ gap check_73df013f4bfe_15 e :=
  gap_iff check_73df013f4bfe_15 e
example : tests check_73df013f4bfe_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三十条（节选）　县级以上气象主管机构及其所属的气象台站应当完善灾害性天气的监测、预报系统，
健全或完善事项
-/
def check_6da46b3c6fbf_30 : Rule := ⟨.improve, "县级以上气象主管机构及其所属的气象台站", "灾害性天气的监测、预报系统"⟩
theorem rule_6da46b3c6fbf_30 (e : Evidence) :
    review check_6da46b3c6fbf_30 e = .missing ↔ gap check_6da46b3c6fbf_30 e :=
  gap_iff check_6da46b3c6fbf_30 e
example : tests check_6da46b3c6fbf_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第二十二条（节选）　湟水流域县级以上人民政府生态环境主管部门，应当建立健全水环境质量监测和污染源排放监测制度，
建立与健全事项
-/
def check_886bc59cec07_22 : Rule := ⟨.both, "湟水流域县级以上人民政府生态环境主管部门，", "水环境质量监测和污染源排放监测制度"⟩
theorem rule_886bc59cec07_22 (e : Evidence) :
    review check_886bc59cec07_22 e = .missing ↔ gap check_886bc59cec07_22 e :=
  gap_iff check_886bc59cec07_22 e
example : tests check_886bc59cec07_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第三十四条（节选）　修复重要湿地应当编制湿地修复方案。
编制文件
-/
def check_5b2da4494e73_34 : Rule := ⟨.compile, "修复重要湿地", "湿地修复方案"⟩
theorem rule_5b2da4494e73_34 (e : Evidence) :
    review check_5b2da4494e73_34 e = .missing ↔ gap check_5b2da4494e73_34 e :=
  gap_iff check_5b2da4494e73_34 e
example : tests check_5b2da4494e73_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第二十五条（节选）　供电企业应当建立电信设施优先供电保障机制，
建立或设立事项
-/
def check_78c568db1442_25 : Rule := ⟨.establish, "供电企业", "电信设施优先供电保障机制"⟩
theorem rule_78c568db1442_25 (e : Evidence) :
    review check_78c568db1442_25 e = .missing ↔ gap check_78c568db1442_25 e :=
  gap_iff check_78c568db1442_25 e
example : tests check_78c568db1442_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第三十八条（节选）　县级以上人民政府市场监督管理部门应当建立电梯安全信用评价制度；
建立或设立事项
-/
def check_f59bb485620d_38 : Rule := ⟨.establish, "县级以上人民政府市场监督管理部门", "电梯安全信用评价制度"⟩
theorem rule_f59bb485620d_38 (e : Evidence) :
    review check_f59bb485620d_38 e = .missing ↔ gap check_f59bb485620d_38 e :=
  gap_iff check_f59bb485620d_38 e
example : tests check_f59bb485620d_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第五条（节选）　省人民政府和涉及盐湖产业的市（州）、县（市、区）人民政府（以下简称县级以上人民政府）应当将盐湖产业高质量发展工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_39a728ffefc6_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府和涉及盐湖产业的市（州）、县（市、区）人民政府（以下简称县级以上人民政府）", "盐湖产业高质量发展工作"⟩
theorem rule_39a728ffefc6_5 (e : Evidence) :
    review check_39a728ffefc6_5 e = .missing ↔ gap check_39a728ffefc6_5 e :=
  gap_iff check_39a728ffefc6_5 e
example : tests check_39a728ffefc6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第十四条（节选）　各级行政学院、公职人员培训机构应当将禁毒宣传教育纳入培训内容。
纳入或列入事项
-/
def check_dc3f6704bba5_14 : Rule := ⟨.includeIn "培训内容", "各级行政学院、公职人员培训机构", "禁毒宣传教育"⟩
theorem rule_dc3f6704bba5_14 (e : Evidence) :
    review check_dc3f6704bba5_14 e = .missing ↔ gap check_dc3f6704bba5_14 e :=
  gap_iff check_dc3f6704bba5_14 e
example : tests check_dc3f6704bba5_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第五条（节选）　科学技术工作者相对集中的企业、事业单位和乡镇、街道应当建立科协组织。
建立或设立事项
-/
def check_9bed4676d564_5 : Rule := ⟨.establish, "科学技术工作者相对集中的企业、事业单位和乡镇、街道", "科协组织"⟩
theorem rule_9bed4676d564_5 (e : Evidence) :
    review check_9bed4676d564_5 e = .missing ↔ gap check_9bed4676d564_5 e :=
  gap_iff check_9bed4676d564_5 e
example : tests check_9bed4676d564_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二十五条（节选）　县级以上人民政府应当将科普设施建设纳入城乡建设规划，
纳入或列入事项
-/
def check_1c0ae4883950_25 : Rule := ⟨.includeIn "城乡建设规划", "县级以上人民政府", "科普设施建设"⟩
theorem rule_1c0ae4883950_25 (e : Evidence) :
    review check_1c0ae4883950_25 e = .missing ↔ gap check_1c0ae4883950_25 e :=
  gap_iff check_1c0ae4883950_25 e
example : tests check_1c0ae4883950_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第二十一条（节选）　利用财政性资金和国有资本引进重大技术、装备项目的，应当制定引进、消化、吸收和再创新方案，
制定文件
-/
def check_522700cae99f_21 : Rule := ⟨.formulate, "利用财政性资金和国有资本引进重大技术、装备项目的，", "引进、消化、吸收和再创新方案"⟩
theorem rule_522700cae99f_21 (e : Evidence) :
    review check_522700cae99f_21 e = .missing ↔ gap check_522700cae99f_21 e :=
  gap_iff check_522700cae99f_21 e
example : tests check_522700cae99f_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第三十条（节选）　县级以上人民政府应当建立养老机构服务质量评估机制，
建立或设立事项
-/
def check_c62b7ada4f1a_30 : Rule := ⟨.establish, "县级以上人民政府", "养老机构服务质量评估机制"⟩
theorem rule_c62b7ada4f1a_30 (e : Evidence) :
    review check_c62b7ada4f1a_30 e = .missing ↔ gap check_c62b7ada4f1a_30 e :=
  gap_iff check_c62b7ada4f1a_30 e
example : tests check_c62b7ada4f1a_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第四十条（节选）　邮政管理部门应当建立健全监督检查制度，
建立与健全事项
-/
def check_66dc5d6ff3a0_40 : Rule := ⟨.both, "邮政管理部门", "监督检查制度"⟩
theorem rule_66dc5d6ff3a0_40 (e : Evidence) :
    review check_66dc5d6ff3a0_40 e = .missing ↔ gap check_66dc5d6ff3a0_40 e :=
  gap_iff check_66dc5d6ff3a0_40 e
example : tests check_66dc5d6ff3a0_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第十二条（节选）　县级以上人民代表大会常务委员会应当建立预算审查前听取人大代表和社会各界意见建议机制，
建立或设立事项
-/
def check_0da8de37db15_12 : Rule := ⟨.establish, "县级以上人民代表大会常务委员会", "预算审查前听取人大代表和社会各界意见建议机制"⟩
theorem rule_0da8de37db15_12 (e : Evidence) :
    review check_0da8de37db15_12 e = .missing ↔ gap check_0da8de37db15_12 e :=
  gap_iff check_0da8de37db15_12 e
example : tests check_0da8de37db15_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第二十一条（节选）　市、县级人民政府应当建立和完善城镇公共交通体系，
建立与健全事项
-/
def check_c25e3eea7ada_21 : Rule := ⟨.both, "市、县级人民政府", "城镇公共交通体系"⟩
theorem rule_c25e3eea7ada_21 (e : Evidence) :
    review check_c25e3eea7ada_21 e = .missing ↔ gap check_c25e3eea7ada_21 e :=
  gap_iff check_c25e3eea7ada_21 e
example : tests check_c25e3eea7ada_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第四十七条（节选）　省人民政府应当建立专家咨询制度，
建立或设立事项
-/
def check_c25e3eea7ada_47 : Rule := ⟨.establish, "省人民政府", "专家咨询制度"⟩
theorem rule_c25e3eea7ada_47 (e : Evidence) :
    review check_c25e3eea7ada_47 e = .missing ↔ gap check_c25e3eea7ada_47 e :=
  gap_iff check_c25e3eea7ada_47 e
example : tests check_c25e3eea7ada_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四十五条（节选）　省人民政府交通运输主管部门、公安机关交通管理部门应当建立交通安全隐患排查机制，
建立或设立事项
-/
def check_32250ed8d37c_45 : Rule := ⟨.establish, "省人民政府交通运输主管部门、公安机关交通管理部门", "交通安全隐患排查机制"⟩
theorem rule_32250ed8d37c_45 (e : Evidence) :
    review check_32250ed8d37c_45 e = .missing ↔ gap check_32250ed8d37c_45 e :=
  gap_iff check_32250ed8d37c_45 e
example : tests check_32250ed8d37c_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
