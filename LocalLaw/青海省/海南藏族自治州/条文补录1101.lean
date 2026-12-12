import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第二十条（节选）　自治州、县人民政府应当建立不可降解塑料制品废弃物投放、回收、利用、处理体系，合理安排生活垃圾分类收集设施设备站点，实行户收集、村（居）集中、乡（镇）运输、县处置的运行机制，提高塑料废弃物收集、清运、处置效率。
并列四项任务
-/
def check_91f41f89ee51_20 : Rule := ⟨"自治州、县人民政府", "建立不可降解塑料制品废弃物投放、回收、利用、处理体系", "合理安排生活垃圾分类收集设施设备站点", ["实行户收集、村（居）集中、乡（镇）运输、县处置的运行机制", "提高塑料废弃物收集、清运、处置效率"]⟩
theorem rule_91f41f89ee51_20 (x : Record) :
    review check_91f41f89ee51_20 x = .missing ↔ gap check_91f41f89ee51_20 x :=
  missing_iff check_91f41f89ee51_20 x
example : tests check_91f41f89ee51_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第二十二条（节选）　自治州、县人民政府生态环境等有关部门应当推广先进适用的环保技术处理塑料废弃物，提高塑料垃圾资源化利用和无害化处置水平。
并列两项任务
-/
def check_91f41f89ee51_22 : Rule := ⟨"自治州、县人民政府生态环境等有关部门", "推广先进适用的环保技术处理塑料废弃物", "提高塑料垃圾资源化利用和无害化处置水平", []⟩
theorem rule_91f41f89ee51_22 (x : Record) :
    review check_91f41f89ee51_22 x = .missing ↔ gap check_91f41f89ee51_22 x :=
  missing_iff check_91f41f89ee51_22 x
example : tests check_91f41f89ee51_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第二十三条（节选）　自治州、县人民政府应当建立生态环境、市场监督管理、住房和城乡建设、工业商务和信息化、文体旅游广电、农牧、林业和草原、水利等部门联合执法机制，依法查处违法生产、销售、使用不可降解塑料制品的行为。
并列两项任务
-/
def check_91f41f89ee51_23 : Rule := ⟨"自治州、县人民政府", "建立生态环境、市场监督管理、住房和城乡建设、工业商务和信息化、文体旅游广电、农牧、林业和草原、水利等部门联合执法机制", "依法查处违法生产、销售、使用不可降解塑料制品的行为", []⟩
theorem rule_91f41f89ee51_23 (x : Record) :
    review check_91f41f89ee51_23 x = .missing ↔ gap check_91f41f89ee51_23 x :=
  missing_iff check_91f41f89ee51_23 x
example : tests check_91f41f89ee51_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第十五条（节选）　自治州、县人民政府应当加强光热发电规划布局，培育和发展光热发电产业，探索构建以光热发电为基础电源的源网荷储一体化系统，充分发挥光热发电对新型电力系统的支撑调节作用。
并列四项任务
-/
def check_aa407425dced_15 : Rule := ⟨"自治州、县人民政府", "加强光热发电规划布局", "培育和发展光热发电产业", ["探索构建以光热发电为基础电源的源网荷储一体化系统", "充分发挥光热发电对新型电力系统的支撑调节作用"]⟩
theorem rule_aa407425dced_15 (x : Record) :
    review check_aa407425dced_15 x = .missing ↔ gap check_aa407425dced_15 x :=
  missing_iff check_aa407425dced_15 x
example : tests check_aa407425dced_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第十六条（节选）　自治州、县人民政府及其有关部门应当支持绿电制氢项目开发，提高终端能源消费结构中的比重，推进绿氢在交通、化工、建筑、储能等领域应用，加快探索形成有效的产业发展商业化路径，促进绿氢产业有序发展。
并列五项任务
-/
def check_aa407425dced_16 : Rule := ⟨"自治州、县人民政府及其有关部门", "支持绿电制氢项目开发", "提高终端能源消费结构中的比重", ["推进绿氢在交通、化工、建筑、储能等领域应用", "加快探索形成有效的产业发展商业化路径", "促进绿氢产业有序发展"]⟩
theorem rule_aa407425dced_16 (x : Record) :
    review check_aa407425dced_16 x = .missing ↔ gap check_aa407425dced_16 x :=
  missing_iff check_aa407425dced_16 x
example : tests check_aa407425dced_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十一条（节选）　自治州、县人民政府应当优化清洁能源产业发展环境，实施清洁能源产业智能制造和绿色制造工程，推动形成特色优势产业集群，提升清洁能源产业核心竞争力。
并列四项任务
-/
def check_aa407425dced_21 : Rule := ⟨"自治州、县人民政府", "优化清洁能源产业发展环境", "实施清洁能源产业智能制造和绿色制造工程", ["推动形成特色优势产业集群", "提升清洁能源产业核心竞争力"]⟩
theorem rule_aa407425dced_21 (x : Record) :
    review check_aa407425dced_21 x = .missing ↔ gap check_aa407425dced_21 x :=
  missing_iff check_aa407425dced_21 x
example : tests check_aa407425dced_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十三条（节选）　自治州、县人民政府及其有关部门应当支持以清洁能源成套装备、关联设备为主的产业链建设，推动清洁能源产业链协同发展。
并列两项任务
-/
def check_aa407425dced_23 : Rule := ⟨"自治州、县人民政府及其有关部门", "支持以清洁能源成套装备、关联设备为主的产业链建设", "推动清洁能源产业链协同发展", []⟩
theorem rule_aa407425dced_23 (x : Record) :
    review check_aa407425dced_23 x = .missing ↔ gap check_aa407425dced_23 x :=
  missing_iff check_aa407425dced_23 x
example : tests check_aa407425dced_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十四条（节选）　自治州、县人民政府及其有关部门应当支持清洁能源产业园区建设，统筹优化园区规划布局，推进清洁能源产业集群化发展。
并列三项任务
-/
def check_aa407425dced_24 : Rule := ⟨"自治州、县人民政府及其有关部门", "支持清洁能源产业园区建设", "统筹优化园区规划布局", ["推进清洁能源产业集群化发展"]⟩
theorem rule_aa407425dced_24 (x : Record) :
    review check_aa407425dced_24 x = .missing ↔ gap check_aa407425dced_24 x :=
  missing_iff check_aa407425dced_24 x
example : tests check_aa407425dced_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第七条（节选）　自治州、县人民政府应当制定支持政策，鼓励因地制宜利用地热能、太阳能、风能、天然气等清洁能源发展供热事业，优化供热能源结构。
并列三项任务
-/
def check_9c863a61df97_7 : Rule := ⟨"自治州、县人民政府", "制定支持政策", "鼓励因地制宜利用地热能、太阳能、风能、天然气等清洁能源发展供热事业", ["优化供热能源结构"]⟩
theorem rule_9c863a61df97_7 (x : Record) :
    review check_9c863a61df97_7 x = .missing ↔ gap check_9c863a61df97_7 x :=
  missing_iff check_9c863a61df97_7 x
example : tests check_9c863a61df97_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第十一条（节选）　自治州、县人民政府应当加大资金投入，统筹推进对老旧公共供热管网以及老旧居民小区共用供热设施的更新改造。
并列两项任务
-/
def check_9c863a61df97_11 : Rule := ⟨"自治州、县人民政府", "加大资金投入", "统筹推进对老旧公共供热管网以及老旧居民小区共用供热设施的更新改造", []⟩
theorem rule_9c863a61df97_11 (x : Record) :
    review check_9c863a61df97_11 x = .missing ↔ gap check_9c863a61df97_11 x :=
  missing_iff check_9c863a61df97_11 x
example : tests check_9c863a61df97_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第六条（节选）　自治州、县人民政府应当建立快递业与生态农牧业、现代制造业、商贸流通业、电子商务等关联产业和业态的协同发展机制，制定和完善相关扶持政策，支持经营快递业务的企业入驻各类园区。
并列三项任务
-/
def check_8bb3989fbee3_6 : Rule := ⟨"自治州、县人民政府", "建立快递业与生态农牧业、现代制造业、商贸流通业、电子商务等关联产业和业态的协同发展机制", "制定和完善相关扶持政策", ["支持经营快递业务的企业入驻各类园区"]⟩
theorem rule_8bb3989fbee3_6 (x : Record) :
    review check_8bb3989fbee3_6 x = .missing ↔ gap check_8bb3989fbee3_6 x :=
  missing_iff check_8bb3989fbee3_6 x
example : tests check_8bb3989fbee3_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
