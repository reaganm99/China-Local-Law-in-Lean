import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文
第三十五条　违反本条例规定，擅自设置、移动、涂改或者损毁各类保护标志和纪念标志的，由市规划行政部门责令限期改正；逾期不改正的，对单位处1万元以上5万元以下的罚款，对个人处1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_4028abcc61277793016127f9f8f13abd := inBand 100000 1000000
theorem rule_4028abcc61277793016127f9f8f13abd (fen : Nat) :
    fine_4028abcc61277793016127f9f8f13abd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f9f8f13abd 99999, fine_4028abcc61277793016127f9f8f13abd 100000, fine_4028abcc61277793016127f9f8f13abd 1000000, fine_4028abcc61277793016127f9f8f13abd 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文
第十条　单位录用职工的，应当自录用之日起30日内到管理中心办理缴存登记，并持管理中心的审核文件，到受委托银行办理职工住房公积金账户的设立或者转移手续。
期限余量 · 「自录用之日起30日内」
-/
def left_4028abcc61277793016127f7ace83831 := remaining .day 30
theorem rule_4028abcc61277793016127f7ace83831 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f7ace83831 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f7ace83831 .day 29, left_4028abcc61277793016127f7ace83831 .day 30, left_4028abcc61277793016127f7ace83831 .day 31, left_4028abcc61277793016127f7ace83831 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文
第二十九条　违反本条例第十条规定，未经批准，占用、挖掘公路的，按照管理权限，由交通行政主管部门责令其停止违法行为，并处以3000元以上3万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def fine_4028abcc612777930161285e7e251db1 := inBand 300000 3000000
theorem rule_4028abcc612777930161285e7e251db1 (fen : Nat) :
    fine_4028abcc612777930161285e7e251db1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc612777930161285e7e251db1 299999, fine_4028abcc612777930161285e7e251db1 300000, fine_4028abcc612777930161285e7e251db1 3000000, fine_4028abcc612777930161285e7e251db1 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文
第十四条　市公安机关设立的犬留置所，负责收留弃养犬、无主犬以及被没收的犬。除被没收的犬外，犬自收留之日起十日内可以被认领。超过十日无人认领的，可以由有饲养条件的人领养。无人领养的，可以由公安机关依法处理。
期限余量 · 「自收留之日起十日内」
-/
def left_4028abcc6127779301612810d51e513e := remaining .day 10
theorem rule_4028abcc6127779301612810d51e513e (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612810d51e513e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612810d51e513e .day 9, left_4028abcc6127779301612810d51e513e .day 10, left_4028abcc6127779301612810d51e513e .day 11, left_4028abcc6127779301612810d51e513e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文
第三十六条　违反本条例第十五条、第十七条规定，再生资源回收站（点）和集中分拣、处理场所不符合有关规定的，由再生资源管理机构责令改正，并可处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016127fab8a83b90 := inBand 50000 200000
theorem rule_4028abcc61277793016127fab8a83b90 (fen : Nat) :
    fine_4028abcc61277793016127fab8a83b90 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016127fab8a83b90 49999, fine_4028abcc61277793016127fab8a83b90 50000, fine_4028abcc61277793016127fab8a83b90 200000, fine_4028abcc61277793016127fab8a83b90 200001) =
    (false, true, true, false) := by decide

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文
第二十一条　违反本条例第十六条第一项和第二项规定，构成犯罪的，依法追究刑事责任；尚不够刑事处罚，且防洪法未作规定的，由市或者区、县（市）人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任：
（一）侵占、损毁农田水利设施的；
（二）从事危害农田水利设施安全的爆破、打井、采石、取土等活动的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016128208871622b := inBand 1000000 5000000
theorem rule_4028abcc61277793016128208871622b (fen : Nat) :
    fine_4028abcc61277793016128208871622b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128208871622b 999999, fine_4028abcc61277793016128208871622b 1000000, fine_4028abcc61277793016128208871622b 5000000, fine_4028abcc61277793016128208871622b 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文
第二十六条　双方当事人可以自调解协议书生效之日起十五日内共同向劳动争议仲裁委员会提出仲裁审查申请。
期限余量 · 「自调解协议书生效之日起十五日内」
-/
def left_4028abcc61277793016128232a126534 := remaining .day 15
theorem rule_4028abcc61277793016128232a126534 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128232a126534 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128232a126534 .day 14, left_4028abcc61277793016128232a126534 .day 15, left_4028abcc61277793016128232a126534 .day 16, left_4028abcc61277793016128232a126534 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文
第十三条　经市人民代表大会批准的国民经济和社会发展计划由市人民政府组织实施和执行，市人民代表大会及其常务委员会监督计划的执行。市人民政府对计划执行过程中出现的重要情况和问题，应在10日内向市人民代表大会常务委员会报告。
期限余量 · 「10日内」
-/
def left_4028abcc612777930161285e815a1db5 := remaining .day 10
theorem rule_4028abcc612777930161285e815a1db5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285e815a1db5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161285e815a1db5 .day 9, left_4028abcc612777930161285e815a1db5 .day 10, left_4028abcc612777930161285e815a1db5 .day 11, left_4028abcc612777930161285e815a1db5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文
第十五条　建设工程项目在施工中发现地下文物时，施工单位应当立即停止施工。市文物行政部门应当自接到发现地下文物的报告之日起7日内提出处理意见，通知建设单位或者施工单位。考古发掘发现地下遗迹需要原址保护必须停止该建设工程的，由市文物行政部门报市人民政府批准，并由市人民政府依法提出处理意见。
期限余量 · 「自接到发现地下文物的报告之日起7日内」
-/
def left_4028abcc61277793016127efc7e42f95 := remaining .day 7
theorem rule_4028abcc61277793016127efc7e42f95 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127efc7e42f95 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127efc7e42f95 .day 6, left_4028abcc61277793016127efc7e42f95 .day 7, left_4028abcc61277793016127efc7e42f95 .day 8, left_4028abcc61277793016127efc7e42f95 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文
第五十二条　违反本条例第四十四条第三款规定，地铁运营单位未按照有关规定制定地铁运营突发事件应急处置方案的，由市交通主管部门责令限期改正，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028855b61cc679a0161cc7b41dc007b := inBand 1000000 3000000
theorem rule_4028855b61cc679a0161cc7b41dc007b (fen : Nat) :
    fine_4028855b61cc679a0161cc7b41dc007b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028855b61cc679a0161cc7b41dc007b 999999, fine_4028855b61cc679a0161cc7b41dc007b 1000000, fine_4028855b61cc679a0161cc7b41dc007b 3000000, fine_4028855b61cc679a0161cc7b41dc007b 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文
第十一条　城乡规划批准后十五日内，组织编制机关应当将城乡规划依法予以公布。组织编制机关应当在有关政府网站或者新闻媒体上，公告城乡规划的名称、规划区域范围、规划公布地点等。任何单位和个人可以依法查阅经批准的城乡规划，组织编制机关应当为查阅者提供便利。
期限余量 · 「十五日内」
-/
def left_4028abcc6127779301612810d95f5143 := remaining .day 15
theorem rule_4028abcc6127779301612810d95f5143 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612810d95f5143 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612810d95f5143 .day 14, left_4028abcc6127779301612810d95f5143 .day 15, left_4028abcc6127779301612810d95f5143 .day 16, left_4028abcc6127779301612810d95f5143 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文
第四十七条　违反本条例第十五条规定，在城市饮用水水源保护区内擅自迁移、拆除、损毁保护标识的，由城市管理综合行政执法部门责令限期改正，并处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8080816fbc57c101708b04cba21d8c := inBand 500000 2000000
theorem rule_ff8080816fbc57c101708b04cba21d8c (fen : Nat) :
    fine_ff8080816fbc57c101708b04cba21d8c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8080816fbc57c101708b04cba21d8c 499999, fine_ff8080816fbc57c101708b04cba21d8c 500000, fine_ff8080816fbc57c101708b04cba21d8c 2000000, fine_ff8080816fbc57c101708b04cba21d8c 2000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文
第四十七条　违反本条例规定，公共汽车客运驾驶员、乘务员有下列行为之一的，由市或者区、县（市）公共交通管理机构责令改正，并处五十元以上三百元以下罚款：
（一）未按照规定线路行驶，私自改道或者越站行驶的；
（二）其他违反运营服务有关规定的行为。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def fine_4028abcc612777930161282091f96234 := inBand 5000 30000
theorem rule_4028abcc612777930161282091f96234 (fen : Nat) :
    fine_4028abcc612777930161282091f96234 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (fine_4028abcc612777930161282091f96234 4999, fine_4028abcc612777930161282091f96234 5000, fine_4028abcc612777930161282091f96234 30000, fine_4028abcc612777930161282091f96234 30001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文
第五十四条　违反本条例第十六条规定，在道路和公共场地借助护栏、电杆悬挂物品的，由行政执法部门责令改正，并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819ff54a6401a094e4af1675dd := inBand 10000 100000
theorem rule_ff8081819ff54a6401a094e4af1675dd (fen : Nat) :
    fine_ff8081819ff54a6401a094e4af1675dd fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a094e4af1675dd 9999, fine_ff8081819ff54a6401a094e4af1675dd 10000, fine_ff8081819ff54a6401a094e4af1675dd 100000, fine_ff8081819ff54a6401a094e4af1675dd 100001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文
第三十六条　违反本条例第十六条规定，建设工程竣工验收后，建设单位未按照规定移交建设工程档案的，由市或者区、县（市）建设主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081817e008eb5017e2ecdc29a7bcf := inBand 1000000 10000000
theorem rule_ff8081817e008eb5017e2ecdc29a7bcf (fen : Nat) :
    fine_ff8081817e008eb5017e2ecdc29a7bcf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817e008eb5017e2ecdc29a7bcf 999999, fine_ff8081817e008eb5017e2ecdc29a7bcf 1000000, fine_ff8081817e008eb5017e2ecdc29a7bcf 10000000, fine_ff8081817e008eb5017e2ecdc29a7bcf 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文
第九条　当事人应当自房屋租赁合同签订之日起30日内，持下列材料到城市房屋租赁行政主管部门办理登记备案手续：（一）房屋租赁合同；（二）房屋所有权证明；（三）当事人合法有效证件。转租房屋的，还须提供原出租人的书面同意材料。出租共有房屋的，还须提交共有人同意出租的书面证明。当事人应当对其提交材料的真实性负责。
期限余量 · 「自房屋租赁合同签订之日起30日内」
-/
def left_4028abcc61277793016127f9025239aa := remaining .day 30
theorem rule_4028abcc61277793016127f9025239aa (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f9025239aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f9025239aa .day 29, left_4028abcc61277793016127f9025239aa .day 30, left_4028abcc61277793016127f9025239aa .day 31, left_4028abcc61277793016127f9025239aa .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文
第十七条　市城市建设管理部门对符合条件的排水户，应当自受理其申请之日起7个工作日内，颁发《排水许可证》。《排水许可证》的有效期为5年。因工程施工或者其他原因需要向城市排水设施临时排水的，《排水许可证》的有效期，由市城市建设管理部门根据排水状况具体确定，但最长不得超过施工期限。
期限余量 · 「自受理其申请之日起7个工作日内」
-/
def left_4028abcc61277793016128070b0248cd := remaining .workday 7
theorem rule_4028abcc61277793016128070b0248cd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128070b0248cd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016128070b0248cd .workday 6, left_4028abcc61277793016128070b0248cd .workday 7, left_4028abcc61277793016128070b0248cd .workday 8, left_4028abcc61277793016128070b0248cd .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文
第二十三条　开办经营性停车场，经营者应当依法办理工商、税务登记手续，并在取得证照之日起十日内向公安机关交通管理部门备案。
经营性停车场变更登记事项或者注销登记的，经营者应当自变更登记事项或者注销登记之日起十日内向社会公告，并到公安机关交通管理部门备案。
任何单位和个人不得无照从事经营性停车场活动。
期限余量 · 「自变更登记事项或者注销登记之日起十日内」
-/
def left_2c90e5b96a292396016a8c58442608cf := remaining .day 10
theorem rule_2c90e5b96a292396016a8c58442608cf (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016a8c58442608cf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5b96a292396016a8c58442608cf .day 9, left_2c90e5b96a292396016a8c58442608cf .day 10, left_2c90e5b96a292396016a8c58442608cf .day 11, left_2c90e5b96a292396016a8c58442608cf .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文
第十八条　建设项目附属绿化工程（以下简称附属绿化工程）应当纳入建设项目竣工验收范围。
建设单位应当自验收合格之日起十五个工作日内，将附属绿化工程竣工验收资料报送市或者区、县（市）城市绿化主管部门备案。有关资料应当依法纳入城市建设档案进行管理。
期限余量 · 「自验收合格之日起十五个工作日内」
-/
def left_ff8081818ba41cb4018bc37e21ca0d45 := remaining .workday 15
theorem rule_ff8081818ba41cb4018bc37e21ca0d45 (used : Nat) :
    (∃ r : Int, left_ff8081818ba41cb4018bc37e21ca0d45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081818ba41cb4018bc37e21ca0d45 .workday 14, left_ff8081818ba41cb4018bc37e21ca0d45 .workday 15, left_ff8081818ba41cb4018bc37e21ca0d45 .workday 16, left_ff8081818ba41cb4018bc37e21ca0d45 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文
第十三条　市政设施行政主管部门制定城市道路建设的年度计划，应当自人民政府批准之日起七日内，以公文形式通知有关管线、杆线单位。有关管线、杆线单位应当在接到通知之日起三十日内，将管线、杆线敷设计划报市政设施行政主管部门，并在市政设施行政主管部门统筹安排下实施。
期限余量 · 「自人民政府批准之日起七日内」
-/
def left_ff8080816eb1afb8016ec0d6e896134e := remaining .day 7
theorem rule_ff8080816eb1afb8016ec0d6e896134e (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0d6e896134e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8080816eb1afb8016ec0d6e896134e .day 6, left_ff8080816eb1afb8016ec0d6e896134e .day 7, left_ff8080816eb1afb8016ec0d6e896134e .day 8, left_ff8080816eb1afb8016ec0d6e896134e .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文
第十七条　涉及空间的规划的成果，应当自审核通过或者依法经国家、省有关主管部门批准之日起三十日内，由编制部门报送市规划国土主管部门，纳入一张蓝图和综合平台。
期限余量 · 「自审核通过或者依法经国家、省有关主管部门批准之日起三十日内」
-/
def left_2c90e5b9681cdbbd016882b325d1178d := remaining .day 30
theorem rule_2c90e5b9681cdbbd016882b325d1178d (used : Nat) :
    (∃ r : Int, left_2c90e5b9681cdbbd016882b325d1178d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b9681cdbbd016882b325d1178d .day 29, left_2c90e5b9681cdbbd016882b325d1178d .day 30, left_2c90e5b9681cdbbd016882b325d1178d .day 31, left_2c90e5b9681cdbbd016882b325d1178d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文
第四十九条　违反本条例规定，未采取措施防止排放恶臭气体的，由市或者区、县（市）生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a094e4aee175db := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a094e4aee175db (fen : Nat) :
    fine_ff8081819ff54a6401a094e4aee175db fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a094e4aee175db 999999, fine_ff8081819ff54a6401a094e4aee175db 1000000, fine_ff8081819ff54a6401a094e4aee175db 10000000, fine_ff8081819ff54a6401a094e4aee175db 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文
第十二条　区、县（市）教育行政部门负责举办幼儿园的审批工作。
申请举办幼儿园的单位和个人，应当向当地教育行政部门提出书面申请，并提交相关材料。教育行政部门应当自受理申请之日起二十个工作日内作出是否批准的书面决定；对不予批准的，应当书面说明理由。
幼儿园取得办园许可证后，应当按照有关法律、法规到登记机关办理登记。
未取得办园许可证和未办理登记手续，任何单位和个人不得举办幼儿园。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_4028abcc61277793016127eeee7a2ec1 := remaining .workday 20
theorem rule_4028abcc61277793016127eeee7a2ec1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eeee7a2ec1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127eeee7a2ec1 .workday 19, left_4028abcc61277793016127eeee7a2ec1 .workday 20, left_4028abcc61277793016127eeee7a2ec1 .workday 21, left_4028abcc61277793016127eeee7a2ec1 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文
第五十条　市或者区、县（市）人民政府应当自收到事故调查报告之日起十五日内依法作出批复。
事故调查报告、批复应当自批复之日起三十日内抄送负有安全生产监督管理职责的相关部门，并依法及时向社会公布。
有关机关应当按照人民政府的批复，依照法律、法规规定的权限和程序，对事故发生单位和有关人员进行行政处罚，对负有事故责任的国家工作人员进行处分。
事故发生单位应当按照负责事故调查的人民政府的批复，对本单位负有事故责任的人员进行处理。
期限余量 · 「自批复之日起三十日内」
-/
def left_ff808181923a4d0c01926612117a1f21 := remaining .day 30
theorem rule_ff808181923a4d0c01926612117a1f21 (used : Nat) :
    (∃ r : Int, left_ff808181923a4d0c01926612117a1f21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181923a4d0c01926612117a1f21 .day 29, left_ff808181923a4d0c01926612117a1f21 .day 30, left_ff808181923a4d0c01926612117a1f21 .day 31, left_ff808181923a4d0c01926612117a1f21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文
第三十一条　违反本条例第二十三条规定，居家养老服务机构及其从业人员侵害老年人人身和财产权益，或者未按照约定提供服务的，依法承担民事责任；民政部门可以对居家养老服务机构处以二千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816fbc57c10170eb4b05d43de0 := inBand 1000000 3000000
theorem rule_ff8080816fbc57c10170eb4b05d43de0 (fen : Nat) :
    fine_ff8080816fbc57c10170eb4b05d43de0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816fbc57c10170eb4b05d43de0 999999, fine_ff8080816fbc57c10170eb4b05d43de0 1000000, fine_ff8080816fbc57c10170eb4b05d43de0 3000000, fine_ff8080816fbc57c10170eb4b05d43de0 3000001) =
    (false, true, true, false) := by decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文
第十七条　工业热力经营单位与使用单位应当依法签订供用热合同。供用热合同示范文本由市工业热力主管部门会同市工商行政管理部门监制。供用热合同应当包含供热方式、热力参数、用热负荷、用热性质、热价、热费、计量、结算方式、设施维护及违约责任等条款。工业热力经营单位应当自合同签订之日起三十日内向市工业热力管理机构备案。
期限余量 · 「自合同签订之日起三十日内」
-/
def left_4028abcc61277793016127fc344c3d2f := remaining .day 30
theorem rule_4028abcc61277793016127fc344c3d2f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fc344c3d2f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fc344c3d2f .day 29, left_4028abcc61277793016127fc344c3d2f .day 30, left_4028abcc61277793016127fc344c3d2f .day 31, left_4028abcc61277793016127fc344c3d2f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文
第十四条　工会对已经受理的投诉、举报，应当及时派员调查。参加调查的工会劳动法律监督员应当不少于2人，并出示《工会劳动法律监督员证》和《工会劳动法律监督委托书》。调查结果应当如实记录，由调查人员和用人单位的有关人员共同签名或者盖章。调查人员应当收集有关资料，听取用人单位的意见，并在30日内形成调查意见。
期限余量 · 「30日内」
-/
def left_4028abcc6127779301612802089a4397 := remaining .day 30
theorem rule_4028abcc6127779301612802089a4397 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612802089a4397 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612802089a4397 .day 29, left_4028abcc6127779301612802089a4397 .day 30, left_4028abcc6127779301612802089a4397 .day 31, left_4028abcc6127779301612802089a4397 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文
第二十五条　违反本条例第八条、第九条、第十二条规定，建设单位有下列行为之一的，由市或者区、县（市）建设主管部门责令改正，处二十万元以上五十万元以下的罚款：
（一）未按照国家规定办理工程质量监督手续的；
（二）任意压缩合理建设工期的；
（三）迫使承包方以低于成本的价格竞标的；
（四）施工图设计文件未经审查或者审查不合格，擅自施工的。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_ff80818187c296200187cb4c6c2a23d6 := inBand 20000000 50000000
theorem rule_ff80818187c296200187cb4c6c2a23d6 (fen : Nat) :
    fine_ff80818187c296200187cb4c6c2a23d6 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80818187c296200187cb4c6c2a23d6 19999999, fine_ff80818187c296200187cb4c6c2a23d6 20000000, fine_ff80818187c296200187cb4c6c2a23d6 50000000, fine_ff80818187c296200187cb4c6c2a23d6 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文
第二十三条　违反本条例第十二条规定，向未成年人销售烟草制品的，由市或者区、县（市）市场监督管理、烟草专卖主管部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销烟草专卖零售许可证，可以并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081817c26c588017c5911e5a93ea6 := inBand 5000000 50000000
theorem rule_ff8081817c26c588017c5911e5a93ea6 (fen : Nat) :
    fine_ff8081817c26c588017c5911e5a93ea6 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817c26c588017c5911e5a93ea6 4999999, fine_ff8081817c26c588017c5911e5a93ea6 5000000, fine_ff8081817c26c588017c5911e5a93ea6 50000000, fine_ff8081817c26c588017c5911e5a93ea6 50000001) =
    (false, true, true, false) := by decide

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文
第二十六条　依申请开放类政务数据资源，公民、法人和其他组织应当向相关政务部门提交数据开放申请，政务部门在收到申请后，能够当场答复的，应当当场答复。
政务部门不能当场答复的，应当自收到申请之日起十五个工作日内作出答复；不同意开放政务数据资源的，应当说明理由，申请人要求提供书面答复的，政务部门应当提供。
期限余量 · 「自收到申请之日起十五个工作日内」
-/
def left_ff80808174686e4f01747aee1d6309f8 := remaining .workday 15
theorem rule_ff80808174686e4f01747aee1d6309f8 (used : Nat) :
    (∃ r : Int, left_ff80808174686e4f01747aee1d6309f8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80808174686e4f01747aee1d6309f8 .workday 14, left_ff80808174686e4f01747aee1d6309f8 .workday 15, left_ff80808174686e4f01747aee1d6309f8 .workday 16, left_ff80808174686e4f01747aee1d6309f8 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文
第二十八条　违反本条例规定，损毁"一宫两陵"标志说明的，由公安机关或"一宫两陵"管理单位给予警告，并处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def fine_4028abcc61277793016128022a9f43bd := inBand 5000 20000
theorem rule_4028abcc61277793016128022a9f43bd (fen : Nat) :
    fine_4028abcc61277793016128022a9f43bd fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc61277793016128022a9f43bd 4999, fine_4028abcc61277793016128022a9f43bd 5000, fine_4028abcc61277793016128022a9f43bd 20000, fine_4028abcc61277793016128022a9f43bd 20001) =
    (false, true, true, false) := by decide

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文
第三十七条　违反本条例第二十二条第二项规定的，由有关主管部门责令改正，并处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff80808171b9f1300171c8a134510895 := inBand 2000 20000
theorem rule_ff80808171b9f1300171c8a134510895 (fen : Nat) :
    fine_ff80808171b9f1300171c8a134510895 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff80808171b9f1300171c8a134510895 1999, fine_ff80808171b9f1300171c8a134510895 2000, fine_ff80808171b9f1300171c8a134510895 20000, fine_ff80808171b9f1300171c8a134510895 20001) =
    (false, true, true, false) := by decide

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文
第二十九条　违反国家规定，赠送、交换、转让、出卖、倒卖档案及其复制件的，除依法给予行政处分外，由县级以上档案行政管理部门给予警告，可以对单位并处3000元以上30000元以下的罚款，对有关负责人和直接责任者分别并处200元以上2000元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def fine_4028abcc612777930161285e7a511dad := inBand 20000 200000
theorem rule_4028abcc612777930161285e7a511dad (fen : Nat) :
    fine_4028abcc612777930161285e7a511dad fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_4028abcc612777930161285e7a511dad 19999, fine_4028abcc612777930161285e7a511dad 20000, fine_4028abcc612777930161285e7a511dad 200000, fine_4028abcc612777930161285e7a511dad 200001) =
    (false, true, true, false) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文
第四十三条　用热户违反本条例第三十八条规定，由行政执法部门责令限期改正；逾期不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_4028abcc61277793016127f198bc3167 := inBand 50000 300000
theorem rule_4028abcc61277793016127f198bc3167 (fen : Nat) :
    fine_4028abcc61277793016127f198bc3167 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc61277793016127f198bc3167 49999, fine_4028abcc61277793016127f198bc3167 50000, fine_4028abcc61277793016127f198bc3167 300000, fine_4028abcc61277793016127f198bc3167 300001) =
    (false, true, true, false) := by decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文
第三十三条　违反本条例规定，设计单位未按照民用建筑节能强制性标准进行设计的，由建设行政主管部门责令改正，并处以10万元以上30万元以下罚款；情节严重的，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def fine_4028abcc61277793016127feac813fdc := inBand 10000000 30000000
theorem rule_4028abcc61277793016127feac813fdc (fen : Nat) :
    fine_4028abcc61277793016127feac813fdc fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_4028abcc61277793016127feac813fdc 9999999, fine_4028abcc61277793016127feac813fdc 10000000, fine_4028abcc61277793016127feac813fdc 30000000, fine_4028abcc61277793016127feac813fdc 30000001) =
    (false, true, true, false) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文
第五十九条　违反本条例第四十二条规定，船舶未配置相应的防污染设备和器材，或者未持有合法有效的防治水域环境污染的证书与文书的，由市或者区、县（市）交通主管部门、农业农村主管部门按照职责分工责令限期改正，处五千元以上五万元以下的罚款；逾期不改正的，责令船舶临时停航。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a094e4af011711 := inBand 500000 5000000
theorem rule_ff8081819ff541ea01a094e4af011711 (fen : Nat) :
    fine_ff8081819ff541ea01a094e4af011711 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a094e4af011711 499999, fine_ff8081819ff541ea01a094e4af011711 500000, fine_ff8081819ff541ea01a094e4af011711 5000000, fine_ff8081819ff541ea01a094e4af011711 5000001) =
    (false, true, true, false) := by decide

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文
第三十条　违反本条例第二十四条第一项、第二项规定，开（围）垦、填埋自然湿地的，由自然资源等有关主管部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下罚款；破坏国家重要湿地的，并按照破坏湿地面积，处每平方米一千元以上一万元以下罚款。
违反本条例第二十四条第一项规定，排干自然湿地或者永久性截断自然湿地水源的，由自然资源主管部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a0a2b2d4755571 := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a0a2b2d4755571 (fen : Nat) :
    fine_ff8081819ff541ea01a0a2b2d4755571 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0a2b2d4755571 99999, fine_ff8081819ff541ea01a0a2b2d4755571 100000, fine_ff8081819ff541ea01a0a2b2d4755571 1000000, fine_ff8081819ff541ea01a0a2b2d4755571 1000001) =
    (false, true, true, false) := by decide

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文
第十三条　燃气设施建设工程项目应当依法进行安全评价。
燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，自竣工验收合格之日起十五日内，将竣工验收情况报市或者区、县（市）城乡建设主管部门备案，并按照规定移交建设档案资料等。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff80808176d83e4a0176dc14bdf008f2 := remaining .day 15
theorem rule_ff80808176d83e4a0176dc14bdf008f2 (used : Nat) :
    (∃ r : Int, left_ff80808176d83e4a0176dc14bdf008f2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808176d83e4a0176dc14bdf008f2 .day 14, left_ff80808176d83e4a0176dc14bdf008f2 .day 15, left_ff80808176d83e4a0176dc14bdf008f2 .day 16, left_ff80808176d83e4a0176dc14bdf008f2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文
第十条　建设单位应当与选聘的物业服务企业签订书面的前期物业服务合同，合同期限不得超过三年。自前期物业服务合同签订之日起十五日内，建设单位应当将前期物业服务合同报物业所在地的区、县（市）房产主管部门备案。
期限余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def left_ff80818181951e170181a43b4c7b3bf0 := remaining .day 15
theorem rule_ff80818181951e170181a43b4c7b3bf0 (used : Nat) :
    (∃ r : Int, left_ff80818181951e170181a43b4c7b3bf0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818181951e170181a43b4c7b3bf0 .day 14, left_ff80818181951e170181a43b4c7b3bf0 .day 15, left_ff80818181951e170181a43b4c7b3bf0 .day 16, left_ff80818181951e170181a43b4c7b3bf0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文
第三十条　违反本条例第十二条规定，未经环境卫生主管部门商生态环境主管部门同意后核准，单位擅自关闭、闲置或者拆除生活垃圾处置设施、场所的，由环境卫生主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54ab801a094e4aea10a11 := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a094e4aea10a11 (fen : Nat) :
    fine_ff8081819ff54ab801a094e4aea10a11 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a094e4aea10a11 9999999, fine_ff8081819ff54ab801a094e4aea10a11 10000000, fine_ff8081819ff54ab801a094e4aea10a11 100000000, fine_ff8081819ff54ab801a094e4aea10a11 100000001) =
    (false, true, true, false) := by decide

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文
第二十六条　电梯检验机构应当自接到检验要求之日起五个工作日内，与申请人约定现场检验时间。检验工作完成后，电梯检验机构应当在十个工作日内出具检验报告；检验合格的，出具电梯使用标志。
期限余量 · 「自接到检验要求之日起五个工作日内」
-/
def left_ff80808176d83e4a0176dc04499c0861 := remaining .workday 5
theorem rule_ff80808176d83e4a0176dc04499c0861 (used : Nat) :
    (∃ r : Int, left_ff80808176d83e4a0176dc04499c0861 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80808176d83e4a0176dc04499c0861 .workday 4, left_ff80808176d83e4a0176dc04499c0861 .workday 5, left_ff80808176d83e4a0176dc04499c0861 .workday 6, left_ff80808176d83e4a0176dc04499c0861 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文
第三十八条　社会信用主体认为社会信用信息的归集、采集、披露、使用等过程中存在错误、遗漏等情形或者侵犯其商业秘密、个人隐私等合法权益的，可以向公共信用信息工作机构或者市场信用信息采集单位提出异议申请。
公共信用信息工作机构收到异议申请后，应当在三个工作日内进行核查。因公共信用信息工作机构原因造成错误的，应当立即更正，并将更正结果在二个工作日内告知申请人；对非因公共信用信息工作机构原因造成的异议信息，应当通知有关部门和单位核查，有关部门和单位应当自收到核查通知之日起五个工作日内回复，公共信用信息工作机构应当在收到核查回复后二个工作日内将核查结果书面告知申请人；申请人仍有异议的，由公共信用信息工作机构移交有关部门和单位处理。
社会信用主体提出异议的，公共信用信息工作机构应当作出异议标注。对无法核实真实性的异议信息，应当及时予以删除并记录删除原因。异议处理需要检验、检测、检疫、鉴定或者专家评审的，所需时间不计入异议申请办理时间。
期限余量 · 「自收到核查通知之日起五个工作日内」
-/
def left_ff8081818a1cb546018a69ee697a577c := remaining .workday 5
theorem rule_ff8081818a1cb546018a69ee697a577c (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a69ee697a577c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818a1cb546018a69ee697a577c .workday 4, left_ff8081818a1cb546018a69ee697a577c .workday 5, left_ff8081818a1cb546018a69ee697a577c .workday 6, left_ff8081818a1cb546018a69ee697a577c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文
第二十六条　违反本条例第十八条规定，农业投入品生产者、销售者和使用者未按照规定及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理，或者未按照规定及时回收肥料等农业投入品的包装废弃物或者农用薄膜的，由市或者区、县（市）农业农村主管部门责令改正，处一万元以上十万元以下的罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a094e4aed60a17 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a094e4aed60a17 (fen : Nat) :
    fine_ff8081819ff54ab801a094e4aed60a17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a094e4aed60a17 999999, fine_ff8081819ff54ab801a094e4aed60a17 1000000, fine_ff8081819ff54ab801a094e4aed60a17 10000000, fine_ff8081819ff54ab801a094e4aed60a17 10000001) =
    (false, true, true, false) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文
第十一条　用人单位有下列情形之一的，应当按照规定向原申报机关申报变更职业病危害项目内容：
（一）进行新建、改建、扩建、技术改造或者技术引进建设项目的，自建设项目竣工验收之日起三十日内进行申报；
（二）因技术、工艺、设备或者材料等发生变化导致原申报的职业病危害因素及其相关内容发生重大变化的，自发生变化之日起十五日内进行申报；
（三）用人单位工作场所、名称、法定代表人或者主要负责人发生变化的，自发生变化之日起十五日内进行申报；
（四）经过职业病危害因素检测、评价，发现原申报内容发生变化的，自收到有关检测、评价结果之日起十五日内进行申报。
用人单位终止生产经营活动的，应当自生产经营活动终止之日起十五日内向原申报机关报告并办理注销手续。
期限余量 · 「自建设项目竣工验收之日起三十日内」
-/
def left_4028abcc61277793016127fac6903ba1 := remaining .day 30
theorem rule_4028abcc61277793016127fac6903ba1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fac6903ba1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fac6903ba1 .day 29, left_4028abcc61277793016127fac6903ba1 .day 30, left_4028abcc61277793016127fac6903ba1 .day 31, left_4028abcc61277793016127fac6903ba1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文
第十九条　邮政企业、快递企业对于用户的投诉应当及时处理，并自受理之日起七日内答复用户。
用户向邮政企业、快递企业投诉后七日未得到答复，或者对企业处理和答复不满意，或者投诉无人受理的，可以向邮政管理部门申诉，邮政管理部门应当自接到申诉之日起三十日内作出答复。
被申诉企业应当自收到转办申诉之日起十五日内向邮政管理部门答复处理结果。
期限余量 · 「自受理之日起七日内」
-/
def left_2c90e5b96a292396016b21dd121a19e8 := remaining .day 7
theorem rule_2c90e5b96a292396016b21dd121a19e8 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016b21dd121a19e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_2c90e5b96a292396016b21dd121a19e8 .day 6, left_2c90e5b96a292396016b21dd121a19e8 .day 7, left_2c90e5b96a292396016b21dd121a19e8 .day 8, left_2c90e5b96a292396016b21dd121a19e8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文
第十八条　气象主管机构受理防雷装置竣工验收申请，应当自受理申请之日起七个工作日内完成验收工作。对验收合格的，颁发《防雷装置验收意见书》；对验收不合格的，出具《防雷装置整改意见书》。
经验收不合格的，整改完成后，按照原程序重新申请验收。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_4028abcc61277793016128927a104919 := remaining .workday 7
theorem rule_4028abcc61277793016128927a104919 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128927a104919 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016128927a104919 .workday 6, left_4028abcc61277793016128927a104919 .workday 7, left_4028abcc61277793016128927a104919 .workday 8, left_4028abcc61277793016128927a104919 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文
第三十三条　职工和用人单位双方因集体协商或者订立集体合同发生争议，协商解决不成的，任何一方均可以向有管辖权的人力资源和社会保障行政部门提出申请，由人力资源和社会保障行政部门会同相关各方共同协商解决；未提出申请的，人力资源和社会保障行政部门认为必要时也可以进行协调处理。
协调处理集体协商争议，应当自受理申请之日起三十日内结束。期满未结束的，可以适当延长协调期限，但延长期限不得超过十五日，并应当向争议双方说明延期的理由。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_4028abcc61277793016127eee2f52eb3 := remaining .day 30
theorem rule_4028abcc61277793016127eee2f52eb3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eee2f52eb3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127eee2f52eb3 .day 29, left_4028abcc61277793016127eee2f52eb3 .day 30, left_4028abcc61277793016127eee2f52eb3 .day 31, left_4028abcc61277793016127eee2f52eb3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
