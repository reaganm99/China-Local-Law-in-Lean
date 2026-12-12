import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十二条（节选）　重要地方性法规草案起草前，市人民代表大会常务委员会、市人民政府应当成立起草工作领导小组，及时研究解决起草过程中遇到的重大问题。
事前履责分支核对
-/
def check_d463517bf8b4_22 : Rule := ⟨"重要地方性法规草案起草前", .before, "市人民代表大会常务委员会、市人民政府", .duty, "成立起草工作领导小组，及时研究解决起草过程中遇到的重大问题"⟩
theorem rule_d463517bf8b4_22 (e : Evidence) :
    favorable (review check_d463517bf8b4_22 e) ↔ supported check_d463517bf8b4_22 e :=
  review_iff check_d463517bf8b4_22 e
example : tests check_d463517bf8b4_22 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十五条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_d463517bf8b4_45 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_d463517bf8b4_45 (e : Evidence) :
    favorable (review check_d463517bf8b4_45 e) ↔ supported check_d463517bf8b4_45 e :=
  review_iff check_d463517bf8b4_45 e
example : tests check_d463517bf8b4_45 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第五十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_d463517bf8b4_55 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_d463517bf8b4_55 (e : Evidence) :
    favorable (review check_d463517bf8b4_55 e) ↔ supported check_d463517bf8b4_55 e :=
  review_iff check_d463517bf8b4_55 e
example : tests check_d463517bf8b4_55 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第十五条（节选）　建设项目附属绿化工程的设计方案，按照基本建设程序审批时，应当有城市园林绿化主管部门参加审查。
当时履责分支核对
-/
def check_76e0923632b9_15 : Rule := ⟨"建设项目附属绿化工程的设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有城市园林绿化主管部门参加审查"⟩
theorem rule_76e0923632b9_15 (e : Evidence) :
    favorable (review check_76e0923632b9_15 e) ↔ supported check_76e0923632b9_15 e :=
  review_iff check_76e0923632b9_15 e
example : tests check_76e0923632b9_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二十条（节选）　从事各类工程施工和室外作业的，应当进行标准化打围作业并及时清除产生的垃圾，保持环境卫生整洁。
条件履责分支核对
-/
def check_421bb1e539e8_20 : Rule := ⟨"从事各类工程施工和室外作业的", .caseFact, "", .duty, "进行标准化打围作业并及时清除产生的垃圾，保持环境卫生整洁"⟩
theorem rule_421bb1e539e8_20 (e : Evidence) :
    favorable (review check_421bb1e539e8_20 e) ↔ supported check_421bb1e539e8_20 e :=
  review_iff check_421bb1e539e8_20 e
example : tests check_421bb1e539e8_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二十七条（节选）　因城市管理、工程建设或者其他原因，确需挖掘、拆除、改动或者占用海绵设施的，应当征得运行维护责任人同意，依法履行相关手续，并及时恢复原状或者承担恢复、改建、采取临时措施等产生的全部费用。
条件履责分支核对
-/
def check_5e3af66f11c0_27 : Rule := ⟨"因城市管理、工程建设或者其他原因，确需挖掘、拆除、改动或者占用海绵设施的", .caseFact, "", .duty, "征得运行维护责任人同意，依法履行相关手续，并及时恢复原状或者承担恢复、改建、采取临时措施等产生的全部费用"⟩
theorem rule_5e3af66f11c0_27 (e : Evidence) :
    favorable (review check_5e3af66f11c0_27 e) ↔ supported check_5e3af66f11c0_27 e :=
  review_iff check_5e3af66f11c0_27 e
example : tests check_5e3af66f11c0_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
