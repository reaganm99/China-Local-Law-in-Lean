import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第十三条（节选）　设定行政许可、行政强制、行政处罚等涉及社会公众切身利益内容的，应当通过论证会、听证会等方式公开听取意见。
条件义务
-/
def check_0230585ca992_13 : Clause := .duty "设定行政许可、行政强制、行政处罚等涉及社会公众切身利益内容的" "" "通过论证会、听证会等方式公开听取意见"
theorem rule_0230585ca992_13 (f : Key → Fact) :
    evaluate check_0230585ca992_13 f = .opposed ↔ Opposed check_0230585ca992_13 f :=
  opposed_iff _ _
example : probes check_0230585ca992_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_0230585ca992_19 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_0230585ca992_19 (f : Key → Fact) :
    evaluate check_0230585ca992_19 f = .opposed ↔ Opposed check_0230585ca992_19 f :=
  opposed_iff _ _
example : probes check_0230585ca992_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_0230585ca992_54 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_0230585ca992_54 (f : Key → Fact) :
    evaluate check_0230585ca992_54 f = .opposed ↔ Opposed check_0230585ca992_54 f :=
  opposed_iff _ _
example : probes check_0230585ca992_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第十二条（节选）　建筑物使用性质依法改变的，应当按照改变后的使用性质对应的标准配建停车场（库）。
条件义务
-/
def check_7678dc79ca7b_12 : Clause := .duty "建筑物使用性质依法改变的" "" "按照改变后的使用性质对应的标准配建停车场（库）"
theorem rule_7678dc79ca7b_12 (f : Key → Fact) :
    evaluate check_7678dc79ca7b_12 f = .opposed ↔ Opposed check_7678dc79ca7b_12 f :=
  opposed_iff _ _
example : probes check_7678dc79ca7b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第十三条（节选）　对于改造新能源专用充电停车泊位、充电设施的，发展改革、自然资源、住房城乡建设、消防救援、供电等部门应当依据职责加强服务。
条件义务
-/
def check_7678dc79ca7b_13 : Clause := .duty "对于改造新能源专用充电停车泊位、充电设施的" "发展改革、自然资源、住房城乡建设、消防救援、供电等部门" "依据职责加强服务"
theorem rule_7678dc79ca7b_13 (f : Key → Fact) :
    evaluate check_7678dc79ca7b_13 f = .opposed ↔ Opposed check_7678dc79ca7b_13 f :=
  opposed_iff _ _
example : probes check_7678dc79ca7b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第二十八条（节选）　未划设停放区域的，不得妨碍其他车辆和行人通行。
条件禁止
-/
def check_7678dc79ca7b_28 : Clause := .ban "未划设停放区域的" "" "妨碍其他车辆和行人通行"
theorem rule_7678dc79ca7b_28 (f : Key → Fact) :
    evaluate check_7678dc79ca7b_28 f = .opposed ↔ Opposed check_7678dc79ca7b_28 f :=
  opposed_iff _ _
example : probes check_7678dc79ca7b_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第十四条（节选）　登记的犬只繁殖幼犬的，应当自幼犬出生之日起三个月内自行处置。
条件义务
-/
def check_cd3283d9c163_14 : Clause := .duty "登记的犬只繁殖幼犬的" "" "自幼犬出生之日起三个月内自行处置"
theorem rule_cd3283d9c163_14 (f : Key → Fact) :
    evaluate check_cd3283d9c163_14 f = .opposed ↔ Opposed check_cd3283d9c163_14 f :=
  opposed_iff _ _
example : probes check_cd3283d9c163_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第二十三条（节选）　城市公园管理机构应当合理规定娱乐、健身等活动的区域、时段、音量，并在园内显著位置和娱乐健身主要活动区域设置告示牌。
并列义务
-/
def check_216f9cbd1eb5_23 : Clause := .both "城市公园管理机构" "合理规定娱乐、健身等活动的区域、时段、音量" "在园内显著位置和娱乐健身主要活动区域设置告示牌"
theorem rule_216f9cbd1eb5_23 (f : Key → Fact) :
    evaluate check_216f9cbd1eb5_23 f = .opposed ↔ Opposed check_216f9cbd1eb5_23 f :=
  opposed_iff _ _
example : probes check_216f9cbd1eb5_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第十六条（节选）　准予延续经营的，县（区）城市管理主管部门应当向餐厨垃圾收运和处置单位重新核发特许经营许可证。
条件义务
-/
def check_abb49b143a3f_16 : Clause := .duty "准予延续经营的" "县（区）城市管理主管部门" "向餐厨垃圾收运和处置单位重新核发特许经营许可证"
theorem rule_abb49b143a3f_16 (f : Key → Fact) :
    evaluate check_abb49b143a3f_16 f = .opposed ↔ Opposed check_abb49b143a3f_16 f :=
  opposed_iff _ _
example : probes check_abb49b143a3f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第八条（节选）　市容和环境卫生管理部门应当加强市容和环境卫生法律、法规的宣传，并严格执行市容和环境卫生法律、法规。
并列义务
-/
def check_049b5ff1637b_8 : Clause := .both "市容和环境卫生管理部门" "加强市容和环境卫生法律、法规的宣传" "严格执行市容和环境卫生法律、法规"
theorem rule_049b5ff1637b_8 (f : Key → Fact) :
    evaluate check_049b5ff1637b_8 f = .opposed ↔ Opposed check_049b5ff1637b_8 f :=
  opposed_iff _ _
example : probes check_049b5ff1637b_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第三十三条（节选）　建筑物和其他设施的所有人、管理人设置门头店牌的，应当符合规划内容要求、容貌标准。
条件义务
-/
def check_049b5ff1637b_33 : Clause := .duty "建筑物和其他设施的所有人、管理人设置门头店牌的" "" "符合规划内容要求、容貌标准"
theorem rule_049b5ff1637b_33 (f : Key → Fact) :
    evaluate check_049b5ff1637b_33 f = .opposed ↔ Opposed check_049b5ff1637b_33 f :=
  opposed_iff _ _
example : probes check_049b5ff1637b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第六条（节选）　经批准的湿地保护规划确需调整的，应当按照原批准程序办理。
条件义务
-/
def check_01a1ca8ec1fb_6 : Clause := .duty "经批准的湿地保护规划确需调整的" "" "按照原批准程序办理"
theorem rule_01a1ca8ec1fb_6 (f : Key → Fact) :
    evaluate check_01a1ca8ec1fb_6 f = .opposed ↔ Opposed check_01a1ca8ec1fb_6 f :=
  opposed_iff _ _
example : probes check_01a1ca8ec1fb_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第三十九条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_e18d872fbe8c_39 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_e18d872fbe8c_39 (f : Key → Fact) :
    evaluate check_e18d872fbe8c_39 f = .opposed ↔ Opposed check_e18d872fbe8c_39 f :=
  opposed_iff _ _
example : probes check_e18d872fbe8c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第五十二条（节选）　专项维修资金余额不足首期筹集金额百分之三十的，业主委员会应当及时通知、督促业主续交专项维修资金。
条件义务
-/
def check_e18d872fbe8c_52 : Clause := .duty "专项维修资金余额不足首期筹集金额百分之三十的" "业主委员会" "及时通知、督促业主续交专项维修资金"
theorem rule_e18d872fbe8c_52 (f : Key → Fact) :
    evaluate check_e18d872fbe8c_52 f = .opposed ↔ Opposed check_e18d872fbe8c_52 f :=
  opposed_iff _ _
example : probes check_e18d872fbe8c_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第十七条（节选）　因重大旱情造成水量不能满足在饮用水水源保护区内取水需要的，应当优先保证生活用水取水。
条件义务
-/
def check_ee218804171f_17 : Clause := .duty "因重大旱情造成水量不能满足在饮用水水源保护区内取水需要的" "" "优先保证生活用水取水"
theorem rule_ee218804171f_17 (f : Key → Fact) :
    evaluate check_ee218804171f_17 f = .opposed ↔ Opposed check_ee218804171f_17 f :=
  opposed_iff _ _
example : probes check_ee218804171f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第十九条（节选）　饮用水水源保护区水质影响居民用水安全的，应当实施水质提标改造或勘建新的水源保护区。
条件义务
-/
def check_ee218804171f_19 : Clause := .duty "饮用水水源保护区水质影响居民用水安全的" "" "实施水质提标改造或勘建新的水源保护区"
theorem rule_ee218804171f_19 (f : Key → Fact) :
    evaluate check_ee218804171f_19 f = .opposed ↔ Opposed check_ee218804171f_19 f :=
  opposed_iff _ _
example : probes check_ee218804171f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
