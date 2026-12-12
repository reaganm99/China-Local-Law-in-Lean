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

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第十六条（节选）　越城区人民政府收到建议后，应当组织区文物行政主管等部门及时进行勘验并在七日内提出处理意见。
阶段义务
-/
def check_d94837381a7b_16 : Clause := .duty "越城区人民政府收到建议后" "" "组织区文物行政主管等部门及时进行勘验并在七日内提出处理意见"
theorem rule_d94837381a7b_16 (f : Key → Fact) :
    evaluate check_d94837381a7b_16 f = .opposed ↔ Opposed check_d94837381a7b_16 f :=
  opposed_iff _ _
example : probes check_d94837381a7b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第十四条（节选）　市、县（市、区）人民政府以及有关部门在组织编制国土空间总体规划、详细规划以及文物保护、文化旅游、历史文化名城名镇名村、生态环境保护等专项规划时，应当体现名人文化资源保护利用的需要。
阶段义务
-/
def check_2a953d9968cd_14 : Clause := .duty "市、县（市、区）人民政府以及有关部门在组织编制国土空间总体规划、详细规划以及文物保护、文化旅游、历史文化名城名镇名村、生态环境保护等专项规划时" "" "体现名人文化资源保护利用的需要"
theorem rule_2a953d9968cd_14 (f : Key → Fact) :
    evaluate check_2a953d9968cd_14 f = .opposed ↔ Opposed check_2a953d9968cd_14 f :=
  opposed_iff _ _
example : probes check_2a953d9968cd_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第三十条（节选）　名人文化资源保护利用有关部门接到投诉、举报后，应当依法及时处理。
阶段义务
-/
def check_2a953d9968cd_30 : Clause := .duty "名人文化资源保护利用有关部门接到投诉、举报后" "" "依法及时处理"
theorem rule_2a953d9968cd_30 (f : Key → Fact) :
    evaluate check_2a953d9968cd_30 f = .opposed ↔ Opposed check_2a953d9968cd_30 f :=
  opposed_iff _ _
example : probes check_2a953d9968cd_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第十六条（节选）　城市轨道交通建设工程完工后，应当按照国家有关规定进行验收、试运行和初期运营。
阶段义务
-/
def check_1cd8e404c84f_16 : Clause := .duty "城市轨道交通建设工程完工后" "" "按照国家有关规定进行验收、试运行和初期运营"
theorem rule_1cd8e404c84f_16 (f : Key → Fact) :
    evaluate check_1cd8e404c84f_16 f = .opposed ↔ Opposed check_1cd8e404c84f_16 f :=
  opposed_iff _ _
example : probes check_1cd8e404c84f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第十五条（节选）　大运河世界文化遗产核心区、缓冲区内的地块在土地收储或者国有建设用地使用权出让、划拨之前，自然资源和规划部门应当通知文物主管部门对该地块文物情况进行调查。
阶段义务
-/
def check_635aa00eeb3c_15 : Clause := .duty "大运河世界文化遗产核心区、缓冲区内的地块在土地收储或者国有建设用地使用权出让、划拨之前" "自然资源和规划部门" "通知文物主管部门对该地块文物情况进行调查"
theorem rule_635aa00eeb3c_15 (f : Key → Fact) :
    evaluate check_635aa00eeb3c_15 f = .opposed ↔ Opposed check_635aa00eeb3c_15 f :=
  opposed_iff _ _
example : probes check_635aa00eeb3c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第十二条（节选）　村庄规划经依法批准公布后，不得擅自修改。
阶段禁止
-/
def check_bdb1d17e94fa_12 : Clause := .ban "村庄规划经依法批准公布后" "" "擅自修改"
theorem rule_bdb1d17e94fa_12 (f : Key → Fact) :
    evaluate check_bdb1d17e94fa_12 f = .opposed ↔ Opposed check_bdb1d17e94fa_12 f :=
  opposed_iff _ _
example : probes check_bdb1d17e94fa_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第十一条（节选）　发展和改革行政主管部门在对年取水量五万立方米以上的建设项目依法进行初步设计审查时，应当将节水设施的建设内容列入项目审查内容。
阶段义务
-/
def check_28af1bb4ab61_11 : Clause := .duty "发展和改革行政主管部门在对年取水量五万立方米以上的建设项目依法进行初步设计审查时" "" "将节水设施的建设内容列入项目审查内容"
theorem rule_28af1bb4ab61_11 (f : Key → Fact) :
    evaluate check_28af1bb4ab61_11 f = .opposed ↔ Opposed check_28af1bb4ab61_11 f :=
  opposed_iff _ _
example : probes check_28af1bb4ab61_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第二十七条（节选）　在承接查验过程中，建设单位和物业服务人不得有恶意串通、弄虚作假等共同侵害业主利益的行为。
阶段禁止
-/
def check_c234ef54cf3c_27 : Clause := .ban "在承接查验过程中" "建设单位和物业服务人" "有恶意串通、弄虚作假等共同侵害业主利益的行为"
theorem rule_c234ef54cf3c_27 (f : Key → Fact) :
    evaluate check_c234ef54cf3c_27 f = .opposed ↔ Opposed check_c234ef54cf3c_27 f :=
  opposed_iff _ _
example : probes check_c234ef54cf3c_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
