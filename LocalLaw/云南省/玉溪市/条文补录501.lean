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

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第十条（节选）　立法规划草案和年度立法计划草案在通过前，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
阶段义务
-/
def check_9585e9b28bbf_10 : Clause := .duty "立法规划草案和年度立法计划草案在通过前" "" "报送省人民代表大会及其常务委员会有关委员会征求意见"
theorem rule_9585e9b28bbf_10 (f : Key → Fact) :
    evaluate check_9585e9b28bbf_10 f = .opposed ↔ Opposed check_9585e9b28bbf_10 f :=
  opposed_iff _ _
example : probes check_9585e9b28bbf_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第三十二条（节选）　常务委员会会议第一次审议地方性法规案后，有关委员会应当研究并整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_9585e9b28bbf_32 : Clause := .duty "常务委员会会议第一次审议地方性法规案后" "有关委员会" "研究并整理常务委员会组成人员的审议意见"
theorem rule_9585e9b28bbf_32 (f : Key → Fact) :
    evaluate check_9585e9b28bbf_32 f = .opposed ↔ Opposed check_9585e9b28bbf_32 f :=
  opposed_iff _ _
example : probes check_9585e9b28bbf_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十一条（节选）　确定更新区域时，应当优先考虑存在安全隐患、居住环境差、市政基础设施和公共服务设施薄弱、历史风貌整体提升需求强烈以及现有土地用途、建筑物使用功能、产业结构不适应经济社会发展等情况的区域。
阶段义务
-/
def check_bf961083adc0_11 : Clause := .duty "确定更新区域时" "" "优先考虑存在安全隐患、居住环境差、市政基础设施和公共服务设施薄弱、历史风貌整体提升需求强烈以及现有土地用途、建筑物使用功能、产业结构不适应经济社会发展等情况的区域"
theorem rule_bf961083adc0_11 (f : Key → Fact) :
    evaluate check_bf961083adc0_11 f = .opposed ↔ Opposed check_bf961083adc0_11 f :=
  opposed_iff _ _
example : probes check_bf961083adc0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第四十一条（节选）　森林火灾扑灭后，森林、林木、林地经营单位和个人应当按照森林防火主管部门的要求及时恢复火烧迹地的森林植被。
阶段义务
-/
def check_0fb1064fbee3_41 : Clause := .duty "森林火灾扑灭后" "森林、林木、林地经营单位和个人" "按照森林防火主管部门的要求及时恢复火烧迹地的森林植被"
theorem rule_0fb1064fbee3_41 (f : Key → Fact) :
    evaluate check_0fb1064fbee3_41 f = .opposed ↔ Opposed check_0fb1064fbee3_41 f :=
  opposed_iff _ _
example : probes check_0fb1064fbee3_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第十二条（节选）　保护区划定后，不得擅自调整。
阶段禁止
-/
def check_db6e3f0fe175_12 : Clause := .ban "保护区划定后" "" "擅自调整"
theorem rule_db6e3f0fe175_12 (f : Key → Fact) :
    evaluate check_db6e3f0fe175_12 f = .opposed ↔ Opposed check_db6e3f0fe175_12 f :=
  opposed_iff _ _
example : probes check_db6e3f0fe175_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
