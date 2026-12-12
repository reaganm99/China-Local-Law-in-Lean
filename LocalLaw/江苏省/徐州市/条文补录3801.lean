import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第十三条（节选）　建设单位新建、改建、扩建建筑物应当按照停车泊位标准配建停车场。
依规办理核对
-/
def check_afc6089e8fc8_13 : Rule := ⟨"建设单位新建、改建、扩建建筑物", none, .applyRule, "停车泊位标准",
    "停车泊位标准", [], some "配建停车场"⟩
theorem rule_afc6089e8fc8_13 (e : Evidence) :
    review check_afc6089e8fc8_13 e = .unmet ↔ gap check_afc6089e8fc8_13 e :=
  gap_iff check_afc6089e8fc8_13 e
example : tests check_afc6089e8fc8_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第八条（节选）　公园、广场、绿地等公共场所，应当结合实际条件配套建设公共体育设施。
结合因素核对
-/
def check_92fbde378dae_8 : Rule := ⟨"公园、广场、绿地等公共场所，", none, .consider, "实际条件",
    "实际条件", [], some "配套建设公共体育设施"⟩
theorem rule_92fbde378dae_8 (e : Evidence) :
    review check_92fbde378dae_8 e = .unmet ↔ gap check_92fbde378dae_8 e :=
  gap_iff check_92fbde378dae_8 e
example : tests check_92fbde378dae_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第二条（节选）　在本市行政区域内从事农业机械安全监督管理，驾驶（操作）农业机械以及与农业机械作业安全有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_98023ace6ed6_2 : Rule := ⟨"在本市行政区域内从事农业机械安全监督管理，驾驶（操作）农业机械以及与农业机械作业安全有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_98023ace6ed6_2 (e : Evidence) :
    review check_98023ace6ed6_2 e = .unmet ↔ gap check_98023ace6ed6_2 e :=
  gap_iff check_98023ace6ed6_2 e
example : tests check_98023ace6ed6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第九条（节选）　城乡规划部门编制控制性详细规划应当按照城乡供水专项规划的要求，对供水管网及其附属设施作出综合安排。
依规办理核对
-/
def check_150bbff7aa16_9 : Rule := ⟨"城乡规划部门编制控制性详细规划", none, .applyRule, "城乡供水专项规划的要求",
    "城乡供水专项规划的要求", [], some "对供水管网及其附属设施作出综合安排"⟩
theorem rule_150bbff7aa16_9 (e : Evidence) :
    review check_150bbff7aa16_9 e = .unmet ↔ gap check_150bbff7aa16_9 e :=
  gap_iff check_150bbff7aa16_9 e
example : tests check_150bbff7aa16_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第三条（节选）　网格化服务管理应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
原则适用核对
-/
def check_82a0736ffbda_3 : Rule := ⟨"网格化服务管理", none, .principle, "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则",
    "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则", [], none⟩
theorem rule_82a0736ffbda_3 (e : Evidence) :
    review check_82a0736ffbda_3 e = .unmet ↔ gap check_82a0736ffbda_3 e :=
  gap_iff check_82a0736ffbda_3 e
example : tests check_82a0736ffbda_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第六条（节选）　制定、修改和实施城乡规划应当符合历史文化名城、名镇、名村、街区保护的要求。
符合要求核对
-/
def check_759c76a728db_6 : Rule := ⟨"制定、修改和实施城乡规划", none, .matchRule, "历史文化名城、名镇、名村、街区保护的要求",
    "历史文化名城、名镇、名村、街区保护的要求", [], none⟩
theorem rule_759c76a728db_6 (e : Evidence) :
    review check_759c76a728db_6 e = .unmet ↔ gap check_759c76a728db_6 e :=
  gap_iff check_759c76a728db_6 e
example : tests check_759c76a728db_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第四条（节选）　城市地下空间开发利用应当遵循规划引领、公共优先、分层利用、共享互联、安全可控、绿色环保、地下与地上相协调的原则。
原则适用核对
-/
def check_54790fd5b64a_4 : Rule := ⟨"城市地下空间开发利用", none, .principle, "规划引领、公共优先、分层利用、共享互联、安全可控、绿色环保、地下与地上相协调的原则",
    "规划引领、公共优先、分层利用、共享互联、安全可控、绿色环保、地下与地上相协调的原则", [], none⟩
theorem rule_54790fd5b64a_4 (e : Evidence) :
    review check_54790fd5b64a_4 e = .unmet ↔ gap check_54790fd5b64a_4 e :=
  gap_iff check_54790fd5b64a_4 e
example : tests check_54790fd5b64a_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十六条（节选）　安装门窗防护栏、遮阳棚、空调外机、太阳能设施或者封闭阳台等，应当符合市城市建筑外立面容貌标准。
符合要求核对
-/
def check_c7341430f932_16 : Rule := ⟨"安装门窗防护栏、遮阳棚、空调外机、太阳能设施或者封闭阳台等，", none, .matchRule, "市城市建筑外立面容貌标准",
    "市城市建筑外立面容貌标准", [], none⟩
theorem rule_c7341430f932_16 (e : Evidence) :
    review check_c7341430f932_16 e = .unmet ↔ gap check_c7341430f932_16 e :=
  gap_iff check_c7341430f932_16 e
example : tests check_c7341430f932_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第四条（节选）　工会劳动法律监督工作，应当遵循依法监督、实事求是、依靠群众、与有关部门密切合作的原则。
原则适用核对
-/
def check_48f8df0f15a1_4 : Rule := ⟨"工会劳动法律监督工作，", none, .principle, "依法监督、实事求是、依靠群众、与有关部门密切合作的原则",
    "依法监督、实事求是、依靠群众、与有关部门密切合作的原则", [], none⟩
theorem rule_48f8df0f15a1_4 (e : Evidence) :
    review check_48f8df0f15a1_4 e = .unmet ↔ gap check_48f8df0f15a1_4 e :=
  gap_iff check_48f8df0f15a1_4 e
example : tests check_48f8df0f15a1_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第三条（节选）　房屋使用安全管理应当遵循属地管理、规范使用、预防为主、防治结合、保障安全的原则。
原则适用核对
-/
def check_63d14417e4a3_3 : Rule := ⟨"房屋使用安全管理", none, .principle, "属地管理、规范使用、预防为主、防治结合、保障安全的原则",
    "属地管理、规范使用、预防为主、防治结合、保障安全的原则", [], none⟩
theorem rule_63d14417e4a3_3 (e : Evidence) :
    review check_63d14417e4a3_3 e = .unmet ↔ gap check_63d14417e4a3_3 e :=
  gap_iff check_63d14417e4a3_3 e
example : tests check_63d14417e4a3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第三十九条（节选）　工业和信息化、市场监管、商务、邮政、农业农村、文化广电和旅游等主管部门，应当按照本条例关于源头减量的规定做好监督管理工作。
依规办理核对
-/
def check_ccf36245318f_39 : Rule := ⟨"工业和信息化、市场监管、商务、邮政、农业农村、文化广电和旅游等主管部门，", none, .applyRule, "本条例关于源头减量的规定",
    "本条例关于源头减量的规定", [], some "做好监督管理工作"⟩
theorem rule_ccf36245318f_39 (e : Evidence) :
    review check_ccf36245318f_39 e = .unmet ↔ gap check_ccf36245318f_39 e :=
  gap_iff check_ccf36245318f_39 e
example : tests check_ccf36245318f_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
