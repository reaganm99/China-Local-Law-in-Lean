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

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第二十条（节选）　中小学校、幼儿园布局专项规划预留的中小学校、幼儿园建设用地周边住宅项目进行开发建设时，县（区）人民政府应当同步启动中小学校、幼儿园建设。
阶段义务
-/
def check_582952536ed1_20 : Clause := .duty "中小学校、幼儿园布局专项规划预留的中小学校、幼儿园建设用地周边住宅项目进行开发建设时" "县（区）人民政府" "同步启动中小学校、幼儿园建设"
theorem rule_582952536ed1_20 (f : Key → Fact) :
    evaluate check_582952536ed1_20 f = .opposed ↔ Opposed check_582952536ed1_20 f :=
  opposed_iff _ _
example : probes check_582952536ed1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第三十条（节选）　配套建设幼儿园的住宅建设项目竣工验收时，验收组织单位应当通知教育主管部门参加。
阶段义务
-/
def check_582952536ed1_30 : Clause := .duty "配套建设幼儿园的住宅建设项目竣工验收时" "验收组织单位" "通知教育主管部门参加"
theorem rule_582952536ed1_30 (f : Key → Fact) :
    evaluate check_582952536ed1_30 f = .opposed ↔ Opposed check_582952536ed1_30 f :=
  opposed_iff _ _
example : probes check_582952536ed1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第七条（节选）　在组织编制城市、镇总体规划和控制性详细规划时，应当同步开展城市设计。
阶段义务
-/
def check_a828623c4362_7 : Clause := .duty "在组织编制城市、镇总体规划和控制性详细规划时" "" "同步开展城市设计"
theorem rule_a828623c4362_7 (f : Key → Fact) :
    evaluate check_a828623c4362_7 f = .opposed ↔ Opposed check_a828623c4362_7 f :=
  opposed_iff _ _
example : probes check_a828623c4362_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第四十八条（节选）　在建设工程规划核实合格前，应当保持规划批后公示牌及其内容的完整。
阶段义务
-/
def check_a828623c4362_48 : Clause := .duty "在建设工程规划核实合格前" "" "保持规划批后公示牌及其内容的完整"
theorem rule_a828623c4362_48 (f : Key → Fact) :
    evaluate check_a828623c4362_48 f = .opposed ↔ Opposed check_a828623c4362_48 f :=
  opposed_iff _ _
example : probes check_a828623c4362_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五十二条（节选）　对违法建筑查处终结前，城乡规划主管部门应当暂停办理该建筑的建设工程规划许可手续。
阶段义务
-/
def check_a828623c4362_52 : Clause := .duty "对违法建筑查处终结前" "城乡规划主管部门" "暂停办理该建筑的建设工程规划许可手续"
theorem rule_a828623c4362_52 (f : Key → Fact) :
    evaluate check_a828623c4362_52 f = .opposed ↔ Opposed check_a828623c4362_52 f :=
  opposed_iff _ _
example : probes check_a828623c4362_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第八条（节选）　有关部门在编制详细规划时，应当将依法批准的公共交通专项规划中确定的城市公共汽电车客运停车场、首末站、换乘枢纽站等设施用地纳入详细规划。
阶段义务
-/
def check_897f0c3823e0_8 : Clause := .duty "有关部门在编制详细规划时" "" "将依法批准的公共交通专项规划中确定的城市公共汽电车客运停车场、首末站、换乘枢纽站等设施用地纳入详细规划"
theorem rule_897f0c3823e0_8 (f : Key → Fact) :
    evaluate check_897f0c3823e0_8 f = .opposed ↔ Opposed check_897f0c3823e0_8 f :=
  opposed_iff _ _
example : probes check_897f0c3823e0_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二十五条（节选）　未经批准，不得张挂、张贴宣传品。
批准或同意等前提
-/
def check_b10c271d7b12_25 : Clause := .ban "未经批准" "" "张挂、张贴宣传品"
theorem rule_b10c271d7b12_25 (f : Key → Fact) :
    evaluate check_b10c271d7b12_25 f = .opposed ↔ Opposed check_b10c271d7b12_25 f :=
  opposed_iff _ _
example : probes check_b10c271d7b12_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二十九条（节选）　在进行新区开发、旧城改造以及构建大型公共建筑时，应当按照城市市容和环境卫生专项规划及设置标准配套建设公共厕所和生活垃圾分类收集运输等各类环境卫生设施。
阶段义务
-/
def check_b10c271d7b12_29 : Clause := .duty "在进行新区开发、旧城改造以及构建大型公共建筑时" "" "按照城市市容和环境卫生专项规划及设置标准配套建设公共厕所和生活垃圾分类收集运输等各类环境卫生设施"
theorem rule_b10c271d7b12_29 (f : Key → Fact) :
    evaluate check_b10c271d7b12_29 f = .opposed ↔ Opposed check_b10c271d7b12_29 f :=
  opposed_iff _ _
example : probes check_b10c271d7b12_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第九条（节选）　城市绿地系统规划批准后，任何单位和个人不得擅自调整。
阶段禁止
-/
def check_669c880f94e6_9 : Clause := .ban "城市绿地系统规划批准后" "任何单位和个人" "擅自调整"
theorem rule_669c880f94e6_9 (f : Key → Fact) :
    evaluate check_669c880f94e6_9 f = .opposed ↔ Opposed check_669c880f94e6_9 f :=
  opposed_iff _ _
example : probes check_669c880f94e6_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第二十五条（节选）　重污染天气的预警解除后，市、县人民政府应当及时发布公告。
阶段义务
-/
def check_da13e6aa35ea_25 : Clause := .duty "重污染天气的预警解除后" "市、县人民政府" "及时发布公告"
theorem rule_da13e6aa35ea_25 (f : Key → Fact) :
    evaluate check_da13e6aa35ea_25 f = .opposed ↔ Opposed check_da13e6aa35ea_25 f :=
  opposed_iff _ _
example : probes check_da13e6aa35ea_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第二十四条（节选）　在评选和奖励文明创建先进时，应当将文明行为表现情况纳入评选标准。
阶段义务
-/
def check_85561b286fe0_24 : Clause := .duty "在评选和奖励文明创建先进时" "" "将文明行为表现情况纳入评选标准"
theorem rule_85561b286fe0_24 (f : Key → Fact) :
    evaluate check_85561b286fe0_24 f = .opposed ↔ Opposed check_85561b286fe0_24 f :=
  opposed_iff _ _
example : probes check_85561b286fe0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第二十一条（节选）　未经批准，不得在风景区内摆摊设点。
批准或同意等前提
-/
def check_0db1a9cfba58_21 : Clause := .ban "未经批准" "" "在风景区内摆摊设点"
theorem rule_0db1a9cfba58_21 (f : Key → Fact) :
    evaluate check_0db1a9cfba58_21 f = .opposed ↔ Opposed check_0db1a9cfba58_21 f :=
  opposed_iff _ _
example : probes check_0db1a9cfba58_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第十九条（节选）　未经许可，任何单位和个人不得从事河道采砂活动。
批准或同意等前提
-/
def check_dca7a61bd553_19 : Clause := .ban "未经许可" "任何单位和个人" "从事河道采砂活动"
theorem rule_dca7a61bd553_19 (f : Key → Fact) :
    evaluate check_dca7a61bd553_19 f = .opposed ↔ Opposed check_dca7a61bd553_19 f :=
  opposed_iff _ _
example : probes check_dca7a61bd553_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第十九条（节选）　前期物业服务合同签订后、房屋交付使用前，建设单位应当向物业服务人和物业所在地的街道办事处、乡镇人民政府移交物业档案。
阶段义务
-/
def check_4a578a5cf8b0_19 : Clause := .duty "前期物业服务合同签订后、房屋交付使用前" "建设单位" "向物业服务人和物业所在地的街道办事处、乡镇人民政府移交物业档案"
theorem rule_4a578a5cf8b0_19 (f : Key → Fact) :
    evaluate check_4a578a5cf8b0_19 f = .opposed ↔ Opposed check_4a578a5cf8b0_19 f :=
  opposed_iff _ _
example : probes check_4a578a5cf8b0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
