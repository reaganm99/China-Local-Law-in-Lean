import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第三条（节选）　高新区应当落实新发展理念，
同一记录办理事项核对
-/
def check_06886133f445_3 : Rule :=
  ⟨"高新区应当", false, .actImplement, "新发展理念"⟩
theorem rule_06886133f445_3 (e : Evidence) :
    review check_06886133f445_3 e = .matched ↔ backed check_06886133f445_3 e :=
  matched_iff check_06886133f445_3 e
example : tests check_06886133f445_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十七条（节选）　中小学校、幼儿园门前及周围道路应当设置规范的警告、限速、禁鸣、让行等交通标志、标线。
同一记录办理事项核对
-/
def check_8fee1b776d0f_27 : Rule :=
  ⟨"中小学校、幼儿园门前及周围道路应当", false, .actSetUp, "规范的警告、限速、禁鸣、让行等交通标志、标线"⟩
theorem rule_8fee1b776d0f_27 (e : Evidence) :
    review check_8fee1b776d0f_27 e = .matched ↔ backed check_8fee1b776d0f_27 e :=
  matched_iff check_8fee1b776d0f_27 e
example : tests check_8fee1b776d0f_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十五条（节选）　市、县级人民政府在重大节日、举办重大活动或者执行特殊任务期间，可以划定区域临时禁止携带犬只进入。
同一记录可选事项核对
-/
def check_6bfb76cfe082_35 : Rule :=
  ⟨"市、县级人民政府在重大节日、举办重大活动或者执行特殊任务期间，可以", true, .actDemarcate, "区域临时禁止携带犬只进入"⟩
theorem rule_6bfb76cfe082_35 (e : Evidence) :
    review check_6bfb76cfe082_35 e = .matched ↔ backed check_6bfb76cfe082_35 e :=
  matched_iff check_6bfb76cfe082_35 e
example : tests check_6bfb76cfe082_35 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当组织开展历史文化名城保护的宣传教育，
同一记录办理事项核对
-/
def check_58cdca8ade8f_7 : Rule :=
  ⟨"市、县级人民政府及其有关部门应当", false, .actOrganizeWork, "历史文化名城保护的宣传教育"⟩
theorem rule_58cdca8ade8f_7 (e : Evidence) :
    review check_58cdca8ade8f_7 e = .matched ↔ backed check_58cdca8ade8f_7 e :=
  matched_iff check_58cdca8ade8f_7 e
example : tests check_58cdca8ade8f_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十八条（节选）　城市公共汽车站点的命名应当遵循方便公众识别、同站同名原则,与当地标准地名统一，
同一记录办理事项核对
-/
def check_5d78b5f33c4b_18 : Rule :=
  ⟨"城市公共汽车站点的命名应当", false, .actFollow, "方便公众识别、同站同名原则,与当地标准地名统一"⟩
theorem rule_5d78b5f33c4b_18 (e : Evidence) :
    review check_5d78b5f33c4b_18 e = .matched ↔ backed check_5d78b5f33c4b_18 e :=
  matched_iff check_5d78b5f33c4b_18 e
example : tests check_5d78b5f33c4b_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第三十六条（节选）　无审批手续、审批手续不全或者现状与原审批不符的建筑，市、县级人民政府应当组织有关部门进行调查、认定，
同一记录办理事项核对
-/
def check_37a0abc9ece6_36 : Rule :=
  ⟨"无审批手续、审批手续不全或者现状与原审批不符的建筑，市、县级人民政府应当", false, .actOrganize, "有关部门进行调查、认定"⟩
theorem rule_37a0abc9ece6_36 (e : Evidence) :
    review check_37a0abc9ece6_36 e = .matched ↔ backed check_37a0abc9ece6_36 e :=
  matched_iff check_37a0abc9ece6_36 e
example : tests check_37a0abc9ece6_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十四条（节选）　市、县级精神文明建设委员会办事机构应当设立不文明行为记录平台，
同一记录办理事项核对
-/
def check_2d968b67fcb9_34 : Rule :=
  ⟨"市、县级精神文明建设委员会办事机构应当", false, .actCreate, "不文明行为记录平台"⟩
theorem rule_2d968b67fcb9_34 (e : Evidence) :
    review check_2d968b67fcb9_34 e = .matched ↔ backed check_2d968b67fcb9_34 e :=
  matched_iff check_2d968b67fcb9_34 e
example : tests check_2d968b67fcb9_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十条（节选）　水行政主管部门对河道管理范围内的建设活动以及建筑物、构筑物、设施等负有监督管理责任，有关单位和个人应当接受水行政主管部门的依法监督管理。
同一记录办理事项核对
-/
def check_75e68386fdae_10 : Rule :=
  ⟨"水行政主管部门对河道管理范围内的建设活动以及建筑物、构筑物、设施等负有监督管理责任，有关单位和个人应当", false, .actUndergo, "水行政主管部门的依法监督管理"⟩
theorem rule_75e68386fdae_10 (e : Evidence) :
    review check_75e68386fdae_10 e = .matched ↔ backed check_75e68386fdae_10 e :=
  matched_iff check_75e68386fdae_10 e
example : tests check_75e68386fdae_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十一条（节选）　堤防上已修建的涵闸、泵站和埋设的穿堤管道、缆线等建筑物及设施，水行政主管部门应当组织定期检查，
同一记录办理事项核对
-/
def check_75e68386fdae_11 : Rule :=
  ⟨"堤防上已修建的涵闸、泵站和埋设的穿堤管道、缆线等建筑物及设施，水行政主管部门应当", false, .actOrganize, "定期检查"⟩
theorem rule_75e68386fdae_11 (e : Evidence) :
    review check_75e68386fdae_11 e = .matched ↔ backed check_75e68386fdae_11 e :=
  matched_iff check_75e68386fdae_11 e
example : tests check_75e68386fdae_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二十七条（节选）　市、县级、乡（镇）人民政府应当采取各种措施对纳污坑塘和黑臭水体进行限期整治，
同一记录办理事项核对
-/
def check_78435a9a53f3_27 : Rule :=
  ⟨"市、县级、乡（镇）人民政府应当", false, .actTake, "各种措施对纳污坑塘和黑臭水体进行限期整治"⟩
theorem rule_78435a9a53f3_27 (e : Evidence) :
    review check_78435a9a53f3_27 e = .matched ↔ backed check_78435a9a53f3_27 e :=
  matched_iff check_78435a9a53f3_27 e
example : tests check_78435a9a53f3_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
