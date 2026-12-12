import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第四条（节选）　市、县（市、区）人民政府应当制定相关政策，鼓励引导社会资本通过招投标、特许经营等方式参与农村生活垃圾的收集、运输和处置，鼓励支持关于农村生活垃圾治理的科技创新和成果运用。
并列三项任务
-/
def check_3b262f58a21a_4 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策", "鼓励引导社会资本通过招投标、特许经营等方式参与农村生活垃圾的收集、运输和处置", ["鼓励支持关于农村生活垃圾治理的科技创新和成果运用"]⟩
theorem rule_3b262f58a21a_4 (x : Record) :
    review check_3b262f58a21a_4 x = .missing ↔ gap check_3b262f58a21a_4 x :=
  missing_iff check_3b262f58a21a_4 x
example : tests check_3b262f58a21a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强对古山寨保护工作的宣传引导，提高全社会的保护意识。
并列两项任务
-/
def check_16098b8f2cf0_8 : Rule := ⟨"市、县（市、区）人民政府", "加强对古山寨保护工作的宣传引导", "提高全社会的保护意识", []⟩
theorem rule_16098b8f2cf0_8 (x : Record) :
    review check_16098b8f2cf0_8 x = .missing ↔ gap check_16098b8f2cf0_8 x :=
  missing_iff check_16098b8f2cf0_8 x
example : tests check_16098b8f2cf0_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第十八条（节选）　餐饮、旅游、物业管理、再生资源回收利用等相关行业协会应当制定本行业生活垃圾分类减量自律规范，督促会员单位落实相关要求。
并列两项任务
-/
def check_c79171b821f6_18 : Rule := ⟨"餐饮、旅游、物业管理、再生资源回收利用等相关行业协会", "制定本行业生活垃圾分类减量自律规范", "督促会员单位落实相关要求", []⟩
theorem rule_c79171b821f6_18 (x : Record) :
    review check_c79171b821f6_18 x = .missing ↔ gap check_c79171b821f6_18 x :=
  missing_iff check_c79171b821f6_18 x
example : tests check_c79171b821f6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立备用水源、应急水源，制定本行政区域饮用水水源水质污染事故应急预案，保障应急状态下的饮用水供应。
并列三项任务
-/
def check_2abe3c5e78cf_28 : Rule := ⟨"市、县（市、区）人民政府", "建立备用水源、应急水源", "制定本行政区域饮用水水源水质污染事故应急预案", ["保障应急状态下的饮用水供应"]⟩
theorem rule_2abe3c5e78cf_28 (x : Record) :
    review check_2abe3c5e78cf_28 x = .missing ↔ gap check_2abe3c5e78cf_28 x :=
  missing_iff check_2abe3c5e78cf_28 x
example : tests check_2abe3c5e78cf_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第三十八条（节选）　县级以上人民政府应当加大财政投入，统筹相关资金用于沮漳河流域保护；
并列两项任务
-/
def check_44290cc1c61a_38 : Rule := ⟨"县级以上人民政府", "加大财政投入", "统筹相关资金用于沮漳河流域保护", []⟩
theorem rule_44290cc1c61a_38 (x : Record) :
    review check_44290cc1c61a_38 x = .missing ↔ gap check_44290cc1c61a_38 x :=
  missing_iff check_44290cc1c61a_38 x
example : tests check_44290cc1c61a_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第三十九条（节选）　县级以上人民政府应当组织生态环境、水行政等主管部门，定期开展沮漳河流域水环境风险调查评估和安全隐患排查；
并列两项任务
-/
def check_44290cc1c61a_39 : Rule := ⟨"县级以上人民政府", "组织生态环境、水行政等主管部门", "定期开展沮漳河流域水环境风险调查评估和安全隐患排查", []⟩
theorem rule_44290cc1c61a_39 (x : Record) :
    review check_44290cc1c61a_39 x = .missing ↔ gap check_44290cc1c61a_39 x :=
  missing_iff check_44290cc1c61a_39 x
example : tests check_44290cc1c61a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强海绵城市科普教育，宣传普及海绵城市理念，鼓励引导全社会积极参与海绵城市建设管理。
并列三项任务
-/
def check_bc82e1c760da_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强海绵城市科普教育", "宣传普及海绵城市理念", ["鼓励引导全社会积极参与海绵城市建设管理"]⟩
theorem rule_bc82e1c760da_6 (x : Record) :
    review check_bc82e1c760da_6 x = .missing ↔ gap check_bc82e1c760da_6 x :=
  missing_iff check_bc82e1c760da_6 x
example : tests check_bc82e1c760da_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第十六条（节选）　市、相关县（市）人民政府农业农村、水行政等部门应当推广先进实用的节水灌溉方式和技术，提高农业用水效率。
并列两项任务
-/
def check_43be02072cd9_16 : Rule := ⟨"市、相关县（市）人民政府农业农村、水行政等部门", "推广先进实用的节水灌溉方式和技术", "提高农业用水效率", []⟩
theorem rule_43be02072cd9_16 (x : Record) :
    review check_43be02072cd9_16 x = .missing ↔ gap check_43be02072cd9_16 x :=
  missing_iff check_43be02072cd9_16 x
example : tests check_43be02072cd9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第二十四条（节选）　市、相关县（市）人民政府文化和旅游主管部门应当做好与长渠相关文物的保护利用和监督管理，提供指导和服务。
并列两项任务
-/
def check_43be02072cd9_24 : Rule := ⟨"市、相关县（市）人民政府文化和旅游主管部门", "做好与长渠相关文物的保护利用和监督管理", "提供指导和服务", []⟩
theorem rule_43be02072cd9_24 (x : Record) :
    review check_43be02072cd9_24 x = .missing ↔ gap check_43be02072cd9_24 x :=
  missing_iff check_43be02072cd9_24 x
example : tests check_43be02072cd9_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第二十五条（节选）　市、相关县（市）人民政府应当加强长渠遗产历史文化的传承、利用，组织开展与长渠遗产有关的灌溉技术、工程管理技术、乡规民俗、历史传说、文献资料等历史文化遗产的发掘、收集、整理、研究和建档等工作。
并列两项任务
-/
def check_43be02072cd9_25 : Rule := ⟨"市、相关县（市）人民政府", "加强长渠遗产历史文化的传承、利用", "组织开展与长渠遗产有关的灌溉技术、工程管理技术、乡规民俗、历史传说、文献资料等历史文化遗产的发掘、收集、整理、研究和建档等工作", []⟩
theorem rule_43be02072cd9_25 (x : Record) :
    review check_43be02072cd9_25 x = .missing ↔ gap check_43be02072cd9_25 x :=
  missing_iff check_43be02072cd9_25 x
example : tests check_43be02072cd9_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强对非物质文化遗产保护工作的宣传，提高全社会的保护意识。
并列两项任务
-/
def check_0211900403ca_7 : Rule := ⟨"市、县（市、区）人民政府", "加强对非物质文化遗产保护工作的宣传", "提高全社会的保护意识", []⟩
theorem rule_0211900403ca_7 (x : Record) :
    review check_0211900403ca_7 x = .missing ↔ gap check_0211900403ca_7 x :=
  missing_iff check_0211900403ca_7 x
example : tests check_0211900403ca_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
