import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文
第三十四条　违反本条例第二十四条第一款规定的，由净月区管委会责令停止违法行为，并处五百元以上一千元以下的罚款；情节严重的，依照有关法律、法规的规定进行处罚。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff8081818c24da9e018c8a400ae96bd5 := inBand 50000 100000
theorem rule_ff8081818c24da9e018c8a400ae96bd5 (fen : Nat) :
    fine_ff8081818c24da9e018c8a400ae96bd5 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081818c24da9e018c8a400ae96bd5 49999, fine_ff8081818c24da9e018c8a400ae96bd5 50000, fine_ff8081818c24da9e018c8a400ae96bd5 100000, fine_ff8081818c24da9e018c8a400ae96bd5 100001) =
    (false, true, true, false) := by decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文
第三十条　以非专利产品冒充专利产品、以非专利方法冒充专利方法的，由市专利管理部门责令改正并予以公告，可以处10000元以上50000元以下的罚款。
罚款区间 · 「10000元以上50000元以下的罚款」
-/
def fine_4028abcc61277793016128175b9257ed := inBand 1000000 5000000
theorem rule_4028abcc61277793016128175b9257ed (fen : Nat) :
    fine_4028abcc61277793016128175b9257ed fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128175b9257ed 999999, fine_4028abcc61277793016128175b9257ed 1000000, fine_4028abcc61277793016128175b9257ed 5000000, fine_4028abcc61277793016128175b9257ed 5000001) =
    (false, true, true, false) := by decide

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文
第三十条　经市人大常委会任命的国家机关工作人员凡受党纪、政纪处分的，由提请机关在其处分决定下达后十日内报市人大常委会备案。
期限余量 · 「十日内」
-/
def left_ff80818187c296200188245484285e71 := remaining .day 10
theorem rule_ff80818187c296200188245484285e71 (used : Nat) :
    (∃ r : Int, left_ff80818187c296200188245484285e71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818187c296200188245484285e71 .day 9, left_ff80818187c296200188245484285e71 .day 10, left_ff80818187c296200188245484285e71 .day 11, left_ff80818187c296200188245484285e71 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文
第十五条　主管企业负担监督管理工作的部门应当设立企业负担监督举报电话、信箱，并为投诉人、举报人保密。任何单位和个人均有权对增加企业负担的行为进行投诉、举报。
接到投诉、举报后，主管企业负担监督管理工作的部门应当在五个工作日内作出受理或者不予受理的决定。不予受理的应当书面答复并说明理由；决定受理的，应当自受理之日起十五个工作日内作出处理决定，并书面答复投诉人、举报人。有特殊原因需要延长时限的，延长时间不得超过五个工作日。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_4028abcc6127779301612892db30497b := remaining .workday 15
theorem rule_4028abcc6127779301612892db30497b (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612892db30497b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc6127779301612892db30497b .workday 14, left_4028abcc6127779301612892db30497b .workday 15, left_4028abcc6127779301612892db30497b .workday 16, left_4028abcc6127779301612892db30497b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文
第二十五条　违反本条例规定，未经批准在伊通河城区段管理范围内从事爆破、考古发掘等活动的，责令其停止违法行为、采取补救措施，并处以五百元以上五千元以下罚款，造成损失的，责令其赔偿损失。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff80818187c29b50018829a330f12b4f := inBand 50000 500000
theorem rule_ff80818187c29b50018829a330f12b4f (fen : Nat) :
    fine_ff80818187c29b50018829a330f12b4f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80818187c29b50018829a330f12b4f 49999, fine_ff80818187c29b50018829a330f12b4f 50000, fine_ff80818187c29b50018829a330f12b4f 500000, fine_ff80818187c29b50018829a330f12b4f 500001) =
    (false, true, true, false) := by decide

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文
第十六条　单位名称、地址和职工姓名等基础信息发生变更的，单位应当自变更之日起三十日内向市住房公积金管理中心申请办理变更登记。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff808181927f0e7b01941090209147d3 := remaining .day 30
theorem rule_ff808181927f0e7b01941090209147d3 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01941090209147d3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b01941090209147d3 .day 29, left_ff808181927f0e7b01941090209147d3 .day 30, left_ff808181927f0e7b01941090209147d3 .day 31, left_ff808181927f0e7b01941090209147d3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文
第四十条　城市供水企业与用户应当按照城市供水主管部门统一制定的合同文本签订供用水合同，明确供用水双方的权利和义务。
需要使用城市公共供水的，由用水单位或者个人在设计前向城市公共供水企业提出用水申请。城市公共供水企业应当自接到用水申请之日起三日内确定用水类别、水量，并通知申请人办理相关手续。工程竣工后，经城市公共供水企业查验符合有关规定后，给予供水。
期限余量 · 「自接到用水申请之日起三日内」
-/
def left_ff8081817e5817ac017e756091d82678 := remaining .day 3
theorem rule_ff8081817e5817ac017e756091d82678 (used : Nat) :
    (∃ r : Int, left_ff8081817e5817ac017e756091d82678 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817e5817ac017e756091d82678 .day 2, left_ff8081817e5817ac017e756091d82678 .day 3, left_ff8081817e5817ac017e756091d82678 .day 4, left_ff8081817e5817ac017e756091d82678 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文
第四十三条　市、县（市）区人民政府有关部门、行业协会、商会应当公布联系方式，依法受理中小企业的投诉、举报，并在收到投诉、举报之日起二十个工作日内予以调查处理，并进行书面答复。
期限余量 · 「二十个工作日内」
-/
def left_ff808181927f1276019666a630757c52 := remaining .workday 20
theorem rule_ff808181927f1276019666a630757c52 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019666a630757c52 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181927f1276019666a630757c52 .workday 19, left_ff808181927f1276019666a630757c52 .workday 20, left_ff808181927f1276019666a630757c52 .workday 21, left_ff808181927f1276019666a630757c52 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文
第三十五条　经公共交通经营者同意，在公共交通工具、场站范围内举办或者实施可能引发客流规模聚集、影响公共交通运营治安管理秩序的活动或者行为，公共交通经营者未采取处置措施，严重威胁人身、财产安全或者公共安全的，由公安机关对单位处五千元以上一万元以下罚款，对负有责任的领导人员和直接责任人员处一千元以上五千元以下罚款；造成人身伤害、财产损失的，对单位处一万元以上五万元以下罚款，对负有责任的领导人员和直接责任人员处五千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f1276019666afb4227d8a := inBand 1000000 5000000
theorem rule_ff808181927f1276019666afb4227d8a (fen : Nat) :
    fine_ff808181927f1276019666afb4227d8a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f1276019666afb4227d8a 999999, fine_ff808181927f1276019666afb4227d8a 1000000, fine_ff808181927f1276019666afb4227d8a 5000000, fine_ff808181927f1276019666afb4227d8a 5000001) =
    (false, true, true, false) := by decide

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文
第十八条　养犬证、电子犬牌丢失或者损毁的，养犬人应当自丢失或者损毁之日起十五日内，到养犬登记办理点申请补办，补办费用由养犬人承担。
期限余量 · 「自丢失或者损毁之日起十五日内」
-/
def left_ff8081817ac3a6dc017ac6c0fb250cca := remaining .day 15
theorem rule_ff8081817ac3a6dc017ac6c0fb250cca (used : Nat) :
    (∃ r : Int, left_ff8081817ac3a6dc017ac6c0fb250cca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817ac3a6dc017ac6c0fb250cca .day 14, left_ff8081817ac3a6dc017ac6c0fb250cca .day 15, left_ff8081817ac3a6dc017ac6c0fb250cca .day 16, left_ff8081817ac3a6dc017ac6c0fb250cca .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文
第三十七条　养老机构的设立应当符合国家有关规定，依法办理登记、备案等相关手续。
县（市）区民政部门对已经备案的养老机构，应当自备案之日起二十个工作日内进行现场检查，并核实备案信息；对未备案的养老机构，所在地的县（市）区民政部门应当自发现其收住老年人之日起二十个工作日内进行现场检查，并督促及时备案。
期限余量 · 「自发现其收住老年人之日起二十个工作日内」
-/
def left_ff8081818e750aac018ef46e32d22e46 := remaining .workday 20
theorem rule_ff8081818e750aac018ef46e32d22e46 (used : Nat) :
    (∃ r : Int, left_ff8081818e750aac018ef46e32d22e46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818e750aac018ef46e32d22e46 .workday 19, left_ff8081818e750aac018ef46e32d22e46 .workday 20, left_ff8081818e750aac018ef46e32d22e46 .workday 21, left_ff8081818e750aac018ef46e32d22e46 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文
第四十一条　违反本条例第十七条规定的，由农业机械管理部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081817e5815dc017e755b68e25f63 := inBand 500000 1000000
theorem rule_ff8081817e5815dc017e755b68e25f63 (fen : Nat) :
    fine_ff8081817e5815dc017e755b68e25f63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081817e5815dc017e755b68e25f63 499999, fine_ff8081817e5815dc017e755b68e25f63 500000, fine_ff8081817e5815dc017e755b68e25f63 1000000, fine_ff8081817e5815dc017e755b68e25f63 1000001) =
    (false, true, true, false) := by decide

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文
第三十条　供水单位违反本条例规定，有下列行为之一的，由县（市）区人民政府水行政主管部门责令限期改正；逾期未改正的，可以处五千元以上三万元以下罚款：
（一）擅自停业、歇业和改变工程用途的；
（二）供水设施发生故障未及时组织抢修的；
（三）发生水质污染和重大突发供水事件未及时上报的；
（四）使用不符合标准的水处理设施设备、输配水管材、饮用水处理材料和化学药剂等。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181927f1276019666957c357ace := inBand 500000 3000000
theorem rule_ff808181927f1276019666957c357ace (fen : Nat) :
    fine_ff808181927f1276019666957c357ace fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181927f1276019666957c357ace 499999, fine_ff808181927f1276019666957c357ace 500000, fine_ff808181927f1276019666957c357ace 3000000, fine_ff808181927f1276019666957c357ace 3000001) =
    (false, true, true, false) := by decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文
第五十二条　违反本条例规定，违规搭建生产生活用房和畜禽养殖棚圈的，由乡（镇）人民政府责令限期拆除，逾期不拆除的，依法强制拆除，所需费用由违法者承担，并处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def fine_ff8081817e581772017e7557f9067983 := inBand 50000 300000
theorem rule_ff8081817e581772017e7557f9067983 (fen : Nat) :
    fine_ff8081817e581772017e7557f9067983 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081817e581772017e7557f9067983 49999, fine_ff8081817e581772017e7557f9067983 50000, fine_ff8081817e581772017e7557f9067983 300000, fine_ff8081817e581772017e7557f9067983 300001) =
    (false, true, true, false) := by decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文
第四十条　常务委员会通过的法规，应当在常务委员会会议闭会后10日内，向省人大常委会报请批准。
期限余量 · 「10日内」
-/
def left_4028abcc612777930161287473b5325c := remaining .day 10
theorem rule_4028abcc612777930161287473b5325c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287473b5325c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161287473b5325c .day 9, left_4028abcc612777930161287473b5325c .day 10, left_4028abcc612777930161287473b5325c .day 11, left_4028abcc612777930161287473b5325c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文
第三十二条　违反本条例规定，动物诊疗机构违法违规使用兽药的，没收违法所得和兽药，并处以一万元以上五万元以下罚款。造成不良后果的，负责赔偿当事人的全部经济损失，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817e5817ac017e755465c62550 := inBand 1000000 5000000
theorem rule_ff8081817e5817ac017e755465c62550 (fen : Nat) :
    fine_ff8081817e5817ac017e755465c62550 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e5817ac017e755465c62550 999999, fine_ff8081817e5817ac017e755465c62550 1000000, fine_ff8081817e5817ac017e755465c62550 5000000, fine_ff8081817e5817ac017e755465c62550 5000001) =
    (false, true, true, false) := by decide

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文
第二十三条　违反本条例第十八条第一款规定，医疗卫生机构和医疗废物集中处置单位未及时收集、运送医疗废物的，由卫生健康主管部门或者生态环境主管部门按照各自的职责责令限期改正，给予警告；逾期不改正的，处两千元以上五千元以下罚款。
罚款区间 · 「两千元以上五千元以下罚款」
-/
def fine_ff8081819cf9f396019d89a339ea5078 := inBand 200000 500000
theorem rule_ff8081819cf9f396019d89a339ea5078 (fen : Nat) :
    fine_ff8081819cf9f396019d89a339ea5078 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819cf9f396019d89a339ea5078 199999, fine_ff8081819cf9f396019d89a339ea5078 200000, fine_ff8081819cf9f396019d89a339ea5078 500000, fine_ff8081819cf9f396019d89a339ea5078 500001) =
    (false, true, true, false) := by decide

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文
第十七条　尚未列入保护对象名录，市、县（市）区人民政府初步确认具有保护价值的，应当确定为预先保护对象，并自确定之日起十个工作日内向所有权人、使用人发出预先保护通知，书面告知其应当采取的保护措施。
被确定为预先保护对象的，由保护对象主管部门在预先保护通知发出之日起六个月内按照规定开展认定工作。预先保护对象超过六个月未被认定为保护对象的，预先保护失效。因预先保护对有关单位或者个人的合法权益造成损失的，市、县（市）区人民政府应当给予补偿。
期限余量 · 「自确定之日起十个工作日内」
-/
def left_ff808181927f0e7b01941098681647e2 := remaining .workday 10
theorem rule_ff808181927f0e7b01941098681647e2 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01941098681647e2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f0e7b01941098681647e2 .workday 9, left_ff808181927f0e7b01941098681647e2 .workday 10, left_ff808181927f0e7b01941098681647e2 .workday 11, left_ff808181927f0e7b01941098681647e2 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文
第二十三条　违反本条例规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818181a938250181b2809b1b5f13 := inBand 100000 1000000
theorem rule_ff80818181a938250181b2809b1b5f13 (fen : Nat) :
    fine_ff80818181a938250181b2809b1b5f13 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818181a938250181b2809b1b5f13 99999, fine_ff80818181a938250181b2809b1b5f13 100000, fine_ff80818181a938250181b2809b1b5f13 1000000, fine_ff80818181a938250181b2809b1b5f13 1000001) =
    (false, true, true, false) := by decide

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文
第二十四条　被征收人或者房屋征收部门对评估结果有异议的，应当自收到评估报告之日起十日内，向房地产价格评估机构申请复核评估。对复核结果有异议的，应当自收到复核评估结果十日内，向房地产价格评估专家委员会申请鉴定。
房地产价格评估机构或者专家委员会应当自收到申请之日起十日内完成复核或者鉴定工作。对经复核改变原评估结果或者经鉴定存在技术问题的，房地产价格评估机构应当在十日内重新出具评估报告。被征收人对补偿仍有异议的，按照本条例第三十三条规定处理。
市住房保障和房屋管理部门应当组织成立评估专家委员会，并予以公示。评估专家委员会由房地产估价师、资产评估师以及价格、房地产、土地、城市规划、法律、会计等方面的专家组成。
期限余量 · 「自收到申请之日起十日内」
-/
def left_ff8081817e5817ac017e710108987fb3 := remaining .day 10
theorem rule_ff8081817e5817ac017e710108987fb3 (used : Nat) :
    (∃ r : Int, left_ff8081817e5817ac017e710108987fb3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817e5817ac017e710108987fb3 .day 9, left_ff8081817e5817ac017e710108987fb3 .day 10, left_ff8081817e5817ac017e710108987fb3 .day 11, left_ff8081817e5817ac017e710108987fb3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文
第十五条　违反本条例，未依法进行地震安全性评价的，或者未按照地震安全性评价报告确定的抗震设防要求进行抗震设防的，由市、县（市）、双阳区、九台区建设主管部门责令限期改正，逾期不改正的，处三万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def fine_ff80818189b5c3300189bf5901d11cb7 := inBand 3000000 30000000
theorem rule_ff80818189b5c3300189bf5901d11cb7 (fen : Nat) :
    fine_ff80818189b5c3300189bf5901d11cb7 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff80818189b5c3300189bf5901d11cb7 2999999, fine_ff80818189b5c3300189bf5901d11cb7 3000000, fine_ff80818189b5c3300189bf5901d11cb7 30000000, fine_ff80818189b5c3300189bf5901d11cb7 30000001) =
    (false, true, true, false) := by decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文
第八条　城乡规划组织编制机关应当自城乡规划批准之日起三十日内在政府网站或者指定展示场所公布城乡规划的文本以及主要图纸。法律、行政法规规定不得公开的内容除外。
期限余量 · 「自城乡规划批准之日起三十日内」
-/
def left_4028abcc61277793016127f8349038c8 := remaining .day 30
theorem rule_4028abcc61277793016127f8349038c8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f8349038c8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f8349038c8 .day 29, left_4028abcc61277793016127f8349038c8 .day 30, left_4028abcc61277793016127f8349038c8 .day 31, left_4028abcc61277793016127f8349038c8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文
第二十三条　申请从事供热经营的企业，应当向所在地的区城市供热主管部门提出申请。区城市供热主管部门应当自收到申请材料之日起十日内审核完毕。对符合条件的，依法核发供热经营许可证，不符合条件的，书面告知申请人并说明理由。
期限余量 · 「自收到申请材料之日起十日内」
-/
def left_ff8081817e5817ac017e755e12c12643 := remaining .day 10
theorem rule_ff8081817e5817ac017e755e12c12643 (used : Nat) :
    (∃ r : Int, left_ff8081817e5817ac017e755e12c12643 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817e5817ac017e755e12c12643 .day 9, left_ff8081817e5817ac017e755e12c12643 .day 10, left_ff8081817e5817ac017e755e12c12643 .day 11, left_ff8081817e5817ac017e755e12c12643 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文
第四十六条　违反本条例第十八条第二款、第二十七条、第三十条第一款第一项、第四项、第三十一条、第三十三条第四项、第六项和第七项规定，经营企业有下列行为之一的，由交通运输主管部门责令改正；拒不改正的，处一万元以上五万元以下的罚款：
（一）未公开运营线路、停靠站点、运营时间、发车间隔、票价等信息；
（二）未按照规定配备城市公共汽电车车辆或者设置车辆运营服务标识；
（三）运营车辆未参加定期检查或者定期检查不合格继续运营；
（四）运营时甩客、站外上下客、滞站揽客、拒绝持优惠凭证乘客乘车；
（五）运营车辆不能正常行驶时，未安排乘客免费换乘同线路同方向车辆或者后续车辆拒载；
（六）未按照本条例规定配备智能终端或者未将数据实时上传至行业监管平台；
（七）其他未遵守城市公共汽电车运营有关服务标准、规范、要求。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818198a7eafa0198f05fcd425f10 := inBand 1000000 5000000
theorem rule_ff80818198a7eafa0198f05fcd425f10 (fen : Nat) :
    fine_ff80818198a7eafa0198f05fcd425f10 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818198a7eafa0198f05fcd425f10 999999, fine_ff80818198a7eafa0198f05fcd425f10 1000000, fine_ff80818198a7eafa0198f05fcd425f10 5000000, fine_ff80818198a7eafa0198f05fcd425f10 5000001) =
    (false, true, true, false) := by decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文
第十四条　申请从事出租汽车经营的单位和个人，应当向出租汽车管理办公室提出申请，出租汽车管理办公室自接到申请之日起7日内对其资质进行审核，符合本条例第十一条、第十二条规定的，同意取得出租汽车经营权的资格；否则不予同意并说明理由。
期限余量 · 「自接到申请之日起7日内」
-/
def left_4028abcc612777930161288e7f5644d4 := remaining .day 7
theorem rule_4028abcc612777930161288e7f5644d4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288e7f5644d4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161288e7f5644d4 .day 6, left_4028abcc612777930161288e7f5644d4 .day 7, left_4028abcc612777930161288e7f5644d4 .day 8, left_4028abcc612777930161288e7f5644d4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文
第三十二条　违反本条例第三十条第二款规定的，由建设主管部门给予警告，并对单位处一万元以上十万元以下的罚款，对个人处五百元以上五千元以下的罚款；造成损失的，应当依法赔偿。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081817e581772017e7b5f30d427ff := inBand 1000000 10000000
theorem rule_ff8081817e581772017e7b5f30d427ff (fen : Nat) :
    fine_ff8081817e581772017e7b5f30d427ff fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817e581772017e7b5f30d427ff 999999, fine_ff8081817e581772017e7b5f30d427ff 1000000, fine_ff8081817e581772017e7b5f30d427ff 10000000, fine_ff8081817e581772017e7b5f30d427ff 10000001) =
    (false, true, true, false) := by decide

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文
第四十一条　房地产经纪机构及其分支机构应当自取得营业执照之日起三十日内，到住房保障和房屋管理部门备案，并提交下列材料：
（一）房地产经纪机构备案登记表；
（二）营业执照；
（三）经营场所证明；
（四）法定代表人相关信息；
（五）房地产经纪人员执业资格的证明文件及聘任合同；
（六）企业章程及内部管理制度。
住房保障和房屋管理部门应当自受理之日起二十日内核发备案证明。
期限余量 · 「自取得营业执照之日起三十日内」
-/
def left_ff80818198a7ecd40198f059244a01d5 := remaining .day 30
theorem rule_ff80818198a7ecd40198f059244a01d5 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198f059244a01d5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7ecd40198f059244a01d5 .day 29, left_ff80818198a7ecd40198f059244a01d5 .day 30, left_ff80818198a7ecd40198f059244a01d5 .day 31, left_ff80818198a7ecd40198f059244a01d5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文
第三十条　开发企业应当自取得商品房预售许可证之日起十日内将批准预售的房屋全部同时公开预售，不得分期分批或者变相分期分批预售。
期限余量 · 「自取得商品房预售许可证之日起十日内」
-/
def left_ff808181927f1276019666b6059f7e3c := remaining .day 10
theorem rule_ff808181927f1276019666b6059f7e3c (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019666b6059f7e3c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f1276019666b6059f7e3c .day 9, left_ff808181927f1276019666b6059f7e3c .day 10, left_ff808181927f1276019666b6059f7e3c .day 11, left_ff808181927f1276019666b6059f7e3c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文
第三十条　违反本条例十四条第三款规定的，由市房屋安全主管部门处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816e885374016ea0e8794c7020 := inBand 1000000 5000000
theorem rule_ff8080816e885374016ea0e8794c7020 (fen : Nat) :
    fine_ff8080816e885374016ea0e8794c7020 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816e885374016ea0e8794c7020 999999, fine_ff8080816e885374016ea0e8794c7020 1000000, fine_ff8080816e885374016ea0e8794c7020 5000000, fine_ff8080816e885374016ea0e8794c7020 5000001) =
    (false, true, true, false) := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文
第四十五条　违反本条例第三十四条规定，使用带有危险性病虫害的植物进行城市绿化的，由市园林绿化主管部门责令限期除治、赔偿损失，可以由城市管理行政执法部门并处一百元以上二千元以下的罚款。
罚款区间 · 「一百元以上二千元以下的罚款」
-/
def fine_ff8081817e7ac344017e7b4f575503d1 := inBand 10000 200000
theorem rule_ff8081817e7ac344017e7b4f575503d1 (fen : Nat) :
    fine_ff8081817e7ac344017e7b4f575503d1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (fine_ff8081817e7ac344017e7b4f575503d1 9999, fine_ff8081817e7ac344017e7b4f575503d1 10000, fine_ff8081817e7ac344017e7b4f575503d1 200000, fine_ff8081817e7ac344017e7b4f575503d1 200001) =
    (false, true, true, false) := by decide

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文
第三十六条　当事人对行政处罚决定不服的，可以在接到决定书之日起十五日内向作出处罚决定的上一级行政机关申请复议。复议机关应在收到复议申请之日起三十日内作出复议决定。对复议决定仍不服的，可以在收到复议决定书之日起十五日内向人民法院起诉。逾期不申请复议，不起诉、又不履行处罚决定的，由作出处罚决定的部门或复议机关申请人民法院强制执行。
在复议、诉讼期间，不停止行政处罚决定的执行。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612886a0203e30 := remaining .day 30
theorem rule_4028abcc6127779301612886a0203e30 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612886a0203e30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612886a0203e30 .day 29, left_4028abcc6127779301612886a0203e30 .day 30, left_4028abcc6127779301612886a0203e30 .day 31, left_4028abcc6127779301612886a0203e30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文
第四十二条　市、县（市）区人民政府应当按照国家规定开通妇女权益保护服务热线，并保证正常运行，及时受理、移送有关侵害妇女合法权益的投诉、举报。有关部门或者单位接到投诉、举报后，应当依法处置，并在三十日内将处置结果予以反馈。
期限余量 · 「三十日内」
-/
def left_ff8081819b697249019b6e1133d02137 := remaining .day 30
theorem rule_ff8081819b697249019b6e1133d02137 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b6e1133d02137 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019b6e1133d02137 .day 29, left_ff8081819b697249019b6e1133d02137 .day 30, left_ff8081819b697249019b6e1133d02137 .day 31, left_ff8081819b697249019b6e1133d02137 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文
第六十条　违反本条例第十六条、第二十二条规定，生产经营单位未按照规定建立安全生产责任制以及未开展安全生产班组规范化建设的，责令限期改正；逾期未改正的，对生产经营单位的主要负责人处二万元以上五万元以下的罚款，责令生产经营单位停产停业整顿。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8080816e885374016ea0e18e586fc3 := inBand 2000000 5000000
theorem rule_ff8080816e885374016ea0e18e586fc3 (fen : Nat) :
    fine_ff8080816e885374016ea0e18e586fc3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8080816e885374016ea0e18e586fc3 1999999, fine_ff8080816e885374016ea0e18e586fc3 2000000, fine_ff8080816e885374016ea0e18e586fc3 5000000, fine_ff8080816e885374016ea0e18e586fc3 5000001) =
    (false, true, true, false) := by decide

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文
第四十六条　出租汽车经营者及驾驶员有违反本条例规定的行为，在监督检查过程中被发现，或者被乘客投诉的，应当自接到通知之日起三日内接受调查。
期限余量 · 「自接到通知之日起三日内」
-/
def left_ff8081819150415e0191742fbe587702 := remaining .day 3
theorem rule_ff8081819150415e0191742fbe587702 (used : Nat) :
    (∃ r : Int, left_ff8081819150415e0191742fbe587702 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819150415e0191742fbe587702 .day 2, left_ff8081819150415e0191742fbe587702 .day 3, left_ff8081819150415e0191742fbe587702 .day 4, left_ff8081819150415e0191742fbe587702 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文
第四十条　承担清除冰雪责任的单位和个人应当按照规定的时限、标准完成清除冰雪任务。
违反前款规定的，处以二百元以上两千元以下的罚款。
罚款区间 · 「二百元以上两千元以下的罚款」
-/
def fine_ff808181927f1276019666b4445c7e1a := inBand 20000 200000
theorem rule_ff808181927f1276019666b4445c7e1a (fen : Nat) :
    fine_ff808181927f1276019666b4445c7e1a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181927f1276019666b4445c7e1a 19999, fine_ff808181927f1276019666b4445c7e1a 20000, fine_ff808181927f1276019666b4445c7e1a 200000, fine_ff808181927f1276019666b4445c7e1a 200001) =
    (false, true, true, false) := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文
第七十六条　违反本条例规定，污水处理设施维护运营单位擅自停运污水处理设施，未按照规定事先报告或者采取应急处理措施的，由市政设施主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处以十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081817e00906b017e051de6b70bb3 := inBand 10000000 50000000
theorem rule_ff8081817e00906b017e051de6b70bb3 (fen : Nat) :
    fine_ff8081817e00906b017e051de6b70bb3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081817e00906b017e051de6b70bb3 9999999, fine_ff8081817e00906b017e051de6b70bb3 10000000, fine_ff8081817e00906b017e051de6b70bb3 50000000, fine_ff8081817e00906b017e051de6b70bb3 50000001) =
    (false, true, true, false) := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第三十四条　申请房屋所有权注销登记，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋所有权证书；
（四）证明房屋所有权消灭的材料；
（五）其他必要材料。
经依法登记的房屋存在他项权利时，所有权人申请注销登记的，应当提供他项权利人的书面同意材料。
因房屋拆迁申请注销登记的，拆迁人应当自与被拆迁人签订房屋拆迁补偿协议之日起三十日内，持拆迁许可证和房屋所有权证书申请办理。未办理注销登记的，不得办理商品房预售手续。
期限余量 · 「自与被拆迁人签订房屋拆迁补偿协议之日起三十日内」
-/
def left_ff8080816f21a161016f3bd03c016e2f := remaining .day 30
theorem rule_ff8080816f21a161016f3bd03c016e2f (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f3bd03c016e2f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816f21a161016f3bd03c016e2f .day 29, left_ff8080816f21a161016f3bd03c016e2f .day 30, left_ff8080816f21a161016f3bd03c016e2f .day 31, left_ff8080816f21a161016f3bd03c016e2f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文
第二十九条　违反本条例第十二条第三项规定，在文物保护单位的保护范围内从事取土、挖沙、采石和修筑沟渠等活动的，由文物主管部门责令改正；对文物造成损坏后果严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819b697220019bba3676001fd9 := inBand 5000000 50000000
theorem rule_ff8081819b697220019bba3676001fd9 (fen : Nat) :
    fine_ff8081819b697220019bba3676001fd9 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819b697220019bba3676001fd9 4999999, fine_ff8081819b697220019bba3676001fd9 5000000, fine_ff8081819b697220019bba3676001fd9 50000000, fine_ff8081819b697220019bba3676001fd9 50000001) =
    (false, true, true, false) := by decide

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文
第五十二条　违反本条例第四十七条第一款规定，未取得旅行社业务经营许可的单位和个人，从事旅行社经营业务的，由旅游主管部门责令改正，没收违法所得，并处一万元以上十万元以下罚款;违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款;对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818187c29b1401882468a2e275c0 := inBand 1000000 10000000
theorem rule_ff80818187c29b1401882468a2e275c0 (fen : Nat) :
    fine_ff80818187c29b1401882468a2e275c0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818187c29b1401882468a2e275c0 999999, fine_ff80818187c29b1401882468a2e275c0 1000000, fine_ff80818187c29b1401882468a2e275c0 10000000, fine_ff80818187c29b1401882468a2e275c0 10000001) =
    (false, true, true, false) := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第四十九条　违反本条例第二十九条规定，藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品的，由畜牧兽医主管部门责令改正，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff80818187c29b5001882470fd11038c := inBand 300000 3000000
theorem rule_ff80818187c29b5001882470fd11038c (fen : Nat) :
    fine_ff80818187c29b5001882470fd11038c fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80818187c29b5001882470fd11038c 299999, fine_ff80818187c29b5001882470fd11038c 300000, fine_ff80818187c29b5001882470fd11038c 3000000, fine_ff80818187c29b5001882470fd11038c 3000001) =
    (false, true, true, false) := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第十八条　开办经营性停车场的，应当依法办理市场主体登记，并在投入使用五日前向市或者双阳区、九台区建设主管部门备案，提交下列材料：
（一）营业执照；
（二）土地权属证明或者受托管理收费道路停车泊位的相关手续；
（三）委托经营的提供委托经营协议；
（四）停车泊位类型、数量，停车场的平面示意图和方位图；
（五）符合规定的停车场设备清单。
有机械式停车设备的经营者除提供第一款规定的材料外，还应当提供特种设备使用登记证书。
备案事项发生变更的，应当自变更之日起十五日内补充备案。
停车场终止营业的，其经营者应当自终止营业之日起十五日内，向市或者双阳区、九台区建设主管部门备案。
非经营性停车场管理单位，应当在停车场投入使用之日起十五日内向市或者双阳区、九台区建设主管部门报送停车泊位类型、数量，停车场的平面示意图和方位图，符合规定的停车场设备清单。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff80818187c29b500188280fc3131a70 := remaining .day 15
theorem rule_ff80818187c29b500188280fc3131a70 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b500188280fc3131a70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818187c29b500188280fc3131a70 .day 14, left_ff80818187c29b500188280fc3131a70 .day 15, left_ff80818187c29b500188280fc3131a70 .day 16, left_ff80818187c29b500188280fc3131a70 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文
第三十八条　有下列行为之一的，由档案行政管理部门或者有关主管部门依照下列规定予以处罚；由有关主管部门对直接负责的主管人员或者其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任。
（一）违反本条例第十四条、第十五条、第十六条、第十七条、第十八条、第十九条、第二十条、第二十七条、第三十条、第三十二条、第三十三条、第三十七条规定之一的，责令限期改正；逾期未改正的，由有关主管部门对直接负责的主管人员或者其他直接责任人员给予行政处分；
（二）违反本条例第二十八条、第二十九条、第三十一条第一款规定之一的，责令限期改正；逾期未改正的，由有关主管部门给予行政处分；构成犯罪的，依法追究刑事责任；
（三）在利用档案馆的档案中，违反本条例第三十五条规定的，给予警告，并对责任单位处以1000元以上30000元以下罚款，对直接主管人员和其他直接责任人员处以200元以上1000元以下的罚款；造成损失的，责令赔偿损失；
（四）违反本条例第三十六条第一款规定的，由海关予以没收，并对责任单位处以2000元以上10000元以下罚款。并将没收的档案或者其复印件移交档案行政管理部门；构成犯罪的，依法追究刑事责任；
（五）违反本条例第三十六条第二款规定的，给予警告，没收违法所得，并对责任单位处以500元以上10000元以下罚款。
罚款区间 · 「1000元以上30000元以下罚款」
-/
def fine_ff8081818e750aac018ef43eed1b2c32 := inBand 100000 3000000
theorem rule_ff8081818e750aac018ef43eed1b2c32 (fen : Nat) :
    fine_ff8081818e750aac018ef43eed1b2c32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_ff8081818e750aac018ef43eed1b2c32 99999, fine_ff8081818e750aac018ef43eed1b2c32 100000, fine_ff8081818e750aac018ef43eed1b2c32 3000000, fine_ff8081818e750aac018ef43eed1b2c32 3000001) =
    (false, true, true, false) := by decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文
第四十五条　违反本条例第二十条第二款规定的，由林业行政主管部门责令其限期除治、赔偿损失，并处以100元以上2000元以下的罚款。
罚款区间 · 「100元以上2000元以下的罚款」
-/
def fine_ff808181927f0e7b019666b2e8d34b72 := inBand 10000 200000
theorem rule_ff808181927f0e7b019666b2e8d34b72 (fen : Nat) :
    fine_ff808181927f0e7b019666b2e8d34b72 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (fine_ff808181927f0e7b019666b2e8d34b72 9999, fine_ff808181927f0e7b019666b2e8d34b72 10000, fine_ff808181927f0e7b019666b2e8d34b72 200000, fine_ff808181927f0e7b019666b2e8d34b72 200001) =
    (false, true, true, false) := by decide

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文
第五十三条　违反本条例规定，有下列行为之一的，由气象主管机构或者其他有关部门，按照职责权限责令停止违法行为，并处五万元以上十万元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担赔偿责任：
（一）雷电防护装置未经设计审核或者设计审核不合格施工的，未经竣工验收或者竣工验收不合格交付使用的；
（二）在雷电防护装置检测中弄虚作假的；
（三）无资质或者超越资质许可范围，进行雷电防护装置检测的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819cf9f396019d899c7c4b4fc1 := inBand 5000000 10000000
theorem rule_ff8081819cf9f396019d899c7c4b4fc1 (fen : Nat) :
    fine_ff8081819cf9f396019d899c7c4b4fc1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819cf9f396019d899c7c4b4fc1 4999999, fine_ff8081819cf9f396019d899c7c4b4fc1 5000000, fine_ff8081819cf9f396019d899c7c4b4fc1 10000000, fine_ff8081819cf9f396019d899c7c4b4fc1 10000001) =
    (false, true, true, false) := by decide

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文
第二十八条　违反本条例规定，水土保持设施未经验收或者验收不合格将生产建设项目投产使用的，由市、县（市）、双阳区、九台区人民政府水土保持主管部门责令停止生产或者使用，直至验收合格，并处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_4028abcc6127779301612873cc1531bf := inBand 5000000 50000000
theorem rule_4028abcc6127779301612873cc1531bf (fen : Nat) :
    fine_4028abcc6127779301612873cc1531bf fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_4028abcc6127779301612873cc1531bf 4999999, fine_4028abcc6127779301612873cc1531bf 5000000, fine_4028abcc6127779301612873cc1531bf 50000000, fine_4028abcc6127779301612873cc1531bf 50000001) =
    (false, true, true, false) := by decide

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文
第三十九条　违反本条例第三十三条规定，不报送年度取水情况的，由水行政主管部门处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80818187c296200188298650b17fa1 := inBand 500000 2000000
theorem rule_ff80818187c296200188298650b17fa1 (fen : Nat) :
    fine_ff80818187c296200188298650b17fa1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80818187c296200188298650b17fa1 499999, fine_ff80818187c296200188298650b17fa1 500000, fine_ff80818187c296200188298650b17fa1 2000000, fine_ff80818187c296200188298650b17fa1 2000001) =
    (false, true, true, false) := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文
第三十七条　破坏或者擅自改变永久基本农田标志的，由县级以上人民政府自然资源主管部门或者其授权的农业、蔬菜行政主管部门责令恢复原状，可以并处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def fine_ff808181927f1276019666b4fd997e2b := inBand 20000 50000
theorem rule_ff808181927f1276019666b4fd997e2b (fen : Nat) :
    fine_ff808181927f1276019666b4fd997e2b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808181927f1276019666b4fd997e2b 19999, fine_ff808181927f1276019666b4fd997e2b 20000, fine_ff808181927f1276019666b4fd997e2b 50000, fine_ff808181927f1276019666b4fd997e2b 50001) =
    (false, true, true, false) := by decide

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文
第十一条　违反本条例第七条规定的，由公安部门责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127f7f9f63887 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127f7f9f63887 (fen : Nat) :
    fine_4028abcc61277793016127f7f9f63887 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127f7f9f63887 999999, fine_4028abcc61277793016127f7f9f63887 1000000, fine_4028abcc61277793016127f7f9f63887 5000000, fine_4028abcc61277793016127f7f9f63887 5000001) =
    (false, true, true, false) := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第四十九条　燃气用户有权就燃气收费、服务等事项向燃气经营企业进行查询，燃气经营企业应当自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向价格部门、燃气主管部门以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十五个工作日内予以处理。
期限余量 · 「自收到投诉之日起十五个工作日内」
-/
def left_ff8081819b697249019bba36480e27fe := remaining .workday 15
theorem rule_ff8081819b697249019bba36480e27fe (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bba36480e27fe .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819b697249019bba36480e27fe .workday 14, left_ff8081819b697249019bba36480e27fe .workday 15, left_ff8081819b697249019bba36480e27fe .workday 16, left_ff8081819b697249019bba36480e27fe .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文
第五十一条　违反本条例第二十五条第一、三、四项规定，生活垃圾分类投放管理责任人，有下列行为之一的，由市、县（市）区城市管理主管部门责令限期改正；逾期不改正的，处以一千元以上一万元以下的罚款：
（一）未建立生活垃圾分类投放管理制度的；
（二）未按照规定设置生活垃圾分类收集容器并保持其完好和整洁美观；出现破旧、污损或者丢失的，未及时维修、更换、清洗或者补设的；
（三）未明确不同种类生活垃圾的投放时间、地点，分类暂存生活垃圾的。
违反本条例第二十五条第五项规定，生活垃圾分类投放管理责任人未将分类投放的生活垃圾分类收集、分类运输，或者未交由政府通过招投标方式依法确定的服务企业上门分类收集、运输的，由市、县（市）区城市管理主管部门责令限期改正，并处以五千元以上五万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_2c90e5b96c128b4c016c6a96f8da04dc := inBand 100000 1000000
theorem rule_2c90e5b96c128b4c016c6a96f8da04dc (fen : Nat) :
    fine_2c90e5b96c128b4c016c6a96f8da04dc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016c6a96f8da04dc 99999, fine_2c90e5b96c128b4c016c6a96f8da04dc 100000, fine_2c90e5b96c128b4c016c6a96f8da04dc 1000000, fine_2c90e5b96c128b4c016c6a96f8da04dc 1000001) =
    (false, true, true, false) := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第十九条　电梯使用管理单位应当履行下列管理职责：
（一）在电梯使用前或者投入使用后三十日内应当向电梯所在地特种设备监管部门办理电梯使用登记。电梯使用管理单位变更的，应当自变更之日起三十日内办理变更登记，并将电梯安全技术档案完整移交接管单位；
（二）健全电梯事故风险防范、应急救援等安全管理制度和电梯安全技术档案；
（三）按照有关规定设置安全管理机构或者配备专职、兼职的电梯安全管理人员；
（四）在电梯的显著位置张贴有效的电梯使用标志、安全注意事项、警示标志、应急救援电话等，其中自动扶梯、自动人行道的紧急制停按钮应当以明示方式告知；
（五）确保电梯紧急报警装置有效使用，电梯值班人员在电梯运行期间在岗；
（六）委托具有相应许可的制造、安装、改造、修理单位按照规定对电梯进行维护保养和定期检查，并作出记录；
（七）协助做好电梯的更新、改造、修理、检验和安全评估工作，及时落实维护保养单位发出的书面停止电梯运行通知和整改建议；
（八）对电梯使用情况进行日常检查，发现不安全乘坐电梯行为的，及时制止；
（九）规范使用电梯钥匙和机房钥匙，除具有特种设备（电梯）作业人员证的人员外，其他人员不得使用电梯钥匙和机房钥匙；
（十）对运载建筑材料、建筑垃圾等可能影响电梯使用安全的，采取安全防护技术措施或者安排人员进行现场管理；
（十一）对电梯轿厢进行装修可能影响电梯使用安全的，应当在电梯制造单位的指导下进行，装修完成后，应当通知电梯制造单位进行测试，经测试符合国家相关安全技术规范后，方可投入使用；
（十二）电梯发生故障或者存在事故隐患的，立即停止使用，在电梯口的显著位置设置停用标志和围挡，并及时通知电梯维护保养单位检修；
（十三）发生乘客被困故障时，立即赶赴现场，采取措施对被困乘客进行抚慰，并组织实施救援，不具备应急救援条件时，立即通知电梯维护保养单位或者报告应急救援机构赶赴现场实施救援；
（十四）电梯发生事故时，应当组织排险、救援，保护事故现场，并于一小时内报告电梯所在地的特种设备监管部门及有关部门；
（十五）遵守法律、法规以及国家安全技术规范有关电梯安全使用的其他规定。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081818c24e05b018c8a454f680a78 := remaining .day 30
theorem rule_ff8081818c24e05b018c8a454f680a78 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c8a454f680a78 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24e05b018c8a454f680a78 .day 29, left_ff8081818c24e05b018c8a454f680a78 .day 30, left_ff8081818c24e05b018c8a454f680a78 .day 31, left_ff8081818c24e05b018c8a454f680a78 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文
第四十六条　违反本条例规定，非法安装急救车辆警报器、标志灯具的，由公安机关交通管理部门强制拆除，予以收缴，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff808181927f0e7b019666aae09c4a5d := inBand 20000 200000
theorem rule_ff808181927f0e7b019666aae09c4a5d (fen : Nat) :
    fine_ff808181927f0e7b019666aae09c4a5d fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181927f0e7b019666aae09c4a5d 19999, fine_ff808181927f0e7b019666aae09c4a5d 20000, fine_ff808181927f0e7b019666aae09c4a5d 200000, fine_ff808181927f0e7b019666aae09c4a5d 200001) =
    (false, true, true, false) := by decide

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文
第十五条　最终审定获奖的社会科学优秀成果及其作者，由评审委员会在《长春日报》等媒体上发布公告，告知有关人员可以查询。自公告发布之日起10日内为审核异议期，如在该期限内无异议，则获奖结果报市人民政府批准后生效；如果有异议可以向评审委员会提出，由评审委员会提出处理意见，报市人民政府批准。
期限余量 · 「自公告发布之日起10日内」
-/
def left_4028abcc6127779301612887a9403f02 := remaining .day 10
theorem rule_4028abcc6127779301612887a9403f02 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612887a9403f02 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612887a9403f02 .day 9, left_4028abcc6127779301612887a9403f02 .day 10, left_4028abcc6127779301612887a9403f02 .day 11, left_4028abcc6127779301612887a9403f02 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文
第三十八条　违反本条例规定，不符合国家规定条件的医疗机构，擅自从事精神障碍诊断、治疗的，由卫生计生部门责令停止相关诊疗活动，给予警告，并处五千元以上一万元以下罚款，有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员依法给予或者责令给予降低岗位等级或者撤职、开除的处分；对有关医务人员，吊销其执业证书。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127ec75392c30 := inBand 500000 1000000
theorem rule_4028abcc61277793016127ec75392c30 (fen : Nat) :
    fine_4028abcc61277793016127ec75392c30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127ec75392c30 499999, fine_4028abcc61277793016127ec75392c30 500000, fine_4028abcc61277793016127ec75392c30 1000000, fine_4028abcc61277793016127ec75392c30 1000001) =
    (false, true, true, false) := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文
第二十条　除涉及国家秘密的以外，地方统计调查项目及其统计调查制度，应当自批准之日起十日内按照规定向社会公布。
地方统计调查项目及其统计调查制度未经批准或者虽经批准但是未依法公布的，不得组织实施。
期限余量 · 「自批准之日起十日内」
-/
def left_ff8080816fbc57c10170850120710ca8 := remaining .day 10
theorem rule_ff8080816fbc57c10170850120710ca8 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c10170850120710ca8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816fbc57c10170850120710ca8 .day 9, left_ff8080816fbc57c10170850120710ca8 .day 10, left_ff8080816fbc57c10170850120710ca8 .day 11, left_ff8080816fbc57c10170850120710ca8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第十八条　市、县（市）区人民政府畜牧业主管部门对畜禽屠宰厂（场）生产的肉品，应当依法组织开展质量安全监督抽查检测。
畜禽屠宰厂(场)对抽查检测结果有异议的，自收到检测结果之日起五日内可以依法向组织监督抽查的畜牧业主管部门或者其上级畜牧业主管部门申请复检。
期限余量 · 「自收到检测结果之日起五日内」
-/
def left_2c90e5b96a292396016bbac8087e2cf5 := remaining .day 5
theorem rule_2c90e5b96a292396016bbac8087e2cf5 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016bbac8087e2cf5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_2c90e5b96a292396016bbac8087e2cf5 .day 4, left_2c90e5b96a292396016bbac8087e2cf5 .day 5, left_2c90e5b96a292396016bbac8087e2cf5 .day 6, left_2c90e5b96a292396016bbac8087e2cf5 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文
第十四条　水行政主管部门和城市节约用水主管部门应当于每年十二月三十一日前向计划用水户下达下一年度的用水计划。
对新增计划用水户，应当自受理用水计划申请材料之日起十五个工作日内核定并下达用水计划。
期限余量 · 「自受理用水计划申请材料之日起十五个工作日内」
-/
def left_2c90e5ba617a3f5b0161daca497b0b5d := remaining .workday 15
theorem rule_2c90e5ba617a3f5b0161daca497b0b5d (used : Nat) :
    (∃ r : Int, left_2c90e5ba617a3f5b0161daca497b0b5d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5ba617a3f5b0161daca497b0b5d .workday 14, left_2c90e5ba617a3f5b0161daca497b0b5d .workday 15, left_2c90e5ba617a3f5b0161daca497b0b5d .workday 16, left_2c90e5ba617a3f5b0161daca497b0b5d .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文
第五十五条　违反本条例第三十九条第一款规定，作业单位未制定安全防护方案或者未征得轨道交通运营单位同意的，由市交通运输主管部门给予警告，责令限期改正，并可处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127f69d4036ff := inBand 1000000 3000000
theorem rule_4028abcc61277793016127f69d4036ff (fen : Nat) :
    fine_4028abcc61277793016127f69d4036ff fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127f69d4036ff 999999, fine_4028abcc61277793016127f69d4036ff 1000000, fine_4028abcc61277793016127f69d4036ff 3000000, fine_4028abcc61277793016127f69d4036ff 3000001) =
    (false, true, true, false) := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第二十九条　邮政企业、快递企业应当向社会公布投诉电话，设置监督信箱、电子邮箱，配备专人负责受理投诉，并自受理之日起十日内答复用户。
邮政企业、快递企业与用户发生纠纷时，依照相关法律法规处理。
期限余量 · 「自受理之日起十日内」
-/
def left_ff8080816f3cbb3c016f458cbb0a2722 := remaining .day 10
theorem rule_ff8080816f3cbb3c016f458cbb0a2722 (used : Nat) :
    (∃ r : Int, left_ff8080816f3cbb3c016f458cbb0a2722 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816f3cbb3c016f458cbb0a2722 .day 9, left_ff8080816f3cbb3c016f458cbb0a2722 .day 10, left_ff8080816f3cbb3c016f458cbb0a2722 .day 11, left_ff8080816f3cbb3c016f458cbb0a2722 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文
第四十条　违反本条例第十七条、第十八条规定，未取得特许猎捕证、未按照特许猎捕证规定猎捕、杀害国家重点保护野生动物，或者使用禁用的工具、方法猎捕国家重点保护野生动物的，由野生动物保护主管部门没收猎获物、猎捕工具和违法所得，吊销特许猎捕证，并处以猎获物价值二倍以上十倍以下的罚款；没有猎获物的，并处以一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
未取得狩猎证、未按照狩猎证规定猎捕非国家重点保护野生动物，或者使用禁用的工具、方法猎捕非国家重点保护野生动物的，由野生动物保护主管部门没收猎获物、猎捕工具和违法所得，吊销狩猎证，并处以猎获物价值一倍以上五倍以下的罚款；没有猎获物的，并处以二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808176d5d4d80176d689dce9026b := inBand 1000000 5000000
theorem rule_ff80808176d5d4d80176d689dce9026b (fen : Nat) :
    fine_ff80808176d5d4d80176d689dce9026b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808176d5d4d80176d689dce9026b 999999, fine_ff80808176d5d4d80176d689dce9026b 1000000, fine_ff80808176d5d4d80176d689dce9026b 5000000, fine_ff80808176d5d4d80176d689dce9026b 5000001) =
    (false, true, true, false) := by decide

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文
第十二条　市财政部门应当自市人民代表大会批准预算之日起60日内，将上报省备案的市本级财政预算和批复的市级各部门预算报市人大常委会备案。
期限余量 · 「自市人民代表大会批准预算之日起60日内」
-/
def left_4028abcc6127779301612816ec2c578b := remaining .day 60
theorem rule_4028abcc6127779301612816ec2c578b (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612816ec2c578b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612816ec2c578b .day 59, left_4028abcc6127779301612816ec2c578b .day 60, left_4028abcc6127779301612816ec2c578b .day 61, left_4028abcc6127779301612816ec2c578b .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文
第二十条　家庭暴力告诫书由事件发生地公安派出所自受理家庭暴力报警之日起二日内作出决定并组织实施。
家庭暴力告诫书及相关档案信息，应当录入公安警务信息综合应用平台执法办案信息系统。
期限余量 · 「自受理家庭暴力报警之日起二日内」
-/
def left_ff8081819b697249019bba3715e82820 := remaining .day 2
theorem rule_ff8081819b697249019bba3715e82820 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bba3715e82820 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_ff8081819b697249019bba3715e82820 .day 1, left_ff8081819b697249019bba3715e82820 .day 2, left_ff8081819b697249019bba3715e82820 .day 3, left_ff8081819b697249019bba3715e82820 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第三十一条　违反本条例规定，移动、占用、损毁、涂改保护区、准保护区防护网、界桩、界碑和警示标志以及保护范围隔离防护设施和警示标志的，由水行政部门责令限期恢复原状；逾期不恢复的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081817e581772017e754f370278ba := inBand 100000 500000
theorem rule_ff8081817e581772017e754f370278ba (fen : Nat) :
    fine_ff8081817e581772017e754f370278ba fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817e581772017e754f370278ba 99999, fine_ff8081817e581772017e754f370278ba 100000, fine_ff8081817e581772017e754f370278ba 500000, fine_ff8081817e581772017e754f370278ba 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
