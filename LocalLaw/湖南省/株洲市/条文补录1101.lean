import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第十八条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当制定农村建筑工匠的培训制度，提供技术指导和免费培训。
并列两项任务
-/
def check_ae0edef0af31_18 : Rule := ⟨"县（市、区）人民政府住房和城乡建设主管部门", "制定农村建筑工匠的培训制度", "提供技术指导和免费培训", []⟩
theorem rule_ae0edef0af31_18 (x : Record) :
    review check_ae0edef0af31_18 x = .missing ↔ gap check_ae0edef0af31_18 x :=
  missing_iff check_ae0edef0af31_18 x
example : tests check_ae0edef0af31_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第三条（节选）　市、县（市、区）人民政府应当建立城市养犬管理工作协调机制，组织公安、城市管理、农业农村、卫生健康、市场监督管理、财政等部门按照各自职责开展城市养犬管理工作。
并列两项任务
-/
def check_e46247ea50f9_3 : Rule := ⟨"市、县（市、区）人民政府", "建立城市养犬管理工作协调机制", "组织公安、城市管理、农业农村、卫生健康、市场监督管理、财政等部门按照各自职责开展城市养犬管理工作", []⟩
theorem rule_e46247ea50f9_3 (x : Record) :
    review check_e46247ea50f9_3 x = .missing ↔ gap check_e46247ea50f9_3 x :=
  missing_iff check_e46247ea50f9_3 x
example : tests check_e46247ea50f9_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强对工业遗产保护科学研究工作的引导和支持，鼓励开展工业遗产保护科学研究，提高工业遗产保护和利用的水平。
并列三项任务
-/
def check_3914d4ff0e53_10 : Rule := ⟨"市、县（市、区）人民政府", "加强对工业遗产保护科学研究工作的引导和支持", "鼓励开展工业遗产保护科学研究", ["提高工业遗产保护和利用的水平"]⟩
theorem rule_3914d4ff0e53_10 (x : Record) :
    review check_3914d4ff0e53_10 x = .missing ↔ gap check_3914d4ff0e53_10 x :=
  missing_iff check_3914d4ff0e53_10 x
example : tests check_3914d4ff0e53_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第十七条（节选）　电力企业应当加强技术创新，推动北斗、卫星遥感、人工智能等技术在电力设施规划建设、运行维护、安全保护等方面的应用，保障电力设施安全稳定运行。
并列三项任务
-/
def check_c4140f9d5dbf_17 : Rule := ⟨"电力企业", "加强技术创新", "推动北斗、卫星遥感、人工智能等技术在电力设施规划建设、运行维护、安全保护等方面的应用", ["保障电力设施安全稳定运行"]⟩
theorem rule_c4140f9d5dbf_17 (x : Record) :
    review check_c4140f9d5dbf_17 x = .missing ↔ gap check_c4140f9d5dbf_17 x :=
  missing_iff check_c4140f9d5dbf_17 x
example : tests check_c4140f9d5dbf_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第三条（节选）　市、县（市、区）、乡镇人民政府应当加强对畜禽养殖污染防治工作的组织领导，采取有效措施，加大资金投入和政策引导，扶持畜禽养殖污染防治以及畜禽养殖废弃物综合利用。
并列四项任务
-/
def check_824367abfa9d_3 : Rule := ⟨"市、县（市、区）、乡镇人民政府", "加强对畜禽养殖污染防治工作的组织领导", "采取有效措施", ["加大资金投入和政策引导", "扶持畜禽养殖污染防治以及畜禽养殖废弃物综合利用"]⟩
theorem rule_824367abfa9d_3 (x : Record) :
    review check_824367abfa9d_3 x = .missing ↔ gap check_824367abfa9d_3 x :=
  missing_iff check_824367abfa9d_3 x
example : tests check_824367abfa9d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十七条（节选）　市、县（市、区）人民政府应当制定相关政策，鼓励开展畜禽养殖废弃物资源化、能源化综合利用；
并列两项任务
-/
def check_824367abfa9d_17 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策", "鼓励开展畜禽养殖废弃物资源化、能源化综合利用", []⟩
theorem rule_824367abfa9d_17 (x : Record) :
    review check_824367abfa9d_17 x = .missing ↔ gap check_824367abfa9d_17 x :=
  missing_iff check_824367abfa9d_17 x
example : tests check_824367abfa9d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
