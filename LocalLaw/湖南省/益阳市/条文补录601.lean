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

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文节选
第三条（节选）　中心城区资江两岸城市设计经市人民政府批准后，应当报市人民代表大会常务委员会备案，并向社会公布。
条件下的两项义务
-/
def check_f82e0f3bdfe6_3 : Branch := ⟨.dd, "中心城区资江两岸城市设计经市人民政府批准后", "", "报市人民代表大会常务委员会备案", "向社会公布"⟩
theorem rule_f82e0f3bdfe6_3 (e) :
    evaluate check_f82e0f3bdfe6_3 e = .opposed ↔ Violated check_f82e0f3bdfe6_3 e :=
  conflict_iff _ _
example : tests check_f82e0f3bdfe6_3 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第十一条（节选）　市人民政府城乡规划主管部门组织编制市城市规划区山体水体保护规划时，应当采取论证会、听证会等方式广泛征求专家和公众意见，并将草案向社会公示。
条件下的两项义务
-/
def check_0aa0c0866e5c_11 : Branch := ⟨.dd, "市人民政府城乡规划主管部门组织编制市城市规划区山体水体保护规划时", "", "采取论证会、听证会等方式广泛征求专家和公众意见", "将草案向社会公示"⟩
theorem rule_0aa0c0866e5c_11 (e) :
    evaluate check_0aa0c0866e5c_11 e = .opposed ↔ Violated check_0aa0c0866e5c_11 e :=
  conflict_iff _ _
example : tests check_0aa0c0866e5c_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第十四条（节选）　城市总体规划和土地利用总体规划的修改涉及保护的山体水体时，应当先进行山体水体保护专题论证，并将市城市规划区山体水体保护规划纳入重要内容。
条件下的两项义务
-/
def check_0aa0c0866e5c_14 : Branch := ⟨.dd, "城市总体规划和土地利用总体规划的修改涉及保护的山体水体时", "", "先进行山体水体保护专题论证", "将市城市规划区山体水体保护规划纳入重要内容"⟩
theorem rule_0aa0c0866e5c_14 (e) :
    evaluate check_0aa0c0866e5c_14 e = .opposed ↔ Violated check_0aa0c0866e5c_14 e :=
  conflict_iff _ _
example : tests check_0aa0c0866e5c_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第二十七条（节选）　超过三个月的，应当进行绿化、铺装或者覆盖。
分句条件义务
-/
def check_729396205fcc_27 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者覆盖", ""⟩
theorem rule_729396205fcc_27 (e) :
    evaluate check_729396205fcc_27 e = .opposed ↔ Violated check_729396205fcc_27 e :=
  conflict_iff _ _
example : tests check_729396205fcc_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第三十三条（节选）　对不属于本级管辖的，应当及时移送并配合相关部门依法处置。
分句条件义务
-/
def check_729396205fcc_33 : Branch := ⟨.d, "对不属于本级管辖的", "", "及时移送并配合相关部门依法处置", ""⟩
theorem rule_729396205fcc_33 (e) :
    evaluate check_729396205fcc_33 e = .opposed ↔ Violated check_729396205fcc_33 e :=
  conflict_iff _ _
example : tests check_729396205fcc_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第三条（节选）　确需变更的，应当按照原审批程序报批。
分句条件义务
-/
def check_107252bc72e6_3 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序报批", ""⟩
theorem rule_107252bc72e6_3 (e) :
    evaluate check_107252bc72e6_3 e = .opposed ↔ Violated check_107252bc72e6_3 e :=
  conflict_iff _ _
example : tests check_107252bc72e6_3 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第十六条（节选）　不能立即处理的，应当投放至指定的收集暂存场所，并尽快处理。
条件下的两项义务
-/
def check_6b431ce82e03_16 : Branch := ⟨.dd, "不能立即处理的", "", "投放至指定的收集暂存场所", "尽快处理"⟩
theorem rule_6b431ce82e03_16 (e) :
    evaluate check_6b431ce82e03_16 e = .opposed ↔ Violated check_6b431ce82e03_16 e :=
  conflict_iff _ _
example : tests check_6b431ce82e03_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第十九条（节选）　生活垃圾收集、运输单位发现交付运输的生活垃圾不符合分类要求的，应当告知分类投放管理责任人改正；
分句条件义务
-/
def check_6b431ce82e03_19 : Branch := ⟨.d, "生活垃圾收集、运输单位发现交付运输的生活垃圾不符合分类要求的", "", "告知分类投放管理责任人改正", ""⟩
theorem rule_6b431ce82e03_19 (e) :
    evaluate check_6b431ce82e03_19 e = .opposed ↔ Violated check_6b431ce82e03_19 e :=
  conflict_iff _ _
example : tests check_6b431ce82e03_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十二条（节选）　资江流域新建、改建、扩建建设项目需要直接取用水资源的，建设单位应当编制建设项目水资源论证报告，并依法办理取水许可手续。
条件下的两项义务
-/
def check_3903067399c5_22 : Branch := ⟨.dd, "资江流域新建、改建、扩建建设项目需要直接取用水资源的", "建设单位", "编制建设项目水资源论证报告", "依法办理取水许可手续"⟩
theorem rule_3903067399c5_22 (e) :
    evaluate check_3903067399c5_22 e = .opposed ↔ Violated check_3903067399c5_22 e :=
  conflict_iff _ _
example : tests check_3903067399c5_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
