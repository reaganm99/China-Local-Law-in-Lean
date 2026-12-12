import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第三十九条（节选）　村民委员会、农村集体经济组织应当引导农民参与乡村治理，健全村务监督机制，提升乡村治理水平。
并列三项任务
-/
def check_bf45ff4b7389_39 : Rule := ⟨"村民委员会、农村集体经济组织", "引导农民参与乡村治理", "健全村务监督机制", ["提升乡村治理水平"]⟩
theorem rule_bf45ff4b7389_39 (x : Record) :
    review check_bf45ff4b7389_39 x = .missing ↔ gap check_bf45ff4b7389_39 x :=
  missing_iff check_bf45ff4b7389_39 x
example : tests check_bf45ff4b7389_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第九条（节选）　自治区人民代表大会及其常务委员会应当加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_a43a4efdddf9_9 : Rule := ⟨"自治区人民代表大会及其常务委员会", "加强专门委员会和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_a43a4efdddf9_9 (x : Record) :
    review check_a43a4efdddf9_9 x = .missing ↔ gap check_a43a4efdddf9_9 x :=
  missing_iff check_a43a4efdddf9_9 x
example : tests check_a43a4efdddf9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第十二条（节选）　人民检察院应当建立健全参与矛盾纠纷化解工作机制，加强与人民法院、公安机关、司法行政部门等的联动配合，加强检调对接、公益诉讼、刑事和解、民事和解、行政争议实质性化解等工作。
并列三项任务
-/
def check_ddd6bba47abd_12 : Rule := ⟨"人民检察院", "建立健全参与矛盾纠纷化解工作机制", "加强与人民法院、公安机关、司法行政部门等的联动配合", ["加强检调对接、公益诉讼、刑事和解、民事和解、行政争议实质性化解等工作"]⟩
theorem rule_ddd6bba47abd_12 (x : Record) :
    review check_ddd6bba47abd_12 x = .missing ↔ gap check_ddd6bba47abd_12 x :=
  missing_iff check_ddd6bba47abd_12 x
example : tests check_ddd6bba47abd_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二十一条（节选）　劳动人事争议仲裁机构、农村土地承包仲裁机构、民商事仲裁机构应当建立健全仲裁调解机制，发展仲裁调解队伍，提高仲裁调解质量。
并列三项任务
-/
def check_ddd6bba47abd_21 : Rule := ⟨"劳动人事争议仲裁机构、农村土地承包仲裁机构、民商事仲裁机构", "建立健全仲裁调解机制", "发展仲裁调解队伍", ["提高仲裁调解质量"]⟩
theorem rule_ddd6bba47abd_21 (x : Record) :
    review check_ddd6bba47abd_21 x = .missing ↔ gap check_ddd6bba47abd_21 x :=
  missing_iff check_ddd6bba47abd_21 x
example : tests check_ddd6bba47abd_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第四十六条（节选）　人民法院、司法行政等相关单位应当建立健全涉外商事领域调解、仲裁、诉讼有机衔接的矛盾纠纷化解机制，加强国际仲裁中心、国际商事争议化解平台等建设，提供一站式、国际化、便利化争议化解服务，运用国际商事仲裁、国际商事调解等多种方式化解矛盾纠纷。
并列四项任务
-/
def check_ddd6bba47abd_46 : Rule := ⟨"人民法院、司法行政等相关单位", "建立健全涉外商事领域调解、仲裁、诉讼有机衔接的矛盾纠纷化解机制", "加强国际仲裁中心、国际商事争议化解平台等建设", ["提供一站式、国际化、便利化争议化解服务", "运用国际商事仲裁、国际商事调解等多种方式化解矛盾纠纷"]⟩
theorem rule_ddd6bba47abd_46 (x : Record) :
    review check_ddd6bba47abd_46 x = .missing ↔ gap check_ddd6bba47abd_46 x :=
  missing_iff check_ddd6bba47abd_46 x
example : tests check_ddd6bba47abd_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
