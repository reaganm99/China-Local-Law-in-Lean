import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文
第二十三条　违反本条例第二十一条有关规定的，由属地区人民政府城市管理综合执法部门责令停止违法行为、限期改正，按照下列规定处以罚款：
（一）违反第二项、第七项规定的，处100元以上500元以下罚款；
（二）违反第八项规定的，处修复费用三倍罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_ff80818191504445019192b8d3a90ee6 := inBand 10000 50000
theorem rule_ff80818191504445019192b8d3a90ee6 (fen : Nat) :
    fine_ff80818191504445019192b8d3a90ee6 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80818191504445019192b8d3a90ee6 9999, fine_ff80818191504445019192b8d3a90ee6 10000, fine_ff80818191504445019192b8d3a90ee6 50000, fine_ff80818191504445019192b8d3a90ee6 50001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第二十四条　业主委员会应当自选举产生之日起七日内召开首次会议，推选业主委员会的主任和副主任。
期限余量 · 「自选举产生之日起七日内」
-/
def left_ff8081818a22132f018a45b6e0d3442a := remaining .day 7
theorem rule_ff8081818a22132f018a45b6e0d3442a (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018a45b6e0d3442a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818a22132f018a45b6e0d3442a .day 6, left_ff8081818a22132f018a45b6e0d3442a .day 7, left_ff8081818a22132f018a45b6e0d3442a .day 8, left_ff8081818a22132f018a45b6e0d3442a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文
第二十六条　违反本条例第九条第一项规定，打谷晒粮、积肥制坯、放养牲畜、种植农作物的，由交通运输主管部门责令限期改正；逾期不改正的，处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_ff8081819aedd63e019b48d5a825687d := inBand 10000 50000
theorem rule_ff8081819aedd63e019b48d5a825687d (fen : Nat) :
    fine_ff8081819aedd63e019b48d5a825687d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819aedd63e019b48d5a825687d 9999, fine_ff8081819aedd63e019b48d5a825687d 10000, fine_ff8081819aedd63e019b48d5a825687d 50000, fine_ff8081819aedd63e019b48d5a825687d 50001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第二十三条　违反本条例第十四条规定，应当使用再生水而不使用的，由水行政主管部门责令限期改正；拒不改正的，暂停或者限制使用其他水源，并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff80818199e72aa4019a2d7212e9264d := inBand 1000000 10000000
theorem rule_ff80818199e72aa4019a2d7212e9264d (fen : Nat) :
    fine_ff80818199e72aa4019a2d7212e9264d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818199e72aa4019a2d7212e9264d 999999, fine_ff80818199e72aa4019a2d7212e9264d 1000000, fine_ff80818199e72aa4019a2d7212e9264d 10000000, fine_ff80818199e72aa4019a2d7212e9264d 10000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文
第二十四条　古树名木死亡的，日常养护责任人应当及时向认定该古树名木的市、旗县区人民政府古树名木主管部门报告。古树名木主管部门应当自接到报告之日起十个工作日内按照规定组织专业技术人员进行确认，查明原因和责任并提出处置意见报本级人民政府，经确认后方可依法处理。任何单位和个人不得擅自处理死亡的古树名木。
期限余量 · 「自接到报告之日起十个工作日内」
-/
def left_ff8081819e48b493019ed8d0951f2297 := remaining .workday 10
theorem rule_ff8081819e48b493019ed8d0951f2297 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019ed8d0951f2297 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819e48b493019ed8d0951f2297 .workday 9, left_ff8081819e48b493019ed8d0951f2297 .workday 10, left_ff8081819e48b493019ed8d0951f2297 .workday 11, left_ff8081819e48b493019ed8d0951f2297 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文
第十二条　市和旗县区人民政府地名行政主管部门应当建立专家咨询制度，在地名命名、更名前广泛征求公众意见。
市和旗县区人民政府以及地名行政主管部门应当自受理地名申请之日起20个工作日内办结审批手续，由地名行政主管部门核发《标准地名使用证》。地名命名需要先经地名行政主管部门审核后报同级人民政府审批的，地名行政主管部门应当在7个工作日内提出审核意见。
期限余量 · 「自受理地名申请之日起20个工作日内」
-/
def left_ff8081818f19d612018f93c5268159e7 := remaining .workday 20
theorem rule_ff8081818f19d612018f93c5268159e7 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f93c5268159e7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818f19d612018f93c5268159e7 .workday 19, left_ff8081818f19d612018f93c5268159e7 .workday 20, left_ff8081818f19d612018f93c5268159e7 .workday 21, left_ff8081818f19d612018f93c5268159e7 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第七十二条　建设单位或者个人在建设工程竣工验收后六个月内未向城建档案管理主管部门报送有关竣工验收资料的，由城建档案管理主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818f19d612018f751dd2d103fc := inBand 1000000 5000000
theorem rule_ff8081818f19d612018f751dd2d103fc (fen : Nat) :
    fine_ff8081818f19d612018f751dd2d103fc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818f19d612018f751dd2d103fc 999999, fine_ff8081818f19d612018f751dd2d103fc 1000000, fine_ff8081818f19d612018f751dd2d103fc 5000000, fine_ff8081818f19d612018f751dd2d103fc 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第六十一条　违反本条例规定，水压不符合国家有关标准的，由供水行政主管部门责令限期改正，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff80818199e72c4f019a2d7268401887 := inBand 1000000 5000000
theorem rule_ff80818199e72c4f019a2d7268401887 (fen : Nat) :
    fine_ff80818199e72c4f019a2d7268401887 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818199e72c4f019a2d7268401887 999999, fine_ff80818199e72c4f019a2d7268401887 1000000, fine_ff80818199e72c4f019a2d7268401887 5000000, fine_ff80818199e72c4f019a2d7268401887 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文
第四十一条　任何单位或者个人对违反本条例的行为，都有权向供热行政主管部门投诉。
供热行政主管部门应当受理投诉，查处违法行为，并自接到投诉之日起十日内将处理结果或者处理情况告知投诉人。
期限余量 · 「自接到投诉之日起十日内」
-/
def left_ff8081818c24da9e018caf2e23b12409 := remaining .day 10
theorem rule_ff8081818c24da9e018caf2e23b12409 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018caf2e23b12409 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818c24da9e018caf2e23b12409 .day 9, left_ff8081818c24da9e018caf2e23b12409 .day 10, left_ff8081818c24da9e018caf2e23b12409 .day 11, left_ff8081818c24da9e018caf2e23b12409 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第二十条　监管部门应当建立投诉管理制度，设置投诉专用电话、电子邮箱，公布通讯地址，受理乘客和群众的投诉，并接受社会监督。
监管部门应当自接到投诉之日起十日内进行调查处理，并答复投诉人。投诉人对答复有异议的，可以向市交通运输行政主管部门或者其他有关部门投诉。
期限余量 · 「自接到投诉之日起十日内」
-/
def left_4028abcc61277793016128917e9a4826 := remaining .day 10
theorem rule_4028abcc61277793016128917e9a4826 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128917e9a4826 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016128917e9a4826 .day 9, left_4028abcc61277793016128917e9a4826 .day 10, left_4028abcc61277793016128917e9a4826 .day 11, left_4028abcc61277793016128917e9a4826 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文
第二十六条　设立房地产经纪机构及其分支机构，应当按照国家有关规定自领取营业执照之日起三十日内，到住房城乡建设主管部门登记备案。
房地产经纪机构及其分支机构变更或者终止的，应自市场监督管理主管部门核准之日起三十日内向住房城乡建设主管部门申请办理备案的变更或者注销手续。
期限余量 · 「自市场监督管理主管部门核准之日起三十日内」
-/
def left_ff8081819ff54ab801a056be4e2f335a := remaining .day 30
theorem rule_ff8081819ff54ab801a056be4e2f335a (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a056be4e2f335a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a056be4e2f335a .day 29, left_ff8081819ff54ab801a056be4e2f335a .day 30, left_ff8081819ff54ab801a056be4e2f335a .day 31, left_ff8081819ff54ab801a056be4e2f335a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文
第二十六条　违反本条例第十四条规定，由城市排水主管部门责令限期改正，可以处1000元以上5000元以下罚款；情节严重的，处5000元以上3万元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff80818199e72d6e019a2d72ad910e65 := inBand 100000 500000
theorem rule_ff80818199e72d6e019a2d72ad910e65 (fen : Nat) :
    fine_ff80818199e72d6e019a2d72ad910e65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818199e72d6e019a2d72ad910e65 99999, fine_ff80818199e72d6e019a2d72ad910e65 100000, fine_ff80818199e72d6e019a2d72ad910e65 500000, fine_ff80818199e72d6e019a2d72ad910e65 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文
第二十六条　任何单位和个人不得侵占城市绿地；不得买卖、转让、租赁、抵押、置换公园绿地；不得在公园绿地地下空间进行商业开发；不得在城市绿地内进行与绿地保护管理无关的建设或者其他占用绿地的活动。
因建设或者其他特殊需要确需临时占用城市绿地的，建设单位需经城市绿化主管部门同意，并依法办理临时占用城市绿地审批手续。经批准临时占用城市绿地的，建设单位应当按照规定缴纳绿地补偿费，并应当自临时占用的绿地退出之日起十五日内恢复绿地。由于季节原因不能绿化的，应当在临时占用的城市绿地退出后的第一个绿化季节予以绿化。城市绿地恢复后，经城市绿化主管部门查验、确认后，交回原养管单位。对城市绿地及其设施造成损坏的，应当承担赔偿责任。
临时占用绿地不得超过一年。因特殊原因确需继续临时占用绿地的，应当提前一个月办理延长临时占用绿地的审批手续。延长时间不得超过六个月。
期限余量 · 「自临时占用的绿地退出之日起十五日内」
-/
def left_ff8081818f19d3bc018f74b350407ec4 := remaining .day 15
theorem rule_ff8081818f19d3bc018f74b350407ec4 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f74b350407ec4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d3bc018f74b350407ec4 .day 14, left_ff8081818f19d3bc018f74b350407ec4 .day 15, left_ff8081818f19d3bc018f74b350407ec4 .day 16, left_ff8081818f19d3bc018f74b350407ec4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文
第三十四条　违反本条例规定，未按标准对规划道路红线与建筑物外缘之间的开放式场地进行养护与管理的，由市城乡建设行政主管部门责令限期改正，可以并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016128864b913dea := inBand 200000 1000000
theorem rule_4028abcc61277793016128864b913dea (fen : Nat) :
    fine_4028abcc61277793016128864b913dea fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128864b913dea 199999, fine_4028abcc61277793016128864b913dea 200000, fine_4028abcc61277793016128864b913dea 1000000, fine_4028abcc61277793016128864b913dea 1000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文
第二十八条　违反本条例规定，在基本菜田中使用国家明令禁用的农药等化学投入品的，由旗县区农业行政主管部门责令其改正，拒不改正的，可以处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def fine_4028abcc612777930161282dd8b6712c := inBand 200000 2000000
theorem rule_4028abcc612777930161282dd8b6712c (fen : Nat) :
    fine_4028abcc612777930161282dd8b6712c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161282dd8b6712c 199999, fine_4028abcc612777930161282dd8b6712c 200000, fine_4028abcc612777930161282dd8b6712c 2000000, fine_4028abcc612777930161282dd8b6712c 2000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文
第四十条　违反本条例第三十条第二款规定，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由旗县区人民政府确定的监督管理部门责令改正，对单位处1万元以上10万元以下的罚款，对个人处1000元以上2000元以下的罚款。
罚款区间 · 「1000元以上2000元以下的罚款」
-/
def fine_ff8081819ff54ab801a056bd2ae53327 := inBand 100000 200000
theorem rule_ff8081819ff54ab801a056bd2ae53327 (fen : Nat) :
    fine_ff8081819ff54ab801a056bd2ae53327 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a056bd2ae53327 99999, fine_ff8081819ff54ab801a056bd2ae53327 100000, fine_ff8081819ff54ab801a056bd2ae53327 200000, fine_ff8081819ff54ab801a056bd2ae53327 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文
第二十八条　违反本条例第二十五条第二款规定，不按规定的地点、时限有序经营的，由属地旗、区城管执法主管部门责令改正；拒不改正的，处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_2c90e5bb692e81550169d7e42be56e82 := inBand 50000 500000
theorem rule_2c90e5bb692e81550169d7e42be56e82 (fen : Nat) :
    fine_2c90e5bb692e81550169d7e42be56e82 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5bb692e81550169d7e42be56e82 49999, fine_2c90e5bb692e81550169d7e42be56e82 50000, fine_2c90e5bb692e81550169d7e42be56e82 500000, fine_2c90e5bb692e81550169d7e42be56e82 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文
第三十条　违反本条例第二十四条规定，经营者不按规定地点、时限有序经营的，由属地旗、区人民政府城市管理综合执法部门责令改正；拒不改正的，处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_ff8081819ff541ea01a056bd8d6d404b := inBand 50000 500000
theorem rule_ff8081819ff541ea01a056bd8d6d404b (fen : Nat) :
    fine_ff8081819ff541ea01a056bd8d6d404b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a056bd8d6d404b 49999, fine_ff8081819ff541ea01a056bd8d6d404b 50000, fine_ff8081819ff541ea01a056bd8d6d404b 500000, fine_ff8081819ff541ea01a056bd8d6d404b 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第四十四条　违反本条例规定，出租汽车经营者未定期审验运输证的，由交通运输主管部门责令改正，处300元以上1000元以下罚款。
罚款区间 · 「300元以上1000元以下罚款」
-/
def fine_ff8081819aedd494019b48d6e88c0b15 := inBand 30000 100000
theorem rule_ff8081819aedd494019b48d6e88c0b15 (fen : Nat) :
    fine_ff8081819aedd494019b48d6e88c0b15 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (fine_ff8081819aedd494019b48d6e88c0b15 29999, fine_ff8081819aedd494019b48d6e88c0b15 30000, fine_ff8081819aedd494019b48d6e88c0b15 100000, fine_ff8081819aedd494019b48d6e88c0b15 100001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文
第十二条　违反本条例，有下列行为之一的，由市、旗县生态环境主管部门责令其停止营业，并处1万元以上3万元以下罚款：
（一）未执行建设项目环境影响评价要求的；
（二）项目配套建设的污染防治设施未与主体工程同时设计、同时施工、同时投入使用的；
（三）将废弃食用油脂提供给未办理环保手续的收集加工单位的；
（四）擅自销售加工后的废弃食用油品的。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081817ca77e88017cbaa9d35121a3 := inBand 1000000 3000000
theorem rule_ff8081817ca77e88017cbaa9d35121a3 (fen : Nat) :
    fine_ff8081817ca77e88017cbaa9d35121a3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817ca77e88017cbaa9d35121a3 999999, fine_ff8081817ca77e88017cbaa9d35121a3 1000000, fine_ff8081817ca77e88017cbaa9d35121a3 3000000, fine_ff8081817ca77e88017cbaa9d35121a3 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第四十条　招标人和中标人应当自中标通知书发出之日起三十日内订立合同。合同的标的、价款、质量、履行期限等主要条款应当与招标文件和中标人的投标文件内容一致。招标人和中标人不得再行订立背离合同实质性内容的其他协议。
依法必须进行招标的建设工程招标人和中标人应当在法定期限内通过公共资源交易平台订立合同，并及时公开信息。
招标人应当落实合同履约管理责任，积极推进合同履行和变更信息公开。
期限余量 · 「自中标通知书发出之日起三十日内」
-/
def left_ff80818198a7eafa0198cbb0e6284259 := remaining .day 30
theorem rule_ff80818198a7eafa0198cbb0e6284259 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198cbb0e6284259 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7eafa0198cbb0e6284259 .day 29, left_ff80818198a7eafa0198cbb0e6284259 .day 30, left_ff80818198a7eafa0198cbb0e6284259 .day 31, left_ff80818198a7eafa0198cbb0e6284259 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第二十二条　房屋安全鉴定委托人、房屋使用人或者利害关系人对房屋安全鉴定结论有异议的，可以向市房屋使用安全管理行政主管部门申请复核。市房屋使用安全管理行政主管部门应当自收到复核申请之日起三十日内组织相关专家进行复核，并出具复核结论。
对存在明显险情的房屋，复核期间不得停止加固、修缮、停用等治理措施实施。
期限余量 · 「自收到复核申请之日起三十日内」
-/
def left_2c90e5bb65c68cfd0167e99e77004740 := remaining .day 30
theorem rule_2c90e5bb65c68cfd0167e99e77004740 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167e99e77004740 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb65c68cfd0167e99e77004740 .day 29, left_2c90e5bb65c68cfd0167e99e77004740 .day 30, left_2c90e5bb65c68cfd0167e99e77004740 .day 31, left_2c90e5bb65c68cfd0167e99e77004740 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文
第三十九条　未取得导游证或者未取得接待旅游团队计划，从事导游业务的，由旅游行政主管部门责令改正，有违法所得的，没收违法所得，可以并处2000元以上4000元以下的罚款。
罚款区间 · 「2000元以上4000元以下的罚款」
-/
def fine_4028abcc6127779301612883c5843c1b := inBand 200000 400000
theorem rule_4028abcc6127779301612883c5843c1b (fen : Nat) :
    fine_4028abcc6127779301612883c5843c1b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 200000 :=
  offset_iff 200000 400000 fen (by decide)
example : (fine_4028abcc6127779301612883c5843c1b 199999, fine_4028abcc6127779301612883c5843c1b 200000, fine_4028abcc6127779301612883c5843c1b 400000, fine_4028abcc6127779301612883c5843c1b 400001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第十四条　无名（主）遗体由公安机关通知殡仪馆接收并进行勘验，在三个月内发出认领公告，自公告之日起六十日内无人认领的，殡仪馆凭公安机关出具的死亡证明火化。
无名（主）遗体运输、存放及火化费用由财政部门拨付。
因患传染病死亡的，按照国家法律、法规有关规定处理。
期限余量 · 「自公告之日起六十日内」
-/
def left_ff808181971b83ab0197bebe70a21ca6 := remaining .day 60
theorem rule_ff808181971b83ab0197bebe70a21ca6 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab0197bebe70a21ca6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181971b83ab0197bebe70a21ca6 .day 59, left_ff808181971b83ab0197bebe70a21ca6 .day 60, left_ff808181971b83ab0197bebe70a21ca6 .day 61, left_ff808181971b83ab0197bebe70a21ca6 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文
第二十七条　违反本条例规定，未取得《升放气球资质证》从事升放气球活动的，由气象主管机构责令停止违法行为，处1万元以上3万元以下罚款。
违反本条例规定，未经批准擅自升放或者违反批准范围升放的，由气象主管机构责令改正，给予警告，情节严重的，处1万元以上5万元以下罚款。
违反本条例规定，任何单位和个人使用无《升放气球资质证》的单位升放气球的，由气象主管机构责令改正，给予警告，可以并处1万元以下罚款；情节严重的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff80818198a7eafa0198cbb71c9442d0 := inBand 1000000 5000000
theorem rule_ff80818198a7eafa0198cbb71c9442d0 (fen : Nat) :
    fine_ff80818198a7eafa0198cbb71c9442d0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818198a7eafa0198cbb71c9442d0 999999, fine_ff80818198a7eafa0198cbb71c9442d0 1000000, fine_ff80818198a7eafa0198cbb71c9442d0 5000000, fine_ff80818198a7eafa0198cbb71c9442d0 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文
第二十五条　编制水土保持方案报告书的生产建设项目，生产建设单位应当在项目开工前自行或者委托具备水土保持监测资质的机构，开展水土保持监测工作。并按照水土保持方案确定的监测时段、点位、频次、方法等进行监测。在每季度结束后的五个工作日内，向市、旗县区人民政府水行政主管部门报告水土流失监测情况。
水土流失监测情况应当包括下列主要内容：
（一）水土流失的面积和流失程度；
（二）水土流失防治的具体措施、实施进度和成效；
（三）水土流失存在的问题和其他需要报告的内容。
期限余量 · 「五个工作日内」
-/
def left_ff8081818f19d70e018f52643f151889 := remaining .workday 5
theorem rule_ff8081818f19d70e018f52643f151889 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f52643f151889 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818f19d70e018f52643f151889 .workday 4, left_ff8081818f19d70e018f52643f151889 .workday 5, left_ff8081818f19d70e018f52643f151889 .workday 6, left_ff8081818f19d70e018f52643f151889 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文
第四十七条　违反本条例规定，依法应当封井或者回填的自备井，未按照规定封井或者回填的，由市、旗县区人民政府或者其授权的部门责令封井或者回填，处10万元以上50万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def fine_ff80818199e72d6e019a70d135447dbd := inBand 10000000 50000000
theorem rule_ff80818199e72d6e019a70d135447dbd (fen : Nat) :
    fine_ff80818199e72d6e019a70d135447dbd fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80818199e72d6e019a70d135447dbd 9999999, fine_ff80818199e72d6e019a70d135447dbd 10000000, fine_ff80818199e72d6e019a70d135447dbd 50000000, fine_ff80818199e72d6e019a70d135447dbd 50000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文
第三十一条　违反本条例第二十二条第二款规定，破坏标识标牌的，由属地旗县区人民政府城市管理综合执法部门责令改正，处500元以上2000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff80818191504445019192be11770f17 := inBand 50000 200000
theorem rule_ff80818191504445019192be11770f17 (fen : Nat) :
    fine_ff80818191504445019192be11770f17 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80818191504445019192be11770f17 49999, fine_ff80818191504445019192be11770f17 50000, fine_ff80818191504445019192be11770f17 200000, fine_ff80818191504445019192be11770f17 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文
第二十八条　违反本条例规定，烟花爆竹批发企业在城市建成区内设立储存仓库，或者在许可证载明的仓库以外储存烟花爆竹的，由应急管理部门责令其限期改正，处5000元以上3万元以下的罚款。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def fine_ff8081819ff54ab801a056d364e334a6 := inBand 500000 3000000
theorem rule_ff8081819ff54ab801a056d364e334a6 (fen : Nat) :
    fine_ff8081819ff54ab801a056d364e334a6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a056d364e334a6 499999, fine_ff8081819ff54ab801a056d364e334a6 500000, fine_ff8081819ff54ab801a056d364e334a6 3000000, fine_ff8081819ff54ab801a056d364e334a6 3000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第四十七条　市和旗、县、区人民政府燃气管理部门应当建立投诉举报制度，公开投诉举报信箱或者电子邮箱地址，设置并开通投诉举报电话12345，受理有关燃气服务质量的投诉举报，自收到投诉举报之日起三个工作日内予以答复。
期限余量 · 「自收到投诉举报之日起三个工作日内」
-/
def left_ff8081818c24e05b018caf2c75ad2a35 := remaining .workday 3
theorem rule_ff8081818c24e05b018caf2c75ad2a35 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018caf2c75ad2a35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818c24e05b018caf2c75ad2a35 .workday 2, left_ff8081818c24e05b018caf2c75ad2a35 .workday 3, left_ff8081818c24e05b018caf2c75ad2a35 .workday 4, left_ff8081818c24e05b018caf2c75ad2a35 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文
第二十七条　 病媒生物预防控制服务机构应当自取得营业执照之日起十五日内，向市爱国卫生工作机构备案。市爱国卫生工作机构应当向社会公布病媒生物预防控制服务机构名单。
从事病媒生物预防控制服务的人员，应当经培训合格后方可上岗。
期限余量 · 「自取得营业执照之日起十五日内」
-/
def left_4028abcc612777930161282003126189 := remaining .day 15
theorem rule_4028abcc612777930161282003126189 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282003126189 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282003126189 .day 14, left_4028abcc612777930161282003126189 .day 15, left_4028abcc612777930161282003126189 .day 16, left_4028abcc612777930161282003126189 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文
第二十七条　违反本条例第十八条第二项，第十九条第二项、第三项规定的，由消防救援机构责令改正；拒不改正的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff80818185e7f939018600a41e2a2f68 := inBand 1000000 5000000
theorem rule_ff80818185e7f939018600a41e2a2f68 (fen : Nat) :
    fine_ff80818185e7f939018600a41e2a2f68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818185e7f939018600a41e2a2f68 999999, fine_ff80818185e7f939018600a41e2a2f68 1000000, fine_ff80818185e7f939018600a41e2a2f68 5000000, fine_ff80818185e7f939018600a41e2a2f68 5000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文
第三十二条　对行政处罚决定不服的，可以自知道该具体行政行为之日起六十日内提出行政复议申请；对复议决定不服的，可以在接到复议决定之日起十五日内，向人民法院提起诉讼。法律法规另有规定的除外。
期限余量 · 「自知道该具体行政行为之日起六十日内」
-/
def left_4028abcc612777930161286a465528d7 := remaining .day 60
theorem rule_4028abcc612777930161286a465528d7 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286a465528d7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161286a465528d7 .day 59, left_4028abcc612777930161286a465528d7 .day 60, left_4028abcc612777930161286a465528d7 .day 61, left_4028abcc612777930161286a465528d7 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文
第二十六条　违反本办法第二十一条规定，农业投入品生产者、销售者、使用者未及时回收肥料等农业投入品的包装废弃物或者农用薄膜，或者未及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理的，由市、旗县区人民政府农业农村主管部门责令改正，处5万元以上10万元以下罚款；农业投入品使用者为个人的，可以处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff8081819ff541ea01a056be00604074 := inBand 50000 200000
theorem rule_ff8081819ff541ea01a056be00604074 (fen : Nat) :
    fine_ff8081819ff541ea01a056be00604074 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a056be00604074 49999, fine_ff8081819ff541ea01a056be00604074 50000, fine_ff8081819ff541ea01a056be00604074 200000, fine_ff8081819ff541ea01a056be00604074 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文
第三十七条　违反本条例规定有下列行为之一的，由市、旗县区人民政府水行政主管部门责令限期改正，处5万元以上10万元以下罚款：
（一）直接排放间接冷却水的；
（二）饮料和饮用水生产企业直接排放生产后的尾水的。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff80818199e72c4f019a2d716f8d186f := inBand 5000000 10000000
theorem rule_ff80818199e72c4f019a2d716f8d186f (fen : Nat) :
    fine_ff80818199e72c4f019a2d716f8d186f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80818199e72c4f019a2d716f8d186f 4999999, fine_ff80818199e72c4f019a2d716f8d186f 5000000, fine_ff80818199e72c4f019a2d716f8d186f 10000000, fine_ff80818199e72c4f019a2d716f8d186f 10000001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文
第二十六条　违反本条例第二十四条规定的，由属地区人民政府城市管理综合执法部门予以警告，责令改正，可以并处200元以上2000元以下的罚款；对组织实施的单位和个人处3000元以上3万元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def fine_ff808181927f093101929d662a5a518a := inBand 20000 200000
theorem rule_ff808181927f093101929d662a5a518a (fen : Nat) :
    fine_ff808181927f093101929d662a5a518a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181927f093101929d662a5a518a 19999, fine_ff808181927f093101929d662a5a518a 20000, fine_ff808181927f093101929d662a5a518a 200000, fine_ff808181927f093101929d662a5a518a 200001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文
第二十九条　违反本条例第二十三条第二项规定，在长城上放养牲畜的，由市人民政府文物主管部门或者长城所在地旗县区人民政府文物主管部门责令改正，给予警告；情节严重的，对个人并处1000元以上5000元以下的罚款，对单位并处1万元以上5万元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_ff808181842c261c018543d6ec5e4fa6 := inBand 100000 500000
theorem rule_ff808181842c261c018543d6ec5e4fa6 (fen : Nat) :
    fine_ff808181842c261c018543d6ec5e4fa6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181842c261c018543d6ec5e4fa6 99999, fine_ff808181842c261c018543d6ec5e4fa6 100000, fine_ff808181842c261c018543d6ec5e4fa6 500000, fine_ff808181842c261c018543d6ec5e4fa6 500001) =
    (false, true, true, false) := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第三十五条　违反本条例规定，院前医疗急救机构未按照规定配备急救人员的，由卫生健康主管部门责令改正，处2000元以上1万元以下的罚款；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def fine_ff8081819aedd63e019b48cfb225681b := inBand 200000 1000000
theorem rule_ff8081819aedd63e019b48cfb225681b (fen : Nat) :
    fine_ff8081819aedd63e019b48cfb225681b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819aedd63e019b48cfb225681b 199999, fine_ff8081819aedd63e019b48cfb225681b 200000, fine_ff8081819aedd63e019b48cfb225681b 1000000, fine_ff8081819aedd63e019b48cfb225681b 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
