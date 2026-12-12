import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立以市场主体、人大代表、政协委员、专家学者等为主的营商环境社会监督员制度，加强营商环境社会监督；
并列两项任务
-/
def check_8dd29563165c_6 : Rule := ⟨"市、县（市、区）人民政府", "建立以市场主体、人大代表、政协委员、专家学者等为主的营商环境社会监督员制度", "加强营商环境社会监督", []⟩
theorem rule_8dd29563165c_6 (x : Record) :
    review check_8dd29563165c_6 x = .missing ↔ gap check_8dd29563165c_6 x :=
  missing_iff check_8dd29563165c_6 x
example : tests check_8dd29563165c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当推进政务服务标准化，编制政务服务办事指南，明确告知申请材料、办理流程、办结时限等事项，细化量化政务服务标准；
并列四项任务
-/
def check_8dd29563165c_15 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推进政务服务标准化", "编制政务服务办事指南", ["明确告知申请材料、办理流程、办结时限等事项", "细化量化政务服务标准"]⟩
theorem rule_8dd29563165c_15 (x : Record) :
    review check_8dd29563165c_15 x = .missing ↔ gap check_8dd29563165c_15 x :=
  missing_iff check_8dd29563165c_15 x
example : tests check_8dd29563165c_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当实行市场主体从开办到注销、个人从出生到身后全生命周期重点事项清单管理，推动跨层级、跨部门政务服务事项集成办理。
并列两项任务
-/
def check_8dd29563165c_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "实行市场主体从开办到注销、个人从出生到身后全生命周期重点事项清单管理", "推动跨层级、跨部门政务服务事项集成办理", []⟩
theorem rule_8dd29563165c_16 (x : Record) :
    review check_8dd29563165c_16 x = .missing ↔ gap check_8dd29563165c_16 x :=
  missing_iff check_8dd29563165c_16 x
example : tests check_8dd29563165c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当公布电子证照应用清单，推广电子证照的社会化应用，推动企业电子印章与电子营业执照同步免费发放。
并列三项任务
-/
def check_8dd29563165c_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "公布电子证照应用清单", "推广电子证照的社会化应用", ["推动企业电子印章与电子营业执照同步免费发放"]⟩
theorem rule_8dd29563165c_18 (x : Record) :
    review check_8dd29563165c_18 x = .missing ↔ gap check_8dd29563165c_18 x :=
  missing_iff check_8dd29563165c_18 x
example : tests check_8dd29563165c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当推动金融机构与市场主体的信息高效精准对接，提高融资服务水平。
并列两项任务
-/
def check_8dd29563165c_24 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推动金融机构与市场主体的信息高效精准对接", "提高融资服务水平", []⟩
theorem rule_8dd29563165c_24 (x : Record) :
    review check_8dd29563165c_24 x = .missing ↔ gap check_8dd29563165c_24 x :=
  missing_iff check_8dd29563165c_24 x
example : tests check_8dd29563165c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其有关部门应当完善科学技术经费投入机制，支持开展科技创新；
并列两项任务
-/
def check_8dd29563165c_27 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "完善科学技术经费投入机制", "支持开展科技创新", []⟩
theorem rule_8dd29563165c_27 (x : Record) :
    review check_8dd29563165c_27 x = .missing ↔ gap check_8dd29563165c_27 x :=
  missing_iff check_8dd29563165c_27 x
example : tests check_8dd29563165c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十八条（节选）　市、县（市、区）人民政府及其有关部门应当加大对知识产权的保护力度，推动建立知识产权快速协同保护机制、维权援助机制。
并列两项任务
-/
def check_8dd29563165c_28 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加大对知识产权的保护力度", "推动建立知识产权快速协同保护机制、维权援助机制", []⟩
theorem rule_8dd29563165c_28 (x : Record) :
    review check_8dd29563165c_28 x = .missing ↔ gap check_8dd29563165c_28 x :=
  missing_iff check_8dd29563165c_28 x
example : tests check_8dd29563165c_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第七条（节选）　市、区人民政府及各工作部门、社会团体、企事业单位、学校、村（居）民委员会应当开展甜城湖保护的宣传教育，提高公民参与保护的意识和能力。
并列两项任务
-/
def check_5df02355e17d_7 : Rule := ⟨"市、区人民政府及各工作部门、社会团体、企事业单位、学校、村（居）民委员会", "开展甜城湖保护的宣传教育", "提高公民参与保护的意识和能力", []⟩
theorem rule_5df02355e17d_7 (x : Record) :
    review check_5df02355e17d_7 x = .missing ↔ gap check_5df02355e17d_7 x :=
  missing_iff check_5df02355e17d_7 x
example : tests check_5df02355e17d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第二十五条（节选）　市、县（市、区）城市管理行政主管部门应当建立生活垃圾清扫保洁制度，明确清扫保洁标准、作业规范、责任区划分等。
并列两项任务
-/
def check_d0bb90d4f38e_25 : Rule := ⟨"市、县（市、区）城市管理行政主管部门", "建立生活垃圾清扫保洁制度", "明确清扫保洁标准、作业规范、责任区划分等", []⟩
theorem rule_d0bb90d4f38e_25 (x : Record) :
    review check_d0bb90d4f38e_25 x = .missing ↔ gap check_d0bb90d4f38e_25 x :=
  missing_iff check_d0bb90d4f38e_25 x
example : tests check_d0bb90d4f38e_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强石窟石刻考古研究、修缮修复、陈列展览、文化创意等专业人才的引进和培养，培育适应本市石窟石刻保护需求的专业人才。
并列两项任务
-/
def check_6023f0a55c06_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强石窟石刻考古研究、修缮修复、陈列展览、文化创意等专业人才的引进和培养", "培育适应本市石窟石刻保护需求的专业人才", []⟩
theorem rule_6023f0a55c06_8 (x : Record) :
    review check_6023f0a55c06_8 x = .missing ↔ gap check_6023f0a55c06_8 x :=
  missing_iff check_6023f0a55c06_8 x
example : tests check_6023f0a55c06_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第二十条（节选）　市、县（市、区）人民政府应当统筹石窟石刻资源的综合利用，组织开展对石窟石刻历史、文化、艺术等方面的挖掘、整理、研究和阐释。
并列两项任务
-/
def check_6023f0a55c06_20 : Rule := ⟨"市、县（市、区）人民政府", "统筹石窟石刻资源的综合利用", "组织开展对石窟石刻历史、文化、艺术等方面的挖掘、整理、研究和阐释", []⟩
theorem rule_6023f0a55c06_20 (x : Record) :
    review check_6023f0a55c06_20 x = .missing ↔ gap check_6023f0a55c06_20 x :=
  missing_iff check_6023f0a55c06_20 x
example : tests check_6023f0a55c06_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第二十四条（节选）　市、县（市、区）人民政府文物主管部门以及石窟石刻保护管理机构应当加强石窟石刻保护的信息化建设，推进数字化采集、存储和展示利用。
并列两项任务
-/
def check_6023f0a55c06_24 : Rule := ⟨"市、县（市、区）人民政府文物主管部门以及石窟石刻保护管理机构", "加强石窟石刻保护的信息化建设", "推进数字化采集、存储和展示利用", []⟩
theorem rule_6023f0a55c06_24 (x : Record) :
    review check_6023f0a55c06_24 x = .missing ↔ gap check_6023f0a55c06_24 x :=
  missing_iff check_6023f0a55c06_24 x
example : tests check_6023f0a55c06_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立健全违法建设地域责任制和日常巡查制度，实施网格化管理，落实巡查责任。
并列三项任务
-/
def check_ba3efecb2ba9_10 : Rule := ⟨"市、县（市、区）人民政府", "建立健全违法建设地域责任制和日常巡查制度", "实施网格化管理", ["落实巡查责任"]⟩
theorem rule_ba3efecb2ba9_10 (x : Record) :
    review check_ba3efecb2ba9_10 x = .missing ↔ gap check_ba3efecb2ba9_10 x :=
  missing_iff check_ba3efecb2ba9_10 x
example : tests check_ba3efecb2ba9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
