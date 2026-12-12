import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第二十五条（节选）　市人民政府法制工作机构应当及时跟踪了解市人民政府各部门落实立法计划的情况，
及时办理
-/
def check_b2cfa1cf6481_25 : Rule := ⟨.time, "市人民政府法制工作机构", "及时", "跟踪了解市人民政府各部门落实立法计划的情况"⟩
theorem rule_b2cfa1cf6481_25 (e : Evidence) :
    review check_b2cfa1cf6481_25 e = .complete ↔ fulfilled check_b2cfa1cf6481_25 e :=
  complete_iff check_b2cfa1cf6481_25 e
example : tests check_b2cfa1cf6481_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第二十七条（节选）　因游人数量激增可能造成安全隐患的，公园广场管理机构应当及时启动应急预案，
及时办理
-/
def check_2908e4d3bf54_27 : Rule := ⟨.time, "因游人数量激增可能造成安全隐患的，公园广场管理机构", "及时", "启动应急预案"⟩
theorem rule_2908e4d3bf54_27 (e : Evidence) :
    review check_2908e4d3bf54_27 e = .complete ↔ fulfilled check_2908e4d3bf54_27 e :=
  complete_iff check_2908e4d3bf54_27 e
example : tests check_2908e4d3bf54_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第十八条（节选）　从事畜禽养殖和畜禽养殖废弃物处理活动，应当及时对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运、处置，
及时办理
-/
def check_82cd2ca53bbc_18 : Rule := ⟨.time, "从事畜禽养殖和畜禽养殖废弃物处理活动，", "及时", "对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运、处置"⟩
theorem rule_82cd2ca53bbc_18 (e : Evidence) :
    review check_82cd2ca53bbc_18 e = .complete ↔ fulfilled check_82cd2ca53bbc_18 e :=
  complete_iff check_82cd2ca53bbc_18 e
example : tests check_82cd2ca53bbc_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第五十四条（节选）　市、县和乡、镇人民政府应当每年向本级人民代表大会常务委员会或者乡、镇人民代表大会报告本年度的城乡规划实施情况，
逐年办理
-/
def check_f83da281729f_54 : Rule := ⟨.period, "市、县和乡、镇人民政府", "每年", "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告本年度的城乡规划实施情况"⟩
theorem rule_f83da281729f_54 (e : Evidence) :
    review check_f83da281729f_54 e = .complete ↔ fulfilled check_f83da281729f_54 e :=
  complete_iff check_f83da281729f_54 e
example : tests check_f83da281729f_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第二十四条（节选）　车站、商场、宾馆、饭店、旅游景区等公共场所及社会窗口服务单位的厕所应当免费对外开放。
免费办理
-/
def check_1f9db7944e8a_24 : Rule := ⟨.free, "车站、商场、宾馆、饭店、旅游景区等公共场所及社会窗口服务单位的厕所", "免费", "对外开放"⟩
theorem rule_1f9db7944e8a_24 (e : Evidence) :
    review check_1f9db7944e8a_24 e = .complete ↔ fulfilled check_1f9db7944e8a_24 e :=
  complete_iff check_1f9db7944e8a_24 e
example : tests check_1f9db7944e8a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第九条（节选）　民政、市场监督管理、城市管理综合执法、林业和草原、公安、消防救援、生态环境等有关部门应当及时进行处理，
及时办理
-/
def check_c876273e193c_9 : Rule := ⟨.time, "民政、市场监督管理、城市管理综合执法、林业和草原、公安、消防救援、生态环境等有关部门", "及时", "进行处理"⟩
theorem rule_c876273e193c_9 (e : Evidence) :
    review check_c876273e193c_9 e = .complete ↔ fulfilled check_c876273e193c_9 e :=
  complete_iff check_c876273e193c_9 e
example : tests check_c876273e193c_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第二十五条（节选）　生态环境行政主管部门应当会同水行政主管部门开展入河排污口排查，
会同办理
-/
def check_b1c99735ff53_25 : Rule := ⟨.joint, "生态环境行政主管部门", "会同水行政主管部门", "开展入河排污口排查"⟩
theorem rule_b1c99735ff53_25 (e : Evidence) :
    review check_b1c99735ff53_25 e = .complete ↔ fulfilled check_b1c99735ff53_25 e :=
  complete_iff check_b1c99735ff53_25 e
example : tests check_b1c99735ff53_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
