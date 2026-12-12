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

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第九条（节选）　有关部门接到举报后，应当及时处理，并将处理结果告知举报人。
条件下的两项义务
-/
def check_0b76e1a64b9a_9 : Branch := ⟨.dd, "有关部门接到举报后", "", "及时处理", "将处理结果告知举报人"⟩
theorem rule_0b76e1a64b9a_9 (e) :
    evaluate check_0b76e1a64b9a_9 e = .opposed ↔ Violated check_0b76e1a64b9a_9 e :=
  conflict_iff _ _
example : tests check_0b76e1a64b9a_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十条（节选）　经依法批准迁移或者拆除不可移动文物的，建设单位应当在所在地文物行政主管部门的监督指导下做好测绘、拍照、摄像和文字记录等资料收集工作，并将资料交文物行政主管部门存档。
条件下的两项义务
-/
def check_0b76e1a64b9a_20 : Branch := ⟨.dd, "经依法批准迁移或者拆除不可移动文物的", "建设单位", "在所在地文物行政主管部门的监督指导下做好测绘、拍照、摄像和文字记录等资料收集工作", "将资料交文物行政主管部门存档"⟩
theorem rule_0b76e1a64b9a_20 (e) :
    evaluate check_0b76e1a64b9a_20 e = .opposed ↔ Violated check_0b76e1a64b9a_20 e :=
  conflict_iff _ _
example : tests check_0b76e1a64b9a_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第十八条（节选）　任何单位和个人不得擅自改变规划预留的中小学校、幼儿园建设用地用途，不得侵占其界线范围内的土地。
两项禁止
-/
def check_bc5d833a08e2_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变规划预留的中小学校、幼儿园建设用地用途", "侵占其界线范围内的土地"⟩
theorem rule_bc5d833a08e2_18 (e) :
    evaluate check_bc5d833a08e2_18 e = .opposed ↔ Violated check_bc5d833a08e2_18 e :=
  conflict_iff _ _
example : tests check_bc5d833a08e2_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第十九条（节选）　市、县（市、区）人民政府在城市拆迁、旧城改造时，应当根据中小学校、幼儿园专项规划和现有中小学校、幼儿园用地面积，做好中小学校、幼儿园的扩建或者增容工作。
分句条件义务
-/
def check_bc5d833a08e2_19 : Branch := ⟨.d, "市、县（市、区）人民政府在城市拆迁、旧城改造时", "", "根据中小学校、幼儿园专项规划和现有中小学校、幼儿园用地面积，做好中小学校、幼儿园的扩建或者增容工作", ""⟩
theorem rule_bc5d833a08e2_19 (e) :
    evaluate check_bc5d833a08e2_19 e = .opposed ↔ Violated check_bc5d833a08e2_19 e :=
  conflict_iff _ _
example : tests check_bc5d833a08e2_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第十八条（节选）　因建设项目施工对古树名木生长造成损害的，建设单位应当承担养护、复壮费用，并承担相应责任。
条件下的两项义务
-/
def check_41c80db29a2b_18 : Branch := ⟨.dd, "因建设项目施工对古树名木生长造成损害的", "建设单位", "承担养护、复壮费用", "承担相应责任"⟩
theorem rule_41c80db29a2b_18 (e) :
    evaluate check_41c80db29a2b_18 e = .opposed ↔ Violated check_41c80db29a2b_18 e :=
  conflict_iff _ _
example : tests check_41c80db29a2b_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二十二条（节选）　暂不能入地的，应当采取套管、捆扎等措施进行规范，不得凌乱悬挂。
条件下的义务与禁止
-/
def check_c7acdcf67786_22 : Branch := ⟨.db, "暂不能入地的", "", "采取套管、捆扎等措施进行规范", "凌乱悬挂"⟩
theorem rule_c7acdcf67786_22 (e) :
    evaluate check_c7acdcf67786_22 e = .opposed ↔ Violated check_c7acdcf67786_22 e :=
  conflict_iff _ _
example : tests check_c7acdcf67786_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三十九条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_bb090d543ca6_39 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_bb090d543ca6_39 (e) :
    evaluate check_bb090d543ca6_39 e = .opposed ↔ Violated check_bb090d543ca6_39 e :=
  conflict_iff _ _
example : tests check_bb090d543ca6_39 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第六条（节选）　确需变更的，应当按照原批准程序报请批准。
分句条件义务
-/
def check_fc66f68e80e6_6 : Branch := ⟨.d, "确需变更的", "", "按照原批准程序报请批准", ""⟩
theorem rule_fc66f68e80e6_6 (e) :
    evaluate check_fc66f68e80e6_6 e = .opposed ↔ Violated check_fc66f68e80e6_6 e :=
  conflict_iff _ _
example : tests check_fc66f68e80e6_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第十八条（节选）　申请材料不齐全或者不符合法定形式的，应当一次性告知申请人需要补正或者更正的内容、期限。
分句条件义务
-/
def check_2ddb49be5c22_18 : Branch := ⟨.d, "申请材料不齐全或者不符合法定形式的", "", "一次性告知申请人需要补正或者更正的内容、期限", ""⟩
theorem rule_2ddb49be5c22_18 (e) :
    evaluate check_2ddb49be5c22_18 e = .opposed ↔ Violated check_2ddb49be5c22_18 e :=
  conflict_iff _ _
example : tests check_2ddb49be5c22_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第三十六条（节选）　抢修结束后，现场见证人员应当在抢修单上签字，并共同做好热用户财产安全保护工作。
条件下的两项义务
-/
def check_31d9dd2d0ee7_36 : Branch := ⟨.dd, "抢修结束后", "现场见证人员", "在抢修单上签字", "共同做好热用户财产安全保护工作"⟩
theorem rule_31d9dd2d0ee7_36 (e) :
    evaluate check_31d9dd2d0ee7_36 e = .opposed ↔ Violated check_31d9dd2d0ee7_36 e :=
  conflict_iff _ _
example : tests check_31d9dd2d0ee7_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
