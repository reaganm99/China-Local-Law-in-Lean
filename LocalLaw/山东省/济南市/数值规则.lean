import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文
第十八条　对市人大常委会作出的重大事项决议、决定，有关机关应当认真执行，并在决议、决定规定的期限内向市人大常委会报告执行情况。执行情况可以在年度工作报告中集中报告，或者在有关专项工作报告中报告，对需要较长时间办理的，可以分阶段报告。
市人大常委会讨论重大事项不需要作出决议、决定的，由市人大常委会重大事项工作承办机构自常委会会议闭会之日起十日内将审议意见反馈给报告机关。报告机关应当自收到审议意见之日起三个月内，遇有特殊情况的至迟不超过六个月向市人大常委会报告办理结果。
期限余量 · 「自常委会会议闭会之日起十日内」
-/
def left_2c90e5ba6a291d8f016cd7498b7c4d79 := remaining .day 10
theorem rule_2c90e5ba6a291d8f016cd7498b7c4d79 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016cd7498b7c4d79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5ba6a291d8f016cd7498b7c4d79 .day 9, left_2c90e5ba6a291d8f016cd7498b7c4d79 .day 10, left_2c90e5ba6a291d8f016cd7498b7c4d79 .day 11, left_2c90e5ba6a291d8f016cd7498b7c4d79 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第十四条　职工代表大会在职权范围内做出的决议、决定，对企业和企业职工具有约束力。
职工代表大会的决议、决定应当自通过之日起七日内，由企业工会向本单位全体职工公布，公布时限不得少于三日。
职工代表大会决议、决定的执行和落实情况应当向下一次职工代表大会报告。
期限余量 · 「自通过之日起七日内」
-/
def left_4028abcc61277793016127f0f9ab30be := remaining .day 7
theorem rule_4028abcc61277793016127f0f9ab30be (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f0f9ab30be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127f0f9ab30be .day 6, left_4028abcc61277793016127f0f9ab30be .day 7, left_4028abcc61277793016127f0f9ab30be .day 8, left_4028abcc61277793016127f0f9ab30be .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文
第六十二条　依托12345市民服务热线，集中受理有关营商环境的咨询和投诉举报，完善企业诉求快速响应机制，推进接诉即办。对属于本部门职权范围内的投诉举报，应当在五个工作日内办结并答复；情况复杂的案件，经行政机关负责人同意可以延长十个工作日办结，及时答复投诉人、举报人，并为投诉人、举报人保密。
期限余量 · 「五个工作日内」
-/
def left_ff8081817f245c9f017f24c525c3089b := remaining .workday 5
theorem rule_ff8081817f245c9f017f24c525c3089b (used : Nat) :
    (∃ r : Int, left_ff8081817f245c9f017f24c525c3089b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817f245c9f017f24c525c3089b .workday 4, left_ff8081817f245c9f017f24c525c3089b .workday 5, left_ff8081817f245c9f017f24c525c3089b .workday 6, left_ff8081817f245c9f017f24c525c3089b .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文
第三十二条　违反本规定，有下列情形之一的，由住房城乡建设、民政、交通运输、综合行政执法等相关主管部门责令限期改正；逾期未改正的，对单位处一万元以上三万元以下罚款，对个人处一百元以上五百元以下罚款：
（一）无障碍设施责任人不履行维护和管理职责，无法保障无障碍设施功能正常和使用安全；
（二）设置临时无障碍设施不符合相关规定；
（三）擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818198a7eafa0198f4efb6fc7b07 := inBand 1000000 3000000
theorem rule_ff80818198a7eafa0198f4efb6fc7b07 (fen : Nat) :
    fine_ff80818198a7eafa0198f4efb6fc7b07 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818198a7eafa0198f4efb6fc7b07 999999, fine_ff80818198a7eafa0198f4efb6fc7b07 1000000, fine_ff80818198a7eafa0198f4efb6fc7b07 3000000, fine_ff80818198a7eafa0198f4efb6fc7b07 3000001) =
    (false, true, true, false) := by decide

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文
第四十四条　违反本条例第三十七条第二款规定，提供经营服务的停车场未将停车数据信息接入全市停车综合管理服务平台的，由停车工作主管部门责令限期改正；逾期未改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818def4e1c018df937b4303588 := inBand 200000 1000000
theorem rule_ff8081818def4e1c018df937b4303588 (fen : Nat) :
    fine_ff8081818def4e1c018df937b4303588 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818def4e1c018df937b4303588 199999, fine_ff8081818def4e1c018df937b4303588 200000, fine_ff8081818def4e1c018df937b4303588 1000000, fine_ff8081818def4e1c018df937b4303588 1000001) =
    (false, true, true, false) := by decide

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文
第十二条　在公共场所举办涉及公共安全的经贸、文化、体育、宣传、纪念、庆典和证券（彩票）发行等活动，主办单位和个人必须持下列文件于举办活动十五日前，向公安机关提出申请，经审查合格批准后，方可举办。
（一）申请报告和主管部门的批准文件；
（二）活动的规模、项目、内容和日程安排；
（三）活动场所的基本情况和安全设施状况；
（四）安全保卫工作方案。
公安机关应当自接到举办活动申请之日起七日内作出审查决定并书面通知申请人。逾期未通知申请人的，视为批准。
未经公安机关批准，主办活动的单位和个人不得对外公开宣传及发售入场券。
期限余量 · 「自接到举办活动申请之日起七日内」
-/
def left_4028abcc612777930161285904bc1863 := remaining .day 7
theorem rule_4028abcc612777930161285904bc1863 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285904bc1863 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161285904bc1863 .day 6, left_4028abcc612777930161285904bc1863 .day 7, left_4028abcc612777930161285904bc1863 .day 8, left_4028abcc612777930161285904bc1863 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文
第九条　禁止吸烟的公共场所的管理单位违反本规定第六条规定的，由卫生行政管理部门予以警告，责令限期改正；对逾期不改正的，处以五百元以上三千元以下罚款。
卫生行政管理部门对禁止吸烟的公共场所的管理单位进行处罚，应当按照国家行政处罚的有关规定执行。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_4028abcc6127779301612840056c7f81 := inBand 50000 300000
theorem rule_4028abcc6127779301612840056c7f81 (fen : Nat) :
    fine_4028abcc6127779301612840056c7f81 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc6127779301612840056c7f81 49999, fine_4028abcc6127779301612840056c7f81 50000, fine_4028abcc6127779301612840056c7f81 300000, fine_4028abcc6127779301612840056c7f81 300001) =
    (false, true, true, false) := by decide

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文
第九条　申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请书后，可以通知有关机关或者单位同集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
有关机关或者单位应在接到通知后一日内作出同意协商或者不同意协商的答复，同意协商的应在五日内将协商情况告知主管机关。具体问题得到解决，集会、游行、示威的负责人应当撤回申请。
期限余量 · 「一日内」
-/
def left_4028abcc61277793016127e4491a234a := remaining .day 1
theorem rule_4028abcc61277793016127e4491a234a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e4491a234a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (left_4028abcc61277793016127e4491a234a .day 0, left_4028abcc61277793016127e4491a234a .day 1, left_4028abcc61277793016127e4491a234a .day 2, left_4028abcc61277793016127e4491a234a .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文
第二十五条　农村公路建筑控制区的范围从公路用地外缘起向外的距离标准为:
（一）县道不少于十米;
（二）乡道不少于五米;
（三）村道不少于三米。
农村公路建筑控制区内除公路保护需要外，禁止修建建筑物和地面构筑物；建筑控制区划定前已经合法修建的不得扩建，因公路建设或者保障公路运行安全等原因确需拆除的，应当依法给予补偿。
新建、改建农村公路的建筑控制区的范围，
县（市、区）人民政府应当自农村公路设计文件批准之日起三十日内公告。
建筑控制区范围划定后，县（市、区）农村公路主管部门应当设置标桩、界桩。任何单位和个人不得损坏、擅自挪动。
期限余量 · 「自农村公路设计文件批准之日起三十日内」
-/
def left_4028abcc61277793016127e3bb3722c6 := remaining .day 30
theorem rule_4028abcc61277793016127e3bb3722c6 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e3bb3722c6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e3bb3722c6 .day 29, left_4028abcc61277793016127e3bb3722c6 .day 30, left_4028abcc61277793016127e3bb3722c6 .day 31, left_4028abcc61277793016127e3bb3722c6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文
第五十五条　违反本条例规定，堆放易燃、易爆和腐蚀性的物品，影响历史建筑安全的，由市、县（区）住房和城乡建设部门责令改正；由综合行政执法主管部门处二千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff80808175265dd40175788f6b5b46b7 := inBand 200000 2000000
theorem rule_ff80808175265dd40175788f6b5b46b7 (fen : Nat) :
    fine_ff80808175265dd40175788f6b5b46b7 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808175265dd40175788f6b5b46b7 199999, fine_ff80808175265dd40175788f6b5b46b7 200000, fine_ff80808175265dd40175788f6b5b46b7 2000000, fine_ff80808175265dd40175788f6b5b46b7 2000001) =
    (false, true, true, false) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第四十四条　违反本条例第二十二条第一项规定，在泉水直接补给区保护范围内，新建、改建、扩建造成水体污染的建设项目的，由生态环境部门处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54a6401a022a917c26c20 := inBand 10000000 50000000
theorem rule_ff8081819ff54a6401a022a917c26c20 (fen : Nat) :
    fine_ff8081819ff54a6401a022a917c26c20 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a022a917c26c20 9999999, fine_ff8081819ff54a6401a022a917c26c20 10000000, fine_ff8081819ff54a6401a022a917c26c20 50000000, fine_ff8081819ff54a6401a022a917c26c20 50000001) =
    (false, true, true, false) := by decide

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文
第十二条　民政部门应当自受理地名申请之日起十个工作日内作出决定，市、县（市、区）人民政府应当自受理地名申报之日起三十个工作日内作出决定，并由民政部门书面通知申请人。
期限余量 · 「自受理地名申报之日起三十个工作日内」
-/
def left_4028abcc6127779301612849c10808b1 := remaining .workday 30
theorem rule_4028abcc6127779301612849c10808b1 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612849c10808b1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc6127779301612849c10808b1 .workday 29, left_4028abcc6127779301612849c10808b1 .workday 30, left_4028abcc6127779301612849c10808b1 .workday 31, left_4028abcc6127779301612849c10808b1 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第五十三条　城乡规划主管部门应当将修建性详细规划、建设工程设计方案总平面图、建筑方案和有特殊规划要求的建筑单体方案，自审定之日起二十日内依法予以公布。
期限余量 · 「自审定之日起二十日内」
-/
def left_4028abcc6127779301612824c5b56713 := remaining .day 20
theorem rule_4028abcc6127779301612824c5b56713 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612824c5b56713 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612824c5b56713 .day 19, left_4028abcc6127779301612824c5b56713 .day 20, left_4028abcc6127779301612824c5b56713 .day 21, left_4028abcc6127779301612824c5b56713 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文
第四十七条　供水主管部门、综合行政执法部门应当建立投诉举报受理机制，自接到投诉、举报之日起十日内核查、处理并予以答复。
期限余量 · 「自接到投诉、举报之日起十日内」
-/
def left_ff8081819ff54ab801a022a3a1f34ee3 := remaining .day 10
theorem rule_ff8081819ff54ab801a022a3a1f34ee3 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a022a3a1f34ee3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff54ab801a022a3a1f34ee3 .day 9, left_ff8081819ff54ab801a022a3a1f34ee3 .day 10, left_ff8081819ff54ab801a022a3a1f34ee3 .day 11, left_ff8081819ff54ab801a022a3a1f34ee3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第三十七条　交通运输主管部门应当建立举报、投诉受理制度，自接到举报、投诉之日起十日内核查处理并予以答复。
期限余量 · 「自接到举报、投诉之日起十日内」
-/
def left_4028abcc61277793016127f2431a3212 := remaining .day 10
theorem rule_4028abcc61277793016127f2431a3212 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f2431a3212 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127f2431a3212 .day 9, left_4028abcc61277793016127f2431a3212 .day 10, left_4028abcc61277793016127f2431a3212 .day 11, left_4028abcc61277793016127f2431a3212 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文
第五十一条　城市管理、自然资源和规划、住房城乡建设、交通运输、园林和林业绿化等部门应当加强城市市容方面许可、管理事项的监督检查，发现违法行为时应当责令限期改正；对应当给予行政处罚的，应当在七日内书面告知综合行政执法部门，并提供有关技术支持。综合行政执法部门应当自结案之日起七日内告知相关部门。
综合行政执法部门应当加强城市市容的监督检查，发现违反城市市容规定的行为，应当责令限期改正并依法查处。
期限余量 · 「自结案之日起七日内」
-/
def left_ff8081819ff541ea01a022a4d30a542c := remaining .day 7
theorem rule_ff8081819ff541ea01a022a4d30a542c (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a022a4d30a542c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819ff541ea01a022a4d30a542c .day 6, left_ff8081819ff541ea01a022a4d30a542c .day 7, left_ff8081819ff541ea01a022a4d30a542c .day 8, left_ff8081819ff541ea01a022a4d30a542c .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文
第十九条　违反本规定第七条第一款规定的，由城乡建设主管部门责令限期改正；逾期不改正的，由城管执法部门处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc612777930161284b143109ea := inBand 1000000 10000000
theorem rule_4028abcc612777930161284b143109ea (fen : Nat) :
    fine_4028abcc612777930161284b143109ea fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161284b143109ea 999999, fine_4028abcc612777930161284b143109ea 1000000, fine_4028abcc612777930161284b143109ea 10000000, fine_4028abcc612777930161284b143109ea 10000001) =
    (false, true, true, false) := by decide

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文
第五十八条　违反本条例规定，城市轨道交通经营单位有下列行为之一的，由市交通运输主管部门责令限期改正；逾期未改正的，处以二千元以上一万元以下罚款：
（一）未向社会公开运营服务质量承诺的；
（二）未按规定向乘客提供运营服务和安全应急等信息的；
（三）未建立投诉受理制度，或者未及时处理乘客投诉并将处理结果告知乘客的；
（四）未及时采取限制客流等措施，或者采取措施未及时告知公众、未向市交通运输主管部门报告的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818c24df58018caf39dc9501ab := inBand 200000 1000000
theorem rule_ff8081818c24df58018caf39dc9501ab (fen : Nat) :
    fine_ff8081818c24df58018caf39dc9501ab fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818c24df58018caf39dc9501ab 199999, fine_ff8081818c24df58018caf39dc9501ab 200000, fine_ff8081818c24df58018caf39dc9501ab 1000000, fine_ff8081818c24df58018caf39dc9501ab 1000001) =
    (false, true, true, false) := by decide

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文
第十三条　违反第七条第（一）项、第（二）项、第（四）项规定的，由城市管理行政执法部门处以五千元以上二万元以下罚款。造成人身伤害或者财产损失的，应当依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc61277793016127eed4e32ea3 := inBand 500000 2000000
theorem rule_4028abcc61277793016127eed4e32ea3 (fen : Nat) :
    fine_4028abcc61277793016127eed4e32ea3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127eed4e32ea3 499999, fine_4028abcc61277793016127eed4e32ea3 500000, fine_4028abcc61277793016127eed4e32ea3 2000000, fine_4028abcc61277793016127eed4e32ea3 2000001) =
    (false, true, true, false) := by decide

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文
第四十三条　违反本条例第二十条规定的，由供热主管部门责令限期恢复生产经营；逾期仍不恢复的，由供热主管部门委托具有相应资质的供热单位管理，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612851ead511a3 := inBand 5000000 10000000
theorem rule_4028abcc6127779301612851ead511a3 (fen : Nat) :
    fine_4028abcc6127779301612851ead511a3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612851ead511a3 4999999, fine_4028abcc6127779301612851ead511a3 5000000, fine_4028abcc6127779301612851ead511a3 10000000, fine_4028abcc6127779301612851ead511a3 10000001) =
    (false, true, true, false) := by decide

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文
第四十一条　违反本条例规定，建筑垃圾消纳场未设置相关设施，采取防尘措施的，由综合行政执法部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停业整治，综合行政执法部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a022a5c3b74ef7 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a022a5c3b74ef7 (fen : Nat) :
    fine_ff8081819ff54ab801a022a5c3b74ef7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a022a5c3b74ef7 999999, fine_ff8081819ff54ab801a022a5c3b74ef7 1000000, fine_ff8081819ff54ab801a022a5c3b74ef7 10000000, fine_ff8081819ff54ab801a022a5c3b74ef7 10000001) =
    (false, true, true, false) := by decide

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文
第三十二条　对严重侵害妇女合法权益的行为，市、县（市、区）妇女儿童工作委员会有权向同级有关部门或者单位发出维权意见书。有关部门或者单位应当自接到维权意见书之日起三十日内将查处情况书面报告妇女儿童工作委员会。逾期不处理也不报告的，妇女儿童工作委员会可以提请同级人民政府责令有关部门或者单位改正。
期限余量 · 「自接到维权意见书之日起三十日内」
-/
def left_4028abcc61277793016127e6bab425de := remaining .day 30
theorem rule_4028abcc61277793016127e6bab425de (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e6bab425de .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e6bab425de .day 29, left_4028abcc61277793016127e6bab425de .day 30, left_4028abcc61277793016127e6bab425de .day 31, left_4028abcc61277793016127e6bab425de .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文
第三十二条　违反本办法规定，擅自侵占、移动、损毁山体保护界桩或者保护标志的，由国土资源主管部门责令限期恢复原状，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_4028abcc612777930161282af2d96de6 := inBand 200000 2000000
theorem rule_4028abcc612777930161282af2d96de6 (fen : Nat) :
    fine_4028abcc612777930161282af2d96de6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161282af2d96de6 199999, fine_4028abcc612777930161282af2d96de6 200000, fine_4028abcc612777930161282af2d96de6 2000000, fine_4028abcc612777930161282af2d96de6 2000001) =
    (false, true, true, false) := by decide

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文
第十一条　企业、事业单位、机关、社会团体和其他组织依法组建工会。
上级工会有权派员帮助和指导企业职工组建工会，任何单位和个人不得阻挠。
对新建的企业、事业单位、机关、社会团体和其他组织，上级工会应当帮助和指导职工在六个月内组建工会，所在单位应当予以支持，并提供必要的条件。经帮助指导仍未建立的，单位应当自下个月起按职工工资总额的百分之二向上级工会缴纳工会筹备金。工会组织建立后三十日内筹备金按工会经费管理规定返还。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127eb12472aa2 := remaining .day 30
theorem rule_4028abcc61277793016127eb12472aa2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eb12472aa2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127eb12472aa2 .day 29, left_4028abcc61277793016127eb12472aa2 .day 30, left_4028abcc61277793016127eb12472aa2 .day 31, left_4028abcc61277793016127eb12472aa2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文
第七十五条　违反本条例规定，在城市道路及桥涵管理范围内有下列行为之一的，责令限期改正，处二千元以上二万元以下罚款：
（一）擅自占用、挖掘的；
（二）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶的；
（三）机动车在城市桥梁或者非指定的城市道路上试刹车的；
（四）车辆运载的货物拖刮路面的；
（五）向路面排放污水或者直接在路面上搅拌砂浆、混凝土的；
（六）从事危及城市桥涵设施安全作业的；
（七）损坏城市桥涵设施和标识的；
（八）擅自在城市桥涵上设置景观照明、园林绿化、交通信号、监控、无线电转发等设施的；
（九）其他损毁、污染城市道路、妨碍城市道路正常通行或者危害城市桥涵及其附属设施的行为。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_4028abcc61277793016127e3e1d922ea := inBand 200000 2000000
theorem rule_4028abcc61277793016127e3e1d922ea (fen : Nat) :
    fine_4028abcc61277793016127e3e1d922ea fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127e3e1d922ea 199999, fine_4028abcc61277793016127e3e1d922ea 200000, fine_4028abcc61277793016127e3e1d922ea 2000000, fine_4028abcc61277793016127e3e1d922ea 2000001) =
    (false, true, true, false) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第四十条　户外广告设置许可被注销的，户外广告设置人应当自注销之日起七个工作日内自行拆除户外广告设施，并恢复原状。
期限余量 · 「自注销之日起七个工作日内」
-/
def left_ff8081819e48b3aa019ed8b613d94ad8 := remaining .workday 7
theorem rule_ff8081819e48b3aa019ed8b613d94ad8 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b3aa019ed8b613d94ad8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819e48b3aa019ed8b613d94ad8 .workday 6, left_ff8081819e48b3aa019ed8b613d94ad8 .workday 7, left_ff8081819e48b3aa019ed8b613d94ad8 .workday 8, left_ff8081819e48b3aa019ed8b613d94ad8 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文
第七十二条　房屋登记机构应当自受理申请之日起十个工作日内，对符合登记条件的，将申请登记事项记载于房屋登记簿并颁发预告登记证明。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_4028abcc61277793016127f11ca230e2 := remaining .workday 10
theorem rule_4028abcc61277793016127f11ca230e2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f11ca230e2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127f11ca230e2 .workday 9, left_4028abcc61277793016127f11ca230e2 .workday 10, left_4028abcc61277793016127f11ca230e2 .workday 11, left_4028abcc61277793016127f11ca230e2 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文
第十三条　被督导对象对教育督导报告无异议的，应当按照教育督导报告的要求办理。被督导对象对教育督导报告有异议的，可以自收到教育督导报告之日起十五日内，向发出教育督导报告的教育督导机构提出书面复查申请；教育督导机构应当自收到复查申请之日起十五日内作出复查决定，并将复查决定送达被督导对象和有关部门。
期限余量 · 「自收到复查申请之日起十五日内」
-/
def left_4028abcc61277793016127f042173005 := remaining .day 15
theorem rule_4028abcc61277793016127f042173005 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f042173005 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127f042173005 .day 14, left_4028abcc61277793016127f042173005 .day 15, left_4028abcc61277793016127f042173005 .day 16, left_4028abcc61277793016127f042173005 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第十三条　本市实行犬只免疫制度和登记制度。
养犬人自犬只出生满三个月或者取得未免疫犬只之日起十五日内，应当到有资质的动物诊疗机构为犬只接种狂犬病疫苗，并于免疫有效期满前三十日内定期进行免疫。
养犬人应当自取得犬只之日起三个月内，凭动物诊疗机构出具的免疫证明向所在地养犬登记机构申请办理初始登记。登记有效期为一年。养犬人应当在登记有效期满前三十日内申请办理年度登记。
期限余量 · 「自犬只出生满三个月或者取得未免疫犬只之日起十五日内」
-/
def left_ff8081817b5e8676017b625a936f082f := remaining .day 15
theorem rule_ff8081817b5e8676017b625a936f082f (used : Nat) :
    (∃ r : Int, left_ff8081817b5e8676017b625a936f082f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817b5e8676017b625a936f082f .day 14, left_ff8081817b5e8676017b625a936f082f .day 15, left_ff8081817b5e8676017b625a936f082f .day 16, left_ff8081817b5e8676017b625a936f082f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文
第三十六条　有本条例第十八条第七项行为，随地吐痰、乱扔垃圾的，由城市管理行政执法部门予以警告，责令其当场清理，处二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def fine_2c90e5ba692e7f82016975d9fdb75c6c := inBand 2000 10000
theorem rule_2c90e5ba692e7f82016975d9fdb75c6c (fen : Nat) :
    fine_2c90e5ba692e7f82016975d9fdb75c6c fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (fine_2c90e5ba692e7f82016975d9fdb75c6c 1999, fine_2c90e5ba692e7f82016975d9fdb75c6c 2000, fine_2c90e5ba692e7f82016975d9fdb75c6c 10000, fine_2c90e5ba692e7f82016975d9fdb75c6c 10001) =
    (false, true, true, false) := by decide

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文
第十条　对本规定实施前公布的不可移动文物，市、县级文物行政管理部门应当自本规定实施之日起六十日内分别按照本规定第八条、第九条的规定将有关事项函告有关部门，通知有关使用人、所有人。
期限余量 · 「自本规定实施之日起六十日内」
-/
def left_4028abcc61277793016128526a57121e := remaining .day 60
theorem rule_4028abcc61277793016128526a57121e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128526a57121e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016128526a57121e .day 59, left_4028abcc61277793016128526a57121e .day 60, left_4028abcc61277793016128526a57121e .day 61, left_4028abcc61277793016128526a57121e .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文
第六条　凡涉及本市的下列重大活动、重大事件，承办单位和其他有关单位应当及时收集、保管相关文件材料，在活动结束或者事件处理完毕后六十日内向同级档案行政管理部门办理档案登记：
（一）党和国家领导人的检查、视察、考察、指导工作，外国元首、政府首脑的参观、访问；
（二）我市承办的全国性、国际性会议和举办的重要经济、文化活动；
（三）地震、洪水等重大自然灾害和按照国家规定确定的重大事故、特大事故；
（四）其他重大活动、重大事件。
在前款规定的重大活动、重大事件中形成的题词、照片、录音、录像等材料，可以提前移交同级综合档案馆。
期限余量 · 「六十日内」
-/
def left_4028abcc61277793016127f3a9a433a9 := remaining .day 60
theorem rule_4028abcc61277793016127f3a9a433a9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f3a9a433a9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127f3a9a433a9 .day 59, left_4028abcc61277793016127f3a9a433a9 .day 60, left_4028abcc61277793016127f3a9a433a9 .day 61, left_4028abcc61277793016127f3a9a433a9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文
第八条　申请权属登记的单位或者个人，应当向所在地县（市、区）林业主管部门提交下列资料:
（一）书面申请；
（二）林地、林木所有或者使用的证明；
（三）林地、林木位置图及其说明；
（四）单位证明或者个人身份证；
（五）四至认界证明；
（六）法律、法规和规章规定的其他证明。
林业主管部门应当自接到书面申请之日起三十日内作出审核意见，对符合权属登记条件的，报市、县（市、区）人民政府批准，颁发林权证；对不符合权属登记条件的，给予书面答复。
期限余量 · 「自接到书面申请之日起三十日内」
-/
def left_4028abcc6127779301612856892015df := remaining .day 30
theorem rule_4028abcc6127779301612856892015df (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612856892015df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612856892015df .day 29, left_4028abcc6127779301612856892015df .day 30, left_4028abcc6127779301612856892015df .day 31, left_4028abcc6127779301612856892015df .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文
第三十四条　违反本条例规定，水土保持设施未经验收或者验收不合格将生产建设项目投产使用的，由水行政主管部门责令停止生产或者使用，直至验收合格，并处五万元以上五十万元以下的罚款；造成水土流失危害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_2c90e5bb6200722a0163c8bdcdfe6c77 := inBand 5000000 50000000
theorem rule_2c90e5bb6200722a0163c8bdcdfe6c77 (fen : Nat) :
    fine_2c90e5bb6200722a0163c8bdcdfe6c77 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5bb6200722a0163c8bdcdfe6c77 4999999, fine_2c90e5bb6200722a0163c8bdcdfe6c77 5000000, fine_2c90e5bb6200722a0163c8bdcdfe6c77 50000000, fine_2c90e5bb6200722a0163c8bdcdfe6c77 50000001) =
    (false, true, true, false) := by decide

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文
第二十三条　违反本办法第十三条规定，造成水土流失的，由水行政主管部门责令其停止违法行为，采取补救措施，并按造成水土流失面积，每平方米处以二元以上五元以下的罚款。
罚款区间 · 「二元以上五元以下的罚款」
-/
def fine_ff8080816f21a161016f227cac580694 := inBand 200 500
theorem rule_ff8080816f21a161016f227cac580694 (fen : Nat) :
    fine_ff8080816f21a161016f227cac580694 fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 300 :=
  offset_iff 200 500 fen (by decide)
example : (fine_ff8080816f21a161016f227cac580694 199, fine_ff8080816f21a161016f227cac580694 200, fine_ff8080816f21a161016f227cac580694 500, fine_ff8080816f21a161016f227cac580694 501) =
    (false, true, true, false) := by decide

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文
第四十条　拒不执行水行政主管部门依据本条例作出的限制取水决定的，由水行政主管部门或者综合行政执法部门责令停止违法行为，限期改正，处二万元以上十万元以下罚款；逾期拒不改正或者情节严重的，吊销取水许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a022ac40225457 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a022ac40225457 (fen : Nat) :
    fine_ff8081819ff541ea01a022ac40225457 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a022ac40225457 1999999, fine_ff8081819ff541ea01a022ac40225457 2000000, fine_ff8081819ff541ea01a022ac40225457 10000000, fine_ff8081819ff541ea01a022ac40225457 10000001) =
    (false, true, true, false) := by decide

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文
第四十四条　违反本条例第二十七条规定，在大中型拦河闸坝上下游各一百五十米内捕鱼、游泳、装机抽水、停泊船只的，责令停止违法行为，给予警告，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a022a69f636c0d := inBand 100000 1000000
theorem rule_ff8081819ff54a6401a022a69f636c0d (fen : Nat) :
    fine_ff8081819ff54a6401a022a69f636c0d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a022a69f636c0d 99999, fine_ff8081819ff54a6401a022a69f636c0d 100000, fine_ff8081819ff54a6401a022a69f636c0d 1000000, fine_ff8081819ff54a6401a022a69f636c0d 1000001) =
    (false, true, true, false) := by decide

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文
第二十一条　对于依法查获的烟草专卖品，自烟草专卖行政主管部门采取张贴通告、发布公告等措施之日起三十日内无法找到当事人的，可以依法予以没收。
期限余量 · 「自烟草专卖行政主管部门采取张贴通告、发布公告等措施之日起三十日内」
-/
def left_4028abcc6127779301612858fc21185a := remaining .day 30
theorem rule_4028abcc6127779301612858fc21185a (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612858fc21185a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612858fc21185a .day 29, left_4028abcc6127779301612858fc21185a .day 30, left_4028abcc6127779301612858fc21185a .day 31, left_4028abcc6127779301612858fc21185a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第三十条　燃气用户有权就收费、服务事项向燃气经营企业进行查询，燃气经营企业应当自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务事项向价格主管部门、燃气主管部门进行投诉，有关部门应当自收到投诉之日起十五个工作日内予以处理。
期限余量 · 「自收到投诉之日起十五个工作日内」
-/
def left_4028abcc61277793016127d545ab1448 := remaining .workday 15
theorem rule_4028abcc61277793016127d545ab1448 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d545ab1448 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127d545ab1448 .workday 14, left_4028abcc61277793016127d545ab1448 .workday 15, left_4028abcc61277793016127d545ab1448 .workday 16, left_4028abcc61277793016127d545ab1448 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第六十三条　业主转让、出租物业或者设立居住权的，应当将管理规约、物业服务收费标准等事项告知受让人、承租人或者居住权人，并自合同签订之日起十五日内，将物业转让、出租或者设立居住权的相关情况告知业主委员会和物业服务人。
期限余量 · 「自合同签订之日起十五日内」
-/
def left_ff80818180adcc8a0180d11d31f36dd8 := remaining .day 15
theorem rule_ff80818180adcc8a0180d11d31f36dd8 (used : Nat) :
    (∃ r : Int, left_ff80818180adcc8a0180d11d31f36dd8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818180adcc8a0180d11d31f36dd8 .day 14, left_ff80818180adcc8a0180d11d31f36dd8 .day 15, left_ff80818180adcc8a0180d11d31f36dd8 .day 16, left_ff80818180adcc8a0180d11d31f36dd8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文
第五十一条　生活垃圾分类投放管理责任人违反本条例第二十四条第三项、第四项、第五项规定之一的，由综合行政执法部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab801a022aa61f64f19 := inBand 100000 1000000
theorem rule_ff8081819ff54ab801a022aa61f64f19 (fen : Nat) :
    fine_ff8081819ff54ab801a022aa61f64f19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a022aa61f64f19 99999, fine_ff8081819ff54ab801a022aa61f64f19 100000, fine_ff8081819ff54ab801a022aa61f64f19 1000000, fine_ff8081819ff54ab801a022aa61f64f19 1000001) =
    (false, true, true, false) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文
第四十七条　电力供应企业应当在营业场所公示用电办理程序、服务规范、收费项目和标准，并提供用电量、电价、电费以及相关事项的查询服务，用户对查询结果有异议的，电力供应企业应当自提出异议之日起三个工作日内予以处理并答复。
期限余量 · 「自提出异议之日起三个工作日内」
-/
def left_4028abcc612777930161284a3883091f := remaining .workday 3
theorem rule_4028abcc612777930161284a3883091f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284a3883091f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc612777930161284a3883091f .workday 2, left_4028abcc612777930161284a3883091f .workday 3, left_4028abcc612777930161284a3883091f .workday 4, left_4028abcc612777930161284a3883091f .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文
第十七条　充电设施运营单位违反明码标价规定，有下列行为之一的，由市场监督管理部门责令改正，没收违法所得，可以并处五百元以上五千元以下的罚款：
（一）不标明充电费用价格的；
（二）不分别标明充电电费和服务费价格的；
（三）不按照规定的方式明码标价的；
（四）在标价之外收取未标明费用的；
（五）违反明码标价规定的其他行为。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff80818198a7eafa0198f5093f237c45 := inBand 50000 500000
theorem rule_ff80818198a7eafa0198f5093f237c45 (fen : Nat) :
    fine_ff80818198a7eafa0198f5093f237c45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80818198a7eafa0198f5093f237c45 49999, fine_ff80818198a7eafa0198f5093f237c45 50000, fine_ff80818198a7eafa0198f5093f237c45 500000, fine_ff80818198a7eafa0198f5093f237c45 500001) =
    (false, true, true, false) := by decide

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文
第十一条　申领采矿许可证,开采大中型矿床的,按照法律法规有关规定办理;开采小型及其以下矿床的,向市国土资源主管部门提出申请;以盈利为目的采挖只能用作普通建筑材料的砂、石、粘土的,向县、区国土资源主管部门提出申请。市和县、区国土资源主管部门应当自接到申请之日起三十日内,签署意见,对审查合格的,发给采矿许可证,对不合格的给予书面通知。
期限余量 · 「自接到申请之日起三十日内」
-/
def left_ff8080816eb1afb8016ec0e145e8153c := remaining .day 30
theorem rule_ff8080816eb1afb8016ec0e145e8153c (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0e145e8153c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ec0e145e8153c .day 29, left_ff8080816eb1afb8016ec0e145e8153c .day 30, left_ff8080816eb1afb8016ec0e145e8153c .day 31, left_ff8080816eb1afb8016ec0e145e8153c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文
第十五条　违反本规定第十条规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安部门责令停止燃放，对责任单位处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5bb692e81550169760bec805e96 := inBand 1000000 5000000
theorem rule_2c90e5bb692e81550169760bec805e96 (fen : Nat) :
    fine_2c90e5bb692e81550169760bec805e96 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5bb692e81550169760bec805e96 999999, fine_2c90e5bb692e81550169760bec805e96 1000000, fine_2c90e5bb692e81550169760bec805e96 5000000, fine_2c90e5bb692e81550169760bec805e96 5000001) =
    (false, true, true, false) := by decide

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文
第二十六条　对绩效考核结果有异议的，绩效责任单位或者个人可以自收到之日起十五个工作日内申请复核。
绩效管理工作机构、专项考核部门或者绩效责任单位收到申请后，应当在十个工作日内作出复核决定。变更考核结果的，应当在五个工作日内按照本条例第二十四条第二款规定的程序报请批准或者备案审核。
期限余量 · 「自收到之日起十五个工作日内」
-/
def left_2c90e5ba681ce0d401685588a5e70d86 := remaining .workday 15
theorem rule_2c90e5ba681ce0d401685588a5e70d86 (used : Nat) :
    (∃ r : Int, left_2c90e5ba681ce0d401685588a5e70d86 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5ba681ce0d401685588a5e70d86 .workday 14, left_2c90e5ba681ce0d401685588a5e70d86 .workday 15, left_2c90e5ba681ce0d401685588a5e70d86 .workday 16, left_2c90e5ba681ce0d401685588a5e70d86 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文
第四十七条　绿化主管部门应当加强对绿化工作检查、监督和指导，建立日常巡查制度和投诉举报受理机制，自接到投诉、举报之日起十日内核查、处理并予以答复。
绿化主管部门应当会同有关部门做好永久性绿地保护工作，加强对永久性绿地的巡查检查，实施严格管控。
期限余量 · 「自接到投诉、举报之日起十日内」
-/
def left_ff8081817e008c43017e0a3f2d5f242b := remaining .day 10
theorem rule_ff8081817e008c43017e0a3f2d5f242b (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e0a3f2d5f242b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817e008c43017e0a3f2d5f242b .day 9, left_ff8081817e008c43017e0a3f2d5f242b .day 10, left_ff8081817e008c43017e0a3f2d5f242b .day 11, left_ff8081817e008c43017e0a3f2d5f242b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文
第八条　符合下列条件的，可以向市劳动行政部门提出设立鉴定机构的书面申请：
（一）具有法人资格的企业、事业单位及社会团体；
（二）具有与鉴定职业（工种）、等级、类别相适应的考核场地以及符合国家标准的考核、检测设施；
（三）有专（兼）职的管理人员和职业技能鉴定考评人员，其中专职管理人员和考评人员均不得少于五名；
（四）有相应的内部管理制度。
市劳动行政部门应当自接到申请之日起三十日内，根据统筹规划、合理布局、择优选点的原则，经考察后做出是否批准的书面答复。对批准的，发给中华人民共和国劳动和社会保障部统一制式的《职业技能鉴定许可证》（以下简称《许可证》），并向社会公告。
期限余量 · 「自接到申请之日起三十日内」
-/
def left_4028abcc612777930161284001357f7d := remaining .day 30
theorem rule_4028abcc612777930161284001357f7d (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284001357f7d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161284001357f7d .day 29, left_4028abcc612777930161284001357f7d .day 30, left_4028abcc612777930161284001357f7d .day 31, left_4028abcc612777930161284001357f7d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文
第三十七条　违反本条例规定，建设单位的节水设施未完成建设、未达到国家规定要求而擅自投入使用或者投入使用的节水设施未正常运行的，责令限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808081752b7d43017586f7774951b6 := inBand 5000000 10000000
theorem rule_ff808081752b7d43017586f7774951b6 (fen : Nat) :
    fine_ff808081752b7d43017586f7774951b6 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808081752b7d43017586f7774951b6 4999999, fine_ff808081752b7d43017586f7774951b6 5000000, fine_ff808081752b7d43017586f7774951b6 10000000, fine_ff808081752b7d43017586f7774951b6 10000001) =
    (false, true, true, false) := by decide

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文
第十二条　行政审批服务部门对行业规划、技术标准规范、工作规程等相关政策规定和监管信息或者监督管理部门对审批情况存在疑问的，双方可以采取函告方式进行沟通，自收到函告之日起三个工作日内作出明确回复。
期限余量 · 「自收到函告之日起三个工作日内」
-/
def left_ff8081818b6b5560018b6f48aacb1113 := remaining .workday 3
theorem rule_ff8081818b6b5560018b6f48aacb1113 (used : Nat) :
    (∃ r : Int, left_ff8081818b6b5560018b6f48aacb1113 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818b6b5560018b6f48aacb1113 .workday 2, left_ff8081818b6b5560018b6f48aacb1113 .workday 3, left_ff8081818b6b5560018b6f48aacb1113 .workday 4, left_ff8081818b6b5560018b6f48aacb1113 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文
第十三条　机动车所有人、驾驶人的住址和联系方式等信息变更的，应当自变更之日起三十日内告知机动车注册登记地或者驾驶证核发地的公安机关交通管理部门。
期限余量 · 「自变更之日起三十日内」
-/
def left_4028abcc61277793016127e1f7fa20e7 := remaining .day 30
theorem rule_4028abcc61277793016127e1f7fa20e7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e1f7fa20e7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e1f7fa20e7 .day 29, left_4028abcc61277793016127e1f7fa20e7 .day 30, left_4028abcc61277793016127e1f7fa20e7 .day 31, left_4028abcc61277793016127e1f7fa20e7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文
第四十五条　违反本条例规定，未按照国家和省有关规定建设专用地震监测台网或者强震动监测设施的，由市、县（市、区）地震工作主管部门责令限期改正；逾期不改正的，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_4028abcc61277793016127e65c70257e := inBand 2000000 20000000
theorem rule_4028abcc61277793016127e65c70257e (fen : Nat) :
    fine_4028abcc61277793016127e65c70257e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_4028abcc61277793016127e65c70257e 1999999, fine_4028abcc61277793016127e65c70257e 2000000, fine_4028abcc61277793016127e65c70257e 20000000, fine_4028abcc61277793016127e65c70257e 20000001) =
    (false, true, true, false) := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文
第四十二条　违反本条例规定，未纳入院前医疗急救体系的车辆违法使用院前医疗急救标志图案的，由县级以上卫生健康行政部门责令改正，并处以一万元以上三万元以下罚款；情节严重的，处以三万元以上十万元以下罚款。 
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081752b7d430176b6bc0ca0458d := inBand 1000000 3000000
theorem rule_ff808081752b7d430176b6bc0ca0458d (fen : Nat) :
    fine_ff808081752b7d430176b6bc0ca0458d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081752b7d430176b6bc0ca0458d 999999, fine_ff808081752b7d430176b6bc0ca0458d 1000000, fine_ff808081752b7d430176b6bc0ca0458d 3000000, fine_ff808081752b7d430176b6bc0ca0458d 3000001) =
    (false, true, true, false) := by decide

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文
第二十条　违反本规定，有下列情形之一的，由有关行政执法部门责令限期整改，可以处一万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款，吊销取水许可证：
（一）用水单位用水超过强制性用水定额，未按照规定期限实施节水技术改造的；
（二）农业灌溉取用深层地下水的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181869cd6290186a11a84145c09 := inBand 1000000 10000000
theorem rule_ff808181869cd6290186a11a84145c09 (fen : Nat) :
    fine_ff808181869cd6290186a11a84145c09 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181869cd6290186a11a84145c09 999999, fine_ff808181869cd6290186a11a84145c09 1000000, fine_ff808181869cd6290186a11a84145c09 10000000, fine_ff808181869cd6290186a11a84145c09 10000001) =
    (false, true, true, false) := by decide

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文
第五十七条　高新区的企业和其他市场主体对违反本条例第五十五条规定的收费、第五十六条第一款规定的检查有权拒绝，并有权对侵犯其合法权益的行为向高新区管委会投诉。
高新区管委会对属于职权范围内的投诉事项，应当自接到投诉之日起十日内进行处理；属于政府其他部门职权范围的，应当在三日内移送有关部门处理，并书面告知投诉人；有关部门应当自接到移送投诉之日起十日内进行处理，并书面告知投诉人和移送机关。
期限余量 · 「自接到投诉之日起十日内」
-/
def left_4028abcc61277793016127e3e6a922ee := remaining .day 10
theorem rule_4028abcc61277793016127e3e6a922ee (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e3e6a922ee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127e3e6a922ee .day 9, left_4028abcc61277793016127e3e6a922ee .day 10, left_4028abcc61277793016127e3e6a922ee .day 11, left_4028abcc61277793016127e3e6a922ee .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
