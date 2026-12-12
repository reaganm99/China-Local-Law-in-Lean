import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第十五条（节选）　校园出入口与公路连接的，住建和交通部门应当在校门两侧设置路侧防护、加宽路肩或者设置路侧净区，增强校园出入口的可视性与安全性。
分句条件义务
-/
def check_c9327c69fa52_15 : Branch := ⟨.d, "校园出入口与公路连接的", "住建和交通部门", "在校门两侧设置路侧防护、加宽路肩或者设置路侧净区，增强校园出入口的可视性与安全性", ""⟩
theorem rule_c9327c69fa52_15 (e) :
    evaluate check_c9327c69fa52_15 e = .opposed ↔ Violated check_c9327c69fa52_15 e :=
  conflict_iff _ _
example : tests check_c9327c69fa52_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二十九条（节选）　每年一月底前，制定机关应当将上一年度制定、修改和废止的规范性文件目录，报市人大常委会办公室。
分句条件义务
-/
def check_3d27038124b3_29 : Branch := ⟨.d, "每年一月底前", "制定机关", "将上一年度制定、修改和废止的规范性文件目录，报市人大常委会办公室", ""⟩
theorem rule_3d27038124b3_29 (e) :
    evaluate check_3d27038124b3_29 e = .opposed ↔ Violated check_3d27038124b3_29 e :=
  conflict_iff _ _
example : tests check_3d27038124b3_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第三十七条（节选）　中介服务收费项目属于政府指导价或者政府定价管理的，不得高于核定标准收费；
分句条件禁止
-/
def check_5ba6611f49a4_37 : Branch := ⟨.b, "中介服务收费项目属于政府指导价或者政府定价管理的", "", "高于核定标准收费", ""⟩
theorem rule_5ba6611f49a4_37 (e) :
    evaluate check_5ba6611f49a4_37 e = .opposed ↔ Violated check_5ba6611f49a4_37 e :=
  conflict_iff _ _
example : tests check_5ba6611f49a4_37 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第五十三条（节选）　优化营商环境工作主管部门或者有关部门发现损害营商环境行为的，应当督促相关部门或者下级人民政府限期改正；
分句条件义务
-/
def check_5ba6611f49a4_53 : Branch := ⟨.d, "优化营商环境工作主管部门或者有关部门发现损害营商环境行为的", "", "督促相关部门或者下级人民政府限期改正", ""⟩
theorem rule_5ba6611f49a4_53 (e) :
    evaluate check_5ba6611f49a4_53 e = .opposed ↔ Violated check_5ba6611f49a4_53 e :=
  conflict_iff _ _
example : tests check_5ba6611f49a4_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第四十一条（节选）　犬只死亡的，养犬人、犬只经营者应当将犬只尸体送至无害化处理场所，不得自行出售、掩埋、丢弃犬只尸体。
条件下的义务与禁止
-/
def check_8c3326efec32_41 : Branch := ⟨.db, "犬只死亡的", "养犬人、犬只经营者", "将犬只尸体送至无害化处理场所", "自行出售、掩埋、丢弃犬只尸体"⟩
theorem rule_8c3326efec32_41 (e) :
    evaluate check_8c3326efec32_41 e = .opposed ↔ Violated check_8c3326efec32_41 e :=
  conflict_iff _ _
example : tests check_8c3326efec32_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第四十条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_56768805f4ca_40 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_56768805f4ca_40 (e) :
    evaluate check_56768805f4ca_40 e = .opposed ↔ Violated check_56768805f4ca_40 e :=
  conflict_iff _ _
example : tests check_56768805f4ca_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第四十一条（节选）　在场地内堆存的，应当采用密闭式防尘网遮盖并防止因覆盖造成的二次污染；
分句条件义务
-/
def check_56768805f4ca_41 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网遮盖并防止因覆盖造成的二次污染", ""⟩
theorem rule_56768805f4ca_41 (e) :
    evaluate check_56768805f4ca_41 e = .opposed ↔ Violated check_56768805f4ca_41 e :=
  conflict_iff _ _
example : tests check_56768805f4ca_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第十四条（节选）　大佛寺石窟建设控制地带内进行工程建设前，应当进行考古勘探和环境影响评价，并依法履行相应的报批程序。
条件下的两项义务
-/
def check_09534db470f8_14 : Branch := ⟨.dd, "大佛寺石窟建设控制地带内进行工程建设前", "", "进行考古勘探和环境影响评价", "依法履行相应的报批程序"⟩
theorem rule_09534db470f8_14 (e) :
    evaluate check_09534db470f8_14 e = .opposed ↔ Violated check_09534db470f8_14 e :=
  conflict_iff _ _
example : tests check_09534db470f8_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第五十七条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_ae5fe15a34b6_57 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_ae5fe15a34b6_57 (e) :
    evaluate check_ae5fe15a34b6_57 e = .opposed ↔ Violated check_ae5fe15a34b6_57 e :=
  conflict_iff _ _
example : tests check_ae5fe15a34b6_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十七条（节选）　对实名举报的，应当反馈处理结果等情况。
分句条件义务
-/
def check_c3614a2155ae_17 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果等情况", ""⟩
theorem rule_c3614a2155ae_17 (e) :
    evaluate check_c3614a2155ae_17 e = .opposed ↔ Violated check_c3614a2155ae_17 e :=
  conflict_iff _ _
example : tests check_c3614a2155ae_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
