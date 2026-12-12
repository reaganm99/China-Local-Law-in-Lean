import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第三十条（节选）　管理专利工作的部门应当加强对专利服务机构的指导和监管，
加强工作
-/
def check_6ee21cddb671_30 : Rule := ⟨"管理专利工作的部门", .strengthen, "对专利服务机构的指导和监管"⟩
theorem rule_6ee21cddb671_30 (e : Evidence) :
    review check_6ee21cddb671_30 e = .missing ↔ gap check_6ee21cddb671_30 e :=
  gap_iff check_6ee21cddb671_30 e
example : tests check_6ee21cddb671_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第五十条（节选）　市、区（县）人民政府应当加强节约用水管理，
加强工作
-/
def check_1483ca679844_50 : Rule := ⟨"市、区（县）人民政府", .strengthen, "节约用水管理"⟩
theorem rule_1483ca679844_50 (e : Evidence) :
    review check_1483ca679844_50 e = .missing ↔ gap check_1483ca679844_50 e :=
  gap_iff check_1483ca679844_50 e
example : tests check_1483ca679844_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第六条（节选）　市、区（县）人民政府以及市容环境卫生、文化广电、教育、卫生健康等部门应当加强市容环境卫生法律、法规和科学知识的宣传教育，
加强工作
-/
def check_e05c9160648f_6 : Rule := ⟨"市、区（县）人民政府以及市容环境卫生、文化广电、教育、卫生健康等部门", .strengthen, "市容环境卫生法律、法规和科学知识的宣传教育"⟩
theorem rule_e05c9160648f_6 (e : Evidence) :
    review check_e05c9160648f_6 e = .missing ↔ gap check_e05c9160648f_6 e :=
  gap_iff check_e05c9160648f_6 e
example : tests check_e05c9160648f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第二十条（节选）　潮汕菜特色品牌经营者应当加强对潮汕菜特色品牌的管理，
加强工作
-/
def check_ec445cf7a004_20 : Rule := ⟨"潮汕菜特色品牌经营者", .strengthen, "对潮汕菜特色品牌的管理"⟩
theorem rule_ec445cf7a004_20 (e : Evidence) :
    review check_ec445cf7a004_20 e = .missing ↔ gap check_ec445cf7a004_20 e :=
  gap_iff check_ec445cf7a004_20 e
example : tests check_ec445cf7a004_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第三条（节选）　市、区（县）人民政府应当加强对本行政区域内爱国卫生工作的领导，
加强工作
-/
def check_35bcfddca7e8_3 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对本行政区域内爱国卫生工作的领导"⟩
theorem rule_35bcfddca7e8_3 (e : Evidence) :
    review check_35bcfddca7e8_3 e = .missing ↔ gap check_35bcfddca7e8_3 e :=
  gap_iff check_35bcfddca7e8_3 e
example : tests check_35bcfddca7e8_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第五条（节选）　市、区（县）爱卫机构应当加强信息化建设，
加强工作
-/
def check_35bcfddca7e8_5 : Rule := ⟨"市、区（县）爱卫机构", .strengthen, "信息化建设"⟩
theorem rule_35bcfddca7e8_5 (e : Evidence) :
    review check_35bcfddca7e8_5 e = .missing ↔ gap check_35bcfddca7e8_5 e :=
  gap_iff check_35bcfddca7e8_5 e
example : tests check_35bcfddca7e8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第十五条（节选）　区（县）爱卫机构应当组织镇人民政府（街道办事处）和有关部门每月至少开展一次以清除卫生死角和病媒生物孳生地为主要内容的统一行动，
组织活动
-/
def check_35bcfddca7e8_15 : Rule := ⟨"区（县）爱卫机构", .organize, "镇人民政府（街道办事处）和有关部门每月至少开展一次以清除卫生死角和病媒生物孳生地为主要内容的统一行动"⟩
theorem rule_35bcfddca7e8_15 (e : Evidence) :
    review check_35bcfddca7e8_15 e = .missing ↔ gap check_35bcfddca7e8_15 e :=
  gap_iff check_35bcfddca7e8_15 e
example : tests check_35bcfddca7e8_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第十八条（节选）　市、区（县）爱卫机构应当组织开展健康城镇创建工作，
组织开展活动
-/
def check_35bcfddca7e8_18 : Rule := ⟨"市、区（县）爱卫机构", .organizeConduct, "健康城镇创建工作"⟩
theorem rule_35bcfddca7e8_18 (e : Evidence) :
    review check_35bcfddca7e8_18 e = .missing ↔ gap check_35bcfddca7e8_18 e :=
  gap_iff check_35bcfddca7e8_18 e
example : tests check_35bcfddca7e8_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
