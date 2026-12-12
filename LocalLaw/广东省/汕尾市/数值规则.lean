import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文
第十五条　市公共信用信息平台上的失信信息在披露期限内，企业主动纠正其失信行为、消除不良影响的，可以按照规定通过作出信用承诺、完成信用整改、通过信用核查、接受专题培训、提交信用报告、参加公益慈善等方式开展信用修复，向发展改革主管部门或者作出失信行为认定的单位申请信用修复。
符合企业信用修复规定的，应当自收到申请之日起十个工作日内予以修复，并告知企业；情况复杂的，经接收单位负责人批准可以适当延长处理期限，但自收到申请之日起累计不得超过二十个工作日。修复完成后，应当按照规定及时终止实施惩戒措施。
法律、法规和国家规定不予修复的，执行其规定。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff8081817cbae2b2017cc1b6454427a6 := remaining .workday 10
theorem rule_ff8081817cbae2b2017cc1b6454427a6 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae2b2017cc1b6454427a6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817cbae2b2017cc1b6454427a6 .workday 9, left_ff8081817cbae2b2017cc1b6454427a6 .workday 10, left_ff8081817cbae2b2017cc1b6454427a6 .workday 11, left_ff8081817cbae2b2017cc1b6454427a6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文
第三十三条　违反本条例第二十四条规定，未按照有关规定制定应急预案并备案或者未按照有关规定配备应急设备的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181a1cf000801a20b38be201338 := inBand 1000000 5000000
theorem rule_ff808181a1cf000801a20b38be201338 (fen : Nat) :
    fine_ff808181a1cf000801a20b38be201338 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1cf000801a20b38be201338 999999, fine_ff808181a1cf000801a20b38be201338 1000000, fine_ff808181a1cf000801a20b38be201338 5000000, fine_ff808181a1cf000801a20b38be201338 5000001) =
    (false, true, true, false) := by decide

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文
第三十条　违反本条例第十五条规定，生活垃圾分类投放管理责任人未履行管理责任的，由市、县级市容和环境卫生主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181a1cf04ce01a20b30eea565be := inBand 100000 1000000
theorem rule_ff808181a1cf04ce01a20b30eea565be (fen : Nat) :
    fine_ff808181a1cf04ce01a20b30eea565be fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20b30eea565be 99999, fine_ff808181a1cf04ce01a20b30eea565be 100000, fine_ff808181a1cf04ce01a20b30eea565be 1000000, fine_ff808181a1cf04ce01a20b30eea565be 1000001) =
    (false, true, true, false) := by decide

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文
第五十条　违反市容管理行为的，按下列规定予以处罚：
（一）违反本条例第二十一条规定的，责令限期清理；逾期不清理的，可以处五十元以上二百元以下罚款。
（二）违反本条例第二十二条规定的，责令改正；拒不改正的，可以处五百元以上二千元以下罚款。
（三）违反本条例第二十三条规定的，责令改正；拒不改正的，可以处五十元以上二百元以下罚款。
（四）违反本条例第二十四条规定的，责令限期清理、拆除，逾期未清理、拆除的，依法强制清理、拆除。对擅自在道路两侧和其他公共场所堆放物料，搭建建（构）筑物或者其他设施的，并可以处五千元以上二万元以下罚款；对经批准临时占用道路两侧和其他公共场所，在建设或者活动结束后未及时拆除、清理临时设置的设施和产生的废弃物的，并可以处五百元以上二千元以下罚款。
（五）违反本条例第二十五条第一款第一至四项和第二款规定的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。违反第一款第五项规定的，责令纠正违法行为，限期清理、拆除或者采取补救措施，并可以处五百元以上五千元以下罚款。
（六）违反本条例第二十六条规定，车辆运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料，没有采取密闭、覆盖或者其他有效措施，责令改正，处二千元以上二万元以下罚款。拒不改正的，车辆不得上道路行驶。
（七）违反本条例第二十七条第一款规定的，责令限期改造或者拆除；逾期不改造或者拆除的，处五百元以上五千元以下罚款。违反第二款规定的，责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
（八）违反本条例第二十八条规定的，责令限期纠正违法行为、采取补救措施，并可以处警告、五十元以上五百元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181a1cf065401a20b2c109c60f0 := inBand 1000000 10000000
theorem rule_ff808181a1cf065401a20b2c109c60f0 (fen : Nat) :
    fine_ff808181a1cf065401a20b2c109c60f0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1cf065401a20b2c109c60f0 999999, fine_ff808181a1cf065401a20b2c109c60f0 1000000, fine_ff808181a1cf065401a20b2c109c60f0 10000000, fine_ff808181a1cf065401a20b2c109c60f0 10000001) =
    (false, true, true, false) := by decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文
第三十六条　有下列情形之一的，城市管理行政主管部门和有关部门可以书面通知具有相应法定职权的有关部门或单位协助：
（一）单独行使职权不能实现管理目的；
（二）不能通过自行调查取得所需资料的；
（三）所需要的文书、资料、信息为有关部门或单位掌握的；
（四）需要有关部门或单位依法对专门性问题进行认定、解释或者作出技术鉴定的；
（五）需要请求协助的其他情形。
有关部门或单位应当履行协助义务，不能提供协助的，应当在二个工作日内书面回复城市管理行政主管部门和有关部门并说明理由。
期限余量 · 「二个工作日内」
-/
def left_ff808181a1cf065401a20b27d8b060b5 := remaining .workday 2
theorem rule_ff808181a1cf065401a20b27d8b060b5 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf065401a20b27d8b060b5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff808181a1cf065401a20b27d8b060b5 .workday 1, left_ff808181a1cf065401a20b27d8b060b5 .workday 2, left_ff808181a1cf065401a20b27d8b060b5 .workday 3, left_ff808181a1cf065401a20b27d8b060b5 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文
第二十一条　公安机关应当会同住房和城乡建设管理部门、镇人民政府、街道办事处建立信息通报和数据共享机制。
镇人民政府或者街道办事处应当自居住出租房屋信息登记之日起三个工作日内指派工作人员对居住出租房屋进行安全检查，并一次性书面告知出租人、承租人应当遵守的规定和居住出租房屋的安全要求。经检查，发现居住出租房屋存在安全隐患的，应当书面一次性告知出租人，督促及时整改或者通报有关部门依法处理。现场检查工作人员应当出示工作证件。
期限余量 · 「自居住出租房屋信息登记之日起三个工作日内」
-/
def left_ff80808176d83e4a0176e1c164d30e84 := remaining .workday 3
theorem rule_ff80808176d83e4a0176e1c164d30e84 (used : Nat) :
    (∃ r : Int, left_ff80808176d83e4a0176e1c164d30e84 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808176d83e4a0176e1c164d30e84 .workday 2, left_ff80808176d83e4a0176e1c164d30e84 .workday 3, left_ff80808176d83e4a0176e1c164d30e84 .workday 4, left_ff80808176d83e4a0176e1c164d30e84 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文
第二十七条　违反本条例第十五条第五项规定，排放油类、酸碱液体等有毒有害废液的，由生态环境主管部门责令改正，处五万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181a1cf065401a20b3cb8dc6237 := inBand 5000000 50000000
theorem rule_ff808181a1cf065401a20b3cb8dc6237 (fen : Nat) :
    fine_ff808181a1cf065401a20b3cb8dc6237 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181a1cf065401a20b3cb8dc6237 4999999, fine_ff808181a1cf065401a20b3cb8dc6237 5000000, fine_ff808181a1cf065401a20b3cb8dc6237 50000000, fine_ff808181a1cf065401a20b3cb8dc6237 50000001) =
    (false, true, true, false) := by decide

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文
第四十八条　违反本条例第三十六条规定，在禁止焚烧的区域和时段露天焚烧秸秆和落叶等物质的，由生态环境主管部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff808181a1cf04ce01a20b454d4a679a := inBand 50000 200000
theorem rule_ff808181a1cf04ce01a20b454d4a679a (fen : Nat) :
    fine_ff808181a1cf04ce01a20b454d4a679a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20b454d4a679a 49999, fine_ff808181a1cf04ce01a20b454d4a679a 50000, fine_ff808181a1cf04ce01a20b454d4a679a 200000, fine_ff808181a1cf04ce01a20b454d4a679a 200001) =
    (false, true, true, false) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文
第三十条　违反本条例第十四条第三款规定，畜禽养殖场未采取有效措施造成水生态环境污染的，由生态环境主管部门责令停止违法行为，限期采取治理措施消除污染，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181a1cf065401a20b3fd31d628b := inBand 1000000 5000000
theorem rule_ff808181a1cf065401a20b3fd31d628b (fen : Nat) :
    fine_ff808181a1cf065401a20b3fd31d628b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1cf065401a20b3fd31d628b 999999, fine_ff808181a1cf065401a20b3fd31d628b 1000000, fine_ff808181a1cf065401a20b3fd31d628b 5000000, fine_ff808181a1cf065401a20b3fd31d628b 5000001) =
    (false, true, true, false) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文
第二十九条　违反本条例第十四条、第十七条第一款、第十八条、第十九条第一款规定，在海域超越批准的地点和范围、开采期限、超过批准的开采总量开采海砂的，由海洋综合执法机构责令改正，依照《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《中华人民共和国海域使用管理法》等法律法规的规定予以处罚。构成犯罪的，依法追究刑事责任。
违反本条例第二十条规定，未向购砂者按船次发放海砂来源证明单的，或者未持有海砂来源证明单运输海砂的，由海洋综合执法机构以及其他负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181a1cf000801a20b35344d12df := inBand 5000000 50000000
theorem rule_ff808181a1cf000801a20b35344d12df (fen : Nat) :
    fine_ff808181a1cf000801a20b35344d12df fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181a1cf000801a20b35344d12df 4999999, fine_ff808181a1cf000801a20b35344d12df 5000000, fine_ff808181a1cf000801a20b35344d12df 50000000, fine_ff808181a1cf000801a20b35344d12df 50000001) =
    (false, true, true, false) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文
第三十四条　供电企业应当按照国家和省有关优化营商环境的要求，精简用电报装环节、压缩业务办理时限、创新服务渠道、推动用电业务线上办理，提高项目建设效率，并履行以下职责：
（一）在营业场所醒目位置公示用电办理程序、服务规范、收费项目和标准，优化售电与缴费的网点和方式；
（二）为用户提供电量、电价、电费以及相关事项的查询服务。用户对查询结果有异议的，供电企业应当自提出异议之日起三个工作日内予以答复和处理。
小区物业服务企业、代收电费单位和受供电企业委托的转供电单位不得擅自对用户拉闸停电，不得提高电价或者加收其他费用。
期限余量 · 「自提出异议之日起三个工作日内」
-/
def left_ff80808177e757ac0178000295df197b := remaining .workday 3
theorem rule_ff80808177e757ac0178000295df197b (used : Nat) :
    (∃ r : Int, left_ff80808177e757ac0178000295df197b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808177e757ac0178000295df197b .workday 2, left_ff80808177e757ac0178000295df197b .workday 3, left_ff80808177e757ac0178000295df197b .workday 4, left_ff80808177e757ac0178000295df197b .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文
第十三条　县级人民政府应当在红色资源保护名录公布之日起九十日内，对列入保护名录的不可移动红色资源，设置红色资源保护单位标志。
保护单位标志制作标准由市文化行政主管部门统一规定。
任何单位和个人不得涂划、损毁或者擅自移动、拆除红色资源保护单位标志。
期限余量 · 「九十日内」
-/
def left_ff80808174915f360174a055fb0e084e := remaining .day 90
theorem rule_ff80808174915f360174a055fb0e084e (used : Nat) :
    (∃ r : Int, left_ff80808174915f360174a055fb0e084e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80808174915f360174a055fb0e084e .day 89, left_ff80808174915f360174a055fb0e084e .day 90, left_ff80808174915f360174a055fb0e084e .day 91, left_ff80808174915f360174a055fb0e084e .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
