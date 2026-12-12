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

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第十五条（节选）　确需改变的，应当经自然资源和规划部门批准。
条件义务
-/
def check_c5a06f06bd49_15 : Clause := .duty "确需改变的" "" "经自然资源和规划部门批准"
theorem rule_c5a06f06bd49_15 (f : Key → Fact) :
    evaluate check_c5a06f06bd49_15 f = .opposed ↔ Opposed check_c5a06f06bd49_15 f :=
  opposed_iff _ _
example : probes check_c5a06f06bd49_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第三十一条（节选）　市人民代表大会有关专门委员会或者常务委员会工作机构组织起草地方性法规草案的，市人民政府有关部门应当参与、配合。
条件义务
-/
def check_463c8cd5aa99_31 : Clause := .duty "市人民代表大会有关专门委员会或者常务委员会工作机构组织起草地方性法规草案的" "市人民政府有关部门" "参与、配合"
theorem rule_463c8cd5aa99_31 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_31 f = .opposed ↔ Opposed check_463c8cd5aa99_31 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第三十六条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_463c8cd5aa99_36 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_463c8cd5aa99_36 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_36 f = .opposed ↔ Opposed check_463c8cd5aa99_36 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第四十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会报告或者向提案人说明。
条件义务
-/
def check_463c8cd5aa99_47 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会报告或者向提案人说明"
theorem rule_463c8cd5aa99_47 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_47 f = .opposed ↔ Opposed check_463c8cd5aa99_47 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十六条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_463c8cd5aa99_56 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_463c8cd5aa99_56 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_56 f = .opposed ↔ Opposed check_463c8cd5aa99_56 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七十一条（节选）　作出修改地方性法规决定的，应当同时公布修改后的地方性法规文本。
条件义务
-/
def check_463c8cd5aa99_71 : Clause := .duty "作出修改地方性法规决定的" "" "同时公布修改后的地方性法规文本"
theorem rule_463c8cd5aa99_71 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_71 f = .opposed ↔ Opposed check_463c8cd5aa99_71 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七十四条（节选）　有关国家机关未能在期限内制定具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_463c8cd5aa99_74 : Clause := .duty "有关国家机关未能在期限内制定具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_463c8cd5aa99_74 (f : Key → Fact) :
    evaluate check_463c8cd5aa99_74 f = .opposed ↔ Opposed check_463c8cd5aa99_74 f :=
  opposed_iff _ _
example : probes check_463c8cd5aa99_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门应当及时向社会公布行政许可事项清单，并进行动态调整。
并列义务
-/
def check_e2b28ad575cd_30 : Clause := .both "市、县（区）人民政府及其有关部门" "及时向社会公布行政许可事项清单" "进行动态调整"
theorem rule_e2b28ad575cd_30 (f : Key → Fact) :
    evaluate check_e2b28ad575cd_30 f = .opposed ↔ Opposed check_e2b28ad575cd_30 f :=
  opposed_iff _ _
example : probes check_e2b28ad575cd_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十八条（节选）　市、县（区）人民政府及其有关部门应当定期对其制定的涉企惠企政策执行情况进行评估，并根据评估结果及时调整政策、改进工作。
并列义务
-/
def check_e2b28ad575cd_38 : Clause := .both "市、县（区）人民政府及其有关部门" "定期对其制定的涉企惠企政策执行情况进行评估" "根据评估结果及时调整政策、改进工作"
theorem rule_e2b28ad575cd_38 (f : Key → Fact) :
    evaluate check_e2b28ad575cd_38 f = .opposed ↔ Opposed check_e2b28ad575cd_38 f :=
  opposed_iff _ _
example : probes check_e2b28ad575cd_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第十二条（节选）　农贸市场未按照验收规范进行竣工验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_7783ed141a44_12 : Clause := .ban "农贸市场未按照验收规范进行竣工验收或者验收不合格的" "" "投入使用"
theorem rule_7783ed141a44_12 (f : Key → Fact) :
    evaluate check_7783ed141a44_12 f = .opposed ↔ Opposed check_7783ed141a44_12 f :=
  opposed_iff _ _
example : probes check_7783ed141a44_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第二十条（节选）　举行大型活动或者其他特殊情况需要对道路临时停车泊位进行临时调整的，公安机关交通管理部门应当提前将调整情况予以公告。
条件义务
-/
def check_be2d2b58c510_20 : Clause := .duty "举行大型活动或者其他特殊情况需要对道路临时停车泊位进行临时调整的" "公安机关交通管理部门" "提前将调整情况予以公告"
theorem rule_be2d2b58c510_20 (f : Key → Fact) :
    evaluate check_be2d2b58c510_20 f = .opposed ↔ Opposed check_be2d2b58c510_20 f :=
  opposed_iff _ _
example : probes check_be2d2b58c510_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第四条（节选）　发现存在大气污染问题的，应当及时向负有大气污染防治监督管理职责的有关部门报告。
条件义务
-/
def check_575e05332953_4 : Clause := .duty "发现存在大气污染问题的" "" "及时向负有大气污染防治监督管理职责的有关部门报告"
theorem rule_575e05332953_4 (f : Key → Fact) :
    evaluate check_575e05332953_4 f = .opposed ↔ Opposed check_575e05332953_4 f :=
  opposed_iff _ _
example : probes check_575e05332953_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二十条（节选）　原有的物流基地、物流集散中心和商品批发市场不符合环境治理要求的，市、县（区）人民政府应当依法组织逐步清理或者外迁。
条件义务
-/
def check_575e05332953_20 : Clause := .duty "原有的物流基地、物流集散中心和商品批发市场不符合环境治理要求的" "市、县（区）人民政府" "依法组织逐步清理或者外迁"
theorem rule_575e05332953_20 (f : Key → Fact) :
    evaluate check_575e05332953_20 f = .opposed ↔ Opposed check_575e05332953_20 f :=
  opposed_iff _ _
example : probes check_575e05332953_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第二十四条（节选）　生态环境部门通过现场检查监测、遥感监测、摄像拍照等方式发现在用机动车排放不合格、排放黑烟或者其他明显可视污染物的违法行为的，应当及时移送公安机关交通管理部门查处。
条件义务
-/
def check_575e05332953_24 : Clause := .duty "生态环境部门通过现场检查监测、遥感监测、摄像拍照等方式发现在用机动车排放不合格、排放黑烟或者其他明显可视污染物的违法行为的" "" "及时移送公安机关交通管理部门查处"
theorem rule_575e05332953_24 (f : Key → Fact) :
    evaluate check_575e05332953_24 f = .opposed ↔ Opposed check_575e05332953_24 f :=
  opposed_iff _ _
example : probes check_575e05332953_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第三十四条（节选）　已建成但不符合环境治理要求的，应当按照市人民政府的规定限期关闭。
条件义务
-/
def check_575e05332953_34 : Clause := .duty "已建成但不符合环境治理要求的" "" "按照市人民政府的规定限期关闭"
theorem rule_575e05332953_34 (f : Key → Fact) :
    evaluate check_575e05332953_34 f = .opposed ↔ Opposed check_575e05332953_34 f :=
  opposed_iff _ _
example : probes check_575e05332953_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第四条（节选）　县、乡级河湖长制责任单位应当支持村级河湖长开展工作，并及时处理其报告事项。
并列义务
-/
def check_5ac08cec1af6_4 : Clause := .both "县、乡级河湖长制责任单位" "支持村级河湖长开展工作" "及时处理其报告事项"
theorem rule_5ac08cec1af6_4 (f : Key → Fact) :
    evaluate check_5ac08cec1af6_4 f = .opposed ↔ Opposed check_5ac08cec1af6_4 f :=
  opposed_iff _ _
example : probes check_5ac08cec1af6_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第二十九条（节选）　物业服务人在非注册地承担物业服务项目的，应当到物业所在地住房和城乡建设主管部门和辖区公安派出所进行信息登记。
条件义务
-/
def check_8a1feecfd901_29 : Clause := .duty "物业服务人在非注册地承担物业服务项目的" "" "到物业所在地住房和城乡建设主管部门和辖区公安派出所进行信息登记"
theorem rule_8a1feecfd901_29 (f : Key → Fact) :
    evaluate check_8a1feecfd901_29 f = .opposed ↔ Opposed check_8a1feecfd901_29 f :=
  opposed_iff _ _
example : probes check_8a1feecfd901_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第三十六条（节选）　物业服务人未履行退出交接手续的，不得擅自退出物业服务区域或者停止物业服务。
条件禁止
-/
def check_8a1feecfd901_36 : Clause := .ban "物业服务人未履行退出交接手续的" "" "擅自退出物业服务区域或者停止物业服务"
theorem rule_8a1feecfd901_36 (f : Key → Fact) :
    evaluate check_8a1feecfd901_36 f = .opposed ↔ Opposed check_8a1feecfd901_36 f :=
  opposed_iff _ _
example : probes check_8a1feecfd901_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第四十六条（节选）　违法建设情形消除的，有关部门应当及时提请不动产登记机构进行变更备注。
条件义务
-/
def check_8a1feecfd901_46 : Clause := .duty "违法建设情形消除的" "有关部门" "及时提请不动产登记机构进行变更备注"
theorem rule_8a1feecfd901_46 (f : Key → Fact) :
    evaluate check_8a1feecfd901_46 f = .opposed ↔ Opposed check_8a1feecfd901_46 f :=
  opposed_iff _ _
example : probes check_8a1feecfd901_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
