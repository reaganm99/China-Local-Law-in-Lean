import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十三条（节选）　辅警不得从事下列工作：（一）办理涉及国家秘密的事项；（二）技术侦察;
按共同前提逐项核对前两项归属
-/
def check_0eed7c43ff5b_13 : Rule :=
  ⟨"辅警不得从事下列工作", .member, "办理涉及国家秘密的事项", "技术侦察"⟩
theorem rule_0eed7c43ff5b_13 (e : Evidence) (i : Position) :
    review check_0eed7c43ff5b_13 e i = .listed ↔
    e.applies check_0eed7c43ff5b_13 i (words check_0eed7c43ff5b_13 i) = .yes ∧
    e.fact check_0eed7c43ff5b_13 i (words check_0eed7c43ff5b_13 i) = .yes :=
  positive_iff check_0eed7c43ff5b_13 e i
example : tests check_0eed7c43ff5b_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第四十三条（节选）　养老机构应当为老年人提供全日制集中住宿和照料护理等养老服务，主要包括下列内容：（一）提供符合老年人居住条件的住房，配备适合老年人安全保护要求的设施、设备以及用具；（二）提供符合食品安全要求、适宜老年人食用、有利于老年人营养平衡、符合民族风俗习惯的膳食；
按共同前提逐项核对前两项归属
-/
def check_452161a4cf5b_43 : Rule :=
  ⟨"养老机构应当为老年人提供全日制集中住宿和照料护理等养老服务，主要包括下列内容", .member, "提供符合老年人居住条件的住房，配备适合老年人安全保护要求的设施、设备以及用具", "提供符合食品安全要求、适宜老年人食用、有利于老年人营养平衡、符合民族风俗习惯的膳食"⟩
theorem rule_452161a4cf5b_43 (e : Evidence) (i : Position) :
    review check_452161a4cf5b_43 e i = .listed ↔
    e.applies check_452161a4cf5b_43 i (words check_452161a4cf5b_43 i) = .yes ∧
    e.fact check_452161a4cf5b_43 i (words check_452161a4cf5b_43 i) = .yes :=
  positive_iff check_452161a4cf5b_43 e i
example : tests check_452161a4cf5b_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第二十条（节选）　申请认定应当提交以下材料：（一）申请表；（二）品种特性、育种过程等的说明材料；
按共同前提逐项核对前两项归属
-/
def check_b2202d0dd9e2_20 : Rule :=
  ⟨"申请认定应当提交以下材料", .member, "申请表", "品种特性、育种过程等的说明材料"⟩
theorem rule_b2202d0dd9e2_20 (e : Evidence) (i : Position) :
    review check_b2202d0dd9e2_20 e i = .listed ↔
    e.applies check_b2202d0dd9e2_20 i (words check_b2202d0dd9e2_20 i) = .yes ∧
    e.fact check_b2202d0dd9e2_20 i (words check_b2202d0dd9e2_20 i) = .yes :=
  positive_iff check_b2202d0dd9e2_20 e i
example : tests check_b2202d0dd9e2_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第二十五条（节选）　市场监管部门和其他有关行政主管部门工作人员在合同监督工作中有下列行为之一，尚不构成犯罪的，依法给予处分：（一）泄露国家秘密、商业秘密、个人隐私；（二）违法实施行政强制措施、行政处罚；
按共同前提逐项核对前两项归属
-/
def check_a9fce0a19e17_25 : Rule :=
  ⟨"市场监管部门和其他有关行政主管部门工作人员在合同监督工作中有下列行为之一，尚不构成犯罪的，依法给予处分", .member, "泄露国家秘密、商业秘密、个人隐私", "违法实施行政强制措施、行政处罚"⟩
theorem rule_a9fce0a19e17_25 (e : Evidence) (i : Position) :
    review check_a9fce0a19e17_25 e i = .listed ↔
    e.applies check_a9fce0a19e17_25 i (words check_a9fce0a19e17_25 i) = .yes ∧
    e.fact check_a9fce0a19e17_25 i (words check_a9fce0a19e17_25 i) = .yes :=
  positive_iff check_a9fce0a19e17_25 e i
example : tests check_a9fce0a19e17_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第十四条（节选）　住房城乡建设、文化和旅游、广电、电影、市场监管、城市管理、应急等部门，应当依法加强对学校及其周边地区建设和生产经营活动的监督管理，及时制止并依法查处下列影响学生人身安全的行为：（一）进行易燃、易爆危险品项目建设或者项目的建设、生产会产生有毒、有害物质等危及学校和学生安全的；（二）依傍学校围墙搭建建（构）筑物的；
按共同前提逐项核对前两项归属
-/
def check_df810be7c986_14 : Rule :=
  ⟨"住房城乡建设、文化和旅游、广电、电影、市场监管、城市管理、应急等部门，应当依法加强对学校及其周边地区建设和生产经营活动的监督管理，及时制止并依法查处下列影响学生人身安全的行为", .member, "进行易燃、易爆危险品项目建设或者项目的建设、生产会产生有毒、有害物质等危及学校和学生安全的", "依傍学校围墙搭建建（构）筑物的"⟩
theorem rule_df810be7c986_14 (e : Evidence) (i : Position) :
    review check_df810be7c986_14 e i = .listed ↔
    e.applies check_df810be7c986_14 i (words check_df810be7c986_14 i) = .yes ∧
    e.fact check_df810be7c986_14 i (words check_df810be7c986_14 i) = .yes :=
  positive_iff check_df810be7c986_14 e i
example : tests check_df810be7c986_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第九条（节选）　水利工程安全管理实行责任制度：（一）各级人民政府按照分级管理原则对水利工程安全负领导责任；（二）县级以上人民政府水行政主管部门对水利工程安全负行业监管责任，对直接管理的水利工程安全负主管责任；
按共同前提逐项核对前两项归属
-/
def check_7a1225cc6167_9 : Rule :=
  ⟨"水利工程安全管理实行责任制度", .member, "各级人民政府按照分级管理原则对水利工程安全负领导责任", "县级以上人民政府水行政主管部门对水利工程安全负行业监管责任，对直接管理的水利工程安全负主管责任"⟩
theorem rule_7a1225cc6167_9 (e : Evidence) (i : Position) :
    review check_7a1225cc6167_9 e i = .listed ↔
    e.applies check_7a1225cc6167_9 i (words check_7a1225cc6167_9 i) = .yes ∧
    e.fact check_7a1225cc6167_9 i (words check_7a1225cc6167_9 i) = .yes :=
  positive_iff check_7a1225cc6167_9 e i
example : tests check_7a1225cc6167_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第七十五条（节选）　发生下列紧急情况之一的，可以依法申请使用维修资金进行维修、更新和改造：（一）电梯经检验检测或者安全评估确认存在严重事故隐患，可能危及人身财产安全；（二）排水设施因坍塌、堵塞、爆裂等造成功能障碍；
按共同前提逐项核对前两项归属
-/
def check_6294190bf7d2_75 : Rule :=
  ⟨"发生下列紧急情况之一的，可以依法申请使用维修资金进行维修、更新和改造", .member, "电梯经检验检测或者安全评估确认存在严重事故隐患，可能危及人身财产安全", "排水设施因坍塌、堵塞、爆裂等造成功能障碍"⟩
theorem rule_6294190bf7d2_75 (e : Evidence) (i : Position) :
    review check_6294190bf7d2_75 e i = .listed ↔
    e.applies check_6294190bf7d2_75 i (words check_6294190bf7d2_75 i) = .yes ∧
    e.fact check_6294190bf7d2_75 i (words check_6294190bf7d2_75 i) = .yes :=
  positive_iff check_6294190bf7d2_75 e i
example : tests check_6294190bf7d2_75 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第十四条（节选）　司法行政部门在矛盾纠纷多元化解工作中应当：（一）负责指导人民调解、行政调解、行业性专业性调解工作，促进各类调解的衔接联动；（二）积极引导仲裁机构、法律援助机构、公证机构、律师事务所、基层法律服务所等法律服务组织和法律工作者、志愿者参与矛盾纠纷预防化解工作；
按共同前提逐项核对前两项归属
-/
def check_5c30ecbae853_14 : Rule :=
  ⟨"司法行政部门在矛盾纠纷多元化解工作中应当", .member, "负责指导人民调解、行政调解、行业性专业性调解工作，促进各类调解的衔接联动", "积极引导仲裁机构、法律援助机构、公证机构、律师事务所、基层法律服务所等法律服务组织和法律工作者、志愿者参与矛盾纠纷预防化解工作"⟩
theorem rule_5c30ecbae853_14 (e : Evidence) (i : Position) :
    review check_5c30ecbae853_14 e i = .listed ↔
    e.applies check_5c30ecbae853_14 i (words check_5c30ecbae853_14 i) = .yes ∧
    e.fact check_5c30ecbae853_14 i (words check_5c30ecbae853_14 i) = .yes :=
  positive_iff check_5c30ecbae853_14 e i
example : tests check_5c30ecbae853_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
