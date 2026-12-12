import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文
第五十四条　违反本条例第三十条第一款规定，建设低层农村住房，委托不具备相应资质的建筑施工企业或者不具备相应技能的乡村建设工匠施工的，由区、县（市）城乡建设主管部门责令限期改正；逾期未改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818188d322d5018900b22afd284a := inBand 100000 1000000
theorem rule_ff80818188d322d5018900b22afd284a (fen : Nat) :
    fine_ff80818188d322d5018900b22afd284a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818188d322d5018900b22afd284a 99999, fine_ff80818188d322d5018900b22afd284a 100000, fine_ff80818188d322d5018900b22afd284a 1000000, fine_ff80818188d322d5018900b22afd284a 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文
第七条　市交通运输主管部门根据交通建设工程项目的建设规模和专业技术要求，制定建设单位现场管理机构的管理人员和工程技术人员配备标准。
建设单位在办理施工图设计文件审批时，应当将现场管理机构的管理人员和工程技术人员及资格情况报送交通运输主管部门备案。交通运输主管部门应当自收到备案材料之日起二十个工作日内出具备案意见。对不符合配备标准的，交通运输主管部门应当提出整改意见，建设单位应当按照整改意见进行整改，整改后重新办理备案手续。
期限余量 · 「自收到备案材料之日起二十个工作日内」
-/
def left_ff808181927f0e7b01944a92fb2f7886 := remaining .workday 20
theorem rule_ff808181927f0e7b01944a92fb2f7886 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01944a92fb2f7886 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181927f0e7b01944a92fb2f7886 .workday 19, left_ff808181927f0e7b01944a92fb2f7886 .workday 20, left_ff808181927f0e7b01944a92fb2f7886 .workday 21, left_ff808181927f0e7b01944a92fb2f7886 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第二十四条　工资集体协商的任何一方均可以书面形式向对方提出开展工资集体协商的要约，另一方不得拒绝，并应当自收到工资集体协商要约书之日起十个工作日内予以书面答复，商定具体协商的时间和内容。
工资集体协商要约书应当明确协商的时间、地点、内容、本方协商代表名单等事项。
期限余量 · 「自收到工资集体协商要约书之日起十个工作日内」
-/
def left_4028abcc61277793016127ec4e222c05 := remaining .workday 10
theorem rule_4028abcc61277793016127ec4e222c05 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ec4e222c05 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127ec4e222c05 .workday 9, left_4028abcc61277793016127ec4e222c05 .workday 10, left_4028abcc61277793016127ec4e222c05 .workday 11, left_4028abcc61277793016127ec4e222c05 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文
第二十九条　违反本条例第二十三条第一款规定的，超越职业资格证书确定的范围，进行有偿健身指导服务的，由体育行政部门责令限期改正，没收违法所得，并处一千元以上三千元以下罚款；情节严重的，处三千元以上五千元以下罚款；违反本条例第二十三条第二款规定，聘用无职业资格证书的人员从事有偿健身指导服务的，由体育行政部门责令限期改正，没收违法所得，并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_4028abcc612777930161286b96a62a12 := inBand 100000 300000
theorem rule_4028abcc612777930161286b96a62a12 (fen : Nat) :
    fine_4028abcc612777930161286b96a62a12 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc612777930161286b96a62a12 99999, fine_4028abcc612777930161286b96a62a12 100000, fine_4028abcc612777930161286b96a62a12 300000, fine_4028abcc612777930161286b96a62a12 300001) =
    (false, true, true, false) := by decide

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文
第二十七条　违反本条例第十四条第二款规定，开展烟草促销、赞助活动的，由市场监督管理部门责令停止违法行为，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_2c90e5b965c6ae1301670727af52145f := inBand 5000000 10000000
theorem rule_2c90e5b965c6ae1301670727af52145f (fen : Nat) :
    fine_2c90e5b965c6ae1301670727af52145f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_2c90e5b965c6ae1301670727af52145f 4999999, fine_2c90e5b965c6ae1301670727af52145f 5000000, fine_2c90e5b965c6ae1301670727af52145f 10000000, fine_2c90e5b965c6ae1301670727af52145f 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第五十三条　交通运输主管部门、道路运输管理机构和公共汽车客运经营者应当建立投诉受理制度，接受乘客的投诉。
交通运输主管部门、道路运输管理机构和公共汽车客运经营者应当自受理之日起十个工作日内答复投诉者。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_4028abcc61277793016127ecbb722c79 := remaining .workday 10
theorem rule_4028abcc61277793016127ecbb722c79 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ecbb722c79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127ecbb722c79 .workday 9, left_4028abcc61277793016127ecbb722c79 .workday 10, left_4028abcc61277793016127ecbb722c79 .workday 11, left_4028abcc61277793016127ecbb722c79 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文
第三十二条　违反本条例第九条规定的，由市公园行政主管部门责令其限期改正，恢复原状，并可处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161285cbef81bf9 := inBand 1000000 5000000
theorem rule_4028abcc612777930161285cbef81bf9 (fen : Nat) :
    fine_4028abcc612777930161285cbef81bf9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161285cbef81bf9 999999, fine_4028abcc612777930161285cbef81bf9 1000000, fine_4028abcc612777930161285cbef81bf9 5000000, fine_4028abcc612777930161285cbef81bf9 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文
第二十五条　公路管理机构在审查涉路施工许可申请时，对影响交通安全的项目，应当征得公安机关交通管理部门的同意。对涉及经营性公路的项目，应当征求收费公路经营企业的意见。公安机关交通管理部门和收费公路经营企业应当自收到征求意见通知之日起五个工作日内作出书面答复。
期限余量 · 「自收到征求意见通知之日起五个工作日内」
-/
def left_4028abcc61277793016127edd1292d95 := remaining .workday 5
theorem rule_4028abcc61277793016127edd1292d95 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127edd1292d95 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127edd1292d95 .workday 4, left_4028abcc61277793016127edd1292d95 .workday 5, left_4028abcc61277793016127edd1292d95 .workday 6, left_4028abcc61277793016127edd1292d95 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文
第四十四条　违反本条例第十九条第二款规定，农村公路建设单位未在施工现场设立质量责任公示牌，公示有关责任单位、责任人、主要质量控制指标和质量举报电话的，由区、县（市）交通运输主管部门责令限期改正；逾期未改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818d170bdb018d5300475b632c := inBand 100000 1000000
theorem rule_ff8081818d170bdb018d5300475b632c (fen : Nat) :
    fine_ff8081818d170bdb018d5300475b632c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818d170bdb018d5300475b632c 99999, fine_ff8081818d170bdb018d5300475b632c 100000, fine_ff8081818d170bdb018d5300475b632c 1000000, fine_ff8081818d170bdb018d5300475b632c 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文
第十三条　农村集体经济组织实行财务公开制度，向本集体经济组织成员公开财务计划、各项收入支出、集体资产状况、债权债务、收益分配、重大财务事项的书面决议和实施结果等财务事项，公开的内容应当具体、详细。涉及本集体经济组织及其成员利益的重大财务收支以及计划外财务支出，应当逐笔逐项公开。
财务明细账目应当按月或者按季度公开；发生重大财务事项的，应当自发生之日起五日内予以公开。
除按照规定在村务公开栏公开外，鼓励利用网络等渠道进行线上公开。
期限余量 · 「自发生之日起五日内」
-/
def left_ff8081818ba41cb4018bd0d21d4750fe := remaining .day 5
theorem rule_ff8081818ba41cb4018bd0d21d4750fe (used : Nat) :
    (∃ r : Int, left_ff8081818ba41cb4018bd0d21d4750fe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818ba41cb4018bd0d21d4750fe .day 4, left_ff8081818ba41cb4018bd0d21d4750fe .day 5, left_ff8081818ba41cb4018bd0d21d4750fe .day 6, left_ff8081818ba41cb4018bd0d21d4750fe .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第五十三条　违反本条例第三十六条第一款的规定，施工单位未及时采取临时保护措施并向建设单位报告或者建设单位未及时向有关部门报告的，由名城保护主管部门责令其停止施工、限期采取保护措施或者其他补救措施；造成有历史文化价值的建筑物、构筑物损毁、灭失等严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff80818187c29b500187e58df3fb4f0b := inBand 5000000 50000000
theorem rule_ff80818187c29b500187e58df3fb4f0b (fen : Nat) :
    fine_ff80818187c29b500187e58df3fb4f0b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818187c29b500187e58df3fb4f0b 4999999, fine_ff80818187c29b500187e58df3fb4f0b 5000000, fine_ff80818187c29b500187e58df3fb4f0b 50000000, fine_ff80818187c29b500187e58df3fb4f0b 50000001) =
    (false, true, true, false) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第二十三条　作出房屋征收决定的市或者区、县（市）人民政府应当自房屋征收决定作出之日起七日内予以公告。公告应当载明房屋征收范围、征收补偿方案和行政复议、行政诉讼权利等事项。
区、县（市）房屋征收部门在本级人民政府作出房屋征收决定后，应当将征收决定、征收补偿方案报市房屋征收部门备案。
期限余量 · 「自房屋征收决定作出之日起七日内」
-/
def left_ff80818181951ad50181b8af66d26803 := remaining .day 7
theorem rule_ff80818181951ad50181b8af66d26803 (used : Nat) :
    (∃ r : Int, left_ff80818181951ad50181b8af66d26803 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818181951ad50181b8af66d26803 .day 6, left_ff80818181951ad50181b8af66d26803 .day 7, left_ff80818181951ad50181b8af66d26803 .day 8, left_ff80818181951ad50181b8af66d26803 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文
第三十九条　建设用地单位和个人擅自进行征地补偿、安置的，由土地行政主管部门责令改正，并处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016127ecceac2c8d := inBand 1000000 10000000
theorem rule_4028abcc61277793016127ecceac2c8d (fen : Nat) :
    fine_4028abcc61277793016127ecceac2c8d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127ecceac2c8d 999999, fine_4028abcc61277793016127ecceac2c8d 1000000, fine_4028abcc61277793016127ecceac2c8d 10000000, fine_4028abcc61277793016127ecceac2c8d 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文
第二十二条　各级地名主管部门应当自受理地名申报之日起十五个工作日内作出审批决定；由市、县（市）人民政府审批的，应当在三十个工作日内作出决定。逾期不作出决定的视为同意。
县（市）地名主管部门应当自审批之日起五个工作日内将审批的地名文件抄送市地名主管部门备案。
期限余量 · 「自受理地名申报之日起十五个工作日内」
-/
def left_4028abcc61277793016127f8412438d5 := remaining .workday 15
theorem rule_4028abcc61277793016127f8412438d5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f8412438d5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127f8412438d5 .workday 14, left_4028abcc61277793016127f8412438d5 .workday 15, left_4028abcc61277793016127f8412438d5 .workday 16, left_4028abcc61277793016127f8412438d5 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第四十五条　任何单位和个人均有权向城乡规划主管部门、城市管理行政执法机关和其他有关部门举报违反城乡规划的行为。有关部门应当自接到举报之日起七个工作日内作出是否受理的决定，并在六十日内作出处理决定。六十日内无法作出处理决定的，经部门负责人批准，可以延长三十日。
接受举报或者受理移交举报的部门，应当为举报人、控告人保密。
期限余量 · 「自接到举报之日起七个工作日内」
-/
def left_ff8080816eb1afb8016ebafbc0e37306 := remaining .workday 7
theorem rule_ff8080816eb1afb8016ebafbc0e37306 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebafbc0e37306 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8080816eb1afb8016ebafbc0e37306 .workday 6, left_ff8080816eb1afb8016ebafbc0e37306 .workday 7, left_ff8080816eb1afb8016ebafbc0e37306 .workday 8, left_ff8080816eb1afb8016ebafbc0e37306 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文
第五十二条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令其停止违法行为、限期改正，并处以五百元以上三万元以下的罚款：
（一）新建、改建、扩建的工程项目未按规定建设配套节约用水设施，或配套节约用水设施未经验收合格而将主体工程项目投入使用的；
（二）城市公共供水工程未经验收合格投入使用的；
（三）使用不符合标准的输水管材和设备的；
（四）损坏公共供水设施或者危害供水设施安全造成严重后果的；
（五）涉及供水设施的建设工程施工，未按规定的技术标准和规范施工或未按规定采取相应的保护措施的；
（六）擅自改装、迁移或拆除公共供水设施的；
（七）将产生或者使用有毒、有害物质单位的生产用水管网系统及设备与城市公共供水管网系统作直接连接的。
罚款区间 · 「五百元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161285c43ff1b89 := inBand 50000 3000000
theorem rule_4028abcc612777930161285c43ff1b89 (fen : Nat) :
    fine_4028abcc612777930161285c43ff1b89 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 2950000 :=
  offset_iff 50000 3000000 fen (by decide)
example : (fine_4028abcc612777930161285c43ff1b89 49999, fine_4028abcc612777930161285c43ff1b89 50000, fine_4028abcc612777930161285c43ff1b89 3000000, fine_4028abcc612777930161285c43ff1b89 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文
第四十一条　违反本条例第十五条第一款规定，施工单位对未完成竣工测量的城市地下管线工程覆土的，由建设主管部门责令改正，可以处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819f12cdb7019f3bbb20e74b79 := inBand 2000000 10000000
theorem rule_ff8081819f12cdb7019f3bbb20e74b79 (fen : Nat) :
    fine_ff8081819f12cdb7019f3bbb20e74b79 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819f12cdb7019f3bbb20e74b79 1999999, fine_ff8081819f12cdb7019f3bbb20e74b79 2000000, fine_ff8081819f12cdb7019f3bbb20e74b79 10000000, fine_ff8081819f12cdb7019f3bbb20e74b79 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文
第五条　新设立的房地产开发企业，应当自领取营业执照之日起三十日内按照规定办理资质等级核定。
期限余量 · 「自领取营业执照之日起三十日内」
-/
def left_ff8081819b697249019b91f8c2f54a10 := remaining .day 30
theorem rule_ff8081819b697249019b91f8c2f54a10 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b91f8c2f54a10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019b91f8c2f54a10 .day 29, left_ff8081819b697249019b91f8c2f54a10 .day 30, left_ff8081819b697249019b91f8c2f54a10 .day 31, left_ff8081819b697249019b91f8c2f54a10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第三十三条　养护管理单位违反本条例第十七条第四款规定，未按照绿地养护技术规范实施养护管理的，责令限期改正；逾期仍不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_4028abcc6127779301612853a36a1339 := inBand 200000 1000000
theorem rule_4028abcc6127779301612853a36a1339 (fen : Nat) :
    fine_4028abcc6127779301612853a36a1339 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612853a36a1339 199999, fine_4028abcc6127779301612853a36a1339 200000, fine_4028abcc6127779301612853a36a1339 1000000, fine_4028abcc6127779301612853a36a1339 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文
第十二条　公安机关收到申请材料应当依法作出受理或者不予受理的决定。对受理的申请，应当自受理之日起七日内进行审查，对大型群众性活动的场所、设施进行现场查验。对符合安全条件的，应当作出准予许可的决定；对不符合安全条件的，应当作出不予许可的决定，并书面说明理由。
承办者申请同一年度内在相同地点举办相同内容和规模的多场次大型群众性活动的，可以采取一次性申请的方式取得安全许可。公安机关应当按照有关规定开展安全检查。
依法需要办理营业性演出许可的大型群众性活动，公安机关在受理申请时，应当将活动内容转告负责实施许可的文化主管部门进行审查；文化主管部门应当在三日内将审查意见告知相应的公安机关。
实施安全许可的公安机关应当依照《中华人民共和国政府信息公开条例》等法律、法规的规定及时、准确地向社会公开行政许可决定。
期限余量 · 「自受理之日起七日内」
-/
def left_ff8081817fd9834101804f1018f67371 := remaining .day 7
theorem rule_ff8081817fd9834101804f1018f67371 (used : Nat) :
    (∃ r : Int, left_ff8081817fd9834101804f1018f67371 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817fd9834101804f1018f67371 .day 6, left_ff8081817fd9834101804f1018f67371 .day 7, left_ff8081817fd9834101804f1018f67371 .day 8, left_ff8081817fd9834101804f1018f67371 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文
第十七条　在大运河遗产区内进行建设工程施工的，应当采取对大运河遗产影响最小的施工方案和工艺。遗产影响评价认为应当编制施工保护方案的，建设单位应当按照规定编制，并在开工十日前报大运河遗产保护机构备案。
大运河遗产保护机构认为施工保护方案不足以保障遗产安全的，应当在五日内提出整改意见。建设单位应当按照大运河遗产保护机构的整改意见修改施工保护方案，并按照方案进行施工。
期限余量 · 「五日内」
-/
def left_ff808181a1cf000801a1f7dc0a9b57ae := remaining .day 5
theorem rule_ff808181a1cf000801a1f7dc0a9b57ae (used : Nat) :
    (∃ r : Int, left_ff808181a1cf000801a1f7dc0a9b57ae .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181a1cf000801a1f7dc0a9b57ae .day 4, left_ff808181a1cf000801a1f7dc0a9b57ae .day 5, left_ff808181a1cf000801a1f7dc0a9b57ae .day 6, left_ff808181a1cf000801a1f7dc0a9b57ae .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文
第十五条　区、县（市）教育行政部门应当自受理许可申请之日起二十个工作日内作出许可或者不予许可的决定。准予许可的，应当在十个工作日内核发办学许可证；不予许可设立的，应当书面说明理由。
学前教育机构取得办学许可证后，应当按照规定办理相关登记注册手续，并及时将有关登记情况及印章式样、开户银行账号等报教育行政部门和登记管理部门备案。
未经许可，任何单位或者个人不得举办学前教育机构。
期限余量 · 「自受理许可申请之日起二十个工作日内」
-/
def left_4028abcc61277793016127ecb16e2c6d := remaining .workday 20
theorem rule_4028abcc61277793016127ecb16e2c6d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ecb16e2c6d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127ecb16e2c6d .workday 19, left_4028abcc61277793016127ecb16e2c6d .workday 20, left_4028abcc61277793016127ecb16e2c6d .workday 21, left_4028abcc61277793016127ecb16e2c6d .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第四十八条　生产经营单位违反本条例第二十九条规定，建立的重大危险源运行管理档案未按规定期限保存的，责令改正，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127eda2422d5e := inBand 100000 500000
theorem rule_4028abcc61277793016127eda2422d5e (fen : Nat) :
    fine_4028abcc61277793016127eda2422d5e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127eda2422d5e 99999, fine_4028abcc61277793016127eda2422d5e 100000, fine_4028abcc61277793016127eda2422d5e 500000, fine_4028abcc61277793016127eda2422d5e 500001) =
    (false, true, true, false) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第十六条　申请用于网约出租车经营的车辆，应当具备下列条件：
（一）具有本市机动车号牌的七座及以下乘用车（微型面包车除外），车辆登记使用性质为"预约出租客运"；
（二）车辆符合安全和环保相关标准，有关参数、性能、要求符合交通运输主管部门的规定；
（三）已安装符合国家标准的具有行驶记录功能的卫星定位装置、应急报警装置。
申请人应当向市道路运输管理机构提出申请。市道路运输管理机构予以受理的，应当自受理之日起二十个工作日内作出许可决定。符合条件的，应当予以许可，并颁发网约出租车运输证；不予许可的，应当书面通知申请人并说明理由。
网约出租车运输证应当载明车辆经营服务类型、经营区域等内容，有效期不超过八年。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_2c90e5ba6200715a0163fbe87790705b := remaining .workday 20
theorem rule_2c90e5ba6200715a0163fbe87790705b (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a0163fbe87790705b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_2c90e5ba6200715a0163fbe87790705b .workday 19, left_2c90e5ba6200715a0163fbe87790705b .workday 20, left_2c90e5ba6200715a0163fbe87790705b .workday 21, left_2c90e5ba6200715a0163fbe87790705b .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文
第二十八条　违反本条例第十四条第一款第三项、第九项规定的，由富阳区文物行政部门责令改正，可以处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818199e72aa4019a13d4c63a38b5 := inBand 1000000 10000000
theorem rule_ff80818199e72aa4019a13d4c63a38b5 (fen : Nat) :
    fine_ff80818199e72aa4019a13d4c63a38b5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818199e72aa4019a13d4c63a38b5 999999, fine_ff80818199e72aa4019a13d4c63a38b5 1000000, fine_ff80818199e72aa4019a13d4c63a38b5 10000000, fine_ff80818199e72aa4019a13d4c63a38b5 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文
第二十六条　开发建设单位未签订居住区配套设施建设合同擅自开工的，由建设行政主管部门责令改正，并处以一万元以上五万元以下的罚款。情节严重的，依法降低其资质等级或者吊销资质证书。
开发建设单位将应当移交的配套设施出租、出售的，由建设行政主管部门责令改正，没收违法所得，并处以十万元以上五十万元以下的罚款。情节严重的，依法降低其资质等级或者吊销资质证书。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016127edd87a2d9d := inBand 1000000 5000000
theorem rule_4028abcc61277793016127edd87a2d9d (fen : Nat) :
    fine_4028abcc61277793016127edd87a2d9d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127edd87a2d9d 999999, fine_4028abcc61277793016127edd87a2d9d 1000000, fine_4028abcc61277793016127edd87a2d9d 5000000, fine_4028abcc61277793016127edd87a2d9d 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文
第四十六条　居家养老服务机构及其从业人员侵害老年人合法权益的，由民政部门责令改正，予以警告；情节严重的，对机构处三千元以上三万元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；造成老年人人身伤害或者财产损失的，依法承担民事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8080817355b387017356f7360906cf := inBand 300000 3000000
theorem rule_ff8080817355b387017356f7360906cf (fen : Nat) :
    fine_ff8080817355b387017356f7360906cf fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8080817355b387017356f7360906cf 299999, fine_ff8080817355b387017356f7360906cf 300000, fine_ff8080817355b387017356f7360906cf 3000000, fine_ff8080817355b387017356f7360906cf 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文
第十六条　工会劳动法律监督员的调查意见应当经工会劳动法律监督委员会或者监督小组审核后报所属工会审定；确认用人单位违法的，工会应当在七日内向用人单位发出《工会劳动法律监督意见书》。
用人单位接到《工会劳动法律监督意见书》后，应当予以研究处理，并在十五日内向工会作出书面答复。
用人单位拒不改正的，由县级以上工会向有管辖权的有关行政管理部门递交《工会劳动法律监督建议书》，有关行政管理部门依法进行处理后，应当及时将处理结果书面告知工会。
期限余量 · 「七日内」
-/
def left_4028abcc61277793016127ec94422c4d := remaining .day 7
theorem rule_4028abcc61277793016127ec94422c4d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ec94422c4d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127ec94422c4d .day 6, left_4028abcc61277793016127ec94422c4d .day 7, left_4028abcc61277793016127ec94422c4d .day 8, left_4028abcc61277793016127ec94422c4d .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第四十七条　违反本条例规定，有下列行为之一的，由市政设施主管部门责令改正，可以处五十元以上二千元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）在道路上冲洗机动车辆；
（二）在人行道、广场等公共场所派发印刷品广告；
（三）未经批准利用广场等公共场所举办文化、商业等活动；
（四）擅自修筑或者封堵道路出入口或者在车行道与人行道之间设置接坡；
（五）损坏保护隧道的植被。
罚款区间 · 「五十元以上二千元以下罚款」
-/
def fine_ff808181a1cf065401a1f7e1215c2e5a := inBand 5000 200000
theorem rule_ff808181a1cf065401a1f7e1215c2e5a (fen : Nat) :
    fine_ff808181a1cf065401a1f7e1215c2e5a fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 195000 :=
  offset_iff 5000 200000 fen (by decide)
example : (fine_ff808181a1cf065401a1f7e1215c2e5a 4999, fine_ff808181a1cf065401a1f7e1215c2e5a 5000, fine_ff808181a1cf065401a1f7e1215c2e5a 200000, fine_ff808181a1cf065401a1f7e1215c2e5a 200001) =
    (false, true, true, false) := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第四十七条　违反本条例第三十七条规定，未如实记录电子转移联单信息的，由环境卫生主管部门责令改正，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff808181927f127601964819a2242388 := inBand 2000000 20000000
theorem rule_ff808181927f127601964819a2242388 (fen : Nat) :
    fine_ff808181927f127601964819a2242388 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181927f127601964819a2242388 1999999, fine_ff808181927f127601964819a2242388 2000000, fine_ff808181927f127601964819a2242388 20000000, fine_ff808181927f127601964819a2242388 20000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文
第四十四条　施工单位违反本条例第二十三条规定的，由建设行政主管部门责令改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127eda6142d62 := inBand 1000000 3000000
theorem rule_4028abcc61277793016127eda6142d62 (fen : Nat) :
    fine_4028abcc61277793016127eda6142d62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127eda6142d62 999999, fine_4028abcc61277793016127eda6142d62 1000000, fine_4028abcc61277793016127eda6142d62 3000000, fine_4028abcc61277793016127eda6142d62 3000001) =
    (false, true, true, false) := by decide

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文
第十七条　违反本规定第五条，建设单位、设计单位、施工单位和工程监理单位选用不合格的消防产品或者低于防火性能要求的材料的，由公安机关消防机构责令改正或者停止施工，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f093101944a91d50c1632 := inBand 1000000 10000000
theorem rule_ff808181927f093101944a91d50c1632 (fen : Nat) :
    fine_ff808181927f093101944a91d50c1632 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f093101944a91d50c1632 999999, fine_ff808181927f093101944a91d50c1632 1000000, fine_ff808181927f093101944a91d50c1632 10000000, fine_ff808181927f093101944a91d50c1632 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文
第二十八条　被补偿人在原房屋产权、使用状况等方面弄虚作假，骗取超面积安置或者超额补偿的，由市国土资源管理部门责令限期改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127ed60342d20 := inBand 100000 1000000
theorem rule_4028abcc61277793016127ed60342d20 (fen : Nat) :
    fine_4028abcc61277793016127ed60342d20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127ed60342d20 99999, fine_4028abcc61277793016127ed60342d20 100000, fine_4028abcc61277793016127ed60342d20 1000000, fine_4028abcc61277793016127ed60342d20 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文
第二十四条　慈善组织或者慈善信托的委托人、受托人在本条例第二十一条、第二十二条规定的评估活动中弄虚作假的，由民政部门责令限期改正，予以警告；逾期未改正的，责令限期停止活动并进行整改；情节严重的，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181971b86bf0197ce59ef84453f := inBand 500000 5000000
theorem rule_ff808181971b86bf0197ce59ef84453f (fen : Nat) :
    fine_ff808181971b86bf0197ce59ef84453f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181971b86bf0197ce59ef84453f 499999, fine_ff808181971b86bf0197ce59ef84453f 500000, fine_ff808181971b86bf0197ce59ef84453f 5000000, fine_ff808181971b86bf0197ce59ef84453f 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第二十五条　单体面积超过三十平方米的大型户外广告设施的设置人应当自验收完毕之日起三十日内，向作出准予许可决定的市容环卫主管部门提交大型户外广告设施施工监理报告或者具有法定资质的机构出具的安全检测报告。
期限余量 · 「自验收完毕之日起三十日内」
-/
def left_4028abcc61277793016127ed59be2d1c := remaining .day 30
theorem rule_4028abcc61277793016127ed59be2d1c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ed59be2d1c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ed59be2d1c .day 29, left_4028abcc61277793016127ed59be2d1c .day 30, left_4028abcc61277793016127ed59be2d1c .day 31, left_4028abcc61277793016127ed59be2d1c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文
第二十三条　房屋安全鉴定机构应当根据法律、法规和相关标准开展房屋安全鉴定活动，在房屋安全鉴定报告中确定房屋危险性等级。经鉴定为危险房屋的，房屋安全鉴定机构应当自出具房屋安全鉴定报告之日起三日内将鉴定报告送达委托人并报区、县（市）住房城乡建设主管部门备案；房屋安全鉴定机构发现房屋存在可能倒塌等现实危险的，应当立即告知委托人，并报告区、县（市）住房城乡建设主管部门。
期限余量 · 「自出具房屋安全鉴定报告之日起三日内」
-/
def left_ff808181968021090196c87d4e68705f := remaining .day 3
theorem rule_ff808181968021090196c87d4e68705f (used : Nat) :
    (∃ r : Int, left_ff808181968021090196c87d4e68705f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181968021090196c87d4e68705f .day 2, left_ff808181968021090196c87d4e68705f .day 3, left_ff808181968021090196c87d4e68705f .day 4, left_ff808181968021090196c87d4e68705f .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文
第二十四条　违反本规定第十四条规定，由文物行政管理部门责令其停止违法行为，并可处以五千元以上二万元以下的罚款；对被非法征集的文物，可指定文物收藏单位征购。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_4028abcc612777930161285cbaec1bf5 := inBand 500000 2000000
theorem rule_4028abcc612777930161285cbaec1bf5 (fen : Nat) :
    fine_4028abcc612777930161285cbaec1bf5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc612777930161285cbaec1bf5 499999, fine_4028abcc612777930161285cbaec1bf5 500000, fine_4028abcc612777930161285cbaec1bf5 2000000, fine_4028abcc612777930161285cbaec1bf5 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文
第六十一条　违反本条例第四十三条第三款规定，旅行社未妥善保存招徕、组织、接待旅游者的各类合同及相关文件、资料的，由旅游主管部门责令改正，可以处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127fd62273e65 := inBand 200000 1000000
theorem rule_4028abcc61277793016127fd62273e65 (fen : Nat) :
    fine_4028abcc61277793016127fd62273e65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127fd62273e65 199999, fine_4028abcc61277793016127fd62273e65 200000, fine_4028abcc61277793016127fd62273e65 1000000, fine_4028abcc61277793016127fd62273e65 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文
第十六条　功能型无人车测试主体、应用主体取得安全性自我声明确认的，可以持身份证明、功能型无人车安全技术检验合格证明等资料向市经济和信息化主管部门申领车辆识别标牌。
市经济和信息化主管部门应当自受理之日起五个工作日内，审查提交的资料，核发车辆识别标牌。功能型无人车车辆识别标牌的有效期不超过安全性自我声明载明的道路测试时间或者创新应用时间。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff8081818f19d612018f2cb63eb53200 := remaining .workday 5
theorem rule_ff8081818f19d612018f2cb63eb53200 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f2cb63eb53200 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818f19d612018f2cb63eb53200 .workday 4, left_ff8081818f19d612018f2cb63eb53200 .workday 5, left_ff8081818f19d612018f2cb63eb53200 .workday 6, left_ff8081818f19d612018f2cb63eb53200 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文
第十九条　培训机构使用的教练车应当符合国家和省规定的车辆技术标准。
教练车应当取得公安机关交通管理部门核发的教练车牌证。培训机构应当自取得教练车牌证之日起十五日内，向市或者区、县（市）交通运输主管部门备案。禁止非教练车从事机动车驾驶员培训活动。
鼓励使用新能源教练车和智能辅助教学系统开展教学活动。采用智能辅助教学系统培训的，培训机构应当提前以书面形式明确告知学员，并允许学员选择变更教学方式。智能辅助教学管理办法由市交通运输主管部门另行制定。
期限余量 · 「自取得教练车牌证之日起十五日内」
-/
def left_ff8081819ff54a6401a06a73d79609c1 := remaining .day 15
theorem rule_ff8081819ff54a6401a06a73d79609c1 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a06a73d79609c1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54a6401a06a73d79609c1 .day 14, left_ff8081819ff54a6401a06a73d79609c1 .day 15, left_ff8081819ff54a6401a06a73d79609c1 .day 16, left_ff8081819ff54a6401a06a73d79609c1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文
第四十一条　违反本条例第三十二条第一款、第三十三条规定，擅自改动或者损坏建筑围护结构保温隔热系统和用能系统的，由所在地的住房保障行政主管部门责令限期改正，逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f093101944a93d2ab1637 := inBand 1000000 10000000
theorem rule_ff808181927f093101944a93d2ab1637 (fen : Nat) :
    fine_ff808181927f093101944a93d2ab1637 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f093101944a93d2ab1637 999999, fine_ff808181927f093101944a93d2ab1637 1000000, fine_ff808181927f093101944a93d2ab1637 10000000, fine_ff808181927f093101944a93d2ab1637 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文
第四十条　违反本条例第二十条第二款规定，船舶未采取覆盖或者舱盖封闭等防护措施的，由市交通运输主管部门、国家直属海事管理机构责令船舶经营者或者所有者改正，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff80818199e72c4f019a13e5cd513254 := inBand 200000 2000000
theorem rule_ff80818199e72c4f019a13e5cd513254 (fen : Nat) :
    fine_ff80818199e72c4f019a13e5cd513254 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818199e72c4f019a13e5cd513254 199999, fine_ff80818199e72c4f019a13e5cd513254 200000, fine_ff80818199e72c4f019a13e5cd513254 2000000, fine_ff80818199e72c4f019a13e5cd513254 2000001) =
    (false, true, true, false) := by decide

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文
第三十九条　违反本条例第二十三条规定，临时占用、挖掘完毕后未恢复原状的，由城市河道管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181a1cf065401a20b32583f613c := inBand 2000000 10000000
theorem rule_ff808181a1cf065401a20b32583f613c (fen : Nat) :
    fine_ff808181a1cf065401a20b32583f613c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181a1cf065401a20b32583f613c 1999999, fine_ff808181a1cf065401a20b32583f613c 2000000, fine_ff808181a1cf065401a20b32583f613c 10000000, fine_ff808181a1cf065401a20b32583f613c 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第三十四条　法律援助过程中，受援人有权了解本案进展情况。
法律援助人员未履行法定职责的，受援人可以向法律援助机构申请更换法律援助人员。法律援助机构应当自收到申请之日起五个工作日内决定是否更换法律援助人员，并通知受援人。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_4028abcc61277793016127fd6b9b3e6d := remaining .workday 5
theorem rule_4028abcc61277793016127fd6b9b3e6d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fd6b9b3e6d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127fd6b9b3e6d .workday 4, left_4028abcc61277793016127fd6b9b3e6d .workday 5, left_4028abcc61277793016127fd6b9b3e6d .workday 6, left_4028abcc61277793016127fd6b9b3e6d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文
第十七条　公安机关或者受公安机关委托的服务管理机构收到居住证申请材料后，应当根据下列情况分别作出处理：
（一）申请材料齐全、符合条件的，应当当场受理并出具回执；
（二）申请材料可以当场更正的，应当允许更正；更正后符合受理条件的，应当当场受理并出具回执；
（三）申请材料不齐全的，应当一次性当场告知申请人需要补正的内容；拒绝补正的，不予受理；
（四）对不符合申领条件的，应当告知申请人。
符合申领条件的，公安机关应当自受理之日起十五日内发放居住证。
期限余量 · 「自受理之日起十五日内」
-/
def left_2c90e5b96214c5010163fbd40dd3595b := remaining .day 15
theorem rule_2c90e5b96214c5010163fbd40dd3595b (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c5010163fbd40dd3595b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b96214c5010163fbd40dd3595b .day 14, left_2c90e5b96214c5010163fbd40dd3595b .day 15, left_2c90e5b96214c5010163fbd40dd3595b .day 16, left_2c90e5b96214c5010163fbd40dd3595b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文
第三十条　违反本条例第十五条第三款规定，擅自设置、移动、涂改或者损毁湿地保护标志的，由林业主管部门责令限期改正；逾期未改正的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80818187c296200187e593b1604e91 := inBand 20000 100000
theorem rule_ff80818187c296200187e593b1604e91 (fen : Nat) :
    fine_ff80818187c296200187e593b1604e91 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818187c296200187e593b1604e91 19999, fine_ff80818187c296200187e593b1604e91 20000, fine_ff80818187c296200187e593b1604e91 100000, fine_ff80818187c296200187e593b1604e91 100001) =
    (false, true, true, false) := by decide

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文
第四十条　违反本条例第十四条第二款的规定，燃气经营者向高层建筑提供瓶装燃气，或者向用气环境不符合安全用气条件的场所提供燃气的，由燃气主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；情节严重的，吊销燃气经营许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817dc68c03017de150fa0e2d1e := inBand 1000000 5000000
theorem rule_ff8081817dc68c03017de150fa0e2d1e (fen : Nat) :
    fine_ff8081817dc68c03017de150fa0e2d1e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817dc68c03017de150fa0e2d1e 999999, fine_ff8081817dc68c03017de150fa0e2d1e 1000000, fine_ff8081817dc68c03017de150fa0e2d1e 5000000, fine_ff8081817dc68c03017de150fa0e2d1e 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文
第二十六条　违反本条例第十六条第一款规定，单位爱国卫生不达标的，由卫生行政主管部门责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款，并可对该单位主要责任人处以二百元以上五百元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016128531d3912bf := inBand 100000 1000000
theorem rule_4028abcc61277793016128531d3912bf (fen : Nat) :
    fine_4028abcc61277793016128531d3912bf fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128531d3912bf 99999, fine_4028abcc61277793016128531d3912bf 100000, fine_4028abcc61277793016128531d3912bf 1000000, fine_4028abcc61277793016128531d3912bf 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第五十六条　业主转让、出租物业或者设立居住权的，应当将管理规约、物业服务收费标准等事项告知受让人、承租人或者居住权人，并自合同签订之日起十五日内，将物业转让、出租或者设立居住权的相关情况告知业主委员会和物业服务人。
期限余量 · 「自合同签订之日起十五日内」
-/
def left_ff8081819dba1254019dcdc391302b09 := remaining .day 15
theorem rule_ff8081819dba1254019dcdc391302b09 (used : Nat) :
    (∃ r : Int, left_ff8081819dba1254019dcdc391302b09 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819dba1254019dcdc391302b09 .day 14, left_ff8081819dba1254019dcdc391302b09 .day 15, left_ff8081819dba1254019dcdc391302b09 .day 16, left_ff8081819dba1254019dcdc391302b09 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文
第三十二条　违反本条例第十八条第一款规定的，由交通运输主管部门或者海事管理机构责令改正，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff808181a1cf04ce01a1f7df1fa13014 := inBand 500000 1000000
theorem rule_ff808181a1cf04ce01a1f7df1fa13014 (fen : Nat) :
    fine_ff808181a1cf04ce01a1f7df1fa13014 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a1f7df1fa13014 499999, fine_ff808181a1cf04ce01a1f7df1fa13014 500000, fine_ff808181a1cf04ce01a1f7df1fa13014 1000000, fine_ff808181a1cf04ce01a1f7df1fa13014 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文
第九十条　违反本条例第三十二条第二款规定，未将操作规程报送备案的，由生态环境主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818198a7eafa0198e027055609e6 := inBand 1000000 5000000
theorem rule_ff80818198a7eafa0198e027055609e6 (fen : Nat) :
    fine_ff80818198a7eafa0198e027055609e6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818198a7eafa0198e027055609e6 999999, fine_ff80818198a7eafa0198e027055609e6 1000000, fine_ff80818198a7eafa0198e027055609e6 5000000, fine_ff80818198a7eafa0198e027055609e6 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文
第六十四条　违反本条例第三十五条规定，将绿化园林养护产生的枝条、树叶、枯树等绿化垃圾混入生活垃圾投放的，由市容环卫主管部门责令改正，拒不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819f12cdb7019f3bb405d84b28 := inBand 100000 1000000
theorem rule_ff8081819f12cdb7019f3bb405d84b28 (fen : Nat) :
    fine_ff8081819f12cdb7019f3bb405d84b28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819f12cdb7019f3bb405d84b28 99999, fine_ff8081819f12cdb7019f3bb405d84b28 100000, fine_ff8081819f12cdb7019f3bb405d84b28 1000000, fine_ff8081819f12cdb7019f3bb405d84b28 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第二十五条　非本市登记的电梯维护保养单位在本市首次开展维护保养业务前，应当将单位名称、负责人、资质、住所、作业人员、应急救援电话等信息告知市市场监督管理部门；相关信息发生变更的，应当自变更之日起十日内告知市市场监督管理部门。
期限余量 · 「自变更之日起十日内」
-/
def left_ff8080816fbc57c101709a62ee6529b8 := remaining .day 10
theorem rule_ff8080816fbc57c101709a62ee6529b8 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c101709a62ee6529b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816fbc57c101709a62ee6529b8 .day 9, left_ff8080816fbc57c101709a62ee6529b8 .day 10, left_ff8080816fbc57c101709a62ee6529b8 .day 11, left_ff8080816fbc57c101709a62ee6529b8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文
第三十条　信用主体有权要求采集、归集其信用信息的主体屏蔽其自身的表彰奖励、志愿服务、慈善捐赠、见义勇为等社会信用信息。
信用主体有权要求屏蔽其通过市公共信用信息平台自主申报的市场信用信息，市公共信用信息工作机构应当在收到信用主体申请之日起三个工作日内完成处理。
期限余量 · 「三个工作日内」
-/
def left_ff80818181a9352f0181b8b65bbb4b4f := remaining .workday 3
theorem rule_ff80818181a9352f0181b8b65bbb4b4f (used : Nat) :
    (∃ r : Int, left_ff80818181a9352f0181b8b65bbb4b4f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818181a9352f0181b8b65bbb4b4f .workday 2, left_ff80818181a9352f0181b8b65bbb4b4f .workday 3, left_ff80818181a9352f0181b8b65bbb4b4f .workday 4, left_ff80818181a9352f0181b8b65bbb4b4f .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文
第十四条　违反本规定第十一条规定存放烟花爆竹制品的，没收存放的烟花爆竹制品，可以并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016127fd566c3e5d := inBand 10000 50000
theorem rule_4028abcc61277793016127fd566c3e5d (fen : Nat) :
    fine_4028abcc61277793016127fd566c3e5d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc61277793016127fd566c3e5d 9999, fine_4028abcc61277793016127fd566c3e5d 10000, fine_4028abcc61277793016127fd566c3e5d 50000, fine_4028abcc61277793016127fd566c3e5d 50001) =
    (false, true, true, false) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文
第六十六条　本市政府规章应当在公布后的三十日内，向常务委员会备案。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127fd44e23e4d := remaining .day 30
theorem rule_4028abcc61277793016127fd44e23e4d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fd44e23e4d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fd44e23e4d .day 29, left_4028abcc61277793016127fd44e23e4d .day 30, left_4028abcc61277793016127fd44e23e4d .day 31, left_4028abcc61277793016127fd44e23e4d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文
第三十八条　违反本条例第二十二条第二款规定，在千岛湖配水工程保护范围内进行施工作业时未采取专项保护措施的，由市水行政主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5b96c128b4c016c8e4ed4b50cba := inBand 1000000 5000000
theorem rule_2c90e5b96c128b4c016c8e4ed4b50cba (fen : Nat) :
    fine_2c90e5b96c128b4c016c8e4ed4b50cba fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016c8e4ed4b50cba 999999, fine_2c90e5b96c128b4c016c8e4ed4b50cba 1000000, fine_2c90e5b96c128b4c016c8e4ed4b50cba 5000000, fine_2c90e5b96c128b4c016c8e4ed4b50cba 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文
第四十六条　违反本条例第十七条第一款规定，心理咨询机构未按照执业规范开展活动的，由卫生行政部门责令改正，可以处警告或者五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127fd5ce63e61 := inBand 500000 1000000
theorem rule_4028abcc61277793016127fd5ce63e61 (fen : Nat) :
    fine_4028abcc61277793016127fd5ce63e61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127fd5ce63e61 499999, fine_4028abcc61277793016127fd5ce63e61 500000, fine_4028abcc61277793016127fd5ce63e61 1000000, fine_4028abcc61277793016127fd5ce63e61 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文
第二十条　绩效管理机构应当将日常管理中发现的问题及时告知绩效责任单位，绩效责任单位应当自收到告知单之日起十个工作日内做出情况说明，提出处理意见，反馈处理结果。
期限余量 · 「自收到告知单之日起十个工作日内」
-/
def left_4028abcc61277793016127fa39183aff := remaining .workday 10
theorem rule_4028abcc61277793016127fa39183aff (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fa39183aff .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127fa39183aff .workday 9, left_4028abcc61277793016127fa39183aff .workday 10, left_4028abcc61277793016127fa39183aff .workday 11, left_4028abcc61277793016127fa39183aff .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文
第三十四条　违反本条例第十四条规定，有下列行为之一的，由余杭区文物行政部门责令改正，给予警告，并按照下列规定予以处罚：
（一）在保护范围内种植危害地下文物安全的植物的，可以处二百元以上一千元以下罚款；
（二）设置不符合良渚古城遗址相关规划要求的设施的，可以处一万元以上五万元以下罚款；
（三）破坏、侵占或者擅自移动良渚古城遗址保护设施、监测设施的，可以处一万元以上五万元以下罚款；
（四）刻划、涂污或者擅自移动、拆除良渚古城遗址保护标志、界桩、标识牌的，可以处五百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819dba1254019dcdb84f872a15 := inBand 20000 100000
theorem rule_ff8081819dba1254019dcdb84f872a15 (fen : Nat) :
    fine_ff8081819dba1254019dcdb84f872a15 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819dba1254019dcdb84f872a15 19999, fine_ff8081819dba1254019dcdb84f872a15 20000, fine_ff8081819dba1254019dcdb84f872a15 100000, fine_ff8081819dba1254019dcdb84f872a15 100001) =
    (false, true, true, false) := by decide

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文
第二十七条　违反本条例第二十六条第二款第三项至第六项规定的，由度假区管委会责令改正；拒不改正的，处一百元以上一千元以下罚款。
违反本条例第二十六条第二款第七项规定的，由度假区管委会责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_2c90e5b965c6ae130167073089931472 := inBand 10000 100000
theorem rule_2c90e5b965c6ae130167073089931472 (fen : Nat) :
    fine_2c90e5b965c6ae130167073089931472 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_2c90e5b965c6ae130167073089931472 9999, fine_2c90e5b965c6ae130167073089931472 10000, fine_2c90e5b965c6ae130167073089931472 100000, fine_2c90e5b965c6ae130167073089931472 100001) =
    (false, true, true, false) := by decide

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文
第十六条　街道居民议事会应当根据议事协商情况形成书面意见，由人大街道工委交街道办事处或者区、县（市）人民政府有关部门、司法机关派驻街道工作机构研究处理。上述单位的处理结果应当在六十日内向人大街道工委书面反馈。人大街道工委应当及时向街道居民议事会及其成员通报处理情况。
期限余量 · 「六十日内」
-/
def left_ff808181844230ec018533ee32a41d08 := remaining .day 60
theorem rule_ff808181844230ec018533ee32a41d08 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec018533ee32a41d08 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181844230ec018533ee32a41d08 .day 59, left_ff808181844230ec018533ee32a41d08 .day 60, left_ff808181844230ec018533ee32a41d08 .day 61, left_ff808181844230ec018533ee32a41d08 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文
第三十二条　驾驶员违反本条例第十六条规定的，处以一百元以上一千元以下的罚款；情节严重的，可禁止其在西湖水域内驾驶船舶。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_4028abcc612777930161285a625a19c1 := inBand 10000 100000
theorem rule_4028abcc612777930161285a625a19c1 (fen : Nat) :
    fine_4028abcc612777930161285a625a19c1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_4028abcc612777930161285a625a19c1 9999, fine_4028abcc612777930161285a625a19c1 10000, fine_4028abcc612777930161285a625a19c1 100000, fine_4028abcc612777930161285a625a19c1 100001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文
第三十七条　违反本条例规定，有下列情形之一的，由农业农村、市场监督管理部门责令限期改正；逾期不改正的，可以对个人处二千元以上一万元以下的罚款，对单位处一万元以上五万元以下的罚款：
（一）包装销售西湖龙井茶未在包装显著位置加贴西湖龙井专用标识的；
（二）通过互联网等信息网络销售西湖龙井茶未在产品介绍页面显著位置予以明示的；
（三）西湖龙井专用标识使用人未按规定划转西湖龙井专用标识数据，或者未在规定时间内退还已领取但未在申领年度内使用的西湖龙井专用标识的；
（四）西湖龙井专用标识使用人转让、赠与、借用，或者故意遮挡、污损西湖龙井专用标识的。
上述情形中发现存在生产、销售假冒伪劣西湖龙井茶行为的，由市场监督管理部门依法查处。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817dc68c03017de13ac6612c47 := inBand 1000000 5000000
theorem rule_ff8081817dc68c03017de13ac6612c47 (fen : Nat) :
    fine_ff8081817dc68c03017de13ac6612c47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817dc68c03017de13ac6612c47 999999, fine_ff8081817dc68c03017de13ac6612c47 1000000, fine_ff8081817dc68c03017de13ac6612c47 5000000, fine_ff8081817dc68c03017de13ac6612c47 5000001) =
    (false, true, true, false) := by decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文
第二十五条　违反本条例第十五条第二款规定的，由农业行政主管部门给予警告或者五百元以上一万元以下的罚款。
罚款区间 · 「五百元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016128530fd512b3 := inBand 50000 1000000
theorem rule_4028abcc61277793016128530fd512b3 (fen : Nat) :
    fine_4028abcc61277793016128530fd512b3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128530fd512b3 49999, fine_4028abcc61277793016128530fd512b3 50000, fine_4028abcc61277793016128530fd512b3 1000000, fine_4028abcc61277793016128530fd512b3 1000001) =
    (false, true, true, false) := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文
第十二条　单位和个人使用非本市登记的机动车从事道路营运的，应当自使用之日起五日内向所在地县级公安机关交通管理部门备案。
道路运输企业应当定期将聘用的机动车驾驶人向所在地县级公安机关交通管理部门备案，并督促驾驶人及时处理道路交通安全违法行为、交通事故和参加机动车驾驶证审验。
期限余量 · 「自使用之日起五日内」
-/
def left_ff8081819dba0be4019dcdc4f38d332a := remaining .day 5
theorem rule_ff8081819dba0be4019dcdc4f38d332a (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dcdc4f38d332a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819dba0be4019dcdc4f38d332a .day 4, left_ff8081819dba0be4019dcdc4f38d332a .day 5, left_ff8081819dba0be4019dcdc4f38d332a .day 6, left_ff8081819dba0be4019dcdc4f38d332a .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文
第三十三条　违反本条例第二十条第一款规定，侵占、损毁列入保护名录但是不属于文物保护单位、历史建筑或者具有历史文化价值的水利工程的历史文化遗存的，由文物主管部门责令改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80808174bf97d20174ce4854b709e3 := inBand 2000000 10000000
theorem rule_ff80808174bf97d20174ce4854b709e3 (fen : Nat) :
    fine_ff80808174bf97d20174ce4854b709e3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808174bf97d20174ce4854b709e3 1999999, fine_ff80808174bf97d20174ce4854b709e3 2000000, fine_ff80808174bf97d20174ce4854b709e3 10000000, fine_ff80808174bf97d20174ce4854b709e3 10000001) =
    (false, true, true, false) := by decide

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文
第十条　经批准养犬的单位和个人，必须缴纳管理服务费。管理服务费必须专款专用。
重点限养区内每只犬第一年为1000元，以后每年度为500元；一般限制区内每只犬为600元，以后每年度为300元。
一般限养区内若有犬只转移到重点限养区购养的，应当符合重点限养区的养犬条件，自转移之日起30日内办理变更登记，补交管理服务费差额。
期限余量 · 「自转移之日起30日内」
-/
def left_4028abcc612777930161285cabaa1be9 := remaining .day 30
theorem rule_4028abcc612777930161285cabaa1be9 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285cabaa1be9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285cabaa1be9 .day 29, left_4028abcc612777930161285cabaa1be9 .day 30, left_4028abcc612777930161285cabaa1be9 .day 31, left_4028abcc612777930161285cabaa1be9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文
第九条　在本市新购置使用的非道路移动机械，所有人应当自购置之日起三十个工作日内报送编码登记信息。
非道路移动机械编码登记的信息发生变更的，所有人应当自信息变更之日起十个工作日内报送变更后的登记信息。
非道路移动机械报废的，所有人应当自报废之日起十个工作日内完成注销编码登记。
期限余量 · 「自信息变更之日起十个工作日内」
-/
def left_ff808181a1cf04ce01a1f7ddf9243004 := remaining .workday 10
theorem rule_ff808181a1cf04ce01a1f7ddf9243004 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf04ce01a1f7ddf9243004 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181a1cf04ce01a1f7ddf9243004 .workday 9, left_ff808181a1cf04ce01a1f7ddf9243004 .workday 10, left_ff808181a1cf04ce01a1f7ddf9243004 .workday 11, left_ff808181a1cf04ce01a1f7ddf9243004 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文
第十三条　市商务主管部门应当将拟认定的杭州老字号及相应的市场主体在市人民政府门户网站和本市主要媒体上进行公示。公示时间不得少于十个工作日。任何单位和个人有异议的，可以在公示期间书面向市商务主管部门提出。
市商务主管部门在收到异议后应当及时进行调查处理。调查工作应当在六十日内完成，并将调查结果书面告知异议人。经调查异议成立的，应当终止相应的杭州老字号认定程序；异议不成立的，应当继续开展认定工作。
期限余量 · 「六十日内」
-/
def left_ff8081819014ec3f01905da4968d52bf := remaining .day 60
theorem rule_ff8081819014ec3f01905da4968d52bf (used : Nat) :
    (∃ r : Int, left_ff8081819014ec3f01905da4968d52bf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819014ec3f01905da4968d52bf .day 59, left_ff8081819014ec3f01905da4968d52bf .day 60, left_ff8081819014ec3f01905da4968d52bf .day 61, left_ff8081819014ec3f01905da4968d52bf .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文
第五十九条　违反本条例第四十八条第二款规定的，责令其限期改正，并可处以二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def fine_4028abcc61277793016127f745c137c3 := inBand 2000 20000
theorem rule_4028abcc61277793016127f745c137c3 (fen : Nat) :
    fine_4028abcc61277793016127f745c137c3 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_4028abcc61277793016127f745c137c3 1999, fine_4028abcc61277793016127f745c137c3 2000, fine_4028abcc61277793016127f745c137c3 20000, fine_4028abcc61277793016127f745c137c3 20001) =
    (false, true, true, false) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十九条　违反本条例第四十二条第一款规定，船舶擅自进入湿地公园的，由管理机构责令改正，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818ba42296018bd0dc70683ba6 := inBand 50000 500000
theorem rule_ff8081818ba42296018bd0dc70683ba6 (fen : Nat) :
    fine_ff8081818ba42296018bd0dc70683ba6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818ba42296018bd0dc70683ba6 49999, fine_ff8081818ba42296018bd0dc70683ba6 50000, fine_ff8081818ba42296018bd0dc70683ba6 500000, fine_ff8081818ba42296018bd0dc70683ba6 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
