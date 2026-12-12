import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第三条（节选）　学生人身伤害事故的预防与处理应当遵循预防为主、社会参与、各负其责和及时、合法、公正的原则。
原则适用核对
-/
def check_44043b58d5e1_3 : Rule := ⟨"学生人身伤害事故的预防与处理", none, .principle, "预防为主、社会参与、各负其责和及时、合法、公正的原则",
    "预防为主、社会参与、各负其责和及时、合法、公正的原则", [], none⟩
theorem rule_44043b58d5e1_3 (e : Evidence) :
    review check_44043b58d5e1_3 e = .unmet ↔ gap check_44043b58d5e1_3 e :=
  gap_iff check_44043b58d5e1_3 e
example : tests check_44043b58d5e1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三条（节选）　公共资源交易应当遵循公开、公平、公正和诚实信用原则。
原则适用核对
-/
def check_8d9ba4f5e1fb_3 : Rule := ⟨"公共资源交易", none, .principle, "公开、公平、公正和诚实信用原则",
    "公开、公平、公正和诚实信用原则", [], none⟩
theorem rule_8d9ba4f5e1fb_3 (e : Evidence) :
    review check_8d9ba4f5e1fb_3 e = .unmet ↔ gap check_8d9ba4f5e1fb_3 e :=
  gap_iff check_8d9ba4f5e1fb_3 e
example : tests check_8d9ba4f5e1fb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第三条（节选）　网格化服务管理应当坚持党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则。
原则适用核对
-/
def check_82f0cc302c97_3 : Rule := ⟨"网格化服务管理", none, .principle, "党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则",
    "党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则", [], none⟩
theorem rule_82f0cc302c97_3 (e : Evidence) :
    review check_82f0cc302c97_3 e = .unmet ↔ gap check_82f0cc302c97_3 e :=
  gap_iff check_82f0cc302c97_3 e
example : tests check_82f0cc302c97_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三条（节选）　城市更新应当遵循政府引导、规划引领、统筹推进、多元参与、共建共享的原则。
原则适用核对
-/
def check_efbf6f3cbffc_3 : Rule := ⟨"城市更新", none, .principle, "政府引导、规划引领、统筹推进、多元参与、共建共享的原则",
    "政府引导、规划引领、统筹推进、多元参与、共建共享的原则", [], none⟩
theorem rule_efbf6f3cbffc_3 (e : Evidence) :
    review check_efbf6f3cbffc_3 e = .unmet ↔ gap check_efbf6f3cbffc_3 e :=
  gap_iff check_efbf6f3cbffc_3 e
example : tests check_efbf6f3cbffc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第三条（节选）　城市管理应当遵循政府主导、公众参与、以人为本、服务优先、依法综合管理的原则。
原则适用核对
-/
def check_c30e87c6a164_3 : Rule := ⟨"城市管理", none, .principle, "政府主导、公众参与、以人为本、服务优先、依法综合管理的原则",
    "政府主导、公众参与、以人为本、服务优先、依法综合管理的原则", [], none⟩
theorem rule_c30e87c6a164_3 (e : Evidence) :
    review check_c30e87c6a164_3 e = .unmet ↔ gap check_c30e87c6a164_3 e :=
  gap_iff check_c30e87c6a164_3 e
example : tests check_c30e87c6a164_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第五条（节选）　工会劳动法律监督工作应当遵循依法监督、实事求是、依靠群众、密切配合的原则。
原则适用核对
-/
def check_d12ec12d1618_5 : Rule := ⟨"工会劳动法律监督工作", none, .principle, "依法监督、实事求是、依靠群众、密切配合的原则",
    "依法监督", ["实事求是", "依靠群众", "密切配合"], none⟩
theorem rule_d12ec12d1618_5 (e : Evidence) :
    review check_d12ec12d1618_5 e = .unmet ↔ gap check_d12ec12d1618_5 e :=
  gap_iff check_d12ec12d1618_5 e
example : tests check_d12ec12d1618_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，应当依照本条例，履行拥军优属的职责和义务。
依规办理核对
-/
def check_2947e2d52673_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，", some "本市行政区域内", .applyRule, "本条例",
    "本条例", [], some "履行拥军优属的职责和义务"⟩
theorem rule_2947e2d52673_2 (e : Evidence) :
    review check_2947e2d52673_2 e = .unmet ↔ gap check_2947e2d52673_2 e :=
  gap_iff check_2947e2d52673_2 e
example : tests check_2947e2d52673_2 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十六条（节选）　道路测试、示范应用应当遵守道路交通安全法律、法规。
遵守执行核对
-/
def check_58d4255729b2_26 : Rule := ⟨"道路测试、示范应用", none, .observe, "道路交通安全法律、法规",
    "道路交通安全法律、法规", [], none⟩
theorem rule_58d4255729b2_26 (e : Evidence) :
    review check_58d4255729b2_26 e = .unmet ↔ gap check_58d4255729b2_26 e :=
  gap_iff check_58d4255729b2_26 e
example : tests check_58d4255729b2_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第四条（节选）　生活垃圾分类管理应当遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
原则适用核对
-/
def check_e29b95f24a95_4 : Rule := ⟨"生活垃圾分类管理", none, .principle, "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则",
    "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则", [], none⟩
theorem rule_e29b95f24a95_4 (e : Evidence) :
    review check_e29b95f24a95_4 e = .unmet ↔ gap check_e29b95f24a95_4 e :=
  gap_iff check_e29b95f24a95_4 e
example : tests check_e29b95f24a95_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十四条（节选）　建设用地面积达到二万平方米以上的新建民用建筑，应当按照有关规定同步建设雨水收集利用系统。
依规办理核对
-/
def check_70211215ceab_34 : Rule := ⟨"建设用地面积达到二万平方米以上的新建民用建筑，", none, .applyRule, "有关规定",
    "有关规定", [], some "同步建设雨水收集利用系统"⟩
theorem rule_70211215ceab_34 (e : Evidence) :
    review check_70211215ceab_34 e = .unmet ↔ gap check_70211215ceab_34 e :=
  gap_iff check_70211215ceab_34 e
example : tests check_70211215ceab_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_c8b59d605363_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c8b59d605363_2 (e : Evidence) :
    review check_c8b59d605363_2 e = .unmet ↔ gap check_c8b59d605363_2 e :=
  gap_iff check_c8b59d605363_2 e
example : tests check_c8b59d605363_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第十一条（节选）　饮用水地表水水源一、二级保护区的水质，应当执行国家《地表水环境质量标准》。
遵守执行核对
-/
def check_a377b3df02c0_11 : Rule := ⟨"饮用水地表水水源一、二级保护区的水质，", none, .observe, "国家《地表水环境质量标准》",
    "国家《地表水环境质量标准》", [], none⟩
theorem rule_a377b3df02c0_11 (e : Evidence) :
    review check_a377b3df02c0_11 e = .unmet ↔ gap check_a377b3df02c0_11 e :=
  gap_iff check_a377b3df02c0_11 e
example : tests check_a377b3df02c0_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
