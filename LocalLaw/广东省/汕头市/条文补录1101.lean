import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第五十二条（节选）　市、区（县）人民政府应当鼓励和扶持对污水、再生水、海水以及雨水等的开发、利用，促进再生水利用管网和配套设施的建设。
并列两项任务
-/
def check_1483ca679844_52 : Rule := ⟨"市、区（县）人民政府", "鼓励和扶持对污水、再生水、海水以及雨水等的开发、利用", "促进再生水利用管网和配套设施的建设", []⟩
theorem rule_1483ca679844_52 (x : Record) :
    review check_1483ca679844_52 x = .missing ↔ gap check_1483ca679844_52 x :=
  missing_iff check_1483ca679844_52 x
example : tests check_1483ca679844_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第二十一条（节选）　市、区（县）人民政府文化、外事、侨务部门应当支持潮剧院团（演出团体）参加艺术展演和比赛活动，引导和支持潮剧对外交流和宣传，协助海外潮剧团体提升专业水平。
并列三项任务
-/
def check_9eb90714e863_21 : Rule := ⟨"市、区（县）人民政府文化、外事、侨务部门", "支持潮剧院团（演出团体）参加艺术展演和比赛活动", "引导和支持潮剧对外交流和宣传", ["协助海外潮剧团体提升专业水平"]⟩
theorem rule_9eb90714e863_21 (x : Record) :
    review check_9eb90714e863_21 x = .missing ↔ gap check_9eb90714e863_21 x :=
  missing_iff check_9eb90714e863_21 x
example : tests check_9eb90714e863_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第三条（节选）　市、区（县）人民政府应当加强对潮汕菜特色品牌促进工作的领导，建立健全协调机制，研究解决潮汕菜特色品牌促进工作中的重大问题。
并列三项任务
-/
def check_ec445cf7a004_3 : Rule := ⟨"市、区（县）人民政府", "加强对潮汕菜特色品牌促进工作的领导", "建立健全协调机制", ["研究解决潮汕菜特色品牌促进工作中的重大问题"]⟩
theorem rule_ec445cf7a004_3 (x : Record) :
    review check_ec445cf7a004_3 x = .missing ↔ gap check_ec445cf7a004_3 x :=
  missing_iff check_ec445cf7a004_3 x
example : tests check_ec445cf7a004_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第五条（节选）　市、区（县）人民政府应当发挥相关产业基金、专项资金的引导和保障作用，鼓励和引导社会资本参与潮汕菜特色品牌建设。
并列两项任务
-/
def check_ec445cf7a004_5 : Rule := ⟨"市、区（县）人民政府", "发挥相关产业基金、专项资金的引导和保障作用", "鼓励和引导社会资本参与潮汕菜特色品牌建设", []⟩
theorem rule_ec445cf7a004_5 (x : Record) :
    review check_ec445cf7a004_5 x = .missing ↔ gap check_ec445cf7a004_5 x :=
  missing_iff check_ec445cf7a004_5 x
example : tests check_ec445cf7a004_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第九条（节选）　市、区（县）人民政府及其有关部门应当培育和保护潮汕菜特色品牌优质特色食材和康养饮食资源，扶持狮头鹅、紫菜等特色优势农业产业和南澳牡蛎、金玉三捻橄榄、潮阳姜薯、达濠鱼丸、潮汕橄榄菜等地理标志产品的发展，推动种植、畜牧、水产等行业发展，建设特色农产品优势区和潮汕菜特色品牌原辅食材种植、养殖生产供应基地。
并列四项任务
-/
def check_ec445cf7a004_9 : Rule := ⟨"市、区（县）人民政府及其有关部门", "培育和保护潮汕菜特色品牌优质特色食材和康养饮食资源", "扶持狮头鹅、紫菜等特色优势农业产业和南澳牡蛎、金玉三捻橄榄、潮阳姜薯、达濠鱼丸、潮汕橄榄菜等地理标志产品的发展", ["推动种植、畜牧、水产等行业发展", "建设特色农产品优势区和潮汕菜特色品牌原辅食材种植、养殖生产供应基地"]⟩
theorem rule_ec445cf7a004_9 (x : Record) :
    review check_ec445cf7a004_9 x = .missing ↔ gap check_ec445cf7a004_9 x :=
  missing_iff check_ec445cf7a004_9 x
example : tests check_ec445cf7a004_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第十四条（节选）　市、区（县）人民政府应当加大就业创业扶持力度，提供与潮汕菜特色品牌相关的创业孵化、创业就业咨询等公共服务，落实相关就业创业扶持政策。
并列三项任务
-/
def check_ec445cf7a004_14 : Rule := ⟨"市、区（县）人民政府", "加大就业创业扶持力度", "提供与潮汕菜特色品牌相关的创业孵化、创业就业咨询等公共服务", ["落实相关就业创业扶持政策"]⟩
theorem rule_ec445cf7a004_14 (x : Record) :
    review check_ec445cf7a004_14 x = .missing ↔ gap check_ec445cf7a004_14 x :=
  missing_iff check_ec445cf7a004_14 x
example : tests check_ec445cf7a004_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第四条（节选）　爱卫机构应当明确工作规则和成员单位职责分工，建立协调会议、工作报告、重大事项协调、分级督查考核等制度，加强对成员单位履行职责情况的监督检查，督促落实爱国卫生工作措施。
并列四项任务
-/
def check_35bcfddca7e8_4 : Rule := ⟨"爱卫机构", "明确工作规则和成员单位职责分工", "建立协调会议、工作报告、重大事项协调、分级督查考核等制度", ["加强对成员单位履行职责情况的监督检查", "督促落实爱国卫生工作措施"]⟩
theorem rule_35bcfddca7e8_4 (x : Record) :
    review check_35bcfddca7e8_4 x = .missing ↔ gap check_35bcfddca7e8_4 x :=
  missing_iff check_35bcfddca7e8_4 x
example : tests check_35bcfddca7e8_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第六条（节选）　市、区（县）人民政府及其有关部门应当组织开展爱国卫生宣传教育，引导城乡居民积极参与爱国卫生相关活动。
并列两项任务
-/
def check_35bcfddca7e8_6 : Rule := ⟨"市、区（县）人民政府及其有关部门", "组织开展爱国卫生宣传教育", "引导城乡居民积极参与爱国卫生相关活动", []⟩
theorem rule_35bcfddca7e8_6 (x : Record) :
    review check_35bcfddca7e8_6 x = .missing ↔ gap check_35bcfddca7e8_6 x :=
  missing_iff check_35bcfddca7e8_6 x
example : tests check_35bcfddca7e8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第九条（节选）　市、区（县）人民政府应当组织推进农贸市场标准化建设，规范市场布局和功能分区。
并列两项任务
-/
def check_35bcfddca7e8_9 : Rule := ⟨"市、区（县）人民政府", "组织推进农贸市场标准化建设", "规范市场布局和功能分区", []⟩
theorem rule_35bcfddca7e8_9 (x : Record) :
    review check_35bcfddca7e8_9 x = .missing ↔ gap check_35bcfddca7e8_9 x :=
  missing_iff check_35bcfddca7e8_9 x
example : tests check_35bcfddca7e8_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第十条（节选）　市、区（县）人民政府应当组织对本行政区域内食品小作坊和食品摊贩的生产经营活动开展综合治理和监督管理，加强指引和服务，保障食品安全。
并列三项任务
-/
def check_35bcfddca7e8_10 : Rule := ⟨"市、区（县）人民政府", "组织对本行政区域内食品小作坊和食品摊贩的生产经营活动开展综合治理和监督管理", "加强指引和服务", ["保障食品安全"]⟩
theorem rule_35bcfddca7e8_10 (x : Record) :
    review check_35bcfddca7e8_10 x = .missing ↔ gap check_35bcfddca7e8_10 x :=
  missing_iff check_35bcfddca7e8_10 x
example : tests check_35bcfddca7e8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第三十四条（节选）　市人民政府和练江流域内的区人民政府及其有关部门应当加强练江流域湿地保护和修复，扩大湿地面积，提高水体自然净化能力，加强生物多样性保护；
并列四项任务
-/
def check_1a86ba00de2b_34 : Rule := ⟨"市人民政府和练江流域内的区人民政府及其有关部门", "加强练江流域湿地保护和修复", "扩大湿地面积", ["提高水体自然净化能力", "加强生物多样性保护"]⟩
theorem rule_1a86ba00de2b_34 (x : Record) :
    review check_1a86ba00de2b_34 x = .missing ↔ gap check_1a86ba00de2b_34 x :=
  missing_iff check_1a86ba00de2b_34 x
example : tests check_1a86ba00de2b_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第四十九条（节选）　练江流域内的各级行政执法机关、司法机关应当加强环境保护行政执法与刑事司法衔接工作，协商解决衔接工作中的重大事项。
并列两项任务
-/
def check_1a86ba00de2b_49 : Rule := ⟨"练江流域内的各级行政执法机关、司法机关", "加强环境保护行政执法与刑事司法衔接工作", "协商解决衔接工作中的重大事项", []⟩
theorem rule_1a86ba00de2b_49 (x : Record) :
    review check_1a86ba00de2b_49 x = .missing ↔ gap check_1a86ba00de2b_49 x :=
  missing_iff check_1a86ba00de2b_49 x
example : tests check_1a86ba00de2b_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第七条（节选）　各级各类学校、幼托机构和教育培训机构应当采取多种形式，宣传和普及雷电灾害防御知识。
并列两项任务
-/
def check_07793d49dbc8_7 : Rule := ⟨"各级各类学校、幼托机构和教育培训机构", "采取多种形式", "宣传和普及雷电灾害防御知识", []⟩
theorem rule_07793d49dbc8_7 (x : Record) :
    review check_07793d49dbc8_7 x = .missing ↔ gap check_07793d49dbc8_7 x :=
  missing_iff check_07793d49dbc8_7 x
example : tests check_07793d49dbc8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
