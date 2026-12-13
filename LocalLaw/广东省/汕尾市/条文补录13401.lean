import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十一条（节选）　供水、供电、供气、通信等公用企事业单位应当推行公开透明的标准化服务，提供相关延伸服务和一站式服务，简化报装手续，优化办理流程，压缩办理时限，降低报装成本。
机构身份与应办事项记录
-/
def check_485ca466dd1f_21 : Rule :=
  ⟨"供水、供电、供气、通信等公用企事业单位", "推行公开透明的标准化服务，提供相关延伸服务和一站式服务，简化报装手续，优化办理流程，压缩办理时限，降低报装成本", .duty⟩
theorem rule_485ca466dd1f_21 (e : Evidence) :
    review check_485ca466dd1f_21 e = finding check_485ca466dd1f_21.role true ↔ e.sameCase = true ∧
    e.identity check_485ca466dd1f_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_485ca466dd1f_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_485ca466dd1f_21.office check_485ca466dd1f_21.remit = .yes :=
  seen_iff check_485ca466dd1f_21 e
example : tests check_485ca466dd1f_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第十五条（节选）　街道办事处、镇人民政府负责将市容和环境卫生责任区的具体范围和责任要求书面告知责任人，并负责指导、监督、检查市容和环境卫生责任区责任的落实。
机构身份与职责记录
-/
def check_54e14f82404f_15 : Rule :=
  ⟨"街道办事处、镇人民政府", "将市容和环境卫生责任区的具体范围和责任要求书面告知责任人，并负责指导、监督、检查市容和环境卫生责任区责任的落实", .responsible⟩
theorem rule_54e14f82404f_15 (e : Evidence) :
    review check_54e14f82404f_15 e = finding check_54e14f82404f_15.role true ↔ e.sameCase = true ∧
    e.identity check_54e14f82404f_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54e14f82404f_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54e14f82404f_15.office check_54e14f82404f_15.remit = .yes :=
  seen_iff check_54e14f82404f_15 e
example : tests check_54e14f82404f_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十九条（节选）　市、县级人民政府应当发挥汕尾“湾、岛、滩、渔、景、泉”等资源优势，丰富海防文化、疍家文化、妈祖文化内涵，构建以滨海休闲旅游度假为核心，水上运动、滨海观光等为补充的多层次滨海旅游体系，建设红海湾、碣石湾、金町湾、品清湖等滨海文化旅游带。
机构身份与应办事项记录
-/
def check_fb670b6773b9_19 : Rule :=
  ⟨"市、县级人民政府", "发挥汕尾“湾、岛、滩、渔、景、泉”等资源优势，丰富海防文化、疍家文化、妈祖文化内涵，构建以滨海休闲旅游度假为核心，水上运动、滨海观光等为补充的多层次滨海旅游体系，建设红海湾、碣石湾、金町湾、品清湖等滨海文化旅游带", .duty⟩
theorem rule_fb670b6773b9_19 (e : Evidence) :
    review check_fb670b6773b9_19 e = finding check_fb670b6773b9_19.role true ↔ e.sameCase = true ∧
    e.identity check_fb670b6773b9_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb670b6773b9_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb670b6773b9_19.office check_fb670b6773b9_19.remit = .yes :=
  seen_iff check_fb670b6773b9_19 e
example : tests check_fb670b6773b9_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
