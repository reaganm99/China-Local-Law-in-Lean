import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第四条（节选）　东西山绿化应当遵循政府领导、社会参与;分步推进、建管并重的原则。
同一记录办理事项核对
-/
def check_12753e8c963d_4 : Rule :=
  ⟨"东西山绿化应当", false, .actFollow, "政府领导、社会参与;分步推进、建管并重的原则"⟩
theorem rule_12753e8c963d_4 (e : Evidence) :
    review check_12753e8c963d_4 e = .matched ↔ backed check_12753e8c963d_4 e :=
  matched_iff check_12753e8c963d_4 e
example : tests check_12753e8c963d_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第十七条（节选）　市、有关区（县）人民政府应当组织有关部门建立护林组织，
同一记录办理事项核对
-/
def check_12753e8c963d_17 : Rule :=
  ⟨"市、有关区（县）人民政府应当", false, .actOrganize, "有关部门建立护林组织"⟩
theorem rule_12753e8c963d_17 (e : Evidence) :
    review check_12753e8c963d_17 e = .matched ↔ backed check_12753e8c963d_17 e :=
  matched_iff check_12753e8c963d_17 e
example : tests check_12753e8c963d_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第二十一条（节选）　中小学校、幼儿园门前及周围道路应当设置规范的警告、限速、禁鸣、让行等交通标志、标线。
同一记录办理事项核对
-/
def check_664e89766914_21 : Rule :=
  ⟨"中小学校、幼儿园门前及周围道路应当", false, .actSetUp, "规范的警告、限速、禁鸣、让行等交通标志、标线"⟩
theorem rule_664e89766914_21 (e : Evidence) :
    review check_664e89766914_21 e = .matched ↔ backed check_664e89766914_21 e :=
  matched_iff check_664e89766914_21 e
example : tests check_664e89766914_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第十三条（节选）　新建、改建公共体育设施，应当设置残疾人通道等无障碍设施。
同一记录办理事项核对
-/
def check_4d6bf2d4a39f_13 : Rule :=
  ⟨"新建、改建公共体育设施，应当", false, .actSetUp, "残疾人通道等无障碍设施"⟩
theorem rule_4d6bf2d4a39f_13 (e : Evidence) :
    review check_4d6bf2d4a39f_13 e = .matched ↔ backed check_4d6bf2d4a39f_13 e :=
  matched_iff check_4d6bf2d4a39f_13 e
example : tests check_4d6bf2d4a39f_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十五条（节选）　在公园出入口、主要园路、建（构）筑物出入口及公共厕所等处应当设置无障碍设施。
同一记录办理事项核对
-/
def check_22daefde6d10_15 : Rule :=
  ⟨"在公园出入口、主要园路、建（构）筑物出入口及公共厕所等处应当", false, .actSetUp, "无障碍设施"⟩
theorem rule_22daefde6d10_15 (e : Evidence) :
    review check_22daefde6d10_15 e = .matched ↔ backed check_22daefde6d10_15 e :=
  matched_iff check_22daefde6d10_15 e
example : tests check_22daefde6d10_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三十五条（节选）　公园入口处明显位置应当设置游园示意图、公园简介、游园须知，
同一记录办理事项核对
-/
def check_22daefde6d10_35 : Rule :=
  ⟨"公园入口处明显位置应当", false, .actSetUp, "游园示意图、公园简介、游园须知"⟩
theorem rule_22daefde6d10_35 (e : Evidence) :
    review check_22daefde6d10_35 e = .matched ↔ backed check_22daefde6d10_35 e :=
  matched_iff check_22daefde6d10_35 e
example : tests check_22daefde6d10_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第十五条（节选）　在兰村泉域水资源保护区内，有替代水源能满足生活、生产和生态环境用水的区域，市、所在县（市、区）人民政府应当采取关井压采措施。
同一记录办理事项核对
-/
def check_d37420083469_15 : Rule :=
  ⟨"在兰村泉域水资源保护区内，有替代水源能满足生活、生产和生态环境用水的区域，市、所在县（市、区）人民政府应当", false, .actTake, "关井压采措施"⟩
theorem rule_d37420083469_15 (e : Evidence) :
    review check_d37420083469_15 e = .matched ↔ backed check_d37420083469_15 e :=
  matched_iff check_d37420083469_15 e
example : tests check_d37420083469_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第十一条（节选）　犬龄满三个月的，养犬人应当申请养犬登记。
同一记录办理事项核对
-/
def check_8d9d6755b5dc_11 : Rule :=
  ⟨"犬龄满三个月的，养犬人应当", false, .actApplyFor, "养犬登记"⟩
theorem rule_8d9d6755b5dc_11 (e : Evidence) :
    review check_8d9d6755b5dc_11 e = .matched ↔ backed check_8d9d6755b5dc_11 e :=
  matched_iff check_8d9d6755b5dc_11 e
example : tests check_8d9d6755b5dc_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二十九条（节选）　建房人应当接受乡（镇）人民政府和村级组织的监督管理。
同一记录办理事项核对
-/
def check_76cfd516c917_29 : Rule :=
  ⟨"建房人应当", false, .actUndergo, "乡（镇）人民政府和村级组织的监督管理"⟩
theorem rule_76cfd516c917_29 (e : Evidence) :
    review check_76cfd516c917_29 e = .matched ↔ backed check_76cfd516c917_29 e :=
  matched_iff check_76cfd516c917_29 e
example : tests check_76cfd516c917_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第三条（节选）　博物馆发展应当遵循政府主导、社会参与、便民惠民的原则，
同一记录办理事项核对
-/
def check_d61fdf7a08d0_3 : Rule :=
  ⟨"博物馆发展应当", false, .actFollow, "政府主导、社会参与、便民惠民的原则"⟩
theorem rule_d61fdf7a08d0_3 (e : Evidence) :
    review check_d61fdf7a08d0_3 e = .matched ↔ backed check_d61fdf7a08d0_3 e :=
  matched_iff check_d61fdf7a08d0_3 e
example : tests check_d61fdf7a08d0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十二条（节选）　市、县（市、区）人民政府对已经建成或者尚在建设中的博物馆，应当完善周边市政设施，
同一记录办理事项核对
-/
def check_d61fdf7a08d0_12 : Rule :=
  ⟨"市、县（市、区）人民政府对已经建成或者尚在建设中的博物馆，应当", false, .actImprove, "周边市政设施"⟩
theorem rule_d61fdf7a08d0_12 (e : Evidence) :
    review check_d61fdf7a08d0_12 e = .matched ↔ backed check_d61fdf7a08d0_12 e :=
  matched_iff check_d61fdf7a08d0_12 e
example : tests check_d61fdf7a08d0_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第十二条（节选）　新建、改建和扩建商业中心、商业街区或者大型商业网点，城乡规划、发展和改革等部门应当征求市商业网点主管部门的意见。
同一记录办理事项核对
-/
def check_8a78364c442b_12 : Rule :=
  ⟨"新建、改建和扩建商业中心、商业街区或者大型商业网点，城乡规划、发展和改革等部门应当", false, .actSeek, "市商业网点主管部门的意见"⟩
theorem rule_8a78364c442b_12 (e : Evidence) :
    review check_8a78364c442b_12 e = .matched ↔ backed check_8a78364c442b_12 e :=
  matched_iff check_8a78364c442b_12 e
example : tests check_8a78364c442b_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第四条（节选）　城市绿化应当遵循治山、治水、治气、治城一体推进理念，
同一记录办理事项核对
-/
def check_c2ddfae5d921_4 : Rule :=
  ⟨"城市绿化应当", false, .actFollow, "治山、治水、治气、治城一体推进理念"⟩
theorem rule_c2ddfae5d921_4 (e : Evidence) :
    review check_c2ddfae5d921_4 e = .matched ↔ backed check_c2ddfae5d921_4 e :=
  matched_iff check_c2ddfae5d921_4 e
example : tests check_c2ddfae5d921_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第二十二条（节选）　工程建设项目因客观环境限制绿化用地达不到规定标准的，经市人民政府批准，建设单位应当缴纳缺建绿地补偿金。
同一记录办理事项核对
-/
def check_c2ddfae5d921_22 : Rule :=
  ⟨"工程建设项目因客观环境限制绿化用地达不到规定标准的，经市人民政府批准，建设单位应当", false, .actPay, "缺建绿地补偿金"⟩
theorem rule_c2ddfae5d921_22 (e : Evidence) :
    review check_c2ddfae5d921_22 e = .matched ↔ backed check_c2ddfae5d921_22 e :=
  matched_iff check_c2ddfae5d921_22 e
example : tests check_c2ddfae5d921_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第二十六条（节选）　临时绿地应当设置明显标志。
同一记录办理事项核对
-/
def check_c2ddfae5d921_26 : Rule :=
  ⟨"临时绿地应当", false, .actSetUp, "明显标志"⟩
theorem rule_c2ddfae5d921_26 (e : Evidence) :
    review check_c2ddfae5d921_26 e = .matched ↔ backed check_c2ddfae5d921_26 e :=
  matched_iff check_c2ddfae5d921_26 e
example : tests check_c2ddfae5d921_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三十八条（节选）　自行运输生活垃圾的单位，应当设置垃圾收集设施，
同一记录办理事项核对
-/
def check_978e1ca95937_38 : Rule :=
  ⟨"自行运输生活垃圾的单位，应当", false, .actSetUp, "垃圾收集设施"⟩
theorem rule_978e1ca95937_38 (e : Evidence) :
    review check_978e1ca95937_38 e = .matched ↔ backed check_978e1ca95937_38 e :=
  matched_iff check_978e1ca95937_38 e
example : tests check_978e1ca95937_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十二条（节选）　公民应当遵守公共秩序文明行为规范，
同一记录办理事项核对
-/
def check_d817394c7037_12 : Rule :=
  ⟨"公民应当", false, .actObserve, "公共秩序文明行为规范"⟩
theorem rule_d817394c7037_12 (e : Evidence) :
    review check_d817394c7037_12 e = .matched ↔ backed check_d817394c7037_12 e :=
  matched_iff check_d817394c7037_12 e
example : tests check_d817394c7037_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十三条（节选）　公民应当遵守交通文明行为规范，
同一记录办理事项核对
-/
def check_d817394c7037_13 : Rule :=
  ⟨"公民应当", false, .actObserve, "交通文明行为规范"⟩
theorem rule_d817394c7037_13 (e : Evidence) :
    review check_d817394c7037_13 e = .matched ↔ backed check_d817394c7037_13 e :=
  matched_iff check_d817394c7037_13 e
example : tests check_d817394c7037_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十四条（节选）　公民应当遵守社区公共文明行为规范，
同一记录办理事项核对
-/
def check_d817394c7037_14 : Rule :=
  ⟨"公民应当", false, .actObserve, "社区公共文明行为规范"⟩
theorem rule_d817394c7037_14 (e : Evidence) :
    review check_d817394c7037_14 e = .matched ↔ backed check_d817394c7037_14 e :=
  matched_iff check_d817394c7037_14 e
example : tests check_d817394c7037_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十九条（节选）　市、县（市、区）人民政府有关部门或者社会组织应当建立文明行为记录制度，
同一记录办理事项核对
-/
def check_d817394c7037_19 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门或者社会组织应当", false, .actBuild, "文明行为记录制度"⟩
theorem rule_d817394c7037_19 (e : Evidence) :
    review check_d817394c7037_19 e = .matched ↔ backed check_d817394c7037_19 e :=
  matched_iff check_d817394c7037_19 e
example : tests check_d817394c7037_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第二十三条（节选）　市、县（市、区）人民政府社会信用建设有关部门应当建立公共信用信息平台，
同一记录办理事项核对
-/
def check_d817394c7037_23 : Rule :=
  ⟨"市、县（市、区）人民政府社会信用建设有关部门应当", false, .actBuild, "公共信用信息平台"⟩
theorem rule_d817394c7037_23 (e : Evidence) :
    review check_d817394c7037_23 e = .matched ↔ backed check_d817394c7037_23 e :=
  matched_iff check_d817394c7037_23 e
example : tests check_d817394c7037_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第三条（节选）　晋阳古城遗址的保护管理应当遵循长期规划与分步实施、有效保护与合理利用、继承历史文化遗产与创新文化氛围、挖掘晋阳文化内涵与促进经济社会发展相结合的原则，
同一记录办理事项核对
-/
def check_ce1786100d58_3 : Rule :=
  ⟨"晋阳古城遗址的保护管理应当", false, .actFollow, "长期规划与分步实施、有效保护与合理利用、继承历史文化遗产与创新文化氛围、挖掘晋阳文化内涵与促进经济社会发展相结合的原则"⟩
theorem rule_ce1786100d58_3 (e : Evidence) :
    review check_ce1786100d58_3 e = .matched ↔ backed check_ce1786100d58_3 e :=
  matched_iff check_ce1786100d58_3 e
example : tests check_ce1786100d58_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第十四条（节选）　市、县（市、区）法律援助机构应当设置法律援助接待服务场所，
同一记录办理事项核对
-/
def check_7b021c09fea8_14 : Rule :=
  ⟨"市、县（市、区）法律援助机构应当", false, .actSetUp, "法律援助接待服务场所"⟩
theorem rule_7b021c09fea8_14 (e : Evidence) :
    review check_7b021c09fea8_14 e = .matched ↔ backed check_7b021c09fea8_14 e :=
  matched_iff check_7b021c09fea8_14 e
example : tests check_7b021c09fea8_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第三条（节选）　海绵城市建设管理应当遵循政府主导、社会参与，
同一记录办理事项核对
-/
def check_1364724a2e98_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "政府主导、社会参与"⟩
theorem rule_1364724a2e98_3 (e : Evidence) :
    review check_1364724a2e98_3 e = .matched ↔ backed check_1364724a2e98_3 e :=
  matched_iff check_1364724a2e98_3 e
example : tests check_1364724a2e98_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第二十二条（节选）　城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地等设置海绵城市设施的区域，应当设置必要的警示标识、预警系统，
同一记录办理事项核对
-/
def check_1364724a2e98_22 : Rule :=
  ⟨"城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地等设置海绵城市设施的区域，应当", false, .actSetUp, "必要的警示标识、预警系统"⟩
theorem rule_1364724a2e98_22 (e : Evidence) :
    review check_1364724a2e98_22 e = .matched ↔ backed check_1364724a2e98_22 e :=
  matched_iff check_1364724a2e98_22 e
example : tests check_1364724a2e98_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三十八条（节选）　物业服务收费应当遵循合理、公开以及费用与服务水平相适应的原则，
同一记录办理事项核对
-/
def check_a9475638fdb3_38 : Rule :=
  ⟨"物业服务收费应当", false, .actFollow, "合理、公开以及费用与服务水平相适应的原则"⟩
theorem rule_a9475638fdb3_38 (e : Evidence) :
    review check_a9475638fdb3_38 e = .matched ↔ backed check_a9475638fdb3_38 e :=
  matched_iff check_a9475638fdb3_38 e
example : tests check_a9475638fdb3_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第二十八条（节选）　住宅区以及单位应当设置可回收物、有害垃圾、厨余垃圾、其他垃圾四类收集容器。
同一记录办理事项核对
-/
def check_785c70d9d9af_28 : Rule :=
  ⟨"住宅区以及单位应当", false, .actSetUp, "可回收物、有害垃圾、厨余垃圾、其他垃圾四类收集容器"⟩
theorem rule_785c70d9d9af_28 (e : Evidence) :
    review check_785c70d9d9af_28 e = .matched ↔ backed check_785c70d9d9af_28 e :=
  matched_iff check_785c70d9d9af_28 e
example : tests check_785c70d9d9af_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第四条（节选）　电动自行车的管理应当遵循依法管理、方便群众、保障安全、教育为主、处罚为辅的原则。
同一记录办理事项核对
-/
def check_034014c7c57e_4 : Rule :=
  ⟨"电动自行车的管理应当", false, .actFollow, "依法管理、方便群众、保障安全、教育为主、处罚为辅的原则"⟩
theorem rule_034014c7c57e_4 (e : Evidence) :
    review check_034014c7c57e_4 e = .matched ↔ backed check_034014c7c57e_4 e :=
  matched_iff check_034014c7c57e_4 e
example : tests check_034014c7c57e_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第十二条（节选）　根据《中华人民共和国科学技术进步法》的要求，银行应当设立科技贷款科目，
同一记录办理事项核对
-/
def check_7aa0757f96b2_12 : Rule :=
  ⟨"根据《中华人民共和国科学技术进步法》的要求，银行应当", false, .actCreate, "科技贷款科目"⟩
theorem rule_7aa0757f96b2_12 (e : Evidence) :
    review check_7aa0757f96b2_12 e = .matched ↔ backed check_7aa0757f96b2_12 e :=
  matched_iff check_7aa0757f96b2_12 e
example : tests check_7aa0757f96b2_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第九条（节选）　地方立法应当遵循《中华人民共和国立法法》规定的基本原则，
同一记录办理事项核对
-/
def check_ed9f88aacf0d_9 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》规定的基本原则"⟩
theorem rule_ed9f88aacf0d_9 (e : Evidence) :
    review check_ed9f88aacf0d_9 e = .matched ↔ backed check_ed9f88aacf0d_9 e :=
  matched_iff check_ed9f88aacf0d_9 e
example : tests check_ed9f88aacf0d_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第六十九条（节选）　法规应当明确规定施行的日期。
同一记录办理事项核对
-/
def check_ed9f88aacf0d_69 : Rule :=
  ⟨"法规应当", false, .actSpecify, "规定施行的日期"⟩
theorem rule_ed9f88aacf0d_69 (e : Evidence) :
    review check_ed9f88aacf0d_69 e = .matched ↔ backed check_ed9f88aacf0d_69 e :=
  matched_iff check_ed9f88aacf0d_69 e
example : tests check_ed9f88aacf0d_69 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四条（节选）　促进绿色转型应当遵循政府引导、公众参与、生态优先，
同一记录办理事项核对
-/
def check_85861e3d6f3a_4 : Rule :=
  ⟨"促进绿色转型应当", false, .actFollow, "政府引导、公众参与、生态优先"⟩
theorem rule_85861e3d6f3a_4 (e : Evidence) :
    review check_85861e3d6f3a_4 e = .matched ↔ backed check_85861e3d6f3a_4 e :=
  matched_iff check_85861e3d6f3a_4 e
example : tests check_85861e3d6f3a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四十四条（节选）　市、县（市、区）人民政府、开发区管理委员会应当安排专项资金，
同一记录办理事项核对
-/
def check_85861e3d6f3a_44 : Rule :=
  ⟨"市、县（市、区）人民政府、开发区管理委员会应当", false, .actArrange, "专项资金"⟩
theorem rule_85861e3d6f3a_44 (e : Evidence) :
    review check_85861e3d6f3a_44 e = .matched ↔ backed check_85861e3d6f3a_44 e :=
  matched_iff check_85861e3d6f3a_44 e
example : tests check_85861e3d6f3a_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第九条（节选）　机动车和非机动车、行人混合通行且存在交通安全隐患的道路，应当设置道路交通安全设施。
同一记录办理事项核对
-/
def check_58a46af76686_9 : Rule :=
  ⟨"机动车和非机动车、行人混合通行且存在交通安全隐患的道路，应当", false, .actSetUp, "道路交通安全设施"⟩
theorem rule_58a46af76686_9 (e : Evidence) :
    review check_58a46af76686_9 e = .matched ↔ backed check_58a46af76686_9 e :=
  matched_iff check_58a46af76686_9 e
example : tests check_58a46af76686_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第六条（节选）　市、县（市、区）气象主管机构、教育、文旅以及新闻媒体等单位应当采取多种形式向社会宣传普及雷电灾害防御知识，
同一记录办理事项核对
-/
def check_16545f4b3045_6 : Rule :=
  ⟨"市、县（市、区）气象主管机构、教育、文旅以及新闻媒体等单位应当", false, .actTake, "多种形式向社会宣传普及雷电灾害防御知识"⟩
theorem rule_16545f4b3045_6 (e : Evidence) :
    review check_16545f4b3045_6 e = .matched ↔ backed check_16545f4b3045_6 e :=
  matched_iff check_16545f4b3045_6 e
example : tests check_16545f4b3045_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
