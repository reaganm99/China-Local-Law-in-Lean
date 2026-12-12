import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三十七条（节选）　市、县级人民政府应当加强对工业遗产保护的引导和帮扶，支持申报国家级、省级工业遗产。
并列两项任务
-/
def check_336cf44b95eb_37 : Rule := ⟨"市、县级人民政府", "加强对工业遗产保护的引导和帮扶", "支持申报国家级、省级工业遗产", []⟩
theorem rule_336cf44b95eb_37 (x : Record) :
    review check_336cf44b95eb_37 x = .missing ↔ gap check_336cf44b95eb_37 x :=
  missing_iff check_336cf44b95eb_37 x
example : tests check_336cf44b95eb_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第八条（节选）　市、县级人民政府应当加强井盐历史文化保护的宣传教育，强化公众的保护意识。
并列两项任务
-/
def check_15d61d2c412f_8 : Rule := ⟨"市、县级人民政府", "加强井盐历史文化保护的宣传教育", "强化公众的保护意识", []⟩
theorem rule_15d61d2c412f_8 (x : Record) :
    review check_15d61d2c412f_8 x = .missing ↔ gap check_15d61d2c412f_8 x :=
  missing_iff check_15d61d2c412f_8 x
example : tests check_15d61d2c412f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十六条（节选）　市、县（区）人民政府及其有关部门应当加强地方性法规的学习宣传和贯彻实施，提高法规的实施效果。
并列两项任务
-/
def check_ae10cae5e257_66 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强地方性法规的学习宣传和贯彻实施", "提高法规的实施效果", []⟩
theorem rule_ae10cae5e257_66 (x : Record) :
    review check_ae10cae5e257_66 x = .missing ↔ gap check_ae10cae5e257_66 x :=
  missing_iff check_ae10cae5e257_66 x
example : tests check_ae10cae5e257_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第五条（节选）　市、县（区）人民政府应当健全政务服务体系，编制并动态更新行政权力事项清单、公共服务事项清单。
并列两项任务
-/
def check_998a481e4706_5 : Rule := ⟨"市、县（区）人民政府", "健全政务服务体系", "编制并动态更新行政权力事项清单、公共服务事项清单", []⟩
theorem rule_998a481e4706_5 (x : Record) :
    review check_998a481e4706_5 x = .missing ↔ gap check_998a481e4706_5 x :=
  missing_iff check_998a481e4706_5 x
example : tests check_998a481e4706_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十一条（节选）　市、县（区）人民政府及其有关部门应当提升金融服务能力和水平，发挥政府产业引导基金作用，引导社会资本投资重点领域，拓宽实体经济融资渠道。
并列四项任务
-/
def check_998a481e4706_11 : Rule := ⟨"市、县（区）人民政府及其有关部门", "提升金融服务能力和水平", "发挥政府产业引导基金作用", ["引导社会资本投资重点领域", "拓宽实体经济融资渠道"]⟩
theorem rule_998a481e4706_11 (x : Record) :
    review check_998a481e4706_11 x = .missing ↔ gap check_998a481e4706_11 x :=
  missing_iff check_998a481e4706_11 x
example : tests check_998a481e4706_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十六条（节选）　市、县（区）人民政府及其有关部门应当加强中试基地、中试平台建设，建立创新资源开放共享机制，鼓励公共研究开发平台、共性技术平台和大型科研仪器向民营企业、中小微企业开放共享，推动科技创新和产业创新深度融合。
并列四项任务
-/
def check_998a481e4706_16 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强中试基地、中试平台建设", "建立创新资源开放共享机制", ["鼓励公共研究开发平台、共性技术平台和大型科研仪器向民营企业、中小微企业开放共享", "推动科技创新和产业创新深度融合"]⟩
theorem rule_998a481e4706_16 (x : Record) :
    review check_998a481e4706_16 x = .missing ↔ gap check_998a481e4706_16 x :=
  missing_iff check_998a481e4706_16 x
example : tests check_998a481e4706_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第二十条（节选）　市、县（区）人民政府及其有关部门应当建立健全法律咨询、调解、仲裁、行政裁决、行政复议、信访服务、诉讼和法律监督等有机衔接、相互协调的多元化涉企纠纷解决机制，加强程序对接、平台融合、工作联动，提升纠纷化解效率。
并列三项任务
-/
def check_998a481e4706_20 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全法律咨询、调解、仲裁、行政裁决、行政复议、信访服务、诉讼和法律监督等有机衔接、相互协调的多元化涉企纠纷解决机制", "加强程序对接、平台融合、工作联动", ["提升纠纷化解效率"]⟩
theorem rule_998a481e4706_20 (x : Record) :
    review check_998a481e4706_20 x = .missing ↔ gap check_998a481e4706_20 x :=
  missing_iff check_998a481e4706_20 x
example : tests check_998a481e4706_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第二十三条（节选）　市、县（区）人民政府及其有关部门应当指导各类行业协会商会健全内部治理制度，规范运行机制。
并列两项任务
-/
def check_998a481e4706_23 : Rule := ⟨"市、县（区）人民政府及其有关部门", "指导各类行业协会商会健全内部治理制度", "规范运行机制", []⟩
theorem rule_998a481e4706_23 (x : Record) :
    review check_998a481e4706_23 x = .missing ↔ gap check_998a481e4706_23 x :=
  missing_iff check_998a481e4706_23 x
example : tests check_998a481e4706_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第八条（节选）　市、县级人民政府及住房城乡建设、城市管理和综合执法主管部门应当设置施工现场监督管理举报、投诉电话，受理公众举报和投诉。
并列两项任务
-/
def check_873902405857_8 : Rule := ⟨"市、县级人民政府及住房城乡建设、城市管理和综合执法主管部门", "设置施工现场监督管理举报、投诉电话", "受理公众举报和投诉", []⟩
theorem rule_873902405857_8 (x : Record) :
    review check_873902405857_8 x = .missing ↔ gap check_873902405857_8 x :=
  missing_iff check_873902405857_8 x
example : tests check_873902405857_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二十条（节选）　市、县级人民政府应当完善彩灯文化知识产权公共服务体系，加强与彩灯文化有关的外观设计、商业秘密等知识产权保护。
并列两项任务
-/
def check_0c4a4018ba94_20 : Rule := ⟨"市、县级人民政府", "完善彩灯文化知识产权公共服务体系", "加强与彩灯文化有关的外观设计、商业秘密等知识产权保护", []⟩
theorem rule_0c4a4018ba94_20 (x : Record) :
    review check_0c4a4018ba94_20 x = .missing ↔ gap check_0c4a4018ba94_20 x :=
  missing_iff check_0c4a4018ba94_20 x
example : tests check_0c4a4018ba94_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二十一条（节选）　市、县级人民政府应当加强彩灯地方标准建设，支持彩灯国家标准、国际标准的制定工作，支持社会团体、企业制定团体标准、企业标准。
并列三项任务
-/
def check_0c4a4018ba94_21 : Rule := ⟨"市、县级人民政府", "加强彩灯地方标准建设", "支持彩灯国家标准、国际标准的制定工作", ["支持社会团体、企业制定团体标准、企业标准"]⟩
theorem rule_0c4a4018ba94_21 (x : Record) :
    review check_0c4a4018ba94_21 x = .missing ↔ gap check_0c4a4018ba94_21 x :=
  missing_iff check_0c4a4018ba94_21 x
example : tests check_0c4a4018ba94_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第二十六条（节选）　市、县级人民政府应当加强恐龙地质遗迹保护有关法律法规和科学知识的宣传教育，提高公民的保护意识。
并列两项任务
-/
def check_270f8c71081a_26 : Rule := ⟨"市、县级人民政府", "加强恐龙地质遗迹保护有关法律法规和科学知识的宣传教育", "提高公民的保护意识", []⟩
theorem rule_270f8c71081a_26 (x : Record) :
    review check_270f8c71081a_26 x = .missing ↔ gap check_270f8c71081a_26 x :=
  missing_iff check_270f8c71081a_26 x
example : tests check_270f8c71081a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第六条（节选）　市、区县、乡镇人民政府以及有关部门应当加强集中式饮用水水源地保护的宣传教育，提高社会公众自觉保护和参与治理的意识。
并列两项任务
-/
def check_82603b88909e_6 : Rule := ⟨"市、区县、乡镇人民政府以及有关部门", "加强集中式饮用水水源地保护的宣传教育", "提高社会公众自觉保护和参与治理的意识", []⟩
theorem rule_82603b88909e_6 (x : Record) :
    review check_82603b88909e_6 x = .missing ↔ gap check_82603b88909e_6 x :=
  missing_iff check_82603b88909e_6 x
example : tests check_82603b88909e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
