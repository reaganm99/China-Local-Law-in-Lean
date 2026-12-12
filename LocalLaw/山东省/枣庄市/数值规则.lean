import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文
第三十九条　相关经营者违反本条例第三十一条第三款规定的，由公安、市场监督管理等部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销相关许可证，可以并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819aedd759019b35685d6130af := inBand 5000000 50000000
theorem rule_ff8081819aedd759019b35685d6130af (fen : Nat) :
    fine_ff8081819aedd759019b35685d6130af fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819aedd759019b35685d6130af 4999999, fine_ff8081819aedd759019b35685d6130af 5000000, fine_ff8081819aedd759019b35685d6130af 50000000, fine_ff8081819aedd759019b35685d6130af 50000001) =
    (false, true, true, false) := by decide

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文
第九条　实行新开办企业营业执照申领、印章刻制、涉税业务办理、预约银行开户、社保登记、住房公积金缴存登记等一网填报、合并申请、一次办理。除依法需要实质审查、前置许可或者涉及金融业务外，开办手续应当在一个工作日内办结。
期限余量 · 「一个工作日内」
-/
def left_ff808181927f0e7b0196482258451906 := remaining .workday 1
theorem rule_ff808181927f0e7b0196482258451906 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196482258451906 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f0e7b0196482258451906 .workday 0, left_ff808181927f0e7b0196482258451906 .workday 1, left_ff808181927f0e7b0196482258451906 .workday 2, left_ff808181927f0e7b0196482258451906 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第三十五条　违反本条例第十八条第二款规定，擅自设置、移动、涂改或者损毁传统村落保护标志牌的，由区（市）住房和城乡建设部门责令改正；拒不改正的，对单位处一千元以上五千元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181927f12760193f7b7890560e9 := inBand 100000 500000
theorem rule_ff808181927f12760193f7b7890560e9 (fen : Nat) :
    fine_ff808181927f12760193f7b7890560e9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f12760193f7b7890560e9 99999, fine_ff808181927f12760193f7b7890560e9 100000, fine_ff808181927f12760193f7b7890560e9 500000, fine_ff808181927f12760193f7b7890560e9 500001) =
    (false, true, true, false) := by decide

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文
第二十六条　开办经营性停车场的，经营管理者应当按照规定办理市场主体登记、服务收费等相关手续，并在取得营业执照后五日内向区（市）城市管理部门提交下列材料：
（一）经营管理者基本信息、停车场权属证明、营业执照；
（二）停车场平面示意图，包括停车场位置、出入口、标志标线、泊位类型、泊位数量；
（三）经营、服务、安全管理制度和突发事件应急预案；
（四）停车场已经接入枣庄市智慧停车综合管理平台的相关材料；
（五）法律、法规规定的其他材料。
经营性停车场变更经营主体或者停业的，应当自变更、停业之日起五日内将有关信息报送区（市）城市管理部门。经营性停车场停业的，应当及时向社会公告。
期限余量 · 「自变更、停业之日起五日内」
-/
def left_ff8081818def527b018df94d72114d69 := remaining .day 5
theorem rule_ff8081818def527b018df94d72114d69 (used : Nat) :
    (∃ r : Int, left_ff8081818def527b018df94d72114d69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818def527b018df94d72114d69 .day 4, left_ff8081818def527b018df94d72114d69 .day 5, left_ff8081818def527b018df94d72114d69 .day 6, left_ff8081818def527b018df94d72114d69 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文
第五十三条　违反本条例第二十六条第一款规定的，由区（市）交通运输主管部门责令停止违法行为，处五百元以上二千元以下的罚款；情节严重的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff808081752b7d430176b82279304ba6 := inBand 500000 3000000
theorem rule_ff808081752b7d430176b82279304ba6 (fen : Nat) :
    fine_ff808081752b7d430176b82279304ba6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808081752b7d430176b82279304ba6 499999, fine_ff808081752b7d430176b82279304ba6 500000, fine_ff808081752b7d430176b82279304ba6 3000000, fine_ff808081752b7d430176b82279304ba6 3000001) =
    (false, true, true, false) := by decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文
第二十三条　违反本条例第十七条第二项、第三项规定的，由古树名木主管部门给予警告，责令改正，可以处五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_2c90e5b9692e8253016979f734a062ed := inBand 200000 1000000
theorem rule_2c90e5b9692e8253016979f734a062ed (fen : Nat) :
    fine_2c90e5b9692e8253016979f734a062ed fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_2c90e5b9692e8253016979f734a062ed 199999, fine_2c90e5b9692e8253016979f734a062ed 200000, fine_2c90e5b9692e8253016979f734a062ed 1000000, fine_2c90e5b9692e8253016979f734a062ed 1000001) =
    (false, true, true, false) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文
第三十八条　违反本条例规定，擅自占用城市绿地的，由城市园林绿化行政主管部门责令限期退还、恢复原状，可以并处一万元以上十万元以下的罚款;造成损失的，应当承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808081736bb19d01742eb9afd67973 := inBand 1000000 10000000
theorem rule_ff808081736bb19d01742eb9afd67973 (fen : Nat) :
    fine_ff808081736bb19d01742eb9afd67973 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081736bb19d01742eb9afd67973 999999, fine_ff808081736bb19d01742eb9afd67973 1000000, fine_ff808081736bb19d01742eb9afd67973 10000000, fine_ff808081736bb19d01742eb9afd67973 10000001) =
    (false, true, true, false) := by decide

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文
第四十四条　违反本条例规定，擅自移动、损毁山体保护标志的，由国土资源部门责令停止违法行为，恢复原状，可以并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc6127779301612830416e73cc := inBand 100000 1000000
theorem rule_4028abcc6127779301612830416e73cc (fen : Nat) :
    fine_4028abcc6127779301612830416e73cc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612830416e73cc 99999, fine_4028abcc6127779301612830416e73cc 100000, fine_4028abcc6127779301612830416e73cc 1000000, fine_4028abcc6127779301612830416e73cc 1000001) =
    (false, true, true, false) := by decide

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文
第四十一条　违反本条例第九条第七项规定的，由公安机关交通管理部门处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff8081819ff541ea01a02381df2160f6 := inBand 2000 5000
theorem rule_ff8081819ff541ea01a02381df2160f6 (fen : Nat) :
    fine_ff8081819ff541ea01a02381df2160f6 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff8081819ff541ea01a02381df2160f6 1999, fine_ff8081819ff541ea01a02381df2160f6 2000, fine_ff8081819ff541ea01a02381df2160f6 5000, fine_ff8081819ff541ea01a02381df2160f6 5001) =
    (false, true, true, false) := by decide

/- 《枣庄市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863537f2dc26b4
原文
第九条　违反本条例第三条、第四条、第五条、第八条规定，在禁止燃放烟花爆竹的区域、场所、时段内燃放烟花爆竹或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff808181862eda2a01863537f2dc26b4 := inBand 10000 50000
theorem rule_ff808181862eda2a01863537f2dc26b4 (fen : Nat) :
    fine_ff808181862eda2a01863537f2dc26b4 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181862eda2a01863537f2dc26b4 9999, fine_ff808181862eda2a01863537f2dc26b4 10000, fine_ff808181862eda2a01863537f2dc26b4 50000, fine_ff808181862eda2a01863537f2dc26b4 50001) =
    (false, true, true, false) := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第四十九条　违反本条例规定，瓶装燃气经营企业向餐饮场所供应气液两相瓶装燃气的，由住房城乡建设部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f09310192c26a3b1b6c01 := inBand 1000000 10000000
theorem rule_ff808181927f09310192c26a3b1b6c01 (fen : Nat) :
    fine_ff808181927f09310192c26a3b1b6c01 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f09310192c26a3b1b6c01 999999, fine_ff808181927f09310192c26a3b1b6c01 1000000, fine_ff808181927f09310192c26a3b1b6c01 10000000, fine_ff808181927f09310192c26a3b1b6c01 10000001) =
    (false, true, true, false) := by decide

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文
第二十三条　违反本条例第十八条第一款规定的，由林业和绿化主管部门责令限期改正，处五百元以上五千元以下的罚款；情节严重的，处五千元以上一万元以下的罚款。属于农村公路和城市道路的，由交通运输部门、综合行政执法部门按照有关法律、法规进行处罚。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff8081817b5e8b6b017b6299a67f0a62 := inBand 500000 1000000
theorem rule_ff8081817b5e8b6b017b6299a67f0a62 (fen : Nat) :
    fine_ff8081817b5e8b6b017b6299a67f0a62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081817b5e8b6b017b6299a67f0a62 499999, fine_ff8081817b5e8b6b017b6299a67f0a62 500000, fine_ff8081817b5e8b6b017b6299a67f0a62 1000000, fine_ff8081817b5e8b6b017b6299a67f0a62 1000001) =
    (false, true, true, false) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第二十五条　电梯需要停用一年以上的，使用单位应当设置警示标志，封存电梯，并自停用之日起三十日内办理停用手续。电梯恢复使用前，使用单位应当进行检查，并向检验机构申请定期检验。
期限余量 · 「自停用之日起三十日内」
-/
def left_ff8080816fbc57c101703c620aea5363 := remaining .day 30
theorem rule_ff8080816fbc57c101703c620aea5363 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c101703c620aea5363 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c101703c620aea5363 .day 29, left_ff8080816fbc57c101703c620aea5363 .day 30, left_ff8080816fbc57c101703c620aea5363 .day 31, left_ff8080816fbc57c101703c620aea5363 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文
第五十六条　违反本条例规定，生产经营石榴种苗的单位和个人未取得林草种子生产经营许可证的，由林业主管部门责令改正，没收违法所得和石榴种苗；违法生产经营的货值金额不足一万元的，并处三千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181927f09310192c26ea6846c4a := inBand 300000 3000000
theorem rule_ff808181927f09310192c26ea6846c4a (fen : Nat) :
    fine_ff808181927f09310192c26ea6846c4a fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181927f09310192c26ea6846c4a 299999, fine_ff808181927f09310192c26ea6846c4a 300000, fine_ff808181927f09310192c26ea6846c4a 3000000, fine_ff808181927f09310192c26ea6846c4a 3000001) =
    (false, true, true, false) := by decide

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文
第三十九条　人民政府及其有关部门应当落实企业、高等院校、科研机构和其他社会组织、个人依照有关规定享受的锂电产业资金补助、项目审批、人才待遇等方面的政策。
对不落实或者拖延落实的，当事人有权向有关单位投诉。承办单位应当在一个工作日内与当事人沟通联系，五个工作日内办理完毕；对于特别复杂的，经承办单位负责人批准可以延长十五日。法律、法规对办理时限另有规定的，从其规定。
期限余量 · 「一个工作日内」
-/
def left_ff80818189b5c3300189fcabbc7e2786 := remaining .workday 1
theorem rule_ff80818189b5c3300189fcabbc7e2786 (used : Nat) :
    (∃ r : Int, left_ff80818189b5c3300189fcabbc7e2786 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff80818189b5c3300189fcabbc7e2786 .workday 0, left_ff80818189b5c3300189fcabbc7e2786 .workday 1, left_ff80818189b5c3300189fcabbc7e2786 .workday 2, left_ff80818189b5c3300189fcabbc7e2786 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文
第四十一条　违反本条例第十六条有关规定，有下列行为之一的，按照下列规定处理：
（一）违反第二项规定的，由环境保护部门责令限期改正，处二万元以上十万元以下的罚款；
（二）违反第七项规定的，由林业或者水利渔业部门按照各自职责责令停止违法行为，采取补救措施，处一万元以上十万元以下的罚款;
（三）违反第八项规定的，由国土资源部门责令停止违法行为，没收违法所得，处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_2c90e5ba681ce0d401685fe70be6129a := inBand 1000000 10000000
theorem rule_2c90e5ba681ce0d401685fe70be6129a (fen : Nat) :
    fine_2c90e5ba681ce0d401685fe70be6129a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5ba681ce0d401685fe70be6129a 999999, fine_2c90e5ba681ce0d401685fe70be6129a 1000000, fine_2c90e5ba681ce0d401685fe70be6129a 10000000, fine_2c90e5ba681ce0d401685fe70be6129a 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
