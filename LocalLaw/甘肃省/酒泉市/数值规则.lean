import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第十三条　业主委员会应当自选举成立之日起七日内召开首次会议。业主委员会会议应当有过半数委员出席，作出的决定应当经过半数委员通过。业主委员会委员不得委托他人出席业主委员会会议。
业主委员会应当自选举产生之日起三十日内，向物业所在地县（市、区）住房和城乡建设部门及街道办事处、乡镇人民政府备案。
业主委员会主任、副主任在业主委员会成员中推选产生。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081818ba41cb4018bac9ec8252a1e := remaining .day 30
theorem rule_ff8081818ba41cb4018bac9ec8252a1e (used : Nat) :
    (∃ r : Int, left_ff8081818ba41cb4018bac9ec8252a1e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818ba41cb4018bac9ec8252a1e .day 29, left_ff8081818ba41cb4018bac9ec8252a1e .day 30, left_ff8081818ba41cb4018bac9ec8252a1e .day 31, left_ff8081818ba41cb4018bac9ec8252a1e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文
第十八条　住房和城乡建设主管部门对从事建筑垃圾运输的企业及车辆实行市场准入制度。在本市城市规划区内从事建筑垃圾运输经营活动的，应当符合下列要求，并向建设工程所在地的住房和城乡建设主管部门申请办理《建筑垃圾处置（运输）许可证》：
（一）依法取得道路运输经营资格的企业或者个人；
（二）运输车辆配备全密闭运输机械装置或者密闭苫盖装置，安装行驶记录仪、卫星定位等电子装置；
（三）法律、法规规定的其他条件。
住房和城乡建设主管部门应当自受理申请之日起七个工作日内作出决定。符合条件的，予以核发；不符合条件的，不予核发，并书面告知申请人原因。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_ff8081819ff541ea01a056b0ec133f34 := remaining .workday 7
theorem rule_ff8081819ff541ea01a056b0ec133f34 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a056b0ec133f34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819ff541ea01a056b0ec133f34 .workday 6, left_ff8081819ff541ea01a056b0ec133f34 .workday 7, left_ff8081819ff541ea01a056b0ec133f34 .workday 8, left_ff8081819ff541ea01a056b0ec133f34 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文
第二十八条　城市绿化行政主管部门应当自受理砍伐树木申请之日起十个工作日内做出审批；不予批准的，应当书面说明理由。
铁路、公路、水利设施用地范围内的树木，由铁路、公路、水利管理部门按照规定审批。
申请砍伐树木的，应当提交拟砍伐树木的品种、数量、规格、位置、技术措施、产权人或者管理人意见和树木补植计划或者补救措施等材料。
期限余量 · 「自受理砍伐树木申请之日起十个工作日内」
-/
def left_ff8081819ff54a6401a056b1909d73e7 := remaining .workday 10
theorem rule_ff8081819ff54a6401a056b1909d73e7 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a056b1909d73e7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819ff54a6401a056b1909d73e7 .workday 9, left_ff8081819ff54a6401a056b1909d73e7 .workday 10, left_ff8081819ff54a6401a056b1909d73e7 .workday 11, left_ff8081819ff54a6401a056b1909d73e7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文
第二十九条　违反本条例规定，拒不执行停止工地土石方作业和建（构）筑物拆除施工等重污染天气扬尘污染防治应急措施的，由生态环境主管部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a056b3e8bb741a := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a056b3e8bb741a (fen : Nat) :
    fine_ff8081819ff54a6401a056b3e8bb741a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a056b3e8bb741a 999999, fine_ff8081819ff54a6401a056b3e8bb741a 1000000, fine_ff8081819ff54a6401a056b3e8bb741a 10000000, fine_ff8081819ff54a6401a056b3e8bb741a 10000001) =
    (false, true, true, false) := by decide

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文
第十七条　电动自行车所有人应当自购车之日起三十日内向户籍地或者居住地县级公安机关交通管理部门申请注册登记，提交下列材料，并交验车辆：
（一）所有人的身份证明；
（二）购车发票或者车辆其他合法来源材料；
（三）车辆合格证书；
（四）法律、法规规定的应当提交的其他材料。
其他电动车所有人应当向户籍地或者居住地县级公安机关交通管理部门申请注册登记，并提交下列材料：
（一）电动车所有人的身份证明；
（二）购车发票或者车辆其他合法来源材料；
（三）机动车整车出厂合格证明；
（四）机动车交通事故责任强制保险凭证；
（五）法律、法规规定应当提交的其他材料。
期限余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def left_ff8081819ff54ab801a056b45e80324c := remaining .day 30
theorem rule_ff8081819ff54ab801a056b45e80324c (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a056b45e80324c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a056b45e80324c .day 29, left_ff8081819ff54ab801a056b45e80324c .day 30, left_ff8081819ff54ab801a056b45e80324c .day 31, left_ff8081819ff54ab801a056b45e80324c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文
第二十五条　违反本条例第十七条第二项规定的，由瓜州县文物行政部门给予警告、责令停止违法行为；拒不改正的，处二千元以上一万元以下罚款。
违反本条例第十七条第三项规定的，尚不严重的，由瓜州县公安机关或者文物行政部门给予警告，并处二百元以下罚款；情节较重构成犯罪的，依法追究刑事责任，并处二百元以上五百元以下罚款。
违反本条例第十七条第四项规定的，由瓜州县文物行政部门给予警告、责令停止违法行为、恢复原状，并处一千元以上一万元以下罚款。
违反本条例第十七条第五项规定的，由瓜州县文物行政部门责令停止违法行为，没收违法所得，并处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
违反本条例第十七条第六项规定的，由瓜州县文物行政部门责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
违反本条例第十七条第七项规定的，视情节和危害后果，由其所在单位或者上级主管机关给予行政处分；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff54ab801a056af625f31e4 := inBand 1000000 3000000
theorem rule_ff8081819ff54ab801a056af625f31e4 (fen : Nat) :
    fine_ff8081819ff54ab801a056af625f31e4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a056af625f31e4 999999, fine_ff8081819ff54ab801a056af625f31e4 1000000, fine_ff8081819ff54ab801a056af625f31e4 3000000, fine_ff8081819ff54ab801a056af625f31e4 3000001) =
    (false, true, true, false) := by decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文
第四十一条　违反本条例第三十二条第二款、第三款的规定，不按照规定制定饮用水安全突发事件应急预案、应急预案未按规定备案、未配备应急设备器材的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff54a6401a056ad96c57377 := inBand 1000000 5000000
theorem rule_ff8081819ff54a6401a056ad96c57377 (fen : Nat) :
    fine_ff8081819ff54a6401a056ad96c57377 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a056ad96c57377 999999, fine_ff8081819ff54a6401a056ad96c57377 1000000, fine_ff8081819ff54a6401a056ad96c57377 5000000, fine_ff8081819ff54a6401a056ad96c57377 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
