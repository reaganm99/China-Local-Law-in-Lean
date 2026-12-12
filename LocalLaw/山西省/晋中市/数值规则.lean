import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文
第三十一条　建设单位未按照中小学校、幼儿园布局专项规划进行建设，擅自改变中小学校、幼儿园建设用地用途的，由规划和自然资源部门责令交还土地，并处非法占用土地每平方米十元以上三十元以下罚款。
罚款区间 · 「十元以上三十元以下罚款」
-/
def fine_ff80808177e75f8801788b437cec3ef4 := inBand 1000 3000
theorem rule_ff80808177e75f8801788b437cec3ef4 (fen : Nat) :
    fine_ff80808177e75f8801788b437cec3ef4 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (fine_ff80808177e75f8801788b437cec3ef4 999, fine_ff80808177e75f8801788b437cec3ef4 1000, fine_ff80808177e75f8801788b437cec3ef4 3000, fine_ff80808177e75f8801788b437cec3ef4 3001) =
    (false, true, true, false) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第十九条　公安机关应当自收到养犬申请之日起二个工作日内作出是否准予登记的决定。符合条件的，予以登记，并对犬只植入电子标识，核发养犬登记证、犬牌；不符合条件的，不予登记，并书面说明理由。
期限余量 · 「自收到养犬申请之日起二个工作日内」
-/
def left_ff80808175265dd401769775058a1a79 := remaining .workday 2
theorem rule_ff80808175265dd401769775058a1a79 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401769775058a1a79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80808175265dd401769775058a1a79 .workday 1, left_ff80808175265dd401769775058a1a79 .workday 2, left_ff80808175265dd401769775058a1a79 .workday 3, left_ff80808175265dd401769775058a1a79 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文
第十九条　建房人应当在竣工验收后三十日内将建房资料报乡（镇）人民政府存档。
期限余量 · 「三十日内」
-/
def left_ff8081817fc0f3b7017fd394d8ff575e := remaining .day 30
theorem rule_ff8081817fc0f3b7017fd394d8ff575e (used : Nat) :
    (∃ r : Int, left_ff8081817fc0f3b7017fd394d8ff575e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817fc0f3b7017fd394d8ff575e .day 29, left_ff8081817fc0f3b7017fd394d8ff575e .day 30, left_ff8081817fc0f3b7017fd394d8ff575e .day 31, left_ff8081817fc0f3b7017fd394d8ff575e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文
第二十三条　违反本条例第十三条第一项、第二项规定，开（围）垦、填埋自然湿地的，由市、县（市、区）人民政府林业等有关主管部门按照职责分工责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818a1cb546018a83a2e46d27b7 := inBand 50000 500000
theorem rule_ff8081818a1cb546018a83a2e46d27b7 (fen : Nat) :
    fine_ff8081818a1cb546018a83a2e46d27b7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818a1cb546018a83a2e46d27b7 49999, fine_ff8081818a1cb546018a83a2e46d27b7 50000, fine_ff8081818a1cb546018a83a2e46d27b7 500000, fine_ff8081818a1cb546018a83a2e46d27b7 500001) =
    (false, true, true, false) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第二十七条　建设单位申请接入集中供热管网的，应当于当年6月30日前向供热企业提出书面用热申请。
供热企业应当自接到用热申请之日起五个工作日内，作出是否同意的书面回复。同意接入的，按照相关流程办理手续；不同意接入的，应当告知原因。
期限余量 · 「自接到用热申请之日起五个工作日内」
-/
def left_ff8081818bd2739d018beabd6e70597a := remaining .workday 5
theorem rule_ff8081818bd2739d018beabd6e70597a (used : Nat) :
    (∃ r : Int, left_ff8081818bd2739d018beabd6e70597a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818bd2739d018beabd6e70597a .workday 4, left_ff8081818bd2739d018beabd6e70597a .workday 5, left_ff8081818bd2739d018beabd6e70597a .workday 6, left_ff8081818bd2739d018beabd6e70597a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文
第三十二条　违反本条例规定，未经有关主管部门批准，擅自对红色文化遗址进行重大修缮的，由县人民政府文物或者退役军人事务行政主管部门责令改正，通报批评；造成严重后果，导致红色文化遗址损毁或者主体结构及其附属设施改变的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff808181927f09310193059e4bd477d6 := inBand 5000000 50000000
theorem rule_ff808181927f09310193059e4bd477d6 (fen : Nat) :
    fine_ff808181927f09310193059e4bd477d6 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181927f09310193059e4bd477d6 4999999, fine_ff808181927f09310193059e4bd477d6 5000000, fine_ff808181927f09310193059e4bd477d6 50000000, fine_ff808181927f09310193059e4bd477d6 50000001) =
    (false, true, true, false) := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第三十二条　违反本条例第二十二条规定，矿山企业未采取有效措施防治扬尘污染的，由市、县（市、区）生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808081713927d10171a64365900a7f := inBand 1000000 10000000
theorem rule_ff808081713927d10171a64365900a7f (fen : Nat) :
    fine_ff808081713927d10171a64365900a7f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081713927d10171a64365900a7f 999999, fine_ff808081713927d10171a64365900a7f 1000000, fine_ff808081713927d10171a64365900a7f 10000000, fine_ff808081713927d10171a64365900a7f 10000001) =
    (false, true, true, false) := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第四十四条　违反本条例第二十二条规定的，由公安部门给予警告，警告后不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8080816fbc57c1017106735505786c := inBand 20000 50000
theorem rule_ff8080816fbc57c1017106735505786c (fen : Nat) :
    fine_ff8080816fbc57c1017106735505786c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8080816fbc57c1017106735505786c 19999, fine_ff8080816fbc57c1017106735505786c 20000, fine_ff8080816fbc57c1017106735505786c 50000, fine_ff8080816fbc57c1017106735505786c 50001) =
    (false, true, true, false) := by decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文
第十五条　禁煤区内燃煤电厂、集中供热站和原料用煤单位应当建立煤炭及其制品购销管理档案，并自采购合同签订或者变更之日起十五日内，将采购数量和煤质信息报送所在地县级人民政府能源主管部门。
报送的信息应当全面真实准确，不得弄虚作假。
期限余量 · 「自采购合同签订或者变更之日起十五日内」
-/
def left_2c90e5ba692e7f820169dbdd00d66ddd := remaining .day 15
theorem rule_2c90e5ba692e7f820169dbdd00d66ddd (used : Nat) :
    (∃ r : Int, left_2c90e5ba692e7f820169dbdd00d66ddd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba692e7f820169dbdd00d66ddd .day 14, left_2c90e5ba692e7f820169dbdd00d66ddd .day 15, left_2c90e5ba692e7f820169dbdd00d66ddd .day 16, left_2c90e5ba692e7f820169dbdd00d66ddd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文
第三十条　违反本条例规定，在已实行生活垃圾分类管理的区域，管理责任人未按照分类目录和分类指引投放指南设置生活垃圾分类投放点或者收集容器的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff808181968021090196ad97a00c04fa := inBand 500000 3000000
theorem rule_ff808181968021090196ad97a00c04fa (fen : Nat) :
    fine_ff808181968021090196ad97a00c04fa fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181968021090196ad97a00c04fa 499999, fine_ff808181968021090196ad97a00c04fa 500000, fine_ff808181968021090196ad97a00c04fa 3000000, fine_ff808181968021090196ad97a00c04fa 3000001) =
    (false, true, true, false) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第十条　本市电动自行车实行实名登记制度。电动自行车所有人应当自购买之日起三十日内，向户籍所在地或者居住地公安机关交通管理部门申请办理注册登记，逾期未注册登记的，不得上道路行驶。
首次注册登记不收取费用。
电动自行车证、号牌丢失或者损毁的，电动自行车所有人应当向公安机关交通管理部门申请补领或者换领。补领、换领电动自行车证、号牌的工本费，由电动自行车所有人承担。
期限余量 · 「自行车所有人应当自购买之日起三十日内」
-/
def left_ff80818187c2962001882caea9ef0dd1 := remaining .day 30
theorem rule_ff80818187c2962001882caea9ef0dd1 (used : Nat) :
    (∃ r : Int, left_ff80818187c2962001882caea9ef0dd1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818187c2962001882caea9ef0dd1 .day 29, left_ff80818187c2962001882caea9ef0dd1 .day 30, left_ff80818187c2962001882caea9ef0dd1 .day 31, left_ff80818187c2962001882caea9ef0dd1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第三十七条　违反本条例规定，公众聚集场所电梯或者住宅电梯未安装视频监控设施的，由市、县（市、区）人民政府市场监督管理部门责令限期改正；逾期未改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081818c24da9e018cce699732132a := inBand 200000 500000
theorem rule_ff8081818c24da9e018cce699732132a (fen : Nat) :
    fine_ff8081818c24da9e018cce699732132a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081818c24da9e018cce699732132a 199999, fine_ff8081818c24da9e018cce699732132a 200000, fine_ff8081818c24da9e018cce699732132a 500000, fine_ff8081818c24da9e018cce699732132a 500001) =
    (false, true, true, false) := by decide

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文
第十三条　在禁止燃放烟花爆竹的区域和地点燃放烟花爆竹，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808081713927d10171527187821476 := inBand 10000 50000
theorem rule_ff808081713927d10171527187821476 (fen : Nat) :
    fine_ff808081713927d10171527187821476 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081713927d10171527187821476 9999, fine_ff808081713927d10171527187821476 10000, fine_ff808081713927d10171527187821476 50000, fine_ff808081713927d10171527187821476 50001) =
    (false, true, true, false) := by decide

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文
第二十八条　违反本条例规定，涂改、擅自移动集中式饮用水水源保护区界标、警示标志、宣传牌等标识或者隔离、监控等设施设备的，由生态环境主管部门责令限期改正；逾期不改正的，处三千元以上五千元以下的罚款；造成损失的，依法赔偿损失。
损毁集中式饮用水水源保护区界标、警示标志、宣传牌等标识或者隔离、监控等设施设备的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五千元以下的罚款」
-/
def fine_ff808181927f093101940748f1ef286e := inBand 300000 500000
theorem rule_ff808181927f093101940748f1ef286e (fen : Nat) :
    fine_ff808181927f093101940748f1ef286e fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff808181927f093101940748f1ef286e 299999, fine_ff808181927f093101940748f1ef286e 300000, fine_ff808181927f093101940748f1ef286e 500000, fine_ff808181927f093101940748f1ef286e 500001) =
    (false, true, true, false) := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第二十三条　违反本条例规定，未取得经营权，擅自从事餐厨废弃物的收集、运输和处理活动的，由市容环境卫生行政执法部门责令停止违法行为，没收违法所得，并可对单位处以一万元以上三万元以下罚款，对个人处以一千元以上三千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5bb692e81550169db78f8966f0a := inBand 1000000 3000000
theorem rule_2c90e5bb692e81550169db78f8966f0a (fen : Nat) :
    fine_2c90e5bb692e81550169db78f8966f0a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb692e81550169db78f8966f0a 999999, fine_2c90e5bb692e81550169db78f8966f0a 1000000, fine_2c90e5bb692e81550169db78f8966f0a 3000000, fine_2c90e5bb692e81550169db78f8966f0a 3000001) =
    (false, true, true, false) := by decide

/- 《晋中市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1
原文
第七条　餐饮服务提供者违反本规定，未为其从业人员免费提供清洁的口罩或者其从业人员未按照规定佩戴口罩的，由市场监督管理部门责令改正；拒不改正的，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff80818198a7eafa01994c26307d63e1 := inBand 5000 50000
theorem rule_ff80818198a7eafa01994c26307d63e1 (fen : Nat) :
    fine_ff80818198a7eafa01994c26307d63e1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff80818198a7eafa01994c26307d63e1 4999, fine_ff80818198a7eafa01994c26307d63e1 5000, fine_ff80818198a7eafa01994c26307d63e1 50000, fine_ff80818198a7eafa01994c26307d63e1 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
