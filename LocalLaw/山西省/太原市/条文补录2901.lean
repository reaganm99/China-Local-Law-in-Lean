import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十条（节选）　林权单位无力承担管护任务的，可以向市绿化东西山管理机构提出放弃林权的申请，
可选程序对象核对
-/
def check_12753e8c963d_20 : Rule := ⟨"林权单位无力承担管护任务的，", .permission, none, "市绿化东西山管理机构", "提出", "放弃林权的申请"⟩
theorem rule_12753e8c963d_20 (e : Evidence) (c : Claim) :
    review check_12753e8c963d_20 e c = .matched ↔ matchesRule check_12753e8c963d_20 e c :=
  matches_iff check_12753e8c963d_20 e c
example : tests check_12753e8c963d_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第十三条（节选）　在兰村泉域水资源保护区内，取用地下水、地表水，应当向具有审批权限的部门提出申请，
义务接收对象核对
-/
def check_d37420083469_13 : Rule := ⟨"在兰村泉域水资源保护区内，取用地下水、地表水，", .obligation, none, "具有审批权限的部门", "提出", "申请"⟩
theorem rule_d37420083469_13 (e : Evidence) (c : Claim) :
    review check_d37420083469_13 e c = .matched ↔ matchesRule check_d37420083469_13 e c :=
  matches_iff check_d37420083469_13 e c
example : tests check_d37420083469_13 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第二十七条（节选）　国有博物馆因紧急情况需要征集预算外藏品的，市、县（市、区）人民政府文物主管部门可以向本级人民政府申请专项经费，
可选程序对象核对
-/
def check_d61fdf7a08d0_27 : Rule := ⟨"国有博物馆因紧急情况需要征集预算外藏品的，市、县（市、区）人民政府文物主管部门", .permission, none, "本级人民政府", "申请", "专项经费"⟩
theorem rule_d61fdf7a08d0_27 (e : Evidence) (c : Claim) :
    review check_d61fdf7a08d0_27 e c = .matched ↔ matchesRule check_d61fdf7a08d0_27 e c :=
  matches_iff check_d61fdf7a08d0_27 e c
example : tests check_d61fdf7a08d0_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第四十条（节选）　综合管廊使用单位应当向综合管廊管理单位缴纳综合管廊入廊费和日常维护费。
义务接收对象核对
-/
def check_95e8e9156565_40 : Rule := ⟨"综合管廊使用单位", .obligation, none, "综合管廊管理单位", "缴纳", "综合管廊入廊费和日常维护费"⟩
theorem rule_95e8e9156565_40 (e : Evidence) (c : Claim) :
    review check_95e8e9156565_40 e c = .matched ↔ matchesRule check_95e8e9156565_40 e c :=
  matches_iff check_95e8e9156565_40 e c
example : tests check_95e8e9156565_40 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第八条（节选）　任何单位和个人对损害、侵占等危害城市桥梁安全和干扰城市桥梁正常使用的行为，均有权向相关行政主管部门举报。
权利行使对象核对
-/
def check_51625aff058f_8 : Rule := ⟨"任何单位和个人对损害、侵占等危害城市桥梁安全和干扰城市桥梁正常使用的行为，均", .right, none, "相关行政主管部门", "举报", ""⟩
theorem rule_51625aff058f_8 (e : Evidence) (c : Claim) :
    review check_51625aff058f_8 e c = .matched ↔ matchesRule check_51625aff058f_8 e c :=
  matches_iff check_51625aff058f_8 e c
example : tests check_51625aff058f_8 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第三十二条（节选）　在城市规划区内新建、扩建、改建建筑物、构筑物和市政交通、管线工程设施，设置市场、广告宣传设施、画廊、雕塑、建筑小品以及房屋外立面装修等工程，应当向规划主管部门申请办理建设工程规划许可证。
义务接收对象核对
-/
def check_177735afc76c_32 : Rule := ⟨"在城市规划区内新建、扩建、改建建筑物、构筑物和市政交通、管线工程设施，设置市场、广告宣传设施、画廊、雕塑、建筑小品以及房屋外立面装修等工程，", .obligation, none, "规划主管部门", "申请", "办理建设工程规划许可证"⟩
theorem rule_177735afc76c_32 (e : Evidence) (c : Claim) :
    review check_177735afc76c_32 e c = .matched ↔ matchesRule check_177735afc76c_32 e c :=
  matches_iff check_177735afc76c_32 e c
example : tests check_177735afc76c_32 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第十三条（节选）　在晋祠泉域水资源保护区内，取用地下水、地表水，应当向具有审批权限的部门提出申请，
义务接收对象核对
-/
def check_5289593fbb88_13 : Rule := ⟨"在晋祠泉域水资源保护区内，取用地下水、地表水，", .obligation, none, "具有审批权限的部门", "提出", "申请"⟩
theorem rule_5289593fbb88_13 (e : Evidence) (c : Claim) :
    review check_5289593fbb88_13 e c = .matched ↔ matchesRule check_5289593fbb88_13 e c :=
  matches_iff check_5289593fbb88_13 e c
example : tests check_5289593fbb88_13 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十一条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_ed9f88aacf0d_21 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_ed9f88aacf0d_21 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_21 e c = .matched ↔ matchesRule check_ed9f88aacf0d_21 e c :=
  matches_iff check_ed9f88aacf0d_21 e c
example : tests check_ed9f88aacf0d_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十九条（节选）　对拒不执行本办法规定的单位和个人，老年人可以向市、县(市、区)人民政府负责老年人权益保障工作的部门投诉。
可选程序对象核对
-/
def check_8a3ff8ccc4bd_39 : Rule := ⟨"对拒不执行本办法规定的单位和个人，老年人", .permission, none, "市、县(市、区)人民政府负责老年人权益保障工作的部门", "投诉", ""⟩
theorem rule_8a3ff8ccc4bd_39 (e : Evidence) (c : Claim) :
    review check_8a3ff8ccc4bd_39 e c = .matched ↔ matchesRule check_8a3ff8ccc4bd_39 e c :=
  matches_iff check_8a3ff8ccc4bd_39 e c
example : tests check_8a3ff8ccc4bd_39 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
