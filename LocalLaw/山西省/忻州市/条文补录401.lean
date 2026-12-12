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

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第六条（节选）　市、县（市、区）人民政府应当将乡村人居环境治理工作纳入国民经济与社会发展规划，并将所需资金纳入财政预算。
并列义务
-/
def check_e42f7b6b9aee_6 : Clause := .both "市、县（市、区）人民政府" "将乡村人居环境治理工作纳入国民经济与社会发展规划" "将所需资金纳入财政预算"
theorem rule_e42f7b6b9aee_6 (f : Key → Fact) :
    evaluate check_e42f7b6b9aee_6 f = .opposed ↔ Opposed check_e42f7b6b9aee_6 f :=
  opposed_iff _ _
example : probes check_e42f7b6b9aee_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二十六条（节选）　从事科研、教学、登山、拍摄等活动确需进入非游览线路及区域的，应当服从五台山管委会旅游管理部门的管理。
条件义务
-/
def check_0862ef7bf1b2_26 : Clause := .duty "从事科研、教学、登山、拍摄等活动确需进入非游览线路及区域的" "" "服从五台山管委会旅游管理部门的管理"
theorem rule_0862ef7bf1b2_26 (f : Key → Fact) :
    evaluate check_0862ef7bf1b2_26 f = .opposed ↔ Opposed check_0862ef7bf1b2_26 f :=
  opposed_iff _ _
example : probes check_0862ef7bf1b2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第三十二条（节选）　五台山风景名胜区内使用无人机、动力伞、热气球等飞行器和空飘物进行飞行活动的，应当遵守有关法律、行政法规的规定。
条件义务
-/
def check_0862ef7bf1b2_32 : Clause := .duty "五台山风景名胜区内使用无人机、动力伞、热气球等飞行器和空飘物进行飞行活动的" "" "遵守有关法律、行政法规的规定"
theorem rule_0862ef7bf1b2_32 (f : Key → Fact) :
    evaluate check_0862ef7bf1b2_32 f = .opposed ↔ Opposed check_0862ef7bf1b2_32 f :=
  opposed_iff _ _
example : probes check_0862ef7bf1b2_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十条（节选）　常务委员会接受辞职的，应当报代表大会备案。
条件义务
-/
def check_7984eee300de_50 : Clause := .duty "常务委员会接受辞职的" "" "报代表大会备案"
theorem rule_7984eee300de_50 (f : Key → Fact) :
    evaluate check_7984eee300de_50 f = .opposed ↔ Opposed check_7984eee300de_50 f :=
  opposed_iff _ _
example : probes check_7984eee300de_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十五条（节选）　在代表团会议或者专门委员会会议上答复的，有关代表团或者专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_7984eee300de_55 : Clause := .duty "在代表团会议或者专门委员会会议上答复的" "有关代表团或者专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_7984eee300de_55 (f : Key → Fact) :
    evaluate check_7984eee300de_55 f = .opposed ↔ Opposed check_7984eee300de_55 f :=
  opposed_iff _ _
example : probes check_7984eee300de_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向常务委员会报告。
条件义务
-/
def check_7984eee300de_56 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向常务委员会报告"
theorem rule_7984eee300de_56 (f : Key → Fact) :
    evaluate check_7984eee300de_56 f = .opposed ↔ Opposed check_7984eee300de_56 f :=
  opposed_iff _ _
example : probes check_7984eee300de_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六十一条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当保密。
条件义务
-/
def check_7984eee300de_61 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "保密"
theorem rule_7984eee300de_61 (f : Key → Fact) :
    evaluate check_7984eee300de_61 f = .opposed ↔ Opposed check_7984eee300de_61 f :=
  opposed_iff _ _
example : probes check_7984eee300de_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第二十条（节选）　所有人不具备管理、维护、修缮能力的，代县人民政府应当采取措施进行保护。
条件义务
-/
def check_726f3aaf580b_20 : Clause := .duty "所有人不具备管理、维护、修缮能力的" "代县人民政府" "采取措施进行保护"
theorem rule_726f3aaf580b_20 (f : Key → Fact) :
    evaluate check_726f3aaf580b_20 f = .opposed ↔ Opposed check_726f3aaf580b_20 f :=
  opposed_iff _ _
example : probes check_726f3aaf580b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第四十条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_d7404f1a78c8_40 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_d7404f1a78c8_40 (f : Key → Fact) :
    evaluate check_d7404f1a78c8_40 f = .opposed ↔ Opposed check_d7404f1a78c8_40 f :=
  opposed_iff _ _
example : probes check_d7404f1a78c8_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第四十八条（节选）　举行听证会的，应当在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在市级媒体上予以公告。
条件义务
-/
def check_d7404f1a78c8_48 : Clause := .duty "举行听证会的" "" "在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在市级媒体上予以公告"
theorem rule_d7404f1a78c8_48 (f : Key → Fact) :
    evaluate check_d7404f1a78c8_48 f = .opposed ↔ Opposed check_d7404f1a78c8_48 f :=
  opposed_iff _ _
example : probes check_d7404f1a78c8_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第六十二条（节选）　法规被废止的，应当公布废止决定。
条件义务
-/
def check_d7404f1a78c8_62 : Clause := .duty "法规被废止的" "" "公布废止决定"
theorem rule_d7404f1a78c8_62 (f : Key → Fact) :
    evaluate check_d7404f1a78c8_62 f = .opposed ↔ Opposed check_d7404f1a78c8_62 f :=
  opposed_iff _ _
example : probes check_d7404f1a78c8_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第十四条（节选）　确需变更的，应当经原审批机关批准。
条件义务
-/
def check_dd9d1d476297_14 : Clause := .duty "确需变更的" "" "经原审批机关批准"
theorem rule_dd9d1d476297_14 (f : Key → Fact) :
    evaluate check_dd9d1d476297_14 f = .opposed ↔ Opposed check_dd9d1d476297_14 f :=
  opposed_iff _ _
example : probes check_dd9d1d476297_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十二条（节选）　已有地热水取水工程未安装计量设施的，应当按照水行政主管部门规定的期限安装。
条件义务
-/
def check_dd9d1d476297_22 : Clause := .duty "已有地热水取水工程未安装计量设施的" "" "按照水行政主管部门规定的期限安装"
theorem rule_dd9d1d476297_22 (f : Key → Fact) :
    evaluate check_dd9d1d476297_22 f = .opposed ↔ Opposed check_dd9d1d476297_22 f :=
  opposed_iff _ _
example : probes check_dd9d1d476297_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第二十五条（节选）　市、县（市、区）人民政府人力资源和社会保障主管部门应当支持家政服务人员参加岗前、在岗职业技能培训、职业技能评价和职业技能大赛，并按照规定给予技能提升补贴。
并列义务
-/
def check_bbe16b5affee_25 : Clause := .both "市、县（市、区）人民政府人力资源和社会保障主管部门" "支持家政服务人员参加岗前、在岗职业技能培训、职业技能评价和职业技能大赛" "按照规定给予技能提升补贴"
theorem rule_bbe16b5affee_25 (f : Key → Fact) :
    evaluate check_bbe16b5affee_25 f = .opposed ↔ Opposed check_bbe16b5affee_25 f :=
  opposed_iff _ _
example : probes check_bbe16b5affee_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第十四条（节选）　利用交通工具车身设置户外广告设施的，应当符合法律、法规、规章以及国家设置技术规范的有关规定。
条件义务
-/
def check_67704c2485db_14 : Clause := .duty "利用交通工具车身设置户外广告设施的" "" "符合法律、法规、规章以及国家设置技术规范的有关规定"
theorem rule_67704c2485db_14 (f : Key → Fact) :
    evaluate check_67704c2485db_14 f = .opposed ↔ Opposed check_67704c2485db_14 f :=
  opposed_iff _ _
example : probes check_67704c2485db_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第十四条（节选）　居民住宅小区确因内部及周边停车场无法满足停车需求的，公安机关交通管理部门应当在居民住宅小区周边支路设置免费临时停车泊位并明示临时停放时段。
条件义务
-/
def check_e15bc0ea569d_14 : Clause := .duty "居民住宅小区确因内部及周边停车场无法满足停车需求的" "公安机关交通管理部门" "在居民住宅小区周边支路设置免费临时停车泊位并明示临时停放时段"
theorem rule_e15bc0ea569d_14 (f : Key → Fact) :
    evaluate check_e15bc0ea569d_14 f = .opposed ↔ Opposed check_e15bc0ea569d_14 f :=
  opposed_iff _ _
example : probes check_e15bc0ea569d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十八条（节选）　对因政府规划调整、政策变更对企业合法权益造成损失的，应当依法给予补偿。
条件义务
-/
def check_30a8bf37de5d_28 : Clause := .duty "对因政府规划调整、政策变更对企业合法权益造成损失的" "" "依法给予补偿"
theorem rule_30a8bf37de5d_28 (f : Key → Fact) :
    evaluate check_30a8bf37de5d_28 f = .opposed ↔ Opposed check_30a8bf37de5d_28 f :=
  opposed_iff _ _
example : probes check_30a8bf37de5d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第十一条（节选）　确需变更的，应当按照原批准程序进行。
条件义务
-/
def check_f2c6e0804ee0_11 : Clause := .duty "确需变更的" "" "按照原批准程序进行"
theorem rule_f2c6e0804ee0_11 (f : Key → Fact) :
    evaluate check_f2c6e0804ee0_11 f = .opposed ↔ Opposed check_f2c6e0804ee0_11 f :=
  opposed_iff _ _
example : probes check_f2c6e0804ee0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第十八条（节选）　县（市、区）人民政府应当将食品小作坊、小经营店和小摊点的监督管理纳入本行政区域食品安全年度监督管理计划，并组织实施。
并列义务
-/
def check_c120e6d173dc_18 : Clause := .both "县（市、区）人民政府" "将食品小作坊、小经营店和小摊点的监督管理纳入本行政区域食品安全年度监督管理计划" "组织实施"
theorem rule_c120e6d173dc_18 (f : Key → Fact) :
    evaluate check_c120e6d173dc_18 f = .opposed ↔ Opposed check_c120e6d173dc_18 f :=
  opposed_iff _ _
example : probes check_c120e6d173dc_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
