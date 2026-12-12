import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十八条（节选）　鼓励专业化、国际化的医疗、运输等服务机构在自贸试验区开展业务。
鼓励事项
-/
def check_3add263d9e0c_28 : Rule := ⟨.encourage, "", none, "专业化、国际化的医疗、运输等服务机构在自贸试验区开展业务"⟩
theorem rule_3add263d9e0c_28 (e : Evidence) (c : Claim) :
    review check_3add263d9e0c_28 e c = .matchesText ↔ applies check_3add263d9e0c_28 e c :=
  matches_iff check_3add263d9e0c_28 e c
example : tests check_3add263d9e0c_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十二条（节选）　支持重点产业领域科技要素交易中心和产业合作平台建设。
支持事项
-/
def check_3add263d9e0c_42 : Rule := ⟨.support, "", none, "重点产业领域科技要素交易中心和产业合作平台建设"⟩
theorem rule_3add263d9e0c_42 (e : Evidence) (c : Claim) :
    review check_3add263d9e0c_42 e c = .matchesText ↔ applies check_3add263d9e0c_42 e c :=
  matches_iff check_3add263d9e0c_42 e c
example : tests check_3add263d9e0c_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十五条（节选）　支持行业龙头、骨干企业提出重大前沿技术需求并组织联合攻关。
支持事项
-/
def check_3add263d9e0c_45 : Rule := ⟨.support, "", none, "行业龙头、骨干企业提出重大前沿技术需求并组织联合攻关"⟩
theorem rule_3add263d9e0c_45 (e : Evidence) (c : Claim) :
    review check_3add263d9e0c_45 e c = .matchesText ↔ applies check_3add263d9e0c_45 e c :=
  matches_iff check_3add263d9e0c_45 e c
example : tests check_3add263d9e0c_45 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十一条（节选）　支持金融租赁、融资租赁行业发展。
支持事项
-/
def check_3add263d9e0c_51 : Rule := ⟨.support, "", none, "金融租赁、融资租赁行业发展"⟩
theorem rule_3add263d9e0c_51 (e : Evidence) (c : Claim) :
    review check_3add263d9e0c_51 e c = .matchesText ↔ applies check_3add263d9e0c_51 e c :=
  matches_iff check_3add263d9e0c_51 e c
example : tests check_3add263d9e0c_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十一条（节选）　省人民政府支持试验区开展乡村振兴综合改革试点。
支持事项
-/
def check_7fc69fc23cde_11 : Rule := ⟨.support, "省人民政府", none, "试验区开展乡村振兴综合改革试点"⟩
theorem rule_7fc69fc23cde_11 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_11 e c = .matchesText ↔ applies check_7fc69fc23cde_11 e c :=
  matches_iff check_7fc69fc23cde_11 e c
example : tests check_7fc69fc23cde_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十五条（节选）　支持台资企业在试验区内设立全球总部、地区总部以及运营、研发、结算等功能性总部。
支持事项
-/
def check_7fc69fc23cde_15 : Rule := ⟨.support, "", none, "台资企业在试验区内设立全球总部、地区总部以及运营、研发、结算等功能性总部"⟩
theorem rule_7fc69fc23cde_15 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_15 e c = .matchesText ↔ applies check_7fc69fc23cde_15 e c :=
  matches_iff check_7fc69fc23cde_15 e c
example : tests check_7fc69fc23cde_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十七条（节选）　支持台湾地区投资者参与试验区旅游发展。
支持事项
-/
def check_7fc69fc23cde_17 : Rule := ⟨.support, "", none, "台湾地区投资者参与试验区旅游发展"⟩
theorem rule_7fc69fc23cde_17 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_17 e c = .matchesText ↔ applies check_7fc69fc23cde_17 e c :=
  matches_iff check_7fc69fc23cde_17 e c
example : tests check_7fc69fc23cde_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十八条（节选）　支持台湾地区个人、企业或者其他组织依法参与海峡两岸（昆山）农业合作试验区、国家现代农业示范区建设。
支持事项
-/
def check_7fc69fc23cde_18 : Rule := ⟨.support, "", none, "台湾地区个人、企业或者其他组织依法参与海峡两岸（昆山）农业合作试验区、国家现代农业示范区建设"⟩
theorem rule_7fc69fc23cde_18 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_18 e c = .matchesText ↔ applies check_7fc69fc23cde_18 e c :=
  matches_iff check_7fc69fc23cde_18 e c
example : tests check_7fc69fc23cde_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十条（节选）　支持试验区扩大人民币跨境使用。
支持事项
-/
def check_7fc69fc23cde_30 : Rule := ⟨.support, "", none, "试验区扩大人民币跨境使用"⟩
theorem rule_7fc69fc23cde_30 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_30 e c = .matchesText ↔ applies check_7fc69fc23cde_30 e c :=
  matches_iff check_7fc69fc23cde_30 e c
example : tests check_7fc69fc23cde_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十一条（节选）　支持银行优化新型国际贸易结算。
支持事项
-/
def check_7fc69fc23cde_31 : Rule := ⟨.support, "", none, "银行优化新型国际贸易结算"⟩
theorem rule_7fc69fc23cde_31 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_31 e c = .matchesText ↔ applies check_7fc69fc23cde_31 e c :=
  matches_iff check_7fc69fc23cde_31 e c
example : tests check_7fc69fc23cde_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十四条（节选）　支持保险业金融机构开展环境污染责任险、安全生产责任险等促进生态环境保护与安全生产的保险业务。
支持事项
-/
def check_7fc69fc23cde_34 : Rule := ⟨.support, "", none, "保险业金融机构开展环境污染责任险、安全生产责任险等促进生态环境保护与安全生产的保险业务"⟩
theorem rule_7fc69fc23cde_34 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_34 e c = .matchesText ↔ applies check_7fc69fc23cde_34 e c :=
  matches_iff check_7fc69fc23cde_34 e c
example : tests check_7fc69fc23cde_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十九条（节选）　鼓励仲裁机构在试验区设立联系点。
鼓励事项
-/
def check_7fc69fc23cde_49 : Rule := ⟨.encourage, "", none, "仲裁机构在试验区设立联系点"⟩
theorem rule_7fc69fc23cde_49 (e : Evidence) (c : Claim) :
    review check_7fc69fc23cde_49 e c = .matchesText ↔ applies check_7fc69fc23cde_49 e c :=
  matches_iff check_7fc69fc23cde_49 e c
example : tests check_7fc69fc23cde_49 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第九条（节选）　鼓励和支持各类继续教育培训机构依法开展继续教育活动。
鼓励与支持事项
-/
def check_f57fb986f099_9 : Rule := ⟨.both, "", none, "各类继续教育培训机构依法开展继续教育活动"⟩
theorem rule_f57fb986f099_9 (e : Evidence) (c : Claim) :
    review check_f57fb986f099_9 e c = .matchesText ↔ applies check_f57fb986f099_9 e c :=
  matches_iff check_f57fb986f099_9 e c
example : tests check_f57fb986f099_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第二十三条（节选）　鼓励境内外的企业事业单位和其他社会组织及个人对继续教育提供资助和捐赠。
鼓励事项
-/
def check_f57fb986f099_23 : Rule := ⟨.encourage, "", none, "境内外的企业事业单位和其他社会组织及个人对继续教育提供资助和捐赠"⟩
theorem rule_f57fb986f099_23 (e : Evidence) (c : Claim) :
    review check_f57fb986f099_23 e c = .matchesText ↔ applies check_f57fb986f099_23 e c :=
  matches_iff check_f57fb986f099_23 e c
example : tests check_f57fb986f099_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第十四条（节选）　鼓励担保机构优先为专利技术产业化项目提供融资担保。
鼓励事项
-/
def check_7a93a91a588b_14 : Rule := ⟨.encourage, "", none, "担保机构优先为专利技术产业化项目提供融资担保"⟩
theorem rule_7a93a91a588b_14 (e : Evidence) (c : Claim) :
    review check_7a93a91a588b_14 e c = .matchesText ↔ applies check_7a93a91a588b_14 e c :=
  matches_iff check_7a93a91a588b_14 e c
example : tests check_7a93a91a588b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第十六条（节选）　鼓励和支持企业、事业单位增加研究开发专利技术及产品的投入。
鼓励与支持事项
-/
def check_7a93a91a588b_16 : Rule := ⟨.both, "", none, "企业、事业单位增加研究开发专利技术及产品的投入"⟩
theorem rule_7a93a91a588b_16 (e : Evidence) (c : Claim) :
    review check_7a93a91a588b_16 e c = .matchesText ↔ applies check_7a93a91a588b_16 e c :=
  matches_iff check_7a93a91a588b_16 e c
example : tests check_7a93a91a588b_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第十条（节选）　鼓励社会力量举办各种类型的中医医疗机构。
鼓励事项
-/
def check_ce5961234a58_10 : Rule := ⟨.encourage, "", none, "社会力量举办各种类型的中医医疗机构"⟩
theorem rule_ce5961234a58_10 (e : Evidence) (c : Claim) :
    review check_ce5961234a58_10 e c = .matchesText ↔ applies check_ce5961234a58_10 e c :=
  matches_iff check_ce5961234a58_10 e c
example : tests check_ce5961234a58_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第五十条（节选）　鼓励组织和个人捐献具有科学研究和应用价值的中医药文献、秘方、验方、诊疗方法和技术。
鼓励事项
-/
def check_ce5961234a58_50 : Rule := ⟨.encourage, "", none, "组织和个人捐献具有科学研究和应用价值的中医药文献、秘方、验方、诊疗方法和技术"⟩
theorem rule_ce5961234a58_50 (e : Evidence) (c : Claim) :
    review check_ce5961234a58_50 e c = .matchesText ↔ applies check_ce5961234a58_50 e c :=
  matches_iff check_ce5961234a58_50 e c
example : tests check_ce5961234a58_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第五十六条（节选）　鼓励开发中医药特色课程和校本教材。
鼓励事项
-/
def check_ce5961234a58_56 : Rule := ⟨.encourage, "", none, "开发中医药特色课程和校本教材"⟩
theorem rule_ce5961234a58_56 (e : Evidence) (c : Claim) :
    review check_ce5961234a58_56 e c = .matchesText ↔ applies check_ce5961234a58_56 e c :=
  matches_iff check_ce5961234a58_56 e c
example : tests check_ce5961234a58_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第五十七条（节选）　鼓励和支持开展中医药国际交流和服务贸易。
鼓励与支持事项
-/
def check_ce5961234a58_57 : Rule := ⟨.both, "", none, "开展中医药国际交流和服务贸易"⟩
theorem rule_ce5961234a58_57 (e : Evidence) (c : Claim) :
    review check_ce5961234a58_57 e c = .matchesText ↔ applies check_ce5961234a58_57 e c :=
  matches_iff check_ce5961234a58_57 e c
example : tests check_ce5961234a58_57 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第六十条（节选）　鼓励设立政府引导、社会资本参与、市场化运作的中医药发展基金。
鼓励事项
-/
def check_ce5961234a58_60 : Rule := ⟨.encourage, "", none, "设立政府引导、社会资本参与、市场化运作的中医药发展基金"⟩
theorem rule_ce5961234a58_60 (e : Evidence) (c : Claim) :
    review check_ce5961234a58_60 e c = .matchesText ↔ applies check_ce5961234a58_60 e c :=
  matches_iff check_ce5961234a58_60 e c
example : tests check_ce5961234a58_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第六十七条（节选）　鼓励符合条件的中医药专家积极参加与中医药有关的评审、评估和鉴定活动。
鼓励事项
-/
def check_ce5961234a58_67 : Rule := ⟨.encourage, "", some "符合条件的", "中医药专家积极参加与中医药有关的评审、评估和鉴定活动"⟩
theorem rule_ce5961234a58_67 (e : Evidence) (c : Claim) :
    review check_ce5961234a58_67 e c = .matchesText ↔ applies check_ce5961234a58_67 e c :=
  matches_iff check_ce5961234a58_67 e c
example : tests check_ce5961234a58_67 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第十七条（节选）　鼓励、支持银行业金融机构、非存款类放贷组织等建立单独的中小企业信贷业务考核激励机制。
鼓励与支持事项
-/
def check_9d2013bf8d66_17 : Rule := ⟨.both, "", none, "银行业金融机构、非存款类放贷组织等建立单独的中小企业信贷业务考核激励机制"⟩
theorem rule_9d2013bf8d66_17 (e : Evidence) (c : Claim) :
    review check_9d2013bf8d66_17 e c = .matchesText ↔ applies check_9d2013bf8d66_17 e c :=
  matches_iff check_9d2013bf8d66_17 e c
example : tests check_9d2013bf8d66_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第十九条（节选）　支持有条件的中小企业通过股权、债权、股债结合等法律、法规允许的方式融资。
支持事项
-/
def check_9d2013bf8d66_19 : Rule := ⟨.support, "", some "有条件的", "中小企业通过股权、债权、股债结合等法律、法规允许的方式融资"⟩
theorem rule_9d2013bf8d66_19 (e : Evidence) (c : Claim) :
    review check_9d2013bf8d66_19 e c = .matchesText ↔ applies check_9d2013bf8d66_19 e c :=
  matches_iff check_9d2013bf8d66_19 e c
example : tests check_9d2013bf8d66_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第三十三条（节选）　鼓励中小企业实施技术改造和创新。
鼓励事项
-/
def check_9d2013bf8d66_33 : Rule := ⟨.encourage, "", none, "中小企业实施技术改造和创新"⟩
theorem rule_9d2013bf8d66_33 (e : Evidence) (c : Claim) :
    review check_9d2013bf8d66_33 e c = .matchesText ↔ applies check_9d2013bf8d66_33 e c :=
  matches_iff check_9d2013bf8d66_33 e c
example : tests check_9d2013bf8d66_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第三十六条（节选）　鼓励以知识产权等无形资产作价出资创办中小企业。
鼓励事项
-/
def check_9d2013bf8d66_36 : Rule := ⟨.encourage, "", none, "以知识产权等无形资产作价出资创办中小企业"⟩
theorem rule_9d2013bf8d66_36 (e : Evidence) (c : Claim) :
    review check_9d2013bf8d66_36 e c = .matchesText ↔ applies check_9d2013bf8d66_36 e c :=
  matches_iff check_9d2013bf8d66_36 e c
example : tests check_9d2013bf8d66_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第八十二条（节选）　鼓励县（市、区）、乡镇、村参与创建乡村振兴示范县、示范乡镇、示范村。
鼓励事项
-/
def check_5137605e8517_82 : Rule := ⟨.encourage, "", none, "县（市、区）、乡镇、村参与创建乡村振兴示范县、示范乡镇、示范村"⟩
theorem rule_5137605e8517_82 (e : Evidence) (c : Claim) :
    review check_5137605e8517_82 e c = .matchesText ↔ applies check_5137605e8517_82 e c :=
  matches_iff check_5137605e8517_82 e c
example : tests check_5137605e8517_82 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第十二条（节选）　支持省产研院为其工作人员建立企业年金。
支持事项
-/
def check_ac22b8742974_12 : Rule := ⟨.support, "", none, "省产研院为其工作人员建立企业年金"⟩
theorem rule_ac22b8742974_12 (e : Evidence) (c : Claim) :
    review check_ac22b8742974_12 e c = .matchesText ↔ applies check_ac22b8742974_12 e c :=
  matches_iff check_ac22b8742974_12 e c
example : tests check_ac22b8742974_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第十七条（节选）　鼓励探索行业龙头企业出资并提出技术研发需求、省产研院匹配资金、整合境内外研发资源的关键核心技术攻关机制。
鼓励事项
-/
def check_ac22b8742974_17 : Rule := ⟨.encourage, "", none, "探索行业龙头企业出资并提出技术研发需求、省产研院匹配资金、整合境内外研发资源的关键核心技术攻关机制"⟩
theorem rule_ac22b8742974_17 (e : Evidence) (c : Claim) :
    review check_ac22b8742974_17 e c = .matchesText ↔ applies check_ac22b8742974_17 e c :=
  matches_iff check_ac22b8742974_17 e c
example : tests check_ac22b8742974_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第三十一条（节选）　鼓励人力资源服务行业协会、人力资源服务机构等参与制定国际标准、国家标准、行业标准、地方标准和团体标准。
鼓励事项
-/
def check_4ca68e2d3199_31 : Rule := ⟨.encourage, "", none, "人力资源服务行业协会、人力资源服务机构等参与制定国际标准、国家标准、行业标准、地方标准和团体标准"⟩
theorem rule_4ca68e2d3199_31 (e : Evidence) (c : Claim) :
    review check_4ca68e2d3199_31 e c = .matchesText ↔ applies check_4ca68e2d3199_31 e c :=
  matches_iff check_4ca68e2d3199_31 e c
example : tests check_4ca68e2d3199_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第十六条（节选）　鼓励市场主体引进各类专业技术人才。
鼓励事项
-/
def check_db1269d466ad_16 : Rule := ⟨.encourage, "", none, "市场主体引进各类专业技术人才"⟩
theorem rule_db1269d466ad_16 (e : Evidence) (c : Claim) :
    review check_db1269d466ad_16 e c = .matchesText ↔ applies check_db1269d466ad_16 e c :=
  matches_iff check_db1269d466ad_16 e c
example : tests check_db1269d466ad_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第六十条（节选）　鼓励市场主体在生产经营活动中使用信用信息、信用评价结果。
鼓励事项
-/
def check_db1269d466ad_60 : Rule := ⟨.encourage, "", none, "市场主体在生产经营活动中使用信用信息、信用评价结果"⟩
theorem rule_db1269d466ad_60 (e : Evidence) (c : Claim) :
    review check_db1269d466ad_60 e c = .matchesText ↔ applies check_db1269d466ad_60 e c :=
  matches_iff check_db1269d466ad_60 e c
example : tests check_db1269d466ad_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第五条（节选）　鼓励、支持公民、法人和其他组织参与传统工艺美术保护、发展工作。
鼓励与支持事项
-/
def check_3a6dba065945_5 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与传统工艺美术保护、发展工作"⟩
theorem rule_3a6dba065945_5 (e : Evidence) (c : Claim) :
    review check_3a6dba065945_5 e c = .matchesText ↔ applies check_3a6dba065945_5 e c :=
  matches_iff check_3a6dba065945_5 e c
example : tests check_3a6dba065945_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第十二条（节选）　鼓励传统工艺美术生产经营者、社会组织或者个人向专业场馆捐赠传统工艺美术优秀代表作品。
鼓励事项
-/
def check_3a6dba065945_12 : Rule := ⟨.encourage, "", none, "传统工艺美术生产经营者、社会组织或者个人向专业场馆捐赠传统工艺美术优秀代表作品"⟩
theorem rule_3a6dba065945_12 (e : Evidence) (c : Claim) :
    review check_3a6dba065945_12 e c = .matchesText ↔ applies check_3a6dba065945_12 e c :=
  matches_iff check_3a6dba065945_12 e c
example : tests check_3a6dba065945_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第十八条（节选）　鼓励各类市场主体投资经营传统工艺美术。
鼓励事项
-/
def check_3a6dba065945_18 : Rule := ⟨.encourage, "", none, "各类市场主体投资经营传统工艺美术"⟩
theorem rule_3a6dba065945_18 (e : Evidence) (c : Claim) :
    review check_3a6dba065945_18 e c = .matchesText ↔ applies check_3a6dba065945_18 e c :=
  matches_iff check_3a6dba065945_18 e c
example : tests check_3a6dba065945_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第二十条（节选）　支持有条件的高等学校、职业学校（含技工院校）设置传统工艺美术相关专业。
支持事项
-/
def check_3a6dba065945_20 : Rule := ⟨.support, "", some "有条件的", "高等学校、职业学校（含技工院校）设置传统工艺美术相关专业"⟩
theorem rule_3a6dba065945_20 (e : Evidence) (c : Claim) :
    review check_3a6dba065945_20 e c = .matchesText ↔ applies check_3a6dba065945_20 e c :=
  matches_iff check_3a6dba065945_20 e c
example : tests check_3a6dba065945_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第二十三条（节选）　鼓励在外商投资过程中基于自愿原则和商业规则开展技术合作；
鼓励事项
-/
def check_1c670f310d5c_23 : Rule := ⟨.encourage, "", none, "在外商投资过程中基于自愿原则和商业规则开展技术合作"⟩
theorem rule_1c670f310d5c_23 (e : Evidence) (c : Claim) :
    review check_1c670f310d5c_23 e c = .matchesText ↔ applies check_1c670f310d5c_23 e c :=
  matches_iff check_1c670f310d5c_23 e c
example : tests check_1c670f310d5c_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第三十四条（节选）　鼓励金融机构为外商投资企业提供多渠道融资。
鼓励事项
-/
def check_1c670f310d5c_34 : Rule := ⟨.encourage, "", none, "金融机构为外商投资企业提供多渠道融资"⟩
theorem rule_1c670f310d5c_34 (e : Evidence) (c : Claim) :
    review check_1c670f310d5c_34 e c = .matchesText ↔ applies check_1c670f310d5c_34 e c :=
  matches_iff check_1c670f310d5c_34 e c
example : tests check_1c670f310d5c_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第三十四条（节选）　鼓励有条件的地方依法将最低生活保障金、特困人员救助供养、临时救助等政务服务事项的审批权限下放到乡镇（街道）。
鼓励事项
-/
def check_7f9882335c0b_34 : Rule := ⟨.encourage, "", some "有条件的", "地方依法将最低生活保障金、特困人员救助供养、临时救助等政务服务事项的审批权限下放到乡镇（街道）"⟩
theorem rule_7f9882335c0b_34 (e : Evidence) (c : Claim) :
    review check_7f9882335c0b_34 e c = .matchesText ↔ applies check_7f9882335c0b_34 e c :=
  matches_iff check_7f9882335c0b_34 e c
example : tests check_7f9882335c0b_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十七条（节选）　支持担保机构或者保险机构为先使用后付费方式转化科技成果提供担保或者保险服务。
支持事项
-/
def check_dffa907e08c8_17 : Rule := ⟨.support, "", none, "担保机构或者保险机构为先使用后付费方式转化科技成果提供担保或者保险服务"⟩
theorem rule_dffa907e08c8_17 (e : Evidence) (c : Claim) :
    review check_dffa907e08c8_17 e c = .matchesText ↔ applies check_dffa907e08c8_17 e c :=
  matches_iff check_dffa907e08c8_17 e c
example : tests check_dffa907e08c8_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第五十条（节选）　鼓励符合条件的上市科技型企业通过增发股份、并购重组等方式扩大资本规模。
鼓励事项
-/
def check_dffa907e08c8_50 : Rule := ⟨.encourage, "", some "符合条件的", "上市科技型企业通过增发股份、并购重组等方式扩大资本规模"⟩
theorem rule_dffa907e08c8_50 (e : Evidence) (c : Claim) :
    review check_dffa907e08c8_50 e c = .matchesText ↔ applies check_dffa907e08c8_50 e c :=
  matches_iff check_dffa907e08c8_50 e c
example : tests check_dffa907e08c8_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十条（节选）　支持在示范区建立金融信息共享合作机制。
支持事项
-/
def check_49cd1e9671ef_40 : Rule := ⟨.support, "", none, "在示范区建立金融信息共享合作机制"⟩
theorem rule_49cd1e9671ef_40 (e : Evidence) (c : Claim) :
    review check_49cd1e9671ef_40 e c = .matchesText ↔ applies check_49cd1e9671ef_40 e c :=
  matches_iff check_49cd1e9671ef_40 e c
example : tests check_49cd1e9671ef_40 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第四十一条（节选）　支持示范区推进知识产权跨区域联合保护和公共服务一体化。
支持事项
-/
def check_49cd1e9671ef_41 : Rule := ⟨.support, "", none, "示范区推进知识产权跨区域联合保护和公共服务一体化"⟩
theorem rule_49cd1e9671ef_41 (e : Evidence) (c : Claim) :
    review check_49cd1e9671ef_41 e c = .matchesText ↔ applies check_49cd1e9671ef_41 e c :=
  matches_iff check_49cd1e9671ef_41 e c
example : tests check_49cd1e9671ef_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十六条（节选）　鼓励金融机构、融资性担保机构和其他金融企业为华侨投资者提供金融服务。
鼓励事项
-/
def check_1787c6279cac_16 : Rule := ⟨.encourage, "", none, "金融机构、融资性担保机构和其他金融企业为华侨投资者提供金融服务"⟩
theorem rule_1787c6279cac_16 (e : Evidence) (c : Claim) :
    review check_1787c6279cac_16 e c = .matchesText ↔ applies check_1787c6279cac_16 e c :=
  matches_iff check_1787c6279cac_16 e c
example : tests check_1787c6279cac_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第二十九条（节选）　鼓励各级侨务主管部门、侨联、华侨投资者团体和各类法律服务机构为华侨投资者提供法律咨询、政策分析、风险防范、法律援助等服务。
鼓励事项
-/
def check_1787c6279cac_29 : Rule := ⟨.encourage, "", none, "各级侨务主管部门、侨联、华侨投资者团体和各类法律服务机构为华侨投资者提供法律咨询、政策分析、风险防范、法律援助等服务"⟩
theorem rule_1787c6279cac_29 (e : Evidence) (c : Claim) :
    review check_1787c6279cac_29 e c = .matchesText ↔ applies check_1787c6279cac_29 e c :=
  matches_iff check_1787c6279cac_29 e c
example : tests check_1787c6279cac_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十条（节选）　鼓励港澳投资者参与本省建设具有全球影响力的产业科技创新中心、具有国际竞争力的先进制造业基地、具有世界聚合力的双向开放枢纽。
鼓励事项
-/
def check_9387840c209b_10 : Rule := ⟨.encourage, "", none, "港澳投资者参与本省建设具有全球影响力的产业科技创新中心、具有国际竞争力的先进制造业基地、具有世界聚合力的双向开放枢纽"⟩
theorem rule_9387840c209b_10 (e : Evidence) (c : Claim) :
    review check_9387840c209b_10 e c = .matchesText ↔ applies check_9387840c209b_10 e c :=
  matches_iff check_9387840c209b_10 e c
example : tests check_9387840c209b_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十四条（节选）　鼓励港澳投资者和本省投资机构按照市场化原则依法联合设立产业投资基金。
鼓励事项
-/
def check_9387840c209b_14 : Rule := ⟨.encourage, "", none, "港澳投资者和本省投资机构按照市场化原则依法联合设立产业投资基金"⟩
theorem rule_9387840c209b_14 (e : Evidence) (c : Claim) :
    review check_9387840c209b_14 e c = .matchesText ↔ applies check_9387840c209b_14 e c :=
  matches_iff check_9387840c209b_14 e c
example : tests check_9387840c209b_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二十一条（节选）　鼓励港澳投资企业承担或者参与省级和国家级创新平台建设。
鼓励事项
-/
def check_9387840c209b_21 : Rule := ⟨.encourage, "", none, "港澳投资企业承担或者参与省级和国家级创新平台建设"⟩
theorem rule_9387840c209b_21 (e : Evidence) (c : Claim) :
    review check_9387840c209b_21 e c = .matchesText ↔ applies check_9387840c209b_21 e c :=
  matches_iff check_9387840c209b_21 e c
example : tests check_9387840c209b_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二十二条（节选）　鼓励港澳投资者在本省设立跨国（境）公司地区总部和功能性机构。
鼓励事项
-/
def check_9387840c209b_22 : Rule := ⟨.encourage, "", none, "港澳投资者在本省设立跨国（境）公司地区总部和功能性机构"⟩
theorem rule_9387840c209b_22 (e : Evidence) (c : Claim) :
    review check_9387840c209b_22 e c = .matchesText ↔ applies check_9387840c209b_22 e c :=
  matches_iff check_9387840c209b_22 e c
example : tests check_9387840c209b_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二十七条（节选）　鼓励金融机构为港澳投资企业提供知识产权质押融资、风险投资、证券化、信托融资等金融服务。
鼓励事项
-/
def check_9387840c209b_27 : Rule := ⟨.encourage, "", none, "金融机构为港澳投资企业提供知识产权质押融资、风险投资、证券化、信托融资等金融服务"⟩
theorem rule_9387840c209b_27 (e : Evidence) (c : Claim) :
    review check_9387840c209b_27 e c = .matchesText ↔ applies check_9387840c209b_27 e c :=
  matches_iff check_9387840c209b_27 e c
example : tests check_9387840c209b_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十九条（节选）　鼓励港澳投资者和港澳投资企业、个体工商户在投资过程中基于自愿原则和商业规则开展技术合作。
鼓励事项
-/
def check_9387840c209b_39 : Rule := ⟨.encourage, "", none, "港澳投资者和港澳投资企业、个体工商户在投资过程中基于自愿原则和商业规则开展技术合作"⟩
theorem rule_9387840c209b_39 (e : Evidence) (c : Claim) :
    review check_9387840c209b_39 e c = .matchesText ↔ applies check_9387840c209b_39 e c :=
  matches_iff check_9387840c209b_39 e c
example : tests check_9387840c209b_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第十六条（节选）　鼓励有条件的地方和社会力量投资建设宜兴陶瓷主题博物馆、陈列馆、艺术馆、大师工作室等展示体验平台。
鼓励事项
-/
def check_31fb58e69907_16 : Rule := ⟨.encourage, "", some "有条件的", "地方和社会力量投资建设宜兴陶瓷主题博物馆、陈列馆、艺术馆、大师工作室等展示体验平台"⟩
theorem rule_31fb58e69907_16 (e : Evidence) (c : Claim) :
    review check_31fb58e69907_16 e c = .matchesText ↔ applies check_31fb58e69907_16 e c :=
  matches_iff check_31fb58e69907_16 e c
example : tests check_31fb58e69907_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第十五条（节选）　鼓励企业事业单位、其他组织和个人依照《中华人民共和国公益事业捐赠法》自愿无偿向全民健身事业捐赠资金或者设施。
鼓励事项
-/
def check_1e18a7c7c51a_15 : Rule := ⟨.encourage, "", none, "企业事业单位、其他组织和个人依照《中华人民共和国公益事业捐赠法》自愿无偿向全民健身事业捐赠资金或者设施"⟩
theorem rule_1e18a7c7c51a_15 (e : Evidence) (c : Claim) :
    review check_1e18a7c7c51a_15 e c = .matchesText ↔ applies check_1e18a7c7c51a_15 e c :=
  matches_iff check_1e18a7c7c51a_15 e c
example : tests check_1e18a7c7c51a_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第二十条（节选）　鼓励企业事业单位和个人兴办面向大众的体育健身服务经营实体。
鼓励事项
-/
def check_1e18a7c7c51a_20 : Rule := ⟨.encourage, "", none, "企业事业单位和个人兴办面向大众的体育健身服务经营实体"⟩
theorem rule_1e18a7c7c51a_20 (e : Evidence) (c : Claim) :
    review check_1e18a7c7c51a_20 e c = .matchesText ↔ applies check_1e18a7c7c51a_20 e c :=
  matches_iff check_1e18a7c7c51a_20 e c
example : tests check_1e18a7c7c51a_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第二十八条（节选）　支持有条件的地区单独或者以设置公共图书馆分馆的形式设立少年儿童图书馆。
支持事项
-/
def check_4e288de2f90d_28 : Rule := ⟨.support, "", some "有条件的", "地区单独或者以设置公共图书馆分馆的形式设立少年儿童图书馆"⟩
theorem rule_4e288de2f90d_28 (e : Evidence) (c : Claim) :
    review check_4e288de2f90d_28 e c = .matchesText ↔ applies check_4e288de2f90d_28 e c :=
  matches_iff check_4e288de2f90d_28 e c
example : tests check_4e288de2f90d_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三十五条（节选）　支持有条件的公共图书馆建设互动式、服务式、场景式数字阅读空间。
支持事项
-/
def check_4e288de2f90d_35 : Rule := ⟨.support, "", some "有条件的", "公共图书馆建设互动式、服务式、场景式数字阅读空间"⟩
theorem rule_4e288de2f90d_35 (e : Evidence) (c : Claim) :
    review check_4e288de2f90d_35 e c = .matchesText ↔ applies check_4e288de2f90d_35 e c :=
  matches_iff check_4e288de2f90d_35 e c
example : tests check_4e288de2f90d_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三十七条（节选）　鼓励公共图书馆开展学术研讨、人才培养、文献交换等方面的国际交流与合作。
鼓励事项
-/
def check_4e288de2f90d_37 : Rule := ⟨.encourage, "", none, "公共图书馆开展学术研讨、人才培养、文献交换等方面的国际交流与合作"⟩
theorem rule_4e288de2f90d_37 (e : Evidence) (c : Claim) :
    review check_4e288de2f90d_37 e c = .matchesText ↔ applies check_4e288de2f90d_37 e c :=
  matches_iff check_4e288de2f90d_37 e c
example : tests check_4e288de2f90d_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第四十一条（节选）　鼓励公民、法人和其他组织参与公共图书馆志愿服务。
鼓励事项
-/
def check_4e288de2f90d_41 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与公共图书馆志愿服务"⟩
theorem rule_4e288de2f90d_41 (e : Evidence) (c : Claim) :
    review check_4e288de2f90d_41 e c = .matchesText ↔ applies check_4e288de2f90d_41 e c :=
  matches_iff check_4e288de2f90d_41 e c
example : tests check_4e288de2f90d_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织向公众提供公共文化设施和公共文化产品、文化活动及相关文化服务。
鼓励与支持事项
-/
def check_17f09cc88a5e_9 : Rule := ⟨.both, "", none, "公民、法人和其他组织向公众提供公共文化设施和公共文化产品、文化活动及相关文化服务"⟩
theorem rule_17f09cc88a5e_9 (e : Evidence) (c : Claim) :
    review check_17f09cc88a5e_9 e c = .matchesText ↔ applies check_17f09cc88a5e_9 e c :=
  matches_iff check_17f09cc88a5e_9 e c
example : tests check_17f09cc88a5e_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第十四条（节选）　鼓励机关、学校、企业事业单位的文化设施向社会开放。
鼓励事项
-/
def check_17f09cc88a5e_14 : Rule := ⟨.encourage, "", none, "机关、学校、企业事业单位的文化设施向社会开放"⟩
theorem rule_17f09cc88a5e_14 (e : Evidence) (c : Claim) :
    review check_17f09cc88a5e_14 e c = .matchesText ↔ applies check_17f09cc88a5e_14 e c :=
  matches_iff check_17f09cc88a5e_14 e c
example : tests check_17f09cc88a5e_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第四十条（节选）　鼓励用人单位招录有良好公共法律服务志愿服务记录的志愿者。
鼓励事项
-/
def check_0c30386814eb_40 : Rule := ⟨.encourage, "", none, "用人单位招录有良好公共法律服务志愿服务记录的志愿者"⟩
theorem rule_0c30386814eb_40 (e : Evidence) (c : Claim) :
    review check_0c30386814eb_40 e c = .matchesText ↔ applies check_0c30386814eb_40 e c :=
  matches_iff check_0c30386814eb_40 e c
example : tests check_0c30386814eb_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第四十一条（节选）　鼓励地方各级人民政府、有关部门和单位等将参与公共法律服务情况作为购买法律服务的重要参考因素。
鼓励事项
-/
def check_0c30386814eb_41 : Rule := ⟨.encourage, "", none, "地方各级人民政府、有关部门和单位等将参与公共法律服务情况作为购买法律服务的重要参考因素"⟩
theorem rule_0c30386814eb_41 (e : Evidence) (c : Claim) :
    review check_0c30386814eb_41 e c = .matchesText ↔ applies check_0c30386814eb_41 e c :=
  matches_iff check_0c30386814eb_41 e c
example : tests check_0c30386814eb_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第七条（节选）　支持老年人组织、慈善组织、志愿服务组织等社会组织在养老服务工作中发挥积极作用。
支持事项
-/
def check_56e31841522b_7 : Rule := ⟨.support, "", none, "老年人组织、慈善组织、志愿服务组织等社会组织在养老服务工作中发挥积极作用"⟩
theorem rule_56e31841522b_7 (e : Evidence) (c : Claim) :
    review check_56e31841522b_7 e c = .matchesText ↔ applies check_56e31841522b_7 e c :=
  matches_iff check_56e31841522b_7 e c
example : tests check_56e31841522b_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第五十九条（节选）　鼓励有条件的地区加大优惠力度。
鼓励事项
-/
def check_56e31841522b_59 : Rule := ⟨.encourage, "", some "有条件的", "地区加大优惠力度"⟩
theorem rule_56e31841522b_59 (e : Evidence) (c : Claim) :
    review check_56e31841522b_59 e c = .matchesText ↔ applies check_56e31841522b_59 e c :=
  matches_iff check_56e31841522b_59 e c
example : tests check_56e31841522b_59 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第六条（节选）　鼓励和支持开发、生产、推广、应用先进适用、安全可靠、节能环保的农业机械。
鼓励与支持事项
-/
def check_911b9463b56c_6 : Rule := ⟨.both, "", none, "开发、生产、推广、应用先进适用、安全可靠、节能环保的农业机械"⟩
theorem rule_911b9463b56c_6 (e : Evidence) (c : Claim) :
    review check_911b9463b56c_6 e c = .matchesText ↔ applies check_911b9463b56c_6 e c :=
  matches_iff check_911b9463b56c_6 e c
example : tests check_911b9463b56c_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第二十九条（节选）　鼓励农业机械报废更新。
鼓励事项
-/
def check_6b293e4f4efd_29 : Rule := ⟨.encourage, "", none, "农业机械报废更新"⟩
theorem rule_6b293e4f4efd_29 (e : Evidence) (c : Claim) :
    review check_6b293e4f4efd_29 e c = .matchesText ↔ applies check_6b293e4f4efd_29 e c :=
  matches_iff check_6b293e4f4efd_29 e c
example : tests check_6b293e4f4efd_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第十九条（节选）　鼓励农村公路的设计、施工和验收后一定时期养护任务采用整体发包等模式。
鼓励事项
-/
def check_d1053381eeca_19 : Rule := ⟨.encourage, "", none, "农村公路的设计、施工和验收后一定时期养护任务采用整体发包等模式"⟩
theorem rule_d1053381eeca_19 (e : Evidence) (c : Claim) :
    review check_d1053381eeca_19 e c = .matchesText ↔ applies check_d1053381eeca_19 e c :=
  matches_iff check_d1053381eeca_19 e c
example : tests check_d1053381eeca_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第二十五条（节选）　鼓励农民专业合作社依法参与实施农村土地整治、高标准农田建设、农业技术推广、农业社会化服务、现代农业产业园等涉农项目。
鼓励事项
-/
def check_fdf7ffda665f_25 : Rule := ⟨.encourage, "", none, "农民专业合作社依法参与实施农村土地整治、高标准农田建设、农业技术推广、农业社会化服务、现代农业产业园等涉农项目"⟩
theorem rule_fdf7ffda665f_25 (e : Evidence) (c : Claim) :
    review check_fdf7ffda665f_25 e c = .matchesText ↔ applies check_fdf7ffda665f_25 e c :=
  matches_iff check_fdf7ffda665f_25 e c
example : tests check_fdf7ffda665f_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第三十五条（节选）　鼓励农民专业合作社依法开展互助保险。
鼓励事项
-/
def check_fdf7ffda665f_35 : Rule := ⟨.encourage, "", none, "农民专业合作社依法开展互助保险"⟩
theorem rule_fdf7ffda665f_35 (e : Evidence) (c : Claim) :
    review check_fdf7ffda665f_35 e c = .matchesText ↔ applies check_fdf7ffda665f_35 e c :=
  matches_iff check_fdf7ffda665f_35 e c
example : tests check_fdf7ffda665f_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第四十四条（节选）　支持农民专业合作社根据产业关联和专业特点等建立联合会。
支持事项
-/
def check_fdf7ffda665f_44 : Rule := ⟨.support, "", none, "农民专业合作社根据产业关联和专业特点等建立联合会"⟩
theorem rule_fdf7ffda665f_44 (e : Evidence) (c : Claim) :
    review check_fdf7ffda665f_44 e c = .matchesText ↔ applies check_fdf7ffda665f_44 e c :=
  matches_iff check_fdf7ffda665f_44 e c
example : tests check_fdf7ffda665f_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第二十八条（节选）　鼓励用人单位为职工建立补充医疗保险。
鼓励事项
-/
def check_270edf5e71bd_28 : Rule := ⟨.encourage, "", none, "用人单位为职工建立补充医疗保险"⟩
theorem rule_270edf5e71bd_28 (e : Evidence) (c : Claim) :
    review check_270edf5e71bd_28 e c = .matchesText ↔ applies check_270edf5e71bd_28 e c :=
  matches_iff check_270edf5e71bd_28 e c
example : tests check_270edf5e71bd_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第二十九条（节选）　鼓励个人购买商业医疗保险。
鼓励事项
-/
def check_270edf5e71bd_29 : Rule := ⟨.encourage, "", none, "个人购买商业医疗保险"⟩
theorem rule_270edf5e71bd_29 (e : Evidence) (c : Claim) :
    review check_270edf5e71bd_29 e c = .matchesText ↔ applies check_270edf5e71bd_29 e c :=
  matches_iff check_270edf5e71bd_29 e c
example : tests check_270edf5e71bd_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十条（节选）　支持医疗互助有序规范发展。
支持事项
-/
def check_270edf5e71bd_30 : Rule := ⟨.support, "", none, "医疗互助有序规范发展"⟩
theorem rule_270edf5e71bd_30 (e : Evidence) (c : Claim) :
    review check_270edf5e71bd_30 e c = .matchesText ↔ applies check_270edf5e71bd_30 e c :=
  matches_iff check_270edf5e71bd_30 e c
example : tests check_270edf5e71bd_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第五十六条（节选）　鼓励保险机构开发各类医疗、疾病保险险种。
鼓励事项
-/
def check_140d761491b5_56 : Rule := ⟨.encourage, "", none, "保险机构开发各类医疗、疾病保险险种"⟩
theorem rule_140d761491b5_56 (e : Evidence) (c : Claim) :
    review check_140d761491b5_56 e c = .matchesText ↔ applies check_140d761491b5_56 e c :=
  matches_iff check_140d761491b5_56 e c
example : tests check_140d761491b5_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第九条（节选）　鼓励、支持企业事业单位、社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作。
鼓励与支持事项
-/
def check_dd8c7fba045f_9 : Rule := ⟨.both, "", none, "企业事业单位、社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_dd8c7fba045f_9 (e : Evidence) (c : Claim) :
    review check_dd8c7fba045f_9 e c = .matchesText ↔ applies check_dd8c7fba045f_9 e c :=
  matches_iff check_dd8c7fba045f_9 e c
example : tests check_dd8c7fba045f_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十七条（节选）　鼓励和支持法律服务机构对经济困难但达不到法律援助条件的受害人减收或者免收法律服务费用。
鼓励与支持事项
-/
def check_dd8c7fba045f_37 : Rule := ⟨.both, "", none, "法律服务机构对经济困难但达不到法律援助条件的受害人减收或者免收法律服务费用"⟩
theorem rule_dd8c7fba045f_37 (e : Evidence) (c : Claim) :
    review check_dd8c7fba045f_37 e c = .matchesText ↔ applies check_dd8c7fba045f_37 e c :=
  matches_iff check_dd8c7fba045f_37 e c
example : tests check_dd8c7fba045f_37 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第十五条（节选）　鼓励企业增加高新技术研究开发的投入。
鼓励事项
-/
def check_84326c0042c0_15 : Rule := ⟨.encourage, "", none, "企业增加高新技术研究开发的投入"⟩
theorem rule_84326c0042c0_15 (e : Evidence) (c : Claim) :
    review check_84326c0042c0_15 e c = .matchesText ↔ applies check_84326c0042c0_15 e c :=
  matches_iff check_84326c0042c0_15 e c
example : tests check_84326c0042c0_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第二十条（节选）　鼓励高等学校、科研院所到高新技术开发区（园）、经济技术开发区创办或者与企业联合举办高新技术企业。
鼓励事项
-/
def check_84326c0042c0_20 : Rule := ⟨.encourage, "", none, "高等学校、科研院所到高新技术开发区（园）、经济技术开发区创办或者与企业联合举办高新技术企业"⟩
theorem rule_84326c0042c0_20 (e : Evidence) (c : Claim) :
    review check_84326c0042c0_20 e c = .matchesText ↔ applies check_84326c0042c0_20 e c :=
  matches_iff check_84326c0042c0_20 e c
example : tests check_84326c0042c0_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十九条（节选）　支持哲学社会科学相关学科进入世界一流建设学科、江苏高校优势学科、江苏省重点学科建设序列。
支持事项
-/
def check_2d0a2d9c3018_19 : Rule := ⟨.support, "", none, "哲学社会科学相关学科进入世界一流建设学科、江苏高校优势学科、江苏省重点学科建设序列"⟩
theorem rule_2d0a2d9c3018_19 (e : Evidence) (c : Claim) :
    review check_2d0a2d9c3018_19 e c = .matchesText ↔ applies check_2d0a2d9c3018_19 e c :=
  matches_iff check_2d0a2d9c3018_19 e c
example : tests check_2d0a2d9c3018_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第二十条（节选）　鼓励哲学社会科学和自然科学、工程技术科学相互渗透、融合发展。
鼓励事项
-/
def check_2d0a2d9c3018_20 : Rule := ⟨.encourage, "", none, "哲学社会科学和自然科学、工程技术科学相互渗透、融合发展"⟩
theorem rule_2d0a2d9c3018_20 (e : Evidence) (c : Claim) :
    review check_2d0a2d9c3018_20 e c = .matchesText ↔ applies check_2d0a2d9c3018_20 e c :=
  matches_iff check_2d0a2d9c3018_20 e c
example : tests check_2d0a2d9c3018_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第二十七条（节选）　鼓励和支持哲学社会科学机构、新型智库与理论媒体组成话语创新共同体。
鼓励与支持事项
-/
def check_2d0a2d9c3018_27 : Rule := ⟨.both, "", none, "哲学社会科学机构、新型智库与理论媒体组成话语创新共同体"⟩
theorem rule_2d0a2d9c3018_27 (e : Evidence) (c : Claim) :
    review check_2d0a2d9c3018_27 e c = .matchesText ↔ applies check_2d0a2d9c3018_27 e c :=
  matches_iff check_2d0a2d9c3018_27 e c
example : tests check_2d0a2d9c3018_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第二十八条（节选）　鼓励依法开展学术交流。
鼓励事项
-/
def check_2d0a2d9c3018_28 : Rule := ⟨.encourage, "", none, "依法开展学术交流"⟩
theorem rule_2d0a2d9c3018_28 (e : Evidence) (c : Claim) :
    review check_2d0a2d9c3018_28 e c = .matchesText ↔ applies check_2d0a2d9c3018_28 e c :=
  matches_iff check_2d0a2d9c3018_28 e c
example : tests check_2d0a2d9c3018_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第六条（节选）　鼓励、支持固体废物污染环境防治科学研究、技术开发、先进技术推广和科学普及。
鼓励与支持事项
-/
def check_b3896a6eb331_6 : Rule := ⟨.both, "", none, "固体废物污染环境防治科学研究、技术开发、先进技术推广和科学普及"⟩
theorem rule_b3896a6eb331_6 (e : Evidence) (c : Claim) :
    review check_b3896a6eb331_6 e c = .matchesText ↔ applies check_b3896a6eb331_6 e c :=
  matches_iff check_b3896a6eb331_6 e c
example : tests check_b3896a6eb331_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第二十五条（节选）　鼓励相关单位在终止前对工业固体废物进行利用。
鼓励事项
-/
def check_b3896a6eb331_25 : Rule := ⟨.encourage, "", none, "相关单位在终止前对工业固体废物进行利用"⟩
theorem rule_b3896a6eb331_25 (e : Evidence) (c : Claim) :
    review check_b3896a6eb331_25 e c = .matchesText ↔ applies check_b3896a6eb331_25 e c :=
  matches_iff check_b3896a6eb331_25 e c
example : tests check_b3896a6eb331_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五十条（节选）　鼓励通过村规民约对村内建筑垃圾的堆放、收集、运输、利用、处置等进行规范和约束。
鼓励事项
-/
def check_b3896a6eb331_50 : Rule := ⟨.encourage, "", none, "通过村规民约对村内建筑垃圾的堆放、收集、运输、利用、处置等进行规范和约束"⟩
theorem rule_b3896a6eb331_50 (e : Evidence) (c : Claim) :
    review check_b3896a6eb331_50 e c = .matchesText ↔ applies check_b3896a6eb331_50 e c :=
  matches_iff check_b3896a6eb331_50 e c
example : tests check_b3896a6eb331_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第二十五条（节选）　鼓励社会组织和个人提供或者捐赠所收藏的具有国防教育意义的实物用于国防教育。
鼓励事项
-/
def check_3954124550da_25 : Rule := ⟨.encourage, "", none, "社会组织和个人提供或者捐赠所收藏的具有国防教育意义的实物用于国防教育"⟩
theorem rule_3954124550da_25 (e : Evidence) (c : Claim) :
    review check_3954124550da_25 e c = .matchesText ↔ applies check_3954124550da_25 e c :=
  matches_iff check_3954124550da_25 e c
example : tests check_3954124550da_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第二十七条（节选）　鼓励使用有机环保、使用年限长的塑料防尘网。
鼓励事项
-/
def check_0a2b1f5bf235_27 : Rule := ⟨.encourage, "", none, "使用有机环保、使用年限长的塑料防尘网"⟩
theorem rule_0a2b1f5bf235_27 (e : Evidence) (c : Claim) :
    review check_0a2b1f5bf235_27 e c = .matchesText ↔ applies check_0a2b1f5bf235_27 e c :=
  matches_iff check_0a2b1f5bf235_27 e c
example : tests check_0a2b1f5bf235_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第四十二条（节选）　鼓励和支持有关单位和个人研发以降低农产品超标风险为目标的农用地土壤污染风险管控技术和以消减污染物总量为目标的修复技术。
鼓励与支持事项
-/
def check_0a2b1f5bf235_42 : Rule := ⟨.both, "", none, "有关单位和个人研发以降低农产品超标风险为目标的农用地土壤污染风险管控技术和以消减污染物总量为目标的修复技术"⟩
theorem rule_0a2b1f5bf235_42 (e : Evidence) (c : Claim) :
    review check_0a2b1f5bf235_42 e c = .matchesText ↔ applies check_0a2b1f5bf235_42 e c :=
  matches_iff check_0a2b1f5bf235_42 e c
example : tests check_0a2b1f5bf235_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第八条（节选）　鼓励、支持地下水保护利用、污染防治、节约用水等先进科学技术的研究、推广和应用。
鼓励与支持事项
-/
def check_3aa230e66e8c_8 : Rule := ⟨.both, "", none, "地下水保护利用、污染防治、节约用水等先进科学技术的研究、推广和应用"⟩
theorem rule_3aa230e66e8c_8 (e : Evidence) (c : Claim) :
    review check_3aa230e66e8c_8 e c = .matchesText ↔ applies check_3aa230e66e8c_8 e c :=
  matches_iff check_3aa230e66e8c_8 e c
example : tests check_3aa230e66e8c_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第二十七条（节选）　鼓励和支持博物馆、图书馆、文化馆等公共文化设施展示和传播地名文化。
鼓励与支持事项
-/
def check_fb58d434371f_27 : Rule := ⟨.both, "", none, "博物馆、图书馆、文化馆等公共文化设施展示和传播地名文化"⟩
theorem rule_fb58d434371f_27 (e : Evidence) (c : Claim) :
    review check_fb58d434371f_27 e c = .matchesText ↔ applies check_fb58d434371f_27 e c :=
  matches_iff check_fb58d434371f_27 e c
example : tests check_fb58d434371f_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第十九条（节选）　鼓励单位和个人向方志馆或者地方志工作机构捐赠地方志文献资料和纪念性实物。
鼓励事项
-/
def check_d1b8ff1eb0d5_19 : Rule := ⟨.encourage, "", none, "单位和个人向方志馆或者地方志工作机构捐赠地方志文献资料和纪念性实物"⟩
theorem rule_d1b8ff1eb0d5_19 (e : Evidence) (c : Claim) :
    review check_d1b8ff1eb0d5_19 e c = .matchesText ↔ applies check_d1b8ff1eb0d5_19 e c :=
  matches_iff check_d1b8ff1eb0d5_19 e c
example : tests check_d1b8ff1eb0d5_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第五十四条（节选）　鼓励金融机构、地方金融组织在依法合规、风险可控的前提下发展供应链金融。
鼓励事项
-/
def check_76758f2bcbd7_54 : Rule := ⟨.encourage, "", none, "金融机构、地方金融组织在依法合规、风险可控的前提下发展供应链金融"⟩
theorem rule_76758f2bcbd7_54 (e : Evidence) (c : Claim) :
    review check_76758f2bcbd7_54 e c = .matchesText ↔ applies check_76758f2bcbd7_54 e c :=
  matches_iff check_76758f2bcbd7_54 e c
example : tests check_76758f2bcbd7_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第五十六条（节选）　支持征信机构、信用服务机构依法为金融机构、地方金融组织提供便利、优惠、实用的信用服务。
支持事项
-/
def check_76758f2bcbd7_56 : Rule := ⟨.support, "", none, "征信机构、信用服务机构依法为金融机构、地方金融组织提供便利、优惠、实用的信用服务"⟩
theorem rule_76758f2bcbd7_56 (e : Evidence) (c : Claim) :
    review check_76758f2bcbd7_56 e c = .matchesText ↔ applies check_76758f2bcbd7_56 e c :=
  matches_iff check_76758f2bcbd7_56 e c
example : tests check_76758f2bcbd7_56 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第二十四条（节选）　鼓励开展城市设计。
鼓励事项
-/
def check_29cc7912d1b1_24 : Rule := ⟨.encourage, "", none, "开展城市设计"⟩
theorem rule_29cc7912d1b1_24 (e : Evidence) (c : Claim) :
    review check_29cc7912d1b1_24 e c = .matchesText ↔ applies check_29cc7912d1b1_24 e c :=
  matches_iff check_29cc7912d1b1_24 e c
example : tests check_29cc7912d1b1_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第十五条（节选）　鼓励建设搭载照明、通信、交通指示标识、治安监控等设施的多功能智能杆。
鼓励事项
-/
def check_1761c1f1f33c_15 : Rule := ⟨.encourage, "", none, "建设搭载照明、通信、交通指示标识、治安监控等设施的多功能智能杆"⟩
theorem rule_1761c1f1f33c_15 (e : Evidence) (c : Claim) :
    review check_1761c1f1f33c_15 e c = .matchesText ↔ applies check_1761c1f1f33c_15 e c :=
  matches_iff check_1761c1f1f33c_15 e c
example : tests check_1761c1f1f33c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第二十二条（节选）　鼓励机关、团体、企业事业单位和居住区的停车场所（设施）采用临时停放、错时停放、提供充电服务等方式向社会开放共享。
鼓励事项
-/
def check_1761c1f1f33c_22 : Rule := ⟨.encourage, "", none, "机关、团体、企业事业单位和居住区的停车场所（设施）采用临时停放、错时停放、提供充电服务等方式向社会开放共享"⟩
theorem rule_1761c1f1f33c_22 (e : Evidence) (c : Claim) :
    review check_1761c1f1f33c_22 e c = .matchesText ↔ applies check_1761c1f1f33c_22 e c :=
  matches_iff check_1761c1f1f33c_22 e c
example : tests check_1761c1f1f33c_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三十七条（节选）　鼓励环卫作业服务企业使用新能源和清洁能源车辆。
鼓励事项
-/
def check_1761c1f1f33c_37 : Rule := ⟨.encourage, "", none, "环卫作业服务企业使用新能源和清洁能源车辆"⟩
theorem rule_1761c1f1f33c_37 (e : Evidence) (c : Claim) :
    review check_1761c1f1f33c_37 e c = .matchesText ↔ applies check_1761c1f1f33c_37 e c :=
  matches_iff check_1761c1f1f33c_37 e c
example : tests check_1761c1f1f33c_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第四十六条（节选）　鼓励再生资源回收利用单位对废塑料、废玻璃、废竹木、废织物等低附加值可回收物进行回收处理。
鼓励事项
-/
def check_1761c1f1f33c_46 : Rule := ⟨.encourage, "", none, "再生资源回收利用单位对废塑料、废玻璃、废竹木、废织物等低附加值可回收物进行回收处理"⟩
theorem rule_1761c1f1f33c_46 (e : Evidence) (c : Claim) :
    review check_1761c1f1f33c_46 e c = .matchesText ↔ applies check_1761c1f1f33c_46 e c :=
  matches_iff check_1761c1f1f33c_46 e c
example : tests check_1761c1f1f33c_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第三十三条（节选）　支持农村区域性医疗卫生中心牵头组建由区域内乡镇卫生院、村卫生室等参加的医疗卫生共同体。
支持事项
-/
def check_cbe0ac9e59a3_33 : Rule := ⟨.support, "", none, "农村区域性医疗卫生中心牵头组建由区域内乡镇卫生院、村卫生室等参加的医疗卫生共同体"⟩
theorem rule_cbe0ac9e59a3_33 (e : Evidence) (c : Claim) :
    review check_cbe0ac9e59a3_33 e c = .matchesText ↔ applies check_cbe0ac9e59a3_33 e c :=
  matches_iff check_cbe0ac9e59a3_33 e c
example : tests check_cbe0ac9e59a3_33 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第八条（节选）　鼓励公民对实施见义勇为的人员给予积极援助和保护。
鼓励事项
-/
def check_2e4bcff4c1f2_8 : Rule := ⟨.encourage, "", none, "公民对实施见义勇为的人员给予积极援助和保护"⟩
theorem rule_2e4bcff4c1f2_8 (e : Evidence) (c : Claim) :
    review check_2e4bcff4c1f2_8 e c = .matchesText ↔ applies check_2e4bcff4c1f2_8 e c :=
  matches_iff check_2e4bcff4c1f2_8 e c
example : tests check_2e4bcff4c1f2_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三十条（节选）　鼓励见义勇为基金会等社会组织对因见义勇为致孤人员、失独家庭等进行帮扶和慰问。
鼓励事项
-/
def check_2e4bcff4c1f2_30 : Rule := ⟨.encourage, "", none, "见义勇为基金会等社会组织对因见义勇为致孤人员、失独家庭等进行帮扶和慰问"⟩
theorem rule_2e4bcff4c1f2_30 (e : Evidence) (c : Claim) :
    review check_2e4bcff4c1f2_30 e c = .matchesText ↔ applies check_2e4bcff4c1f2_30 e c :=
  matches_iff check_2e4bcff4c1f2_30 e c
example : tests check_2e4bcff4c1f2_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三十七条（节选）　鼓励非政府投资主办的公园、旅游风景区等场所对见义勇为称号获得者给予优待。
鼓励事项
-/
def check_2e4bcff4c1f2_37 : Rule := ⟨.encourage, "", none, "非政府投资主办的公园、旅游风景区等场所对见义勇为称号获得者给予优待"⟩
theorem rule_2e4bcff4c1f2_37 (e : Evidence) (c : Claim) :
    review check_2e4bcff4c1f2_37 e c = .matchesText ↔ applies check_2e4bcff4c1f2_37 e c :=
  matches_iff check_2e4bcff4c1f2_37 e c
example : tests check_2e4bcff4c1f2_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四十三条（节选）　鼓励单位和个人向见义勇为基金会、见义勇为人员及其家庭捐赠。
鼓励事项
-/
def check_2e4bcff4c1f2_43 : Rule := ⟨.encourage, "", none, "单位和个人向见义勇为基金会、见义勇为人员及其家庭捐赠"⟩
theorem rule_2e4bcff4c1f2_43 (e : Evidence) (c : Claim) :
    review check_2e4bcff4c1f2_43 e c = .matchesText ↔ applies check_2e4bcff4c1f2_43 e c :=
  matches_iff check_2e4bcff4c1f2_43 e c
example : tests check_2e4bcff4c1f2_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第十三条（节选）　鼓励非国有企业、社会服务机构等配备女性管理人员。
鼓励事项
-/
def check_d09616cdb5f5_13 : Rule := ⟨.encourage, "", none, "非国有企业、社会服务机构等配备女性管理人员"⟩
theorem rule_d09616cdb5f5_13 (e : Evidence) (c : Claim) :
    review check_d09616cdb5f5_13 e c = .matchesText ↔ applies check_d09616cdb5f5_13 e c :=
  matches_iff check_d09616cdb5f5_13 e c
example : tests check_d09616cdb5f5_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二十六条（节选）　鼓励和支持有关单位对涉案女性未成年人、家庭暴力受害人提供公益性心理健康评估、心理创伤疗愈等心理健康服务。
鼓励与支持事项
-/
def check_d09616cdb5f5_26 : Rule := ⟨.both, "", none, "有关单位对涉案女性未成年人、家庭暴力受害人提供公益性心理健康评估、心理创伤疗愈等心理健康服务"⟩
theorem rule_d09616cdb5f5_26 (e : Evidence) (c : Claim) :
    review check_d09616cdb5f5_26 e c = .matchesText ↔ applies check_d09616cdb5f5_26 e c :=
  matches_iff check_d09616cdb5f5_26 e c
example : tests check_d09616cdb5f5_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十四条（节选）　鼓励组织和个人参与庇护、救助受侵害妇女的工作。
鼓励事项
-/
def check_d09616cdb5f5_54 : Rule := ⟨.encourage, "", none, "组织和个人参与庇护、救助受侵害妇女的工作"⟩
theorem rule_d09616cdb5f5_54 (e : Evidence) (c : Claim) :
    review check_d09616cdb5f5_54 e c = .matchesText ↔ applies check_d09616cdb5f5_54 e c :=
  matches_iff check_d09616cdb5f5_54 e c
example : tests check_d09616cdb5f5_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第七条（节选）　鼓励公共体育场地设施向学生免费或者优惠开放使用。
鼓励事项
-/
def check_13606added3b_7 : Rule := ⟨.encourage, "", none, "公共体育场地设施向学生免费或者优惠开放使用"⟩
theorem rule_13606added3b_7 (e : Evidence) (c : Claim) :
    review check_13606added3b_7 e c = .matchesText ↔ applies check_13606added3b_7 e c :=
  matches_iff check_13606added3b_7 e c
example : tests check_13606added3b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第十条（节选）　鼓励社会团体和生产经营单位制定或者执行高于国家标准、行业标准、地方标准的保障安全生产的团体标准和企业标准。
鼓励事项
-/
def check_003a0d56f5bc_10 : Rule := ⟨.encourage, "", none, "社会团体和生产经营单位制定或者执行高于国家标准、行业标准、地方标准的保障安全生产的团体标准和企业标准"⟩
theorem rule_003a0d56f5bc_10 (e : Evidence) (c : Claim) :
    review check_003a0d56f5bc_10 e c = .matchesText ↔ applies check_003a0d56f5bc_10 e c :=
  matches_iff check_003a0d56f5bc_10 e c
example : tests check_003a0d56f5bc_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第三十一条（节选）　鼓励生产经营单位为灵活用工人员提供购置相关保险等保障。
鼓励事项
-/
def check_003a0d56f5bc_31 : Rule := ⟨.encourage, "", none, "生产经营单位为灵活用工人员提供购置相关保险等保障"⟩
theorem rule_003a0d56f5bc_31 (e : Evidence) (c : Claim) :
    review check_003a0d56f5bc_31 e c = .matchesText ↔ applies check_003a0d56f5bc_31 e c :=
  matches_iff check_003a0d56f5bc_31 e c
example : tests check_003a0d56f5bc_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第三十五条（节选）　鼓励、支持经营性农业技术推广服务的单位和个人从事农业技术推广工作。
鼓励与支持事项
-/
def check_ca67efd60384_35 : Rule := ⟨.both, "", none, "经营性农业技术推广服务的单位和个人从事农业技术推广工作"⟩
theorem rule_ca67efd60384_35 (e : Evidence) (c : Claim) :
    review check_ca67efd60384_35 e c = .matchesText ↔ applies check_ca67efd60384_35 e c :=
  matches_iff check_ca67efd60384_35 e c
example : tests check_ca67efd60384_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第六条（节选）　鼓励家庭农场按照规定参与组建基层供销合作社。
鼓励事项
-/
def check_6974c5038d16_6 : Rule := ⟨.encourage, "", none, "家庭农场按照规定参与组建基层供销合作社"⟩
theorem rule_6974c5038d16_6 (e : Evidence) (c : Claim) :
    review check_6974c5038d16_6 e c = .matchesText ↔ applies check_6974c5038d16_6 e c :=
  matches_iff check_6974c5038d16_6 e c
example : tests check_6974c5038d16_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第七条（节选）　鼓励乡村本土能人、返乡创业的外出务工农民、大中专毕业生、退役军人、专业技术人员等创办家庭农场。
鼓励事项
-/
def check_6974c5038d16_7 : Rule := ⟨.encourage, "", none, "乡村本土能人、返乡创业的外出务工农民、大中专毕业生、退役军人、专业技术人员等创办家庭农场"⟩
theorem rule_6974c5038d16_7 (e : Evidence) (c : Claim) :
    review check_6974c5038d16_7 e c = .matchesText ↔ applies check_6974c5038d16_7 e c :=
  matches_iff check_6974c5038d16_7 e c
example : tests check_6974c5038d16_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第二十二条（节选）　鼓励高等院校、科研院所、农业技术推广机构、现代农业产业园、农业产业化龙头企业、社会组织等为家庭农场提供农业科技服务。
鼓励事项
-/
def check_6974c5038d16_22 : Rule := ⟨.encourage, "", none, "高等院校、科研院所、农业技术推广机构、现代农业产业园、农业产业化龙头企业、社会组织等为家庭农场提供农业科技服务"⟩
theorem rule_6974c5038d16_22 (e : Evidence) (c : Claim) :
    review check_6974c5038d16_22 e c = .matchesText ↔ applies check_6974c5038d16_22 e c :=
  matches_iff check_6974c5038d16_22 e c
example : tests check_6974c5038d16_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第二十三条（节选）　鼓励家庭农场参与特色农产品优势区、现代农业产业园等各类涉农产业园建设。
鼓励事项
-/
def check_6974c5038d16_23 : Rule := ⟨.encourage, "", none, "家庭农场参与特色农产品优势区、现代农业产业园等各类涉农产业园建设"⟩
theorem rule_6974c5038d16_23 (e : Evidence) (c : Claim) :
    review check_6974c5038d16_23 e c = .matchesText ↔ applies check_6974c5038d16_23 e c :=
  matches_iff check_6974c5038d16_23 e c
example : tests check_6974c5038d16_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第二十七条（节选）　鼓励家庭农场采取农艺节水、工程节水等节水措施。
鼓励事项
-/
def check_6974c5038d16_27 : Rule := ⟨.encourage, "", none, "家庭农场采取农艺节水、工程节水等节水措施"⟩
theorem rule_6974c5038d16_27 (e : Evidence) (c : Claim) :
    review check_6974c5038d16_27 e c = .matchesText ↔ applies check_6974c5038d16_27 e c :=
  matches_iff check_6974c5038d16_27 e c
example : tests check_6974c5038d16_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第三十条（节选）　鼓励家庭农场经营者通过参加企业职工基本养老保险或者缴纳较高档次城乡居民基本养老保险等方式提高保障水平。
鼓励事项
-/
def check_6974c5038d16_30 : Rule := ⟨.encourage, "", none, "家庭农场经营者通过参加企业职工基本养老保险或者缴纳较高档次城乡居民基本养老保险等方式提高保障水平"⟩
theorem rule_6974c5038d16_30 (e : Evidence) (c : Claim) :
    review check_6974c5038d16_30 e c = .matchesText ↔ applies check_6974c5038d16_30 e c :=
  matches_iff check_6974c5038d16_30 e c
example : tests check_6974c5038d16_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第十八条（节选）　鼓励和支持企业事业单位和个人参与家庭教育指导服务。
鼓励与支持事项
-/
def check_fe8beeab724c_18 : Rule := ⟨.both, "", none, "企业事业单位和个人参与家庭教育指导服务"⟩
theorem rule_fe8beeab724c_18 (e : Evidence) (c : Claim) :
    review check_fe8beeab724c_18 e c = .matchesText ↔ applies check_fe8beeab724c_18 e c :=
  matches_iff check_fe8beeab724c_18 e c
example : tests check_fe8beeab724c_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第三十三条（节选）　鼓励有条件的高等教育机构设置家庭教育相关专业、开设家庭教育指导课程。
鼓励事项
-/
def check_fe8beeab724c_33 : Rule := ⟨.encourage, "", some "有条件的", "高等教育机构设置家庭教育相关专业、开设家庭教育指导课程"⟩
theorem rule_fe8beeab724c_33 (e : Evidence) (c : Claim) :
    review check_fe8beeab724c_33 e c = .matchesText ↔ applies check_fe8beeab724c_33 e c :=
  matches_iff check_fe8beeab724c_33 e c
example : tests check_fe8beeab724c_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第三十八条（节选）　鼓励国家机关、人民团体、企业事业单位和社会组织将家风建设纳入单位文化建设。
鼓励事项
-/
def check_fe8beeab724c_38 : Rule := ⟨.encourage, "", none, "国家机关、人民团体、企业事业单位和社会组织将家风建设纳入单位文化建设"⟩
theorem rule_fe8beeab724c_38 (e : Evidence) (c : Claim) :
    review check_fe8beeab724c_38 e c = .matchesText ↔ applies check_fe8beeab724c_38 e c :=
  matches_iff check_fe8beeab724c_38 e c
example : tests check_fe8beeab724c_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第四十条（节选）　鼓励单位和个人开展针对留守、流动、贫困、重病、重残等特殊困境未成年人的家庭教育志愿服务。
鼓励事项
-/
def check_fe8beeab724c_40 : Rule := ⟨.encourage, "", none, "单位和个人开展针对留守、流动、贫困、重病、重残等特殊困境未成年人的家庭教育志愿服务"⟩
theorem rule_fe8beeab724c_40 (e : Evidence) (c : Claim) :
    review check_fe8beeab724c_40 e c = .matchesText ↔ applies check_fe8beeab724c_40 e c :=
  matches_iff check_fe8beeab724c_40 e c
example : tests check_fe8beeab724c_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第七条（节选）　支持台湾同胞联谊会、台湾同胞投资企业协会在两岸经济文化交流合作中发挥积极作用。
支持事项
-/
def check_d012392b9e7c_7 : Rule := ⟨.support, "", none, "台湾同胞联谊会、台湾同胞投资企业协会在两岸经济文化交流合作中发挥积极作用"⟩
theorem rule_d012392b9e7c_7 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_7 e c = .matchesText ↔ applies check_d012392b9e7c_7 e c :=
  matches_iff check_d012392b9e7c_7 e c
example : tests check_d012392b9e7c_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十二条（节选）　鼓励台湾同胞投资企业以多种形式扩大在本省的投资。
鼓励事项
-/
def check_d012392b9e7c_12 : Rule := ⟨.encourage, "", none, "台湾同胞投资企业以多种形式扩大在本省的投资"⟩
theorem rule_d012392b9e7c_12 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_12 e c = .matchesText ↔ applies check_d012392b9e7c_12 e c :=
  matches_iff check_d012392b9e7c_12 e c
example : tests check_d012392b9e7c_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十四条（节选）　鼓励台湾同胞投资企业在本省设立全球总部、地区总部以及研发、营销、供应链管理、财务和利润结算中心等功能性机构。
鼓励事项
-/
def check_d012392b9e7c_14 : Rule := ⟨.encourage, "", none, "台湾同胞投资企业在本省设立全球总部、地区总部以及研发、营销、供应链管理、财务和利润结算中心等功能性机构"⟩
theorem rule_d012392b9e7c_14 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_14 e c = .matchesText ↔ applies check_d012392b9e7c_14 e c :=
  matches_iff check_d012392b9e7c_14 e c
example : tests check_d012392b9e7c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十五条（节选）　鼓励台湾地区高层次人才及其团队到本省投资创业。
鼓励事项
-/
def check_d012392b9e7c_15 : Rule := ⟨.encourage, "", none, "台湾地区高层次人才及其团队到本省投资创业"⟩
theorem rule_d012392b9e7c_15 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_15 e c = .matchesText ↔ applies check_d012392b9e7c_15 e c :=
  matches_iff check_d012392b9e7c_15 e c
example : tests check_d012392b9e7c_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十七条（节选）　鼓励台湾同胞投资企业建设高水平研发机构。
鼓励事项
-/
def check_d012392b9e7c_17 : Rule := ⟨.encourage, "", none, "台湾同胞投资企业建设高水平研发机构"⟩
theorem rule_d012392b9e7c_17 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_17 e c = .matchesText ↔ applies check_d012392b9e7c_17 e c :=
  matches_iff check_d012392b9e7c_17 e c
example : tests check_d012392b9e7c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十八条（节选）　鼓励台湾同胞按照国家有关规定参与本省广播电视节目和电影、电视剧的制作。
鼓励事项
-/
def check_d012392b9e7c_28 : Rule := ⟨.encourage, "", none, "台湾同胞按照国家有关规定参与本省广播电视节目和电影、电视剧的制作"⟩
theorem rule_d012392b9e7c_28 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_28 e c = .matchesText ↔ applies check_d012392b9e7c_28 e c :=
  matches_iff check_d012392b9e7c_28 e c
example : tests check_d012392b9e7c_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第二十九条（节选）　支持苏台两地文化创意产业界合作开展交流互访、人才培养、展览展示等活动。
支持事项
-/
def check_d012392b9e7c_29 : Rule := ⟨.support, "", none, "苏台两地文化创意产业界合作开展交流互访、人才培养、展览展示等活动"⟩
theorem rule_d012392b9e7c_29 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_29 e c = .matchesText ↔ applies check_d012392b9e7c_29 e c :=
  matches_iff check_d012392b9e7c_29 e c
example : tests check_d012392b9e7c_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十一条（节选）　支持台湾同胞、台湾地区民间团体和协会在体育赛事、体育文化、体育教育、体育医疗等领域与本省相关机构、团体开展交流合作。
支持事项
-/
def check_d012392b9e7c_31 : Rule := ⟨.support, "", none, "台湾同胞、台湾地区民间团体和协会在体育赛事、体育文化、体育教育、体育医疗等领域与本省相关机构、团体开展交流合作"⟩
theorem rule_d012392b9e7c_31 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_31 e c = .matchesText ↔ applies check_d012392b9e7c_31 e c :=
  matches_iff check_d012392b9e7c_31 e c
example : tests check_d012392b9e7c_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十二条（节选）　支持对台交流基地在苏台文化、教育等领域交流中发挥作用。
支持事项
-/
def check_d012392b9e7c_32 : Rule := ⟨.support, "", none, "对台交流基地在苏台文化、教育等领域交流中发挥作用"⟩
theorem rule_d012392b9e7c_32 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_32 e c = .matchesText ↔ applies check_d012392b9e7c_32 e c :=
  matches_iff check_d012392b9e7c_32 e c
example : tests check_d012392b9e7c_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十三条（节选）　鼓励在本省的台湾同胞以适当形式参加各级工会、青年联合会、妇女联合会、工商业联合会、台湾同胞联谊会等群团组织及其活动。
鼓励事项
-/
def check_d012392b9e7c_33 : Rule := ⟨.encourage, "", none, "在本省的台湾同胞以适当形式参加各级工会、青年联合会、妇女联合会、工商业联合会、台湾同胞联谊会等群团组织及其活动"⟩
theorem rule_d012392b9e7c_33 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_33 e c = .matchesText ↔ applies check_d012392b9e7c_33 e c :=
  matches_iff check_d012392b9e7c_33 e c
example : tests check_d012392b9e7c_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十八条（节选）　支持台湾地区大学生来本省见习实习。
支持事项
-/
def check_d012392b9e7c_38 : Rule := ⟨.support, "", none, "台湾地区大学生来本省见习实习"⟩
theorem rule_d012392b9e7c_38 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_38 e c = .matchesText ↔ applies check_d012392b9e7c_38 e c :=
  matches_iff check_d012392b9e7c_38 e c
example : tests check_d012392b9e7c_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第三十九条（节选）　鼓励台湾地区青年来本省创业。
鼓励事项
-/
def check_d012392b9e7c_39 : Rule := ⟨.encourage, "", none, "台湾地区青年来本省创业"⟩
theorem rule_d012392b9e7c_39 (e : Evidence) (c : Claim) :
    review check_d012392b9e7c_39 e c = .matchesText ↔ applies check_d012392b9e7c_39 e c :=
  matches_iff check_d012392b9e7c_39 e c
example : tests check_d012392b9e7c_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第四条（节选）　鼓励劳动者自主创业、自谋职业、灵活就业。
鼓励事项
-/
def check_496d2491ef89_4 : Rule := ⟨.encourage, "", none, "劳动者自主创业、自谋职业、灵活就业"⟩
theorem rule_496d2491ef89_4 (e : Evidence) (c : Claim) :
    review check_496d2491ef89_4 e c = .matchesText ↔ applies check_496d2491ef89_4 e c :=
  matches_iff check_496d2491ef89_4 e c
example : tests check_496d2491ef89_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第三十八条（节选）　鼓励广告主、广告经营者、广告发布者以及广告代言人等其他广告参与者设计、制作、代理、发布公益广告。
鼓励事项
-/
def check_48cf6f57df5d_38 : Rule := ⟨.encourage, "", none, "广告主、广告经营者、广告发布者以及广告代言人等其他广告参与者设计、制作、代理、发布公益广告"⟩
theorem rule_48cf6f57df5d_38 (e : Evidence) (c : Claim) :
    review check_48cf6f57df5d_38 e c = .matchesText ↔ applies check_48cf6f57df5d_38 e c :=
  matches_iff check_48cf6f57df5d_38 e c
example : tests check_48cf6f57df5d_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第八条（节选）　鼓励支持开发区建设地下综合管廊、海绵城市。
鼓励与支持事项
-/
def check_4b9c0512a750_8 : Rule := ⟨.both, "", none, "开发区建设地下综合管廊、海绵城市"⟩
theorem rule_4b9c0512a750_8 (e : Evidence) (c : Claim) :
    review check_4b9c0512a750_8 e c = .matchesText ↔ applies check_4b9c0512a750_8 e c :=
  matches_iff check_4b9c0512a750_8 e c
example : tests check_4b9c0512a750_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第十六条（节选）　鼓励开发区与其他国家（地区）、跨国公司开展国际合作。
鼓励事项
-/
def check_4b9c0512a750_16 : Rule := ⟨.encourage, "", none, "开发区与其他国家（地区）、跨国公司开展国际合作"⟩
theorem rule_4b9c0512a750_16 (e : Evidence) (c : Claim) :
    review check_4b9c0512a750_16 e c = .matchesText ↔ applies check_4b9c0512a750_16 e c :=
  matches_iff check_4b9c0512a750_16 e c
example : tests check_4b9c0512a750_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第二十二条（节选）　支持经济综合实力强、产业特色明显、发展质量高的省级开发区扩大规划面积或者升级为国家级开发区。
支持事项
-/
def check_4b9c0512a750_22 : Rule := ⟨.support, "", none, "经济综合实力强、产业特色明显、发展质量高的省级开发区扩大规划面积或者升级为国家级开发区"⟩
theorem rule_4b9c0512a750_22 (e : Evidence) (c : Claim) :
    review check_4b9c0512a750_22 e c = .matchesText ↔ applies check_4b9c0512a750_22 e c :=
  matches_iff check_4b9c0512a750_22 e c
example : tests check_4b9c0512a750_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第三十二条（节选）　支持开发区按照市场化原则研究设立产业投资基金、创业投资基金、转型升级投资基金。
支持事项
-/
def check_4b9c0512a750_32 : Rule := ⟨.support, "", none, "开发区按照市场化原则研究设立产业投资基金、创业投资基金、转型升级投资基金"⟩
theorem rule_4b9c0512a750_32 (e : Evidence) (c : Claim) :
    review check_4b9c0512a750_32 e c = .matchesText ↔ applies check_4b9c0512a750_32 e c :=
  matches_iff check_4b9c0512a750_32 e c
example : tests check_4b9c0512a750_32 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第三十七条（节选）　鼓励科学家、海外高层次人才创新创业团队、科研机构和高等院校在开发区内设立研究开发机构。
鼓励事项
-/
def check_4b9c0512a750_37 : Rule := ⟨.encourage, "", none, "科学家、海外高层次人才创新创业团队、科研机构和高等院校在开发区内设立研究开发机构"⟩
theorem rule_4b9c0512a750_37 (e : Evidence) (c : Claim) :
    review check_4b9c0512a750_37 e c = .matchesText ↔ applies check_4b9c0512a750_37 e c :=
  matches_iff check_4b9c0512a750_37 e c
example : tests check_4b9c0512a750_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第二十条（节选）　鼓励使用节能环保的交通运输工具。
鼓励事项
-/
def check_e3de8dab7a2d_20 : Rule := ⟨.encourage, "", none, "使用节能环保的交通运输工具"⟩
theorem rule_e3de8dab7a2d_20 (e : Evidence) (c : Claim) :
    review check_e3de8dab7a2d_20 e c = .matchesText ↔ applies check_e3de8dab7a2d_20 e c :=
  matches_iff check_e3de8dab7a2d_20 e c
example : tests check_e3de8dab7a2d_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
