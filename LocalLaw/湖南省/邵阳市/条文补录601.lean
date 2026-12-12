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

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第十四条（节选）　因交通事故或者其他侵权行为导致乡村公路及其附属设施损毁的，应当依法主张民事赔偿。
分句条件义务
-/
def check_193bcf9ccfb6_14 : Branch := ⟨.d, "因交通事故或者其他侵权行为导致乡村公路及其附属设施损毁的", "", "依法主张民事赔偿", ""⟩
theorem rule_193bcf9ccfb6_14 (e) :
    evaluate check_193bcf9ccfb6_14 e = .opposed ↔ Violated check_193bcf9ccfb6_14 e :=
  conflict_iff _ _
example : tests check_193bcf9ccfb6_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十条（节选）　任何单位和个人不得侵占、破坏乡村清洁设施，不得阻止、妨碍乡村清洁设施的建设或者运行。
两项禁止
-/
def check_c0b764f00d2f_10 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、破坏乡村清洁设施", "阻止、妨碍乡村清洁设施的建设或者运行"⟩
theorem rule_c0b764f00d2f_10 (e) :
    evaluate check_c0b764f00d2f_10 e = .opposed ↔ Violated check_c0b764f00d2f_10 e :=
  conflict_iff _ _
example : tests check_c0b764f00d2f_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邵阳市农村集中式饮用水安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
原文节选
第八条（节选）　对水质不符合饮用水卫生标准的，应当督促供水单位限期改进，并依据有关法律法规予以处罚。
条件下的两项义务
-/
def check_8f59b241da07_8 : Branch := ⟨.dd, "对水质不符合饮用水卫生标准的", "", "督促供水单位限期改进", "依据有关法律法规予以处罚"⟩
theorem rule_8f59b241da07_8 (e) :
    evaluate check_8f59b241da07_8 e = .opposed ↔ Violated check_8f59b241da07_8 e :=
  conflict_iff _ _
example : tests check_8f59b241da07_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第七条（节选）　对需要传承的，应当采取有效措施支持传承。
分句条件义务
-/
def check_94c339873187_7 : Branch := ⟨.d, "对需要传承的", "", "采取有效措施支持传承", ""⟩
theorem rule_94c339873187_7 (e) :
    evaluate check_94c339873187_7 e = .opposed ↔ Violated check_94c339873187_7 e :=
  conflict_iff _ _
example : tests check_94c339873187_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第十条（节选）　临时用地期满后，应当恢复原状。
分句条件义务
-/
def check_fce4dcc2ca80_10 : Branch := ⟨.d, "临时用地期满后", "", "恢复原状", ""⟩
theorem rule_fce4dcc2ca80_10 (e) :
    evaluate check_fce4dcc2ca80_10 e = .opposed ↔ Violated check_fce4dcc2ca80_10 e :=
  conflict_iff _ _
example : tests check_fce4dcc2ca80_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第七条（节选）　市、县（市、区）人民政府在向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，应当将大气颗粒物污染防治情况列入报告内容，依法接受监督。
分句条件义务
-/
def check_a75f9036b285_7 : Branch := ⟨.d, "市、县（市、区）人民政府在向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时", "", "将大气颗粒物污染防治情况列入报告内容，依法接受监督", ""⟩
theorem rule_a75f9036b285_7 (e) :
    evaluate check_a75f9036b285_7 e = .opposed ↔ Violated check_a75f9036b285_7 e :=
  conflict_iff _ _
example : tests check_a75f9036b285_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第九条（节选）　在场地内堆存的，应当采用密闭式防尘网（布）遮盖；
分句条件义务
-/
def check_a75f9036b285_9 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网（布）遮盖", ""⟩
theorem rule_a75f9036b285_9 (e) :
    evaluate check_a75f9036b285_9 e = .opposed ↔ Violated check_a75f9036b285_9 e :=
  conflict_iff _ _
example : tests check_a75f9036b285_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十一条（节选）　施工结束后，应当及时恢复原貌。
分句条件义务
-/
def check_a75f9036b285_11 : Branch := ⟨.d, "施工结束后", "", "及时恢复原貌", ""⟩
theorem rule_a75f9036b285_11 (e) :
    evaluate check_a75f9036b285_11 e = .opposed ↔ Violated check_a75f9036b285_11 e :=
  conflict_iff _ _
example : tests check_a75f9036b285_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第八条（节选）　市、县（市、区）、乡镇人民政府在向本级人民代表大会常务委员会或者乡镇人民代表大会报告城乡规划的实施情况时，应当将村庄规划、村民建房、耕地保护情况纳入报告内容，并依法接受监督。
条件下的两项义务
-/
def check_d61771679628_8 : Branch := ⟨.dd, "市、县（市、区）、乡镇人民政府在向本级人民代表大会常务委员会或者乡镇人民代表大会报告城乡规划的实施情况时", "", "将村庄规划、村民建房、耕地保护情况纳入报告内容", "依法接受监督"⟩
theorem rule_d61771679628_8 (e) :
    evaluate check_d61771679628_8 e = .opposed ↔ Violated check_d61771679628_8 e :=
  conflict_iff _ _
example : tests check_d61771679628_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第十七条（节选）　确因选址困难需切坡的，应当按照有关技术规范做好坡体防护，确保安全。
分句条件义务
-/
def check_d61771679628_17 : Branch := ⟨.d, "确因选址困难需切坡的", "", "按照有关技术规范做好坡体防护，确保安全", ""⟩
theorem rule_d61771679628_17 (e) :
    evaluate check_d61771679628_17 e = .opposed ↔ Violated check_d61771679628_17 e :=
  conflict_iff _ _
example : tests check_d61771679628_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二十九条（节选）　供水、供电等单位为村民建房施工现场办理水、电等供应或者接入手续时，应当要求建房村民出示乡镇人民政府批准建房文件；
分句条件义务
-/
def check_d61771679628_29 : Branch := ⟨.d, "供水、供电等单位为村民建房施工现场办理水、电等供应或者接入手续时", "", "要求建房村民出示乡镇人民政府批准建房文件", ""⟩
theorem rule_d61771679628_29 (e) :
    evaluate check_d61771679628_29 e = .opposed ↔ Violated check_d61771679628_29 e :=
  conflict_iff _ _
example : tests check_d61771679628_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市社区戒毒社区康复条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6
原文节选
第五条（节选）　公安机关作出责令社区戒毒、社区康复决定的，应当查明社区戒毒社区康复人员的户籍地和现居住地，并在责令社区戒毒、社区康复决定书中载明执行地。
条件下的两项义务
-/
def check_890f385df282_5 : Branch := ⟨.dd, "公安机关作出责令社区戒毒、社区康复决定的", "", "查明社区戒毒社区康复人员的户籍地和现居住地", "在责令社区戒毒、社区康复决定书中载明执行地"⟩
theorem rule_890f385df282_5 (e) :
    evaluate check_890f385df282_5 e = .opposed ↔ Violated check_890f385df282_5 e :=
  conflict_iff _ _
example : tests check_890f385df282_5 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第九条（节选）　工业集聚区污水集中处理设施运营单位应当保证污水处理设施正常运行，不得擅自停运。
义务与禁止
-/
def check_35b2af2797c6_9 : Branch := ⟨.db, "", "工业集聚区污水集中处理设施运营单位", "保证污水处理设施正常运行", "擅自停运"⟩
theorem rule_35b2af2797c6_9 (e) :
    evaluate check_35b2af2797c6_9 e = .opposed ↔ Violated check_35b2af2797c6_9 e :=
  conflict_iff _ _
example : tests check_35b2af2797c6_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十条（节选）　未经批准，任何单位和个人不得在资江干流及其支流、水库、渠道新建、改建、扩建排污口；
分句条件禁止
-/
def check_35b2af2797c6_10 : Branch := ⟨.b, "未经批准", "任何单位和个人", "在资江干流及其支流、水库、渠道新建、改建、扩建排污口", ""⟩
theorem rule_35b2af2797c6_10 (e) :
    evaluate check_35b2af2797c6_10 e = .opposed ↔ Violated check_35b2af2797c6_10 e :=
  conflict_iff _ _
example : tests check_35b2af2797c6_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十条（节选）　新建、改建、扩建建设项目需要直接取用水资源的，建设单位应当编制建设项目水资源论证报告，并依法办理取水许可手续。
条件下的两项义务
-/
def check_35b2af2797c6_20 : Branch := ⟨.dd, "新建、改建、扩建建设项目需要直接取用水资源的", "建设单位", "编制建设项目水资源论证报告", "依法办理取水许可手续"⟩
theorem rule_35b2af2797c6_20 (e) :
    evaluate check_35b2af2797c6_20 e = .opposed ↔ Violated check_35b2af2797c6_20 e :=
  conflict_iff _ _
example : tests check_35b2af2797c6_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第八条（节选）　邵水流域县级以上人民政府在向本级人民代表大会及其常务委员会报告环境状况和环境保护目标完成情况时，应当将邵水保护工作情况列入报告内容，依法接受监督。
分句条件义务
-/
def check_324d4842daa0_8 : Branch := ⟨.d, "邵水流域县级以上人民政府在向本级人民代表大会及其常务委员会报告环境状况和环境保护目标完成情况时", "", "将邵水保护工作情况列入报告内容，依法接受监督", ""⟩
theorem rule_324d4842daa0_8 (e) :
    evaluate check_324d4842daa0_8 e = .opposed ↔ Violated check_324d4842daa0_8 e :=
  conflict_iff _ _
example : tests check_324d4842daa0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第十条（节选）　未经批准，任何单位和个人不得在邵水河道及两岸新建、改建、扩建入河排污口；
分句条件禁止
-/
def check_324d4842daa0_10 : Branch := ⟨.b, "未经批准", "任何单位和个人", "在邵水河道及两岸新建、改建、扩建入河排污口", ""⟩
theorem rule_324d4842daa0_10 (e) :
    evaluate check_324d4842daa0_10 e = .opposed ↔ Violated check_324d4842daa0_10 e :=
  conflict_iff _ _
example : tests check_324d4842daa0_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第十二条（节选）　相关责任单位应当及时做好河道垃圾、漂浮物、有害藻类的清理打捞，不得向下游排放。
义务与禁止
-/
def check_324d4842daa0_12 : Branch := ⟨.db, "", "相关责任单位", "及时做好河道垃圾、漂浮物、有害藻类的清理打捞", "向下游排放"⟩
theorem rule_324d4842daa0_12 (e) :
    evaluate check_324d4842daa0_12 e = .opposed ↔ Violated check_324d4842daa0_12 e :=
  conflict_iff _ _
example : tests check_324d4842daa0_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
