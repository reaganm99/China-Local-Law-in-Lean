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

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第三十四条（节选）　对有关的专门委员会的重要意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_d40e41838301_34 : Clause := .duty "对有关的专门委员会的重要意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_d40e41838301_34 (f : Key → Fact) :
    evaluate check_d40e41838301_34 f = .opposed ↔ Opposed check_d40e41838301_34 f :=
  opposed_iff _ _
example : probes check_d40e41838301_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第六十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_d40e41838301_63 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_d40e41838301_63 (f : Key → Fact) :
    evaluate check_d40e41838301_63 f = .opposed ↔ Opposed check_d40e41838301_63 f :=
  opposed_iff _ _
example : probes check_d40e41838301_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第十九条（节选）　灌区管理单位和其他供水经营服务组织应当严格执行国家、自治区和市水价政策，并通过供水经营服务组织门户网站、经营场所设立公示牌等方式向社会公开水价。
并列义务
-/
def check_9230279037de_19 : Clause := .both "灌区管理单位和其他供水经营服务组织" "严格执行国家、自治区和市水价政策" "通过供水经营服务组织门户网站、经营场所设立公示牌等方式向社会公开水价"
theorem rule_9230279037de_19 (f : Key → Fact) :
    evaluate check_9230279037de_19 f = .opposed ↔ Opposed check_9230279037de_19 f :=
  opposed_iff _ _
example : probes check_9230279037de_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第二十一条（节选）　逾期不交纳水费的，应当依法承担相应责任。
条件义务
-/
def check_9230279037de_21 : Clause := .duty "逾期不交纳水费的" "" "依法承担相应责任"
theorem rule_9230279037de_21 (f : Key → Fact) :
    evaluate check_9230279037de_21 f = .opposed ↔ Opposed check_9230279037de_21 f :=
  opposed_iff _ _
example : probes check_9230279037de_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第十六条（节选）　从事犬只经营活动的，应当采取有效措施预防和制止犬只扰民或者破坏公共场所环境卫生。
条件义务
-/
def check_dd0c30e2b8cb_16 : Clause := .duty "从事犬只经营活动的" "" "采取有效措施预防和制止犬只扰民或者破坏公共场所环境卫生"
theorem rule_dd0c30e2b8cb_16 (f : Key → Fact) :
    evaluate check_dd0c30e2b8cb_16 f = .opposed ↔ Opposed check_dd0c30e2b8cb_16 f :=
  opposed_iff _ _
example : probes check_dd0c30e2b8cb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第二十八条（节选）　餐饮服务以及其他企业、机关、院校等单位的食堂、餐厅经营者应当单独收集、存放本单位产生的餐厨垃圾，并交环境卫生专业单位进行运送、无害化处理。
并列义务
-/
def check_08783636acd4_28 : Clause := .both "餐饮服务以及其他企业、机关、院校等单位的食堂、餐厅经营者" "单独收集、存放本单位产生的餐厨垃圾" "交环境卫生专业单位进行运送、无害化处理"
theorem rule_08783636acd4_28 (f : Key → Fact) :
    evaluate check_08783636acd4_28 f = .opposed ↔ Opposed check_08783636acd4_28 f :=
  opposed_iff _ _
example : probes check_08783636acd4_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第十三条（节选）　利用阴山岩画及其遗存地作为旅游景点、景区进行旅游经营的，应当遵守相关法律法规。
条件义务
-/
def check_fdd9be111385_13 : Clause := .duty "利用阴山岩画及其遗存地作为旅游景点、景区进行旅游经营的" "" "遵守相关法律法规"
theorem rule_fdd9be111385_13 (f : Key → Fact) :
    evaluate check_fdd9be111385_13 f = .opposed ↔ Opposed check_fdd9be111385_13 f :=
  opposed_iff _ _
example : probes check_fdd9be111385_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
