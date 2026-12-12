import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第六条（节选）　市、县（市、区）工会、共青团、妇联、科学技术协会等群团组织应当发挥各自优势，协助做好科技特派员工作。
并列两项任务
-/
def check_1337f75b0e61_6 : Rule := ⟨"市、县（市、区）工会、共青团、妇联、科学技术协会等群团组织", "发挥各自优势", "协助做好科技特派员工作", []⟩
theorem rule_1337f75b0e61_6 (x : Record) :
    review check_1337f75b0e61_6 x = .missing ↔ gap check_1337f75b0e61_6 x :=
  missing_iff check_1337f75b0e61_6 x
example : tests check_1337f75b0e61_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第十六条（节选）　县（市、区）人民政府应当建立廊桥防灾减灾、安全管理和应急保障机制，制定突发性事件应急预案，加强突发事件应急预案演练，提升应急保障能力。
并列四项任务
-/
def check_9abaa1212eef_16 : Rule := ⟨"县（市、区）人民政府", "建立廊桥防灾减灾、安全管理和应急保障机制", "制定突发性事件应急预案", ["加强突发事件应急预案演练", "提升应急保障能力"]⟩
theorem rule_9abaa1212eef_16 (x : Record) :
    review check_9abaa1212eef_16 x = .missing ↔ gap check_9abaa1212eef_16 x :=
  missing_iff check_9abaa1212eef_16 x
example : tests check_9abaa1212eef_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第八条（节选）　广告协会、商会等行业组织应当加强行业自律，规范行业管理，引导会员依法开展经营活动，提升户外广告设施和招牌设计、设置水平。
并列四项任务
-/
def check_2d0f699c5cce_8 : Rule := ⟨"广告协会、商会等行业组织", "加强行业自律", "规范行业管理", ["引导会员依法开展经营活动", "提升户外广告设施和招牌设计、设置水平"]⟩
theorem rule_2d0f699c5cce_8 (x : Record) :
    review check_2d0f699c5cce_8 x = .missing ↔ gap check_2d0f699c5cce_8 x :=
  missing_iff check_2d0f699c5cce_8 x
example : tests check_2d0f699c5cce_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第二十八条（节选）　市、县（市、区）人民政府及有关部门应当宣传和倡导文明行为、文明礼仪、文明范例，引导和促进文明行为。
并列两项任务
-/
def check_f5323bec3bc2_28 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "宣传和倡导文明行为、文明礼仪、文明范例", "引导和促进文明行为", []⟩
theorem rule_f5323bec3bc2_28 (x : Record) :
    review check_f5323bec3bc2_28 x = .missing ↔ gap check_f5323bec3bc2_28 x :=
  missing_iff check_f5323bec3bc2_28 x
example : tests check_f5323bec3bc2_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十条（节选）　市、县（市、区）精神文明建设指导委员会及其办事机构、人民政府及有关部门应当建立健全文明行为促进与保障工作机制，推进新时代文明实践中心建设，组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动。
并列三项任务
-/
def check_f5323bec3bc2_30 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会及其办事机构、人民政府及有关部门", "建立健全文明行为促进与保障工作机制", "推进新时代文明实践中心建设", ["组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动"]⟩
theorem rule_f5323bec3bc2_30 (x : Record) :
    review check_f5323bec3bc2_30 x = .missing ↔ gap check_f5323bec3bc2_30 x :=
  missing_iff check_f5323bec3bc2_30 x
example : tests check_f5323bec3bc2_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十一条（节选）　市、县（市、区）人民政府及有关部门应当加强城乡规划建设管理和环境保护整治修复，完善环境卫生、道路交通、应急救援、文体娱乐、旅游服务等文明建设基础设施，保护闽北历史文化和特色风貌，维护美丽整洁的生活环境、营造规范有序的社会秩序、提供便捷高效的公共服务，促进社会文明和谐。
并列五项任务
-/
def check_f5323bec3bc2_31 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强城乡规划建设管理和环境保护整治修复", "完善环境卫生、道路交通、应急救援、文体娱乐、旅游服务等文明建设基础设施", ["保护闽北历史文化和特色风貌", "维护美丽整洁的生活环境、营造规范有序的社会秩序、提供便捷高效的公共服务", "促进社会文明和谐"]⟩
theorem rule_f5323bec3bc2_31 (x : Record) :
    review check_f5323bec3bc2_31 x = .missing ↔ gap check_f5323bec3bc2_31 x :=
  missing_iff check_f5323bec3bc2_31 x
example : tests check_f5323bec3bc2_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当加大对不文明行为的治理力度，建立和完善不文明行为治理体系，统筹推进不文明行为治理工作。
并列三项任务
-/
def check_f5323bec3bc2_36 : Rule := ⟨"市、县（市、区）人民政府", "加大对不文明行为的治理力度", "建立和完善不文明行为治理体系", ["统筹推进不文明行为治理工作"]⟩
theorem rule_f5323bec3bc2_36 (x : Record) :
    review check_f5323bec3bc2_36 x = .missing ↔ gap check_f5323bec3bc2_36 x :=
  missing_iff check_f5323bec3bc2_36 x
example : tests check_f5323bec3bc2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第九条（节选）　市、县级人民政府应当加强对革命历史类遗址遗迹、纪念设施和革命文献档案史料、口述资料的调查征集工作，组织文物、民政等部门开展革命旧址普查和专项调查，建立普查调查档案和革命历史类遗址遗迹、纪念设施数据库。
并列三项任务
-/
def check_d39b0398f916_9 : Rule := ⟨"市、县级人民政府", "加强对革命历史类遗址遗迹、纪念设施和革命文献档案史料、口述资料的调查征集工作", "组织文物、民政等部门开展革命旧址普查和专项调查", ["建立普查调查档案和革命历史类遗址遗迹、纪念设施数据库"]⟩
theorem rule_d39b0398f916_9 (x : Record) :
    review check_d39b0398f916_9 x = .missing ↔ gap check_d39b0398f916_9 x :=
  missing_iff check_d39b0398f916_9 x
example : tests check_d39b0398f916_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第九条（节选）　市、县级人民政府应当加强备用饮用水水源建设，保障本行政区域应急生活供水。
并列两项任务
-/
def check_a11bec652210_9 : Rule := ⟨"市、县级人民政府", "加强备用饮用水水源建设", "保障本行政区域应急生活供水", []⟩
theorem rule_a11bec652210_9 (x : Record) :
    review check_a11bec652210_9 x = .missing ↔ gap check_a11bec652210_9 x :=
  missing_iff check_a11bec652210_9 x
example : tests check_a11bec652210_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十一条（节选）　市、县级农业农村主管部门和其他有关部门应当采取有效措施，加强畜禽养殖和农业面源污染综合防治。
并列两项任务
-/
def check_a11bec652210_21 : Rule := ⟨"市、县级农业农村主管部门和其他有关部门", "采取有效措施", "加强畜禽养殖和农业面源污染综合防治", []⟩
theorem rule_a11bec652210_21 (x : Record) :
    review check_a11bec652210_21 x = .missing ↔ gap check_a11bec652210_21 x :=
  missing_iff check_a11bec652210_21 x
example : tests check_a11bec652210_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十八条（节选）　市、县级人民政府应当建立饮用水水污染防治联防联控机制，建立生态环境、水行政等部门与流域、区域有关人民政府的执法协作机制，提高跨行政区域饮用水水污染防治监督管理水平。
并列三项任务
-/
def check_a11bec652210_28 : Rule := ⟨"市、县级人民政府", "建立饮用水水污染防治联防联控机制", "建立生态环境、水行政等部门与流域、区域有关人民政府的执法协作机制", ["提高跨行政区域饮用水水污染防治监督管理水平"]⟩
theorem rule_a11bec652210_28 (x : Record) :
    review check_a11bec652210_28 x = .missing ↔ gap check_a11bec652210_28 x :=
  missing_iff check_a11bec652210_28 x
example : tests check_a11bec652210_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十九条（节选）　市、县级人民政府应当组织编制饮用水水源污染事故应急预案，配备相应的应急救援物资，建立专业应急救援队伍，并定期开展应急演练；
并列四项任务
-/
def check_a11bec652210_29 : Rule := ⟨"市、县级人民政府", "组织编制饮用水水源污染事故应急预案", "配备相应的应急救援物资", ["建立专业应急救援队伍", "并定期开展应急演练"]⟩
theorem rule_a11bec652210_29 (x : Record) :
    review check_a11bec652210_29 x = .missing ↔ gap check_a11bec652210_29 x :=
  missing_iff check_a11bec652210_29 x
example : tests check_a11bec652210_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第三十条（节选）　市、县级人民政府应当完善集中式饮用水供水管网建设，采取措施保护备用取水口周边环境。
并列两项任务
-/
def check_a11bec652210_30 : Rule := ⟨"市、县级人民政府", "完善集中式饮用水供水管网建设", "采取措施保护备用取水口周边环境", []⟩
theorem rule_a11bec652210_30 (x : Record) :
    review check_a11bec652210_30 x = .missing ↔ gap check_a11bec652210_30 x :=
  missing_iff check_a11bec652210_30 x
example : tests check_a11bec652210_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
