import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十四条（节选）　市、县级人民政府应当制定跨境旅游合作区投资优惠政策，鼓励国内外文旅项目落地投资建设。
并列两项任务
-/
def check_cca7a7a95ac1_14 : Rule := ⟨"市、县级人民政府", "制定跨境旅游合作区投资优惠政策", "鼓励国内外文旅项目落地投资建设", []⟩
theorem rule_cca7a7a95ac1_14 (x : Record) :
    review check_cca7a7a95ac1_14 x = .missing ↔ gap check_cca7a7a95ac1_14 x :=
  missing_iff check_cca7a7a95ac1_14 x
example : tests check_cca7a7a95ac1_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第五条（节选）　村（居）民委员会应当协助政府有关部门对农村留守儿童父母开展法治宣传、监护监督和指导，督促农村留守儿童父母履行监护责任；
并列两项任务
-/
def check_7e40c4a6a930_5 : Rule := ⟨"村（居）民委员会", "协助政府有关部门对农村留守儿童父母开展法治宣传、监护监督和指导", "督促农村留守儿童父母履行监护责任", []⟩
theorem rule_7e40c4a6a930_5 (x : Record) :
    review check_7e40c4a6a930_5 x = .missing ↔ gap check_7e40c4a6a930_5 x :=
  missing_iff check_7e40c4a6a930_5 x
example : tests check_7e40c4a6a930_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第十七条（节选）　市、县级人民政府应当发展特色产业，落实税费减免、创业补贴等优惠政策，促进农村留守儿童的父母就近就业创业。
并列三项任务
-/
def check_7e40c4a6a930_17 : Rule := ⟨"市、县级人民政府", "发展特色产业", "落实税费减免、创业补贴等优惠政策", ["促进农村留守儿童的父母就近就业创业"]⟩
theorem rule_7e40c4a6a930_17 (x : Record) :
    review check_7e40c4a6a930_17 x = .missing ↔ gap check_7e40c4a6a930_17 x :=
  missing_iff check_7e40c4a6a930_17 x
example : tests check_7e40c4a6a930_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十二条（节选）　市、县级人民政府应当加强壮族天琴艺术非物质文化遗产代表性项目的代表性传承人管理，建立和完善代表性传承人评选认定、考核评估、动态管理、激励支持等制度，支持代表性传承人依法开展传承活动。
并列三项任务
-/
def check_5f4d92354701_12 : Rule := ⟨"市、县级人民政府", "加强壮族天琴艺术非物质文化遗产代表性项目的代表性传承人管理", "建立和完善代表性传承人评选认定、考核评估、动态管理、激励支持等制度", ["支持代表性传承人依法开展传承活动"]⟩
theorem rule_5f4d92354701_12 (x : Record) :
    review check_5f4d92354701_12 x = .missing ↔ gap check_5f4d92354701_12 x :=
  missing_iff check_5f4d92354701_12 x
example : tests check_5f4d92354701_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第二十条（节选）　市、县级人民政府及其相关部门应当建立崇左壮族天琴艺术品牌保护机制，加强崇左壮族天琴艺术区域公用品牌的保护和利用。
并列两项任务
-/
def check_5f4d92354701_20 : Rule := ⟨"市、县级人民政府及其相关部门", "建立崇左壮族天琴艺术品牌保护机制", "加强崇左壮族天琴艺术区域公用品牌的保护和利用", []⟩
theorem rule_5f4d92354701_20 (x : Record) :
    review check_5f4d92354701_20 x = .missing ↔ gap check_5f4d92354701_20 x :=
  missing_iff check_5f4d92354701_20 x
example : tests check_5f4d92354701_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第二十五条（节选）　市、县级人民政府应当组织开展壮族天琴艺术对外交流活动，促进壮族天琴艺术的国际交流与合作。
并列两项任务
-/
def check_5f4d92354701_25 : Rule := ⟨"市、县级人民政府", "组织开展壮族天琴艺术对外交流活动", "促进壮族天琴艺术的国际交流与合作", []⟩
theorem rule_5f4d92354701_25 (x : Record) :
    review check_5f4d92354701_25 x = .missing ↔ gap check_5f4d92354701_25 x :=
  missing_iff check_5f4d92354701_25 x
example : tests check_5f4d92354701_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十九条（节选）　旅游民宿经营者应当履行消防安全主体责任，组织实施消防安全管理工作。
并列两项任务
-/
def check_9d97705d184e_19 : Rule := ⟨"旅游民宿经营者", "履行消防安全主体责任", "组织实施消防安全管理工作", []⟩
theorem rule_9d97705d184e_19 (x : Record) :
    review check_9d97705d184e_19 x = .missing ↔ gap check_9d97705d184e_19 x :=
  missing_iff check_9d97705d184e_19 x
example : tests check_9d97705d184e_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《崇左市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
原文节选
第四条（节选）　市、县级人民政府应当加强对烟花爆竹燃放管理工作的组织领导，建立烟花爆竹燃放管理联防联控工作机制，统筹协调处理烟花爆竹燃放管理工作中的重大事项。
并列三项任务
-/
def check_44f6fcfbfc76_4 : Rule := ⟨"市、县级人民政府", "加强对烟花爆竹燃放管理工作的组织领导", "建立烟花爆竹燃放管理联防联控工作机制", ["统筹协调处理烟花爆竹燃放管理工作中的重大事项"]⟩
theorem rule_44f6fcfbfc76_4 (x : Record) :
    review check_44f6fcfbfc76_4 x = .missing ↔ gap check_44f6fcfbfc76_4 x :=
  missing_iff check_44f6fcfbfc76_4 x
example : tests check_44f6fcfbfc76_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
