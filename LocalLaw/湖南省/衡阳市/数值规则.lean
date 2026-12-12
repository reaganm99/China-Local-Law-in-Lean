import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文
第十六条　违反本条例第八条规定，擅自移动、损毁、掩盖滨水区域风光带控制区、建设控制区界线标志的，由市人民政府自然资源和规划部门责令改正、恢复原状，并可以处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80808172b5f24f0172b6ee853b010b := inBand 20000 100000
theorem rule_ff80808172b5f24f0172b6ee853b010b (fen : Nat) :
    fine_ff80808172b5f24f0172b6ee853b010b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80808172b5f24f0172b6ee853b010b 19999, fine_ff80808172b5f24f0172b6ee853b010b 20000, fine_ff80808172b5f24f0172b6ee853b010b 100000, fine_ff80808172b5f24f0172b6ee853b010b 100001) =
    (false, true, true, false) := by decide

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文
第三十四条　市人民代表大会及其常务委员会表决通过的地方性法规，应当自通过之日起三十日内由常务委员会报请省人民代表大会常务委员会批准，未经批准，不得施行。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff8081819b697249019b870fac6b5b33 := remaining .day 30
theorem rule_ff8081819b697249019b870fac6b5b33 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b870fac6b5b33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019b870fac6b5b33 .day 29, left_ff8081819b697249019b870fac6b5b33 .day 30, left_ff8081819b697249019b870fac6b5b33 .day 31, left_ff8081819b697249019b870fac6b5b33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文
第二十四条　违反本条例第八条第一款规定，露天焚烧秸秆的，由乡镇人民政府、街道办事处责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081817e9b2546017f01aa5f2c7771 := inBand 50000 200000
theorem rule_ff8081817e9b2546017f01aa5f2c7771 (fen : Nat) :
    fine_ff8081817e9b2546017f01aa5f2c7771 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817e9b2546017f01aa5f2c7771 49999, fine_ff8081817e9b2546017f01aa5f2c7771 50000, fine_ff8081817e9b2546017f01aa5f2c7771 200000, fine_ff8081817e9b2546017f01aa5f2c7771 200001) =
    (false, true, true, false) := by decide

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文
第二十五条　违反本条例第十八条第三款规定，农村建筑工匠或者建筑施工企业不按照设计图纸施工，或者不按有关技术标准和操作规程施工的，由乡（镇）人民政府责令限期改正；情节严重的，由市、县（市、区）人民政府有关主管部门处二千元以上一万元以下罚款；造成损失的，依法赔偿损失。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80808176f4df370176f9775c700480 := inBand 200000 1000000
theorem rule_ff80808176f4df370176f9775c700480 (fen : Nat) :
    fine_ff80808176f4df370176f9775c700480 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808176f4df370176f9775c700480 199999, fine_ff80808176f4df370176f9775c700480 200000, fine_ff80808176f4df370176f9775c700480 1000000, fine_ff80808176f4df370176f9775c700480 1000001) =
    (false, true, true, false) := by decide

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文
第三十一条　违反本条例第二十三条规定，由南岳区人民政府责令停止违法行为，赔偿损失，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80818186548a900186715f81414dc6 := inBand 5000 20000
theorem rule_ff80818186548a900186715f81414dc6 (fen : Nat) :
    fine_ff80818186548a900186715f81414dc6 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80818186548a900186715f81414dc6 4999, fine_ff80818186548a900186715f81414dc6 5000, fine_ff80818186548a900186715f81414dc6 20000, fine_ff80818186548a900186715f81414dc6 20001) =
    (false, true, true, false) := by decide

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文
第十三条　市、县（市、区）人民政府住房和城乡建设、文化文物等部门在开展历史文化资源普查中，或者根据有关单位和个人提供的线索，发现具有一定保护价值而尚未列入保护名录的历史文化资源，应当征求有关部门、相关利害关系人和社会公众的意见，经专家论证后，可以列为预先保护对象，并在十日内向所在地乡镇人民政府、街道办事处和所有权人、管理人或者使用人发出预先保护通知，告知其应当采取的保护措施。
预先保护对象确定后，市、县（市、区）人民政府应当与预先保护对象所有权人、管理人或者使用人签订协议，明确保护权利、义务、责任以及因合法权益受到损失的补偿等内容。
预先保护期间，任何单位和个人不得破坏预先保护对象。确定为预先保护对象的，市、县（市、区）人民政府住房和城乡建设、文化文物等部门应当在一年内按照申报条件和程序，报市人民政府核定公布后列入保护名录。未列入保护名录的，预先保护自行失效。
期限余量 · 「十日内」
-/
def left_ff8081819a7c98d2019a9615fcdd4495 := remaining .day 10
theorem rule_ff8081819a7c98d2019a9615fcdd4495 (used : Nat) :
    (∃ r : Int, left_ff8081819a7c98d2019a9615fcdd4495 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819a7c98d2019a9615fcdd4495 .day 9, left_ff8081819a7c98d2019a9615fcdd4495 .day 10, left_ff8081819a7c98d2019a9615fcdd4495 .day 11, left_ff8081819a7c98d2019a9615fcdd4495 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文
第五十条　违反本条例第三十条规定，饲养人未即时清理宠物粪便的，责令改正，拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_4028abcc61277793016128295fe46c36 := inBand 5000 10000
theorem rule_4028abcc61277793016128295fe46c36 (fen : Nat) :
    fine_4028abcc61277793016128295fe46c36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_4028abcc61277793016128295fe46c36 4999, fine_4028abcc61277793016128295fe46c36 5000, fine_4028abcc61277793016128295fe46c36 10000, fine_4028abcc61277793016128295fe46c36 10001) =
    (false, true, true, false) := by decide

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
原文
第八条　违反本规定第七条第一款、第三款规定，挖掘施工单位或者个人未按照有关技术规范进行道路及附属设施修复，或者建设单位不履行道路返修义务的，由市人民政府城市管理主管部门、公安机关交通管理部门根据职责分工责令限期改正；逾期未改正的，由市人民政府城市管理主管部门、公安机关交通管理部门委托第三方代为修复，费用由违法者承担，可以并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181927f0931019328725d3c7fcf := inBand 500000 2000000
theorem rule_ff808181927f0931019328725d3c7fcf (fen : Nat) :
    fine_ff808181927f0931019328725d3c7fcf fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f0931019328725d3c7fcf 499999, fine_ff808181927f0931019328725d3c7fcf 500000, fine_ff808181927f0931019328725d3c7fcf 2000000, fine_ff808181927f0931019328725d3c7fcf 2000001) =
    (false, true, true, false) := by decide

/- 《衡阳市慈善促进若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc
原文
第七条　慈善组织应当依法、及时在全国慈善信息公开平台（慈善中国）公布相关信息。鼓励慈善组织在门户网站、官方微博或者官方微信等网络平台及时向社会公开捐赠款物接收使用、专项基金管理、慈善信托管理、慈善项目实施、剩余资产处置、年度费用支出和管理费用等信息。
捐赠人有权向慈善组织提出查询、复制其捐赠财产管理使用的有关资料，慈善组织应当在五个工作日内予以反馈；捐赠人对反馈有异议的，可以要求慈善组织进行核实，也可以向民政部门或者慈善行业组织反映。
市、县（市、区）人民政府民政部门应当建立慈善信用记录制度，会同有关部门将慈善组织及其负责人、慈善捐赠人、慈善受益人等失信记录纳入公共信用信息服务平台，并依法向社会公布。
期限余量 · 「五个工作日内」
-/
def left_ff8081819a7c996b019a96102b0350dc := remaining .workday 5
theorem rule_ff8081819a7c996b019a96102b0350dc (used : Nat) :
    (∃ r : Int, left_ff8081819a7c996b019a96102b0350dc .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819a7c996b019a96102b0350dc .workday 4, left_ff8081819a7c996b019a96102b0350dc .workday 5, left_ff8081819a7c996b019a96102b0350dc .workday 6, left_ff8081819a7c996b019a96102b0350dc .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文
第二十六条　违反本条例规定，由城市管理主管部门按照下列规定处理：
（一）违反本条例第十三条规定，作业单位在城市绿化作业施工中未采取扬尘污染防治措施的，责令改正，处五千元以上二万元以下罚款；拒不改正的，责令停工整治。
（二）违反本条例第十八条规定，运输车辆在散装、流体物料运输中未采取扬尘污染防治措施的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff808081752b7d4301766a28c8797ca3 := inBand 200000 2000000
theorem rule_ff808081752b7d4301766a28c8797ca3 (fen : Nat) :
    fine_ff808081752b7d4301766a28c8797ca3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808081752b7d4301766a28c8797ca3 199999, fine_ff808081752b7d4301766a28c8797ca3 200000, fine_ff808081752b7d4301766a28c8797ca3 2000000, fine_ff808081752b7d4301766a28c8797ca3 2000001) =
    (false, true, true, false) := by decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文
第三十条　违反本条例第十二条第十一项规定，互联网车辆租赁运营企业未有效履行投放、归集或者整理共享交通工具等管理职责的，由城市管理部门责令改正，并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181971b89730197e3cd01aa79cb := inBand 200000 500000
theorem rule_ff808181971b89730197e3cd01aa79cb (fen : Nat) :
    fine_ff808181971b89730197e3cd01aa79cb fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181971b89730197e3cd01aa79cb 199999, fine_ff808181971b89730197e3cd01aa79cb 200000, fine_ff808181971b89730197e3cd01aa79cb 500000, fine_ff808181971b89730197e3cd01aa79cb 500001) =
    (false, true, true, false) := by decide

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文
第三十七条　违反本条例第二十三条第二款规定，经营者未配置信息管理系统并接入市停车综合管理服务系统的，由城市管理主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181857bbb760185864b3fa41acc := inBand 200000 1000000
theorem rule_ff808181857bbb760185864b3fa41acc (fen : Nat) :
    fine_ff808181857bbb760185864b3fa41acc fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181857bbb760185864b3fa41acc 199999, fine_ff808181857bbb760185864b3fa41acc 200000, fine_ff808181857bbb760185864b3fa41acc 1000000, fine_ff808181857bbb760185864b3fa41acc 1000001) =
    (false, true, true, false) := by decide

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文
第二十六条　违反本条例第十五条第一款规定，森林防火期内，在森林防火区野外用火，未引起森林火灾的，由县级以上森林防火主管部门责令停止违法行为，给予警告，对个人并处两百元以上两千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人处两千元以上三千元以下罚款，对单位处三万元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5b96c128b4c016ccd168abe12dc := inBand 1000000 3000000
theorem rule_2c90e5b96c128b4c016ccd168abe12dc (fen : Nat) :
    fine_2c90e5b96c128b4c016ccd168abe12dc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016ccd168abe12dc 999999, fine_2c90e5b96c128b4c016ccd168abe12dc 1000000, fine_2c90e5b96c128b4c016ccd168abe12dc 3000000, fine_2c90e5b96c128b4c016ccd168abe12dc 3000001) =
    (false, true, true, false) := by decide

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文
第二十条　违反本条例第十五条规定，病媒生物预防控制重点场所病媒生物密度超过国家规定标准范围的，由卫生健康部门责令改正，并可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80808172b5fee80172b6d8a8ab00df := inBand 100000 500000
theorem rule_ff80808172b5fee80172b6d8a8ab00df (fen : Nat) :
    fine_ff80808172b5fee80172b6d8a8ab00df fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80808172b5fee80172b6d8a8ab00df 99999, fine_ff80808172b5fee80172b6d8a8ab00df 100000, fine_ff80808172b5fee80172b6d8a8ab00df 500000, fine_ff80808172b5fee80172b6d8a8ab00df 500001) =
    (false, true, true, false) := by decide

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文
第十九条　查处部门对正在进行的违法建设，应当责令当事人停止建设，当事人拒不停止建设的，查处部门应当在三个工作日内向建设工程所在地市、县级人民政府报告，市、县级人民政府应当责成有关部门采取拆除继续建设部分的措施。
乡（镇）人民政府对正在进行的违法建设，应当责令当事人停止建设，当事人拒不停止建设的，乡（镇）人民政府可以采取拆除继续建设部分的措施。
对继续建设部分实施拆除的，应当通知当事人到场；当事人未到场的，应当在公证机构公证或者无利害关系第三方见证下实施拆除。
期限余量 · 「三个工作日内」
-/
def left_ff80808177e75f8801782470d0613d4e := remaining .workday 3
theorem rule_ff80808177e75f8801782470d0613d4e (used : Nat) :
    (∃ r : Int, left_ff80808177e75f8801782470d0613d4e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808177e75f8801782470d0613d4e .workday 2, left_ff80808177e75f8801782470d0613d4e .workday 3, left_ff80808177e75f8801782470d0613d4e .workday 4, left_ff80808177e75f8801782470d0613d4e .day 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
