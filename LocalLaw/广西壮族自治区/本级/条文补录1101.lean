import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第二十五条（节选）　县级以上人民政府农业等有关行政主管部门应当加强农业面源污染防治的监督管理，组织清除、处理农药、化肥等农用化学物品的包装物以及农用薄膜、秧盘等农业废弃物；
并列两项任务
-/
def check_72bb4eca39cd_25 : Rule := ⟨"县级以上人民政府农业等有关行政主管部门", "加强农业面源污染防治的监督管理", "组织清除、处理农药、化肥等农用化学物品的包装物以及农用薄膜、秧盘等农业废弃物", []⟩
theorem rule_72bb4eca39cd_25 (x : Record) :
    review check_72bb4eca39cd_25 x = .missing ↔ gap check_72bb4eca39cd_25 x :=
  missing_iff check_72bb4eca39cd_25 x
example : tests check_72bb4eca39cd_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第七条（节选）　自治区和平陆运河沿线设区的市、县级人民政府应当做好资金保障工作，推进平陆运河保护与发展；
并列两项任务
-/
def check_f953ef1d4022_7 : Rule := ⟨"自治区和平陆运河沿线设区的市、县级人民政府", "做好资金保障工作", "推进平陆运河保护与发展", []⟩
theorem rule_f953ef1d4022_7 (x : Record) :
    review check_f953ef1d4022_7 x = .missing ↔ gap check_f953ef1d4022_7 x :=
  missing_iff check_f953ef1d4022_7 x
example : tests check_f953ef1d4022_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二十二条（节选）　自治区人民政府交通运输主管部门和平陆运河沿线设区的市、县级人民政府应当制定平陆运河航运突发事件应急预案，定期开展演练。
并列两项任务
-/
def check_f953ef1d4022_22 : Rule := ⟨"自治区人民政府交通运输主管部门和平陆运河沿线设区的市、县级人民政府", "制定平陆运河航运突发事件应急预案", "定期开展演练", []⟩
theorem rule_f953ef1d4022_22 (x : Record) :
    review check_f953ef1d4022_22 x = .missing ↔ gap check_f953ef1d4022_22 x :=
  missing_iff check_f953ef1d4022_22 x
example : tests check_f953ef1d4022_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二十七条（节选）　平陆运河运营单位应当加强科技创新，提升用水效率，优化节水管理，推进大型省水船闸高效运行。
并列四项任务
-/
def check_f953ef1d4022_27 : Rule := ⟨"平陆运河运营单位", "加强科技创新", "提升用水效率", ["优化节水管理", "推进大型省水船闸高效运行"]⟩
theorem rule_f953ef1d4022_27 (x : Record) :
    review check_f953ef1d4022_27 x = .missing ↔ gap check_f953ef1d4022_27 x :=
  missing_iff check_f953ef1d4022_27 x
example : tests check_f953ef1d4022_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二十八条（节选）　自治区人民政府水行政、生态环境、住房城乡建设主管部门和平陆运河沿线设区的市、县级人民政府应当加强水源保护、水源保障工程和供水工程建设，加强水质监测，保障运河沿线居民生活用水需求和安全。
并列三项任务
-/
def check_f953ef1d4022_28 : Rule := ⟨"自治区人民政府水行政、生态环境、住房城乡建设主管部门和平陆运河沿线设区的市、县级人民政府", "加强水源保护、水源保障工程和供水工程建设", "加强水质监测", ["保障运河沿线居民生活用水需求和安全"]⟩
theorem rule_f953ef1d4022_28 (x : Record) :
    review check_f953ef1d4022_28 x = .missing ↔ gap check_f953ef1d4022_28 x :=
  missing_iff check_f953ef1d4022_28 x
example : tests check_f953ef1d4022_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
