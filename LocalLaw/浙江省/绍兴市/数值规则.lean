import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文
第十七条　养护人发现古榧树死亡的，应当及时报告当地林业行政主管部门。当地林业行政主管部门应当自接到报告之日起十个工作日内组织专业技术人员进行现场核实，按照规定由相应林业行政主管部门予以注销。
任何单位和个人不得擅自砍伐或者处理已死亡的古榧树。已死亡但具有重要历史、文化、景观、科研等特殊价值或者重要纪念意义的古榧树，可以采取相关措施消除安全隐患后予以保留。
期限余量 · 「自接到报告之日起十个工作日内」
-/
def left_2c90e5bb681ce12801685ad068de0f91 := remaining .workday 10
theorem rule_2c90e5bb681ce12801685ad068de0f91 (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce12801685ad068de0f91 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5bb681ce12801685ad068de0f91 .workday 9, left_2c90e5bb681ce12801685ad068de0f91 .workday 10, left_2c90e5bb681ce12801685ad068de0f91 .workday 11, left_2c90e5bb681ce12801685ad068de0f91 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文
第四十五条　违反本条例第十五条第三款规定，擅自设置、移动、遮挡、涂改或者损毁由越城区人民政府依法设置的保护标志的，由越城区综合行政执法部门责令限期改正，逾期不改正的，对单位处二千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_2c90e5ba681ce0d401685adc47650fea := inBand 200000 2000000
theorem rule_2c90e5ba681ce0d401685adc47650fea (fen : Nat) :
    fine_2c90e5ba681ce0d401685adc47650fea fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_2c90e5ba681ce0d401685adc47650fea 199999, fine_2c90e5ba681ce0d401685adc47650fea 200000, fine_2c90e5ba681ce0d401685adc47650fea 2000000, fine_2c90e5ba681ce0d401685adc47650fea 2000001) =
    (false, true, true, false) := by decide

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文
第四十七条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161281080bb50e2 := remaining .day 15
theorem rule_4028abcc612777930161281080bb50e2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281080bb50e2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161281080bb50e2 .day 14, left_4028abcc612777930161281080bb50e2 .day 15, left_4028abcc612777930161281080bb50e2 .day 16, left_4028abcc612777930161281080bb50e2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文
第三十二条　违反本条例第十二条第三款规定，涂污、毁损或者擅自移动、拆除名人文化资源保护标识的，由文化旅游主管部门责令改正，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80818199e72d6e019a13f3b020637d := inBand 20000 200000
theorem rule_ff80818199e72d6e019a13f3b020637d (fen : Nat) :
    fine_ff80818199e72d6e019a13f3b020637d fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818199e72d6e019a13f3b020637d 19999, fine_ff80818199e72d6e019a13f3b020637d 20000, fine_ff80818199e72d6e019a13f3b020637d 200000, fine_ff80818199e72d6e019a13f3b020637d 200001) =
    (false, true, true, false) := by decide

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文
第四十七条　违反本条例第二十三条第二款规定，建设单位或者运营单位未开展保护区日常巡查的，或者发现有危及或者可能危及城市轨道交通建设、运营安全的行为未报告的，由住房和城乡建设部门或者交通运输部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817ddb134a017de1783ca80f51 := inBand 1000000 10000000
theorem rule_ff8081817ddb134a017de1783ca80f51 (fen : Nat) :
    fine_ff8081817ddb134a017de1783ca80f51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817ddb134a017de1783ca80f51 999999, fine_ff8081817ddb134a017de1783ca80f51 1000000, fine_ff8081817ddb134a017de1783ca80f51 10000000, fine_ff8081817ddb134a017de1783ca80f51 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文
第三十四条　违反本条例第二十一条第一款规定，未与生态环境主管部门实行信息联网，或者未传输机动车排放控制系统维修、排放检验等信息的，由生态环境主管部门责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff54ab801a06b37cbc33373 := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a06b37cbc33373 (fen : Nat) :
    fine_ff8081819ff54ab801a06b37cbc33373 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06b37cbc33373 999999, fine_ff8081819ff54ab801a06b37cbc33373 1000000, fine_ff8081819ff54ab801a06b37cbc33373 5000000, fine_ff8081819ff54ab801a06b37cbc33373 5000001) =
    (false, true, true, false) := by decide

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文
第二十八条　违反本条例第十四条第三款规定，擅自设置、移动、遮挡、涂改或者损毁大运河世界文化遗产标志、边界界桩和市文物主管部门依照本条例设置的保护标志的，由文物主管部门责令限期改正，逾期不改正的，对单位处二千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8080816e885374016e9207a4d07437 := inBand 200000 2000000
theorem rule_ff8080816e885374016e9207a4d07437 (fen : Nat) :
    fine_ff8080816e885374016e9207a4d07437 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8080816e885374016e9207a4d07437 199999, fine_ff8080816e885374016e9207a4d07437 200000, fine_ff8080816e885374016e9207a4d07437 2000000, fine_ff8080816e885374016e9207a4d07437 2000001) =
    (false, true, true, false) := by decide

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文
第三十七条　违反本条例第十条第三款规定，未经批准擅自拆除居家养老服务用房的，由民政部门责令限期改正；逾期不改正的，处五万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081817cbae2b2017cc0ba561f1b52 := inBand 5000000 50000000
theorem rule_ff8081817cbae2b2017cc0ba561f1b52 (fen : Nat) :
    fine_ff8081817cbae2b2017cc0ba561f1b52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817cbae2b2017cc0ba561f1b52 4999999, fine_ff8081817cbae2b2017cc0ba561f1b52 5000000, fine_ff8081817cbae2b2017cc0ba561f1b52 50000000, fine_ff8081817cbae2b2017cc0ba561f1b52 50000001) =
    (false, true, true, false) := by decide

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文
第十六条　禁止在道路两侧和公共场地擅自堆放有碍市容的物品。
违反前款规定的，责令限期清理；逾期不清理的，处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def fine_ff8081819ff54a6401a06b38189b0f90 := inBand 5000 50000
theorem rule_ff8081819ff54a6401a06b38189b0f90 (fen : Nat) :
    fine_ff8081819ff54a6401a06b38189b0f90 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a06b38189b0f90 4999, fine_ff8081819ff54a6401a06b38189b0f90 5000, fine_ff8081819ff54a6401a06b38189b0f90 50000, fine_ff8081819ff54a6401a06b38189b0f90 50001) =
    (false, true, true, false) := by decide

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文
第三十八条　违反本条例第八条第四项规定，在行驶的车辆内向外抛掷物品，由公安机关交通管理部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_4028abcc612777930161282f18c17287 := inBand 5000 20000
theorem rule_4028abcc612777930161282f18c17287 (fen : Nat) :
    fine_4028abcc612777930161282f18c17287 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc612777930161282f18c17287 4999, fine_4028abcc612777930161282f18c17287 5000, fine_4028abcc612777930161282f18c17287 20000, fine_4028abcc612777930161282f18c17287 20001) =
    (false, true, true, false) := by decide

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文
第三十四条　乡镇人民政府、街道办事处应当依照有关规定为建房村民提供免费建筑放样服务，组织开展基槽验线。未经基槽验线合格的，不得继续施工。
乡镇人民政府、街道办事处应当对建房村民实施乡村建设规划许可的情况进行监督检查，并在建房现场设置规划公示牌。
农村住房建设竣工后，乡镇人民政府、街道办事处应当自受理申请之日起十个工作日内组织相关人员进行用地和规划核实，出具核实文件。建房村民凭用地和规划核实文件方可申请办理不动产登记。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff808081752661b101752af6319004ce := remaining .workday 10
theorem rule_ff808081752661b101752af6319004ce (used : Nat) :
    (∃ r : Int, left_ff808081752661b101752af6319004ce .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081752661b101752af6319004ce .workday 9, left_ff808081752661b101752af6319004ce .workday 10, left_ff808081752661b101752af6319004ce .workday 11, left_ff808081752661b101752af6319004ce .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文
第三十三条　违反本条例第九条第一款规定，擅自取用地表水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a06b3841970f91 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a06b3841970f91 (fen : Nat) :
    fine_ff8081819ff54a6401a06b3841970f91 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06b3841970f91 4999999, fine_ff8081819ff54a6401a06b3841970f91 5000000, fine_ff8081819ff54a6401a06b3841970f91 10000000, fine_ff8081819ff54a6401a06b3841970f91 10000001) =
    (false, true, true, false) := by decide

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文
第三十条　违反本条例第十七条第二款第一项规定，擅自设置、移动、拆除、涂改、损毁资源标志的，由文化旅游主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80818187c29b1401881ea0a731477a := inBand 20000 200000
theorem rule_ff80818187c29b1401881ea0a731477a (fen : Nat) :
    fine_ff80818187c29b1401881ea0a731477a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818187c29b1401881ea0a731477a 19999, fine_ff80818187c29b1401881ea0a731477a 20000, fine_ff80818187c29b1401881ea0a731477a 200000, fine_ff80818187c29b1401881ea0a731477a 200001) =
    (false, true, true, false) := by decide

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文
第十六条　首次业主大会会议应当自筹备组成立之日起九十日内召开，表决通过业主大会议事规则和管理规约，成立业主大会，选举产生业主委员会。
首次业主大会会议未能表决通过业主大会议事规则和管理规约的，筹备组的工作期限延长九十日；到期仍未表决通过的，筹备组予以解散，由街道办事处、乡镇人民政府指导业主另行成立筹备组筹备首次业主大会会议。
期限余量 · 「自筹备组成立之日起九十日内」
-/
def left_ff8081819dba131e019dce087dc63bfa := remaining .day 90
theorem rule_ff8081819dba131e019dce087dc63bfa (used : Nat) :
    (∃ r : Int, left_ff8081819dba131e019dce087dc63bfa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081819dba131e019dce087dc63bfa .day 89, left_ff8081819dba131e019dce087dc63bfa .day 90, left_ff8081819dba131e019dce087dc63bfa .day 91, left_ff8081819dba131e019dce087dc63bfa .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文
第二十一条　违反本规定第十条第三款规定，施工单位不履行保修义务或者拖延履行保修义务的，由建设部门责令改正，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def fine_ff8081818c24e05b018c6c6a0e4e5300 := inBand 10000000 20000000
theorem rule_ff8081818c24e05b018c6c6a0e4e5300 (fen : Nat) :
    fine_ff8081818c24e05b018c6c6a0e4e5300 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081818c24e05b018c6c6a0e4e5300 9999999, fine_ff8081818c24e05b018c6c6a0e4e5300 10000000, fine_ff8081818c24e05b018c6c6a0e4e5300 20000000, fine_ff8081818c24e05b018c6c6a0e4e5300 20000001) =
    (false, true, true, false) := by decide

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文
第二十九条　转让人转让绍兴老字号的，应当自转让之日起三十日内向市商务主管部门报告。
受让人可以在绍兴老字号受让之日起三十日内向市商务主管部门申请变更。市商务主管部门应当会同有关部门，在接到申请变更之日起三十日内进行审核。符合认定要求的，应当及时变更并向社会公布；不符合认定要求或者不在规定时间内申请变更的，取消绍兴老字号称号并向社会公布。
期限余量 · 「自转让之日起三十日内」
-/
def left_ff808181927f0e7b01965795959156c3 := remaining .day 30
theorem rule_ff808181927f0e7b01965795959156c3 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01965795959156c3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b01965795959156c3 .day 29, left_ff808181927f0e7b01965795959156c3 .day 30, left_ff808181927f0e7b01965795959156c3 .day 31, left_ff808181927f0e7b01965795959156c3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
